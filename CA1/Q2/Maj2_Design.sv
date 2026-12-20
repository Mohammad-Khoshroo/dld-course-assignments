module My_NAND(input A,B, output W);
  
  supply1 vdd;
  supply0 gnd;
  
  wire x;
  
  nmos#(3,5,7) Na(W,x,A);
  nmos#(3,5,7) Nb(x,gnd,B);
  
  pmos#(4,7,9) Pa(W,vdd,A);
  pmos#(4,7,9) Pb(W,vdd,B);
  
endmodule

module Maj2(input A,B,C, output W);

  wire I,J,K;
  
  My_NAND(A,B,I);
  My_NAND(B,C,J);
  My_NAND(C,A,K);
  
endmodule