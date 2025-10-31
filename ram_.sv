`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.10.2025 14:17:32
// Design Name: 
// Module Name: ram_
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


module ram_(
    input logic clk,          // señal de reloj de un bit
    input logic arst_n,       // señal de  reset de un bit
    input logic rden,         // señal para habilitar read enable
    input logic [7:0]rdaddr,  // variable de 8 bits para la direccion
    output logic [15:0]rddata // lectura del dato
    );
    logic [15:0]mem[8:0];     // memoria de profundidad 9 y ancho de palabra de 16 bits
    logic [2:0] estado;       // Variable de 3 bits para los 5 estados
    localparam s0 = 3'b000;   // combinacion 1 para estado s0
    localparam s1 = 3'b001;   // combinacion 2 para estado s1
    localparam s2 = 3'b010;   // combinacion 3 para estado s2
    localparam s3 = 3'b011;   // combinacion 4 para estado s3
    localparam s4 = 3'b100;   // combinacion 4 para estado s4
    logic [15:0]dato1;        // variable para guardar el primer dato de 16 bits de la memoria []
    logic [15:0]dato2;        // variable para guardar el segundo dato de 16 bits de la memoria []
    logic [15:0]mul_dato;     // variable para guardar la multiplicacion del dato 1 x dato 2
    logic [15:0]suma_dato;    // variable para guardar dato de la suma de los datos 
    logic [7:0]contador;      // contador para leer las direcciones dem la memoria[8:0]
    logic valido;             // señal para habilitar cuando cuando contador haya recorrido la direccion de 0 a 7 de la memoria
    logic wren;               // señal para habilitar  para la escritura del dato de la suma en la memoria [8}
    logic [7:0]wraddr;        // 
    logic [15:0]wrdata;
    initial begin  // inicializacion del los datos en la memoria 
        mem[0]=14;
        mem[1]=6;
        mem[2]=11;
        mem[3]=2;
        mem[4]=9;
        mem[5]=10;
        mem[6]=3;
        mem[7]=5;
    end
        //  model
        always_ff@(posedge clk) begin // escritira en el puerto
            if(wren)  // wren == 1  
                mem[wraddr] <= wrdata; //mem[direccion] = dato a escribir
        end 
        
        // circuito secuencial para la maquina de estado con sensibilidad de reloj y reset
        always_ff@(posedge clk, negedge arst_n)begin
         if (!arst_n)begin  // si reset esta en 0
             dato1 <= 16'b0;    // los datos se inicializan en 0
             dato2 <= 16'b0;
             suma_dato <=16'b0;
             mul_dato <= 16'b0;
             estado<= s0;    // se condiciona el estado a s0
             contador<=0;
             valido<=0;
         end else begin    // caso contrario
          
            case(estado)   // se evaluan en que estado esta la maquina de estado
            
                s0: begin                // estado 1 lectura del primer dato
                   dato1 <= mem[contador];
                   estado <= s1;
                   contador<=contador +1;
                   end
                s1: begin                 // estado 2 lectura del segundo dato
                   dato2 <= mem[contador];
                   estado <= s2;
                   contador <=contador +1;
                   end
                s2: begin                // estado 3 multiplicacion del dato 1 y dato 2 anteriores
                   mul_dato <= dato1 * dato2;
                   estado <= s3;
                   end
               s3: begin                 // suma lla multiplicacion de datos hasta que  haya leido la direccion de 0 a 7 de la memoria
                   suma_dato <= mul_dato +  suma_dato;
                   estado <= contador==8 ? s4:s0;
                   valido <= contador==8 ? 1'b1 : 1'b0 ;
                  end 
               s4: begin     // se detiene el la maquina de estado indefinidamente o hasta que se resetee
                  estado<=s4;
                  valido<=1'b0;
               end
            endcase
        end
        end
        // se le asigna los valores
       // assign rddata = rden ? mem[rdaddr] : 64'd0; //  se le asigna el va
        assign wrdata = suma_dato; // la variable de wrdata se le asigna el valor de la suma de datos
        assign wren = contador ==8 & valido ==1; // se habilita la variable cuando contador sea 8 y la variable valido sea 1 cuanddo pasa al siuiente estado S4
        assign wraddr = 8;  // se asigna la variable de wraddr el valor de 8 para que se escriba en la memoria[8]
endmodule
