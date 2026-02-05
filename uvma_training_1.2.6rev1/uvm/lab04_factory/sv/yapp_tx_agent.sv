
class yapp_agent extends uvm_agent;

yapp_monitor monitor;
yapp_tx_driver driver;
yapp_sequencer sequencer;

`uvm_component_utils_begin(yapp_agent)
 `uvm_field_enum(uvm_active_passive_enum,is_active, UVM_ALL_ON)
`uvm_component_utils_end

function new(string name, uvm_component parent);
super.new(name, parent);
endfunction

function void build_phase (uvm_phase phase);
super.build_phase(phase);
//monitor=new("monitor",this);
monitor=yapp_monitor::type_id::create("monitor",this);
if (is_active==UVM_ACTIVE) begin
    //sequencer=new("sequencer",this);
    sequencer=yapp_sequencer::type_id::create("sequencer",this);
    //driver=new("driver",this);
    driver=yapp_tx_driver::type_id::create("driver",this);
end
endfunction

function void connect_phase (uvm_phase phase);
if (is_active==UVM_ACTIVE)begin
    driver.seq_item_port.connect(sequencer.seq_item_export);
end
endfunction
function void start_of_simulation_phase(uvm_phase phase);
    `uvm_info(get_type_name(), {"start of simulation for ", get_full_name()}, UVM_HIGH);
  endfunction : start_of_simulation_phase
endclass