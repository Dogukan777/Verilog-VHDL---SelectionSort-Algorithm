module datapath (
    input CLK,
    input go_i,
    input reset,
	 
    input Li,
    input Lj,
    input Lsize,
    input Ltemp,
    input Lresult,
    input LminIndex,
    input Larr,
    input LiLessSize,
    input LjlessSize,
	 input LresetJ,
	 
	 
    output ilessSize,
    output jlessSize,
    output arr_j_less_arr_min,
    output eq_min_i,
    output [15:0] result
);

    reg [15:0] memory [0:255];
    reg [15:0] i, j, size, minIndex, temp;
	 reg [15:0] next_j;
    wire [15:0] sub_min_i;
	 integer idx;  // for döngüsü için gerekli
	 reg done_once; 

    initial begin
		  
        $readmemb("C:/Users/User/Desktop/selectionSort/input.txt", memory);
    end

	
	 
    always @(posedge CLK) begin
        if (reset) begin
            i <= -1;
            j <= 0;
            size <= 256;
            minIndex <= 0;
			   done_once <= 0;
			
        end else if (!done_once) begin
				 //$display("i = %d, j = %d, minIndex = %d LresetJ = %d LiLessSize=%d LjlessSize = %d ",i,j,minIndex, LresetJ, LiLessSize,LjlessSize);
				 
				 
            if (Larr)
                $readmemb("C:/Users/User/Desktop/selectionSort/input.txt", memory);

            if (Lresult &&  !done_once) begin
                $writememb("C:/Users/User/Desktop/selectionSort/output.txt", memory);
                $display("Siralama tamamlandi");
					
					 for (idx = 0; idx < 256; idx = idx + 1) begin
						  $display("memory[%0d] = %0d", idx, memory[idx]);
					 end

					  done_once <= 1;
            end
				
			

				if (LiLessSize) 
					 minIndex <= i;
				
					 
            if (LjlessSize)
                minIndex <= j;	 
			   
				if (LresetJ) 
					 j <= i+1;
					
					 
            if (Li)
                i <= i + 1;
					
	
				
			

            if (Lj)
                j <= j + 1;
			  

          if (Ltemp) begin
					 //$display("Swap: i=%d, minIndex=%d => memory[i]=%d, memory[minIndex]=%d", i, minIndex, memory[i], memory[minIndex]);
				
					 temp = memory[i];
					 memory[i] = memory[minIndex];
					 memory[minIndex] = temp;
					 
				end

			
        end
    end

    assign ilessSize = (i < size - 1);
    assign jlessSize = (j < size);
	
    assign arr_j_less_arr_min = (memory[j] < memory[minIndex]);
    assign sub_min_i = minIndex - i;
    assign eq_min_i = (sub_min_i == 0);
	 assign result = Lresult ? memory[255] : 16'd0;


endmodule
