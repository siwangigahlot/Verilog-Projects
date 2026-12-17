module tb_mux4;

reg [3:0] I;
reg [1:0] S;
wire Y;

mux4 uut (
    .I(I),
    .S(S),
    .Y(Y)
);

initial begin

    I = 4'b1010;

    S = 2'b00;
    #10;

    S = 2'b01;
    #10;

    S = 2'b10;
    #10;

    S = 2'b11;
    #10;

    $finish;

end

initial begin
    $dumpfile("mux4to1.vcd");
    $dumpvars(0, tb_mux4);
end

initial begin
    $monitor("Time=%0t I=%b S=%b Y=%b",
              $time, I, S, Y);
end

endmodule
