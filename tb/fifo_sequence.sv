class fifo_sequence extends uvm_sequence#(transaction);
`uvm_object_utils(fifo_sequence)

    function new( string name = "fifo_sequence");
        super.new(name);
    endfunction:new
    task body;
        forever begin
            transaction tx;
            tx = transaction::type_id::create("tx"); // factory methode can be overriten
            start_item();
            assert(tx.randomize());
            finish_item(tx);
        end
    endtask:body
endclass:fifo_sequence