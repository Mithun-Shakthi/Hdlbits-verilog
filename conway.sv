module top_module(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q );
    reg [255:0] cur;
    integer r, c, r_up, r_down, c_up, c_down, count;
    always @(posedge clk) begin
        if(load)
            q<= data;
        else begin
            cur= q;
            for(r=0;r<16;r=r+1) begin
                for(c=0;c<16;c=c+1) begin
            r_up = (r==0)?15:r-1;
            c_up = (c==0)?15:c-1;
            r_down = (r==15)?0:r+1;
            c_down = (c==15)?0:c+1;
            count = cur[r*16 + c_up] + cur[r*16 + c_down] +  cur[r_up*16 + c] + cur[r_up*16 + c_up] + cur[r_up*16 + c_down] +  cur[r_down*16 + c] + cur[r_down*16 + c_up] + cur[r_down*16 + c_down];
            if(count ==2)
                q[r*16 + c] <=cur [r*16 + c];
            else if (count ==3)
                q[r*16 + c] <=1;
            else
                q[r*16 + c] <=0;
                end
			end
        end
    end
endmodule
