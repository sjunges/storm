// The system composition renames b to a and hides c. Then a is enabled twice for x=0, and c is enabled together with the command without action
// label for x=1. In a DTMC, each of the two is taken with probability 1/2.
dtmc

module main
	x : [0..3] init 0;

	[a] x=0 -> 1 : (x'=1);
	[b] x=0 -> 1 : (x'=2);
	[c] x=1 -> 1 : (x'=2);
	[] x=1 -> 1 : (x'=3);
	[] x>1 -> 1 : (x'=x);
endmodule

system
	(main {b <- a}) / {c}
endsystem
