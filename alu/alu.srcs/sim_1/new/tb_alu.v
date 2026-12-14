`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：
// Create Date: 2026/12/14 11:23:13
//////////////////////////////////////////////////////////////////////////////////


module tb_alu;
    reg [31:0] a; //操作数 1（来自寄存器）
    reg [31:0] b; //操作数 2（来自寄存器或立即数）
    reg [3:0] alu_sel; //选择运算类型
    wire [31:0] result; //运算结果
    wire zero; //result 是否等于 0
    
    //实例化贴标签
    alu u_alu(
        .a(a),
        .b(b),
        .alu_sel(alu_sel),
        .result(result),
        .zero(zero)
    );
    task chk(input [31:0] a_in, input [31:0] b_in, input [3:0] sel, input [31:0] expect, input expect_zero);
        begin
            a = a_in; 
            b = b_in;
            alu_sel = sel;
            #1; //留出1ns的赋值时间再判断
            if(result === expect) begin
                $display("pass, sel=%b->%h", sel, result);
            end
            else begin
                $display("fail, result=%h, expect=%h", result, expect);
            end
            //判断zero
            if(zero === expect_zero) begin
                $display("zero test pass");
            end
            else begin
                $display("fail, zero = %b, expect_zero = %b", zero, expect_zero);
            end
        end
    endtask
    initial begin
        //1	ADD
        chk(32'd5, 32'd3, 4'b0000, 32'd8, 0);
        #5;
        //2	SUB
        chk(32'd5, 32'd3, 4'b0001, 32'd2, 0);
        #5;
        //3	AND
        chk(32'h000000F0, 32'h0000003C, 4'b0010, 32'h00000030, 0);
        #5;
        //4	OR
        chk(32'h000000F0, 32'h0000003C, 4'b0011, 32'h000000FC, 0);       
        #5;
        //5	XOR
        chk(32'h000000F0, 32'h0000003C, 4'b0100, 32'h000000CC, 0);
        #5;
        //6	SLL	
        chk(32'd1, 32'd4, 4'b0101, 32'd16, 0);
        #5;
        //7	SRL
        chk(32'h80000000, 32'd4, 4'b0110, 32'h08000000, 0);
        #5;
        //8	SRA
        chk(32'h80000000, 32'd4, 4'b0111, 32'hF8000000, 0);
        #5;
        //9	SLT
        chk(32'hFFFFFFFF, 32'd1, 4'b1000, 32'd1, 0);
        #5;
        //10 SLTU
        chk(32'hFFFFFFFF, 32'd1, 4'b1001, 32'd0, 1);
        #5;
        //11 SUB
        chk(32'd7, 32'd7, 4'h0001, 32'd0, 1);
        #5;
        $display("END OF TEST");
        $finish;
    end
endmodule
