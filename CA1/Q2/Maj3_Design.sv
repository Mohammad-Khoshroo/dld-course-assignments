module Maj3(input A,B,C, output W);
  
  assign#(34,23) W = (A&B)|(B&C)|(C&A);
  
endmodule