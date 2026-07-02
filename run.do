vlib work
vlog list.svh
vsim -novopt -suppress 12110 top -l mem_tb.log
#add wave -position insertpoint sim:/top/*
do wave.do
run -all
