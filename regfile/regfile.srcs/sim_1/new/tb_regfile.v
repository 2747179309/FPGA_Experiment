`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU & UoE
// Engineer: Haonan Wang
// 目的：能够根据指令写入寄存器或读取寄存器的值
// Create Date: 2026/12/13 08:47:12
//////////////////////////////////////////////////////////////////////////////////


module tb_regfile;
    reg clk; //系统时钟
    reg rst_n; //低有效复位（把 32 个寄存器清零）
    reg [4:0] rs1; //读地址 1
    reg [4:0] rs2; //读地址 2
    reg [4:0] rd; //写地址
    reg [31:0] wd; //写数据
    reg we; //写使能
    wire [31:0] rd1; //寄存读到的数据1
    wire [31:0] rd2; //寄存读到的数据2
    //实例化贴标签
    regfile u_regfile( 
        .clk(clk),
        .rst_n(rst_n),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .wd(wd),
        .we(we),
        .rd1(rd1),
        .rd2(rd2)
    );
    always #5 clk = ~clk; //用always触发clk信号
    //写入寄存器
    task wr(input [4:0] a, input [31:0] d); 
        begin
           rd = a; wd = d; we = 1;
           @(posedge clk); #1;
           we = 0; 
        end
    endtask
    //读取寄存器的数据并检查
    task chk(input [4:0] a, input [31:0] expect);
        begin
            rs1 = a; #1;
            if (rd1 !== expect) begin
                $display("fail, x%0d = %h, expect%h", a, rd1, expect);
            end
            else begin
                $display("pass, x%0d = %h", a, rd1);
            end
        end
    endtask
    
    //调用上述task
    initial begin
        //1.初始化所有输入
        clk = 0;
        rst_n = 0;
        we = 0;
        rs1 = 0;
        rs2 = 0;
        rd = 0;
        wd = 0;
        //2.施加复位信号并保持两个clk周期
        repeat (2) @(posedge clk);
        #1; //再等 1ns，让非阻塞赋值生效
        rs1 = 5'd5; //给读地址（这里要考虑regfile.v中的逻辑！）
        #1;
        if (rd1 != 0) begin
            $display("fail, regs didn't reset");
        end
        else begin
            $display("pass, regs resets to %d", rd1);
        end
        //释放复位
        rst_n = 1;
        wr(5'd5, 32'h2A); //向d5地址处写数据h2A
        chk(5'd5, 32'h2A); //检查d5地址处是否存储了h2A
        
        wr(5'd0, 32'hFF); //试图向d0地址处写hFF
        chk(5'd0, 32'h0); //检查结果应该是0，写不进去
        
        wr(5'd7, 32'hD7); //向d7地址处写数据hD7
        chk(5'd7, 32'hD7);// 检查
        repeat (2) @(posedge clk);
        
        //测试we=0能否阻止写入
        we = 0; rd = 5'd9; wd = 32'h16;
        @(posedge clk); #1
        chk(5'd9, 32'd0); //期望是0
        
        //双寄存器读测试
        rs1 = 5'd5;
        rs2 = 5'd7;
        #1;
        if (rd1 !== 32'h2A || rd2 !== 32'hD7) begin
            $display("FAIL: read rd1=%h rd2=%h", rd1, rd2);
        end
        else begin
            $display("PASS: read rd1=%h rd2=%h", rd1, rd2);
        end
        $display("END OF TEST");
        $finish;
    end
    
    

endmodule
