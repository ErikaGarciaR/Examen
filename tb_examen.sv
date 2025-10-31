`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2025 15:21:25
// Design Name: 
// Module Name: tb_examen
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


module tb_examen();
    bit clk;        // señales para
    bit arst_n;
    logic rden;
    logic [7:0]rdaddr;
    logic [15:0]rddata;
    
    ram_ ram1(
        .clk(clk),
        .arst_n(arst_n),
        .rden(rden),
        .rdaddr(rdaddr),
        .rddata(rddata) 
    );
    
    always #5ns clk =!clk;
    assign #13ns  arst_n = 1'b1;
    
    initial begin 

          rden =1'b0;
          rdaddr = 8'b0;
        wait(arst_n);
        repeat (100)@(posedge clk);
        $finish;
    end
    
endmodule
