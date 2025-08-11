`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/05/18 17:56:08
// Design Name: 
// Module Name: lsu
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module lsu(
    input wire clock,
    input wire reset,
    // Signals from top module
    input wire [8:0] addr,
    input wire wr,
    input wire [31:0] wdata,
    input wire working,
    // Signals from front stages
    input wire [31:0] valE, // Write or read address
    input wire [3:0] dstE,  // Register address
    output reg [31:0] valM, // Read value
    output reg [3:0] dstM  // Register address
);

    reg [31:0] memory [0:255]; // RAM with 256 storage units
    reg [15:0] address;
    wire [31:0] valM_ram;
    
    ram lsu_ram (
        .clock(clock),
        .addr(address),
        .wr(wr),
        .wdata(valE),
        .rEn(working),
        .rDat(valM_ram)
    );
    
    always @(*)begin
        valM <= valM_ram;
    end
    
    always @(posedge clock or posedge reset) begin
        if (reset) begin
            valM <= 0;
            dstM <= 0;
        end else begin
            address <= wdata[15:0];
            if (working) begin
                dstM <= dstE;
            end
        end
    end

endmodule
