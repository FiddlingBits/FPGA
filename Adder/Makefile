export PATH := $(abspath ../Tools/oss-cad-suite/bin):$(PATH)

build:
	mkdir -p Build
	yosys -p "read_verilog adder.v byte_adder.v half_adder.v full_adder.v; synth_gowin -top top -json Build/adder.json"
	nextpnr-himbaechel --json Build/adder.json --write Build/adder_pnr.json --device GW2AR-LV18QN88C8/I7 --vopt family=GW2A-18C --vopt cst=adder.cst --freq 27
	gowin_pack -d GW2A-18C -o Build/adder.fs Build/adder_pnr.json

clean:
	rm -fr Build

flash:
	openFPGALoader -b tangnano20k Build/adder.fs

test:
	mkdir -p Build
	iverilog -o Build/byte_adder_tb.vvp byte_adder_tb.v byte_adder.v full_adder.v half_adder.v
	vvp Build/byte_adder_tb.vvp
	iverilog -o Build/full_adder_tb.vvp full_adder_tb.v full_adder.v half_adder.v
	vvp Build/full_adder_tb.vvp
	iverilog -o Build/half_adder_tb.vvp half_adder_tb.v half_adder.v
	vvp Build/half_adder_tb.vvp

view:
	surfer Build/byte_adder_tb.vcd
	surfer Build/full_adder_tb.vcd
	surfer Build/half_adder_tb.vcd
