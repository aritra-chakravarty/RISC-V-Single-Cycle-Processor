module reg_file(A1,A2,A3,WD3,WE3,CLK,RD1,RD2,RST);

 input CLK,RST,WE3;
 input [4:0] A1,A2,A3;
 input [31:0]WD3;
 
 output [31:0]RD1,RD2;
 
 reg [31:0] register [31:0];

 
 assign RD1=(RST==1'b0)?32'h00000000:register[A1];
 assign RD2=(RST==1'b0)?32'h00000000:register[A2];
 
 always @(posedge CLK)
 begin
    if(WE3)
    begin 
        register[A3]<=WD3;
    end
 end
endmodule

