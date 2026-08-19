module ALU_Mux(
    input [3:0] in_AU,
    input [3:0] in_LU,
    input c_out, // co C
    input v_in, // co v_out tu au
    input sel3,
    output c_flag,
    output v_flag,
    output z_flag,
    output n_flag,
    output [3:0] y_data
);
assign y_data = sel3 ? in_LU: in_AU; // chon ra y data

// flags
assign c_flag = sel3 ? 1'b0: c_out; // carry out flag
assign z_flag = (y_data == 4'b0000);
assign n_flag = y_data[3];
assign v_flag = sel3 ? 1'b0: v_in;






endmodule

