iverilog -o sim/adder.vvp src/adder.v tb/adder_tb.v
vvp sim/adder.vvp
gtkwave sim/dump.vcd &




