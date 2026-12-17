`timescale 1ns/1ns
module shift_register_tb;

    reg clk;
    reg reset;
    reg data_in;
    wire data_out;
    wire [3:0] reg_content;

    // Instantiate DUT
    shift_register uut (
        .clk(clk),
        .reset(reset),
        .data_in(data_in),
        .data_out(data_out),
        .reg_content(reg_content)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test stimulus
    initial begin
        reset = 1;
        data_in = 0;
        #20;

        reset = 0;
        #10;

        // Test 1: 1011
        data_in = 1; #10;
        data_in = 0; #10;
        data_in = 1; #10;
        data_in = 1; #10;

        // Test 2: 0101
        data_in = 0; #10;
        data_in = 1; #10;
        data_in = 0; #10;
        data_in = 1; #10;

        // Apply reset
        reset = 1; #10;
        reset = 0; #10;

        // Test 3: 1111
        data_in = 1; #40;

        #20;
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t reset=%b data_in=%b data_out=%b reg_content=%b",
                 $time, reset, data_in, data_out, reg_content);
    end

    // Generate waveform file
    initial begin
        $dumpfile("shiftreg.vcd");
        $dumpvars(0, shift_register_tb);
    end

endmodule
EOF
