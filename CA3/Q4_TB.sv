module TB_4();
  
  logic D = 0;
  logic CLK = 1;
  wire Q, Q_bar;
  
  HighCLK_DLatch latch1(D, CLK, Q, Q_bar);
  
  always #13 CLK = ~CLK;
  always #40 D = ~D;
  
  initial #500 $stop;

endmodule
   