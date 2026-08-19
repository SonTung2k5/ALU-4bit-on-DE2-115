module LU (
    input [3:0] a,
    input [3:0] b,
    input sel0,
    input sel2,
    output [3:0] y
); 

    wire [3:0] y1, y2, y3, y4;
    assign y1 = a & b;
    assign y2 = a | b;
    assign y3 = a ^ b;
    assign y4 = b;
    
    assign y = sel2 ? (sel0 ? y4 : y3) : ((sel0 ? y2 : y1));

endmodule