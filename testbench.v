`timescale 1ns / 1ps

module processor_tb;

    reg clock;
    reg [8:0] addr;
    reg wr;
    reg [31:0] wdata;
    reg working;
    wire [31:0] r0;
    wire [31:0] r1;
    wire [31:0] r2;
    wire [31:0] r3;
    wire [31:0] r4;
    wire [31:0] r5;


    // Instantiate the processor module
    processor processor (
        .clock(clock),
        .addr(addr),
        .wr(wr),
        .wdata(wdata),
        .working(working),
        .r0(r0),
        .r1(r1),
        .r2(r2),
        .r3(r3),
        .r4(r4),
        .r5(r5)
    );
    
    initial begin
        // Initialize inputs
        clock = 0;
        addr = 0;
        wr = 1;
        working = 0;
        // Write instructions to memory
        wdata = 32'h10_f00001; // IRMOV $1, %r0
        #20 addr = addr + 1;
        wdata = 32'h10_f1000a; // IRMOV %10, %r1
        #20 addr = addr + 1;
        wdata = 32'h10_f20014; // IRMOV %20, %r2
        #20 addr = addr + 1;
        wdata = 32'h10_f3001e; // IRMOV %30, %r3
        #20 addr = addr + 1;
        wdata = 32'h10_f40028; // IRMOV %40, %r4
        #20 addr = addr + 1;
        wdata = 32'h10_f50032; // IRMOV %50, %r5
        #20 addr = addr + 1;
        wdata = 32'h20_150000; // ADD %r1, %r5
        #20 addr = addr + 1;
        wdata = 32'h41_000065; // SW %r0, %r0, $101
        #20 addr = addr + 1;
        wdata = 32'h41_100066; // SW %r1, %r0, $102
        #20 addr = addr + 1;
        wdata = 32'h41_200067; // SW %r2, %r0, $103
        #20 addr = addr + 1;
        wdata = 32'h40_300065; // LW %r3, %r0, $101
        #20 addr = addr + 1;
        wdata = 32'h40_400066; // LW %r4, %r0 $102
        #20 addr = addr + 1;
        wdata = 32'h40_500067; // LW %r5, %r0, $103
        #20 addr = addr + 1;
        wdata = 32'h21_150000; // SUB %r1, %r5
        #20
        // Start working
        wr = 0;
        working = 1;
        addr = 0; // Processing IRMOV $1, %r0
        #20 addr = addr + 1; // Processing IRMOV %10, %r1
        #20 addr = addr + 1; // Processing IRMOV %20, %r2
        #20 addr = addr + 1; // Processing IRMOV %30, %r3
        #20 addr = addr + 1; // Processing IRMOV %40, %r4
        #20 addr = addr + 1; // Processing IRMOV %50, %r5
        #20 addr = addr + 1; // Processing ADD %r1, %r5
        #20
        #20 addr = addr + 1; // Processing SW %r0, %r0, $101
        #20 addr = addr + 1; // Processing SW %r1, %r0, $102
        #20 addr = addr + 1; // Processing SW %r2, %r0, $103
        #20 addr = addr + 1; // Processing LW %r3, %r0, $101
        #20
        #20 addr = addr + 1; // Processing LW %r4, %r0, $102
        #20
        #20 addr = addr + 1; // Processing LW %r5, %r0, $103
        #20
        #20 // Block
        #20 addr = addr + 1; // Processing SUB %r1, %r5
        #20
        #20
        #20
        #20
        // Execution finished
        working = 0;
    end

    // Toggle clock
    always #10 clock = ~clock;

endmodule



