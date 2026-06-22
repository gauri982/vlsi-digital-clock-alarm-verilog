// =======================================================
// DIGITAL CLOCK WITH ALARM (RTL DESIGN)
// =======================================================

module clock_divider(input clk, input reset, output reg clk_out);
    reg [3:0] count;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            count <= 0;
            clk_out <= 0;
        end else begin
            count <= count + 1;
            if (count == 5) begin
                clk_out <= ~clk_out;
                count <= 0;
            end
        end
    end
endmodule


module seconds_counter(
    input clk,
    input reset,
    output reg [3:0] sec,
    output reg carry
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            sec <= 0;
            carry <= 0;
        end else if (sec == 9) begin
            sec <= 0;
            carry <= 1;
        end else begin
            sec <= sec + 1;
            carry <= 0;
        end
    end
endmodule


module minutes_counter(
    input clk,
    input reset,
    input carry_in,
    output reg [3:0] min,
    output reg carry
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            min <= 0;
            carry <= 0;
        end else if (carry_in) begin
            if (min == 9) begin
                min <= 0;
                carry <= 1;
            end else begin
                min <= min + 1;
                carry <= 0;
            end
        end
    end
endmodule


module hours_counter(
    input clk,
    input reset,
    input carry_in,
    output reg [3:0] hour
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            hour <= 0;
        else if (carry_in) begin
            if (hour == 9)
                hour <= 0;
            else
                hour <= hour + 1;
        end
    end
endmodule


module alarm_comparator(
    input [3:0] hour,
    input [3:0] min,
    input [3:0] alarm_hour,
    input [3:0] alarm_min,
    input enable,
    output alarm
);
    assign alarm = enable && (hour == alarm_hour) && (min == alarm_min);
endmodule


module top_module(
    input clk,
    input reset,
    input alarm_enable,
    input [3:0] alarm_hour,
    input [3:0] alarm_min,
    output alarm
);

wire clk_slow;
wire sec_carry, min_carry;
wire [3:0] sec, min, hour;

clock_divider c1(clk, reset, clk_slow);
seconds_counter s1(clk_slow, reset, sec, sec_carry);
minutes_counter m1(clk_slow, reset, sec_carry, min, min_carry);
hours_counter h1(clk_slow, reset, min_carry, hour);

alarm_comparator a1(hour, min, alarm_hour, alarm_min, alarm_enable, alarm);

endmodule