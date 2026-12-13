class tb_fifo_env extends uvm_env;
    `uvm_component_utils(tb_fifo_env)
    tb_fifo_sequencer  seqr;
    tb_fifo_driver     drv;
    tb_fifo_monitor    mon;
    tb_fifo_scoreboard sco;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction



    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        seqr = tb_fifo_sequencer::type_id::create("seqr",this);
        drv = tb_fifo_driver::type_id::create("drv",this);
        mon = tb_fifo_monitor::type_id::create("mon",this);
        sco = tb_fifo_scoreboard::type_id::create("sco",this);
    endfunction



    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        // seq -> drv
        drv.seq_item_port.connect(seqr.seq_item_export);
        // mon -> sco
        mon.ap.connect(sco.analysis_export);
    endfunction


endclass