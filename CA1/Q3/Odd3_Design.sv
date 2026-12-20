module Maj(input A,B,C, output W);
  
  assign#(34,23) W = (A&B)|(B&C)|(C&A);
  
endmodule

module Inverter(input A, output Ai);

  assign#(7,9) Ai = ~A;

endmodule

module My_XOR(input A,B,C, output W);
  
  wire Ai,Bi,Ci,Zi;
  wire X,Y,Z,I,J;
  
  Maj Maj1(Ai,B,1'b0,X);
  Maj Maj2(Bi,A,1'b0,Y);
  Maj Maj3(X,Y,1'b1,Z);
  Maj Maj4(Zi,C,1'b0,I);
  Maj Maj5(Ci,Z,1'b0,J);
  Maj Maj6(I,J,1'b1,W);
  
  Inverter Inv1(A,Ai);
  Inverter Inv2(B,Bi);
  Inverter Inv3(C,Ci);
  Inverter Inv4(Z,Zi);
  
endmodule

module Odd3_Maj(input A,B,C, output W);
  
  assign#(143,130) W = (A&~B&~C)|(~A&B&~C)|(~A&~B&C)|(A&B&C);
  
endmodule

module Odd3(input A,B,C, output W);
  
  assign#(46,50) W = (A&~B&~C)|(~A&B&~C)|(~A&~B&C)|(A&B&C);

endmodule