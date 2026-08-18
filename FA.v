module FA(
    input [3:0] a,
    input [3:0] b,
    input c_in,
    output reg [3:0] sum,
    output reg c_out 
);

    always @(a or b or c_in) 
    begin
        {c_out, sum} = a + b + c_in;
    end
endmodule

