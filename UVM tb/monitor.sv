//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//Monitor class


class adder_subtractor_monitor extends uvm_monitor;
    `uvm_component_utils(adder_subtractor_monitor)

    virtual adder_subtractor_if tb_if;
    uvm_analysis_port #(adder_subtractor_seq_item) monitor_port;
    adder_subtractor_seq_item tr;
  
    function new(string name = "adder_subtractor_monitor", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
      if (!uvm_config_db#(virtual adder_subtractor_if)::get(this, "", "vif", tb_if)) begin
            `uvm_fatal("adder_subtractor_monitor", "Failed to get interface")
        end
       tr = adder_subtractor_seq_item::type_id::create("tr");
       monitor_port = new("monitor_port", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever 
          begin
            #10; // Capture values after some delay
            tr.in1 = tb_if.in1;
            tr.in2 = tb_if.in2;
            tr.operation = tb_if.operation;
            tr.out = tb_if.out;
            tr.cout = tb_if.cout;
            tr.overflow = tb_if.overflow;
            monitor_port.write(tr);
        end
    endtask
  
endclass