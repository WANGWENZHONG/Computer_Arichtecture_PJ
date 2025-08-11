`timescale 1ns / 1ps


module processor(
    input clock,
    input [8:0] addr,
    input wr,
    input [31:0] wdata,
    input working,
    output wire [31:0] r0,
    output wire [31:0] r1,
    output wire [31:0] r2,
    output wire [31:0] r3,
    output wire [31:0] r4,
    output wire [31:0] r5
);
    
wire [31:0] rData;
wire [31:0] valE;
wire [31:0] valA;
wire [31:0] valB;
reg addr_change;
reg [8:0] addr_prev;
reg [3:0] dstM;
reg [31:0] valM;
reg [3:0] dstE;
reg [3:0] dstE_act;
reg [3:0] rA;
reg [3:0] rB;
reg [3:0] alufun;
reg [3:0] alufun_act;
reg lsu_wr;
reg lsu_working;
reg [31:0] lsu_valA;
wire [31:0] lsu_valM;
wire [3:0] lsu_dstM;

    regfile regfile(
        .dstE(dstE_act),  // Not used in this task
        .valE(valE),  // Not used in this task
        .dstM(dstM), // Connect dstM from processor to dstM in regfile
        .valM(valM), // Connect valM from processor to valM in regfile
        .rA(rA),
        .valA(valA),
        .rB(rB),
        .valB(valB),
        .reset(reset), // Not used in this task
        .clock(clock),
        .r0(r0),
        .r1(r1),
        .r2(r2),
        .r3(r3),
        .r4(r4),
        .r5(r5)
    );

    ram ram (
        .clock(clock),
        .addr(addr),
        .wr(wr),
        .wdata(wdata),
        .rEn(working),
        .rDat(rData)
    );

    alu alu(
        .aluA(valA),
        .aluB(valB),
        .alufun(alufun_act),
        .valE(valE)
    );
    
    lsu lsu(
        .clock(clock),
        .reset(),
        .addr(),
        .wr(lsu_wr),
        .wdata(rData),
        .working(lsu_working),
        .valE(lsu_valA), // Write or read address
        .dstE(dstE), // Register address
        .valM(lsu_valM), // Read value
        .dstM(lsu_dstM) // Register address
    );

initial begin
    addr_prev <= 0;
    addr_change <= 0;
end

always @(posedge clock) begin
    if(addr != addr_prev)begin
        addr_change <= 1;
    end
    else begin
    addr_change <= 0;
    end
    addr_prev <= addr;
    if (working) begin
            rA <= rData[23:20];
            rB <= rData[19:16];
            alufun <= 4'b1111;
            alufun_act <= alufun;
        if (rData[31:28] == 1 && rData[27:24] == 0) begin
            dstM <= rData[19:16];
            valM <= rData[15:0];
        end
        else if(rData[31:28]==2 && rData[27:24]==0 && addr_change) begin
            dstE_act <= rData[23:20];
            alufun <= 0;
            alufun_act <= alufun;
        end
        
        else if(rData[31:28]==2 && rData[27:24]==1 && addr_change) begin
            dstE = rData[23:20];
            alufun <= 1;
            alufun_act <= alufun;
        end
        
        else if(rData[31:28]==3 && rData[27:24]==2 && addr_change) begin
            dstE = rData[23:20];
            alufun <= 2;
            alufun_act <= alufun;
        end
        
        else if(rData[31:28]==3 && rData[27:24]==3 && addr_change) begin
            dstE = rData[23:20];
            alufun <= 3;
            alufun_act <= alufun;
        end

        else if(rData[31:28]==4 && rData[27:24]==0) begin
            dstE = rData[23:20];
            if (dstE == 0) lsu_valA <= r0;
            else if (dstE == 1) lsu_valA <= r1;
            else if (dstE == 2) lsu_valA <= r2;
            else if (dstE == 3) lsu_valA <= r3;
            else if (dstE == 4) lsu_valA <= r4;
            else if (dstE == 5) lsu_valA <= r5;
            lsu_wr <= 0;
            lsu_working <= 1;
            dstM <= lsu_dstM;
            valM <= lsu_valM;
        end

        else if(rData[31:28]==4 && rData[27:24]==1) begin
            dstE = rData[23:20];
            if (dstE == 0) lsu_valA <= r0;
            else if (dstE == 1) lsu_valA <= r1;
            else if (dstE == 2) lsu_valA <= r2;
            else if (dstE == 3) lsu_valA <= r3;
            else if (dstE == 4) lsu_valA <= r4;
            else if (dstE == 5) lsu_valA <= r5;
            lsu_wr <= 1;
            lsu_working <= 0;
            dstM <= lsu_dstM;
            valM <= lsu_valM;
        end
    end
end

endmodule
