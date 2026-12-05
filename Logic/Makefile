export PATH := $(abspath ../Tools/oss-cad-suite/bin):$(PATH)

build:
	mkdir -p Build
	yosys -p "read_verilog logic.v; synth_gowin -top top -json Build/logic.json"
	nextpnr-himbaechel --json Build/logic.json --write Build/logic_pnr.json --device GW2AR-LV18QN88C8/I7 --vopt family=GW2A-18C --vopt cst=logic.cst --freq 27
	gowin_pack -d GW2A-18C -o Build/logic.fs Build/logic_pnr.json

clean:
	rm -fr Build

flash:
	openFPGALoader -b tangnano20k Build/logic.fs
