`timescale 1ns/1ps
`include "MUX_2to1.v"
`include "MUX_4to1.v"
// =============================================================================
// Student ID: 113101011
// Module: ALU_1bit — 1-bit ALU slice (gate-level combinational)
// =============================================================================

module ALU_1bit(
	input				src1,
	input				src2,
	input				less,
	input 				Ainvert,
	input				Binvert,
	input 				cin,
	input 	    [2-1:0] operation,
	output				result,
	output				cout,
	output				sum_out
	);

	wire a_inv;
	wire b_inv;
	wire a_muxed;
	wire b_muxed;
	wire and_out;
	wire or_out;
	wire axb;
	wire sum_fa;
	wire t_c0;
	wire t_c1;

	not u_na(a_inv, src1);
	not u_nb(b_inv, src2);

	MUX_2to1 u_mux_a(
		.src1(src1),
		.src2(a_inv),
		.select(Ainvert),
		.result(a_muxed)
	);

	MUX_2to1 u_mux_b(
		.src1(src2),
		.src2(b_inv),
		.select(Binvert),
		.result(b_muxed)
	);

	and u_and(and_out, a_muxed, b_muxed);
	or  u_or(or_out, a_muxed, b_muxed);

	xor u_axb(axb, a_muxed, b_muxed);
	xor u_sum(sum_fa, axb, cin);
	buf u_buf_sum(sum_out, sum_fa);

	and u_tc0(t_c0, a_muxed, b_muxed);
	and u_tc1(t_c1, axb, cin);
	or  u_cout(cout, t_c0, t_c1);

	MUX_4to1 u_mux_res(
		.src1(and_out),
		.src2(or_out),
		.src3(less),
		.src4(sum_fa),
		.select(operation),
		.result(result)
	);

endmodule
