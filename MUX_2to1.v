`timescale 1ns/1ps
// =============================================================================
// Student ID: 113101011
// Module: MUX_2to1 — 2-to-1 multiplexer (gate-level combinational)
// =============================================================================

module MUX_2to1(
	input      src1,
	input      src2,
	input	   select,
	output     result
	);

	wire nsel;
	wire t0;
	wire t1;

	not u_not_sel(nsel, select);
	and u_and0(t0, nsel, src1);
	and u_and1(t1, select, src2);
	or  u_or_out(result, t0, t1);

endmodule
