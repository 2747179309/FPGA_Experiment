`timescale 1ns / 1ps

module tb_full_add;// ① 顶层，没有端口
    reg Ai, Bi, Ci;// ② 内部信号声明
    wire So, Co;

    initial begin // ③ 激励发生器（造输入）
        $dumpfile("full_add.vcd");        // 生成波形给 GTKWave 看
        $dumpvars(0, tb_full_add);

        {Ai, Bi, Ci} = 3'b0; //初始000
        forever begin
            #10;
            {Ai, Bi, Ci} = {Ai, Bi, Ci} + 3'b1;//加一
        end
    end

    // ④ 例化 DUT（接上被测模块）
    full_add u_adder(//贴标签
        .Ai(Ai),
        .Bi(Bi),
        .Ci(Ci),
        .So(So),
        .Co(Co)
    );

     // ⑤ 计时器（到点结束仿真）
    initial begin
        forever begin
            #100;
            if ($time >= 1000) begin
                $display("=== 仿真结束 time=%0t ===", $time);
                $finish;
            end
        end
    end

endmodule
