`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：给各种模块下发控制信号
// Create Date: 2026/12/14 13:44:27
//////////////////////////////////////////////////////////////////////////////////


module tb_control;
    reg [31:0] instr; //输入指令
    wire reg_write; //控制regfile,是否写回寄存器
    wire alu_src; //控制ALU的B口,0 = 用 rs2，1 = 用立即数
    wire [3:0] alu_sel; //控制alu,做哪种运算
    wire [2:0] imm_sel; //控制立即数生成器imm_gen,用哪种立即数格式
    wire mem_write; //写内存data_mem
    wire mem_read; //读内存data_mem
    wire [1:0] wb_sel; //写回多路器,00=ALU结果 01=内存 10=PC+4 11=立即数
    wire branch; //控制指令计数器PC逻辑,这是条件分支
    wire branch_ne; //控制指令计数器PC逻辑,1 = BNE（zero 取反）
    wire jump; //控制指令计数器PC逻辑,无条件跳转（jal）
    // 打包顺序（高位在左）
    wire [15:0] ctrl = {reg_write, alu_src, alu_sel, imm_sel,
                     mem_write, mem_read, wb_sel,
                     branch, branch_ne, jump};
    //实例化贴标签
    control u_control(
        .instr(instr),
        .reg_write(reg_write),
        .alu_src(alu_src),
        .alu_sel(alu_sel),
        .imm_sel(imm_sel),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .wb_sel(wb_sel),
        .branch(branch),
        .branch_ne(branch_ne),
        .jump(jump)
        //没有这个示例化.ctrl(ctrl)
    );
    
    task chk(input [31:0] instr_w, input [15:0] expect);
        begin
            instr = instr_w;
            #1; //留出1ns赋值
            if(ctrl === expect) begin
                $display("pass, instr=%h->ctrl=%h", instr, ctrl);
            end
            else begin
                $display("fail, ctrl=%h, expect=%h", ctrl, expect);
            end
        end
    endtask
    
    initial begin
        //1	add x3,x1,x2
        chk(32'h002081B3, 16'h8000);
        #5;
        //2	sub x3,x1,x2
        chk(32'h402081B3, 16'h8400);
        #5;
        //3	and x3,x1,x2
        chk(32'h0020F1B3, 16'h8800);
        #5;
        //4	xor x3,x1,x2
        chk(32'h0020C1B3, 16'h9000);
        #5;
        //5	addi x1,x0,5
        chk(32'h00500093, 16'hC000);
        #5;
        //6	lw x5,8(x6)
        chk(32'h00832283, 16'hC028);
        #5;
        //7	sw x7,12(x8)
        chk(32'h00742623, 16'h40C0);
        #5;
        //8	beq x1,x2,8
        chk(32'h00208463, 16'h0504);
        #5;
        //9	bne x1,x2,8
        chk(32'h00209463, 16'h0506);
        #5;
        //10 lui x5,0x12345
        chk(32'h123452B7, 16'hC198);
        #5;
        //11 jal x1,8
        chk(32'h008000EF, 16'h8211);
        #5;
        // I 型 9 条
        chk(32'h00502093, 16'hE000);   // slti  x1,x0,5
        chk(32'h00503093, 16'hE400);   // sltiu x1,x0,5
        chk(32'h00504093, 16'hD000);   // xori  x1,x0,5
        chk(32'h00506093, 16'hCC00);   // ori   x1,x0,5
        chk(32'h00507093, 16'hC800);   // andi  x1,x0,5
        chk(32'h00401093, 16'hD400);   // slli  x1,x0,4
        chk(32'h00405093, 16'hD800);   // srli  x1,x0,4
        chk(32'h40405093, 16'hDC00);   // srai  x1,x0,4
        chk(32'hFFF00093, 16'hC000);   // addi x1,x0,-1
        $display("END OF TEST");
        $finish;
    end
endmodule
