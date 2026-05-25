`timescale 1ns / 1ps
module testbench ();

    reg CLK;
    reg go_i;
    reg reset;
    wire [15:0] result;

    // Test edilen modül örneği
    selectionSort uut (
        .CLK(CLK),
        .go_i(go_i),
        .reset(reset),
        .result(result)
    );
	 initial CLK = 0;

    // Clock üretimi (10ns periyot)
    always #5 CLK = ~CLK;

    initial begin
       
        go_i = 1;
        reset = 1;

        // Reset aktifken kısa bir süre bekle
        #20;
        reset = 0;

        #2000000;
		  reset = 1;
		  

        $display("Sonuç: %d", result);
        $finish;
    end

endmodule
