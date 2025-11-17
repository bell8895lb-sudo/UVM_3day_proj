class dp_transaction extends uvm_sequence_item;

//__TB__//
  rand int delay;
  rand int error_cnt; // MAX 2^11,
  rand bit [7:0] seg_out; // MAX 2^11,
  rand bit [5:0] sel_out; // MAX 2^11,

  
  `uvm_object_utils_begin(dp_transaction) //TUTORIAL 1
  `uvm_field_int (delay,UVM_ALL_ON| UVM_NOCOMPARE);
  `uvm_field_int (error_cnt,UVM_ALL_ON| UVM_NOCOMPARE| UVM_DEC);
  `uvm_field_int (seg_out,UVM_ALL_ON| UVM_NOCOMPARE);
  `uvm_field_int (sel_out,UVM_ALL_ON| UVM_NOCOMPARE| UVM_BIN);
  `uvm_object_utils_end


  //use uvm_object_utils_begin and uvm_object_utils_end 
/*  __COV__ 
  //add covergroup here: 
  covergroup seg_mux_cg;

        LED_VALUE_DIG0 : coverpoint error_cnt {
                bins range_0 = {[0:9]};
                bins tens = {[10:99]};
        	//add for hundreds, thousands and so on
	}


        WHICH_SEL_0 : coverpoint sel_out[0] {
                bins asserted = {0};
        }
        WHICH_SEL_1 : coverpoint sel_out[0] {
                bins asserted = {0};
        }
        WHICH_SEL_2 : coverpoint sel_out[0] {
                bins asserted = {0};
        }
        WHICH_SEL_3 : coverpoint sel_out[0] {
                bins asserted = {0};
        }
        WHICH_SEL_4 : coverpoint sel_out[0] {
                bins asserted = {0};
        }
        WHICH_SEL_5 : coverpoint sel_out[0] {
                bins asserted = {0};
        }

       CROSS_CP_0: cross LED_VALUE_DIG0, WHICH_SEL_0;

endgroup
*/
  
  //__TB__//
  constraint c {
	delay == REFRESH_RATE_IN_CYCLES; 
  } 
  
  
  
  function new (string name = "");
    super.new(name);
  //__COV__  seg_mux_cg = new();
  endfunction
      
        
   function sample ();
  //__COV__	seg_mux_cg.sample();
endfunction 
      
      

endclass: dp_transaction
