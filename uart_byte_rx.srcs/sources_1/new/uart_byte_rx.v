`timescale 1ns / 1ns

module uart_byte_rx(
    input clk,
    input rstn,
    input uart_rx,
    output reg rx_done,
    output reg [7:0]rx_data
    );

    parameter clock_freq = 50_000_000;
    parameter baud = 9600;

    parameter baud_MCNT = clock_freq/baud - 1;
    parameter bit_MCNT = 10 - 1;

    reg [29:0]baud_cnt;
    reg [29:0]en_baud_cnt;
    reg [3:0]bit_cnt;
    reg [7:0]r_rx_data;

    wire w_rx_done;
    wire nedge_uart_rx;

    reg r_uart_rx;
    reg dif0_uart_rx,dif1_uart_rx;
//波特率计数器
    always @(posedge clk or negedge rstn)begin
        if(!rstn)
            baud_cnt <= 0;
        else if(en_baud_cnt)begin    
            if(baud_cnt == baud_MCNT)
                baud_cnt <= 0;
            else
                baud_cnt <= baud_cnt + 1'b1;
        end
        
        else
            baud_cnt <= 0 ;
        end

//上升沿判断
    always @(posedge clk )
        dif0_uart_rx <= uart_rx;
    
    always @(posedge clk )
        dif1_uart_rx <= dif0_uart_rx;

    always @(posedge clk ) 
        r_uart_rx <= dif1_uart_rx;
    
    assign nedge_uart_rx = (r_uart_rx == 1)&&(dif1_uart_rx == 0);

//波特率使能
    always @(posedge clk or negedge rstn) 
        if(!rstn)
            en_baud_cnt <= 0;
        else if(nedge_uart_rx) 
            en_baud_cnt <= 1;
        else if((baud_cnt == baud_MCNT/2)&&(bit_cnt == 0)&&(dif1_uart_rx == 1))
            en_baud_cnt <= 0;
        else if(((bit_cnt == bit_MCNT)&&(baud_cnt == baud_MCNT/2)))
            en_baud_cnt <= 0;
            //baud_MCNT/2是为了防止发送与接受的时间不匹配
        //    
    
//位计数器
    always @(posedge clk or negedge rstn) 
        if(!rstn)
            bit_cnt <= 0;
        else if((baud_cnt == baud_MCNT/2)&&(bit_cnt == bit_MCNT))
            bit_cnt <= 0;
        else if(baud_cnt == baud_MCNT)
            bit_cnt <= bit_cnt + 1'b1;
    
//位发送逻辑
    always @(posedge clk or negedge rstn) 
        if(!rstn)
            r_rx_data <= 0;
        else if(baud_cnt == baud_MCNT/2)begin//只有在信号的中点才传递
            case (bit_cnt)
                1:r_rx_data[0] <= dif1_uart_rx; 
                2:r_rx_data[1] <= dif1_uart_rx;
                3:r_rx_data[2] <= dif1_uart_rx;
                4:r_rx_data[3] <= dif1_uart_rx;
                5:r_rx_data[4] <= dif1_uart_rx;
                6:r_rx_data[5] <= dif1_uart_rx;
                7:r_rx_data[6] <= dif1_uart_rx;
                8:r_rx_data[7] <= dif1_uart_rx;
                default: r_rx_data <= r_rx_data;
            endcase
        end
        
    
//发送完成逻辑
     
    assign w_rx_done = ((bit_cnt == bit_MCNT)&&(baud_cnt == baud_MCNT/2));
    always @(posedge clk)
        rx_done <= w_rx_done;
    
    always @(posedge clk) 
        if(w_rx_done)
            rx_data <= r_rx_data;
        
    

endmodule
