`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/05/18 11:54:41
// Design Name: 
// Module Name: alu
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


module alu(
    input wire [31:0] aluA,
    input wire [31:0] aluB,
    input wire [ 3:0] alufun,
    output reg [31:0] valE
    );
    


// 通过 case 语句根据 alufun 的值进行相应的运算
always @(*) begin
    case (alufun)
        4'b0000: valE <= aluA + aluB; // 加法
        4'b0001: valE <= aluA - aluB; // 减法
        4'b0010: valE <= aluA & aluB; // 逻辑与
        4'b0011: valE <= aluA ^ aluB; // 逻辑异或
        default: valE <= valE; // 默认情况下，保持输出
    endcase
end

// 输出结果


endmodule