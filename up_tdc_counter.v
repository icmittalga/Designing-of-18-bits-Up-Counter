`timescale 1ns/1ps
module up_tdc_counter (
    input  wire        CLK300M,        // Clock
    input  wire        RESET,       // RESET (active high)
    input  wire        start,       // Start counting
    input  wire        stop,        // Capture tdc_counter
    input  wire        HIACCR,      // if HIACCR=1 than both edge triggered
    input  wire [17:0] RANGE_GATE,
    input  wire [17:0] BLOCK_RANGE,     
    output wire [17:0] COUNT1, // Captured value on stop
    output wire [17:0] COUNT2, // Captured value on stop
    output wire [17:0] COUNT3, // Captured value on stop
    output reg  [17:0] Total_delay1, // Captured value on stop
    output reg  [17:0] Total_delay2,
    output reg  [17:0] Total_delay3,
    output reg  [17:0] tdc_counter_up,
    output reg start_en,
    output reg stop_en1,
    output reg stop_en2,
    output reg stop_en3,
    output wire        ERR
);

reg [17:0] tdc_counter;
reg a, b;
always @(posedge start) begin
    start_en = 1;
end    
         
always @(posedge stop) begin
    if (start_en && tdc_counter_up > BLOCK_RANGE && tdc_counter_up < RANGE_GATE) begin
      if (!stop_en1 && !stop_en2 && !stop_en3) begin
        stop_en1 = 1;
        Total_delay1 = tdc_counter_up;	
        b = 1;    
      end else if (stop_en1 && !stop_en2 && !stop_en3) begin
        stop_en2 = 1;
        Total_delay2 = tdc_counter_up;
      end else if (stop_en1 && stop_en2 && !stop_en3) begin
        stop_en3 = 1;
        Total_delay3 = tdc_counter_up; 
      end
    end         
end
          
// Sequential logic for tdc_counter
always @(posedge CLK300M) begin
    if (RESET) begin
        tdc_counter_up  = 18'd0;
        tdc_counter     = 18'd0;
        Total_delay1 = 18'd0;
        Total_delay2= 18'd0;
        Total_delay3= 18'd0;
        a = 0;
        start_en =0;
        stop_en1=0;
        stop_en2=0;
        stop_en3=0;
        b=0;
    end else if (start_en == 0 && RESET == 0) begin
        tdc_counter_up  = 18'd0;  
        tdc_counter     = 18'd0; 	
    /*end else if ((start_en || a) && !stop_en3) begin
        // Max count example: 40000
	a=1;
        if (tdc_counter_up == 18'd262143) begin
            tdc_counter_up = 18'd0;
        end else begin
            tdc_counter_up = tdc_counter_up + 1;
            tdc_counter = tdc_counter_up;
        end */
    end else if (RESET == 0 && start_en == 1 && tdc_counter_up <= BLOCK_RANGE) begin
        tdc_counter_up = tdc_counter_up + 1;
	if (Total_delay3 != 0) begin
	    a=0;
            tdc_counter_up  = 18'd0;  
            tdc_counter     = 18'd0;
        end
    end else if (RESET == 0 && start_en == 1 && tdc_counter_up > BLOCK_RANGE && tdc_counter_up < RANGE_GATE && Total_delay3 == 0) begin
        tdc_counter_up = tdc_counter_up + 1;
	if (stop_en1 == 1 && Total_delay1 == 0) begin
	end else if (stop_en2 == 1 && Total_delay2 == 0) begin
	    
	end else if (stop_en3 == 1 && Total_delay3 == 0) begin
	    
	    a=0;
            tdc_counter_up  = 18'd0;  
            tdc_counter     = 18'd0;
            //tdc_counter_up = 18'd0;
	end
    end 
end

//starting of -ve edge trigger
always @(negedge CLK300M) begin
    if (HIACCR == 1) begin
    if (RESET) begin
        tdc_counter_up  = 18'd0;
        tdc_counter     = 18'd0;
        Total_delay1 = 18'd0;
        Total_delay2= 18'd0;
        Total_delay3= 18'd0;
        a = 0;
        start_en =0;
        stop_en1=0;
        stop_en2=0;
        stop_en3=0;
        b=0;
    end else if (start_en == 0 && RESET == 0) begin
        tdc_counter_up  = 18'd0;  
        tdc_counter     = 18'd0; 	
    /*end else if ((start_en || a) && !stop_en3) begin
        // Max count example: 40000
	a=1;
        if (tdc_counter_up == 18'd262143) begin
            tdc_counter_up = 18'd0;
        end else begin
            tdc_counter_up = tdc_counter_up + 1;
            tdc_counter = tdc_counter_up;
        end */
    end else if (RESET == 0 && start_en == 1 && tdc_counter_up <= BLOCK_RANGE) begin
        tdc_counter_up = tdc_counter_up + 1;
	if (Total_delay3 != 0) begin
	    a=0;
            tdc_counter_up  = 18'd0;  
            tdc_counter     = 18'd0;
        end
    end else if (RESET == 0 && start_en == 1 && tdc_counter_up > BLOCK_RANGE && tdc_counter_up < RANGE_GATE && Total_delay3 == 0) begin
        tdc_counter_up = tdc_counter_up + 1;
	if (stop_en1 == 1 && Total_delay1 == 0) begin
	end else if (stop_en2 == 1 && Total_delay2 == 0) begin
	    
	end else if (stop_en3 == 1 && Total_delay3 == 0) begin
	    
	    a=0;
            tdc_counter_up  = 18'd0;  
            tdc_counter     = 18'd0;
            //tdc_counter_up = 18'd0;
	end
    end 
    end
end
//ending of -ve edge triggered





/*adding -ve edge triggered STARTING
always @(negedge CLK300M) begin
    if (HIACCR == 1) begin
    if (RESET) begin
        tdc_counter_up  = 18'd0;
        tdc_counter     = 18'd0;
        Total_delay1 = 18'd0;
        Total_delay2= 18'd0;
        Total_delay3= 18'd0;
        a = 0;
    end else if (!start_en && !RESET && !stop && !a) begin
        tdc_counter_up  = 18'd0;  
        tdc_counter     = 18'd0; 	
    /*end /*else if ((start_en || a) && !stop) begin
        // Max count example: 40000
	a=1;
        if (tdc_counter_up == 18'd262143)
            tdc_counter_up = 18'd0;
        else begin
            tdc_counter_up = tdc_counter_up + 1;

            // Update outputs
            tdc_counter = tdc_counter_up;
        end 
    end else if (start_en == 1 && tdc_counter_up <= BLOCK_RANGE) begin
        tdc_counter_up = tdc_counter_up + 1;
	if (Total_delay3 != 0) begin
	    a=0;
            tdc_counter_up  = 18'd0;  
            tdc_counter     = 18'd0;
        end
    end else if (tdc_counter_up > BLOCK_RANGE && tdc_counter_up < RANGE_GATE) begin
	if (stop_en1 == 1 && Total_delay1 == 0) begin
	    //Total_delay1 = tdc_counter_up;
	    tdc_counter_up = tdc_counter_up + 1;
	    b = 1;
	end else if (stop_en2 == 1 && Total_delay2 == 0) begin
	    //Total_delay2 = tdc_counter_up;
	    tdc_counter_up = tdc_counter_up + 1;
	end else if (stop_en3 == 1 && Total_delay3 == 0) begin
	  //  Total_delay3 = tdc_counter_up; 
	    a=0;
            tdc_counter_up  = 18'd0;  
            tdc_counter     = 18'd0;
            //tdc_counter_up = 18'd0;
	end
    end 
    end
end
STOPPING -ve edge trigger*/





assign COUNT1[17:0] = Total_delay1[17:0];
assign COUNT2[17:0] = Total_delay2[17:0];
assign COUNT3[17:0] = Total_delay3[17:0];
assign ERR = b;

endmodule

