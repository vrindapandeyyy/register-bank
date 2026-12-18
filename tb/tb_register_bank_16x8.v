module tb_register_bank_16x8;
reg [7:0] data_in;
reg [3:0] rd_addr, wrt_addr;
reg clk, rst, rd_en, wr_en;
wire [7:0] data_out;

register_bank_16x8 DUT (.data_in(data_in), .rd_addr(rd_addr), .wrt_addr(wrt_addr), .clk(clk), .rst(rst), .rd_en(rd_en), .wr_en(wr_en), .data_out(data_out));

initial clk = 0;
always #5 clk = ~clk;

initial begin
// set all values to 0
wr_en = 0; wrt_addr = 0; rd_addr = 0;
rd_en = 0; data_in = 0; rst = 1;
#10;
rst = 0;
wr_en = 1; wrt_addr = 4'd3; data_in = 8'hFF;
#10;
wr_en = 0; rd_en = 1; rd_addr = 4'd3;
#10;
$display("data_out = %h", data_out);
$finish;
end
endmodule
