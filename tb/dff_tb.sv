`timescale 1ns / 1ps

module dff_tb;

    // Signals
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate DUT
    dff dut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        rst_n = 0;
        d = 0;
        #10;  // Wait for reset

        // Release reset
        rst_n = 1;
        #10;

        // Apply test vectors
        repeat (100) begin
            d = $random % 2;
            #10;
        end

        // Test reset during operation
        d = 1;
        #10;
        rst_n = 0;
        #10;
        rst_n = 1;
        #10;

        // Finish simulation
        $finish;
    end

    // Monitor
    initial begin
        $monitor("Time: %0t, clk: %b, rst_n: %b, d: %b, q: %b", $time, clk, rst_n, d, q);
    end

endmodule