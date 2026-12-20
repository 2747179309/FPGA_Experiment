`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: NWU $ UoE
// Engineer: Haonan Wang
// 目的：集成CPU，实现根据指令操作数
// Create Date: 2026/12/14 16:31:59
//////////////////////////////////////////////////////////////////////////////////


module cpu_top(
    input wire clk, //时钟
    input wire rst_n, //0复位
    output wire [31:0] pc, //指令计数器
    output wire [31:0] instr, //指令
    output wire [31:0] alu_result, //alu计算结果
    output wire halted //遇到ecall时为1 
    );
    //内部信号
    wire [31:0] next_pc, pc_plus4, pc_imm;
    wire [31:0] rd1, rd2, imm, alu_b;
    reg [31:0] wb_data;
    wire zero, branch_taken;
    
    //来自control控制器的11个信号
    wire reg_write, alu_src, mem_write, mem_read;
    wire [3:0] alu_sel;
    wire [2:0] imm_sel;
    wire [1:0] wb_sel;
    wire branch, branch_ne, jump;
    
    //lab8 新增内存读取/写入的数据
    wire [31:0] mem_rdata;
    
    //lab9 声明新wire
    wire branch_lt, jalr, auipc;
    wire [31:0] alu_a; // 定义ALU的A口
    
    
    // ---- TODO 1：例化 pc ----
    pc u_pc(
      .next_pc(next_pc),
      .clk(clk),
      .rst_n(rst_n),
      .pc(pc)  
    );
    // ---- TODO 2：例化 inst_mem（addr 接 pc） ----
    inst_mem u_inst_mem(
        .addr(pc), //用cpu_top里面的pc信号，去对接inst_mem种的addr端口
        .instr(instr)
    );
    // ---- TODO 3：例化 control（instr 接进来） ----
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
        .jump(jump),
        //新增lab9例化
        .branch_lt(branch_lt),
        .jalr(jalr),
        .auipc(auipc)
    );
    // ---- TODO 4：例化 imm_gen ----
    imm_gen u_imm_gen(
        .instr(instr),
        .imm_sel(imm_sel),
        .imm(imm)
    );
    // ---- TODO 5：例化 regfile ----
    regfile u_regfile(
        .clk(clk),
        .rst_n(rst_n),
        .rs1(instr[19:15]), //指令里的rs1字段
        .rs2(instr[24:20]), //指令里的rs2字段
        .rd(instr[11:7]), //指令里的rd字段
        .wd(wb_data), //写回mux的输出（4选1）
        .we(reg_write), //control给的写使能
        .rd1(rd1), //送给ALU的a
        .rd2(rd2) //送给alu_b mux的寄存器支路
    );
    // ---- TODO 6：例化 alu（a = rd1, b = alu_b） ----
    alu u_alu(
        .a(alu_a), //lab9新增：替换原来的.a(rd1), //a是从rd1读取出的
        .b(alu_b), //b可能是立即数，也可能是寄存器数，地址是alu_b
        .alu_sel(alu_sel),
        .result(alu_result),
        .zero(zero)
    );
    //例化lab8 数据内存data_mem
    data_mem u_data_mem(
        .clk(clk),
        .addr(alu_result), //字节地址（来自ALU结果）,addr/4就是内存字节下标，4个字节刚好是32位
        .wd(rd2), //要写的数据（来自rd2）,地址是rs2
        .we(mem_write), //写使能
        .rdata(mem_rdata),
        
        .funct3(instr[14:12]) //lab10新增: 单独取出instr中的funct3字段实例到funct信号
    );
    
    
    // ---- TODO 7：三个 mux ----
    //lab9新增：ALU的A口（不要忘了幅值，否则会跑飞，输出Z）
    assign alu_a = auipc ? pc : rd1; //auipc决定是否跳转到rd1位置
    //ALU 的 B 口 mux —— 用寄存器还是立即数
    assign alu_b        = alu_src ? imm : rd2;
    //next_pc mux —— 下一条指令去哪
    assign pc_plus4     = pc + 4;
    assign pc_imm       = pc + imm;
    /*lab9替换原来的
    assign branch_taken = branch && (branch_ne ? ~zero:zero);
    assign next_pc      = (jump | branch_taken) ? pc_imm : pc_plus4;
    */
    // lab9替换成
    wire branch_cond; //定义分支常数, 存储比较结果
    assign branch_cond = branch_lt ? alu_result[0] : zero; //由branch_lt决定是什么比较
    assign branch_taken = branch && (branch_ne ? ~branch_cond : branch_cond); //这条分支跳不跳（1=跳）
    assign next_pc = jalr ? alu_result : (jump | branch_taken) ? pc_imm : pc_plus4; //如果跳，怎么跳？下一条指令的地址（3 选 1）
    
    //写回 mux —— 往寄存器里写什么
    always @(*)  begin
        case(wb_sel)
            2'b00: wb_data = alu_result; 
            2'b01: wb_data = mem_rdata; //lab9接好了 //lw还没有接，先0
            2'b10: wb_data = pc_plus4;
            2'b11: wb_data = imm;
        endcase
    end
    
    
    //ecall检测：指令等于0x00000073就停下
    assign halted = (instr == 32'h00000073);
endmodule
