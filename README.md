# 16x8 Register Bank and Register Controller (FIFO)

Verilog designs for the ASIC Design lab (BAEVD303).

- `rtl/register_bank_16x8.v` : 16x8 memory with synchronous reset, write and read
- `rtl/register_controller.v` : tracks count, full, empty, valid flags and read/write addresses
- `tb/` : testbenches for each module and for the two combined as a FIFO

Run with Icarus Verilog:

    iverilog -o sim rtl/*.v tb/tb_fifo_top.v && vvp sim
