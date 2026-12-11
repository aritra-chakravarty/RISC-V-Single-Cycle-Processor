module mac_unit(
    input [31:0]A,
    input [31:0]B,
    output reg [63:0] acc,
    input CLK,
    input RST,
    input enable
);
 always @ (posedge CLK) 
 begin
    if (RST)
     acc <= 64'b0;

    else if(enable)
     acc<=acc+(A*B);
 end

 
endmodule