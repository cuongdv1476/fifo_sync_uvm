class tb_fifo_sequence extends uvm_sequence #(tb_fifo_transaction);
    `uvm_object_utils(tb_fifo_sequence)


    function new(string name = "tb_fifo_sequence");
        super.new(name);
    endfunction


    task send_item(
        bit                  rst_n,
        bit                  wr_en,
        bit                  rd_en,
        bit [DATA_WIDTH-1:0] din
    );

        tb_fifo_transaction tr; //handler

        tr = tb_fifo_transaction::type_id::create("tr");
       
        start_item(tr);

        tr.rst_n = rst_n;
        tr.wr_en = wr_en;
        tr.rd_en = rd_en;
        tr.din   = din;

        finish_item(tr);

    endtask


    task body();

        repeat (2)
            send_item(0, 0, 0, '0);

        for (int i = 0; i < DEPTH; i++) begin
            send_item(1,1,0,i);
        end

        send_item(1,1,0,8'hFF);

        repeat (2)
        send_item(0, 0, 0, '0);
        send_item(1, 1, 0, 8'hA5);
        send_item(1, 1, 0, 8'hB6);
        send_item(1, 0, 1, '0);
        send_item(1, 0, 1, '0);
        send_item(1, 0, 0, '0);
    endtask

endclass