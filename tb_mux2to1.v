
module tb_mux2to1;

reg A, B, S;
wire Y;

reg expected_y;

integer i;
integer pass_count;
integer fail_count;

// Instantiate the Design Under Test
mux2to1 dut (
    .A(A),
    .B(B),
    .S(S),
    .Y(Y)
);

initial begin

    // Initialize counters
    pass_count = 0;
    fail_count = 0;

    // Create waveform
    $dumpfile("mux.vcd");
    $dumpvars(0, tb_mux2to1);

    // Apply all 8 input combinations
    for (i = 0; i < 8; i = i + 1) begin

        {S, A, B} = i;

        // Wait for circuit response
        #10;

        // Calculate expected output
        if (S == 1'b0)
            expected_y = A;
        else
            expected_y = B;

        // Compare actual and expected outputs
        if (Y === expected_y) begin
            $display("PASS: S=%b A=%b B=%b Y=%b",
                     S, A, B, Y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: S=%b A=%b B=%b Expected=%b Actual=%b",
                     S, A, B, expected_y, Y);
            fail_count = fail_count + 1;
        end

    end

    // Display final result
    $display("--------------------------------");
    $display("Total PASS = %0d", pass_count);
    $display("Total FAIL = %0d", fail_count);
    $display("--------------------------------");

    $finish;

end

endmodule
