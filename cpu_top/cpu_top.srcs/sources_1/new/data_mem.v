`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：使得能够存储16KB的数据，可以进行队列、堆栈、数组的运算
// Create Date: 2026/12/19 14:55:34
//////////////////////////////////////////////////////////////////////////////////


module data_mem(
    input wire clk, //时钟
    input wire [31:0] addr, //字节地址（来自ALU结果）
    input wire [31:0] wd, //要写的数据（来自rd2）
    input wire we, //写使能
    
    input wire [2:0] funct3, //lab10新增，funct3决定读/写一行内存中的几个字节（char,short,int）
    
    output reg [31:0] rdata //读出的数据
    );
    reg [31:0] mem [0:4095]; //4096个32位的内存，共16KB
    
    //lab10新增：把当前字w(32位)，挑出来的字节b(8位)，和半字h(16位)定义好
    wire [31:0] w = mem[addr[13:2]];
    //利用字节偏移addr[1:0]，先把每个字节单独取出来，方便给半字h组合
    wire [7:0] b = (addr[1:0] == 2'b00) ? (w[7:0]):
                   (addr[1:0] == 2'b01) ? (w[15:8]):
                   (addr[1:0] == 2'b10) ? (w[23:16]):(w[31:24]);
    wire [15:0] h = addr[1] ? w[31:16] : w[15:0];           
    
    // TODO 1：写（时序，posedge clk）
    always @(posedge clk) begin
//        if (we) begin
//            mem[addr[13:2]] <= wd; //addr[13:2]也是算好的mem字节下标
//        end
          //lab10新增
          if (we) begin
            case (funct3)
                3'b000: case (addr[1:0]) //写1字节，addr决定要写那一字节,32位的wd是可能空出高位的
                            2'b00: mem[addr[13:2]][7:0] <= wd[7:0]; //写到第一个字节
                            2'b01: mem[addr[13:2]][15:8] <= wd[7:0]; //写到第二个字节
                            2'b10: mem[addr[13:2]][23:16] <= wd[7:0]; //写到第三个字节
                            2'b11: mem[addr[13:2]][31:24] <= wd[7:0]; //写到第四个字节
                        endcase
                3'b001: //写2字节，addr[1]决定要写那两个字节
                    if (addr[1]) mem[addr[13:2]][31:16] <= wd[15:0]; //写到高位两字节
                    else mem[addr[13:2]][15:0] <= wd[15:0]; //写到低位两字节
                3'b010: mem[addr[13:2]] <= wd; //写4字节
            endcase
          end         
    end
    // TODO 2：读（组合）
    always @(*) begin
        //rdata = mem[addr[13:2]];
        //lab10新增, 按照funct3选字节/半字/字，并扩展
        case (funct3) 
            3'b000: rdata = {{24{b[7]}}, b}; //读1字节，符号扩展，lb
            3'b001: rdata = {{16{h[15]}}, h}; //读2字节，符号扩展，lh
            3'b010: rdata = w; //读4字节，lw
            3'b100: rdata = {{24{1'b0}}, b}; //读1字节，零扩展，lbu
            3'b101: rdata = {{16{1'b0}}, h}; //读2字节，零扩展，lhu
        endcase
        
    end
endmodule
