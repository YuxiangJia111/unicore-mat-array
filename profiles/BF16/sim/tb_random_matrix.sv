`timescale 1ns/1ps
module tb_random_matrix;
reg clk=0;always #1.6665 clk=~clk;
reg rst_n=0,WqLock=0;reg[511:0]w_in=0,a_in=0;wire[2047:0]matrix_out;
AuthorBF16Matrix dut(.*);
reg[255:0]weights[0:127],act[0:31];reg[31:0]expected[0:1023];integer checks=0,errors=0;
initial begin
$readmemh("../../sim/random_w.hex",weights);$readmemh("../../sim/random_a.hex",act);$readmemh("../../sim/random_expected.hex",expected);
repeat(5)@(negedge clk);rst_n=1;
for(integer row=63;row>=0;row=row-1)begin @(negedge clk);for(integer gp=0;gp<2;gp=gp+1)w_in[256*gp+:256]=weights[64*gp+row];end
@(negedge clk);WqLock=1;w_in=0;repeat(220)@(negedge clk);
for(integer k=0;k<223;k=k+1)begin
@(negedge clk);a_in=0;
for(integer gp=0;gp<2;gp=gp+1)begin
for(integer c=0;c<16;c=c+1)begin
if(k>=23*(c/2)+11*(c%2) && k<23*(c/2)+11*(c%2)+16)
a_in[256*gp+16*c+:16]=act[16*gp+k-23*(c/2)-11*(c%2)][16*c+:16];end end
#0.1;
for(integer gp=0;gp<1;gp=gp+1)begin
for(integer row=0;row<64;row=row+1)begin
if(k>=192+row/4 && k<192+row/4+16)begin
checks=checks+1;
if(matrix_out[row*32+:32] !== expected[(gp*16+k-192-row/4)*64+row])begin
errors=errors+1;if(errors<5)$display("FULL FAIL k=%0d gp=%0d row=%0d got=%h exp=%h",k,gp,row,matrix_out[row*32+:32],expected[(gp*16+k-192-row/4)*64+row]);end end end end end
$display("BF16_RANDOM_MATRIX checks=%0d errors=%0d",checks,errors);if(errors)$fatal(1,"full matrix mismatch");$finish;end
endmodule
