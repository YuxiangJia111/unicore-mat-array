`timescale 1ns/1ps
module AuthorNVFP4Matrix(input logic clk,rst_n,WqLock,input logic[255:0]w_in,a_in,input logic[31:0]w_scale,a_scale,input logic[31:0]global_w,global_a,output wire[2047:0]matrix_out);
function automatic [15:0] decode(input [7:0] x);
begin case(x)
8'h00: decode=16'h0000;
8'h01: decode=16'h3b00;
8'h02: decode=16'h3b80;
8'h03: decode=16'h3bc0;
8'h04: decode=16'h3c00;
8'h05: decode=16'h3c20;
8'h06: decode=16'h3c40;
8'h07: decode=16'h3c60;
8'h08: decode=16'h3c80;
8'h09: decode=16'h3c90;
8'h0a: decode=16'h3ca0;
8'h0b: decode=16'h3cb0;
8'h0c: decode=16'h3cc0;
8'h0d: decode=16'h3cd0;
8'h0e: decode=16'h3ce0;
8'h0f: decode=16'h3cf0;
8'h10: decode=16'h3d00;
8'h11: decode=16'h3d10;
8'h12: decode=16'h3d20;
8'h13: decode=16'h3d30;
8'h14: decode=16'h3d40;
8'h15: decode=16'h3d50;
8'h16: decode=16'h3d60;
8'h17: decode=16'h3d70;
8'h18: decode=16'h3d80;
8'h19: decode=16'h3d90;
8'h1a: decode=16'h3da0;
8'h1b: decode=16'h3db0;
8'h1c: decode=16'h3dc0;
8'h1d: decode=16'h3dd0;
8'h1e: decode=16'h3de0;
8'h1f: decode=16'h3df0;
8'h20: decode=16'h3e00;
8'h21: decode=16'h3e10;
8'h22: decode=16'h3e20;
8'h23: decode=16'h3e30;
8'h24: decode=16'h3e40;
8'h25: decode=16'h3e50;
8'h26: decode=16'h3e60;
8'h27: decode=16'h3e70;
8'h28: decode=16'h3e80;
8'h29: decode=16'h3e90;
8'h2a: decode=16'h3ea0;
8'h2b: decode=16'h3eb0;
8'h2c: decode=16'h3ec0;
8'h2d: decode=16'h3ed0;
8'h2e: decode=16'h3ee0;
8'h2f: decode=16'h3ef0;
8'h30: decode=16'h3f00;
8'h31: decode=16'h3f10;
8'h32: decode=16'h3f20;
8'h33: decode=16'h3f30;
8'h34: decode=16'h3f40;
8'h35: decode=16'h3f50;
8'h36: decode=16'h3f60;
8'h37: decode=16'h3f70;
8'h38: decode=16'h3f80;
8'h39: decode=16'h3f90;
8'h3a: decode=16'h3fa0;
8'h3b: decode=16'h3fb0;
8'h3c: decode=16'h3fc0;
8'h3d: decode=16'h3fd0;
8'h3e: decode=16'h3fe0;
8'h3f: decode=16'h3ff0;
8'h40: decode=16'h4000;
8'h41: decode=16'h4010;
8'h42: decode=16'h4020;
8'h43: decode=16'h4030;
8'h44: decode=16'h4040;
8'h45: decode=16'h4050;
8'h46: decode=16'h4060;
8'h47: decode=16'h4070;
8'h48: decode=16'h4080;
8'h49: decode=16'h4090;
8'h4a: decode=16'h40a0;
8'h4b: decode=16'h40b0;
8'h4c: decode=16'h40c0;
8'h4d: decode=16'h40d0;
8'h4e: decode=16'h40e0;
8'h4f: decode=16'h40f0;
8'h50: decode=16'h4100;
8'h51: decode=16'h4110;
8'h52: decode=16'h4120;
8'h53: decode=16'h4130;
8'h54: decode=16'h4140;
8'h55: decode=16'h4150;
8'h56: decode=16'h4160;
8'h57: decode=16'h4170;
8'h58: decode=16'h4180;
8'h59: decode=16'h4190;
8'h5a: decode=16'h41a0;
8'h5b: decode=16'h41b0;
8'h5c: decode=16'h41c0;
8'h5d: decode=16'h41d0;
8'h5e: decode=16'h41e0;
8'h5f: decode=16'h41f0;
8'h60: decode=16'h4200;
8'h61: decode=16'h4210;
8'h62: decode=16'h4220;
8'h63: decode=16'h4230;
8'h64: decode=16'h4240;
8'h65: decode=16'h4250;
8'h66: decode=16'h4260;
8'h67: decode=16'h4270;
8'h68: decode=16'h4280;
8'h69: decode=16'h4290;
8'h6a: decode=16'h42a0;
8'h6b: decode=16'h42b0;
8'h6c: decode=16'h42c0;
8'h6d: decode=16'h42d0;
8'h6e: decode=16'h42e0;
8'h6f: decode=16'h42f0;
8'h70: decode=16'h4300;
8'h71: decode=16'h4310;
8'h72: decode=16'h4320;
8'h73: decode=16'h4330;
8'h74: decode=16'h4340;
8'h75: decode=16'h4350;
8'h76: decode=16'h4360;
8'h77: decode=16'h4370;
8'h78: decode=16'h4380;
8'h79: decode=16'h4390;
8'h7a: decode=16'h43a0;
8'h7b: decode=16'h43b0;
8'h7c: decode=16'h43c0;
8'h7d: decode=16'h43d0;
8'h7e: decode=16'h43e0;
8'h7f: decode=16'h7fc0;
8'h80: decode=16'h8000;
8'h81: decode=16'hbb00;
8'h82: decode=16'hbb80;
8'h83: decode=16'hbbc0;
8'h84: decode=16'hbc00;
8'h85: decode=16'hbc20;
8'h86: decode=16'hbc40;
8'h87: decode=16'hbc60;
8'h88: decode=16'hbc80;
8'h89: decode=16'hbc90;
8'h8a: decode=16'hbca0;
8'h8b: decode=16'hbcb0;
8'h8c: decode=16'hbcc0;
8'h8d: decode=16'hbcd0;
8'h8e: decode=16'hbce0;
8'h8f: decode=16'hbcf0;
8'h90: decode=16'hbd00;
8'h91: decode=16'hbd10;
8'h92: decode=16'hbd20;
8'h93: decode=16'hbd30;
8'h94: decode=16'hbd40;
8'h95: decode=16'hbd50;
8'h96: decode=16'hbd60;
8'h97: decode=16'hbd70;
8'h98: decode=16'hbd80;
8'h99: decode=16'hbd90;
8'h9a: decode=16'hbda0;
8'h9b: decode=16'hbdb0;
8'h9c: decode=16'hbdc0;
8'h9d: decode=16'hbdd0;
8'h9e: decode=16'hbde0;
8'h9f: decode=16'hbdf0;
8'ha0: decode=16'hbe00;
8'ha1: decode=16'hbe10;
8'ha2: decode=16'hbe20;
8'ha3: decode=16'hbe30;
8'ha4: decode=16'hbe40;
8'ha5: decode=16'hbe50;
8'ha6: decode=16'hbe60;
8'ha7: decode=16'hbe70;
8'ha8: decode=16'hbe80;
8'ha9: decode=16'hbe90;
8'haa: decode=16'hbea0;
8'hab: decode=16'hbeb0;
8'hac: decode=16'hbec0;
8'had: decode=16'hbed0;
8'hae: decode=16'hbee0;
8'haf: decode=16'hbef0;
8'hb0: decode=16'hbf00;
8'hb1: decode=16'hbf10;
8'hb2: decode=16'hbf20;
8'hb3: decode=16'hbf30;
8'hb4: decode=16'hbf40;
8'hb5: decode=16'hbf50;
8'hb6: decode=16'hbf60;
8'hb7: decode=16'hbf70;
8'hb8: decode=16'hbf80;
8'hb9: decode=16'hbf90;
8'hba: decode=16'hbfa0;
8'hbb: decode=16'hbfb0;
8'hbc: decode=16'hbfc0;
8'hbd: decode=16'hbfd0;
8'hbe: decode=16'hbfe0;
8'hbf: decode=16'hbff0;
8'hc0: decode=16'hc000;
8'hc1: decode=16'hc010;
8'hc2: decode=16'hc020;
8'hc3: decode=16'hc030;
8'hc4: decode=16'hc040;
8'hc5: decode=16'hc050;
8'hc6: decode=16'hc060;
8'hc7: decode=16'hc070;
8'hc8: decode=16'hc080;
8'hc9: decode=16'hc090;
8'hca: decode=16'hc0a0;
8'hcb: decode=16'hc0b0;
8'hcc: decode=16'hc0c0;
8'hcd: decode=16'hc0d0;
8'hce: decode=16'hc0e0;
8'hcf: decode=16'hc0f0;
8'hd0: decode=16'hc100;
8'hd1: decode=16'hc110;
8'hd2: decode=16'hc120;
8'hd3: decode=16'hc130;
8'hd4: decode=16'hc140;
8'hd5: decode=16'hc150;
8'hd6: decode=16'hc160;
8'hd7: decode=16'hc170;
8'hd8: decode=16'hc180;
8'hd9: decode=16'hc190;
8'hda: decode=16'hc1a0;
8'hdb: decode=16'hc1b0;
8'hdc: decode=16'hc1c0;
8'hdd: decode=16'hc1d0;
8'hde: decode=16'hc1e0;
8'hdf: decode=16'hc1f0;
8'he0: decode=16'hc200;
8'he1: decode=16'hc210;
8'he2: decode=16'hc220;
8'he3: decode=16'hc230;
8'he4: decode=16'hc240;
8'he5: decode=16'hc250;
8'he6: decode=16'hc260;
8'he7: decode=16'hc270;
8'he8: decode=16'hc280;
8'he9: decode=16'hc290;
8'hea: decode=16'hc2a0;
8'heb: decode=16'hc2b0;
8'hec: decode=16'hc2c0;
8'hed: decode=16'hc2d0;
8'hee: decode=16'hc2e0;
8'hef: decode=16'hc2f0;
8'hf0: decode=16'hc300;
8'hf1: decode=16'hc310;
8'hf2: decode=16'hc320;
8'hf3: decode=16'hc330;
8'hf4: decode=16'hc340;
8'hf5: decode=16'hc350;
8'hf6: decode=16'hc360;
8'hf7: decode=16'hc370;
8'hf8: decode=16'hc380;
8'hf9: decode=16'hc390;
8'hfa: decode=16'hc3a0;
8'hfb: decode=16'hc3b0;
8'hfc: decode=16'hc3c0;
8'hfd: decode=16'hc3d0;
8'hfe: decode=16'hc3e0;
8'hff: decode=16'h7fc0;
endcase end endfunction

function automatic[31:0] fixed_to_fp32(input signed[17:0]x);
reg[17:0]mag;integer p;reg[7:0]ex;reg[40:0]frac;
begin mag=x[17]?-x:x;p=0;for(integer j=0;j<18;j=j+1)if(mag[j])p=j;ex=p+123;frac={23'b0,mag}<<(23-p);fixed_to_fp32=mag==0?0:{x[17],ex,frac[22:0]};end endfunction
wire[17:0]raw_ps[4][64];wire[31:0]partial[4][64];reg[7:0]ws[4][64];
wire[31:0]global_product;wire unused_global;
UniCore_SA_GEMM_4b8b array_core(.clk(clk),
.resetn(rst_n),
.PE_Mode(1'b0),
.FP6FP8FmtSel_A(1'b1),
.FP6FP8FmtSel_W(1'b1),
.WqLock(WqLock),
.DinTop_W_4b_L_gp0_tc0_dc0(w_in[0+:4]),
.DinTop_A_4b_L_gp0_tc0_dc0(a_in[4+:4]),
.DynFP3FP4FmtSel_L_gp0_tc0_dc0(3'b110),
.Z_E3M2_L_gp0_tc0_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc0_dc0(w_in[4+:4]),
.DinTop_A_4b_R_gp0_tc0_dc0(a_in[0+:4]),
.DynFP3FP4FmtSel_R_gp0_tc0_dc0(3'b110),
.Z_E3M2_R_gp0_tc0_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc0_dc1(w_in[8+:4]),
.DinTop_A_4b_L_gp0_tc0_dc1(a_in[12+:4]),
.DynFP3FP4FmtSel_L_gp0_tc0_dc1(3'b110),
.Z_E3M2_L_gp0_tc0_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc0_dc1(w_in[12+:4]),
.DinTop_A_4b_R_gp0_tc0_dc1(a_in[8+:4]),
.DynFP3FP4FmtSel_R_gp0_tc0_dc1(3'b110),
.Z_E3M2_R_gp0_tc0_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc1_dc0(w_in[16+:4]),
.DinTop_A_4b_L_gp0_tc1_dc0(a_in[20+:4]),
.DynFP3FP4FmtSel_L_gp0_tc1_dc0(3'b110),
.Z_E3M2_L_gp0_tc1_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc1_dc0(w_in[20+:4]),
.DinTop_A_4b_R_gp0_tc1_dc0(a_in[16+:4]),
.DynFP3FP4FmtSel_R_gp0_tc1_dc0(3'b110),
.Z_E3M2_R_gp0_tc1_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc1_dc1(w_in[24+:4]),
.DinTop_A_4b_L_gp0_tc1_dc1(a_in[28+:4]),
.DynFP3FP4FmtSel_L_gp0_tc1_dc1(3'b110),
.Z_E3M2_L_gp0_tc1_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc1_dc1(w_in[28+:4]),
.DinTop_A_4b_R_gp0_tc1_dc1(a_in[24+:4]),
.DynFP3FP4FmtSel_R_gp0_tc1_dc1(3'b110),
.Z_E3M2_R_gp0_tc1_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc2_dc0(w_in[32+:4]),
.DinTop_A_4b_L_gp0_tc2_dc0(a_in[36+:4]),
.DynFP3FP4FmtSel_L_gp0_tc2_dc0(3'b110),
.Z_E3M2_L_gp0_tc2_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc2_dc0(w_in[36+:4]),
.DinTop_A_4b_R_gp0_tc2_dc0(a_in[32+:4]),
.DynFP3FP4FmtSel_R_gp0_tc2_dc0(3'b110),
.Z_E3M2_R_gp0_tc2_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc2_dc1(w_in[40+:4]),
.DinTop_A_4b_L_gp0_tc2_dc1(a_in[44+:4]),
.DynFP3FP4FmtSel_L_gp0_tc2_dc1(3'b110),
.Z_E3M2_L_gp0_tc2_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc2_dc1(w_in[44+:4]),
.DinTop_A_4b_R_gp0_tc2_dc1(a_in[40+:4]),
.DynFP3FP4FmtSel_R_gp0_tc2_dc1(3'b110),
.Z_E3M2_R_gp0_tc2_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc3_dc0(w_in[48+:4]),
.DinTop_A_4b_L_gp0_tc3_dc0(a_in[52+:4]),
.DynFP3FP4FmtSel_L_gp0_tc3_dc0(3'b110),
.Z_E3M2_L_gp0_tc3_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc3_dc0(w_in[52+:4]),
.DinTop_A_4b_R_gp0_tc3_dc0(a_in[48+:4]),
.DynFP3FP4FmtSel_R_gp0_tc3_dc0(3'b110),
.Z_E3M2_R_gp0_tc3_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc3_dc1(w_in[56+:4]),
.DinTop_A_4b_L_gp0_tc3_dc1(a_in[60+:4]),
.DynFP3FP4FmtSel_L_gp0_tc3_dc1(3'b110),
.Z_E3M2_L_gp0_tc3_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc3_dc1(w_in[60+:4]),
.DinTop_A_4b_R_gp0_tc3_dc1(a_in[56+:4]),
.DynFP3FP4FmtSel_R_gp0_tc3_dc1(3'b110),
.Z_E3M2_R_gp0_tc3_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc4_dc0(w_in[64+:4]),
.DinTop_A_4b_L_gp0_tc4_dc0(a_in[68+:4]),
.DynFP3FP4FmtSel_L_gp0_tc4_dc0(3'b110),
.Z_E3M2_L_gp0_tc4_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc4_dc0(w_in[68+:4]),
.DinTop_A_4b_R_gp0_tc4_dc0(a_in[64+:4]),
.DynFP3FP4FmtSel_R_gp0_tc4_dc0(3'b110),
.Z_E3M2_R_gp0_tc4_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc4_dc1(w_in[72+:4]),
.DinTop_A_4b_L_gp0_tc4_dc1(a_in[76+:4]),
.DynFP3FP4FmtSel_L_gp0_tc4_dc1(3'b110),
.Z_E3M2_L_gp0_tc4_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc4_dc1(w_in[76+:4]),
.DinTop_A_4b_R_gp0_tc4_dc1(a_in[72+:4]),
.DynFP3FP4FmtSel_R_gp0_tc4_dc1(3'b110),
.Z_E3M2_R_gp0_tc4_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc5_dc0(w_in[80+:4]),
.DinTop_A_4b_L_gp0_tc5_dc0(a_in[84+:4]),
.DynFP3FP4FmtSel_L_gp0_tc5_dc0(3'b110),
.Z_E3M2_L_gp0_tc5_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc5_dc0(w_in[84+:4]),
.DinTop_A_4b_R_gp0_tc5_dc0(a_in[80+:4]),
.DynFP3FP4FmtSel_R_gp0_tc5_dc0(3'b110),
.Z_E3M2_R_gp0_tc5_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc5_dc1(w_in[88+:4]),
.DinTop_A_4b_L_gp0_tc5_dc1(a_in[92+:4]),
.DynFP3FP4FmtSel_L_gp0_tc5_dc1(3'b110),
.Z_E3M2_L_gp0_tc5_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc5_dc1(w_in[92+:4]),
.DinTop_A_4b_R_gp0_tc5_dc1(a_in[88+:4]),
.DynFP3FP4FmtSel_R_gp0_tc5_dc1(3'b110),
.Z_E3M2_R_gp0_tc5_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc6_dc0(w_in[96+:4]),
.DinTop_A_4b_L_gp0_tc6_dc0(a_in[100+:4]),
.DynFP3FP4FmtSel_L_gp0_tc6_dc0(3'b110),
.Z_E3M2_L_gp0_tc6_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc6_dc0(w_in[100+:4]),
.DinTop_A_4b_R_gp0_tc6_dc0(a_in[96+:4]),
.DynFP3FP4FmtSel_R_gp0_tc6_dc0(3'b110),
.Z_E3M2_R_gp0_tc6_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc6_dc1(w_in[104+:4]),
.DinTop_A_4b_L_gp0_tc6_dc1(a_in[108+:4]),
.DynFP3FP4FmtSel_L_gp0_tc6_dc1(3'b110),
.Z_E3M2_L_gp0_tc6_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc6_dc1(w_in[108+:4]),
.DinTop_A_4b_R_gp0_tc6_dc1(a_in[104+:4]),
.DynFP3FP4FmtSel_R_gp0_tc6_dc1(3'b110),
.Z_E3M2_R_gp0_tc6_dc1(5'b0),
.DinTop_W_4b_L_gp0_tc7_dc0(w_in[112+:4]),
.DinTop_A_4b_L_gp0_tc7_dc0(a_in[116+:4]),
.DynFP3FP4FmtSel_L_gp0_tc7_dc0(3'b110),
.Z_E3M2_L_gp0_tc7_dc0(5'b0),
.DinTop_W_4b_R_gp0_tc7_dc0(w_in[116+:4]),
.DinTop_A_4b_R_gp0_tc7_dc0(a_in[112+:4]),
.DynFP3FP4FmtSel_R_gp0_tc7_dc0(3'b110),
.Z_E3M2_R_gp0_tc7_dc0(5'b0),
.DinTop_W_4b_L_gp0_tc7_dc1(w_in[120+:4]),
.DinTop_A_4b_L_gp0_tc7_dc1(a_in[124+:4]),
.DynFP3FP4FmtSel_L_gp0_tc7_dc1(3'b110),
.Z_E3M2_L_gp0_tc7_dc1(5'b0),
.DinTop_W_4b_R_gp0_tc7_dc1(w_in[124+:4]),
.DinTop_A_4b_R_gp0_tc7_dc1(a_in[120+:4]),
.DynFP3FP4FmtSel_R_gp0_tc7_dc1(3'b110),
.Z_E3M2_R_gp0_tc7_dc1(5'b0),
.PSumOut_L_gp0_tr0_dr0(raw_ps[0][0]),
.PSumOut_R_gp0_tr0_dr0(raw_ps[1][0]),
.PSumOut_L_gp0_tr0_dr1(raw_ps[0][1]),
.PSumOut_R_gp0_tr0_dr1(raw_ps[1][1]),
.PSumOut_L_gp0_tr0_dr2(raw_ps[0][2]),
.PSumOut_R_gp0_tr0_dr2(raw_ps[1][2]),
.PSumOut_L_gp0_tr0_dr3(raw_ps[0][3]),
.PSumOut_R_gp0_tr0_dr3(raw_ps[1][3]),
.PSumOut_L_gp0_tr1_dr0(raw_ps[0][4]),
.PSumOut_R_gp0_tr1_dr0(raw_ps[1][4]),
.PSumOut_L_gp0_tr1_dr1(raw_ps[0][5]),
.PSumOut_R_gp0_tr1_dr1(raw_ps[1][5]),
.PSumOut_L_gp0_tr1_dr2(raw_ps[0][6]),
.PSumOut_R_gp0_tr1_dr2(raw_ps[1][6]),
.PSumOut_L_gp0_tr1_dr3(raw_ps[0][7]),
.PSumOut_R_gp0_tr1_dr3(raw_ps[1][7]),
.PSumOut_L_gp0_tr2_dr0(raw_ps[0][8]),
.PSumOut_R_gp0_tr2_dr0(raw_ps[1][8]),
.PSumOut_L_gp0_tr2_dr1(raw_ps[0][9]),
.PSumOut_R_gp0_tr2_dr1(raw_ps[1][9]),
.PSumOut_L_gp0_tr2_dr2(raw_ps[0][10]),
.PSumOut_R_gp0_tr2_dr2(raw_ps[1][10]),
.PSumOut_L_gp0_tr2_dr3(raw_ps[0][11]),
.PSumOut_R_gp0_tr2_dr3(raw_ps[1][11]),
.PSumOut_L_gp0_tr3_dr0(raw_ps[0][12]),
.PSumOut_R_gp0_tr3_dr0(raw_ps[1][12]),
.PSumOut_L_gp0_tr3_dr1(raw_ps[0][13]),
.PSumOut_R_gp0_tr3_dr1(raw_ps[1][13]),
.PSumOut_L_gp0_tr3_dr2(raw_ps[0][14]),
.PSumOut_R_gp0_tr3_dr2(raw_ps[1][14]),
.PSumOut_L_gp0_tr3_dr3(raw_ps[0][15]),
.PSumOut_R_gp0_tr3_dr3(raw_ps[1][15]),
.PSumOut_L_gp0_tr4_dr0(raw_ps[0][16]),
.PSumOut_R_gp0_tr4_dr0(raw_ps[1][16]),
.PSumOut_L_gp0_tr4_dr1(raw_ps[0][17]),
.PSumOut_R_gp0_tr4_dr1(raw_ps[1][17]),
.PSumOut_L_gp0_tr4_dr2(raw_ps[0][18]),
.PSumOut_R_gp0_tr4_dr2(raw_ps[1][18]),
.PSumOut_L_gp0_tr4_dr3(raw_ps[0][19]),
.PSumOut_R_gp0_tr4_dr3(raw_ps[1][19]),
.PSumOut_L_gp0_tr5_dr0(raw_ps[0][20]),
.PSumOut_R_gp0_tr5_dr0(raw_ps[1][20]),
.PSumOut_L_gp0_tr5_dr1(raw_ps[0][21]),
.PSumOut_R_gp0_tr5_dr1(raw_ps[1][21]),
.PSumOut_L_gp0_tr5_dr2(raw_ps[0][22]),
.PSumOut_R_gp0_tr5_dr2(raw_ps[1][22]),
.PSumOut_L_gp0_tr5_dr3(raw_ps[0][23]),
.PSumOut_R_gp0_tr5_dr3(raw_ps[1][23]),
.PSumOut_L_gp0_tr6_dr0(raw_ps[0][24]),
.PSumOut_R_gp0_tr6_dr0(raw_ps[1][24]),
.PSumOut_L_gp0_tr6_dr1(raw_ps[0][25]),
.PSumOut_R_gp0_tr6_dr1(raw_ps[1][25]),
.PSumOut_L_gp0_tr6_dr2(raw_ps[0][26]),
.PSumOut_R_gp0_tr6_dr2(raw_ps[1][26]),
.PSumOut_L_gp0_tr6_dr3(raw_ps[0][27]),
.PSumOut_R_gp0_tr6_dr3(raw_ps[1][27]),
.PSumOut_L_gp0_tr7_dr0(raw_ps[0][28]),
.PSumOut_R_gp0_tr7_dr0(raw_ps[1][28]),
.PSumOut_L_gp0_tr7_dr1(raw_ps[0][29]),
.PSumOut_R_gp0_tr7_dr1(raw_ps[1][29]),
.PSumOut_L_gp0_tr7_dr2(raw_ps[0][30]),
.PSumOut_R_gp0_tr7_dr2(raw_ps[1][30]),
.PSumOut_L_gp0_tr7_dr3(raw_ps[0][31]),
.PSumOut_R_gp0_tr7_dr3(raw_ps[1][31]),
.PSumOut_L_gp0_tr8_dr0(raw_ps[0][32]),
.PSumOut_R_gp0_tr8_dr0(raw_ps[1][32]),
.PSumOut_L_gp0_tr8_dr1(raw_ps[0][33]),
.PSumOut_R_gp0_tr8_dr1(raw_ps[1][33]),
.PSumOut_L_gp0_tr8_dr2(raw_ps[0][34]),
.PSumOut_R_gp0_tr8_dr2(raw_ps[1][34]),
.PSumOut_L_gp0_tr8_dr3(raw_ps[0][35]),
.PSumOut_R_gp0_tr8_dr3(raw_ps[1][35]),
.PSumOut_L_gp0_tr9_dr0(raw_ps[0][36]),
.PSumOut_R_gp0_tr9_dr0(raw_ps[1][36]),
.PSumOut_L_gp0_tr9_dr1(raw_ps[0][37]),
.PSumOut_R_gp0_tr9_dr1(raw_ps[1][37]),
.PSumOut_L_gp0_tr9_dr2(raw_ps[0][38]),
.PSumOut_R_gp0_tr9_dr2(raw_ps[1][38]),
.PSumOut_L_gp0_tr9_dr3(raw_ps[0][39]),
.PSumOut_R_gp0_tr9_dr3(raw_ps[1][39]),
.PSumOut_L_gp0_tr10_dr0(raw_ps[0][40]),
.PSumOut_R_gp0_tr10_dr0(raw_ps[1][40]),
.PSumOut_L_gp0_tr10_dr1(raw_ps[0][41]),
.PSumOut_R_gp0_tr10_dr1(raw_ps[1][41]),
.PSumOut_L_gp0_tr10_dr2(raw_ps[0][42]),
.PSumOut_R_gp0_tr10_dr2(raw_ps[1][42]),
.PSumOut_L_gp0_tr10_dr3(raw_ps[0][43]),
.PSumOut_R_gp0_tr10_dr3(raw_ps[1][43]),
.PSumOut_L_gp0_tr11_dr0(raw_ps[0][44]),
.PSumOut_R_gp0_tr11_dr0(raw_ps[1][44]),
.PSumOut_L_gp0_tr11_dr1(raw_ps[0][45]),
.PSumOut_R_gp0_tr11_dr1(raw_ps[1][45]),
.PSumOut_L_gp0_tr11_dr2(raw_ps[0][46]),
.PSumOut_R_gp0_tr11_dr2(raw_ps[1][46]),
.PSumOut_L_gp0_tr11_dr3(raw_ps[0][47]),
.PSumOut_R_gp0_tr11_dr3(raw_ps[1][47]),
.PSumOut_L_gp0_tr12_dr0(raw_ps[0][48]),
.PSumOut_R_gp0_tr12_dr0(raw_ps[1][48]),
.PSumOut_L_gp0_tr12_dr1(raw_ps[0][49]),
.PSumOut_R_gp0_tr12_dr1(raw_ps[1][49]),
.PSumOut_L_gp0_tr12_dr2(raw_ps[0][50]),
.PSumOut_R_gp0_tr12_dr2(raw_ps[1][50]),
.PSumOut_L_gp0_tr12_dr3(raw_ps[0][51]),
.PSumOut_R_gp0_tr12_dr3(raw_ps[1][51]),
.PSumOut_L_gp0_tr13_dr0(raw_ps[0][52]),
.PSumOut_R_gp0_tr13_dr0(raw_ps[1][52]),
.PSumOut_L_gp0_tr13_dr1(raw_ps[0][53]),
.PSumOut_R_gp0_tr13_dr1(raw_ps[1][53]),
.PSumOut_L_gp0_tr13_dr2(raw_ps[0][54]),
.PSumOut_R_gp0_tr13_dr2(raw_ps[1][54]),
.PSumOut_L_gp0_tr13_dr3(raw_ps[0][55]),
.PSumOut_R_gp0_tr13_dr3(raw_ps[1][55]),
.PSumOut_L_gp0_tr14_dr0(raw_ps[0][56]),
.PSumOut_R_gp0_tr14_dr0(raw_ps[1][56]),
.PSumOut_L_gp0_tr14_dr1(raw_ps[0][57]),
.PSumOut_R_gp0_tr14_dr1(raw_ps[1][57]),
.PSumOut_L_gp0_tr14_dr2(raw_ps[0][58]),
.PSumOut_R_gp0_tr14_dr2(raw_ps[1][58]),
.PSumOut_L_gp0_tr14_dr3(raw_ps[0][59]),
.PSumOut_R_gp0_tr14_dr3(raw_ps[1][59]),
.PSumOut_L_gp0_tr15_dr0(raw_ps[0][60]),
.PSumOut_R_gp0_tr15_dr0(raw_ps[1][60]),
.PSumOut_L_gp0_tr15_dr1(raw_ps[0][61]),
.PSumOut_R_gp0_tr15_dr1(raw_ps[1][61]),
.PSumOut_L_gp0_tr15_dr2(raw_ps[0][62]),
.PSumOut_R_gp0_tr15_dr2(raw_ps[1][62]),
.PSumOut_L_gp0_tr15_dr3(raw_ps[0][63]),
.PSumOut_R_gp0_tr15_dr3(raw_ps[1][63]),
.DinTop_W_4b_L_gp1_tc0_dc0(w_in[128+:4]),
.DinTop_A_4b_L_gp1_tc0_dc0(a_in[132+:4]),
.DynFP3FP4FmtSel_L_gp1_tc0_dc0(3'b110),
.Z_E3M2_L_gp1_tc0_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc0_dc0(w_in[132+:4]),
.DinTop_A_4b_R_gp1_tc0_dc0(a_in[128+:4]),
.DynFP3FP4FmtSel_R_gp1_tc0_dc0(3'b110),
.Z_E3M2_R_gp1_tc0_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc0_dc1(w_in[136+:4]),
.DinTop_A_4b_L_gp1_tc0_dc1(a_in[140+:4]),
.DynFP3FP4FmtSel_L_gp1_tc0_dc1(3'b110),
.Z_E3M2_L_gp1_tc0_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc0_dc1(w_in[140+:4]),
.DinTop_A_4b_R_gp1_tc0_dc1(a_in[136+:4]),
.DynFP3FP4FmtSel_R_gp1_tc0_dc1(3'b110),
.Z_E3M2_R_gp1_tc0_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc1_dc0(w_in[144+:4]),
.DinTop_A_4b_L_gp1_tc1_dc0(a_in[148+:4]),
.DynFP3FP4FmtSel_L_gp1_tc1_dc0(3'b110),
.Z_E3M2_L_gp1_tc1_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc1_dc0(w_in[148+:4]),
.DinTop_A_4b_R_gp1_tc1_dc0(a_in[144+:4]),
.DynFP3FP4FmtSel_R_gp1_tc1_dc0(3'b110),
.Z_E3M2_R_gp1_tc1_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc1_dc1(w_in[152+:4]),
.DinTop_A_4b_L_gp1_tc1_dc1(a_in[156+:4]),
.DynFP3FP4FmtSel_L_gp1_tc1_dc1(3'b110),
.Z_E3M2_L_gp1_tc1_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc1_dc1(w_in[156+:4]),
.DinTop_A_4b_R_gp1_tc1_dc1(a_in[152+:4]),
.DynFP3FP4FmtSel_R_gp1_tc1_dc1(3'b110),
.Z_E3M2_R_gp1_tc1_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc2_dc0(w_in[160+:4]),
.DinTop_A_4b_L_gp1_tc2_dc0(a_in[164+:4]),
.DynFP3FP4FmtSel_L_gp1_tc2_dc0(3'b110),
.Z_E3M2_L_gp1_tc2_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc2_dc0(w_in[164+:4]),
.DinTop_A_4b_R_gp1_tc2_dc0(a_in[160+:4]),
.DynFP3FP4FmtSel_R_gp1_tc2_dc0(3'b110),
.Z_E3M2_R_gp1_tc2_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc2_dc1(w_in[168+:4]),
.DinTop_A_4b_L_gp1_tc2_dc1(a_in[172+:4]),
.DynFP3FP4FmtSel_L_gp1_tc2_dc1(3'b110),
.Z_E3M2_L_gp1_tc2_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc2_dc1(w_in[172+:4]),
.DinTop_A_4b_R_gp1_tc2_dc1(a_in[168+:4]),
.DynFP3FP4FmtSel_R_gp1_tc2_dc1(3'b110),
.Z_E3M2_R_gp1_tc2_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc3_dc0(w_in[176+:4]),
.DinTop_A_4b_L_gp1_tc3_dc0(a_in[180+:4]),
.DynFP3FP4FmtSel_L_gp1_tc3_dc0(3'b110),
.Z_E3M2_L_gp1_tc3_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc3_dc0(w_in[180+:4]),
.DinTop_A_4b_R_gp1_tc3_dc0(a_in[176+:4]),
.DynFP3FP4FmtSel_R_gp1_tc3_dc0(3'b110),
.Z_E3M2_R_gp1_tc3_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc3_dc1(w_in[184+:4]),
.DinTop_A_4b_L_gp1_tc3_dc1(a_in[188+:4]),
.DynFP3FP4FmtSel_L_gp1_tc3_dc1(3'b110),
.Z_E3M2_L_gp1_tc3_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc3_dc1(w_in[188+:4]),
.DinTop_A_4b_R_gp1_tc3_dc1(a_in[184+:4]),
.DynFP3FP4FmtSel_R_gp1_tc3_dc1(3'b110),
.Z_E3M2_R_gp1_tc3_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc4_dc0(w_in[192+:4]),
.DinTop_A_4b_L_gp1_tc4_dc0(a_in[196+:4]),
.DynFP3FP4FmtSel_L_gp1_tc4_dc0(3'b110),
.Z_E3M2_L_gp1_tc4_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc4_dc0(w_in[196+:4]),
.DinTop_A_4b_R_gp1_tc4_dc0(a_in[192+:4]),
.DynFP3FP4FmtSel_R_gp1_tc4_dc0(3'b110),
.Z_E3M2_R_gp1_tc4_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc4_dc1(w_in[200+:4]),
.DinTop_A_4b_L_gp1_tc4_dc1(a_in[204+:4]),
.DynFP3FP4FmtSel_L_gp1_tc4_dc1(3'b110),
.Z_E3M2_L_gp1_tc4_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc4_dc1(w_in[204+:4]),
.DinTop_A_4b_R_gp1_tc4_dc1(a_in[200+:4]),
.DynFP3FP4FmtSel_R_gp1_tc4_dc1(3'b110),
.Z_E3M2_R_gp1_tc4_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc5_dc0(w_in[208+:4]),
.DinTop_A_4b_L_gp1_tc5_dc0(a_in[212+:4]),
.DynFP3FP4FmtSel_L_gp1_tc5_dc0(3'b110),
.Z_E3M2_L_gp1_tc5_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc5_dc0(w_in[212+:4]),
.DinTop_A_4b_R_gp1_tc5_dc0(a_in[208+:4]),
.DynFP3FP4FmtSel_R_gp1_tc5_dc0(3'b110),
.Z_E3M2_R_gp1_tc5_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc5_dc1(w_in[216+:4]),
.DinTop_A_4b_L_gp1_tc5_dc1(a_in[220+:4]),
.DynFP3FP4FmtSel_L_gp1_tc5_dc1(3'b110),
.Z_E3M2_L_gp1_tc5_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc5_dc1(w_in[220+:4]),
.DinTop_A_4b_R_gp1_tc5_dc1(a_in[216+:4]),
.DynFP3FP4FmtSel_R_gp1_tc5_dc1(3'b110),
.Z_E3M2_R_gp1_tc5_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc6_dc0(w_in[224+:4]),
.DinTop_A_4b_L_gp1_tc6_dc0(a_in[228+:4]),
.DynFP3FP4FmtSel_L_gp1_tc6_dc0(3'b110),
.Z_E3M2_L_gp1_tc6_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc6_dc0(w_in[228+:4]),
.DinTop_A_4b_R_gp1_tc6_dc0(a_in[224+:4]),
.DynFP3FP4FmtSel_R_gp1_tc6_dc0(3'b110),
.Z_E3M2_R_gp1_tc6_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc6_dc1(w_in[232+:4]),
.DinTop_A_4b_L_gp1_tc6_dc1(a_in[236+:4]),
.DynFP3FP4FmtSel_L_gp1_tc6_dc1(3'b110),
.Z_E3M2_L_gp1_tc6_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc6_dc1(w_in[236+:4]),
.DinTop_A_4b_R_gp1_tc6_dc1(a_in[232+:4]),
.DynFP3FP4FmtSel_R_gp1_tc6_dc1(3'b110),
.Z_E3M2_R_gp1_tc6_dc1(5'b0),
.DinTop_W_4b_L_gp1_tc7_dc0(w_in[240+:4]),
.DinTop_A_4b_L_gp1_tc7_dc0(a_in[244+:4]),
.DynFP3FP4FmtSel_L_gp1_tc7_dc0(3'b110),
.Z_E3M2_L_gp1_tc7_dc0(5'b0),
.DinTop_W_4b_R_gp1_tc7_dc0(w_in[244+:4]),
.DinTop_A_4b_R_gp1_tc7_dc0(a_in[240+:4]),
.DynFP3FP4FmtSel_R_gp1_tc7_dc0(3'b110),
.Z_E3M2_R_gp1_tc7_dc0(5'b0),
.DinTop_W_4b_L_gp1_tc7_dc1(w_in[248+:4]),
.DinTop_A_4b_L_gp1_tc7_dc1(a_in[252+:4]),
.DynFP3FP4FmtSel_L_gp1_tc7_dc1(3'b110),
.Z_E3M2_L_gp1_tc7_dc1(5'b0),
.DinTop_W_4b_R_gp1_tc7_dc1(w_in[252+:4]),
.DinTop_A_4b_R_gp1_tc7_dc1(a_in[248+:4]),
.DynFP3FP4FmtSel_R_gp1_tc7_dc1(3'b110),
.Z_E3M2_R_gp1_tc7_dc1(5'b0),
.PSumOut_L_gp1_tr0_dr0(raw_ps[2][0]),
.PSumOut_R_gp1_tr0_dr0(raw_ps[3][0]),
.PSumOut_L_gp1_tr0_dr1(raw_ps[2][1]),
.PSumOut_R_gp1_tr0_dr1(raw_ps[3][1]),
.PSumOut_L_gp1_tr0_dr2(raw_ps[2][2]),
.PSumOut_R_gp1_tr0_dr2(raw_ps[3][2]),
.PSumOut_L_gp1_tr0_dr3(raw_ps[2][3]),
.PSumOut_R_gp1_tr0_dr3(raw_ps[3][3]),
.PSumOut_L_gp1_tr1_dr0(raw_ps[2][4]),
.PSumOut_R_gp1_tr1_dr0(raw_ps[3][4]),
.PSumOut_L_gp1_tr1_dr1(raw_ps[2][5]),
.PSumOut_R_gp1_tr1_dr1(raw_ps[3][5]),
.PSumOut_L_gp1_tr1_dr2(raw_ps[2][6]),
.PSumOut_R_gp1_tr1_dr2(raw_ps[3][6]),
.PSumOut_L_gp1_tr1_dr3(raw_ps[2][7]),
.PSumOut_R_gp1_tr1_dr3(raw_ps[3][7]),
.PSumOut_L_gp1_tr2_dr0(raw_ps[2][8]),
.PSumOut_R_gp1_tr2_dr0(raw_ps[3][8]),
.PSumOut_L_gp1_tr2_dr1(raw_ps[2][9]),
.PSumOut_R_gp1_tr2_dr1(raw_ps[3][9]),
.PSumOut_L_gp1_tr2_dr2(raw_ps[2][10]),
.PSumOut_R_gp1_tr2_dr2(raw_ps[3][10]),
.PSumOut_L_gp1_tr2_dr3(raw_ps[2][11]),
.PSumOut_R_gp1_tr2_dr3(raw_ps[3][11]),
.PSumOut_L_gp1_tr3_dr0(raw_ps[2][12]),
.PSumOut_R_gp1_tr3_dr0(raw_ps[3][12]),
.PSumOut_L_gp1_tr3_dr1(raw_ps[2][13]),
.PSumOut_R_gp1_tr3_dr1(raw_ps[3][13]),
.PSumOut_L_gp1_tr3_dr2(raw_ps[2][14]),
.PSumOut_R_gp1_tr3_dr2(raw_ps[3][14]),
.PSumOut_L_gp1_tr3_dr3(raw_ps[2][15]),
.PSumOut_R_gp1_tr3_dr3(raw_ps[3][15]),
.PSumOut_L_gp1_tr4_dr0(raw_ps[2][16]),
.PSumOut_R_gp1_tr4_dr0(raw_ps[3][16]),
.PSumOut_L_gp1_tr4_dr1(raw_ps[2][17]),
.PSumOut_R_gp1_tr4_dr1(raw_ps[3][17]),
.PSumOut_L_gp1_tr4_dr2(raw_ps[2][18]),
.PSumOut_R_gp1_tr4_dr2(raw_ps[3][18]),
.PSumOut_L_gp1_tr4_dr3(raw_ps[2][19]),
.PSumOut_R_gp1_tr4_dr3(raw_ps[3][19]),
.PSumOut_L_gp1_tr5_dr0(raw_ps[2][20]),
.PSumOut_R_gp1_tr5_dr0(raw_ps[3][20]),
.PSumOut_L_gp1_tr5_dr1(raw_ps[2][21]),
.PSumOut_R_gp1_tr5_dr1(raw_ps[3][21]),
.PSumOut_L_gp1_tr5_dr2(raw_ps[2][22]),
.PSumOut_R_gp1_tr5_dr2(raw_ps[3][22]),
.PSumOut_L_gp1_tr5_dr3(raw_ps[2][23]),
.PSumOut_R_gp1_tr5_dr3(raw_ps[3][23]),
.PSumOut_L_gp1_tr6_dr0(raw_ps[2][24]),
.PSumOut_R_gp1_tr6_dr0(raw_ps[3][24]),
.PSumOut_L_gp1_tr6_dr1(raw_ps[2][25]),
.PSumOut_R_gp1_tr6_dr1(raw_ps[3][25]),
.PSumOut_L_gp1_tr6_dr2(raw_ps[2][26]),
.PSumOut_R_gp1_tr6_dr2(raw_ps[3][26]),
.PSumOut_L_gp1_tr6_dr3(raw_ps[2][27]),
.PSumOut_R_gp1_tr6_dr3(raw_ps[3][27]),
.PSumOut_L_gp1_tr7_dr0(raw_ps[2][28]),
.PSumOut_R_gp1_tr7_dr0(raw_ps[3][28]),
.PSumOut_L_gp1_tr7_dr1(raw_ps[2][29]),
.PSumOut_R_gp1_tr7_dr1(raw_ps[3][29]),
.PSumOut_L_gp1_tr7_dr2(raw_ps[2][30]),
.PSumOut_R_gp1_tr7_dr2(raw_ps[3][30]),
.PSumOut_L_gp1_tr7_dr3(raw_ps[2][31]),
.PSumOut_R_gp1_tr7_dr3(raw_ps[3][31]),
.PSumOut_L_gp1_tr8_dr0(raw_ps[2][32]),
.PSumOut_R_gp1_tr8_dr0(raw_ps[3][32]),
.PSumOut_L_gp1_tr8_dr1(raw_ps[2][33]),
.PSumOut_R_gp1_tr8_dr1(raw_ps[3][33]),
.PSumOut_L_gp1_tr8_dr2(raw_ps[2][34]),
.PSumOut_R_gp1_tr8_dr2(raw_ps[3][34]),
.PSumOut_L_gp1_tr8_dr3(raw_ps[2][35]),
.PSumOut_R_gp1_tr8_dr3(raw_ps[3][35]),
.PSumOut_L_gp1_tr9_dr0(raw_ps[2][36]),
.PSumOut_R_gp1_tr9_dr0(raw_ps[3][36]),
.PSumOut_L_gp1_tr9_dr1(raw_ps[2][37]),
.PSumOut_R_gp1_tr9_dr1(raw_ps[3][37]),
.PSumOut_L_gp1_tr9_dr2(raw_ps[2][38]),
.PSumOut_R_gp1_tr9_dr2(raw_ps[3][38]),
.PSumOut_L_gp1_tr9_dr3(raw_ps[2][39]),
.PSumOut_R_gp1_tr9_dr3(raw_ps[3][39]),
.PSumOut_L_gp1_tr10_dr0(raw_ps[2][40]),
.PSumOut_R_gp1_tr10_dr0(raw_ps[3][40]),
.PSumOut_L_gp1_tr10_dr1(raw_ps[2][41]),
.PSumOut_R_gp1_tr10_dr1(raw_ps[3][41]),
.PSumOut_L_gp1_tr10_dr2(raw_ps[2][42]),
.PSumOut_R_gp1_tr10_dr2(raw_ps[3][42]),
.PSumOut_L_gp1_tr10_dr3(raw_ps[2][43]),
.PSumOut_R_gp1_tr10_dr3(raw_ps[3][43]),
.PSumOut_L_gp1_tr11_dr0(raw_ps[2][44]),
.PSumOut_R_gp1_tr11_dr0(raw_ps[3][44]),
.PSumOut_L_gp1_tr11_dr1(raw_ps[2][45]),
.PSumOut_R_gp1_tr11_dr1(raw_ps[3][45]),
.PSumOut_L_gp1_tr11_dr2(raw_ps[2][46]),
.PSumOut_R_gp1_tr11_dr2(raw_ps[3][46]),
.PSumOut_L_gp1_tr11_dr3(raw_ps[2][47]),
.PSumOut_R_gp1_tr11_dr3(raw_ps[3][47]),
.PSumOut_L_gp1_tr12_dr0(raw_ps[2][48]),
.PSumOut_R_gp1_tr12_dr0(raw_ps[3][48]),
.PSumOut_L_gp1_tr12_dr1(raw_ps[2][49]),
.PSumOut_R_gp1_tr12_dr1(raw_ps[3][49]),
.PSumOut_L_gp1_tr12_dr2(raw_ps[2][50]),
.PSumOut_R_gp1_tr12_dr2(raw_ps[3][50]),
.PSumOut_L_gp1_tr12_dr3(raw_ps[2][51]),
.PSumOut_R_gp1_tr12_dr3(raw_ps[3][51]),
.PSumOut_L_gp1_tr13_dr0(raw_ps[2][52]),
.PSumOut_R_gp1_tr13_dr0(raw_ps[3][52]),
.PSumOut_L_gp1_tr13_dr1(raw_ps[2][53]),
.PSumOut_R_gp1_tr13_dr1(raw_ps[3][53]),
.PSumOut_L_gp1_tr13_dr2(raw_ps[2][54]),
.PSumOut_R_gp1_tr13_dr2(raw_ps[3][54]),
.PSumOut_L_gp1_tr13_dr3(raw_ps[2][55]),
.PSumOut_R_gp1_tr13_dr3(raw_ps[3][55]),
.PSumOut_L_gp1_tr14_dr0(raw_ps[2][56]),
.PSumOut_R_gp1_tr14_dr0(raw_ps[3][56]),
.PSumOut_L_gp1_tr14_dr1(raw_ps[2][57]),
.PSumOut_R_gp1_tr14_dr1(raw_ps[3][57]),
.PSumOut_L_gp1_tr14_dr2(raw_ps[2][58]),
.PSumOut_R_gp1_tr14_dr2(raw_ps[3][58]),
.PSumOut_L_gp1_tr14_dr3(raw_ps[2][59]),
.PSumOut_R_gp1_tr14_dr3(raw_ps[3][59]),
.PSumOut_L_gp1_tr15_dr0(raw_ps[2][60]),
.PSumOut_R_gp1_tr15_dr0(raw_ps[3][60]),
.PSumOut_L_gp1_tr15_dr1(raw_ps[2][61]),
.PSumOut_R_gp1_tr15_dr1(raw_ps[3][61]),
.PSumOut_L_gp1_tr15_dr2(raw_ps[2][62]),
.PSumOut_R_gp1_tr15_dr2(raw_ps[3][62]),
.PSumOut_L_gp1_tr15_dr3(raw_ps[2][63]),
.PSumOut_R_gp1_tr15_dr3(raw_ps[3][63]));
fp32_scale_mult tensor_scales(.clk(clk),.rst(~rst_n),.clock_enable(1'b1),.in_valid(1'b1),.X(global_w),.Y(global_a),.R(global_product),.out_valid(unused_global));
for(genvar block=0;block<4;block=block+1)begin:blocks
for(genvar row=0;row<64;row=row+1)begin:rows
always @(posedge clk or negedge rst_n)if(!rst_n)ws[block][row]<=0;else if(!WqLock)begin
if(row==0)ws[block][row]<=w_scale[8*block+:8];else ws[block][row]<=ws[block][row-1];end
reg[7:0]ad[40+row/4];reg[15:0]as_bf,ws_bf;reg[31:0]rd[4];
wire[31:0]bs,scaled;wire uv0,uv1,uv2;
always @(posedge clk)begin
ad[0]<=a_scale[8*block+:8];for(integer i=1;i<40+row/4;i=i+1)ad[i]<=ad[i-1];
as_bf<=decode(ad[39+row/4]);ws_bf<=decode(ws[block][row]);
rd[0]<=fixed_to_fp32($signed(raw_ps[block][row]));for(integer i=1;i<4;i=i+1)rd[i]<=rd[i-1];end
bf16_fpmult_to_fp32 block_scales(.clk(clk),.rst(~rst_n),.clock_enable(1'b1),.in_valid(1'b1),.X(as_bf),.Y(ws_bf),.R(bs),.out_valid(uv0));
fp32_scale_mult apply_block(.clk(clk),.rst(~rst_n),.clock_enable(1'b1),.in_valid(1'b1),.X(rd[3]),.Y(bs),.R(scaled),.out_valid(uv1));
fp32_scale_mult apply_global(.clk(clk),.rst(~rst_n),.clock_enable(1'b1),.in_valid(1'b1),.X(scaled),.Y(global_product),.R(partial[block][row]),.out_valid(uv2));
end end
for(genvar row=0;row<64;row=row+1)begin:merge
wire[31:0]s0,s1;
fp32_add_pipe a0(.clk(clk),.rst_n(rst_n),.x(partial[0][row]),.y(partial[1][row]),.result(s0));
fp32_add_pipe a1(.clk(clk),.rst_n(rst_n),.x(partial[2][row]),.y(partial[3][row]),.result(s1));
fp32_add_pipe a2(.clk(clk),.rst_n(rst_n),.x(s0),.y(s1),.result(matrix_out[row*32+:32]));end
endmodule
