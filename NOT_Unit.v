module Inverter_Unit (
    input [3:0] a,
    input [3:0] b,
    input sel0,
    input sel1, 
    output [3:0] A_o,
    output [3:0] B_o

);
    wire [3:0] invA, invB;
    assign invA = ~a;
    assign invB = ~b;

    assign A_o = (sel0 ? invA : a);
    assign B_o = (sel1 ? invB : b);
    
endmodule