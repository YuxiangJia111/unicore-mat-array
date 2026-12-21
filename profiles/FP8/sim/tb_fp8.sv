`timescale 1ns/1ps
module tb_fp8;
reg clk=0;always #1.6665 clk=~clk;
reg rst_n=0,WqLock=0;reg[255:0]w_in=0,a_in=0;wire[2047:0]matrix_out;
AuthorFP8Matrix dut(.*);reg[127:0]w[0:127],a[0:63];reg[31:0]expected[0:2047];integer checks=0,errors=0;
initial begin
$readmemh("../../sim/w.hex",w);$readmemh("../../sim/a.hex",a);$readmemh("../../sim/expected.hex",expected);
repeat(5)@(negedge clk);rst_n=1;
for(integer row=63;row>=0;row=row-1)begin @(negedge clk);for(integer g=0;g<2;g=g+1)w_in[g*128+:128]=w[g*64+row];end
@(negedge clk);WqLock=1;w_in=0;repeat(100)@(negedge clk);
for(integer k=0;k<96;k=k+1)begin
@(negedge clk);a_in=0;
for(integer g=0;g<2;g=g+1)for(integer tc=0;tc<8;tc=tc+1)for(integer dc=0;dc<2;dc=dc+1)
if(k>=tc*5+dc*2 && k<tc*5+dc*2+32)a_in[g*128+(tc*2+dc)*8+:8]=a[g*32+k-tc*5-dc*2][(tc*2+dc)*8+:8];
#0.1;for(integer row=0;row<64;row=row+1)if(k>=49+row/4 && k<81+row/4)begin checks=checks+1;
if(matrix_out[row*32+:32]!==expected[(k-49-row/4)*64+row])begin errors=errors+1;if(errors<6)$display("FP8 FAIL k=%0d row=%0d got=%h exp=%h",k,row,matrix_out[row*32+:32],expected[(k-49-row/4)*64+row]);end end end
$display("AUTHOR_FP8_MATRIX checks=%0d errors=%0d",checks,errors);if(errors)$fatal(1,"FP8 matrix mismatch");$finish;end
endmodule
