module add_int_rca #(parameter WIDTH=8)(input wire[WIDTH-1:0]Operand_1,Operand_2,input wire Cin,output wire[WIDTH-1:0]Sum,output wire Cout);
generate if(WIDTH==18)begin:use_dsp_add
(* use_dsp="yes" *)wire[WIDTH:0]v;
assign v={1'b0,Operand_1}+{1'b0,Operand_2}+Cin;assign {Cout,Sum}=v;
end else begin:use_lut_add
assign {Cout,Sum}=Operand_1+Operand_2+Cin;end endgenerate
endmodule
