`timescale 10ns / 10ns//斜杠前面代表时间单位 决定 #数字 是多长，斜杠后面代表着#数字 能取到的精度
module mux2_tb;
//这是在做实例化
    reg S0;
    reg S1;
    reg S2;//表示信号发生器有三个输出端口
    wire mux2_out;//定义导线，检测高低电平
    mux2 mux2( //贴标签"mux2"
        .a(S0),
        .b(S1),
        .sel(S2),
        .out(mux2_out)
        );
//接下来产生激励（激励表,所有输入情况）
    initial begin
    S2 = 0; S1 = 0; S0 = 0;
    #20.2;//时间推移（延迟），由timescale决定
    S2 = 0; S1 = 0; S0 = 1;
    #20;
    S2 = 0; S1 = 1; S0 = 0;
    #20;
    S2 = 0; S1 = 1; S0 = 1;
    #20;
    S2 = 1; S1 = 0; S0 = 0;
    #20;
    S2 = 1; S1 = 0; S0 = 1;
    #20;
    S2 = 1; S1 = 1; S0 = 0;
    #20;
    S2 = 1; S1 = 1; S0 = 1;
    #20;
    end
endmodule
