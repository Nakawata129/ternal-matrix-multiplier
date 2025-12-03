`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/10 14:45:06
// Design Name: 
// Module Name: Ternal_MatMult
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Ternal_MatMult(
    input logic [23:0] int8_a,
    input logic [5:0] ter_b,
    output logic [9:0] ter_result
    );
    
    logic [1:0] ter_b1, ter_b2, ter_b3;
    logic [7:0] int8_a1, int8_a2, int8_a3;
    logic signed [7:0]  minus_int8_a1, minus_int8_a2, minus_int8_a3;
    logic signed [7:0]  outint8_1, outint8_2, outint8_3;
    logic signed [9:0]  outint8;

	assign int8_a1 = int8_a[23:16]; 
	assign int8_a2 = int8_a[15:8];
	assign int8_a3 = int8_a[7:0];

	assign ter_b1 = ter_b[5:4];    
	assign ter_b2 = ter_b[3:2];    
	assign ter_b3 = ter_b[1:0]; 

	assign minus_int8_a1 = -$signed(int8_a1); 
	assign minus_int8_a2 = -$signed(int8_a2);
	assign minus_int8_a3 = -$signed(int8_a3);

    always_comb begin
        case (ter_b1)
            2'b00 : outint8_1 = 8'b0;
            2'b01 : outint8_1 = int8_a1;
            2'b11 : outint8_1 = minus_int8_a1;
            default : outint8_1 = 8'b1;
        endcase
    end

	always_comb begin
	        case (ter_b2)
 	           2'b00 : outint8_2 = 8'b0;
	           2'b01 : outint8_2 = int8_a2;
	           2'b11 : outint8_2 = minus_int8_a2;
	           default : outint8_2 = 8'b1;
	        endcase
    	end

	always_comb begin
	        case (ter_b3)
 	           2'b00 : outint8_3 = 8'b0;
	           2'b01 : outint8_3 = int8_a3;
	           2'b11 : outint8_3 = minus_int8_a3;
	           default : outint8_3 = 8'b1;
	        endcase
    	end

	assign outint8 = outint8_1 + outint8_2 + outint8_3;
	assign ter_result = outint8;    
    
endmodule
