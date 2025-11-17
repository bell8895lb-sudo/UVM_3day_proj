// ===============================================
// Project      : SDRAM_LED_CONTROLLER
// Description  : UVM CAPSTONE PROJECT
// Author       : Su Lin Poh
// Date         : Mon Sep 22 11:27:47 2025
// ===============================================


  class my_env extends uvm_env;
    `uvm_component_utils(my_env)
    
   // parameter NUM_OF_SPI = 4; 
    
    virtual_sequencer virt_seqr1;
    dp_agent agent1;
    dp_agent psv_agent1;
    env_scoreboard top_scoreboard; 
    uvm_active_passive_enum is_active;
    
    function new(string name, uvm_component parent);
      super.new(name, parent);
    //  spi_agent1 = new[NUM_OF_SPI]; 
    endfunction
    
    function void build_phase(uvm_phase phase);
    agent1 = dp_agent::type_id::create("agent1", this);
   	
    psv_agent1 = dp_agent::type_id::create("psv_agent1", this);
    virt_seqr1 = virtual_sequencer::type_id::create("virt_seqr1", this);
    /*for(int i=0; i<NUM_OF_SPI; i=i+1) begin
       string name;
       $sformat(name,"spi_agent1_%0d",i);
       spi_agent1[i] = spi_agent::type_id::create(name, this);
    end*/
//    scoreboard1=myQR_scoreboard::type_id::create("scoreboard1",this);
    top_scoreboard=env_scoreboard::type_id::create("top_scoreboard",this);
  
      
      ////uvm_config_db#(uvm_active_passive_enum)::set(this, "psv_agent1", "is_active", is_active);
      //`uvm_info(get_type_name(), "who first",UVM_LOW);

    endfunction
    
    function void connect_phase(uvm_phase phase);
    // virt_seqr1.m_seqr =  agent.sequencer;
    
    
    //for(int i=0; i<NUM_OF_SPI; i=i+1) begin
    //      virt_seqr1.m_spi_seqr[i] =  spi_agent1[i].sequencer;      
    //end
    //connect monitor to scoreboard
      
    //connection agent scoreboard to the aep_f2s_s2f port
    agent1.monitor.analysis_port.connect(top_scoreboard.aep_dp);
    psv_agent1.monitor.analysis_port.connect(top_scoreboard.aep_dp_psv);


    endfunction
    
    

  endclass
