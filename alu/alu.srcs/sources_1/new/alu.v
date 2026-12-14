`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：
// Create Date: 2026/12/14 11:23:13
//////////////////////////////////////////////////////////////////////////////////


module alu(
    input wire [31:0] a, //操作数 1（来自寄存器）
    input wire [31:0] b, //操作数 2（来自寄存器或立即数）
    input wire [3:0] alu_sel, //选择运算类型
    output reg [31:0] result, //运算结果
    output reg zero //result 是否等于 0
    );
    always @(*) begin
        case(alu_sel)
            4'b0000: result = a + b;//ADD	a + b
            4'b0001: result = a - b;//SUB	a - b
            4'b0010: result = a & b;//AND	a & b
            4'b0011: result = a | b;//OR	a | b
            4'b0100: result = a ^ b;//XOR	a ^ b
            4'b0101: result = a << b[4:0];//SLL	a << b[4:0]
            4'b0110: result = a >> b[4:0];//SRL	a >> b[4:0]
            4'b0111: result = $signed(a) >>> b[4:0];//SRA	$signed(a) >>> b[4:0]
            4'b1000: result = $signed(a) < $signed(b);//SLT	($signed(a) < $signed(b)) ? 1 : 0
            4'b1001: result = a < b;//SLTU	(a < b) ? 1 : 0
            default: result = 32'd0; //无效	输出 0
        endcase
        if(result === 0) begin
            zero = 1;
        end
        else begin
            zero = 0;
        end
    end
    
endmodule
