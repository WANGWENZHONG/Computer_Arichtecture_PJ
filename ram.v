`timescale 1ns / 1ps


module ram(
    input clock, // Clock
    input [8:0] addr, // Read/write address
    input wr, // Write enable
    input [31:0] wdata, // Write data
    input rEn, // Read enable
    output reg[31:0] rDat // Read data =line:arch:synchram:rDatB
    );
    
reg [31:0] memory [0:255]; // Memory with 256 storage units

always @(posedge clock) begin
    if (wr) begin
        memory[addr] <= wdata; // Write data to memory at address addr
    end
    else if (rEn) begin
        rDat <= memory[addr]; // Read data from memory at address addr
    end
end

    
endmodule