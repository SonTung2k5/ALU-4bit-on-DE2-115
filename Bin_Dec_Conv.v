module Bin_Dec_Conv(
    input [3:0] bin_i, // 0-15, dau vao tu khoi ALU controler , vi du 5 + 4 = -7/9
    input sign_swap,
    output sign_o, // 1 thi LED hien dau -, 0 thi ko hien
    output [3:0] bin_o_dozen, // 0-9
    output [3:0] bin_o_unit
);

wire neg = sign_swap & bin_i[3]; // bat mode co dau
assign sign_o = neg;


wire [3:0] selected_bin_i;
assign selected_bin_i = neg ? (~bin_i + 1'b1) : bin_i;

// neu xet khong dau = 9
assign bin_o_unit = ((selected_bin_i >= 4'd10) ? (selected_bin_i - 4'd10) : (selected_bin_i)); // tach hang don vi
assign bin_o_dozen = (selected_bin_i >= 4'd10) ? (4'd1) : (4'd0);
endmodule