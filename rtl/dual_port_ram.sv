module dual_port_ram #( parameter DEPTH = 1024, 
                        parameter DATA_WIDTH = 8,
                        parameter ADDR_WIDTH = $clog2(DEPTH))
    // Inputs:
    (input logic rst,
    input logic clk,
    input logic [ADDR_WIDTH-1:0] wr_addr, // write address
    input logic [ADDR_WIDTH-1:0] rd_addr, // read address
    input [DATA_WIDTH-1:0] wr_data,
    input bit we, // write enable
    input bit re, // read enable
    
    // Ouputs:
    output logic [DATA_WIDTH-1:0] rd_data);
    
    
    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    always_ff @(posedge clk or posedge rst)begin
        if(rst) begin
            rd_data <= 0;
        end

       
        else begin 
            // Write 
            if (we) begin
                mem[wr_addr] <= wr_data;
            end

            // Read
            if (re) begin
                rd_data <= mem[rd_addr];
            end 
        end     
    end



endmodule: dual_port_ram