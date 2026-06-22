module top_module(
    input clk,
    input load,
    input [511:0] data,
    output [511:0] q
); 
    integer i;
    always @(posedge clk)begin
        if(load)begin
            q<=data;
        end else begin
            for(i=0;i<512;i=i+1) begin
                if(i==0)begin
                    q[0]<=(q[0]^q[1])|(q[1]);
                end else if(i==511)begin
                    q[511]<=q[511];
                end else begin
                    q[i]<=(q[i]^q[i+1])|((~q[i-1])&(q[i+1]));
                end
            end
        end
       
        
        
        
    end

endmodule