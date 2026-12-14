# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 24
property maxzoom 10
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 24
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new cpu_top work:cpu_top:NOFILE -nosplit
load symbol RTL_MUX16 work MUX pin S input.bot pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_MUX20 work MUX pin I0 input.left pin I1 input.left pin O output.right pin S input.bot fillcolor 1
load symbol RTL_INV work INV pin I0 input pin O output fillcolor 1
load symbol RTL_AND work AND pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_EQ work RTL(=) pin O output.right pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] fillcolor 1
load symbol RTL_OR0 work OR pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_ADD work RTL(+) pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_ADD0 work RTL(+) pinBus I0 input.left [31:0] pinBus I1 input.left [2:0] pinBus O output.right [31:0] fillcolor 1
load symbol alu work:alu:NOFILE HIERBOX pin zero output.right pinBus a input.left [31:0] pinBus alu_sel input.left [3:0] pinBus b input.left [31:0] pinBus result output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol control work:control:NOFILE HIERBOX pin alu_src output.right pin branch output.right pin branch_ne output.right pin jump output.right pin mem_read output.right pin mem_write output.right pin reg_write output.right pinBus alu_sel output.right [3:0] pinBus imm_sel output.right [2:0] pinBus instr input.left [31:0] pinBus wb_sel output.right [1:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol imm_gen work:imm_gen:NOFILE HIERBOX pinBus imm output.right [31:0] pinBus imm_sel input.left [2:0] pinBus instr input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol inst_mem work:inst_mem:NOFILE HIERBOX pinBus addr input.left [31:0] pinBus instr output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol pc work:pc:NOFILE HIERBOX pin clk input.left pin rst_n input.left pinBus next_pc input.left [31:0] pinBus pc output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol regfile work:regfile:NOFILE HIERBOX pin clk input.left pin rst_n input.left pin we input.left pinBus rd input.left [4:0] pinBus rd1 output.right [31:0] pinBus rd2 output.right [31:0] pinBus rs1 input.left [4:0] pinBus rs2 input.left [4:0] pinBus wd input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_MUX55 work MUX pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus I2 input.left [31:0] pinBus I3 input.left [31:0] pinBus O output.right [31:0] pinBus S input.bot [1:0] fillcolor 1
load port clk input -pg 1 -lvl 0 -x 0 -y 600
load port halted output -pg 1 -lvl 8 -x 2320 -y 420
load port rst_n input -pg 1 -lvl 0 -x 0 -y 620
load portBus alu_result output [31:0] -attr @name alu_result[31:0] -pg 1 -lvl 8 -x 2320 -y 60
load portBus instr output [31:0] -attr @name instr[31:0] -pg 1 -lvl 8 -x 2320 -y 490
load portBus pc output [31:0] -attr @name pc[31:0] -pg 1 -lvl 8 -x 2320 -y 600
load inst alu_b_i RTL_MUX16 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[31:0] -pg 1 -lvl 6 -x 1790 -y 300
load inst branch_taken0_i RTL_MUX20 work -attr @cell(#000000) RTL_MUX -pinAttr I0 @attr S=1'b1 -pinAttr I1 @attr S=default -pg 1 -lvl 2 -x 320 -y 280
load inst branch_taken1_i RTL_INV work -attr @cell(#000000) RTL_INV -pg 1 -lvl 1 -x 70 -y 270
load inst branch_taken_i RTL_AND work -attr @cell(#000000) RTL_AND -pg 1 -lvl 3 -x 640 -y 550
load inst halted_i RTL_EQ work -attr @cell(#000000) RTL_EQ -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr V=X\"00000073\" -pg 1 -lvl 7 -x 2120 -y 420
load inst next_pc1_i RTL_OR0 work -attr @cell(#000000) RTL_OR -pg 1 -lvl 4 -x 1120 -y 690
load inst next_pc_i RTL_MUX16 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[31:0] -pg 1 -lvl 5 -x 1480 -y 560
load inst pc_imm_i RTL_ADD work -attr @cell(#000000) RTL_ADD -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 4 -x 1120 -y 530
load inst pc_plus4_i RTL_ADD0 work -attr @cell(#000000) RTL_ADD -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"100\" -pinBusAttr O @name O[31:0] -pg 1 -lvl 3 -x 640 -y 710
load inst u_alu alu work:alu:NOFILE -autohide -attr @cell(#000000) alu -pinBusAttr a @name a[31:0] -pinBusAttr alu_sel @name alu_sel[3:0] -pinBusAttr b @name b[31:0] -pinBusAttr result @name result[31:0] -pg 1 -lvl 7 -x 2120 -y 50
load inst u_control control work:control:NOFILE -autohide -attr @cell(#000000) control -pinAttr mem_read @attr n/c -pinAttr mem_write @attr n/c -pinBusAttr alu_sel @name alu_sel[3:0] -pinBusAttr imm_sel @name imm_sel[2:0] -pinBusAttr instr @name instr[31:0] -pinBusAttr wb_sel @name wb_sel[1:0] -pg 1 -lvl 3 -x 640 -y 150
load inst u_imm_gen imm_gen work:imm_gen:NOFILE -autohide -attr @cell(#000000) imm_gen -pinBusAttr imm @name imm[31:0] -pinBusAttr imm_sel @name imm_sel[2:0] -pinBusAttr instr @name instr[31:0] -pg 1 -lvl 3 -x 640 -y 450
load inst u_inst_mem inst_mem work:inst_mem:NOFILE -autohide -attr @cell(#000000) inst_mem -pinBusAttr addr @name addr[31:0] -pinBusAttr instr @name instr[31:0] -pg 1 -lvl 6 -x 1790 -y 480
load inst u_pc pc work:pc:NOFILE -autohide -attr @cell(#000000) pc -pinBusAttr next_pc @name next_pc[31:0] -pinBusAttr pc @name pc[31:0] -pg 1 -lvl 6 -x 1790 -y 650
load inst u_regfile regfile work:regfile:NOFILE -autohide -attr @cell(#000000) regfile -pinBusAttr rd @name rd[4:0] -pinBusAttr rd1 @name rd1[31:0] -pinBusAttr rd2 @name rd2[31:0] -pinBusAttr rs1 @name rs1[4:0] -pinBusAttr rs2 @name rs2[4:0] -pinBusAttr wd @name wd[31:0] -pg 1 -lvl 5 -x 1480 -y 240
load inst wb_data_i RTL_MUX55 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=2'b00 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=2'b01 -pinBusAttr I2 @name I2[31:0] -pinBusAttr I2 @attr S=2'b10 -pinBusAttr I3 @name I3[31:0] -pinBusAttr I3 @attr S=2'b11 -pinBusAttr O @name O[31:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 4 -x 1120 -y 260
load net <const0> -ground -pin halted_i I1[31] -pin halted_i I1[30] -pin halted_i I1[29] -pin halted_i I1[28] -pin halted_i I1[27] -pin halted_i I1[26] -pin halted_i I1[25] -pin halted_i I1[24] -pin halted_i I1[23] -pin halted_i I1[22] -pin halted_i I1[21] -pin halted_i I1[20] -pin halted_i I1[19] -pin halted_i I1[18] -pin halted_i I1[17] -pin halted_i I1[16] -pin halted_i I1[15] -pin halted_i I1[14] -pin halted_i I1[13] -pin halted_i I1[12] -pin halted_i I1[11] -pin halted_i I1[10] -pin halted_i I1[9] -pin halted_i I1[8] -pin halted_i I1[7] -pin halted_i I1[3] -pin halted_i I1[2] -pin pc_plus4_i I1[1] -pin pc_plus4_i I1[0] -pin wb_data_i I1[31] -pin wb_data_i I1[30] -pin wb_data_i I1[29] -pin wb_data_i I1[28] -pin wb_data_i I1[27] -pin wb_data_i I1[26] -pin wb_data_i I1[25] -pin wb_data_i I1[24] -pin wb_data_i I1[23] -pin wb_data_i I1[22] -pin wb_data_i I1[21] -pin wb_data_i I1[20] -pin wb_data_i I1[19] -pin wb_data_i I1[18] -pin wb_data_i I1[17] -pin wb_data_i I1[16] -pin wb_data_i I1[15] -pin wb_data_i I1[14] -pin wb_data_i I1[13] -pin wb_data_i I1[12] -pin wb_data_i I1[11] -pin wb_data_i I1[10] -pin wb_data_i I1[9] -pin wb_data_i I1[8] -pin wb_data_i I1[7] -pin wb_data_i I1[6] -pin wb_data_i I1[5] -pin wb_data_i I1[4] -pin wb_data_i I1[3] -pin wb_data_i I1[2] -pin wb_data_i I1[1] -pin wb_data_i I1[0]
load net <const1> -power -pin halted_i I1[6] -pin halted_i I1[5] -pin halted_i I1[4] -pin halted_i I1[1] -pin halted_i I1[0] -pin pc_plus4_i I1[2]
load net alu_b[0] -attr @rip O[0] -pin alu_b_i O[0] -pin u_alu b[0]
load net alu_b[10] -attr @rip O[10] -pin alu_b_i O[10] -pin u_alu b[10]
load net alu_b[11] -attr @rip O[11] -pin alu_b_i O[11] -pin u_alu b[11]
load net alu_b[12] -attr @rip O[12] -pin alu_b_i O[12] -pin u_alu b[12]
load net alu_b[13] -attr @rip O[13] -pin alu_b_i O[13] -pin u_alu b[13]
load net alu_b[14] -attr @rip O[14] -pin alu_b_i O[14] -pin u_alu b[14]
load net alu_b[15] -attr @rip O[15] -pin alu_b_i O[15] -pin u_alu b[15]
load net alu_b[16] -attr @rip O[16] -pin alu_b_i O[16] -pin u_alu b[16]
load net alu_b[17] -attr @rip O[17] -pin alu_b_i O[17] -pin u_alu b[17]
load net alu_b[18] -attr @rip O[18] -pin alu_b_i O[18] -pin u_alu b[18]
load net alu_b[19] -attr @rip O[19] -pin alu_b_i O[19] -pin u_alu b[19]
load net alu_b[1] -attr @rip O[1] -pin alu_b_i O[1] -pin u_alu b[1]
load net alu_b[20] -attr @rip O[20] -pin alu_b_i O[20] -pin u_alu b[20]
load net alu_b[21] -attr @rip O[21] -pin alu_b_i O[21] -pin u_alu b[21]
load net alu_b[22] -attr @rip O[22] -pin alu_b_i O[22] -pin u_alu b[22]
load net alu_b[23] -attr @rip O[23] -pin alu_b_i O[23] -pin u_alu b[23]
load net alu_b[24] -attr @rip O[24] -pin alu_b_i O[24] -pin u_alu b[24]
load net alu_b[25] -attr @rip O[25] -pin alu_b_i O[25] -pin u_alu b[25]
load net alu_b[26] -attr @rip O[26] -pin alu_b_i O[26] -pin u_alu b[26]
load net alu_b[27] -attr @rip O[27] -pin alu_b_i O[27] -pin u_alu b[27]
load net alu_b[28] -attr @rip O[28] -pin alu_b_i O[28] -pin u_alu b[28]
load net alu_b[29] -attr @rip O[29] -pin alu_b_i O[29] -pin u_alu b[29]
load net alu_b[2] -attr @rip O[2] -pin alu_b_i O[2] -pin u_alu b[2]
load net alu_b[30] -attr @rip O[30] -pin alu_b_i O[30] -pin u_alu b[30]
load net alu_b[31] -attr @rip O[31] -pin alu_b_i O[31] -pin u_alu b[31]
load net alu_b[3] -attr @rip O[3] -pin alu_b_i O[3] -pin u_alu b[3]
load net alu_b[4] -attr @rip O[4] -pin alu_b_i O[4] -pin u_alu b[4]
load net alu_b[5] -attr @rip O[5] -pin alu_b_i O[5] -pin u_alu b[5]
load net alu_b[6] -attr @rip O[6] -pin alu_b_i O[6] -pin u_alu b[6]
load net alu_b[7] -attr @rip O[7] -pin alu_b_i O[7] -pin u_alu b[7]
load net alu_b[8] -attr @rip O[8] -pin alu_b_i O[8] -pin u_alu b[8]
load net alu_b[9] -attr @rip O[9] -pin alu_b_i O[9] -pin u_alu b[9]
load net alu_result[0] -attr @rip result[0] -port alu_result[0] -pin u_alu result[0] -pin wb_data_i I0[0]
load net alu_result[10] -attr @rip result[10] -port alu_result[10] -pin u_alu result[10] -pin wb_data_i I0[10]
load net alu_result[11] -attr @rip result[11] -port alu_result[11] -pin u_alu result[11] -pin wb_data_i I0[11]
load net alu_result[12] -attr @rip result[12] -port alu_result[12] -pin u_alu result[12] -pin wb_data_i I0[12]
load net alu_result[13] -attr @rip result[13] -port alu_result[13] -pin u_alu result[13] -pin wb_data_i I0[13]
load net alu_result[14] -attr @rip result[14] -port alu_result[14] -pin u_alu result[14] -pin wb_data_i I0[14]
load net alu_result[15] -attr @rip result[15] -port alu_result[15] -pin u_alu result[15] -pin wb_data_i I0[15]
load net alu_result[16] -attr @rip result[16] -port alu_result[16] -pin u_alu result[16] -pin wb_data_i I0[16]
load net alu_result[17] -attr @rip result[17] -port alu_result[17] -pin u_alu result[17] -pin wb_data_i I0[17]
load net alu_result[18] -attr @rip result[18] -port alu_result[18] -pin u_alu result[18] -pin wb_data_i I0[18]
load net alu_result[19] -attr @rip result[19] -port alu_result[19] -pin u_alu result[19] -pin wb_data_i I0[19]
load net alu_result[1] -attr @rip result[1] -port alu_result[1] -pin u_alu result[1] -pin wb_data_i I0[1]
load net alu_result[20] -attr @rip result[20] -port alu_result[20] -pin u_alu result[20] -pin wb_data_i I0[20]
load net alu_result[21] -attr @rip result[21] -port alu_result[21] -pin u_alu result[21] -pin wb_data_i I0[21]
load net alu_result[22] -attr @rip result[22] -port alu_result[22] -pin u_alu result[22] -pin wb_data_i I0[22]
load net alu_result[23] -attr @rip result[23] -port alu_result[23] -pin u_alu result[23] -pin wb_data_i I0[23]
load net alu_result[24] -attr @rip result[24] -port alu_result[24] -pin u_alu result[24] -pin wb_data_i I0[24]
load net alu_result[25] -attr @rip result[25] -port alu_result[25] -pin u_alu result[25] -pin wb_data_i I0[25]
load net alu_result[26] -attr @rip result[26] -port alu_result[26] -pin u_alu result[26] -pin wb_data_i I0[26]
load net alu_result[27] -attr @rip result[27] -port alu_result[27] -pin u_alu result[27] -pin wb_data_i I0[27]
load net alu_result[28] -attr @rip result[28] -port alu_result[28] -pin u_alu result[28] -pin wb_data_i I0[28]
load net alu_result[29] -attr @rip result[29] -port alu_result[29] -pin u_alu result[29] -pin wb_data_i I0[29]
load net alu_result[2] -attr @rip result[2] -port alu_result[2] -pin u_alu result[2] -pin wb_data_i I0[2]
load net alu_result[30] -attr @rip result[30] -port alu_result[30] -pin u_alu result[30] -pin wb_data_i I0[30]
load net alu_result[31] -attr @rip result[31] -port alu_result[31] -pin u_alu result[31] -pin wb_data_i I0[31]
load net alu_result[3] -attr @rip result[3] -port alu_result[3] -pin u_alu result[3] -pin wb_data_i I0[3]
load net alu_result[4] -attr @rip result[4] -port alu_result[4] -pin u_alu result[4] -pin wb_data_i I0[4]
load net alu_result[5] -attr @rip result[5] -port alu_result[5] -pin u_alu result[5] -pin wb_data_i I0[5]
load net alu_result[6] -attr @rip result[6] -port alu_result[6] -pin u_alu result[6] -pin wb_data_i I0[6]
load net alu_result[7] -attr @rip result[7] -port alu_result[7] -pin u_alu result[7] -pin wb_data_i I0[7]
load net alu_result[8] -attr @rip result[8] -port alu_result[8] -pin u_alu result[8] -pin wb_data_i I0[8]
load net alu_result[9] -attr @rip result[9] -port alu_result[9] -pin u_alu result[9] -pin wb_data_i I0[9]
load net alu_sel[0] -attr @rip alu_sel[0] -pin u_alu alu_sel[0] -pin u_control alu_sel[0]
load net alu_sel[1] -attr @rip alu_sel[1] -pin u_alu alu_sel[1] -pin u_control alu_sel[1]
load net alu_sel[2] -attr @rip alu_sel[2] -pin u_alu alu_sel[2] -pin u_control alu_sel[2]
load net alu_sel[3] -attr @rip alu_sel[3] -pin u_alu alu_sel[3] -pin u_control alu_sel[3]
load net alu_src -pin alu_b_i S -pin u_control alu_src
netloc alu_src 1 3 3 NJ 180 NJ 180 1660
load net branch -pin branch_taken_i I0 -pin u_control branch
netloc branch 1 2 2 470 360 850
load net branch_ne -pin branch_taken0_i S -pin u_control branch_ne
netloc branch_ne 1 2 2 NJ 340 830
load net branch_taken -pin branch_taken_i O -pin next_pc1_i I1
netloc branch_taken 1 3 1 930 550n
load net branch_taken0 -pin branch_taken0_i O -pin branch_taken_i I1
netloc branch_taken0 1 2 1 450 280n
load net branch_taken1 -pin branch_taken0_i I0 -pin branch_taken1_i O
netloc branch_taken1 1 1 1 NJ 270
load net clk -port clk -pin u_pc clk -pin u_regfile clk
netloc clk 1 0 6 NJ 600 NJ 600 NJ 600 810J 580 1270 660 NJ
load net halted -port halted -pin halted_i O
netloc halted 1 7 1 NJ 420
load net imm[0] -attr @rip imm[0] -pin alu_b_i I0[0] -pin pc_imm_i I1[0] -pin u_imm_gen imm[0] -pin wb_data_i I3[0]
load net imm[10] -attr @rip imm[10] -pin alu_b_i I0[10] -pin pc_imm_i I1[10] -pin u_imm_gen imm[10] -pin wb_data_i I3[10]
load net imm[11] -attr @rip imm[11] -pin alu_b_i I0[11] -pin pc_imm_i I1[11] -pin u_imm_gen imm[11] -pin wb_data_i I3[11]
load net imm[12] -attr @rip imm[12] -pin alu_b_i I0[12] -pin pc_imm_i I1[12] -pin u_imm_gen imm[12] -pin wb_data_i I3[12]
load net imm[13] -attr @rip imm[13] -pin alu_b_i I0[13] -pin pc_imm_i I1[13] -pin u_imm_gen imm[13] -pin wb_data_i I3[13]
load net imm[14] -attr @rip imm[14] -pin alu_b_i I0[14] -pin pc_imm_i I1[14] -pin u_imm_gen imm[14] -pin wb_data_i I3[14]
load net imm[15] -attr @rip imm[15] -pin alu_b_i I0[15] -pin pc_imm_i I1[15] -pin u_imm_gen imm[15] -pin wb_data_i I3[15]
load net imm[16] -attr @rip imm[16] -pin alu_b_i I0[16] -pin pc_imm_i I1[16] -pin u_imm_gen imm[16] -pin wb_data_i I3[16]
load net imm[17] -attr @rip imm[17] -pin alu_b_i I0[17] -pin pc_imm_i I1[17] -pin u_imm_gen imm[17] -pin wb_data_i I3[17]
load net imm[18] -attr @rip imm[18] -pin alu_b_i I0[18] -pin pc_imm_i I1[18] -pin u_imm_gen imm[18] -pin wb_data_i I3[18]
load net imm[19] -attr @rip imm[19] -pin alu_b_i I0[19] -pin pc_imm_i I1[19] -pin u_imm_gen imm[19] -pin wb_data_i I3[19]
load net imm[1] -attr @rip imm[1] -pin alu_b_i I0[1] -pin pc_imm_i I1[1] -pin u_imm_gen imm[1] -pin wb_data_i I3[1]
load net imm[20] -attr @rip imm[20] -pin alu_b_i I0[20] -pin pc_imm_i I1[20] -pin u_imm_gen imm[20] -pin wb_data_i I3[20]
load net imm[21] -attr @rip imm[21] -pin alu_b_i I0[21] -pin pc_imm_i I1[21] -pin u_imm_gen imm[21] -pin wb_data_i I3[21]
load net imm[22] -attr @rip imm[22] -pin alu_b_i I0[22] -pin pc_imm_i I1[22] -pin u_imm_gen imm[22] -pin wb_data_i I3[22]
load net imm[23] -attr @rip imm[23] -pin alu_b_i I0[23] -pin pc_imm_i I1[23] -pin u_imm_gen imm[23] -pin wb_data_i I3[23]
load net imm[24] -attr @rip imm[24] -pin alu_b_i I0[24] -pin pc_imm_i I1[24] -pin u_imm_gen imm[24] -pin wb_data_i I3[24]
load net imm[25] -attr @rip imm[25] -pin alu_b_i I0[25] -pin pc_imm_i I1[25] -pin u_imm_gen imm[25] -pin wb_data_i I3[25]
load net imm[26] -attr @rip imm[26] -pin alu_b_i I0[26] -pin pc_imm_i I1[26] -pin u_imm_gen imm[26] -pin wb_data_i I3[26]
load net imm[27] -attr @rip imm[27] -pin alu_b_i I0[27] -pin pc_imm_i I1[27] -pin u_imm_gen imm[27] -pin wb_data_i I3[27]
load net imm[28] -attr @rip imm[28] -pin alu_b_i I0[28] -pin pc_imm_i I1[28] -pin u_imm_gen imm[28] -pin wb_data_i I3[28]
load net imm[29] -attr @rip imm[29] -pin alu_b_i I0[29] -pin pc_imm_i I1[29] -pin u_imm_gen imm[29] -pin wb_data_i I3[29]
load net imm[2] -attr @rip imm[2] -pin alu_b_i I0[2] -pin pc_imm_i I1[2] -pin u_imm_gen imm[2] -pin wb_data_i I3[2]
load net imm[30] -attr @rip imm[30] -pin alu_b_i I0[30] -pin pc_imm_i I1[30] -pin u_imm_gen imm[30] -pin wb_data_i I3[30]
load net imm[31] -attr @rip imm[31] -pin alu_b_i I0[31] -pin pc_imm_i I1[31] -pin u_imm_gen imm[31] -pin wb_data_i I3[31]
load net imm[3] -attr @rip imm[3] -pin alu_b_i I0[3] -pin pc_imm_i I1[3] -pin u_imm_gen imm[3] -pin wb_data_i I3[3]
load net imm[4] -attr @rip imm[4] -pin alu_b_i I0[4] -pin pc_imm_i I1[4] -pin u_imm_gen imm[4] -pin wb_data_i I3[4]
load net imm[5] -attr @rip imm[5] -pin alu_b_i I0[5] -pin pc_imm_i I1[5] -pin u_imm_gen imm[5] -pin wb_data_i I3[5]
load net imm[6] -attr @rip imm[6] -pin alu_b_i I0[6] -pin pc_imm_i I1[6] -pin u_imm_gen imm[6] -pin wb_data_i I3[6]
load net imm[7] -attr @rip imm[7] -pin alu_b_i I0[7] -pin pc_imm_i I1[7] -pin u_imm_gen imm[7] -pin wb_data_i I3[7]
load net imm[8] -attr @rip imm[8] -pin alu_b_i I0[8] -pin pc_imm_i I1[8] -pin u_imm_gen imm[8] -pin wb_data_i I3[8]
load net imm[9] -attr @rip imm[9] -pin alu_b_i I0[9] -pin pc_imm_i I1[9] -pin u_imm_gen imm[9] -pin wb_data_i I3[9]
load net imm_sel[0] -attr @rip imm_sel[0] -pin u_control imm_sel[0] -pin u_imm_gen imm_sel[0]
load net imm_sel[1] -attr @rip imm_sel[1] -pin u_control imm_sel[1] -pin u_imm_gen imm_sel[1]
load net imm_sel[2] -attr @rip imm_sel[2] -pin u_control imm_sel[2] -pin u_imm_gen imm_sel[2]
load net instr[0] -attr @rip instr[0] -pin halted_i I0[0] -port instr[0] -pin u_control instr[0] -pin u_imm_gen instr[0] -pin u_inst_mem instr[0]
load net instr[10] -attr @rip instr[10] -pin halted_i I0[10] -port instr[10] -pin u_control instr[10] -pin u_imm_gen instr[10] -pin u_inst_mem instr[10] -pin u_regfile rd[3]
load net instr[11] -attr @rip instr[11] -pin halted_i I0[11] -port instr[11] -pin u_control instr[11] -pin u_imm_gen instr[11] -pin u_inst_mem instr[11] -pin u_regfile rd[4]
load net instr[12] -attr @rip instr[12] -pin halted_i I0[12] -port instr[12] -pin u_control instr[12] -pin u_imm_gen instr[12] -pin u_inst_mem instr[12]
load net instr[13] -attr @rip instr[13] -pin halted_i I0[13] -port instr[13] -pin u_control instr[13] -pin u_imm_gen instr[13] -pin u_inst_mem instr[13]
load net instr[14] -attr @rip instr[14] -pin halted_i I0[14] -port instr[14] -pin u_control instr[14] -pin u_imm_gen instr[14] -pin u_inst_mem instr[14]
load net instr[15] -attr @rip instr[15] -pin halted_i I0[15] -port instr[15] -pin u_control instr[15] -pin u_imm_gen instr[15] -pin u_inst_mem instr[15] -pin u_regfile rs1[0]
load net instr[16] -attr @rip instr[16] -pin halted_i I0[16] -port instr[16] -pin u_control instr[16] -pin u_imm_gen instr[16] -pin u_inst_mem instr[16] -pin u_regfile rs1[1]
load net instr[17] -attr @rip instr[17] -pin halted_i I0[17] -port instr[17] -pin u_control instr[17] -pin u_imm_gen instr[17] -pin u_inst_mem instr[17] -pin u_regfile rs1[2]
load net instr[18] -attr @rip instr[18] -pin halted_i I0[18] -port instr[18] -pin u_control instr[18] -pin u_imm_gen instr[18] -pin u_inst_mem instr[18] -pin u_regfile rs1[3]
load net instr[19] -attr @rip instr[19] -pin halted_i I0[19] -port instr[19] -pin u_control instr[19] -pin u_imm_gen instr[19] -pin u_inst_mem instr[19] -pin u_regfile rs1[4]
load net instr[1] -attr @rip instr[1] -pin halted_i I0[1] -port instr[1] -pin u_control instr[1] -pin u_imm_gen instr[1] -pin u_inst_mem instr[1]
load net instr[20] -attr @rip instr[20] -pin halted_i I0[20] -port instr[20] -pin u_control instr[20] -pin u_imm_gen instr[20] -pin u_inst_mem instr[20] -pin u_regfile rs2[0]
load net instr[21] -attr @rip instr[21] -pin halted_i I0[21] -port instr[21] -pin u_control instr[21] -pin u_imm_gen instr[21] -pin u_inst_mem instr[21] -pin u_regfile rs2[1]
load net instr[22] -attr @rip instr[22] -pin halted_i I0[22] -port instr[22] -pin u_control instr[22] -pin u_imm_gen instr[22] -pin u_inst_mem instr[22] -pin u_regfile rs2[2]
load net instr[23] -attr @rip instr[23] -pin halted_i I0[23] -port instr[23] -pin u_control instr[23] -pin u_imm_gen instr[23] -pin u_inst_mem instr[23] -pin u_regfile rs2[3]
load net instr[24] -attr @rip instr[24] -pin halted_i I0[24] -port instr[24] -pin u_control instr[24] -pin u_imm_gen instr[24] -pin u_inst_mem instr[24] -pin u_regfile rs2[4]
load net instr[25] -attr @rip instr[25] -pin halted_i I0[25] -port instr[25] -pin u_control instr[25] -pin u_imm_gen instr[25] -pin u_inst_mem instr[25]
load net instr[26] -attr @rip instr[26] -pin halted_i I0[26] -port instr[26] -pin u_control instr[26] -pin u_imm_gen instr[26] -pin u_inst_mem instr[26]
load net instr[27] -attr @rip instr[27] -pin halted_i I0[27] -port instr[27] -pin u_control instr[27] -pin u_imm_gen instr[27] -pin u_inst_mem instr[27]
load net instr[28] -attr @rip instr[28] -pin halted_i I0[28] -port instr[28] -pin u_control instr[28] -pin u_imm_gen instr[28] -pin u_inst_mem instr[28]
load net instr[29] -attr @rip instr[29] -pin halted_i I0[29] -port instr[29] -pin u_control instr[29] -pin u_imm_gen instr[29] -pin u_inst_mem instr[29]
load net instr[2] -attr @rip instr[2] -pin halted_i I0[2] -port instr[2] -pin u_control instr[2] -pin u_imm_gen instr[2] -pin u_inst_mem instr[2]
load net instr[30] -attr @rip instr[30] -pin halted_i I0[30] -port instr[30] -pin u_control instr[30] -pin u_imm_gen instr[30] -pin u_inst_mem instr[30]
load net instr[31] -attr @rip instr[31] -pin halted_i I0[31] -port instr[31] -pin u_control instr[31] -pin u_imm_gen instr[31] -pin u_inst_mem instr[31]
load net instr[3] -attr @rip instr[3] -pin halted_i I0[3] -port instr[3] -pin u_control instr[3] -pin u_imm_gen instr[3] -pin u_inst_mem instr[3]
load net instr[4] -attr @rip instr[4] -pin halted_i I0[4] -port instr[4] -pin u_control instr[4] -pin u_imm_gen instr[4] -pin u_inst_mem instr[4]
load net instr[5] -attr @rip instr[5] -pin halted_i I0[5] -port instr[5] -pin u_control instr[5] -pin u_imm_gen instr[5] -pin u_inst_mem instr[5]
load net instr[6] -attr @rip instr[6] -pin halted_i I0[6] -port instr[6] -pin u_control instr[6] -pin u_imm_gen instr[6] -pin u_inst_mem instr[6]
load net instr[7] -attr @rip instr[7] -pin halted_i I0[7] -port instr[7] -pin u_control instr[7] -pin u_imm_gen instr[7] -pin u_inst_mem instr[7] -pin u_regfile rd[0]
load net instr[8] -attr @rip instr[8] -pin halted_i I0[8] -port instr[8] -pin u_control instr[8] -pin u_imm_gen instr[8] -pin u_inst_mem instr[8] -pin u_regfile rd[1]
load net instr[9] -attr @rip instr[9] -pin halted_i I0[9] -port instr[9] -pin u_control instr[9] -pin u_imm_gen instr[9] -pin u_inst_mem instr[9] -pin u_regfile rd[2]
load net jump -pin next_pc1_i I0 -pin u_control jump
netloc jump 1 3 1 870 260n
load net next_pc1 -pin next_pc1_i O -pin next_pc_i S
netloc next_pc1 1 4 1 1310 620n
load net next_pc[0] -attr @rip O[0] -pin next_pc_i O[0] -pin u_pc next_pc[0]
load net next_pc[10] -attr @rip O[10] -pin next_pc_i O[10] -pin u_pc next_pc[10]
load net next_pc[11] -attr @rip O[11] -pin next_pc_i O[11] -pin u_pc next_pc[11]
load net next_pc[12] -attr @rip O[12] -pin next_pc_i O[12] -pin u_pc next_pc[12]
load net next_pc[13] -attr @rip O[13] -pin next_pc_i O[13] -pin u_pc next_pc[13]
load net next_pc[14] -attr @rip O[14] -pin next_pc_i O[14] -pin u_pc next_pc[14]
load net next_pc[15] -attr @rip O[15] -pin next_pc_i O[15] -pin u_pc next_pc[15]
load net next_pc[16] -attr @rip O[16] -pin next_pc_i O[16] -pin u_pc next_pc[16]
load net next_pc[17] -attr @rip O[17] -pin next_pc_i O[17] -pin u_pc next_pc[17]
load net next_pc[18] -attr @rip O[18] -pin next_pc_i O[18] -pin u_pc next_pc[18]
load net next_pc[19] -attr @rip O[19] -pin next_pc_i O[19] -pin u_pc next_pc[19]
load net next_pc[1] -attr @rip O[1] -pin next_pc_i O[1] -pin u_pc next_pc[1]
load net next_pc[20] -attr @rip O[20] -pin next_pc_i O[20] -pin u_pc next_pc[20]
load net next_pc[21] -attr @rip O[21] -pin next_pc_i O[21] -pin u_pc next_pc[21]
load net next_pc[22] -attr @rip O[22] -pin next_pc_i O[22] -pin u_pc next_pc[22]
load net next_pc[23] -attr @rip O[23] -pin next_pc_i O[23] -pin u_pc next_pc[23]
load net next_pc[24] -attr @rip O[24] -pin next_pc_i O[24] -pin u_pc next_pc[24]
load net next_pc[25] -attr @rip O[25] -pin next_pc_i O[25] -pin u_pc next_pc[25]
load net next_pc[26] -attr @rip O[26] -pin next_pc_i O[26] -pin u_pc next_pc[26]
load net next_pc[27] -attr @rip O[27] -pin next_pc_i O[27] -pin u_pc next_pc[27]
load net next_pc[28] -attr @rip O[28] -pin next_pc_i O[28] -pin u_pc next_pc[28]
load net next_pc[29] -attr @rip O[29] -pin next_pc_i O[29] -pin u_pc next_pc[29]
load net next_pc[2] -attr @rip O[2] -pin next_pc_i O[2] -pin u_pc next_pc[2]
load net next_pc[30] -attr @rip O[30] -pin next_pc_i O[30] -pin u_pc next_pc[30]
load net next_pc[31] -attr @rip O[31] -pin next_pc_i O[31] -pin u_pc next_pc[31]
load net next_pc[3] -attr @rip O[3] -pin next_pc_i O[3] -pin u_pc next_pc[3]
load net next_pc[4] -attr @rip O[4] -pin next_pc_i O[4] -pin u_pc next_pc[4]
load net next_pc[5] -attr @rip O[5] -pin next_pc_i O[5] -pin u_pc next_pc[5]
load net next_pc[6] -attr @rip O[6] -pin next_pc_i O[6] -pin u_pc next_pc[6]
load net next_pc[7] -attr @rip O[7] -pin next_pc_i O[7] -pin u_pc next_pc[7]
load net next_pc[8] -attr @rip O[8] -pin next_pc_i O[8] -pin u_pc next_pc[8]
load net next_pc[9] -attr @rip O[9] -pin next_pc_i O[9] -pin u_pc next_pc[9]
load net pc[0] -attr @rip pc[0] -port pc[0] -pin pc_imm_i I0[0] -pin pc_plus4_i I0[0] -pin u_inst_mem addr[0] -pin u_pc pc[0]
load net pc[10] -attr @rip pc[10] -port pc[10] -pin pc_imm_i I0[10] -pin pc_plus4_i I0[10] -pin u_inst_mem addr[10] -pin u_pc pc[10]
load net pc[11] -attr @rip pc[11] -port pc[11] -pin pc_imm_i I0[11] -pin pc_plus4_i I0[11] -pin u_inst_mem addr[11] -pin u_pc pc[11]
load net pc[12] -attr @rip pc[12] -port pc[12] -pin pc_imm_i I0[12] -pin pc_plus4_i I0[12] -pin u_inst_mem addr[12] -pin u_pc pc[12]
load net pc[13] -attr @rip pc[13] -port pc[13] -pin pc_imm_i I0[13] -pin pc_plus4_i I0[13] -pin u_inst_mem addr[13] -pin u_pc pc[13]
load net pc[14] -attr @rip pc[14] -port pc[14] -pin pc_imm_i I0[14] -pin pc_plus4_i I0[14] -pin u_inst_mem addr[14] -pin u_pc pc[14]
load net pc[15] -attr @rip pc[15] -port pc[15] -pin pc_imm_i I0[15] -pin pc_plus4_i I0[15] -pin u_inst_mem addr[15] -pin u_pc pc[15]
load net pc[16] -attr @rip pc[16] -port pc[16] -pin pc_imm_i I0[16] -pin pc_plus4_i I0[16] -pin u_inst_mem addr[16] -pin u_pc pc[16]
load net pc[17] -attr @rip pc[17] -port pc[17] -pin pc_imm_i I0[17] -pin pc_plus4_i I0[17] -pin u_inst_mem addr[17] -pin u_pc pc[17]
load net pc[18] -attr @rip pc[18] -port pc[18] -pin pc_imm_i I0[18] -pin pc_plus4_i I0[18] -pin u_inst_mem addr[18] -pin u_pc pc[18]
load net pc[19] -attr @rip pc[19] -port pc[19] -pin pc_imm_i I0[19] -pin pc_plus4_i I0[19] -pin u_inst_mem addr[19] -pin u_pc pc[19]
load net pc[1] -attr @rip pc[1] -port pc[1] -pin pc_imm_i I0[1] -pin pc_plus4_i I0[1] -pin u_inst_mem addr[1] -pin u_pc pc[1]
load net pc[20] -attr @rip pc[20] -port pc[20] -pin pc_imm_i I0[20] -pin pc_plus4_i I0[20] -pin u_inst_mem addr[20] -pin u_pc pc[20]
load net pc[21] -attr @rip pc[21] -port pc[21] -pin pc_imm_i I0[21] -pin pc_plus4_i I0[21] -pin u_inst_mem addr[21] -pin u_pc pc[21]
load net pc[22] -attr @rip pc[22] -port pc[22] -pin pc_imm_i I0[22] -pin pc_plus4_i I0[22] -pin u_inst_mem addr[22] -pin u_pc pc[22]
load net pc[23] -attr @rip pc[23] -port pc[23] -pin pc_imm_i I0[23] -pin pc_plus4_i I0[23] -pin u_inst_mem addr[23] -pin u_pc pc[23]
load net pc[24] -attr @rip pc[24] -port pc[24] -pin pc_imm_i I0[24] -pin pc_plus4_i I0[24] -pin u_inst_mem addr[24] -pin u_pc pc[24]
load net pc[25] -attr @rip pc[25] -port pc[25] -pin pc_imm_i I0[25] -pin pc_plus4_i I0[25] -pin u_inst_mem addr[25] -pin u_pc pc[25]
load net pc[26] -attr @rip pc[26] -port pc[26] -pin pc_imm_i I0[26] -pin pc_plus4_i I0[26] -pin u_inst_mem addr[26] -pin u_pc pc[26]
load net pc[27] -attr @rip pc[27] -port pc[27] -pin pc_imm_i I0[27] -pin pc_plus4_i I0[27] -pin u_inst_mem addr[27] -pin u_pc pc[27]
load net pc[28] -attr @rip pc[28] -port pc[28] -pin pc_imm_i I0[28] -pin pc_plus4_i I0[28] -pin u_inst_mem addr[28] -pin u_pc pc[28]
load net pc[29] -attr @rip pc[29] -port pc[29] -pin pc_imm_i I0[29] -pin pc_plus4_i I0[29] -pin u_inst_mem addr[29] -pin u_pc pc[29]
load net pc[2] -attr @rip pc[2] -port pc[2] -pin pc_imm_i I0[2] -pin pc_plus4_i I0[2] -pin u_inst_mem addr[2] -pin u_pc pc[2]
load net pc[30] -attr @rip pc[30] -port pc[30] -pin pc_imm_i I0[30] -pin pc_plus4_i I0[30] -pin u_inst_mem addr[30] -pin u_pc pc[30]
load net pc[31] -attr @rip pc[31] -port pc[31] -pin pc_imm_i I0[31] -pin pc_plus4_i I0[31] -pin u_inst_mem addr[31] -pin u_pc pc[31]
load net pc[3] -attr @rip pc[3] -port pc[3] -pin pc_imm_i I0[3] -pin pc_plus4_i I0[3] -pin u_inst_mem addr[3] -pin u_pc pc[3]
load net pc[4] -attr @rip pc[4] -port pc[4] -pin pc_imm_i I0[4] -pin pc_plus4_i I0[4] -pin u_inst_mem addr[4] -pin u_pc pc[4]
load net pc[5] -attr @rip pc[5] -port pc[5] -pin pc_imm_i I0[5] -pin pc_plus4_i I0[5] -pin u_inst_mem addr[5] -pin u_pc pc[5]
load net pc[6] -attr @rip pc[6] -port pc[6] -pin pc_imm_i I0[6] -pin pc_plus4_i I0[6] -pin u_inst_mem addr[6] -pin u_pc pc[6]
load net pc[7] -attr @rip pc[7] -port pc[7] -pin pc_imm_i I0[7] -pin pc_plus4_i I0[7] -pin u_inst_mem addr[7] -pin u_pc pc[7]
load net pc[8] -attr @rip pc[8] -port pc[8] -pin pc_imm_i I0[8] -pin pc_plus4_i I0[8] -pin u_inst_mem addr[8] -pin u_pc pc[8]
load net pc[9] -attr @rip pc[9] -port pc[9] -pin pc_imm_i I0[9] -pin pc_plus4_i I0[9] -pin u_inst_mem addr[9] -pin u_pc pc[9]
load net pc_imm[0] -attr @rip O[0] -pin next_pc_i I0[0] -pin pc_imm_i O[0]
load net pc_imm[10] -attr @rip O[10] -pin next_pc_i I0[10] -pin pc_imm_i O[10]
load net pc_imm[11] -attr @rip O[11] -pin next_pc_i I0[11] -pin pc_imm_i O[11]
load net pc_imm[12] -attr @rip O[12] -pin next_pc_i I0[12] -pin pc_imm_i O[12]
load net pc_imm[13] -attr @rip O[13] -pin next_pc_i I0[13] -pin pc_imm_i O[13]
load net pc_imm[14] -attr @rip O[14] -pin next_pc_i I0[14] -pin pc_imm_i O[14]
load net pc_imm[15] -attr @rip O[15] -pin next_pc_i I0[15] -pin pc_imm_i O[15]
load net pc_imm[16] -attr @rip O[16] -pin next_pc_i I0[16] -pin pc_imm_i O[16]
load net pc_imm[17] -attr @rip O[17] -pin next_pc_i I0[17] -pin pc_imm_i O[17]
load net pc_imm[18] -attr @rip O[18] -pin next_pc_i I0[18] -pin pc_imm_i O[18]
load net pc_imm[19] -attr @rip O[19] -pin next_pc_i I0[19] -pin pc_imm_i O[19]
load net pc_imm[1] -attr @rip O[1] -pin next_pc_i I0[1] -pin pc_imm_i O[1]
load net pc_imm[20] -attr @rip O[20] -pin next_pc_i I0[20] -pin pc_imm_i O[20]
load net pc_imm[21] -attr @rip O[21] -pin next_pc_i I0[21] -pin pc_imm_i O[21]
load net pc_imm[22] -attr @rip O[22] -pin next_pc_i I0[22] -pin pc_imm_i O[22]
load net pc_imm[23] -attr @rip O[23] -pin next_pc_i I0[23] -pin pc_imm_i O[23]
load net pc_imm[24] -attr @rip O[24] -pin next_pc_i I0[24] -pin pc_imm_i O[24]
load net pc_imm[25] -attr @rip O[25] -pin next_pc_i I0[25] -pin pc_imm_i O[25]
load net pc_imm[26] -attr @rip O[26] -pin next_pc_i I0[26] -pin pc_imm_i O[26]
load net pc_imm[27] -attr @rip O[27] -pin next_pc_i I0[27] -pin pc_imm_i O[27]
load net pc_imm[28] -attr @rip O[28] -pin next_pc_i I0[28] -pin pc_imm_i O[28]
load net pc_imm[29] -attr @rip O[29] -pin next_pc_i I0[29] -pin pc_imm_i O[29]
load net pc_imm[2] -attr @rip O[2] -pin next_pc_i I0[2] -pin pc_imm_i O[2]
load net pc_imm[30] -attr @rip O[30] -pin next_pc_i I0[30] -pin pc_imm_i O[30]
load net pc_imm[31] -attr @rip O[31] -pin next_pc_i I0[31] -pin pc_imm_i O[31]
load net pc_imm[3] -attr @rip O[3] -pin next_pc_i I0[3] -pin pc_imm_i O[3]
load net pc_imm[4] -attr @rip O[4] -pin next_pc_i I0[4] -pin pc_imm_i O[4]
load net pc_imm[5] -attr @rip O[5] -pin next_pc_i I0[5] -pin pc_imm_i O[5]
load net pc_imm[6] -attr @rip O[6] -pin next_pc_i I0[6] -pin pc_imm_i O[6]
load net pc_imm[7] -attr @rip O[7] -pin next_pc_i I0[7] -pin pc_imm_i O[7]
load net pc_imm[8] -attr @rip O[8] -pin next_pc_i I0[8] -pin pc_imm_i O[8]
load net pc_imm[9] -attr @rip O[9] -pin next_pc_i I0[9] -pin pc_imm_i O[9]
load net pc_plus4[0] -attr @rip O[0] -pin next_pc_i I1[0] -pin pc_plus4_i O[0] -pin wb_data_i I2[0]
load net pc_plus4[10] -attr @rip O[10] -pin next_pc_i I1[10] -pin pc_plus4_i O[10] -pin wb_data_i I2[10]
load net pc_plus4[11] -attr @rip O[11] -pin next_pc_i I1[11] -pin pc_plus4_i O[11] -pin wb_data_i I2[11]
load net pc_plus4[12] -attr @rip O[12] -pin next_pc_i I1[12] -pin pc_plus4_i O[12] -pin wb_data_i I2[12]
load net pc_plus4[13] -attr @rip O[13] -pin next_pc_i I1[13] -pin pc_plus4_i O[13] -pin wb_data_i I2[13]
load net pc_plus4[14] -attr @rip O[14] -pin next_pc_i I1[14] -pin pc_plus4_i O[14] -pin wb_data_i I2[14]
load net pc_plus4[15] -attr @rip O[15] -pin next_pc_i I1[15] -pin pc_plus4_i O[15] -pin wb_data_i I2[15]
load net pc_plus4[16] -attr @rip O[16] -pin next_pc_i I1[16] -pin pc_plus4_i O[16] -pin wb_data_i I2[16]
load net pc_plus4[17] -attr @rip O[17] -pin next_pc_i I1[17] -pin pc_plus4_i O[17] -pin wb_data_i I2[17]
load net pc_plus4[18] -attr @rip O[18] -pin next_pc_i I1[18] -pin pc_plus4_i O[18] -pin wb_data_i I2[18]
load net pc_plus4[19] -attr @rip O[19] -pin next_pc_i I1[19] -pin pc_plus4_i O[19] -pin wb_data_i I2[19]
load net pc_plus4[1] -attr @rip O[1] -pin next_pc_i I1[1] -pin pc_plus4_i O[1] -pin wb_data_i I2[1]
load net pc_plus4[20] -attr @rip O[20] -pin next_pc_i I1[20] -pin pc_plus4_i O[20] -pin wb_data_i I2[20]
load net pc_plus4[21] -attr @rip O[21] -pin next_pc_i I1[21] -pin pc_plus4_i O[21] -pin wb_data_i I2[21]
load net pc_plus4[22] -attr @rip O[22] -pin next_pc_i I1[22] -pin pc_plus4_i O[22] -pin wb_data_i I2[22]
load net pc_plus4[23] -attr @rip O[23] -pin next_pc_i I1[23] -pin pc_plus4_i O[23] -pin wb_data_i I2[23]
load net pc_plus4[24] -attr @rip O[24] -pin next_pc_i I1[24] -pin pc_plus4_i O[24] -pin wb_data_i I2[24]
load net pc_plus4[25] -attr @rip O[25] -pin next_pc_i I1[25] -pin pc_plus4_i O[25] -pin wb_data_i I2[25]
load net pc_plus4[26] -attr @rip O[26] -pin next_pc_i I1[26] -pin pc_plus4_i O[26] -pin wb_data_i I2[26]
load net pc_plus4[27] -attr @rip O[27] -pin next_pc_i I1[27] -pin pc_plus4_i O[27] -pin wb_data_i I2[27]
load net pc_plus4[28] -attr @rip O[28] -pin next_pc_i I1[28] -pin pc_plus4_i O[28] -pin wb_data_i I2[28]
load net pc_plus4[29] -attr @rip O[29] -pin next_pc_i I1[29] -pin pc_plus4_i O[29] -pin wb_data_i I2[29]
load net pc_plus4[2] -attr @rip O[2] -pin next_pc_i I1[2] -pin pc_plus4_i O[2] -pin wb_data_i I2[2]
load net pc_plus4[30] -attr @rip O[30] -pin next_pc_i I1[30] -pin pc_plus4_i O[30] -pin wb_data_i I2[30]
load net pc_plus4[31] -attr @rip O[31] -pin next_pc_i I1[31] -pin pc_plus4_i O[31] -pin wb_data_i I2[31]
load net pc_plus4[3] -attr @rip O[3] -pin next_pc_i I1[3] -pin pc_plus4_i O[3] -pin wb_data_i I2[3]
load net pc_plus4[4] -attr @rip O[4] -pin next_pc_i I1[4] -pin pc_plus4_i O[4] -pin wb_data_i I2[4]
load net pc_plus4[5] -attr @rip O[5] -pin next_pc_i I1[5] -pin pc_plus4_i O[5] -pin wb_data_i I2[5]
load net pc_plus4[6] -attr @rip O[6] -pin next_pc_i I1[6] -pin pc_plus4_i O[6] -pin wb_data_i I2[6]
load net pc_plus4[7] -attr @rip O[7] -pin next_pc_i I1[7] -pin pc_plus4_i O[7] -pin wb_data_i I2[7]
load net pc_plus4[8] -attr @rip O[8] -pin next_pc_i I1[8] -pin pc_plus4_i O[8] -pin wb_data_i I2[8]
load net pc_plus4[9] -attr @rip O[9] -pin next_pc_i I1[9] -pin pc_plus4_i O[9] -pin wb_data_i I2[9]
load net rd1[0] -attr @rip rd1[0] -pin u_alu a[0] -pin u_regfile rd1[0]
load net rd1[10] -attr @rip rd1[10] -pin u_alu a[10] -pin u_regfile rd1[10]
load net rd1[11] -attr @rip rd1[11] -pin u_alu a[11] -pin u_regfile rd1[11]
load net rd1[12] -attr @rip rd1[12] -pin u_alu a[12] -pin u_regfile rd1[12]
load net rd1[13] -attr @rip rd1[13] -pin u_alu a[13] -pin u_regfile rd1[13]
load net rd1[14] -attr @rip rd1[14] -pin u_alu a[14] -pin u_regfile rd1[14]
load net rd1[15] -attr @rip rd1[15] -pin u_alu a[15] -pin u_regfile rd1[15]
load net rd1[16] -attr @rip rd1[16] -pin u_alu a[16] -pin u_regfile rd1[16]
load net rd1[17] -attr @rip rd1[17] -pin u_alu a[17] -pin u_regfile rd1[17]
load net rd1[18] -attr @rip rd1[18] -pin u_alu a[18] -pin u_regfile rd1[18]
load net rd1[19] -attr @rip rd1[19] -pin u_alu a[19] -pin u_regfile rd1[19]
load net rd1[1] -attr @rip rd1[1] -pin u_alu a[1] -pin u_regfile rd1[1]
load net rd1[20] -attr @rip rd1[20] -pin u_alu a[20] -pin u_regfile rd1[20]
load net rd1[21] -attr @rip rd1[21] -pin u_alu a[21] -pin u_regfile rd1[21]
load net rd1[22] -attr @rip rd1[22] -pin u_alu a[22] -pin u_regfile rd1[22]
load net rd1[23] -attr @rip rd1[23] -pin u_alu a[23] -pin u_regfile rd1[23]
load net rd1[24] -attr @rip rd1[24] -pin u_alu a[24] -pin u_regfile rd1[24]
load net rd1[25] -attr @rip rd1[25] -pin u_alu a[25] -pin u_regfile rd1[25]
load net rd1[26] -attr @rip rd1[26] -pin u_alu a[26] -pin u_regfile rd1[26]
load net rd1[27] -attr @rip rd1[27] -pin u_alu a[27] -pin u_regfile rd1[27]
load net rd1[28] -attr @rip rd1[28] -pin u_alu a[28] -pin u_regfile rd1[28]
load net rd1[29] -attr @rip rd1[29] -pin u_alu a[29] -pin u_regfile rd1[29]
load net rd1[2] -attr @rip rd1[2] -pin u_alu a[2] -pin u_regfile rd1[2]
load net rd1[30] -attr @rip rd1[30] -pin u_alu a[30] -pin u_regfile rd1[30]
load net rd1[31] -attr @rip rd1[31] -pin u_alu a[31] -pin u_regfile rd1[31]
load net rd1[3] -attr @rip rd1[3] -pin u_alu a[3] -pin u_regfile rd1[3]
load net rd1[4] -attr @rip rd1[4] -pin u_alu a[4] -pin u_regfile rd1[4]
load net rd1[5] -attr @rip rd1[5] -pin u_alu a[5] -pin u_regfile rd1[5]
load net rd1[6] -attr @rip rd1[6] -pin u_alu a[6] -pin u_regfile rd1[6]
load net rd1[7] -attr @rip rd1[7] -pin u_alu a[7] -pin u_regfile rd1[7]
load net rd1[8] -attr @rip rd1[8] -pin u_alu a[8] -pin u_regfile rd1[8]
load net rd1[9] -attr @rip rd1[9] -pin u_alu a[9] -pin u_regfile rd1[9]
load net rd2[0] -attr @rip rd2[0] -pin alu_b_i I1[0] -pin u_regfile rd2[0]
load net rd2[10] -attr @rip rd2[10] -pin alu_b_i I1[10] -pin u_regfile rd2[10]
load net rd2[11] -attr @rip rd2[11] -pin alu_b_i I1[11] -pin u_regfile rd2[11]
load net rd2[12] -attr @rip rd2[12] -pin alu_b_i I1[12] -pin u_regfile rd2[12]
load net rd2[13] -attr @rip rd2[13] -pin alu_b_i I1[13] -pin u_regfile rd2[13]
load net rd2[14] -attr @rip rd2[14] -pin alu_b_i I1[14] -pin u_regfile rd2[14]
load net rd2[15] -attr @rip rd2[15] -pin alu_b_i I1[15] -pin u_regfile rd2[15]
load net rd2[16] -attr @rip rd2[16] -pin alu_b_i I1[16] -pin u_regfile rd2[16]
load net rd2[17] -attr @rip rd2[17] -pin alu_b_i I1[17] -pin u_regfile rd2[17]
load net rd2[18] -attr @rip rd2[18] -pin alu_b_i I1[18] -pin u_regfile rd2[18]
load net rd2[19] -attr @rip rd2[19] -pin alu_b_i I1[19] -pin u_regfile rd2[19]
load net rd2[1] -attr @rip rd2[1] -pin alu_b_i I1[1] -pin u_regfile rd2[1]
load net rd2[20] -attr @rip rd2[20] -pin alu_b_i I1[20] -pin u_regfile rd2[20]
load net rd2[21] -attr @rip rd2[21] -pin alu_b_i I1[21] -pin u_regfile rd2[21]
load net rd2[22] -attr @rip rd2[22] -pin alu_b_i I1[22] -pin u_regfile rd2[22]
load net rd2[23] -attr @rip rd2[23] -pin alu_b_i I1[23] -pin u_regfile rd2[23]
load net rd2[24] -attr @rip rd2[24] -pin alu_b_i I1[24] -pin u_regfile rd2[24]
load net rd2[25] -attr @rip rd2[25] -pin alu_b_i I1[25] -pin u_regfile rd2[25]
load net rd2[26] -attr @rip rd2[26] -pin alu_b_i I1[26] -pin u_regfile rd2[26]
load net rd2[27] -attr @rip rd2[27] -pin alu_b_i I1[27] -pin u_regfile rd2[27]
load net rd2[28] -attr @rip rd2[28] -pin alu_b_i I1[28] -pin u_regfile rd2[28]
load net rd2[29] -attr @rip rd2[29] -pin alu_b_i I1[29] -pin u_regfile rd2[29]
load net rd2[2] -attr @rip rd2[2] -pin alu_b_i I1[2] -pin u_regfile rd2[2]
load net rd2[30] -attr @rip rd2[30] -pin alu_b_i I1[30] -pin u_regfile rd2[30]
load net rd2[31] -attr @rip rd2[31] -pin alu_b_i I1[31] -pin u_regfile rd2[31]
load net rd2[3] -attr @rip rd2[3] -pin alu_b_i I1[3] -pin u_regfile rd2[3]
load net rd2[4] -attr @rip rd2[4] -pin alu_b_i I1[4] -pin u_regfile rd2[4]
load net rd2[5] -attr @rip rd2[5] -pin alu_b_i I1[5] -pin u_regfile rd2[5]
load net rd2[6] -attr @rip rd2[6] -pin alu_b_i I1[6] -pin u_regfile rd2[6]
load net rd2[7] -attr @rip rd2[7] -pin alu_b_i I1[7] -pin u_regfile rd2[7]
load net rd2[8] -attr @rip rd2[8] -pin alu_b_i I1[8] -pin u_regfile rd2[8]
load net rd2[9] -attr @rip rd2[9] -pin alu_b_i I1[9] -pin u_regfile rd2[9]
load net reg_write -pin u_control reg_write -pin u_regfile we
netloc reg_write 1 3 2 890 370 NJ
load net rst_n -port rst_n -pin u_pc rst_n -pin u_regfile rst_n
netloc rst_n 1 0 6 NJ 620 NJ 620 NJ 620 830J 600 1330 700 NJ
load net wb_data[0] -attr @rip O[0] -pin u_regfile wd[0] -pin wb_data_i O[0]
load net wb_data[10] -attr @rip O[10] -pin u_regfile wd[10] -pin wb_data_i O[10]
load net wb_data[11] -attr @rip O[11] -pin u_regfile wd[11] -pin wb_data_i O[11]
load net wb_data[12] -attr @rip O[12] -pin u_regfile wd[12] -pin wb_data_i O[12]
load net wb_data[13] -attr @rip O[13] -pin u_regfile wd[13] -pin wb_data_i O[13]
load net wb_data[14] -attr @rip O[14] -pin u_regfile wd[14] -pin wb_data_i O[14]
load net wb_data[15] -attr @rip O[15] -pin u_regfile wd[15] -pin wb_data_i O[15]
load net wb_data[16] -attr @rip O[16] -pin u_regfile wd[16] -pin wb_data_i O[16]
load net wb_data[17] -attr @rip O[17] -pin u_regfile wd[17] -pin wb_data_i O[17]
load net wb_data[18] -attr @rip O[18] -pin u_regfile wd[18] -pin wb_data_i O[18]
load net wb_data[19] -attr @rip O[19] -pin u_regfile wd[19] -pin wb_data_i O[19]
load net wb_data[1] -attr @rip O[1] -pin u_regfile wd[1] -pin wb_data_i O[1]
load net wb_data[20] -attr @rip O[20] -pin u_regfile wd[20] -pin wb_data_i O[20]
load net wb_data[21] -attr @rip O[21] -pin u_regfile wd[21] -pin wb_data_i O[21]
load net wb_data[22] -attr @rip O[22] -pin u_regfile wd[22] -pin wb_data_i O[22]
load net wb_data[23] -attr @rip O[23] -pin u_regfile wd[23] -pin wb_data_i O[23]
load net wb_data[24] -attr @rip O[24] -pin u_regfile wd[24] -pin wb_data_i O[24]
load net wb_data[25] -attr @rip O[25] -pin u_regfile wd[25] -pin wb_data_i O[25]
load net wb_data[26] -attr @rip O[26] -pin u_regfile wd[26] -pin wb_data_i O[26]
load net wb_data[27] -attr @rip O[27] -pin u_regfile wd[27] -pin wb_data_i O[27]
load net wb_data[28] -attr @rip O[28] -pin u_regfile wd[28] -pin wb_data_i O[28]
load net wb_data[29] -attr @rip O[29] -pin u_regfile wd[29] -pin wb_data_i O[29]
load net wb_data[2] -attr @rip O[2] -pin u_regfile wd[2] -pin wb_data_i O[2]
load net wb_data[30] -attr @rip O[30] -pin u_regfile wd[30] -pin wb_data_i O[30]
load net wb_data[31] -attr @rip O[31] -pin u_regfile wd[31] -pin wb_data_i O[31]
load net wb_data[3] -attr @rip O[3] -pin u_regfile wd[3] -pin wb_data_i O[3]
load net wb_data[4] -attr @rip O[4] -pin u_regfile wd[4] -pin wb_data_i O[4]
load net wb_data[5] -attr @rip O[5] -pin u_regfile wd[5] -pin wb_data_i O[5]
load net wb_data[6] -attr @rip O[6] -pin u_regfile wd[6] -pin wb_data_i O[6]
load net wb_data[7] -attr @rip O[7] -pin u_regfile wd[7] -pin wb_data_i O[7]
load net wb_data[8] -attr @rip O[8] -pin u_regfile wd[8] -pin wb_data_i O[8]
load net wb_data[9] -attr @rip O[9] -pin u_regfile wd[9] -pin wb_data_i O[9]
load net wb_sel[0] -attr @rip wb_sel[0] -pin u_control wb_sel[0] -pin wb_data_i S[0]
load net wb_sel[1] -attr @rip wb_sel[1] -pin u_control wb_sel[1] -pin wb_data_i S[1]
load net zero -pin branch_taken0_i I1 -pin branch_taken1_i I0 -pin u_alu zero
netloc zero 1 0 8 20 310 220 100 NJ 100 850J 160 NJ 160 NJ 160 NJ 160 2280
load netBundle @alu_result 32 alu_result[31] alu_result[30] alu_result[29] alu_result[28] alu_result[27] alu_result[26] alu_result[25] alu_result[24] alu_result[23] alu_result[22] alu_result[21] alu_result[20] alu_result[19] alu_result[18] alu_result[17] alu_result[16] alu_result[15] alu_result[14] alu_result[13] alu_result[12] alu_result[11] alu_result[10] alu_result[9] alu_result[8] alu_result[7] alu_result[6] alu_result[5] alu_result[4] alu_result[3] alu_result[2] alu_result[1] alu_result[0] -autobundled
netbloc @alu_result 1 3 5 990 140 NJ 140 NJ 140 NJ 140 2300
load netBundle @instr 32 instr[31] instr[30] instr[29] instr[28] instr[27] instr[26] instr[25] instr[24] instr[23] instr[22] instr[21] instr[20] instr[19] instr[18] instr[17] instr[16] instr[15] instr[14] instr[13] instr[12] instr[11] instr[10] instr[9] instr[8] instr[7] instr[6] instr[5] instr[4] instr[3] instr[2] instr[1] instr[0] -autobundled
netbloc @instr 1 2 6 490 400 NJ 400 1350 410 NJ 410 1940 490 NJ
load netBundle @pc 32 pc[31] pc[30] pc[29] pc[28] pc[27] pc[26] pc[25] pc[24] pc[23] pc[22] pc[21] pc[20] pc[19] pc[18] pc[17] pc[16] pc[15] pc[14] pc[13] pc[12] pc[11] pc[10] pc[9] pc[8] pc[7] pc[6] pc[5] pc[4] pc[3] pc[2] pc[1] pc[0] -autobundled
netbloc @pc 1 2 6 490 640 950 640 NJ 640 1660 600 1940 600 NJ
load netBundle @alu_b 32 alu_b[31] alu_b[30] alu_b[29] alu_b[28] alu_b[27] alu_b[26] alu_b[25] alu_b[24] alu_b[23] alu_b[22] alu_b[21] alu_b[20] alu_b[19] alu_b[18] alu_b[17] alu_b[16] alu_b[15] alu_b[14] alu_b[13] alu_b[12] alu_b[11] alu_b[10] alu_b[9] alu_b[8] alu_b[7] alu_b[6] alu_b[5] alu_b[4] alu_b[3] alu_b[2] alu_b[1] alu_b[0] -autobundled
netbloc @alu_b 1 6 1 1960 100n
load netBundle @next_pc 32 next_pc[31] next_pc[30] next_pc[29] next_pc[28] next_pc[27] next_pc[26] next_pc[25] next_pc[24] next_pc[23] next_pc[22] next_pc[21] next_pc[20] next_pc[19] next_pc[18] next_pc[17] next_pc[16] next_pc[15] next_pc[14] next_pc[13] next_pc[12] next_pc[11] next_pc[10] next_pc[9] next_pc[8] next_pc[7] next_pc[6] next_pc[5] next_pc[4] next_pc[3] next_pc[2] next_pc[1] next_pc[0] -autobundled
netbloc @next_pc 1 5 1 1620 560n
load netBundle @pc_imm 32 pc_imm[31] pc_imm[30] pc_imm[29] pc_imm[28] pc_imm[27] pc_imm[26] pc_imm[25] pc_imm[24] pc_imm[23] pc_imm[22] pc_imm[21] pc_imm[20] pc_imm[19] pc_imm[18] pc_imm[17] pc_imm[16] pc_imm[15] pc_imm[14] pc_imm[13] pc_imm[12] pc_imm[11] pc_imm[10] pc_imm[9] pc_imm[8] pc_imm[7] pc_imm[6] pc_imm[5] pc_imm[4] pc_imm[3] pc_imm[2] pc_imm[1] pc_imm[0] -autobundled
netbloc @pc_imm 1 4 1 1250 530n
load netBundle @pc_plus4 32 pc_plus4[31] pc_plus4[30] pc_plus4[29] pc_plus4[28] pc_plus4[27] pc_plus4[26] pc_plus4[25] pc_plus4[24] pc_plus4[23] pc_plus4[22] pc_plus4[21] pc_plus4[20] pc_plus4[19] pc_plus4[18] pc_plus4[17] pc_plus4[16] pc_plus4[15] pc_plus4[14] pc_plus4[13] pc_plus4[12] pc_plus4[11] pc_plus4[10] pc_plus4[9] pc_plus4[8] pc_plus4[7] pc_plus4[6] pc_plus4[5] pc_plus4[4] pc_plus4[3] pc_plus4[2] pc_plus4[1] pc_plus4[0] -autobundled
netbloc @pc_plus4 1 3 2 910 620 1290J
load netBundle @alu_sel 4 alu_sel[3] alu_sel[2] alu_sel[1] alu_sel[0] -autobundled
netbloc @alu_sel 1 3 4 830 80 NJ 80 NJ 80 NJ
load netBundle @imm_sel 3 imm_sel[2] imm_sel[1] imm_sel[0] -autobundled
netbloc @imm_sel 1 2 2 510 380 810
load netBundle @wb_sel 2 wb_sel[1] wb_sel[0] -autobundled
netbloc @wb_sel 1 3 1 950 300n
load netBundle @imm 32 imm[31] imm[30] imm[29] imm[28] imm[27] imm[26] imm[25] imm[24] imm[23] imm[22] imm[21] imm[20] imm[19] imm[18] imm[17] imm[16] imm[15] imm[14] imm[13] imm[12] imm[11] imm[10] imm[9] imm[8] imm[7] imm[6] imm[5] imm[4] imm[3] imm[2] imm[1] imm[0] -autobundled
netbloc @imm 1 3 3 970 430 NJ 430 1640
load netBundle @rd1 32 rd1[31] rd1[30] rd1[29] rd1[28] rd1[27] rd1[26] rd1[25] rd1[24] rd1[23] rd1[22] rd1[21] rd1[20] rd1[19] rd1[18] rd1[17] rd1[16] rd1[15] rd1[14] rd1[13] rd1[12] rd1[11] rd1[10] rd1[9] rd1[8] rd1[7] rd1[6] rd1[5] rd1[4] rd1[3] rd1[2] rd1[1] rd1[0] -autobundled
netbloc @rd1 1 5 2 1620 60 NJ
load netBundle @rd2 32 rd2[31] rd2[30] rd2[29] rd2[28] rd2[27] rd2[26] rd2[25] rd2[24] rd2[23] rd2[22] rd2[21] rd2[20] rd2[19] rd2[18] rd2[17] rd2[16] rd2[15] rd2[14] rd2[13] rd2[12] rd2[11] rd2[10] rd2[9] rd2[8] rd2[7] rd2[6] rd2[5] rd2[4] rd2[3] rd2[2] rd2[1] rd2[0] -autobundled
netbloc @rd2 1 5 1 N 310
load netBundle @wb_data 32 wb_data[31] wb_data[30] wb_data[29] wb_data[28] wb_data[27] wb_data[26] wb_data[25] wb_data[24] wb_data[23] wb_data[22] wb_data[21] wb_data[20] wb_data[19] wb_data[18] wb_data[17] wb_data[16] wb_data[15] wb_data[14] wb_data[13] wb_data[12] wb_data[11] wb_data[10] wb_data[9] wb_data[8] wb_data[7] wb_data[6] wb_data[5] wb_data[4] wb_data[3] wb_data[2] wb_data[1] wb_data[0] -autobundled
netbloc @wb_data 1 4 1 1250 260n
levelinfo -pg 1 0 70 320 640 1120 1480 1790 2120 2320
pagesize -pg 1 -db -bbox -sgen -80 0 2470 780
show
fullfit
#
# initialize ictrl to current module cpu_top work:cpu_top:NOFILE
ictrl init topinfo |
