// Code your testbench here
// or browse Examples

module tb_InputWrapper;

    logic clk;
    logic rst;
    logic startData;
    logic ReadyForInput;
    logic [7:0] bus;
    logic ReadyToAccept;
    logic start;
  logic [7:0] A1,A2,B1, B2;

    InputWrapper uut (
        .clk(clk),
        .rst(rst),
        .startData(startData),
        .ReadyForInput(ReadyForInput),
        .data_in(bus),
        .ReadyToAccept(ReadyToAccept),
        .start(start),
      .A({A2,A1}),
      .B({B2,B1})
    );

    always #3 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        startData = 0;
        ReadyForInput = 0;
        bus = 8'b0;
        
        #10;
        rst = 0;
        #10;
        
        #10 startData = 1; bus = 8'd18; #10; startData = 0;#10
      	bus = 8'd232;
      	#10
      	#10 startData = 1;
        #10 bus = 8'd52; #10;
      	startData = 0;
        #12;
        startData =1;
        #20; bus = 8'd86; #10;

		bus = 8'd211;
      	#14;
      	startData =0;
        #10
      	startData =1;
      	#12;
        bus = 8'd120; #20;
        startData = 0;
        #10 ReadyForInput = 1; #10; ReadyForInput = 0;
        #20;
        startData = 1; bus = 8'd170; #10; startData = 0;
        #10 bus = 8'd187; #10;
        #10 bus = 8'd204; #10;
        #10 bus = 8'd221; #10;

        ReadyForInput = 1; #10; ReadyForInput = 0;
        
        #50;
        $finish;
    end

  	  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end	
  
endmodule
