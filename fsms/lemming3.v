module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging ); 

    reg[2:0]  state, next_state;
    localparam aahl=3'd0, wal=3'd1, war=3'd2, aahr=3'd3, dl=3'd4, dr=3'd5;

    always @(*)begin
            case(state)
                aahl: next_state=(~ground)? aahl:wal;
            dl: next_state=ground? dl:aahl;
            dr: next_state=ground? dr:aahr;
                aahr: next_state=(~ground)? aahr:war;
            wal: begin
                if(!ground) next_state=aahl;
                else if(dig) next_state=dl;
                else if(bump_left) next_state=war;
                else next_state=wal;
            end
            war: begin
                if(!ground) next_state=aahr;
                else if(dig) next_state=dr;
                else if(bump_right)next_state= wal;
                else next_state= war;
            end
            endcase
    end

            always@(posedge clk or posedge areset)begin
                if(areset) state<=wal;
            else state<= next_state;
            end
            assign walk_left=(state==wal);
            assign walk_right=(state==war);
            assign aaah=((state==aahl)|(state==aahr));
            assign digging=((state==dl)|(state==dr)); 
endmodule