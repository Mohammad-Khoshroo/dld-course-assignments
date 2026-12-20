module Maj1(input A,B,C, output W);
  
  supply1 vdd;
  supply0 gnd;
  
  wire X,Y,Z,M,N,O;
  
  pmos#(4,7,9) P1a(X,vdd,A);
  pmos#(4,7,9) P2a(Y,X,A);
  pmos#(4,7,9) P1b(X,vdd,B);
  pmos#(4,7,9) P2b(Z,Y,B);
  pmos#(4,7,9) P1c(Y,X,C);
  pmos#(4,7,9) P2c(Z,Y,C);
  
  nmos#(3,5,7) N1a(N,gnd,A);
  nmos#(3,5,7) N2a(Z,M,A);
  nmos#(3,5,7) N1b(M,gnd,B);
  nmos#(3,5,7) N2b(Z,O,B);
  nmos#(3,5,7) N1c(O,gnd,C);
  nmos#(3,5,7) N2c(Z,N,C);
  
  // Inverter
  nmos#(3,5,7) Ni(W,gnd,Z);
  pmos#(4,7,9) Pi(W,vdd,Z);
  
endmodule

module Inverter(input A,output Ai);
  
  supply1 vdd;
  supply0 gnd;
  
  nmos#(3,5,7) N1(Ai,gnd,A);
  pmos#(4,7,9) P1(Ai,vdd,A);
  
endmodule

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

  wire I,J,K,L,Li;
  
  My_NAND G1(A,B,I);
  My_NAND G2(B,C,J);
  My_NAND G3(C,A,K);
  My_NAND G4(I,J,L);
  My_NAND G5(Li,K,W);
  
  Inverter G6(L,Li);
  
endmodule

module Maj3(input A,B,C, output W);
  
  assign#(34,23) W = (A&B)|(B&C)|(C&A);
  
endmodule