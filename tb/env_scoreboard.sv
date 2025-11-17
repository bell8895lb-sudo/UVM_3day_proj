//`uvm_analysis_imp_decl(_spi0)

`uvm_analysis_imp_decl(_dp)
`uvm_analysis_imp_decl(_dp_psv)


class env_scoreboard extends uvm_scoreboard; 
  `uvm_component_utils(env_scoreboard)

  //uvm_analysis_imp_spi0#(spi_transaction,env_scoreboard) aep_spi0; //analysis_export
  uvm_analysis_imp_dp#(dp_transaction,env_scoreboard) aep_dp;
  uvm_analysis_imp_dp_psv#(dp_transaction,env_scoreboard) aep_dp_psv;
  
  dp_transaction assoc_array[int]; //create a buffer to keep all expected data.
  int expected_error_cnt_digit_0;
  int expected_error_cnt_digit_1;
  int expected_error_cnt_digit_2;
  int expected_error_cnt_digit_3;
  int expected_error_cnt_digit_4;
  int expected_error_cnt_digit_5;
  int start_compare = 0;
  int pkg_cnt = 0;
  int prev_error_cnt = 0;
  int reset_detected = 0; 

function new(string name, uvm_component parent);
   super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
  //aep_spi0= new("analysis_port_spi0", this); 
  aep_dp = new("analysis_port_dp", this);
  aep_dp_psv = new("analysis_port_dp_psv", this);
endfunction

/*  
function void write_spi0(spi_transaction TR);
      spi_transaction local_tr;
      $cast(local_tr, TR.clone());
      $display("Display from SPI0");
      local_tr.print();
endfunction       */
  
function void write_dp(dp_transaction TR);
      dp_transaction local_tr;
      $cast(local_tr, TR.clone());  //new instance for the TR as handle
      `uvm_info (get_type_name(), "Display from DP Active Agent", UVM_LOW) //talking to scb
      local_tr.print();
      expected_error_cnt_digit_0 = local_tr.error_cnt % 10;
      expected_error_cnt_digit_1 = (local_tr.error_cnt/10) %10;
      expected_error_cnt_digit_2 = (local_tr.error_cnt/100) %10;
      expected_error_cnt_digit_3 = (local_tr.error_cnt/1000) %10;
      expected_error_cnt_digit_4 = (local_tr.error_cnt/10000) %10;
      expected_error_cnt_digit_5 = (local_tr.error_cnt/100000) %10;

      //for cov
      //__COV__//local_tr.sample();
      //__SCB__//Capture expected results here: 

      if(prev_error_cnt != local_tr.error_cnt)begin
        pkg_cnt = 0;
        start_compare = 0;
      end

//pkg_cnt++;
  
      if(pkg_cnt == 3) begin	   // add a flag to delay when to start compare, because it takes 80 cycles   
      start_compare = 1;	
      end else if (reset_detected) begin
	pkg_cnt = 0; 
	start_compare = 0;
	reset_detected = 0;
      end 
	$display("%t cnt %d", $time, pkg_cnt);
	$display("%t reset_detected %d", $time, reset_detected);
      prev_error_cnt = local_tr.error_cnt;
      pkg_cnt++;

endfunction       

