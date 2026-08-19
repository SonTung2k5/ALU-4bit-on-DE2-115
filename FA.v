module FA(
    input [3:0] a,
    input [3:0] b,
    input c_in,
    output reg [3:0] sum,
    output reg c_out, 
    output v_out
);

    always @(a or b or c_in) 
    begin
        {c_out, sum} = a + b + c_in;
    end

    assign v_out = (a[3] == b[3]) && (sum[3] != a[3]);

endmodule

