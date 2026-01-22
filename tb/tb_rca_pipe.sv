`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Yusuf SUR
// Engineer: yusuf.sur@sabanciuniv.edu
//////////////////////////////////////////////////////////////////////////////////
module tb_rca_pipe
  import rca_pkg::*;
();     
        logic clk_i;
        logic rst_ni;
        logic [XLen-1:0] src1_i;  
        logic [XLen-1:0] src2_i;  
        logic sel_i;   
        logic [XLen-1:0] result_o; 
        logic carry_o; 
        logic overflow_o;

        
          initial clk_i = 0;
          
          always #5 clk_i = ~clk_i;
          
          rca_pipe dut (.*);   
          
          task local_reset();
            begin
                rst_ni = 0;
                sel_i = 0;
                src1_i = 0;
                src2_i = 0;
                @(negedge clk_i);
                @(negedge clk_i);
                rst_ni = 1;
                @(negedge clk_i);
            end
          endtask
          
          task do_addition(input [XLen-1:0] a, input [XLen-1:0] b);
            begin
                $display("start addition %0d + %0d",a,b);
                
                src1_i = a;
                src2_i = b;
                
                sel_i = 0;
                
                //@(negedge clk_i);
                //start_i = 0;
                //wait (fin_o);
                //$display("result of %0d + %0d = %0d",a,b, a+b, sum_o );
                //@(negedge clk_i);
        
            end
          endtask          
          
          task do_subtraction(input [XLen-1:0] a, input [XLen-1:0] b);
            begin
                $display("start subtraction %0d + %0d",a,b);
                
                src1_i = a;
                src2_i = b;
                
                sel_i = 1;
                
                //@(negedge clk_i);
                //start_i = 0;
                //wait (fin_o);
                //$display("result of %0d + %0d = %0d",a,b, a+b, sum_o );
                //@(negedge clk_i);
        
            end
          endtask
          
          initial begin 
            local_reset();
            @(posedge clk_i);
            do_addition(22359, 100);
            repeat (7) @(posedge clk_i);
            //local_reset();
            do_addition(136, 136);
            #80;
            do_addition(128'h0000_0000_0000_0000_0000_0000_0000_ffff, 128'd1);
            #500 
            //local_reset();
            do_addition(100, 136);
            #500               
            //local_reset();
            do_addition(136, 100);
            #500            
            local_reset();
            do_addition(128'd400000, 128'd400000);
            #500               
            local_reset();
            do_addition(128'h7FFF_0000_0000_0000, 128'd1);
            #500                 
            local_reset();
            do_addition(128'h8000_0000_0000_0000_0000_0000_0000_7fff, 128'd1);
            #500                 
            local_reset();
            do_addition(128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF, 128'd1);
            #500     
            //do_addition({128{1'b1}}, 1);     
            //#100
            //do_subtraction(127, 4);
            //#100
            //do_subtraction(0, 1);
            //#100
            //do_addition({128{1'b1}}>>1, {128{1'b1}}>>2); //overflow test     
            $finish;
          end         
endmodule
