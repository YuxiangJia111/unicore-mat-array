`timescale 1ns/1ps
module tb_stream;
reg clk=0;always #1.6665 clk=~clk;
reg rst_n=0,WqLock=0;reg[255:0]w_in=0,a_in=0;reg[31:0]w_scale=0,a_scale=0,global_w=32'h3f900000,global_a=32'h3f600000;wire[2047:0]matrix_out;
AuthorNVFP4Matrix dut(.*);reg[255:0]w[0:127],a[0:31];reg[31:0]ws[0:127],asc[0:31],expected[0:2047];integer errors=0,checks=0;
initial begin
$readmemh("../../sim/w.hex",w);$readmemh("../../sim/ws.hex",ws);$readmemh("../../sim/stream_a.hex",a);$readmemh("../../sim/stream_as.hex",asc);$readmemh("../../sim/stream_expected.hex",expected);
repeat(5)@(negedge clk);rst_n=1;
for(integer row=63;row>=0;row=row-1)begin @(negedge clk);w_in=w[row];w_scale=ws[row];end
@(negedge clk);WqLock=1;w_in=0;w_scale=0;repeat(100)@(negedge clk);
for(integer k=0;k<113;k=k+1)begin
@(negedge clk);a_in=0;a_scale=0;if(k<32)a_scale=asc[k];
for(integer gp=0;gp<2;gp=gp+1)for(integer tc=0;tc<8;tc=tc+1)for(integer dc=0;dc<2;dc=dc+1)if(k>=5*tc+2*dc && k<5*tc+2*dc+32)a_in[gp*128+tc*16+dc*8+:8]=a[k-5*tc-2*dc][gp*128+tc*16+dc*8+:8];
#0.1;
for(integer row=0;row<64;row=row+1)if(k>=66+row/4 && k<98+row/4)begin
checks=checks+1;if(matrix_out[32*row+:32] !== expected[(k-66-row/4)*64+row] && !(matrix_out[32*row+:31]==0 && expected[(k-66-row/4)*64+row][30:0]==0))begin
errors=errors+1;if(errors<5)$display("STREAM FAIL k=%0d row=%0d got=%h exp=%h",k,row,matrix_out[32*row+:32],expected[(k-66-row/4)*64+row]);end end end
$display("AUTHOR_NVFP4_STREAM checks=%0d errors=%0d",checks,errors);if(errors)$fatal(1,"stream mismatch");$finish;end
endmodule
