`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 
// Create Date: 2026/12/12 11:52:29
//////////////////////////////////////////////////////////////////////////////////

//RISC-V 是 32 位指令集，每条指令占 4 个字节.PC 是"字节地址"，不是"指令序号"
//PC = PC + 4

module pc(
    input wire clk, //系统时钟100MHz
    input wire rst_n,//0复位
    output reg [31:0] pc//指向当前指令地址
    );
    
    //每当 clk 上升沿，或者 rst_n 下降沿，就执行一次块里的代码。
    always @(posedge clk or negedge rst_n) begin 
        if(rst_n == 0)
            pc <= 0;    
        else pc <= pc + 4;
        end
endmodule
