// =======================================================
// FIXED TESTBENCH - DIGITAL CLOCK WITH ALARM
// =======================================================

module tb;

reg clk;
reg reset;
reg alarm_enable;
reg [3:0] alarm_hour;
reg [3:0] alarm_min;
wire alarm;

// DUT
top_module dut(
    .clk(clk),
    .reset(reset),
    .alarm_enable(alarm_enable),
    .alarm_hour(alarm_hour),
    .alarm_min(alarm_min),
    .alarm(alarm)
);

// CLOCK GENERATION
always #1 clk = ~clk;

// MONITOR (DEBUG VIEW)
initial begin
    $monitor("SEC=%d MIN=%d HOUR=%d ALARM=%b",
             dut.sec, dut.min, dut.hour, alarm);
end

// STIMULUS
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);

    clk = 0;
    reset = 1;
    alarm_enable = 1;

    // 🔥 SET ALARM (FAST TRIGGER FOR SIMULATION)
    alarm_hour = 0;
    alarm_min  = 1;

    #5 reset = 0;

    // 🔥 INCREASE SIM TIME (VERY IMPORTANT)
    #1000 $finish;
end

endmodule