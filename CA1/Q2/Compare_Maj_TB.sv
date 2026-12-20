module Majority_TB();
  
  logic a,b,c;
  
  wire w1,w2,w3;
  
  Maj1 G1(a,b,c,w1);
  Maj2 G2(a,b,c,w2);
  Maj3 G3(a,b,c,w3);
  
  initial begin
    #100; 
    a=1;b=1;c=0; #100;
    b=0; #100;
    a=1;b=1;c=0; #100;
    #100 $stop;
  end

endmodule