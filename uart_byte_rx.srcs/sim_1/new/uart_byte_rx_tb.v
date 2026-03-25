`timescale 1ns / 1ns

module uart_byte_rx_tb;

  reg clk;
  reg rstn;
  reg uart_rx;
  wire rx_done;
  wire [7:0] rx_data;

  uart_byte_rx  uart_byte_rx_inst (
    .clk(clk),
    .rstn(rstn),
    .uart_rx(uart_rx),
    .rx_done(rx_done),
    .rx_data(rx_data)
  );


  initial clk = 1;    
  always #10 clk = ~clk;

  initial begin
    rstn = 0;
    uart_rx = 1;
    #201;
    rstn = 1;
    #200;

    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    #(5208*20*10);

    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    #(5208*20*10);

    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    #(5208*20*10);

    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd0; #(5208*20);
    uart_rx = 1'd1; #(5208*20);
    #(5208*20*10);
    $stop;
  end
    
  
endmodule