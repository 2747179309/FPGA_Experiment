`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 
// Create Date: 2026/12/12 11:52:29
//////////////////////////////////////////////////////////////////////////////////


module tb_pc;
    reg clk; //系统时钟100MHz
    reg rst_n; //0复位
    wire [31:0] pc; //指向当前指令地址
    integer i;
    
    //打标签接线
    pc u_pc(
        .clk(clk),
        .rst_n(rst_n),
        .pc(pc)    
    );
    
   always #5 clk = ~clk;
   initial begin //begin
       $dumpfile("pc.vcd"); //生成波形文件给 GTKWave
       $dumpvars(0, tb_pc); //生成波形文件给 GTKWave
       clk = 0; rst_n = 0;
       // 让复位保持 2 个上升沿，然后检查 pc == 0
       //# 20; //保持两个时钟上升沿(2个周期)
       repeat (2) @(posedge clk);//用事件等时钟，不用绝对时间
       if(pc == 0) begin
           $display("pc initially reset to 0");
       end
       @(negedge clk)begin //等clk下降沿释放复位，避免冲突
           rst_n = 1; //释放复位
       end
       // 循环 10 次，每拍检查 pc 是否等于 (i+1)*4
           for(i = 0; i < 10; i = i + 1) begin
               @(posedge clk);//等clk的上升沿
               # 1; //多等1ns，让pc先在clk上升沿+4后再用if去比较
               if(pc == (i+1)*4) begin
                   $display("PC+4 succeed"); 
               end else begin 
                   $display("fail,pc=%0d, expected value=%0d", pc,(i+1)*4);
               end
           end
       // 再复位一次，检查pc回到 0
       @(negedge clk) begin //等clk下降沿触发
           rst_n = 0; //触发非阻塞复位，所以还是需要等待1ns再去if判断！
       end
       # 1;
       if(pc == 0) begin
           $display("PC reset to 0 again");
       end
       
       $display("=== END OF TEST ===");
       $finish;
   end
endmodule
