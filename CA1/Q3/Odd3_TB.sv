module XOR_TB();
  
  logic a,b,c;
  
  wire w1,w2,w3;
  
  My_XOR xor1(a,b,c,w1);
  Odd3_Maj xor2(a,b,c,w2);
  Odd3 xor3(a,b,c,w3);

  initial begin
    #200;
    a=1;b=1;c=0; #200; 
    a=0; #200;
    a=1; #200;
    c=1; #200;
    a=0;
    #200 $stop;
  end
  
endmodule