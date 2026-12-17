module tb_d_ff;

reg clk;
reg reset;
reg d;
wire q;

d_ff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Stimulus
initial begin

    $dumpfile("d_ff.vcd");
    $dumpvars(0, tb_d_ff);

    reset = 1;
    d = 0;

    #12;
    reset = 0;

    #3;
    d = 1;

    #10;
    d = 0;

    #10;
    d = 1;

    #10;
    $finish;

end

initial begin
    $monitor("Time=%0t clk=%b reset=%b d=%b q=%b",
             $time, clk, reset, d, q);
end

endmodule
