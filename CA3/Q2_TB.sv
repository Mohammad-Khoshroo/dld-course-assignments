module TB_2();
  
  logic S,R;
  logic CLK = 1;
  wire Q,Q_bar;
  
  SRLatch latch1(S,R,CLK,Q,Q_bar);
  
  always #12 CLK = ~CLK;
  
  initial begin
    S = 0; R = 1;
    #30
    S = 1;
    #30
    R = 0;
    #30
    R = 1;
    #30;
    S = 0;
    #30;
    S = 1;
    #30; CLK = 1;
    #30
    S = 1;
    #30
    R = 0;
    #30
    R = 1;
    #30;
    S = 0;
    #30;
    R = 0;
    #30;$stop;
  end

endmodule
   

