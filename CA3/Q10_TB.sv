module TB_10();

  logic [7:0] A = 8'b11111111;
  logic RST = 1'b0;
  logic CLK = 1'b1;
  
  wire [7:0] Q;
  wire [7:0] Q1;
  
  Sequence_Adder A1(A, RST, CLK, Q);
  Sequence_Adder_DFF A2(A, ~RST, CLK, Q1);
        
  always #50 CLK = ~CLK;
    
  initial begin
    #700;
    RST = 1'b1;
    #700;
    A = 8'd10;
    #700 A = 8'd20;
    #700 A = 8'd32;
    #700 A = 8'd48;
    #700 RST = 1'b0;
    #700 A = 8'd15;
    #100; $stop;
  end

endmodule