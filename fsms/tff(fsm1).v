module top_module(
    input clk,
    input areset,    // Asynchronous reset to state B
    input in,
    output out);//  

    parameter A=0, B=1; 
    reg state, next_state;

    always @(*) begin    // This is a combinational always block
        if(state==A)begin
            if(in==0)begin
                next_state<=B;
            end else begin
                next_state<=A;
            end
        end else begin
            if (in==0)begin
               next_state<=B; 
            end else begin
                next_state<=A;
            end
        end
    end

    always @(posedge clk, posedge areset) begin    // This is a sequential always block
        if(areset)begin
            next_state<=B;
        end else begin
            next_state<=
        end
    end

    // Output logic
    // assign out = (state == ...);

endmodule