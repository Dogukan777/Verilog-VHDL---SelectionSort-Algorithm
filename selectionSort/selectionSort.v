module selectionSort (
    input CLK,
    input go_i,
    input reset,
	 output [15:0] result
);


wire Li,
	  Lj,
	  Lsize,
	  Ltemp,
	  Lresult,
	  LminIndex,
	  Larr,
	  LiLessSize,
	  LjlessSize,
	  Lmineqi,
	  
	  ilessSize,
	  jlessSize,
	  arr_j_less_arr_min,
	  LresetJ;
	  
	  
	  

	 
datapath dp0(
	.CLK(CLK),
	.reset(reset),
	.go_i(go_i),
	.Li(Li),
	.Lj(Lj),
	.Lsize(Lsize),
	.Ltemp(Ltemp),
	.Lresult(Lresult),
	.LminIndex(LminIndex),
	.Larr(Larr),
	.LiLessSize(LiLessSize),
	.LjlessSize(LjlessSize),
	.ilessSize(ilessSize),
	.jlessSize(jlessSize),
	.arr_j_less_arr_min(arr_j_less_arr_min),
	.eq_min_i(eq_min_i),
	.result(result),
	.LresetJ(LresetJ)
	
);

cu cu0(
	.CLK(CLK),
	.go_i(go_i),
	.reset(reset),
	.ilessSize(ilessSize),
	.jlessSize(jlessSize),
	.arr_j_less_arr_min(arr_j_less_arr_min),
	.eq_min_i(eq_min_i),
	.Li(Li),
	.Lj(Lj),
	.Lsize(Lsize),
	.Larr(Larr),
	.Ltemp(Ltemp),
	.Lresult(Lresult),
	.LminIndex(LminIndex),
	.LiLessSize(LiLessSize),
	.LjlessSize(LjlessSize),
	.LresetJ(LresetJ)


);






    // İsteğe bağlı: test amaçlı belleği yazdır
   
endmodule
