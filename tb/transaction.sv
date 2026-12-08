class transaction extends uvm_sequence_item;
`uvm_object_utils(transaction)

    rand bit wr_en;
    rand bit rd_en;
    rand bit [7:0] wr_data; 
    logic [7:0] rd_data;
    logic full;
    logic empty;

    constraint c_write_bias { wr_en dist{1 := 70, 0 := 30}} // 70% write - 30% no write - (when randomized 1-0) 

    // Constructor:
    function new( string name = "transaction");
    super.new(name);
    endfunction:new


endclass: transaction