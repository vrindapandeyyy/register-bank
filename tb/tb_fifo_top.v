module tb_fifo_top;
reg clk, rst, rd_en, wr_en;
reg [7:0] data_in;
wire [7:0] data_out;
wire full, empty, rd_valid, wr_valid;
wire [3:0] rd_addr, wr_addr;

register_controller CTRL (.clk(clk), .rst(rst), .rd_en(rd_en), .wr_en(wr_en), .full(full), .empty(empty), .rd_valid(rd_valid), .wr_valid(wr_valid), .rd_addr(rd_addr), .wr_addr(wr_addr));
register_bank_16x8 BANK (.data_in(data_in), .rd_addr(rd_addr), .wrt_addr(wr_addr), .clk(clk), .rst(rst), .rd_en(rd_valid), .wr_en(wr_valid), .data_out(data_out));

initial clk = 0;
always #5 clk = ~clk;

initial begin
wr_en = 0; rd_en = 0; data_in = 0; rst = 1;
#10; rst = 0;
wr_en = 1; data_in = 8'd10; #10;
data_in = 8'd20; #10;
data_in = 8'd30; #10;
wr_en = 0; rd_en = 1; #10;
$display("read 1 = %0d", data_out);
#10; $display("read 2 = %0d", data_out);
#10; $display("read 3 = %0d", data_out);
$finish;
end
endmodule
