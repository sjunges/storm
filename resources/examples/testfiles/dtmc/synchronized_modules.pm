// The modules synchronize on both actions and at most one action is enabled in every state, so every state has at most one distribution.
dtmc

module first
	x : [0..2] init 0;

	[a] x<2 -> 0.5 : (x'=x) + 0.5 : (x'=x+1);
	[b] x=2 -> 1 : (x'=0);
endmodule

module second
	y : [0..1] init 0;

	[a] true -> 0.3 : (y'=0) + 0.7 : (y'=1);
	[b] y=1 -> 1 : (y'=0);
endmodule
