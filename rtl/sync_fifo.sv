module sync_fifo #(
    parameter DEPTH = 16, 
    parameter WIDTH = 8
) (
    input logic clk,
    input logic rst,
    input logic wr_en ,
    input logic [WIDTH-1:0] wr_data,
    input logic rd_en,
    output logic [WIDTH-1:0] rd_data ,
    // status
    output logic full,
    output logic empty,
    output logic [$clog2(DEPTH):0] count
);
    localparam AW = $clog2(DEPTH); // address width 

    logic [AW-1:0] wr_ptr;
    logic [AW-1:0] rd_ptr;

    logic do_write;
    logic do_read;

    // Write / Read allowed 
    assign do_write = wr_en && !full;  // write only if there is room
    assign do_read  = rd_en && !empty; // read only if there is data

    // Status:
    assign empty = (count == 0);
    assign full  = (count == DEPTH);
         
    // Pointers + count:
    always_ff @(posedge clk or posedge rst)begin
        if (rst) begin
            wr_ptr <= '0;
            rd_ptr <= '0;
            count  <= '0;
        end
        else begin
            // Write: move the write pointer to the next slot (15 goes back to 0)
            if (do_write) begin
                wr_ptr <= wr_ptr + 1'b1;
            end

            // Read: move the read pointer to the next slot
            if (do_read) begin
                rd_ptr <= rd_ptr + 1'b1;
            end

            // Count: 
            if (do_write && !do_read) begin
                count <= count + 1'b1; // only a write: one more byte stored
            end
            else if (do_read && !do_write) begin
                count <= count - 1'b1; // only a read: one less byte stored
            end
            // both or none: count doesn't change
        end
    end

    // Storage (the controller only gives the addresses and the enables)
    dual_port_ram #(.DEPTH(DEPTH), .DATA_WIDTH(WIDTH)) ram(
        .clk (clk),
        .rst (rst),
        // write port
        .we (do_write),
        .wr_addr (wr_ptr),
        .wr_data (wr_data),
        // read port
        .re (do_read),
        .rd_addr (rd_ptr),
        .rd_data (rd_data)
    );

endmodule
