module top(
    input clk,
    input rst_n,
    input mode_swap,
    input [3:0] sw_a,
    input [3:0] sw_b,
    input [3:0] sw_op,
    input sw_sign,
    output [6:0] HEX7,
    output [6:0] HEX6,
    output [6:0] HEX5,
    output [6:0] HEX4,
    output [6:0] HEX3,
    output [6:0] HEX2,
    output [6:0] HEX1,
    output [6:0] HEX0
);


wire [3:0] A_o, B_o;
Inverter_Unit Inv_Unit(.a(sw_a), .b(sw_b), .sel0(sw_op[0]), .sel1(sw_op[1]), .A_o(A_o), .B_o(B_o));

wire [3:0] AU_o;
wire AU_carry_o, AU_v_out;
FA AU_Unit(.a(A_o), .b(B_o), .c_in(sw_op[2]), .sum(AU_o), .c_out(AU_carry_o), .v_out(AU_v_out));

wire [3:0] LU_o;
LU LU_Unit(.a(sw_a), .b(B_o), .sel0(sw_op[0]), .sel2(sw_op[2]), .y(LU_o));


wire c_flag_o, v_flag_o, z_flag_o, n_flag_o;
wire [3:0] y_data_o;
ALU_Mux ALU_Mux(.in_AU(AU_o), .in_LU(LU_o), .c_out(AU_carry_o), .v_in(AU_v_out), .sel3(sw_op[3]), .c_flag(c_flag_o), .v_flag(v_flag_o), .z_flag(z_flag_o), .n_flag(n_flag_o), .y_data(y_data_o));


wire pulse_1s;
freq_div one_second_freq(.clk(clk), .rst_n(rst_n), .clk_div_o(pulse_1s));


wire mode_swap_o;
debouncer Debounce(.clk(clk), .rst_n(rst_n), .button_in(mode_swap), .button_out(mode_swap_o));

// Hien thi len LED so A
wire a_sign_o;
wire [3:0] a_bin_o_dozen, a_bin_o_unit;
Bin_Dec_Conv BDC_A(.bin_i(sw_a), .sign_swap(sw_sign), .sign_o(a_sign_o), .bin_o_dozen(a_bin_o_dozen), .bin_o_unit(a_bin_o_unit));

wire [3:0] hex7_val = a_sign_o ? 4'd10 : ((a_bin_o_dozen == 4'd0) ? 4'd15 : a_bin_o_dozen);
Display_Seg seg_hex7 (.in(hex7_val), .en(1'b1), .out(HEX7));
Display_Seg seg_hex6 (.in(a_bin_o_unit), .en(1'b1), .out(HEX6));


// Hien thi len LED so B
wire b_sign_o;
wire [3:0] b_bin_o_dozen, b_bin_o_unit;
Bin_Dec_Conv BDC_B(.bin_i(sw_b), .sign_swap(sw_sign), .sign_o(b_sign_o), .bin_o_dozen(b_bin_o_dozen), .bin_o_unit(b_bin_o_unit));

wire [3:0] hex5_val = b_sign_o ? 4'd10 : ((b_bin_o_dozen == 4'd0) ? 4'd15 : b_bin_o_dozen);
Display_Seg seg_hex5 (.in(hex5_val), .en(1'b1), .out(HEX5));
Display_Seg seg_hex4 (.in(b_bin_o_unit), .en(1'b1), .out(HEX4));





// ALU control

wire       y_sign;
wire [3:0] y_dozen, y_unit;
Bin_Dec_Conv conv_y (.bin_i(y_data_o),
    .sign_swap   (sw_sign),
    .sign_o      (y_sign),
    .bin_o_dozen (y_dozen),
    .bin_o_unit  (y_unit)
    );

wire       hex_res_en;
wire [3:0] hex3_val, hex2_val, hex1_val, hex0_val;
ALU_Control u_alu_ctrl (
    .clk          (clk),
    .rst_n        (rst_n),
    .pulse_1s     (pulse_1s),
    .mode_swap    (mode_swap_o),
    .sign_swap    (sw_sign),
    .c_flag       (c_flag_o),
    .v_flag       (v_flag_o),
    .z_flag       (z_flag_o),
    .n_flag       (n_flag_o),
    .y_data       (y_data_o),
    .y_sign       (y_sign),
    .y_dozen      (y_dozen),
    .y_unit       (y_unit),
    .current_mode (),
    .hex_en       (hex_res_en),
    .hex3_val     (hex3_val),
    .hex2_val     (hex2_val),
    .hex1_val     (hex1_val),
    .hex0_val     (hex0_val)
    );

Display_Seg seg_hex3 (.in(hex3_val), .en(hex_res_en), .out(HEX3));
Display_Seg seg_hex2 (.in(hex2_val), .en(hex_res_en), .out(HEX2));
Display_Seg seg_hex1 (.in(hex1_val), .en(hex_res_en), .out(HEX1));
Display_Seg seg_hex0 (.in(hex0_val), .en(hex_res_en), .out(HEX0));
/* module ALU_Control(
    input clk,
    input rst_n,
    input pulse_1s,
    input mode_swap,
    input sign_swap,

    input c_flag, // dau ra tu khoi core ALU // unsign, sign swap = 0.
    input v_flag, // signed
    input z_flag,
    input n_flag, 
    input [3:0] y_data,

    input y_sign,
    input [3:0] y_dozen,
    input [3:0] y_unit,

    output reg current_mode, // Mode 0 = hien ket qua,Mode 1 = hien flags
    output hex_en,
    output reg [3:0] hex3_val,
    output reg [3:0] hex2_val,
    output reg [3:0] hex1_val,
    output reg [3:0] hex0_val
); */








endmodule
