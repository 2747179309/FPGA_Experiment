`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：从指令寄存器中取出指令
// Create Date: 2026/12/12 19:18:56
//////////////////////////////////////////////////////////////////////////////////


module inst_mem(
    input wire [31:0] addr, //来自 PC 的字节地址
    output wire [31:0] instr //读出的指令
    );
    reg [31:0] mem[0:1023]; //1024个能存32位指令的内存抽屉
    initial begin
        $readmemh("D:/26/IC/Verilog/experiments/inst_mem/prog.hex", mem); //从文本文件读十六进制
    end
    //把 addr 换算成下标，并输出所指向的指令放到instr中
    assign instr = mem[addr[11:2]]; //指令集规定除低二位后的10位为索引位=addr/4
endmodule
