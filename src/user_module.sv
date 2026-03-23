module user_module(
  input wire clk,
  input wire [122:0] state,
  input wire [7:0] ui_in,
  output wire [130:0] out
);
  function automatic logic priority_sel_1b_2way (input reg [1:0] sel, input reg case0, input reg case1, input reg default_value);
    begin
      unique casez (sel)
        2'b?1: begin
          priority_sel_1b_2way = case0;
        end
        2'b10: begin
          priority_sel_1b_2way = case1;
        end
        2'b00: begin
          priority_sel_1b_2way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_1b_2way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [7:0] priority_sel_8b_3way (input reg [2:0] sel, input reg [7:0] case0, input reg [7:0] case1, input reg [7:0] case2, input reg [7:0] default_value);
    begin
      unique casez (sel)
        3'b??1: begin
          priority_sel_8b_3way = case0;
        end
        3'b?10: begin
          priority_sel_8b_3way = case1;
        end
        3'b100: begin
          priority_sel_8b_3way = case2;
        end
        3'b000: begin
          priority_sel_8b_3way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_8b_3way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic logic priority_sel_1b_3way (input reg [2:0] sel, input reg case0, input reg case1, input reg case2, input reg default_value);
    begin
      unique casez (sel)
        3'b??1: begin
          priority_sel_1b_3way = case0;
        end
        3'b?10: begin
          priority_sel_1b_3way = case1;
        end
        3'b100: begin
          priority_sel_1b_3way = case2;
        end
        3'b000: begin
          priority_sel_1b_3way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_1b_3way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [1:0] priority_sel_2b_4way (input reg [3:0] sel, input reg [1:0] case0, input reg [1:0] case1, input reg [1:0] case2, input reg [1:0] case3, input reg [1:0] default_value);
    begin
      unique casez (sel)
        4'b???1: begin
          priority_sel_2b_4way = case0;
        end
        4'b??10: begin
          priority_sel_2b_4way = case1;
        end
        4'b?100: begin
          priority_sel_2b_4way = case2;
        end
        4'b1000: begin
          priority_sel_2b_4way = case3;
        end
        4'b0000: begin
          priority_sel_2b_4way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_2b_4way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic logic priority_sel_1b_4way (input reg [3:0] sel, input reg case0, input reg case1, input reg case2, input reg case3, input reg default_value);
    begin
      unique casez (sel)
        4'b???1: begin
          priority_sel_1b_4way = case0;
        end
        4'b??10: begin
          priority_sel_1b_4way = case1;
        end
        4'b?100: begin
          priority_sel_1b_4way = case2;
        end
        4'b1000: begin
          priority_sel_1b_4way = case3;
        end
        4'b0000: begin
          priority_sel_1b_4way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_1b_4way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [4:0] priority_sel_5b_3way (input reg [2:0] sel, input reg [4:0] case0, input reg [4:0] case1, input reg [4:0] case2, input reg [4:0] default_value);
    begin
      unique casez (sel)
        3'b??1: begin
          priority_sel_5b_3way = case0;
        end
        3'b?10: begin
          priority_sel_5b_3way = case1;
        end
        3'b100: begin
          priority_sel_5b_3way = case2;
        end
        3'b000: begin
          priority_sel_5b_3way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_5b_3way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [3:0] priority_sel_4b_3way (input reg [2:0] sel, input reg [3:0] case0, input reg [3:0] case1, input reg [3:0] case2, input reg [3:0] default_value);
    begin
      unique casez (sel)
        3'b??1: begin
          priority_sel_4b_3way = case0;
        end
        3'b?10: begin
          priority_sel_4b_3way = case1;
        end
        3'b100: begin
          priority_sel_4b_3way = case2;
        end
        3'b000: begin
          priority_sel_4b_3way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_4b_3way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [1:0] priority_sel_2b_2way (input reg [1:0] sel, input reg [1:0] case0, input reg [1:0] case1, input reg [1:0] default_value);
    begin
      unique casez (sel)
        2'b?1: begin
          priority_sel_2b_2way = case0;
        end
        2'b10: begin
          priority_sel_2b_2way = case1;
        end
        2'b00: begin
          priority_sel_2b_2way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_2b_2way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [6:0] priority_sel_7b_3way (input reg [2:0] sel, input reg [6:0] case0, input reg [6:0] case1, input reg [6:0] case2, input reg [6:0] default_value);
    begin
      unique casez (sel)
        3'b??1: begin
          priority_sel_7b_3way = case0;
        end
        3'b?10: begin
          priority_sel_7b_3way = case1;
        end
        3'b100: begin
          priority_sel_7b_3way = case2;
        end
        3'b000: begin
          priority_sel_7b_3way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_7b_3way = 1'bx;
        end
      endcase
    end
  endfunction
  function automatic [2:0] priority_sel_3b_3way (input reg [2:0] sel, input reg [2:0] case0, input reg [2:0] case1, input reg [2:0] case2, input reg [2:0] default_value);
    begin
      unique casez (sel)
        3'b??1: begin
          priority_sel_3b_3way = case0;
        end
        3'b?10: begin
          priority_sel_3b_3way = case1;
        end
        3'b100: begin
          priority_sel_3b_3way = case2;
        end
        3'b000: begin
          priority_sel_3b_3way = default_value;
        end
        default: begin
          // Propagate X
          priority_sel_3b_3way = 1'bx;
        end
      endcase
    end
  endfunction
  wire [13:0] literal_3368[8];
  assign literal_3368[0] = 14'h3fff;
  assign literal_3368[1] = 14'h0208;
  assign literal_3368[2] = 14'h1aea;
  assign literal_3368[3] = 14'h0882;
  assign literal_3368[4] = 14'h0eae;
  assign literal_3368[5] = 14'h0080;
  assign literal_3368[6] = 14'h1ebe;
  assign literal_3368[7] = 14'h3fff;
  wire [9:0] literal_3511[4];
  assign literal_3511[0] = 10'h2e2;
  assign literal_3511[1] = 10'h2e2;
  assign literal_3511[2] = 10'h019;
  assign literal_3511[3] = 10'h1ee;
  wire [1:0] literal_3535[4];
  assign literal_3535[0] = 2'h3;
  assign literal_3535[1] = 2'h1;
  assign literal_3535[2] = 2'h2;
  assign literal_3535[3] = 2'h2;
  wire [7:0] literal_3540[13];
  assign literal_3540[0] = 8'hae;
  assign literal_3540[1] = 8'h20;
  assign literal_3540[2] = 8'h00;
  assign literal_3540[3] = 8'h21;
  assign literal_3540[4] = 8'h00;
  assign literal_3540[5] = 8'h7f;
  assign literal_3540[6] = 8'h22;
  assign literal_3540[7] = 8'h00;
  assign literal_3540[8] = 8'h07;
  assign literal_3540[9] = 8'h8d;
  assign literal_3540[10] = 8'h14;
  assign literal_3540[11] = 8'haf;
  assign literal_3540[12] = 8'h00;
  wire [1:0] literal_3550[4];
  assign literal_3550[0] = 2'h1;
  assign literal_3550[1] = 2'h1;
  assign literal_3550[2] = 2'h1;
  assign literal_3550[3] = 2'h2;
  wire [3:0] literal_3590[4];
  assign literal_3590[0] = 4'h0;
  assign literal_3590[1] = 4'h0;
  assign literal_3590[2] = 4'hf;
  assign literal_3590[3] = 4'h8;
  wire [1:0] literal_3650[4];
  assign literal_3650[0] = 2'h1;
  assign literal_3650[1] = 2'h2;
  assign literal_3650[2] = 2'h3;
  assign literal_3650[3] = 2'h0;
  wire [7:0] state_prev_input;
  wire [24:0] state_player__1;
  wire [7:0] edges;
  wire [3:0] state_player__1_x;
  wire btn_right;
  wire btn_left;
  wire [3:0] add_3346;
  wire [3:0] add_3350;
  wire [3:0] target_x;
  wire btn_up;
  wire [2:0] state_player__1_y;
  wire btn_down;
  wire x_moved;
  wire [2:0] add_3363;
  wire [2:0] add_3367;
  wire [2:0] target_y;
  wire [15:0] row;
  wire [3:0] state_player__1_bw1_x__1;
  wire [2:0] state_player__1_bw1_y__1;
  wire [3:0] state_player__1_bw2_x__1;
  wire [2:0] state_player__1_bw2_y__1;
  wire [15:0] shrl_3377;
  wire state_player__1_bw1_valid__1;
  wire state_player__1_bw2_valid__1;
  wire [1:0] state_player__1_break_count;
  wire is_base_wall;
  wire [1:0] state_game__2;
  wire and_3392;
  wire is_moving;
  wire btn_break;
  wire btn_restart;
  wire eq_3397;
  wire walkable;
  wire try_break;
  wire [16:0] state_i2c;
  wire and_3403;
  wire or_3404;
  wire [1:0] state_i2c_op;
  wire nand_3407;
  wire is_play;
  wire [7:0] state_sound_timer;
  wire [7:0] CTRL_CMD;
  wire [20:0] state_disp__1;
  wire [4:0] bit_idx_x2;
  wire [1:0] add_3422;
  wire [3:0] next_player_x;
  wire [2:0] next_player_y;
  wire ne_3425;
  wire [2:0] state_disp__1_pixel_page__1;
  wire [3:0] sign_ext_3427;
  wire and_3428;
  wire [2:0] sign_ext_3429;
  wire and_3430;
  wire eq_3432;
  wire nor_3433;
  wire [3:0] GOAL_X;
  wire [2:0] GOAL_Y;
  wire ne_3439;
  wire ne_3440;
  wire [1:0] state_sound_cmd;
  wire [6:0] state_disp__1_pixel_col__1;
  wire eq_3453;
  wire done;
  wire [1:0] next_player_break_count;
  wire moved;
  wire [15:0] row__1;
  wire [3:0] maze_x;
  wire [3:0] next_player_bw1_x__2;
  wire [2:0] next_player_bw1_y__2;
  wire [3:0] next_player_bw2_x__2;
  wire [2:0] next_player_bw2_y__2;
  wire ult_3474;
  wire next_scl;
  wire broke_wall;
  wire [24:0] state_audio;
  wire [15:0] shrl_3483;
  wire next_player_bw1_valid__2;
  wire next_player_bw2_valid__2;
  wire [7:0] state_frame_count;
  wire [6:0] state_i2c_div;
  wire reached_goal;
  wire [7:0] state_audio_lfsr__2;
  wire [1:0] state_disp__1_init_byte;
  wire is_base_wall__1;
  wire blink;
  wire tick;
  wire [1:0] next_sound_cmd;
  wire [2:0] state_disp__1_phase;
  wire is_wall;
  wire [1:0] next_i2c_op;
  wire [9:0] array_index_3531;
  wire [7:0] s;
  wire eq_3533;
  wire eq_3534;
  wire [1:0] state_disp__1_data_byte;
  wire eq_3537;
  wire eq_3538;
  wire nor_3539;
  wire [3:0] state_disp__1_init_idx__5;
  wire is_goal_cell;
  wire [1:0] sub_3548;
  wire eq_3552;
  wire eq_3560;
  wire eq_3561;
  wire [1:0] array_index_3562;
  wire [2:0] concat_3563;
  wire [7:0] I2C_SLAVE_ADDR;
  wire [7:0] cmd;
  wire is_player_cell;
  wire [7:0] state_i2c_data__1;
  wire [4:0] bit_num;
  wire [1:0] array_index_3571;
  wire or_3572;
  wire is_last_cmd;
  wire col_wrap;
  wire i2c_is_idle;
  wire [15:0] state_audio_counter__2;
  wire [15:0] audio_period;
  wire [2:0] concat_3581;
  wire [3:0] concat_3584;
  wire [7:0] priority_sel_3588;
  wire [7:0] pixel;
  wire [7:0] shrl_3591;
  wire [4:0] uo_out__4;
  wire [2:0] add_3602;
  wire btn_refresh;
  wire frame_done;
  wire toggle;
  wire feedback__1;
  wire [7:0] shifted;
  wire state_audio_wave_out;
  wire one_hot_sel_3795;
  wire one_hot_sel_3789;
  wire [4:0] add_3617;
  wire [2:0] concat_3621;
  wire data_bit;
  wire is_clock_high;
  wire next_sda;
  wire frame_done__1;
  wire or_3639;
  wire [3:0] add_3642;
  wire [6:0] add_3647;
  wire btn_cancel;
  wire [7:0] add_3655;
  wire [2:0] concat_3665;
  wire [4:0] and_3667;
  wire next_sda__1;
  wire next_scl__1;
  wire next_scl__2;
  wire [2:0] concat_3683;
  wire [2:0] next_page;
  wire [2:0] concat_3688;
  wire [1:0] concat_3691;
  wire [15:0] add_3696;
  wire [7:0] next_lfsr;
  wire and_3704;
  wire nand_3713;
  wire next_game__1_to_2;
  wire next_game__0_to_1;
  wire next_audio_wave_out;
  wire [7:0] sel_3729;
  wire next_i2c_sda;
  wire next_i2c_scl;
  wire [6:0] add_3732;
  wire [1:0] sel_3736;
  wire [1:0] next_game;
  wire [24:0] next_player;
  wire [7:0] next_sound_timer;
  wire [24:0] next_audio;
  wire [16:0] final_i2c;
  wire [6:0] next_div;
  wire [20:0] next_disp;
  wire [7:0] next_frame_count;
  wire [2:0] one_hot_3754;
  wire [3:0] one_hot_3760;
  wire [3:0] one_hot_3766;
  wire [4:0] one_hot_3784;
  wire [3:0] one_hot_3790;
  wire [122:0] next_state;
  wire [7:0] uo_out;
  wire eq_3756;
  wire eq_3762;
  wire eq_3768;
  wire eq_3786;
  wire eq_3792;
  assign state_prev_input = state[95:88];
  assign state_player__1 = state[120:96];
  assign edges = ~(~ui_in | state_prev_input);
  assign state_player__1_x = state_player__1[24:21];
  assign btn_right = edges[3];
  assign btn_left = edges[2];
  assign add_3346 = state_player__1_x + 4'hf;
  assign add_3350 = state_player__1_x + 4'h1;
  assign target_x = ~(~btn_right | (&state_player__1_x)) ? add_3350 : (btn_left & state_player__1_x != 4'h0 ? add_3346 : state_player__1_x);
  assign btn_up = edges[0];
  assign state_player__1_y = state_player__1[20:18];
  assign btn_down = edges[1];
  assign x_moved = target_x != state_player__1_x;
  assign add_3363 = state_player__1_y + 3'h7;
  assign add_3367 = state_player__1_y + 3'h1;
  assign target_y = ~(x_moved | ~btn_down | (&state_player__1_y)) ? add_3367 : (~(x_moved | ~btn_up | state_player__1_y == 3'h0) ? add_3363 : state_player__1_y);
  assign row = {1'h1, literal_3368[target_y], 1'h1};
  assign state_player__1_bw1_x__1 = state_player__1[15:12];
  assign state_player__1_bw1_y__1 = state_player__1[11:9];
  assign state_player__1_bw2_x__1 = state_player__1[7:4];
  assign state_player__1_bw2_y__1 = state_player__1[3:1];
  assign shrl_3377 = row >> target_x;
  assign state_player__1_bw1_valid__1 = state_player__1[8:8];
  assign state_player__1_bw2_valid__1 = state_player__1[0:0];
  assign state_player__1_break_count = state_player__1[17:16];
  assign is_base_wall = shrl_3377[0];
  assign state_game__2 = state[122:121];
  assign and_3392 = is_base_wall & ~(state_player__1_bw1_valid__1 & state_player__1_bw1_x__1 == target_x & state_player__1_bw1_y__1 == target_y) & ~(state_player__1_bw2_valid__1 & state_player__1_bw2_x__1 == target_x & state_player__1_bw2_y__1 == target_y);
  assign is_moving = x_moved | target_y != state_player__1_y;
  assign btn_break = ui_in[4];
  assign btn_restart = edges[6];
  assign eq_3397 = state_game__2 == 2'h1;
  assign walkable = ~and_3392;
  assign try_break = and_3392 & is_moving & btn_break & ~state_player__1_break_count[1];
  assign state_i2c = state[52:36];
  assign and_3403 = btn_restart & eq_3397;
  assign or_3404 = walkable | try_break;
  assign state_i2c_op = state_i2c[16:15];
  assign nand_3407 = ~(btn_restart & eq_3397);
  assign is_play = ~(state_game__2[0] | state_game__2[1]);
  assign state_sound_timer = state[85:78];
  assign CTRL_CMD = 8'h00;
  assign state_disp__1 = state[28:8];
  assign bit_idx_x2 = state_i2c[14:10];
  assign add_3422 = state_player__1_break_count + 2'h1;
  assign next_player_x = is_play ? (or_3404 ? target_x : state_player__1_x) : (and_3403 ? 4'h1 : state_player__1_x);
  assign next_player_y = is_play ? (or_3404 ? target_y : state_player__1_y) : (and_3403 ? 3'h1 : state_player__1_y);
  assign ne_3425 = state_sound_timer != CTRL_CMD;
  assign state_disp__1_pixel_page__1 = state_disp__1[4:2];
  assign sign_ext_3427 = {4{nand_3407}};
  assign and_3428 = try_break & ~(state_player__1_break_count[0] | state_player__1_break_count[1]);
  assign sign_ext_3429 = {3{nand_3407}};
  assign and_3430 = try_break & state_player__1_break_count == 2'h1;
  assign eq_3432 = state_i2c_op == 2'h1;
  assign nor_3433 = ~(state_i2c_op[0] | state_i2c_op[1]);
  assign GOAL_X = 4'he;
  assign GOAL_Y = 3'h6;
  assign ne_3439 = next_player_x != state_player__1_x;
  assign ne_3440 = next_player_y != state_player__1_y;
  assign state_sound_cmd = state[87:86];
  assign state_disp__1_pixel_col__1 = state_disp__1[11:5];
  assign eq_3453 = state_i2c_op == 2'h2;
  assign done = |bit_idx_x2[4:1];
  assign next_player_break_count = is_play ? (try_break ? add_3422 : state_player__1_break_count) : state_player__1_break_count & {2{nand_3407}};
  assign moved = ne_3439 | ne_3440;
  assign row__1 = {1'h1, literal_3368[state_disp__1_pixel_page__1], 1'h1};
  assign maze_x = state_disp__1_pixel_col__1[6:3];
  assign next_player_bw1_x__2 = is_play ? (and_3428 ? target_x : state_player__1_bw1_x__1) : state_player__1_bw1_x__1 & sign_ext_3427;
  assign next_player_bw1_y__2 = is_play ? (and_3428 ? target_y : state_player__1_bw1_y__1) : state_player__1_bw1_y__1 & sign_ext_3429;
  assign next_player_bw2_x__2 = is_play ? (and_3430 ? target_x : state_player__1_bw2_x__1) : state_player__1_bw2_x__1 & sign_ext_3427;
  assign next_player_bw2_y__2 = is_play ? (and_3430 ? target_y : state_player__1_bw2_y__1) : state_player__1_bw2_y__1 & sign_ext_3429;
  assign ult_3474 = bit_idx_x2 < 5'h11;
  assign next_scl = ~done;
  assign broke_wall = next_player_break_count > state_player__1_break_count;
  assign state_audio = state[77:53];
  assign shrl_3483 = row__1 >> maze_x;
  assign next_player_bw1_valid__2 = is_play ? and_3428 | state_player__1_bw1_valid__1 : nand_3407 & state_player__1_bw1_valid__1;
  assign next_player_bw2_valid__2 = is_play ? and_3430 | state_player__1_bw2_valid__1 : nand_3407 & state_player__1_bw2_valid__1;
  assign state_frame_count = state[7:0];
  assign state_i2c_div = state[35:29];
  assign reached_goal = ~(state_player__1_x == GOAL_X & state_player__1_y == GOAL_Y) & next_player_x == GOAL_X & next_player_y == GOAL_Y;
  assign state_audio_lfsr__2 = state_audio[8:1];
  assign state_disp__1_init_byte = state_disp__1[13:12];
  assign is_base_wall__1 = shrl_3483[0];
  assign blink = state_frame_count[2];
  assign tick = state_i2c_div == 7'h7f;
  assign next_sound_cmd = reached_goal ? 2'h3 : (broke_wall ? 2'h2 : (moved ? 2'h1 : state_sound_cmd & {2{ne_3425}}));
  assign state_disp__1_phase = state_disp__1[20:18];
  assign is_wall = is_base_wall__1 & ~(next_player_bw1_valid__2 & next_player_bw1_x__2 == maze_x & next_player_bw1_y__2 == state_disp__1_pixel_page__1) & ~(next_player_bw2_valid__2 & next_player_bw2_x__2 == maze_x & next_player_bw2_y__2 == state_disp__1_pixel_page__1);
  assign next_i2c_op = tick ? {priority_sel_1b_2way({eq_3453, eq_3432 | nor_3433}, 1'h0, ult_3474, next_scl), ~(~state_i2c_op[0] | done)} : state_i2c_op;
  assign array_index_3531 = literal_3511[next_sound_cmd];
  assign s = state_audio_lfsr__2 == CTRL_CMD ? 8'hac : state_audio_lfsr__2;
  assign eq_3533 = state_disp__1_phase == 3'h3;
  assign eq_3534 = state_disp__1_phase == 3'h2;
  assign state_disp__1_data_byte = state_disp__1[1:0];
  assign eq_3537 = state_disp__1_init_byte == 2'h2;
  assign eq_3538 = state_disp__1_init_byte == 2'h1;
  assign nor_3539 = ~(state_disp__1_init_byte[0] | state_disp__1_init_byte[1]);
  assign state_disp__1_init_idx__5 = state_disp__1[17:14];
  assign is_goal_cell = maze_x == GOAL_X & state_disp__1_pixel_page__1 == GOAL_Y;
  assign sub_3548 = 2'h0 - {1'h0, bit_idx_x2[4]};
  assign eq_3552 = state_disp__1_pixel_page__1 == 3'h7;
  assign eq_3560 = state_disp__1_phase == 3'h1;
  assign eq_3561 = state_disp__1_phase == 3'h0;
  assign array_index_3562 = literal_3535[state_disp__1_data_byte];
  assign concat_3563 = {eq_3537, eq_3538, nor_3539};
  assign I2C_SLAVE_ADDR = 8'h78;
  assign cmd = literal_3540[state_disp__1_init_idx__5 > 4'hc ? 4'hc : state_disp__1_init_idx__5];
  assign is_player_cell = maze_x == next_player_x & state_disp__1_pixel_page__1 == next_player_y;
  assign state_i2c_data__1 = state_i2c[9:2];
  assign bit_num = {sub_3548, ~bit_idx_x2[3:1]};
  assign array_index_3571 = literal_3550[state_disp__1_data_byte];
  assign or_3572 = eq_3537 | eq_3538 | nor_3539;
  assign is_last_cmd = state_disp__1_init_idx__5 > 4'ha;
  assign col_wrap = state_disp__1_pixel_col__1 == 7'h7f;
  assign i2c_is_idle = ~(next_i2c_op[0] | next_i2c_op[1]);
  assign state_audio_counter__2 = state_audio[24:9];
  assign audio_period = {4'h0, array_index_3531[9:8], 1'h0, array_index_3531[7:0], 1'h0};
  assign concat_3581 = {eq_3533 | eq_3534, eq_3560, eq_3561};
  assign concat_3584 = {eq_3533, eq_3534, eq_3560, eq_3561};
  assign priority_sel_3588 = priority_sel_8b_3way(concat_3563, CTRL_CMD, I2C_SLAVE_ADDR, CTRL_CMD, cmd);
  assign pixel = is_player_cell ? {2'h0, {4{(|state_disp__1_pixel_col__1[2:1]) & state_disp__1_pixel_col__1[2:0] < GOAL_Y & blink}}, 2'h0} : (is_goal_cell ? (state_disp__1_pixel_col__1[0] ? 8'haa : 8'h55) : {8{is_wall}});
  assign shrl_3591 = bit_num >= 5'h08 ? 8'h00 : state_i2c_data__1 >> bit_num;
  assign uo_out__4 = 5'h00;
  assign add_3602 = state_disp__1_pixel_page__1 + 3'h1;
  assign btn_refresh = edges[7];
  assign frame_done = tick & i2c_is_idle & eq_3533;
  assign toggle = state_audio_counter__2 >= audio_period;
  assign feedback__1 = s[7];
  assign shifted = {s[6:0], 1'h0};
  assign state_audio_wave_out = state_audio[0:0];
  assign one_hot_sel_3795 = (state_disp__1_init_byte[0] | state_disp__1_init_byte[1]) & concat_3581[0] | array_index_3562[1] & concat_3581[1] | 1'h1 & concat_3581[2];
  assign one_hot_sel_3789 = nor_3539 & concat_3584[0] | array_index_3562[0] & concat_3584[1] | 1'h0 & concat_3584[2] | 1'h1 & concat_3584[3];
  assign add_3617 = bit_idx_x2 + 5'h01;
  assign concat_3621 = {eq_3534, eq_3560, eq_3561};
  assign data_bit = shrl_3591[0];
  assign is_clock_high = bit_idx_x2[0];
  assign next_sda = bit_idx_x2 == uo_out__4;
  assign frame_done__1 = col_wrap & eq_3552;
  assign or_3639 = eq_3533 | eq_3534 | eq_3560;
  assign add_3642 = state_disp__1_init_idx__5 + 4'h1;
  assign add_3647 = state_disp__1_pixel_col__1 + 7'h01;
  assign btn_cancel = edges[5];
  assign add_3655 = state_sound_timer + 8'hff;
  assign concat_3665 = {eq_3453, eq_3432, nor_3433};
  assign and_3667 = add_3617 & {5{next_scl}};
  assign next_sda__1 = bit_idx_x2[4] | data_bit;
  assign next_scl__1 = bit_idx_x2[4] ? bit_idx_x2 != 5'h10 : is_clock_high;
  assign next_scl__2 = ~next_sda;
  assign concat_3683 = {eq_3533, eq_3534, ~(state_disp__1_phase[1] | state_disp__1_phase[2])};
  assign next_page = col_wrap ? add_3602 & {3{~eq_3552}} : state_disp__1_pixel_page__1;
  assign concat_3688 = {state_game__2 == 2'h2, eq_3397, is_play};
  assign concat_3691 = {eq_3397, is_play};
  assign add_3696 = state_audio_counter__2 + 16'h0001;
  assign next_lfsr = toggle ? (feedback__1 ? {s[6:0] ^ 7'h0e, 1'h1} : shifted) : state_audio_lfsr__2;
  assign and_3704 = ~(~tick | next_i2c_op[0] | next_i2c_op[1]) & (one_hot_sel_3795 | one_hot_sel_3789);
  assign nand_3713 = ~(tick & ~next_i2c_op[0] & ~next_i2c_op[1]);
  assign next_game__1_to_2 = ~(btn_restart | ~btn_refresh) & concat_3688[0] | 1'h0 & concat_3688[1] | ~(btn_refresh | btn_cancel) & concat_3688[2];
  assign next_game__0_to_1 = btn_restart & concat_3691[0] | ~(btn_restart | btn_cancel) & concat_3691[1];
  assign next_audio_wave_out = priority_sel_1b_2way({next_sound_cmd[0], ~(next_sound_cmd[0] | next_sound_cmd[1])}, 1'h0, toggle ? ~state_audio_wave_out : state_audio_wave_out, toggle ? feedback__1 : state_audio_wave_out);
  assign sel_3729 = and_3704 ? {priority_sel_3588[7] & concat_3621[0] | 1'h0 & concat_3621[1] | pixel[7] & concat_3621[2], priority_sel_3588[6:3] & {4{concat_3621[0]}} | literal_3590[state_disp__1_data_byte] & {4{concat_3621[1]}} | pixel[6:3] & {4{concat_3621[2]}}, priority_sel_3588[2:0] & {3{concat_3621[0]}} | 3'h0 & {3{concat_3621[1]}} | pixel[2:0] & {3{concat_3621[2]}}} : (tick ? state_i2c_data__1 & {8{state_i2c_op[0] | state_i2c_op[1]}} : state_i2c_data__1);
  assign next_i2c_sda = tick ? priority_sel_1b_3way(concat_3665, 1'h1, next_sda, next_sda__1, done) : state_i2c[1:1];
  assign next_i2c_scl = tick ? priority_sel_1b_3way(concat_3665, 1'h1, next_scl, next_scl__1, next_scl__2) : state_i2c[0:0];
  assign add_3732 = state_i2c_div + 7'h01;
  assign sel_3736 = nand_3713 ? state_disp__1_init_byte : priority_sel_2b_2way({or_3639, eq_3561}, {priority_sel_1b_2way({eq_3537 | eq_3538, nor_3539}, 1'h0, 1'h1, ~is_last_cmd), priority_sel_1b_3way(concat_3563, 1'h1, 1'h0, 1'h1, ~is_last_cmd)}, 2'h0, state_disp__1_init_byte);
  assign next_game = {next_game__1_to_2, next_game__0_to_1};
  assign next_player = {next_player_x, next_player_y, next_player_break_count, next_player_bw1_x__2, next_player_bw1_y__2, next_player_bw1_valid__2, next_player_bw2_x__2, next_player_bw2_y__2, next_player_bw2_valid__2};
  assign next_sound_timer = reached_goal ? 8'h0f : (broke_wall | ne_3439 | ne_3440 ? 8'h05 : (frame_done & ne_3425 ? add_3655 : state_sound_timer));
  assign next_audio = {add_3696 & {16{~toggle}} & {16{next_sound_cmd[0] | next_sound_cmd[1]}}, ~(~next_sound_cmd[0] & next_sound_cmd[1]) ? state_audio_lfsr__2 : next_lfsr, next_audio_wave_out};
  assign final_i2c = {and_3704 ? {one_hot_sel_3795, one_hot_sel_3789} : next_i2c_op, tick ? priority_sel_5b_3way(concat_3665, uo_out__4, and_3667, add_3617 & {5{ult_3474}}, and_3667) : bit_idx_x2, sel_3729, next_i2c_sda, next_i2c_scl};
  assign next_div = add_3732 & {7{~tick}};
  assign next_disp = {nand_3713 ? state_disp__1_phase : {priority_sel_2b_4way(concat_3584, 2'h0, {1'h0, array_index_3571[1]}, 2'h1, 2'h0, state_disp__1_phase[2:1]), priority_sel_1b_4way(concat_3584, ~or_3572 & is_last_cmd, array_index_3571[0], frame_done__1, 1'h1, state_disp__1_phase[0])}, nand_3713 ? state_disp__1_init_idx__5 : priority_sel_4b_3way({or_3639, eq_3561 & ~or_3572, eq_3561 & or_3572}, state_disp__1_init_idx__5, add_3642 & {4{~is_last_cmd}}, 4'h0, state_disp__1_init_idx__5), sel_3736, nand_3713 ? state_disp__1_pixel_col__1 : priority_sel_7b_3way(concat_3683, 7'h00, add_3647 & {7{~col_wrap}}, 7'h00, state_disp__1_pixel_col__1), nand_3713 ? state_disp__1_pixel_page__1 : priority_sel_3b_3way(concat_3683, 3'h0, next_page, 3'h0, state_disp__1_pixel_page__1), nand_3713 ? state_disp__1_data_byte : priority_sel_2b_4way(concat_3584, 2'h0, literal_3650[state_disp__1_data_byte], 2'h0, 2'h1, state_disp__1_data_byte)};
  assign next_frame_count = state_frame_count + {7'h00, frame_done};
  assign one_hot_3754 = {concat_3691[1:0] == 2'h0, concat_3691[1] && !concat_3691[0], concat_3691[0]};
  assign one_hot_3760 = {concat_3688[2:0] == 3'h0, concat_3688[2] && concat_3688[1:0] == 2'h0, concat_3688[1] && !concat_3688[0], concat_3688[0]};
  assign one_hot_3766 = {concat_3621[2:0] == 3'h0, concat_3621[2] && concat_3621[1:0] == 2'h0, concat_3621[1] && !concat_3621[0], concat_3621[0]};
  assign one_hot_3784 = {concat_3584[3:0] == 4'h0, concat_3584[3] && concat_3584[2:0] == 3'h0, concat_3584[2] && concat_3584[1:0] == 2'h0, concat_3584[1] && !concat_3584[0], concat_3584[0]};
  assign one_hot_3790 = {concat_3581[2:0] == 3'h0, concat_3581[2] && concat_3581[1:0] == 2'h0, concat_3581[1] && !concat_3581[0], concat_3581[0]};
  assign next_state = {next_game, next_player, ui_in, next_sound_cmd, next_sound_timer, next_audio, final_i2c, next_div, next_disp, next_frame_count};
  assign uo_out = {uo_out__4, next_audio_wave_out, next_i2c_scl, next_i2c_sda};
  assign eq_3756 = concat_3691 == one_hot_3754[1:0];
  assign eq_3762 = concat_3688 == one_hot_3760[2:0];
  assign eq_3768 = concat_3621 == one_hot_3766[2:0];
  assign eq_3786 = concat_3584 == one_hot_3784[3:0];
  assign eq_3792 = concat_3581 == one_hot_3790[2:0];
  assign out = {next_state, uo_out};
  `ifdef ASSERT_ON
  __xls_invariant_next_game__0_to_1_selector_one_hot_A: assert final ($isunknown(eq_3756) || eq_3756) else $fatal(0, "Selector concat.3691 was expected to be one-hot, and is not.");
  __xls_invariant_next_game__1_to_2_selector_one_hot_A: assert final ($isunknown(eq_3762) || eq_3762) else $fatal(0, "Selector concat.3688 was expected to be one-hot, and is not.");
  __xls_invariant_priority_sel_3671_selector_one_hot_A: assert final ($isunknown(eq_3768) || eq_3768) else $fatal(0, "Selector concat.3621 was expected to be one-hot, and is not.");
  __xls_invariant_priority_sel_3670_selector_one_hot_A: assert final ($isunknown(eq_3768) || eq_3768) else $fatal(0, "Selector concat.3621 was expected to be one-hot, and is not.");
  __xls_invariant_priority_sel_3669_selector_one_hot_A: assert final ($isunknown(eq_3768) || eq_3768) else $fatal(0, "Selector concat.3621 was expected to be one-hot, and is not.");
  __xls_invariant_priority_sel_3616_selector_one_hot_A: assert final ($isunknown(eq_3786) || eq_3786) else $fatal(0, "Selector concat.3584 was expected to be one-hot, and is not.");
  __xls_invariant_priority_sel_3615_selector_one_hot_A: assert final ($isunknown(eq_3792) || eq_3792) else $fatal(0, "Selector concat.3581 was expected to be one-hot, and is not.");
  `endif  // ASSERT_ON
endmodule
