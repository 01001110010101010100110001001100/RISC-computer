module computer_APB(
        input                   clock,
        input                   reset,
        
        output logic            pwm_out,
        input logic     [3:0]   btn_in
    );

    logic [7:0] instr_mem0_X_instr_mem_addr_read;
    logic [31:0] instr_mem0_X_instr_mem_data_read;
    
    logic data_mem_APBSlave0_X_pclk;
    
    logic           preset; 
    logic [9:0]     data_mem_APBSlave0_X_paddr; //paddr
    logic           data_mem_APBSlave0_X_psel; // psel
    logic           data_mem_APBSlave0_X_penable; //penable
    logic           data_mem_APBSlave0_X_pwrite; //pwrite
    logic [15:0]    data_mem_APBSlave0_X_pwdata; // pwdata
    logic [15:0]    data_mem_APBSlave0_X_prdata; // prdata
    logic           data_mem_APBSlave0_X_pready; //pready
    logic [1:0]     perriferal_select;
    
    logic       psel_mem,   psel_pwm,   psel_btn,   psel_mean;
    logic       pready_mem, pready_pwm, pready_btn, pready_mean;
    logic       prdata_mem, prdata_pwm, prdata_btn, prdata_mean;
    
procesorAPB procesorAPB0(
        .clock(clock),
        .reset(reset),
        
        .instr_mem_data_read(instr_mem0_X_instr_mem_data_read),
        .instr_mem_addr_read(instr_mem0_X_instr_mem_addr_read),
        
        .pclk(data_mem_APBSlave0_X_pclk),
        .preset(preset),
        .paddr(data_mem_APBSlave0_X_paddr),
        .psel(data_mem_APBSlave0_X_psel),
        .penable(data_mem_APBSlave0_X_penable),
        .pwrite(data_mem_APBSlave0_X_pwrite),
        .pwdata(data_mem_APBSlave0_X_pwdata),
        .prdata(data_mem_APBSlave0_X_prdata),
        .pready(data_mem_APBSlave0_X_pready),
        .perriferal_select(perriferal_select)
    );
    
data_mem_APBSlave data_mem_APBSlave0(
        .pclk(data_mem_APBSlave0_X_pclk),
        .paddr(data_mem_APBSlave0_X_paddr),
        .psel(psel_mem),
        .penable(data_mem_APBSlave0_X_penable),
        .pwrite(data_mem_APBSlave0_X_pwrite),
        .pwdata(data_mem_APBSlave0_X_pwdata),
        .prdata(prdata_mem),
        .pready(pready_mem)
    );

PWM_APB PWM_APB0(
    .pclk(data_mem_APBSlave0_X_pclk),
    .preset(preset),
    .paddr(data_mem_APBSlave0_X_paddr),
    .psel(psel_pwm),
    .penable(data_mem_APBSlave0_X_penable),
    .pwrite(data_mem_APBSlave0_X_pwrite),
    .pwdata(data_mem_APBSlave0_X_pwdata),
    .prdata(prdata_pwm),
    .pready(pready_pwm),
    
    .pwm_out(pwm_out)
    );
    
BTN_APB BTN_APB0(
    .pclk(data_mem_APBSlave0_X_pclk),
    .preset(preset),
    .paddr(data_mem_APBSlave0_X_paddr),
    .psel(psel_btn),
    .penable(data_mem_APBSlave0_X_penable),
    .pwrite(data_mem_APBSlave0_X_pwrite),
    .pwdata(data_mem_APBSlave0_X_pwdata),
    .prdata(prdata_btn),
    .pready(pready_btn),
    
    .buttons(btn_in)
    );
    
    
MEAN_APB APB_MEAN0(
    .pclk(data_mem_APBSlave0_X_pclk),
    .preset(preset),
    .paddr(data_mem_APBSlave0_X_paddr),
    .psel(psel_mean),
    .penable(data_mem_APBSlave0_X_penable),
    .pwrite(data_mem_APBSlave0_X_pwrite),
    .pwdata(data_mem_APBSlave0_X_pwdata),
    .prdata(prdata_mean),
    .pready(pready_mean)
    );
    
instr_mem instr_mem0(
        .addr_read(instr_mem0_X_instr_mem_addr_read),
        .data_read(instr_mem0_X_instr_mem_data_read)
    );
    
    always_comb begin
        psel_mem=0;
        psel_pwm=0;
        psel_btn=0;
        
        case(perriferal_select)
            0: psel_mem = data_mem_APBSlave0_X_psel;
            1: psel_pwm = data_mem_APBSlave0_X_psel;
            2: psel_btn = data_mem_APBSlave0_X_psel;
            3: psel_mean = data_mem_APBSlave0_X_psel;
        endcase
    end
    
    always_comb begin
        case(perriferal_select)
            0: data_mem_APBSlave0_X_pready = pready_mem;
            1: data_mem_APBSlave0_X_pready = pready_pwm;
            2: data_mem_APBSlave0_X_pready = pready_btn;
            3: data_mem_APBSlave0_X_pready = pready_mean;
            default: data_mem_APBSlave0_X_pready = 0;
        endcase
    
    end
    
    always_comb begin
        case(perriferal_select)
            0: data_mem_APBSlave0_X_prdata = prdata_mem;
            1: data_mem_APBSlave0_X_prdata = prdata_pwm;
            2: data_mem_APBSlave0_X_prdata = prdata_btn;
            3: data_mem_APBSlave0_X_prdata = prdata_mean;
            default: data_mem_APBSlave0_X_prdata = 0;
        endcase
    
    end
    
endmodule
