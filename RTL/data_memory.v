module Data_Memory(rst,A, WD, clk, WE, RD);

    input [31:0] A, WD;
    input rst,clk, WE;

    output [31:0] RD;

    reg [31:0] Data_MEM [1023:0];

    
   

    
    always @(posedge clk)
    begin
        if (WE)
        begin
            Data_MEM[A] <= WD;
        end
    end
    
    assign RD = (~rst) ? 32'd0:Data_MEM[A];

endmodule