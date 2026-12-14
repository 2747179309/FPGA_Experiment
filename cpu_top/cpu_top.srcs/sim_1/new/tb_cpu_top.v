`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：集成CPU，实现根据指令操作数
// Create Date: 2026/12/14 16:31:59
//////////////////////////////////////////////////////////////////////////////////


module tb_cpu_top;
    reg clk; //时钟
    reg rst_n; //0复位
    // DUT（device under test）输出不能被当作reg做驱动，只能是wire被观测
    wire [31:0] pc; //指令计数器
    wire [31:0] instr; //指令
    wire [31:0] alu_result; //alu计算结果
    wire halted; //遇到ecall时为1 
    //实例化贴标签
    cpu_top u_cpu_top(
        .clk(clk),
        .rst_n(rst_n),
        .pc(pc),
        .instr(instr),
        .alu_result(alu_result),
        .halted(halted)
    );
    //给时钟信号 f=1/10ns = 100MHz
    always #5 clk = ~clk;
    //检查一个寄存器
    task chk_reg(input integer idx, input [31:0] expect);
        begin
            if(u_cpu_top.u_regfile.regs[idx] !== expect) begin
                $display("FAIL: x%0d = %h, expect = %h", idx, u_cpu_top.u_regfile.regs[idx], expect);
            end
            else begin
                $display("PASS: x%0d = %h", idx, u_cpu_top.u_regfile.regs[idx]);
            end
        end
    endtask
    initial begin
        clk = 0; rst_n = 0;
        //保持复位两个周期
        repeat (2) @(posedge clk);
        @(negedge clk) rst_n = 1; //等待clk下降沿停止复位
        wait(halted); //等待所有指令都跑完到ecall
        #1; //再等 1ns，让最后一个写回生效
        //检查9个寄存器
        chk_reg(1, 5);
        chk_reg(2, 3);
        chk_reg(3, 8);
        chk_reg(4, 2);
        chk_reg(5, 32'h12345000);
        chk_reg(6, 0);
        chk_reg(7, 7);
        chk_reg(8, 32'h24);
        chk_reg(9, 0);
        
        $display("END OF TEST");
        $finish;
    end
    //超时保护
    initial begin
        #5000; //最长5us
        if(!halted) begin //没有到达结束指令处
            $display("TIMEOUT: pc = %h, CPU runaway", pc);
        end
        $finish;
    end
endmodule
