
module BTN_APB(
    // conexiuni APB
    input logic         pclk,
    input logic         preset,
    input logic  [9:0]  paddr,
    input logic         psel,
    input logic         penable,
    input logic         pwrite,
    input logic  [15:0] pwdata,
    output logic [15:0] prdata,
    output logic        pready,
    
    // pentru butoane
    input logic [3:0] buttons
    );
    
    logic [3:0] btn_reg;
    
    always_ff@(posedge pclk)
        begin
        if(preset == 1)
            begin
            btn_reg <= 0;
            end
        else
            begin
            btn_reg <= buttons;
            end
        
        end
        
    // if( (psel==1) && (penable == 1) && (pwrite==0) && (pready==1) &&      
    // de la nenea antonescu <3
    
    assign pready = 1;
    assign prdata = (psel & pready & penable & !pwrite) ? {12'b0, btn_reg} : 0;
    
endmodule
