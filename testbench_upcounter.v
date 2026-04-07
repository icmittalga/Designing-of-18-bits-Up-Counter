`timescale 1ns/1ps

module upcounter_testbench();
    reg CLK300M, RESET, start, stop, HIACCR;
    reg [17:0] BLOCK_RANGE, RANGE_GATE;
 //   wire [15:0] counter;
    wire [17:0] COUNT1, COUNT2, COUNT3, Total_delay1, Total_delay2, Total_delay3, tdc_counter_up;
    wire start_en, stop_en1, stop_en2, stop_en3;
    

    // DUT Instantiation
    up_tdc_counter dut (
        .CLK300M(CLK300M),
        .RESET(RESET),
        .start(start),
        .stop(stop),
	.HIACCR(HIACCR),
	.RANGE_GATE(RANGE_GATE),
	.BLOCK_RANGE(BLOCK_RANGE),
	.COUNT1(COUNT1),
	.COUNT2(COUNT2),
	.COUNT3(COUNT3),
	.Total_delay1(Total_delay1),
	.Total_delay2(Total_delay2),
	.Total_delay3(Total_delay3),
        .start_en(start_en),
        .stop_en1(stop_en1),
        .stop_en2(stop_en2),
        .stop_en3(stop_en3),
	.tdc_counter_up(tdc_counter_up),
	.ERR(ERR)
   //     .tdc_counter(counter),

    );

    // Clock Generation (Period = 320 ns)
 

// Procedural assignments
initial begin
    CLK300M = 0;
 /*   a = 0;
    b = 0;
    start_en = 0;
    stop_en1 = 0;
    stop_en2 = 0;
    stop_en3 = 0; */
end

    always begin
        #160 CLK300M = ~CLK300M;   // 3.125 MHz clock
    end

    // Monitor outputs
    initial begin
        $display("Time\tReset\tStart\tStop");
        $monitor("%0t\t%b\t%b\t%b",
                  $time, RESET, start, stop);
    end

    // Stimulus
    initial begin
        // Initial values
        RESET = 0;
        start = 0;
        stop = 0;
	HIACCR = 0;
	BLOCK_RANGE = 18'd4;
	RANGE_GATE = 18'd30;

        // Apply Reset
        #300;
        RESET = 1;
        #300;
        RESET = 0;

        // -----------------------------
        // TEST 1: Simple Start/Stop
        // -----------------------------
        #400;
        start = 1;         // Start counting
        #100;
        start = 0;
        #1000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #1500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #3500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #1900;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #1900;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;        

//gaurav1
        #1000;
        RESET = 1;
        #300;
        RESET = 0;

        // -----------------------------
        // TEST 1: Simple Start/Stop
        // -----------------------------
        #400;
        start = 1;         // Start counting
        #100;
        start = 0;
        #1000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #1500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #3500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #3500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #2000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;        



//gaurav2
        // -----------------------------
        // TEST 2: Start again after stop
        // -----------------------------
        #2000;
        start = 1;
        #100;
        start = 0;
        #5500;
        stop = 1;
        #100;
        stop = 0;
        

        // -----------------------------
        // TEST 3: Long run until near overflow
        // -----------------------------
        #1000;
        start = 1;
        #100;
        start = 0;
        #5000;            // Count many cycles
        stop = 1;
        #100;
        stop = 0; 
        start = 0;

        // Finish simulation
        #1000;
        
//For -ve edge triggered_STARTING
        RESET = 0;
        start = 0;
        stop = 0;
	HIACCR = 1;
	BLOCK_RANGE = 18'd4;
	RANGE_GATE = 18'd30;

        // Apply Reset
        #300;
        RESET = 1;
        #300;
        RESET = 0;

        // -----------------------------
        // TEST 1: Simple Start/Stop
        // -----------------------------
        #400;
        start = 1;         // Start counting
        #100;
        start = 0;
        #1000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #1500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #3500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #2000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #2000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;        

//gaurav1
        #1000;
        RESET = 1;
        #300;
        RESET = 0;

        // -----------------------------
        // TEST 1: Simple Start/Stop
        // -----------------------------
        #400;
        start = 1;         // Start counting
        #100;
        start = 0;
        #1000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #1500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;
        #3500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #3500;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;  
        #2000;             // Let counter run
        stop = 1;          // Capture count
        #100;
        stop = 0;        



//gaurav2
        // -----------------------------
        // TEST 2: Start again after stop
        // -----------------------------
        #2000;
        start = 1;
        #100;
        start = 0;
        #5500;
        stop = 1;
        #100;
        stop = 0;
        

        // -----------------------------
        // TEST 3: Long run until near overflow
        // -----------------------------
        #1000;
        start = 1;
        #100;
        start = 0;
        #65000;            // Count many cycles
        stop = 1;
        #100;
        stop = 0; 
        start = 0;

        // Finish simulation
        #2000;

//-VE EDGE TRIGGERED ENDING


    end

endmodule

