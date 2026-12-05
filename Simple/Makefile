export PATH := $(abspath ../Tools/oss-cad-suite/bin):$(PATH)

build:
	mkdir -p Build
	yosys -p "read_verilog simple.v; synth_gowin -top top -json Build/simple.json"
	nextpnr-himbaechel --json Build/simple.json --write Build/simple_pnr.json --device GW2AR-LV18QN88C8/I7 --vopt family=GW2A-18C --vopt cst=simple.cst --freq 27
	gowin_pack -d GW2A-18C -o Build/simple.fs Build/simple_pnr.json

clean:
	rm -fr Build

flash:
	openFPGALoader -b tangnano20k Build/simple.fs
