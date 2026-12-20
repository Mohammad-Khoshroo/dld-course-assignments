module TB_8();
  
  
  logic D = 0;
  logic CLK = 1;
  logic RST = 1'b0;
  
  wire Q, Q_bar;
  wire Q1, Q1_bar;

  DFF FF1(D, CLK, RST, Q, Q_bar);
  HighCLK_DLatch latch1(D, CLK, Q1, Q1_bar);
  
  always #13 CLK = ~CLK;
  always #40 D = ~D;
  
  initial #500 $stop;
  
endmodule
   