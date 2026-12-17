module tb_counter4;

reg clk;
reg reset;
wire [3:0] count;

reg [3:0] expected_count;

counter4 uut (
    .clk(clk),
    .reset(reset),
    .count(count)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test
initial begin

    $dumpfile("counter4.vcd");
    $dumpvars(0, tb_counter4);

    reset = 1;
    expected_count = 0;

    #12;
    reset = 0;

    repeat (20) begin

        @(posedge clk);
        expected_count = expected_count + 1'b1;

        #1;

        if (count !== expected_count)
            $display("FAIL Expected=%b Actual=%b",
                      expected_count, count);

        else
            $display("PASS Count=%b", count);

    end

    $finish;

end

endmodule
