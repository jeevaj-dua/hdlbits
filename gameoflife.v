module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q ); 


integer i,r,c,rr,cc,idx,dr,dc,cnt;

reg[255:0] next_q;

    always @(*) begin
     
            for(i=0;i<256;i=i+1)begin
            r=i/16;
            c=i%16;
            cnt=0;
            for(dr=-1;dr<2;dr=dr+1)begin
                rr=(r+dr+16)%16;
                for(dc=-1;dc<2;dc=dc+1)begin
                    if(~((dc==0)&(dr==0)))
                cc=(c+dc+16)%16;
                idx=(16*rr)+cc;
                cnt=cnt+q[idx];
                end
            end
            case(cnt)
            3:       next_q[i] = 1'b1;
            2:       next_q[i] = q[i];
            default: next_q[i] = 1'b0;

            endcase
            end
        end

    always @(posedge clk)begin
                if(load)begin
            q<=data;
        end
        else q<=next_q;
    end

    
endmodule
