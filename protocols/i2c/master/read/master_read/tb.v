`timescale 1ns/1ps

module master_read_tb;

reg clk;
reg rst;
reg start;

reg [6:0] slave_addr;
reg [7:0] reg_addr;
reg [7:0] data_in;
reg read_mode;


wire [7:0] data_out;
wire ack;
wire busy;
wire done;

reg slave_sda_low;
reg [7:0] slave_data;

integer i;

// Pull-up resistors
tri1 scl_bus;
tri1 sda_bus;


assign sda_bus = slave_sda_low ? 1'b0 : 1'bz;

// DUT
master_read dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .slave_addr(slave_addr),
    .reg_addr(reg_addr),
    .data_in(data_in),
    .read_mode(read_mode),
    .scl(scl_bus),
    .sda(sda_bus),
    .data_out(data_out),
    .ack(ack),
    .busy(busy),
    .done(done)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Input initialization
initial begin

    rst = 1;
    start = 0;
    i=7;

    slave_addr = 7'h50;
    reg_addr = 8'b10101011;
    data_in = 8'h00;
    read_mode = 1;

    slave_data = 8'hAA;
    slave_sda_low = 0;

    #20;
    rst = 0;

    #20;
    start = 1;

    #10;
    start = 0;

end
// Slave response
initial begin

    wait(rst == 0);

    // ACK 1: Slave address + WRITE
    wait(dut.state == dut.SEND &&
         dut.stage == 0 &&
         dut.phase == 4);

    @(posedge clk);
    slave_sda_low = 1;

    wait(dut.state == dut.SEND &&
         dut.phase == 7);

    @(posedge clk);
    slave_sda_low = 0;


    // ACK 2: Register address
    wait(dut.state == dut.SEND &&
         dut.stage == 1 &&
         dut.phase == 4);

    @(posedge clk);
    slave_sda_low = 1;

    wait(dut.state == dut.SEND &&
         dut.phase == 7);

    @(posedge clk);
    slave_sda_low = 0;


    // ACK 3: Slave address + READ
    wait(dut.state == dut.SEND &&
         dut.stage == 2 &&
         dut.phase == 4);

    @(posedge clk);
    slave_sda_low = 1;

    wait(dut.state == dut.SEND &&
         dut.phase == 7);

    @(posedge clk);
    slave_sda_low = 0;


    // Slave transmits 8-bit data
    for(i = 7; i >= 0; i = i-1) begin

        wait(dut.state == dut.READ &&
             dut.phase == 0);

        @(posedge clk);
        
        slave_sda_low = (slave_data[i] == 1'b0);

        wait(dut.state == dut.READ &&
             dut.phase == 3);

        @(posedge clk);
    
        slave_sda_low = 0;

    end

end

// VCD DUMP
initial begin

    $dumpfile("master_read.vcd");
    $dumpvars(0, master_read_tb);

end

// MONITOR
initial begin

    $monitor(
        "TIME=%0t | STATE=%0d | STAGE=%0d | PHASE=%0d | BIT=%0d | SCL=%b | SDA=%b | ACK=%b | DATA=%h | BUSY=%b | DONE=%b",
        $time,
        dut.state,
        dut.stage,
        dut.phase,
        dut.bit_count,
        scl_bus,
        sda_bus,
        ack,
        data_out,
        busy,
        done
    );

end

// RESULT CHECK
initial begin

    wait(done == 1);

    #10;

    $display("\n================================");
    $display("       I2C MASTER READ TEST");
    $display("================================");

    $display("Slave Address   = %h", slave_addr);
    $display("Register Address= %h", reg_addr);
    $display("Expected Data   = %h", slave_data);
    $display("Received Data   = %h", data_out);

    if(data_out == slave_data)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $display("================================\n");

    #20;
    $finish;

end

// Timeout
initial begin

    #10000;

    $display("TIMEOUT: TEST FAILED");
    $finish;

end

endmodule