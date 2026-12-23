// Commands with two different action labels are enabled in the initial state. In a DTMC, each of them is taken with probability 1/2.
dtmc

module main
	s : [0..2] init 0;

	[a] s=0 -> 1 : (s'=1);
	[b] s=0 -> 1 : (s'=2);
	[a] s>0 -> 1 : (s'=s);
endmodule
