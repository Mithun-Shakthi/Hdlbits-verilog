module top_module( 
    input [254:0] in,
    output reg [7:0] out );
    integer i;
    reg [7:0] sum;
    always @(*) begin
        sum = 8'd0;
        for (i=0;i<255; i= i+1) begin
            sum = in[i] + sum;
        end
			out= sum;
    end
endmodule