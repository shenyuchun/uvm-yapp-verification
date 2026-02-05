
class yapp_tx_driver extends uvm_driver #(yapp_packet);
 yapp_packet req ;
`uvm_component_utils_begin(yapp_tx_driver)
 `uvm_component_utils_end

function new(string name, uvm_component parent );
super.new(name,parent);
endfunction


function void start_of_simulation_phase(uvm_phase phase);
    `uvm_info(get_type_name(), {"start of simulation for ", get_full_name()}, UVM_HIGH)
  endfunction : start_of_simulation_phase
 task run_phase(uvm_phase phase);
forever begin 
seq_item_port.get_next_item(req);
send_to_dut(req);
seq_item_port.item_done();
end
endtask

 task send_to_dut(yapp_packet packet);
`uvm_info(get_type_name(),$sformatf("Packet is \n%s", packet.sprint()),UVM_LOW)
#10;
endtask
endclass