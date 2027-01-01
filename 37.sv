module top_module (
    input [7:0] a, b, c, d,
    output [7:0] min);//
    wire [7:0] x,y;
    always @(*) begin
        x= (a>b)? b:a;
        y= (x>c)? c:x;
        min = (y>d)?d:y;
    end

    // assign intermediate_result1 = compare? true: false;

endmodule