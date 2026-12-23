// The modules synchronize on a, and the first of them writes the global variable.
dtmc

global g : [0..1] init 0;

module first
	x : [0..1] init 0;

	[a] x=0 -> 0.5 : (x'=1) + 0.5 : (x'=1) & (g'=1);
endmodule

module second
	y : [0..1] init 0;

	[a] y=0 -> 0.5 : (y'=0) + 0.5 : (y'=1);
endmodule
