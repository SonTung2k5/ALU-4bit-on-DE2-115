module freq_div(
    input clk,
    input rst_n,
    output clk_div_o
);

parameter clk_freq_source = 50000000;
parameter clk_freq_des = 1; // tao ra chu ky 1s
parameter clk_ratio = clk_freq_source/clk_freq_des; // 50M
parameter counter_max = clk_ratio - 1; // 0 - 49M
parameter counter_max_bitwidth = $clog2(counter_max); // 26 bit

reg [counter_max_bitwidth-1:0] cnt;

always@(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        cnt <= {counter_max_bitwidth{1'b0}}; // 26 bit 0
    else if (cnt < counter_max)
        cnt <= cnt + 1;
    else 
        cnt = {counter_max_bitwidth{1'b0}}; // reset về 0
end
assign clk_div_o = (cnt == counter_max); // xuat ra xung neu thoa man

endmodule



