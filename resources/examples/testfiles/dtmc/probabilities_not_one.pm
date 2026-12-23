// The probabilities of the command of the first module sum to 1/2. The DD-based builders normalize them.
dtmc

module first
	x : [0..2] init 0;

	[] x=0 -> 0.25 : (x'=1) + 0.25 : (x'=2);
endmodule

module second
	y : [0..1] init 0;

	[] x>0 & y=0 -> 1 : (y'=1);
endmodule
