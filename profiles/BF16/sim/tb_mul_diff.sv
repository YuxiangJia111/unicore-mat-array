`timescale 1ns/1ps
module tb_mul_diff;
reg clk=0;always #1.6665 clk=~clk;reg rst=1,clock_enable=1,in_valid=0;reg[15:0]X=0,Y=0;wire[31:0]R,refR;wire out_valid,refValid;
bf16_fpmult_to_fp32 dut(.*);bf16_mul_reference refdut(.clk(clk),.rst(rst),.clock_enable(clock_enable),.in_valid(in_valid),.X(X),.Y(Y),.R(refR),.out_valid(refValid));
reg[31:0]v[0:50195];integer errors=0,checks=0;
initial begin $readmemh("../../sim/mul_diff.hex",v);repeat(5)@(negedge clk);rst=0;
for(integer k=0;k<50216;k=k+1)begin @(negedge clk);clock_enable=k%7!=0;in_valid=k<50196 && k%11!=0;if(k<50196)begin X=v[k][31:16];Y=v[k][15:0];end
#0.1;if(k>10)begin checks=checks+1;if(R!==refR || out_valid!==refValid)begin errors=errors+1;if(errors<5)$display("DIFF FAIL k=%0d got=%h ref=%h",k,R,refR);end end end
$display("BF16_NATIVE_DIFF checks=%0d errors=%0d",checks,errors);if(errors)$fatal(1,"diff failed");$finish;end
endmodule
