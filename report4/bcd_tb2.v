`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:06:49 04/09/2024
// Design Name:   BCD_eight
// Module Name:   D:/BitaKiana/lab4/bcd_tb2.v
// Project Name:  lab4
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: BCD_eight
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module bcd_tb2;

	// Inputs
	reg [3:0] A;
	reg [3:0] A2;
	reg [3:0] B;
	reg [3:0] B2;
	reg Cin;

	// Outputs
	wire [3:0] S;
	wire [3:0] S1;
	wire Cout;

	// Instantiate the Unit Under Test (UUT)
	BCD_eight uut (
		.A(A), 
		.A2(A2), 
		.B(B), 
		.B2(B2), 
		.Cin(Cin), 
		.S(S), 
		.S1(S1), 
		.Cout(Cout)
	);

	initial begin
		// Initialize Inputs
		A = 0;
		A2 = 0;
		B = 0;
		B2 = 0;
		Cin = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here

	end
      
endmodule

