//*******************************************************************************
// SystemVerilog Wrapper for FloPoCo Floating Point Multiplier
// Data Type: BF16 inputs, FP32 output
// Data Path: IEEE BF16 -> Internal FP32 -> FPMult_FP32 -> IEEE FP32
//*******************************************************************************

`timescale 1ns / 1ps

module bf16_fpmult_to_fp32 (
    input  logic        clk,
    input  logic        rst,
    input  logic        clock_enable,
    input  logic        in_valid,
    input  logic [15:0] X,
    input  logic [15:0] Y,
    output logic [31:0] R,
    output logic        out_valid
);

    // BF16 operands are promoted to FloPoCo's internal FP32 format before multiply.
    logic [33:0] x_flopoco;
    logic [33:0] y_flopoco;
    logic [33:0] r_flopoco;
logic [31:0] raw_result;

    InputIEEE_BF16_to_FP32 input_conv_x (
        .CLK(clk),
        .RST(rst),
        .CE (clock_enable),
        .X  (X),
        .R  (x_flopoco)
    );

    InputIEEE_BF16_to_FP32 input_conv_y (
        .CLK(clk),
        .RST(rst),
        .CE (clock_enable),
        .X  (Y),
        .R  (y_flopoco)
    );

    FPMult_FP32_ScaleBF16 fpmult_core (
        .CLK(clk),
        .CE (clock_enable),
        .RST(rst),
        .X  (x_flopoco),
        .Y  (y_flopoco),
        .R  (r_flopoco)
    );

    OutputIEEE_FP32 output_conv (
        .CLK(clk),
        .RST(rst),
        .CE (clock_enable),
        .X  (r_flopoco),
        .R  (raw_result)
    );

    always_ff @(posedge clk or posedge rst) begin
        if (rst) R <= 0;
        else if (clock_enable) R <= raw_result;
    end
    // =========================================================================
    // Valid pipeline.
    // PIPE_IN=0, PIPE_CORE=2, PIPE_OUT=0, PIPE_TOTAL=2
    // =========================================================================
    localparam int PIPE_TOTAL = 3;

    generate
        if (PIPE_TOTAL == 0) begin : g_no_pipe
            assign out_valid = in_valid;
        end else if (PIPE_TOTAL == 1) begin : g_one_pipe
            logic vld_d;
            always_ff @(posedge clk or posedge rst) begin
                if (rst) begin
                    vld_d <= 1'b0;
                end else if (clock_enable) begin
                    vld_d <= in_valid;
                end
            end
            assign out_valid = vld_d;
        end else begin : g_pipe
            logic [PIPE_TOTAL-1:0] vld_sr;
            always_ff @(posedge clk or posedge rst) begin
                if (rst) begin
                    vld_sr <= '0;
                end else if (clock_enable) begin
                    vld_sr <= {vld_sr[PIPE_TOTAL-2:0], in_valid};
                end
            end
            assign out_valid = vld_sr[PIPE_TOTAL-1];
        end
    endgenerate

endmodule

//*******************************************************************************
// End of bf16_fpmult_to_fp32
//*******************************************************************************
