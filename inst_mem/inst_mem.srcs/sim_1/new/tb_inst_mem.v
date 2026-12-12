`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：从指令寄存器中取出指令
// Create Date: 2026/12/12 19:18:56
//////////////////////////////////////////////////////////////////////////////////


module tb_inst_mem;
    reg [31:0] addr;
    wire [31:0] instr;
    //贴标签，实例化
    inst_mem u_im(
       .addr(addr),
       .instr(instr)
    );
    
    //task相当于定义了一个可以调用的函数
    task check(input [31:0] a, input [31:0] expect);
        begin
            addr = a; #1;
            if(instr !== expect) begin
                $display("fail, addr = %h, instr = %h, expect = %h", a, instr, expect);
            end
            else begin
                $display("success");
            end
        end
    endtask
    //给出一次激励
    initial begin
       check(32'h0, 32'h00700013); 
       check(32'h4, 32'h00200093);
       check(32'h8, 32'hfff08113);
       check(32'hC, 32'h000101b3);
       check(32'h2, 32'h00700013); //不对齐，应读到第一条
       $display("END OF TEST");
       $finish;
    end
endmodule
