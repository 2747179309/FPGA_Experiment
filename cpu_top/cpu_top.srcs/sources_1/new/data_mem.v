`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：
// Create Date: 2026/12/19 14:55:34
//////////////////////////////////////////////////////////////////////////////////


module data_mem(
    input wire clk, //时钟
    input wire [31:0] addr, //字节地址（来自ALU结果）,addr/4就是内存字节下标，4个字节刚好是32位
    input wire [31:0] wd, //要写的数据（来自rd2）
    input wire we, //写使能
    output reg [31:0] rdata //读出的数据
    );
    reg [31:0] mem [0:4095]; //4096个32位的内存，共16KB
    // TODO 1：写（时序，posedge clk）
    always @(posedge clk) begin
        if (we) begin
            mem[addr[13:2]] <= wd; //addr[13:2]也是算好的mem字节下标
        end
    end
    // TODO 2：读（组合）
    always @(*) begin
        rdata = mem[addr[13:2]];
    end
endmodule
