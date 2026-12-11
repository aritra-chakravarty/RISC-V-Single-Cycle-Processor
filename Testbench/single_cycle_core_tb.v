module single_cycle_core_tb();

reg CLK = 1'b0;
reg RST;

single_cycle_core single_cycle_core(
    .CLK(CLK),
    .RST(RST)
);

initial begin
    $dumpfile("single_cycle_core.vcd");
    $dumpvars(0);
end

always begin
    #50;
    CLK = ~CLK;
end

initial begin
    RST = 1'b0;
    #150;
    RST = 1'b1;
    #500;
    $finish;
end

endmodule