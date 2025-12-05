`timescale 1ns/1ns

/*
 * Module: processor
 * Description: The top module of this lab 
 */
module processor (
	input 	     CLK,
	input [7:0]  SW,
	input [3:0]  BTN,
	output [7:0] LED, 
	output [6:0] SEG,
	output 	     DP,
	output [3:0] AN
); 

   assign DP = 1'b1;  // Permanently switched off
   
   wire  cpu_clk_en; // Output signal from clock division module 
   wire  display_clk_en; // Output signal from clock division module
   wire [15:0] display_num;  // Input to 7-segment display

   
   
   // Declare wires to interconnect the ports of the modules to implement the processor



   // Write an "assign" statement for the "reset" signal
   // Write an "assign" statement for the  "clock_enable" signal



   // Add the input-output ports of each module instantiated below
   
decoder myDecoder(
); 

alu  myALU(
);

branch  myBranch( 
);

regfile   myRegfile(
);

program_counter myProgram_counter(
);

			  
instruction_mem myInstruction_mem(
);
   
data_mem  myData_mem(
);





   
   
// Clock modules
display_clkdiv  Idisplay_clkdiv (
.clk_pi(CLK),
.clk_en_po(display_clk_en)
);


display_clkdiv  #(.SIZE(12)) Icpu_clkdiv (
.clk_pi(CLK),
.clk_en_po(cpu_clk_en)
);


// Display module
sevenSegDisplay IsevenSegDisplay(
.clk_pi(CLK),
.clk_en_pi(display_clk_en),
.num_pi(display_num),
.seg_po(SEG),
.an_po(AN)
);

endmodule 



