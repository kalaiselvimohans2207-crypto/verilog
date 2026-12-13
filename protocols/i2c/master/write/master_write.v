module master_write(
  input rst,
  input clk,
  input start,
  input [6:0]slave_addr,
  input [7:0]data_in,
  output reg scl,
  output reg ack,
  output reg busy,
  output reg done,
  inout wire sda
);
  
  localparam [2:0] IDLE =  3'd0,
                   START = 3'd1,
                   ADDR = 3'd2,
                   DATA = 3'd3,
                   STOP = 3'd4;
  
  reg [2:0]state;
  reg[7:0]address_byte,data_reg;
  reg[3:0]bit_count;
  reg phase;
  reg write;
  reg sda_drive_low;
  
  assign sda = sda_drive_low?1'b0:1'bz;
  
  always @(posedge clk or posedge rst)begin
    if(rst)begin
      state <= IDLE;
      scl <= 1;
      sda_drive_low <= 0;
      bit_count <= 0;
      phase <= 0;
      write <= 0;
      ack <= 0;
      busy <= 0;
      done <= 0;
    end
    
    else begin
      done <= 0;
      case(state)
        IDLE:begin
          scl <= 1;
          sda_drive_low <= 0;
          busy <= 0;
          if(start)begin
            address_byte <= {slave_addr,1'b0};
            data_reg <= data_in;
            bit_count <= 7;
            ack <= 0;
            busy <= 1;
            state <= START;
          end
        end
        START:begin
          scl <= 1;
          sda_drive_low <= 1;
          write <= 1;
          phase <= 0;
          state <= ADDR;
        end
        
        ADDR:begin
          if(phase == 0)begin
            scl <= 0;
            if(write)
              sda_drive_low <= ~address_byte[bit_count];
            
          else 
            sda_drive_low <= 0;
          phase <= 1;
          end
          
          else begin
            scl <= 1;
            if(write)begin
              if(bit_count == 0)
                write <= 0;
              else
                bit_count <= bit_count-1;
            end
            else begin
              ack <= (sda == 1'b0);
              if(sda == 1'b0)begin
                state <= DATA;
                bit_count <= 7;
                write <= 1;
              end
              else begin
                state <= STOP;
              end
            end
            phase <= 0;
        end
        end
        DATA:begin
          if(phase == 0)begin
            scl <= 0;
            if(write)
              sda_drive_low <= ~data_reg[bit_count];
            else
              sda_drive_low <= 0;
            phase <= 1;
          end
          else begin
            scl <= 1;
            if(write)begin
              if(bit_count == 0)
                write <= 0;
              else
                bit_count <= bit_count-1;
            end
            else begin
              ack <= (sda == 1'b0);
              state <= STOP;
            end
            phase <= 0;
          end
        end
        
        STOP:begin
          if(phase == 0)begin
          scl <= 0;
          sda_drive_low <= 1;
          phase <= 1;
        end
        else begin
          scl <= 1;
          sda_drive_low <= 1;
          busy <= 0;
          done <= 1;
          phase <= 0;
          state <= IDLE;
        end
        end
      endcase
    end
  end
endmodule
