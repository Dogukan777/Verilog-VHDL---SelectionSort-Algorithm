module cu (
    input CLK,
    input go_i,
    input reset,
	 
	 input ilessSize,
	 input jlessSize,
	 input arr_j_less_arr_min,
	 input eq_min_i,
	 
	 output reg Li,
	output reg Lj,
	output reg Lsize,
	output reg Larr,
	output reg Ltemp,
	output reg Lresult,
	output reg LminIndex,
	output reg LiLessSize,
	output reg LjlessSize,
	output reg LresetJ

);

localparam START = 4'b0000,
			  STATE1 = 4'b0001,
			  STATE2 = 4'b0010,
			  STATE3 = 4'b0011,
			  STATE4 = 4'b0100,
			  STATE5 = 4'b0101,
			  STATE6 = 4'b0110,
			  STATE7 = 4'b0111,
			  STATE8 = 4'b1000,
			  STATE9 = 4'b1001,
			  STATE10 = 4'b1010,
			  STATE11 = 4'b1011;

reg [3:0] state;
reg [3:0] next_state;

always @(posedge CLK)
	begin
		if (reset) begin
			state <= START;
		end
		else begin
			state <= next_state;
		end
	
	end
			  


always @(*)
	begin
		next_state = state;
		case (state)
			START: 
			begin
				if (go_i)
					next_state = STATE1;
					
			end
			
			STATE1:
			begin
				if(ilessSize)
					next_state = STATE2;
				else 
					next_state = STATE11;
			end
			STATE2:
			begin
				next_state = STATE3;
			end
			
			STATE3: 
			begin
				next_state = STATE4;
			end
			
			STATE4:
			begin
				if(jlessSize)
					next_state = STATE5;
				else
					next_state = STATE8;
			end
			
			STATE5:
			begin
				if(arr_j_less_arr_min)
					next_state = STATE6;
				else
					next_state = STATE7;
			end
			
			STATE6:
			begin
				next_state = STATE7;
			end
			
			STATE7:
			begin
				next_state = STATE4;
			end
			
			STATE8:
			begin
				if(eq_min_i)
					next_state = STATE10;
				else
					next_state = STATE9;
			end
			
			STATE9:
			begin
				next_state = STATE10;
			end
			
			STATE10:
			begin
				next_state = STATE1;
			end
			STATE11:
			begin
				next_state = STATE11;
			end
	endcase
end
	
always @(*)
	begin
		Li = 1'b0;
		Lj = 1'b0;
	   Lsize = 1'b0;
		Larr = 1'b0;
		Ltemp = 1'b0;
	   Lresult = 1'b0;
	   LminIndex = 1'b0;
		LiLessSize = 1'b0;
		LjlessSize = 1'b0;
		LresetJ = 1'b0;
		//$display("state = %d" , state);
		
		case (state)
			START:
			begin
				Li = 1'b1;
				Lsize = 1'b1;
				Larr = 1'b1;
			end
			
			STATE1:
			begin
				
			end
			
			STATE2:
			begin
				LiLessSize = 1'b1;
			end
			
			STATE3:
			begin
				LresetJ = 1'b1;
			end
			
			STATE4:
			begin
				
			end
			
			STATE5:
			begin
				
			end
			
			STATE6:
			begin
				LjlessSize = 1'b1;
				
			end
			
			STATE7:
			begin
				Lj = 1'b1;
			end
			
			STATE8:
			begin
			
			
			end
			
			STATE9:
			begin
				Ltemp = 1'b1;
				
			end
			
			STATE10:
			begin
				Li = 1'b1;
			
				
				
			end
			
			STATE11:
			begin
				Lresult = 1'b1;
			end
		
		
	endcase
end
			  
			  
			  
	
			  
			  
			  
			  
			  
			  
			  

endmodule