module tb_register_controller;
reg clk, rst, rd_en, wr_en;
wire full, empty, rd_valid, wr_valid;
wire [3:0] rd_addr, wr_addr;

register_controller DUT (.clk(clk), .rst(rst), .rd_en(rd_en), .wr_en(wr_en), .full(full), .empty(empty), .rd_valid(rd_valid), .wr_valid(wr_valid), .rd_addr(rd_addr), .wr_addr(wr_addr));

initial clk = 0;
always #5 clk = ~clk;

initial begin
// set all values to 0
wr_en = 0; rd_en = 0; rst = 1;
#10;
rst = 0; wr_en = 1;
#10;
wr_en = 0; rd_en = 1;
#10;
$finish;
end
endmodule
