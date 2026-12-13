`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：能够根据指令写入寄存器或读取寄存器的值
// Create Date: 2026/12/13 08:47:12
//////////////////////////////////////////////////////////////////////////////////


module regfile(
    input wire clk, //系统时钟
    input wire rst_n, //低有效复位（把 32 个寄存器清零）
    input wire [4:0] rs1, //读地址 1
    input wire [4:0] rs2, //读地址 2
    input wire [4:0] rd, //写地址
    input wire [31:0] wd, //写数据
    input wire we, //写使能
    output reg [31:0] rd1, //寄存读到的数据1
    output reg [31:0] rd2 //寄存读到的数据2
    );
    reg [31:0] regs [0:31]; 
    integer i;
    // TODO 1：写端口（时序，posedge clk）
    //   复位时把 32 个寄存器清零（需要 for 循环）
    //   we=1 且 rd≠0 时写入
    always @(posedge clk, negedge rst_n) begin
        if (rst_n == 0) begin //复位，寄存器清零
            for (i = 0; i < 32; i = i+1) begin
                regs[i] <= 0;
            end
        end
        else if (we == 1 && rd != 0) begin //写入对应寄存器地址的数据
            regs[rd] <= wd;
        end            
    end
    // TODO 2：读端口 1（组合，x0 保护）
    // TODO 3：读端口 2
    // TODO 4：想清楚 rd1/rd2 用 assign 还是 always —— 影响端口类型！
    always @(*) begin //读是组合逻辑随时可读
        // 读取写入regs的数据
        // 设计为寄存器的地址为0处永远是0，方便取立即数
        rd1 = (rs1!=0) ? regs[rs1]:0;
        rd2 = (rs2!=0) ? regs[rs2]:0;
    end    
endmodule
