`timescale 1ns/1ps
`include "ALU_1bit.v"
// =============================================================================
// Student ID: 113101011
// Module: ALU — 32-bit ALU top (gate-level combinational; ALU_control =
//          {Ainvert, Binvert, Operation[1:0]})
// =============================================================================

module ALU(
	input                   rst_n,
	input	     [32-1:0]	src1,
	input	     [32-1:0]	src2,
	input 	     [ 4-1:0] 	ALU_control,
	output reg   [32-1:0]	result,
	output reg              zero,
	output reg              cout,
	output reg              overflow
	);

	wire Ainvert;
	wire Binvert;
	wire [1:0] op_alu;

	wire [32:0] cwire;
	wire [31:0] res_w;
	wire [31:0] sum_w;
	wire [31:0] less_in;
	wire set_msb;
	wire ovf_addsub;
	wire ovf_g;
	wire cout_addsub;
	wire z_raw;

	buf b_ai(Ainvert, ALU_control[3]);
	buf b_bi(Binvert, ALU_control[2]);
	buf b_op0(op_alu[0], ALU_control[0]);
	buf b_op1(op_alu[1], ALU_control[1]);

	buf b_c0(cwire[0], Binvert);

	genvar gi;
	generate
		for (gi = 0; gi < 32; gi = gi + 1) begin : g_alu
			ALU_1bit u1b(
				.src1(src1[gi]),
				.src2(src2[gi]),
				.less(less_in[gi]),
				.Ainvert(Ainvert),
				.Binvert(Binvert),
				.cin(cwire[gi]),
				.operation(op_alu),
				.result(res_w[gi]),
				.cout(cwire[gi+1]),
				.sum_out(sum_w[gi])
			);
		end
	endgenerate

	xor u_set(set_msb, sum_w[31], cwire[31], cwire[32]);
	buf b_l0(less_in[0], set_msb);

	genvar gj;
	generate
		for (gj = 1; gj < 32; gj = gj + 1) begin : g_less0
			buf b_lz(less_in[gj], 1'b0);
		end
	endgenerate

	xor u_ovf(ovf_addsub, cwire[31], cwire[32]);
	and a_op11(ovf_g, ovf_addsub, ALU_control[1], ALU_control[0]);

	and a_cout(cout_addsub, cwire[32], ALU_control[1], ALU_control[0]);

	nor u_nor_z(z_raw,
		res_w[0],  res_w[1],  res_w[2],  res_w[3],
		res_w[4],  res_w[5],  res_w[6],  res_w[7],
		res_w[8],  res_w[9],  res_w[10], res_w[11],
		res_w[12], res_w[13], res_w[14], res_w[15],
		res_w[16], res_w[17], res_w[18], res_w[19],
		res_w[20], res_w[21], res_w[22], res_w[23],
		res_w[24], res_w[25], res_w[26], res_w[27],
		res_w[28], res_w[29], res_w[30], res_w[31]
	);

	wire rst_n_w;
	buf b_rst(rst_n_w, rst_n);

	always @(*) begin
		if (rst_n_w === 1'b0) begin
			result   = 32'b0;
			zero     = 1'b1;
			cout     = 1'b0;
			overflow = 1'b0;
		end
		else begin
			result   = res_w;
			zero     = z_raw;
			cout     = cout_addsub;
			overflow = ovf_g;
		end
	end

endmodule
