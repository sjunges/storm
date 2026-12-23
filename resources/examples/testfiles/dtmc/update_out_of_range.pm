// For y=1, the second update of the second module leaves the range of y. The DD-based builders drop this transition and normalize the remaining ones.
dtmc

module first
	x : [0..1] init 0;

	[a] true -> 0.5 : (x'=0) + 0.5 : (x'=1);
endmodule

module second
	y : [0..1] init 0;

	[a] true -> 0.5 : (y'=y) + 0.5 : (y'=y+1);
endmodule
