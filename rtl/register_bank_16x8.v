module register_bank_16x8(
input [7:0] data_in,
input [3:0] rd_addr, wrt_addr,
input clk,
input rst,
input rd_en, wr_en,
output reg [7:0] data_out
);
reg [7:0] mem [0:15];
integer i;
always @(posedge clk) begin
if (rst == 1'b1) begin
data_out <= 8'b0;
for (i = 0; i < 16; i = i + 1)
mem[i] <= 8'b0;
end
else begin
if (wr_en == 1'b1)
mem[wrt_addr] <= data_in;
if (rd_en == 1'b1)
data_out <= mem[rd_addr];
end
end
endmodule
