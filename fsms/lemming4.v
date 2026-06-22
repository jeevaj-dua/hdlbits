module top_module(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging
);

parameter wal=0, war=1, fal=2, far=3, dl=4, dr=5, dead=6;

reg[2:0] state, next;
reg[4:0] cnt;

always @(*)begin
case(state)
wal: begin
    if(!ground) next=fal;
    else if(dig) next=dl;
    else if (bump_left)next=war;
    else wal;
end
war: begin
if(!ground) next=far;
    else if(dig) next=dr;
    else if (bump_right)next=wal;
    else war;
end
fal: next=ground?((cnt>20)? dead:wal):fal;
far: next=ground?((cnt>20)? dead:war):far;
dl: next=(ground)? dl:fal;
dr: next=(ground)? dr:far;
dead: next=dead;
endcase


end

always @(posedge clk or posedge areset)begin

if(areset)state<=wal;
else state<=next;

end

assign walk_left=(state==wal);
assign walk_right=(state==war);
assign aaah=((state==aahl)|(state==aahr));
assign digging=((state==dl)|(state==dr));

endmodule