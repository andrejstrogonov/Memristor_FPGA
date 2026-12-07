//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Template for user-defined Verilog modules
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:48:26 2026
//-------------------------------------------
// ----- Template Verilog module for rram_1t1r -----
//----- Default net type -----
`default_nettype none

// ----- Verilog module for rram_1t1r -----
module rram_1t1r(bl,
                 wl,
                 out,
                 outb);
//----- INPUT PORTS -----
input [0:0] bl;
//----- INPUT PORTS -----
input [0:0] wl;
//----- OUTPUT PORTS -----
output [0:0] out;
//----- OUTPUT PORTS -----
output [0:0] outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ----- Internal logic should start here -----


// ----- Internal logic should end here -----
endmodule
// ----- END Verilog module for rram_1t1r -----

//----- Default net type -----
`default_nettype wire


// ----- Template Verilog module for ccff_rram -----
//----- Default net type -----
`default_nettype none

// ----- Verilog module for ccff_rram -----
module ccff_rram(p_reset,
                 p_set,
                 prog_clk,
                 ccff_head,
                 ccff_tail,
                 mem_out,
                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:0] mem_out;
//----- OUTPUT PORTS -----
output [0:0] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ----- Internal logic should start here -----


// ----- Internal logic should end here -----
endmodule
// ----- END Verilog module for ccff_rram -----

//----- Default net type -----
`default_nettype wire


// ----- Template Verilog module for STD_CC -----
//----- Default net type -----
`default_nettype none

// ----- Verilog module for STD_CC -----
module STD_CC(clk,
              D,
              Q);
//----- GLOBAL PORTS -----
input [0:0] clk;
//----- INPUT PORTS -----
input [0:0] D;
//----- OUTPUT PORTS -----
output [0:0] Q;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ----- Internal logic should start here -----


// ----- Internal logic should end here -----
endmodule
// ----- END Verilog module for STD_CC -----

//----- Default net type -----
`default_nettype wire


// ----- Template Verilog module for io -----
//----- Default net type -----
`default_nettype none

// ----- Verilog module for io -----
module io(PAD,
          A,
          DIR,
          Y);
//----- GPIO PORTS -----
inout [0:0] PAD;
//----- INPUT PORTS -----
input [0:0] A;
//----- INPUT PORTS -----
input [0:0] DIR;
//----- OUTPUT PORTS -----
output [0:0] Y;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ----- Internal logic should start here -----


// ----- Internal logic should end here -----
endmodule
// ----- END Verilog module for io -----

//----- Default net type -----
`default_nettype wire


