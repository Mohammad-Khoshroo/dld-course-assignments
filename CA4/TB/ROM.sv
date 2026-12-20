module harmonicNumbers_ROM_tb;

    logic clk;
    logic rst;
    logic [3:0] address;
    logic [15:0] data_out;

    harmonicNumbers_ROM uut (
        .clk(clk),
        .address(address),
        .data_out(data_out),
        .rst(rst)
    );

    always #5 clk = ~clk;

    initial begin
        rst = 1;
        clk = 0;
        address = 4'd0;
        #10;
        rst = 0;
        repeat(16) begin
            #10;
            address = address + 1;
        end

        $finish;
    end



endmodule