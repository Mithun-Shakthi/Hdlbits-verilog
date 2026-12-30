module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire c1;
    wire [31:0]bxor;
    assign bxor[31:0] = b[31:0] ^ {32{sub}};
    add16 inst1 ( a[15:0] , bxor[15:0], sub , sum[15:0], c1);
    add16 inst2 ( a[31:16] , bxor[31:16], c1 , sum[31:16], 0);

endmodule
