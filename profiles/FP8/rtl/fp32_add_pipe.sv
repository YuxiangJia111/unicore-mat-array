`timescale 1ns/1ps
module fp32_add_pipe(input logic clk,rst_n,input logic[31:0]x,y,output logic[31:0]result);
wire[33:0]ix,iy,ir;wire[31:0]raw;
InputIEEE_FP32 cx(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(x),.R(ix));
InputIEEE_FP32 cy(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(y),.R(iy));
FPAdd_FP32 add_core(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(ix),.Y(iy),.R(ir));
OutputIEEE_FP32 cout(.clk(clk),.rst(~rst_n),.ce(1'b1),.X(ir),.R(raw));
always @(posedge clk)result<=raw;
endmodule
