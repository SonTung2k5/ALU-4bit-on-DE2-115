module ALU_Control(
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
);

// Doi mode
always@(posedge clk or negedge rst_n) begin
    if(~rst_n)
        current_mode = 1'b0;
    else if (!mode_swap && pulse_1s)
            current_mode <= ~current_mode;
end

// Nhap nhay LED
reg blink_state;
always @(posedge clk or negedge rst_n) begin
    if (~rst_n)
        blink_state <= 1'b1;
    else if (pulse_1s)
            blink_state <= ~blink_state; // Đảo trạng thái tắt/bật mỗi 1 giây
       
end

assign hex_en = v_flag ? blink_state : 1'b1;

// 

always@(current_mode or y_sign or y_unit or y_dozen or c_flag or v_flag or z_flag or n_flag) begin
    if(current_mode == 0) begin // mode 0
        hex3_val = 4'd15;
        hex2_val = 4'd15;

        if(y_sign) begin
            hex1_val = 4'd10;
            hex0_val = y_unit;
        end
        else begin 
            hex1_val = y_dozen;
            hex0_val = y_unit;
        end
    end else begin // mode 1 
        hex3_val = {3'b000, c_flag}; // HEX3: Cờ C (0 hoặc 1)
        hex2_val = {3'b000, v_flag}; // HEX2: Cờ V (0 hoặc 1)
        hex1_val = {3'b000, z_flag}; // HEX1: Cờ Z (0 hoặc 1)
        hex0_val = {3'b000, n_flag};
    end

end



endmodule