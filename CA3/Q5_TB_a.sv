module TB_5 ();
  
  logic D = 0;
  logic CLK = 1;
  logic R = 1;
  wire Q, Q_bar;
  
  LowReset_HighCLK_DLatch latch1(D, CLK, R, Q, Q_bar);
  
  always #40 D = ~D;
  always #10 CLK = ~CLK;
  always #100 R = ~R;
  initial #500 $stop;
  
endmodule
   
