//Engineer: MANIKANTA
//Project : Adder cum Subtractor
//Environment class

class adder_subtractor_env extends uvm_env;
    `uvm_component_utils(adder_subtractor_env)

    adder_subtractor_agent agent;
    adder_subtractor_scoreboard scoreboard;

    function new(string name = "adder_subtractor_env", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = adder_subtractor_agent::type_id::create("agent", this);
        scoreboard = adder_subtractor_scoreboard::type_id::create("scoreboard", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        agent.mon.monitor_port.connect(scoreboard.monitor_imp);
    endfunction
endclass