function void write_dp_psv(dp_transaction TR);
      dp_transaction local_tr;
      $cast(local_tr, TR.clone());
      `uvm_info (get_type_name(), "Display from LED Passive Agent", UVM_LOW) //talking to scb
      local_tr.print();
      //for cov
      
      local_tr.sample();
      if(start_compare == 1) begin
         `uvm_info (get_type_name(), "Time start", UVM_LOW) //talking to scb
         if(~local_tr.sel_out[0]) begin
	    if (local_tr.seg_out == transform(expected_error_cnt_digit_0)) begin
            `uvm_info (get_type_name(), "Digit 0 compare pass", UVM_LOW) //talking to scb
            end else 
            `uvm_error (get_type_name(), $sformatf("Digit 0 compare fails EXP: %x ACT: %x",expected_error_cnt_digit_0, local_tr.seg_out ) ) //talking to scb
         end
  
         if(~local_tr.sel_out[1]) begin
	    if (local_tr.seg_out == transform(expected_error_cnt_digit_1)) begin
              `uvm_info (get_type_name(), "Digit 1 compare pass", UVM_LOW) //talking to scb
            end else
              `uvm_error (get_type_name(), 
                 $sformatf("Digit 1 compare fails EXP: %x ACT: %x",expected_error_cnt_digit_1, local_tr.seg_out ) ) //talking to scb
         end
  
         if(~local_tr.sel_out[2]) begin
	    if (local_tr.seg_out == transform(expected_error_cnt_digit_2)) begin 
              `uvm_info (get_type_name(), "Digit 2 compare pass", UVM_LOW) //talking to scb
            end else
              `uvm_error (get_type_name(), 
                 $sformatf("Digit 2 compare fails EXP: %x ACT: %x",expected_error_cnt_digit_2, local_tr.seg_out ) ) //talking to scb
         end

         if(~local_tr.sel_out[3]) begin
	    if (local_tr.seg_out == transform(expected_error_cnt_digit_3)) begin
              `uvm_info (get_type_name(), "Digit 3 compare pass", UVM_LOW) //talking to scb
            end else
              `uvm_error (get_type_name(), 
                 $sformatf("Digit 3 compare fails EXP: %x ACT: %x",expected_error_cnt_digit_3, local_tr.seg_out ) ) //talking to scb
         end
     
         if(~local_tr.sel_out[4]) begin
	    if (local_tr.seg_out == transform(expected_error_cnt_digit_4)) begin
              `uvm_info (get_type_name(), "Digit 4 compare pass", UVM_LOW) //talking to scb
            end else
              `uvm_error (get_type_name(), 
                 $sformatf("Digit 4 compare fails EXP: %x ACT: %x",expected_error_cnt_digit_4, local_tr.seg_out ) ) //talking to scb
         end
      
         if(~local_tr.sel_out[5]) begin
	    reset_detected = 1;
	    if (local_tr.seg_out == transform(expected_error_cnt_digit_5)) begin
              `uvm_info (get_type_name(), "Digit 5 compare pass", UVM_LOW) //talking to scb
            end else
              `uvm_error (get_type_name(), 
                 $sformatf("Digit 5 compare fails EXP: %x ACT: %x",expected_error_cnt_digit_5, local_tr.seg_out ) ) //talking to scb
            end
        end
endfunction       

function bit[7:0] transform(int cnt);
	bit[7:0] exp_result; 
/*     if(cnt == 0) begin    //11111110
	exp_result = 'h81;
     end
     
     if(cnt == 1) begin    //11110011
        exp_result = 'hF3;
     end

     if(cnt == 2) begin    //11001000
	exp_result = 'hC8;
     end
     
     if(cnt == 3) begin    //11100000
	exp_result = 'hE0;
     end
    
     if(cnt == 4) begin    //10110010
	exp_result = 'hb2;
     end

     if(cnt == 5) begin    //10100100
	exp_result = 'hA4;
     end*/
     //__SCB__implement transform function for the rest of the numerical
     //numbers// 1-9//

       case(cnt)
            0: exp_result = 'h81;  //11111110
  	    1: exp_result = 'hF3;  //11110011
  	    2: exp_result = 'hC8;  //11001000
            3: exp_result = 'hE0;  //11100000
  	    4: exp_result = 'hB2;  //10100010
  	    5: exp_result = 'hA4;  //10100100
            6: exp_result = 'h86;  //10000110
            7: exp_result = 'hF1;  //11110001
            8: exp_result = 'h80;  //10000000
            9: exp_result = 'hB0;  //10110000
       endcase
  
       return exp_result;

endfunction

function reset_scoreboard();
	reset_detected = 1;
endfunction	
  
  
endclass : env_scoreboard
