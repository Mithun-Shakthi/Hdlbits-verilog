module add1 ( input a, input b, input cin, output sum, output cout);
    assign sum = a^b^cin;
    assign cout = (a&b) | ((a^b)&cin);
endmodule

module mux ( input [15:0]a, input [15:0] b, input sel, output [15:0] sum);
    assign sum = (sel)?b:a;
endmodule

module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire c1;
    wire [15:0] sum1,sum2;
    add16 inst1 ( a[15:0] , b[15:0], 0, sum[15:0], c1);
    add16 inst2 ( a[31:16] , b[31:16], 0, sum1[15:0], 0);
    add16 inst3 ( a[31:16] , b[31:16], 1, sum2[15:0], 0);
    mux inst4 ( sum1 [15:0], sum2 [15:0], c1, sum[31:16]);
    

endmodule