module TB_5B();

  logic [7:0] I;
  logic RST,CLK;
  wire [7:0] Q;

  Register8bit Reg1(I,RST,CLK,Q);


  initial begin
   I = 8'b11111111; CLK = 1; RST = 1;
   #50;
   I = 8'b01111111;
   #50;
   I = 8'b00111111;
   #50;
   I = 8'b00011111;
   #50;
   RST = 0;
   #50;
   RST = 1;
   I = 8'b00010000;
   #50;
   CLK = 0;
   #50;$stop;
   end

endmodule