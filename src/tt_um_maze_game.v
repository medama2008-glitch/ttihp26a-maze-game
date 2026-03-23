`default_nettype none

module tt_um_maze_game (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    // =========================================================================
    // v3.1 修正:
    //   [FIX-A] I2C SDA/SCL を uio[0:1] に移動し疑似オープンドレイン化
    //           → バス競合（ACK時ショート）を防止。外部4.7kΩプルアップ必須。
    //   [FIX-B] ui_in に 2段FF同期 + 周期サンプリングデバウンス (~5ms) 追加
    //           → メタスタビリティ防止 + チャタリングでのワープ防止
    //
    // ピンマッピング変更:
    //   旧: uo_out[0]=SDA, uo_out[1]=SCL, uo_out[2]=Audio
    //   新: uio[0]=SDA(OD), uio[1]=SCL(OD), uo_out[2]=Audio
    // =========================================================================

    localparam STATE_WIDTH = 123;

    // =========================================================================
    // リセット値: プレイヤー初期位置(1,1)をエンコード
    //   state[120:117] = player.x = 4'd1  → bit 117
    //   state[116:114] = player.y = 3'd1  → bit 114
    // =========================================================================
    localparam [STATE_WIDTH-1:0] RESET_STATE = (123'd1 << 117) | (123'd1 << 114);

    // =========================================================================
    // [FIX-B] ボタン入力: 2段FF同期 + 周期サンプリングデバウンス
    //
    // 仕組み:
    //   1) ui_in → ui_sync1 → ui_sync2  (メタスタビリティ対策)
    //   2) 18bitカウンタで ~5.2ms周期を生成 (2^18 / 50MHz ≈ 5.24ms)
    //   3) 周期ごとに ui_sync2 を ui_debounced にラッチ
    //   4) DSLX コアには ui_debounced を渡す
    //
    // 効果:
    //   - チャタリング中は ui_debounced が変化しないのでエッジ誤検出なし
    //   - 最悪応答遅延 ~5ms（ゲームには十分高速）
    //   - BREAKボタン（レベル検出）も正しく動作
    //
    // コスト: 18bit カウンタ + 24bit FF = 42bit 追加（面積微増）
    // =========================================================================
    reg [7:0] ui_sync1, ui_sync2;
    reg [7:0] ui_debounced;
    reg [17:0] db_counter;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ui_sync1     <= 8'b0;
            ui_sync2     <= 8'b0;
            ui_debounced <= 8'b0;
            db_counter   <= 18'b0;
        end else begin
            // 2段FF同期（非同期入力のメタスタビリティ対策）
            ui_sync1 <= ui_in;
            ui_sync2 <= ui_sync1;

            // ~5.2ms周期でサンプリング
            if (db_counter == 18'd262143) begin
                db_counter   <= 18'b0;
                ui_debounced <= ui_sync2;
            end else begin
                db_counter <= db_counter + 18'd1;
            end
        end
    end

    // =========================================================================
    // コアロジック接続 (DSLX生成 user_module)
    // =========================================================================
    reg  [STATE_WIDTH-1:0] current_state;
    wire [STATE_WIDTH + 8 - 1:0] core_out;  // 131ビット

    user_module core_logic (
        .clk(clk),
        .state(current_state),
        .ui_in(ui_debounced),       // [FIX-B] デバウンス済み入力を渡す
        .out(core_out)
    );

    // out = {next_state[122:0], uo_out[7:0]}
    wire [STATE_WIDTH-1:0] next_state = core_out[STATE_WIDTH + 8 - 1 : 8];
    wire [7:0] core_uo_out = core_out[7:0];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= RESET_STATE;
        end else if (ena) begin
            current_state <= next_state;
        end
    end

    // =========================================================================
    // [FIX-A] I2C 疑似オープンドレイン出力
    //
    // DSLX内部の信号:
    //   core_uo_out[0] = SDA  (1=リリース/Hi-Z, 0=Low駆動)
    //   core_uo_out[1] = SCL  (1=リリース/Hi-Z, 0=Low駆動)
    //   core_uo_out[2] = オーディオ出力 (Push-pull)
    //
    // 疑似オープンドレイン変換:
    //   uio_out = 常に0  (Low駆動用の値)
    //   uio_oe  = ~signal (signal=0 → OE=1 → ピンをLow駆動)
    //                     (signal=1 → OE=0 → ピンをHi-Z＝プルアップでHigh)
    //
    // 接続要件:
    //   uio[0] (SDA) ── 4.7kΩ ── VCC (3.3V)
    //   uio[1] (SCL) ── 4.7kΩ ── VCC (3.3V)
    // =========================================================================
    wire core_sda = core_uo_out[0];
    wire core_scl = core_uo_out[1];

    assign uio_out = 8'b0;
    assign uio_oe  = {6'b000000, ~core_scl, ~core_sda};

    // uo_out: オーディオのみ (SDA/SCLはuioに移動)
    assign uo_out = {5'b00000, core_uo_out[2], 2'b00};

endmodule
