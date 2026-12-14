`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：给各种模块下发控制信号
// Create Date: 2026/12/14 13:44:27
//////////////////////////////////////////////////////////////////////////////////


module control(
    input wire [31:0] instr, //输入指令
    output reg reg_write, //控制regfile,是否写回寄存器
    output reg alu_src, //控制ALU的B口,0 = 用 rs2，1 = 用立即数
    output reg [3:0] alu_sel, //控制alu,做哪种运算
    output reg [2:0] imm_sel, //控制立即数生成器imm_gen,用哪种立即数格式
    output reg mem_write, //写内存data_mem
    output reg mem_read, //读内存data_mem
    output reg [1:0] wb_sel, //写回多路器,00=ALU结果 01=内存 10=PC+4 11=立即数
    output reg branch, //控制指令计数器PC逻辑,这是条件分支
    output reg branch_ne, //控制指令计数器PC逻辑,1 = BNE（zero 取反）
    output reg jump //控制指令计数器PC逻辑,无条件跳转（jal）
    );
    always @(*) begin
        // TODO 1：先给 11 个信号赋默认值（防锁存器）
        reg_write = 1'b0;
        alu_src = 1'b0;
        alu_sel = 4'b0;
        imm_sel = 3'b0;
        mem_write = 1'b0;
        mem_read = 1'b0;
        wb_sel = 2'b0;
        branch = 1'b0;
        branch_ne = 1'b0;
        jump = 1'b0;
        // TODO 2：case (instr[6:0]) 分大类
        case(instr[6:0])
            7'b0110011:
                // TODO 3：R/I 型内部再 case (instr[14:12]) 细分
                case(instr[14:12])
                    3'b000: 
                        // TODO 4：add/sub、srl/sra 用 instr[30] 区分
                        if(instr[30] === 0) begin //add
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                        else begin //subtract
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0001;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b111: //and
                        begin
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0010;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b110: //or
                        begin
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0011;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b100: //xor
                        begin
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0100;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b001: //sll
                        begin
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0101;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b101:
                        if(instr[30] === 0) begin //srl
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0110;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                        else begin //sra
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b0111;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b010: //slt
                        begin
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b1000;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                    3'b011: //sltu
                        begin
                            reg_write = 1'b1;
                            alu_src = 1'b0;
                            alu_sel = 4'b1001;
                            imm_sel = 3'b0;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b0;
                            branch = 1'b0;
                            branch_ne = 1'b0;
                            jump = 1'b0;
                        end
                endcase
            7'b0010011://I 型算术：格式（立即数在 [31:20]）
                begin
                     reg_write = 1'b1;         // 要写回
                     alu_src   = 1'b1;         // B 口用立即数（和 R 型的唯一区别）
                     //imm_sel保持默认 000（I型）
                     case (instr[14:12])
                        3'b000: alu_sel = 4'b0000;// addi
                        3'b010: alu_sel = 4'b1000;// slti
                        3'b011: alu_sel = 4'b1001;// sltiu
                        3'b100: alu_sel = 4'b0100;// xori
                        3'b110: alu_sel = 4'b0011;// ori
                        3'b111: alu_sel = 4'b0010;// andi
                        3'b001: alu_sel = 4'b0101;// slli
                        3'b101: alu_sel = instr[30] ? 4'b0111 : 4'b0110;// srai : srli
                    endcase
                end
            7'b0000011://lw
                begin
                    if(instr[14:12] === 3'b010) begin 
                        reg_write = 1'b1;
                        alu_src = 1'b1;
                        alu_sel = 4'b0000;
                        imm_sel = 3'b0;
                        mem_write = 1'b0;
                        mem_read = 1'b1;
                        wb_sel = 2'b01;
                        branch = 1'b0;
                        branch_ne = 1'b0;
                        jump = 1'b0;
                    end
                end
            7'b0100011://sw
                begin
                    if(instr[14:12] === 3'b010) begin 
                        reg_write = 1'b0;
                        alu_src = 1'b1;
                        alu_sel = 4'b0000;
                        imm_sel = 3'b001;
                        mem_write = 1'b1;
                        mem_read = 1'b0;
                        wb_sel = 2'b00;
                        branch = 1'b0;
                        branch_ne = 1'b0;
                        jump = 1'b0;
                    end
                end
            7'b1100011:
                begin
                    if(instr[14:12] === 3'b0) begin //beq
                        reg_write = 1'b0;
                        alu_src = 1'b0;
                        alu_sel = 4'b0001;
                        imm_sel = 3'b010;
                        mem_write = 1'b0;
                        mem_read = 1'b0;
                        wb_sel = 2'b00;
                        branch = 1'b1;
                        branch_ne = 1'b0;
                        jump = 1'b0;
                    end
                    else if(instr[14:12] === 3'b001) begin //bne
                            reg_write = 1'b0;
                            alu_src = 1'b0;
                            alu_sel = 4'b0001;
                            imm_sel = 3'b010;
                            mem_write = 1'b0;
                            mem_read = 1'b0;
                            wb_sel = 2'b00;
                            branch = 1'b1;
                            branch_ne = 1'b1;
                            jump = 1'b0;
                    end
                end
            7'b0110111://lui
                begin
                    reg_write = 1'b1;
                    alu_src = 1'b1;
                    alu_sel = 4'b0000;
                    imm_sel = 3'b011;
                    mem_write = 1'b0;
                    mem_read = 1'b0;
                    wb_sel = 2'b11;
                    branch = 1'b0;
                    branch_ne = 1'b0;
                    jump = 1'b0;
                end
            7'b1101111://jal
                begin
                    reg_write = 1'b1;
                    alu_src = 1'b0;
                    alu_sel = 4'b0000;
                    imm_sel = 3'b100;
                    mem_write = 1'b0;
                    mem_read = 1'b0;
                    wb_sel = 2'b10;
                    branch = 1'b0;
                    branch_ne = 1'b0;
                    jump = 1'b1;
                end
        endcase        
    end
endmodule
