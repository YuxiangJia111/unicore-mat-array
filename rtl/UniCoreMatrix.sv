`timescale 1ns/1ps
// Compile-time FORMAT0=BF16,1=FP8,2=NVFP4. One format-specialized bitstream per build.
// Fixed author's hierarchy:2Groups x16x8Tiles x4x2DualPE locations.
module UniCoreMatrix #(parameter FORMAT=0)(input logic clk,rst_n,WqLock,in_valid,input logic[511:0]w_data,a_data,input logic[31:0]w_scale,a_scale,tensor_w,tensor_a,output wire[2047:0]matrix_out,output wire[63:0]row_valid);
wire[255:0]w8,a8;
for(genvar i=0;i<32;i=i+1)begin:unpack
assign w8[i*8+:8]=w_data[i*16+:8];assign a8[i*8+:8]=a_data[i*16+:8];end
generate
if(FORMAT==0)begin:bf16
AuthorBF16Matrix core(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.w_in(w_data),.a_in(a_data),.matrix_out(matrix_out));end
else if(FORMAT==1)begin:fp8
AuthorFP8Matrix core(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.w_in(w8),.a_in(a8),.matrix_out(matrix_out));end
else if(FORMAT==2)begin:nvfp4
AuthorNVFP4Matrix core(.clk(clk),.rst_n(rst_n),.WqLock(WqLock),.w_in(w8),.a_in(a8),.w_scale(w_scale),.a_scale(a_scale),.global_w(tensor_w),.global_a(tensor_a),.matrix_out(matrix_out));end
else begin:invalid_format assign matrix_out=0;end
endgenerate
localparam BASE_LATENCY=(FORMAT==0)?192:(FORMAT==1)?49:66;
for(genvar row=0;row<64;row=row+1)begin:valid_pipelines
localparam D=BASE_LATENCY+row/4;
reg[D-1:0]valid_pipe;
always @(posedge clk or negedge rst_n)if(!rst_n)valid_pipe<=0;else valid_pipe<={valid_pipe[D-2:0],in_valid && WqLock};
assign row_valid[row]=valid_pipe[D-1];end
endmodule
