module prg_counter(PC_Next,PC,CLK,RST);

   input[31:0]PC_Next;
   input RST;
   input CLK;
   output reg [31:0] PC;
always @(posedge CLK)
begin
if(RST==1'b0)
begin 
 PC<=32'h00000000;
end
else
begin
 PC<=PC_Next;
end
end
endmodule
