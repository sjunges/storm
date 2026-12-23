// A command without action label is enabled in each of the two modules in the initial state. In a DTMC, each of them is taken with probability 1/2.
dtmc

module first
	x : [0..1] init 0;

	[] x=0 -> 1 : (x'=1);
endmodule

module second
	y : [0..1] init 0;

	[] y=0 -> 1 : (y'=1);
endmodule
