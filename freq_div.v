module freq_div(
    input clk,
    input rst_n,
    output clk_div_o
);

parameter CLK_FREQ_SOURCE = 50000000;
parameter CLK_FREQ_DES = 1; // tao ra chu ky 1s
parameter CLK_RATIO = CLK_FREQ_SOURCE/CLK_FREQ_DES; // 50M
parameter COUNTER_MAX = CLK_RATIO - 1; // 0 - 49M
parameter COUNTER_MAX_BITWIDTH = $clog2(COUNTER_MAX); // 26 bit

reg [COUNTER_MAX_BITWIDTH-1:0] cnt;

always@(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        cnt <= {COUNTER_MAX_BITWIDTH{1'b0}}; // 26 bit 0
    else if (cnt < COUNTER_MAX)
        cnt <= cnt + 1;
    else 
        cnt = {COUNTER_MAX_BITWIDTH{1'b0}}; // reset về 0
end
assign clk_div_o = (cnt == COUNTER_MAX); // xuat ra xung neu thoa man

endmodule



