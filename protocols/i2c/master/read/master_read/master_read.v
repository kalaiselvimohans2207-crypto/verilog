
module master_read(
    input clk,
    input rst,
    input start,
    input [6:0] slave_addr,
    input [7:0] reg_addr,
    input [7:0] data_in,
    input read_mode,

    inout wire scl,
    inout wire sda,

    output reg [7:0] data_out,
    output reg ack,
    output reg busy,
    output reg done
);

    localparam [2:0]
        IDLE       = 3'd0,
        START      = 3'd1,
        SEND       = 3'd2,
        READ       = 3'd3,
        MASTER_NACK = 3'd4,
        STOP       = 3'd5;

    reg [2:0] state;
    reg [7:0] tx_byte;
    reg [2:0] bit_count;
    reg [2:0] phase;
    reg [2:0] stage;

    reg start_repeat;
    reg ack_sample;

    reg [6:0] slave_addr_reg;
    reg [7:0] reg_addr_reg;
    reg [7:0] data_reg;
    reg read_mode_reg;

    reg scl_drive_low;
    reg sda_drive_low;

    assign scl = scl_drive_low ? 1'b0 : 1'bz;
    assign sda = sda_drive_low ? 1'b0 : 1'bz;


    always @(posedge clk or posedge rst) begin

        if (rst) begin
            state           <= IDLE;
            scl_drive_low   <= 0;
            sda_drive_low   <= 0;
            bit_count       <= 0;
            phase           <= 0;
            stage           <= 0;
            tx_byte         <= 0;
            start_repeat    <= 0;
            ack_sample      <= 0;
            slave_addr_reg  <= 0;
            reg_addr_reg    <= 0;
            data_reg        <= 0;
            read_mode_reg   <= 0;
            data_out        <= 0;
            ack             <= 0;
            busy            <= 0;
            done            <= 0;
        end

        else begin

            done <= 0;

            case (state)

                // IDLE
                IDLE: begin

                    scl_drive_low <= 0;
                    sda_drive_low <= 0;
                    busy          <= 0;
                    phase         <= 0;

                    if (start) begin

                        slave_addr_reg <= slave_addr;
                        reg_addr_reg   <= reg_addr;
                        data_reg       <= data_in;
                        read_mode_reg  <= read_mode;

                        tx_byte     <= {slave_addr, 1'b0};
                        bit_count   <= 7;
                        stage       <= 0;
                        data_out    <= 0;
                        ack         <= 0;
                        start_repeat <= 0;
                        busy        <= 1;

                        state <= START;

                    end
                end


                // START / REPEATED START
                START: begin

                    if (start_repeat == 0) begin

                        case (phase)

                            0: begin
                            scl_drive_low <= 0;
                            sda_drive_low <= 0;
                                phase <= 1;
                            end

                            1: begin
                                scl_drive_low <= 0;
                                sda_drive_low <= 1;
                                phase <= 2;
                            end

                            2: begin
                                sda_drive_low <= 1;
                                phase <= 0;
                                state <= SEND;
                            end

                        endcase
                    end

                    else begin

                        case (phase)

                            0: begin
                                scl_drive_low <= 1;
                                sda_drive_low <= 0;
                                phase <= 1;
                            end

                            1: begin
                                scl_drive_low <= 0;
                                phase <= 2;
                            end

                            2: begin
                                sda_drive_low <= 1;
                                phase <= 3;
                            end

                            3: begin
                                scl_drive_low <= 1;
                                phase <= 0;
                                start_repeat <= 0;
                                state <= SEND;
                            end

                        endcase
                    end
                end


                // SEND ADDRESS / REGISTER ADDRESS
                SEND: begin

                    case (phase)

                        0: begin
                            scl_drive_low <= 1;
                            sda_drive_low <= ~tx_byte[bit_count];
                            phase <= 1;
                        end

                        1: begin
                            scl_drive_low <= 0;
                            phase <= 2;
                        end

                        2: begin
                            phase <= 3;
                        end

                        3: begin
                            scl_drive_low <= 1;

                            if (bit_count == 0)
                                phase <= 4;

                            else begin
                                bit_count <= bit_count - 1'b1;
                                phase <= 0;
                            end
                        end


                        // SLAVE ACK - 9TH CLOCK
                        4: begin
                            phase <= 5;
                        end

                        5: begin
                            scl_drive_low <= 0;
                            phase <= 6;
                        end

                        6: begin
                            ack_sample <= (sda == 1'b0);
                            phase <= 7;
                        end

                        7: begin
                            scl_drive_low <= 1;
                            phase <= 0;
                            ack <= ack_sample;

                            if (ack_sample) begin

                                // FIRST ACK: SLAVE ADDRESS + WRITE
                                if (stage == 0) begin

                                    tx_byte <= reg_addr_reg;
                                    bit_count <= 7;
                                    stage <= 1;
                                    state <= SEND;

                                end

                                // SECOND ACK: REGISTER ADDRESS
                                else if (stage == 1) begin

                                    if (read_mode_reg) begin

                                        tx_byte <= {slave_addr_reg, 1'b1};
                                        bit_count <= 7;
                                        stage <= 2;
                                        start_repeat <= 1;
                                        state <= START;

                                    end

                                    else begin

                                        tx_byte <= data_reg;
                                        bit_count <= 7;
                                        stage <= 3;
                                        state <= SEND;

                                    end
                                end

                                // THIRD ACK: SLAVE ADDRESS + READ
                                else if (stage == 2) begin

                                    bit_count <= 7;
                                    state <= READ;

                                end

                                // FOURTH ACK: WRITE DATA
                                else begin

                                    state <= STOP;

                                end
                            end

                            else begin

                                state <= STOP;

                            end
                        end

                    endcase
                end


                // RECEIVE 8-BIT DATA
                READ: begin

                    case (phase)

                        0: begin
                            scl_drive_low <= 1;
                            phase <= 1;
                        end

                        1: begin
                            scl_drive_low <= 0;
                            phase <= 2;
                        end

                        2: begin
                            data_out[bit_count] <= sda;
                            phase <= 3;
                        end

                        3: begin
                            scl_drive_low <= 1;
                            phase <= 0;

                            if (bit_count == 0)
                                state <= MASTER_NACK;

                            else
                                bit_count <= bit_count - 1'b1;

                        end

                    endcase
                end


                // MASTER NACK
                MASTER_NACK: begin

                    case (phase)

                        0: begin
                            scl_drive_low <= 1;
                            sda_drive_low <= 0;
                            phase <= 1;
                        end

                        1: begin
                            scl_drive_low <= 0;
                            phase <= 2;
                        end

                        2: begin
                            phase <= 3;
                        end

                        3: begin
                            scl_drive_low <= 1;
                            phase <= 0;
                            state <= STOP;
                        end

                    endcase
                end


                // STOP CONDITION
                STOP: begin

                    case (phase)

                        0: begin
                            scl_drive_low <= 1;
                            sda_drive_low <= 1;
                            phase <= 1;
                        end

                        1: begin
                            scl_drive_low <= 0;
                            phase <= 2;
                        end

                        2: begin
                            sda_drive_low <= 0;
                            phase <= 0;
                            state <= IDLE;
                            busy <= 0;
                            done <= 1;
                        end

                    endcase
                end

            endcase
        end
    end

endmodule
