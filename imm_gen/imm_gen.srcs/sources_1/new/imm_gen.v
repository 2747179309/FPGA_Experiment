`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：把指令里分散的"常数"，还原成一个完整的 32 位数，交给 ALU 和地址计算用
//////////////////////////////////////////////////////////////////////////////////


module imm_gen(
    input wire [31:0] instr, //完整的指令字
    input wire [2:0] imm_sel, //选择那种格式（由control给）
    output reg [31:0] imm //拼接好的立即数
    );
    
    always @(*) begin
        case (imm_sel)
            // I 型, 高12位常数
            3'b000: imm = {{20{instr[31]}}, instr[31:20]}; //20{instr[31]}重复20次后拼接
            // S 型, 高7位常数
            3'b001: imm = {{20{instr[31]}}, instr[31:25], instr[11:7]}; 
            // B 型，常数instr[31] + instr[7] + instr[30:25] + instr[11:8] + 1'b0
            3'b010: imm = {{19{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0};
            // U 型, 高20位常数, 补低12位0
            3'b011: imm = {instr[31:12], 12'b0};
            // J 型 
            3'b100: imm = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};
            default: imm = 32'd0;
        endcase
    end
    
endmodule
