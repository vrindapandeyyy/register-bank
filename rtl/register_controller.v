module register_controller(
input clk,
input rst,
input rd_en, wr_en,
output full, empty,
output rd_valid, wr_valid,
output reg [3:0] rd_addr, wr_addr
);
reg [4:0] count;
assign full = (count == 5'd16);
assign empty = (count == 5'd0);
assign rd_valid = (rd_en == 1'b1 && empty == 1'b0);
assign wr_valid = (wr_en == 1'b1 && full == 1'b0);
always @(posedge clk) begin
if (rst == 1'b1) begin
rd_addr <= 4'b0;
wr_addr <= 4'b0;
count <= 5'b0;
end
else begin
if (wr_valid == 1'b1)
wr_addr <= wr_addr + 1;
if (rd_valid == 1'b1)
rd_addr <= rd_addr + 1;
if (wr_valid == 1'b1 && rd_valid == 1'b0)
count <= count + 1;
if (rd_valid == 1'b1 && wr_valid == 1'b0)
count <= count - 1;
end
end
endmodule
