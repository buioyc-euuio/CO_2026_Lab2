`timescale 1ns/1ps
// =============================================================================
// Student ID: 113101011
// Module: MUX_4to1 — 4-to-1 multiplexer (gate-level combinational)
// =============================================================================

module MUX_4to1(
	input			src1,
	input			src2,
	input			src3,
	input			src4,
	input   [2-1:0] select,
	output			result
	);

	wire s0n;
	wire s1n;
	wire m00;
	wire m01;
	wire m10;
	wire m11;
	wire t0;
	wire t1;

	not u_ns0(s0n, select[0]);
	not u_ns1(s1n, select[1]);

	and u_m00(m00, s1n, s0n, src1);
	and u_m01(m01, s1n, select[0], src2);
	and u_m10(m10, select[1], s0n, src3);
	and u_m11(m11, select[1], select[0], src4);

	or u_t0(t0, m00, m01);
	or u_t1(t1, m10, m11);
	or u_out(result, t0, t1);

endmodule
