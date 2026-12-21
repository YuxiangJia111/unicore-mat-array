`timescale 1ns/1ps
module tb_nvfp4;
reg clk=0;always #1.6665 clk=~clk;
reg rst_n=0,WqLock=0;reg[255:0]w_in=0,a_in=0;reg[31:0]w_scale=0,a_scale=0,global_w=32'h3f900000,global_a=32'h3f600000;wire[2047:0]matrix_out;
AuthorNVFP4Matrix dut(.*);
reg[255:0]w[0:127],a[0:1];reg[31:0]ws[0:127],asc[0:1],expected[0:127];integer errors=0,checks=0;
initial begin
$readmemh("../../sim/w.hex",w);$readmemh("../../sim/ws.hex",ws);$readmemh("../../sim/a.hex",a);$readmemh("../../sim/as.hex",asc);$readmemh("../../sim/expected.hex",expected);
repeat(5)@(negedge clk);rst_n=1;
for(integer frame=0;frame<2;frame=frame+1)begin
WqLock=0;a_in=0;
for(integer row=63;row>=0;row=row-1)begin @(negedge clk);w_in=w[frame*64+row];w_scale=ws[frame*64+row];end
@(negedge clk);WqLock=1;w_in=0;w_scale=0;a_in=a[frame];a_scale=asc[frame];
repeat(200)@(negedge clk);#0.1;
for(integer row=0;row<64;row=row+1)begin checks=checks+1;
if(matrix_out[32*row+:32] !== expected[frame*64+row] && !(matrix_out[32*row+:31]==0 && expected[frame*64+row][30:0]==0))begin
errors=errors+1;if(errors<6)$display("FAIL frame=%0d row=%0d got=%h exp=%h",frame,row,matrix_out[32*row+:32],expected[frame*64+row]);end end end
$display("AUTHOR_NVFP4_MATRIX checks=%0d errors=%0d",checks,errors);if(errors)$fatal(1,"scale matrix mismatch");$finish;end
endmodule
