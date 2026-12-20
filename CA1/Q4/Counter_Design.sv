module Maj(input A,B,C, output W);
  
  assign#(34,23) W = (A&B)|(B&C)|(C&A);
                 W = At least 2 One in input;

endmodule

module Odd3(input A,B,C, output W);
  
  assign#(46,50) W = (A&~B&~C)|(~A&B&~C)|(~A&~B&C)|(A&B&C);
                 W = A ^ B ^ C;
endmodule

module Three_Bit_Counter(input A,B,C, output W1,W0);
  
  Maj Bit_One(A,B,C,W1);
  
  Odd3 Bit_Zero(A,B,C,W0);
  
endmodule