

module MEAN_APB(
    input logic         pclk,
    input logic         preset,
    input logic  [9:0]  paddr,
    input logic         psel,
    input logic         penable,
    input logic         pwrite,
    input logic  [15:0] pwdata,
    output logic [15:0] prdata,
    output logic        pready
    
    );

    logic [1:0]  configure;   // 0=start 1=done
    logic [15:0] data_a, data_b, data_c, data_d;
    logic [15:0] result;


    logic [17:0] sum;          //overflow before the added terms devide by 4 
    logic [2:0]  step;
    logic        busy;


    always_ff @(posedge pclk or posedge preset) begin
        if (preset) begin
            configure <= 2'b00;
            data_a    <= 16'd0;
            data_b    <= 16'd0;
            data_c    <= 16'd0;
            data_d    <= 16'd0;
            result    <= 16'd0;
        end else begin
            if (psel && penable && pwrite && pready) begin
                case (paddr[5:0])
                    6'd0: begin
                        configure[0] <= pwdata[0]; // start
                        configure[1] <= 1'b0;      
                    end
                    6'd1: data_a <= pwdata;
                    6'd2: data_b <= pwdata;
                    6'd3: data_c <= pwdata;
                    6'd4: data_d <= pwdata;
                    6'd5: result <= pwdata;
                    default: ;
                endcase
            end
            if (configure[1])
                configure[0] <= 1'b0;
        end
    end


    always_ff @(posedge pclk or posedge preset) begin
        if (preset) begin
            sum <= 18'd0;
            step <= 3'd0;
            busy <= 1'b0;
            configure[1] <= 1'b0;
        end else begin
            if (configure[0] && !busy) begin
                busy <= 1'b1;
                step <= 3'd0;
                sum <= 18'd0;
                configure[1] <= 1'b0;
            end

            if (busy) begin
                case (step)
                    3'd0: sum <= sum + data_a;
                    3'd1: sum <= sum + data_b;
                    3'd2: sum <= sum + data_c;
                    3'd3: sum <= sum + data_d;
                    3'd4: begin
                          result <= sum[17:2]; // exact mean
                          configure[1] <= 1'b1;      // done
                          busy <= 1'b0;
                    end
                endcase
                step <= step + 1'b1;
            end
        end
    end


    always_comb begin
        prdata = 16'd0;
        if (psel && penable && !pwrite) begin
            case (paddr[5:0])
                6'd0: prdata = {14'd0, configure};
                6'd1: prdata = data_a;
                6'd2: prdata = data_b;
                6'd3: prdata = data_c;
                6'd4: prdata = data_d;
                6'd5: prdata = result;
                default: prdata = 16'd0;
            endcase
        end
    end


    assign pready = ~busy;

endmodule