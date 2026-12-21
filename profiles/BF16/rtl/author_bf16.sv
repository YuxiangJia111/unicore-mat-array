`timescale 1ns/1ps
module fp32_add_pipe(input logic clk,rst_n,input logic[31:0]x,y,output logic[31:0]result);
wire[33:0]ix,iy,ir;wire[31:0]raw;
InputIEEE_FP32 cx(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(x),.R(ix));
InputIEEE_FP32 cy(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(y),.R(iy));
FPAdd_FP32 add_core(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(ix),.Y(iy),.R(ir));
OutputIEEE_FP32 cout(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(ir),.R(raw));
always @(posedge clk)result<=raw;
endmodule
module AuthorBF16PE(input logic clk,rst_n,input logic[15:0]a,w,input logic[31:0]psum_in,output wire[15:0]a_out,output wire[31:0]psum_out);
wire[31:0]product;wire unused;reg[31:0]pd[3];
assign a_out=a;
always @(posedge clk)begin pd[0]<=psum_in;pd[1]<=pd[0];pd[2]<=pd[1];end
bf16_fpmult_to_fp32 mul(.clk(clk),.rst(~rst_n),.clock_enable(1'b1),.in_valid(1'b1),.X(a),.Y(w),.R(product),.out_valid(unused));
fp32_add_pipe accum(.clk(clk),.rst_n(rst_n),.x(product),.y(pd[2]),.result(psum_out));
endmodule
module AuthorBF16Tile #(parameter ROWS=4,COLS=2)(input logic clk,rst_n,WqLock,input logic[COLS*16-1:0]w_in,a_in,input logic[ROWS*32-1:0]psum_in,output wire[COLS*16-1:0]w_out,a_out,output wire[ROWS*32-1:0]psum_out);
reg[15:0]weight[ROWS][COLS];wire[15:0]anet[ROWS+1][COLS];wire[31:0]pnet[ROWS][COLS+1];
for(genvar c=0;c<COLS;c=c+1)begin:columns
assign anet[0][c]=a_in[c*16+:16];assign a_out[c*16+:16]=anet[ROWS][c];assign w_out[c*16+:16]=weight[ROWS-1][c];
for(genvar row=0;row<ROWS;row=row+1)begin:rows
always @(posedge clk or negedge rst_n)if(!rst_n)weight[row][c]<=0;else if(!WqLock)begin
if(row==0)weight[row][c]<=w_in[c*16+:16];else weight[row][c]<=weight[row-1][c];end
AuthorBF16PE pe(.clk(clk),.rst_n(rst_n),.a(anet[row][c]),.w(weight[row][c]),.psum_in(pnet[row][c]),.a_out(anet[row+1][c]),.psum_out(pnet[row][c+1]));end end
for(genvar row=0;row<ROWS;row=row+1)begin:partial
assign pnet[row][0]=psum_in[row*32+:32];assign psum_out[row*32+:32]=pnet[row][COLS];end
endmodule
module AuthorBF16Group #(parameter TR=16,TC=8,DR=4,DC=2)(input logic clk,rst_n,WqLock,input logic[TC*DC*16-1:0]w_in,a_in,output wire[TR*DR*32-1:0]psum_out);
wire[DC*16-1:0]wnet[TR+1][TC],anet[TR+1][TC];reg[DC*16-1:0]areg[TR][TC];
wire[DR*32-1:0]pnet[TR][TC+1];reg[DR*32-1:0]preg[TR][TC];
for(genvar tc=0;tc<TC;tc=tc+1)begin:cols
assign wnet[0][tc]=w_in[tc*DC*16+:DC*16];assign anet[0][tc]=a_in[tc*DC*16+:DC*16];
for(genvar tr=0;tr<TR;tr=tr+1)begin:rows
always @(posedge clk or negedge rst_n)if(!rst_n)areg[tr][tc]<=0;else areg[tr][tc]<=anet[tr][tc];
wire[DR*32-1:0]preg_input;
AuthorBF16Tile #(.ROWS(DR),.COLS(DC))tile(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.w_in(wnet[tr][tc]),.w_out(wnet[tr+1][tc]),.a_in(areg[tr][tc]),.a_out(anet[tr+1][tc]),.psum_in(pnet[tr][tc]),.psum_out(preg_input));
if(tc==TC-1)assign pnet[tr][tc+1]=preg_input;else begin
always @(posedge clk or negedge rst_n)if(!rst_n)preg[tr][tc]<=0;else preg[tr][tc]<=preg_input;
assign pnet[tr][tc+1]=preg[tr][tc];end
end end
for(genvar tr=0;tr<TR;tr=tr+1)begin:outputs
assign pnet[tr][0]=0;assign psum_out[tr*DR*32+:DR*32]=pnet[tr][TC];end
endmodule
module AuthorBF16GEMM #(parameter GROUPS=2,TR=16,TC=8,DR=4,DC=2)(input logic clk,rst_n,WqLock,input logic[GROUPS*TC*DC*16-1:0]w_in,a_in,output wire[GROUPS*TR*DR*32-1:0]psum_out);
for(genvar g=0;g<GROUPS;g=g+1)begin:groups
AuthorBF16Group #(.TR(TR),.TC(TC),.DR(DR),.DC(DC))gp(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.w_in(w_in[g*TC*DC*16+:TC*DC*16]),.a_in(a_in[g*TC*DC*16+:TC*DC*16]),.psum_out(psum_out[g*TR*DR*32+:TR*DR*32]));end
endmodule

module AuthorBF16Matrix(input logic clk,rst_n,WqLock,input logic[511:0]w_in,a_in,output wire[2047:0]matrix_out);
wire[4095:0]partial;
AuthorBF16GEMM dut(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.w_in(w_in),.a_in(a_in),.psum_out(partial));
for(genvar row=0;row<64;row=row+1)begin:merge_groups
fp32_add_pipe add(.clk(clk),.rst_n(rst_n),.x(partial[32*row+:32]),.y(partial[2048+32*row+:32]),.result(matrix_out[32*row+:32]));end
endmodule
