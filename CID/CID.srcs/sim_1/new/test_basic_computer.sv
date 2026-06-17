`timescale 1ns / 1ps

module test_basic_computer();
    
logic clock_tb;
logic reset_tb;    

basic_computer dut(
        .clock(clock_tb),
        .reset(reset_tb)
    );

initial 
    begin
        clock_tb = 0;
        forever #5 clock_tb = !clock_tb;    
    end
    
/* 
initial
    begin
            reset_tb <= 1;
        #10 reset_tb <= 0;
        #300 $stop();
    end
*/

initial 
    begin
        dut.data_mem_APBSlave0_X_paddr <= 1 ; //paddr
        dut.data_mem_APBSlave0_X_psel <=1 ; // psel
        dut.data_mem_APBSlave0_X_penable <=1; //penable
        dut.data_mem_APBSlave0_X_pwrite <=0 ; //pwrite
        dut.data_mem_APBSlave0_X_pwdata <=0; // pwdata
        dut.data_mem_APBSlave0_X_prdata; // prdata
        dut.perriferal_select;
    end



initial
    begin
        reset_tb <= 1;
        @(posedge clock_tb) 
            reset_tb <= 0;
        #300; 
        $stop();
    end


initial
    begin
        dut.instr_mem0.mem_instr[0] = 32'b1010_0101_0000_0000__0000_0000_0000_1010;     // VL R5 10
        dut.instr_mem0.mem_instr[1] = 32'b1010_1000_0000_0000__0000_0000_0001_0000;     // VL R8 16
        dut.instr_mem0.mem_instr[2] = 32'b0001_0011_0101_1000__0000_0000_0000_0000;     // ADD R3 R5 R8
        dut.instr_mem0.mem_instr[3] = 32'b1101_0000_0011_0101__0000_0000_0000_0000;     // STORE R5 R3
        dut.instr_mem0.mem_instr[4] = 32'b1110_0001_0101_0000__0000_0000_0000_0000;     // LOAD R1 R5
        dut.instr_mem0.mem_instr[5] = 32'b1010_0010_0000_0000__0000_0000_0001_0100;     // VL R2 20
        dut.instr_mem0.mem_instr[6] = 32'b1010_0100_0000_0000__0000_0000_0000_0100;     // VL R4 4
        dut.instr_mem0.mem_instr[7] = 32'b0010_1010_0010_0100__0000_0000_0000_0000;     // SUB R10 R2 R4
        dut.instr_mem0.mem_instr[8] = 32'b0011_0110_0100_0101__0000_0000_0000_0000;     // MULT R6 R4 R5
        dut.instr_mem0.mem_instr[9] = 32'b0000_0000_0000_0000__0000_0000_0000_0000;     // NOP
        dut.instr_mem0.mem_instr[10] = 32'b0100_0111_0000_0100__0000_0000_0000_0000;    // SHIFT R7 R4
        dut.instr_mem0.mem_instr[11] = 32'b0101_0000_0000_0000__0000_0000_0000_0000;    // 5
        dut.instr_mem0.mem_instr[12] = 32'b0110_1001_0010_0011__0000_0000_0000_0000;    // AND R9 R2 R3
        dut.instr_mem0.mem_instr[13] = 32'b0111_1011_1010_1001__0000_0000_0000_0000;    // OR R11 R10 R9
        dut.instr_mem0.mem_instr[14] = 32'b1000_0010_0100_0101__0000_0000_0000_0000;    // XOR R2 R4 R5
        dut.instr_mem0.mem_instr[15] = 32'b1011_0000_0000_0000__0000_0000_0000_0001;    // JMP
        dut.instr_mem0.mem_instr[16] = 32'b1100_0000_0000_0000__0000_0000_0000_0000;    // JMPZ
        dut.instr_mem0.mem_instr[17] = 32'b1101_0000_0001_0010__0000_0000_0000_0000;    // STORE R1 R2
        dut.instr_mem0.mem_instr[18] = 32'b1001_0000_0000_0000__0000_0000_0000_0000;    // 9    
        dut.instr_mem0.mem_instr[19] = 32'b1111_0000_0000_0000__0000_0000_0000_0000;    // HALT
    end



endmodule
