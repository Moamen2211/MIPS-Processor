vlib work
vlog *.v
vsim -voptargs=+acc work.MIPS_TB
do wave.do
run -all