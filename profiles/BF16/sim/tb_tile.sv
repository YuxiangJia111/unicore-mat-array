`timescale 1ns/1ps
module tb_tile;
reg clk=0;always #1.6665 clk=~clk;
reg rst_n=0,WqLock=0;reg[31:0]w_in=0,a_in=0;reg[127:0]psum_in=0;wire[31:0]w_out,a_out;wire[127:0]psum_out;
AuthorBF16Tile dut(.*);
reg[31:0]weights[0:7],activations[0:255];reg[127:0]expected[0:255];integer errors=0,checks=0;
initial begin
$readmemh("../../sim/weights.hex",weights);$readmemh("../../sim/activations.hex",activations);$readmemh("../../sim/expected.hex",expected);
repeat(5)@(negedge clk);rst_n=1;
for(integer taskn=0;taskn<2;taskn=taskn+1)begin
WqLock=0;a_in=0;
for(integer row=3;row>=0;row=row-1)begin @(negedge clk);w_in=weights[taskn*4+row];end
@(negedge clk);WqLock=1;w_in=32'h7f7f7f7f;
repeat(40)@(negedge clk);
for(integer k=0;k<150;k=k+1)begin
@(negedge clk);a_in=0;
if(k<128)a_in[15:0]=activations[taskn*128+k][15:0];
if(k>=11 && k<139)a_in[31:16]=activations[taskn*128+k-11][31:16];
#0.1;if(k>=22)begin
checks=checks+4;for(integer row=0;row<4;row=row+1)if(psum_out[32*row+:32] !== expected[taskn*128+k-22][32*row+:32])begin
errors=errors+1;if(errors<5)$display("FAIL task=%0d k=%0d row=%0d got=%h exp=%h",taskn,k,row,psum_out[32*row+:32],expected[taskn*128+k-22][32*row+:32]);end
end end end
$display("BF16_TILE checks=%0d errors=%0d",checks,errors);if(errors)$fatal(1,"tile mismatch");$finish;
end
endmodule
