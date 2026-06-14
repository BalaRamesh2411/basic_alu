vlib work
vlog basic_alu_tb.v
vsim -voptargs="+acc" work.basic_alu_tb
add wave -r *
run -all

