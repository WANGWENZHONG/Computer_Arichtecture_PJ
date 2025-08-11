`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/05/12 21:09:37
// Design Name: 
// Module Name: regfile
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


module regfile(
    input [ 3:0] dstE,
    input [31:0] valE,
    input [ 3:0] dstM,
    input [31:0] valM,
    input [ 3:0] rA,
    output reg [31:0] valA,
    input [ 3:0] rB,
    output reg [31:0] valB,
    input reset,
    input clock,
    output reg [31:0] r0,
    output reg [31:0] r1,
    output reg [31:0] r2,
    output reg [31:0] r3,
    output reg [31:0] r4,
    output reg [31:0] r5
);

always @(posedge clock or posedge reset)
begin
    if (reset)
    begin
        r0 <= 0;
        r1 <= 0;
        r2 <= 0;
        r3 <= 0;
        r4 <= 0;
        r5 <= 0;
    end
    else
    begin
        if (dstE == 0) r0 <= valE;
        else if (dstE == 1) r1 <= valE;
        else if (dstE == 2) r2 <= valE;
        else if (dstE == 3) r3 <= valE;
        else if (dstE == 4) r4 <= valE;
        else if (dstE == 5) r5 <= valE;
        
        if (dstM == 0) r0 <= valM;
        else if (dstM == 1) r1 <= valM;
        else if (dstM == 2) r2 <= valM;
        else if (dstM == 3) r3 <= valM;
        else if (dstM == 4) r4 <= valM;
        else if (dstM == 5) r5 <= valM;
        
        if (rA == 0) valA <= r0;
        else if (rA == 1) valA <= r1;
        else if (rA == 2) valA <= r2;
        else if (rA == 3) valA <= r3;
        else if (rA == 4) valA <= r4;
        else if (rA == 5) valA <= r5;
        
        if (rB == 0) valB <= r0;
        else if (rB == 1) valB <= r1;
        else if (rB == 2) valB <= r2;
        else if (rB == 3) valB <= r3;
        else if (rB == 4) valB <= r4;
        else if (rB == 5) valB <= r5;
    end
end


endmodule