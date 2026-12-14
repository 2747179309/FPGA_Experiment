`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：把指令里分散的"常数"，还原成一个完整的 32 位数，交给 ALU 和地址计算用
//////////////////////////////////////////////////////////////////////////////////


module tb_imm_gen;
    reg [31:0] instr; //完整的指令字
    reg [2:0] imm_sel; //选择那种格式（由control给）
    wire [31:0] imm; //拼接好的立即数

    //实例化贴标签
    imm_gen u_imm_gen(
        .instr(instr),
        .imm_sel(imm_sel),
        .imm(imm)
    );
    
    task chk(input [31:0] instr_w, input [2:0] sel, input [31:0] expect);
        begin
            instr = instr_w;
            imm_sel = sel;
            #5; //先让赋值再去比较
            if (imm === expect) begin
                $display("pass, imm_sel = %b -> %h", sel, imm);
            end
            else begin
                $display("fali, imm = %h, expect = %h", imm, expect);
            end
        end
    endtask
    
    initial begin
        //1	I	addi x1, x0, 5
        #5;
        chk(32'h00500093, 3'b000, 32'h00000005);
        
        //2	I（负）	addi x2, x1, -1
        #5;
        chk(32'hFFF08113, 3'b000, 32'hFFFFFFFF);
        
        //3	S	sw x3, 8(x0)
        #5;
        chk(32'h00302423, 3'b001, 32'h00000008);
        
        //4	B	beq x1, x2, 8
        #5;
        chk(32'h00208463, 3'b010, 32'h00000008);
        
        //5	U	lui x5, 0x12345
        #5;
        chk(32'h123452B7, 3'b011, 32'h12345000);
        
        //6	J	jal x1, 8
        #5;
        chk(32'h008000EF, 3'b100, 32'h00000008);
        $display("END OF TEST");
        $finish;
    end
    
endmodule
