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