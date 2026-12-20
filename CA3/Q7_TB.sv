module TB_7();

  logic [7:0] A = 8'b11111111;
  logic RST = 1'b0;
  logic CLK = 1'b1;
  wire [7:0] Q;
  
  Sequence_Adder A1(A, RST, CLK, Q);

  always #50 CLK = ~CLK;
  
  initial begin
   #400;
   RST=1;
   #400;
   #400 A = 8'd10;
   #400 A = 8'd20;
   #400 A = 8'd32;
   #400 A = 8'd48;
   #400 RST = 1'b0;
   #400 A = 8'd15;
   #100; $stop;
  end

endmodule