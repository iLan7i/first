module dulianjian(clk,rst,keyin,keyflag,keystate);
  input clk;
  input rst;
  input keyin;
  
  output reg keyflag;  //给计时器一个脉冲说明计时开始或结束，标明按键状态已经稳定
  output reg keystate;  //按键目前的状态
  wire pose;  //系统认为是在上升沿 ，通过前后比较，判别状态；
  wire nege;
  reg  temp0;
  reg  templ;
	reg[3:0]  state;
   reg       en_cnt;
   reg       cnt_full;
	reg[19:0] cnt;
	
always@(posedge  clk  or  negedge  rst)
if(!rst)
 begin
  temp0<=1'b0;
  templ<=1'b0;
  end
 else
   begin
	 templ<=keyin;
	 temp0<=templ;//非阻塞赋值
	 end	
	 assign nege=(!templ)&temp0;//根据前后两个状态判断是下降沿还是上升沿
    assign pose=templ&(!temp0);
	
	
  localparam
    idel     =4'b0001,
	 filter0   =4'b0010,
	 down     =4'b0100,
	 filter1   =4'b1000;    //状态机消抖的四个状态
	always@(posedge  clk or  negedge  rst)
	   begin
		 if(!rst)
		   begin
			  state<=idel;     //假如复位信号到来，所有状态初始化
				keyflag<=0;
				keystate<=1;
				en_cnt<=0;
			end
		else
		case(state)            //状态机模块
				
			idel:	   
		    	begin
			       keyflag<=0;   
					 if(nege)
					       begin
						    state<=filter0;    //当第一次检测到下降沿的时候，计时器开始20ms计时，状态进入消抖状态
							 en_cnt<=1;
				          end
						  else
						    state<=idel;
							 end
							 
		   
			filter0:
				    if(cnt_full==1)
					   begin
					   state<=down;     //计时器时间满，表明按键已经稳定，进入到下降的稳定状态
						keyflag<=1;
						keystate<=0;
						en_cnt<=0;
						end
				    else if(pose)
					     begin         //当计时器未满但检测到了上升沿，就认为进入了抖动状态，计时继续
						   state<=idel;
						   en_cnt<=0 ;
						end
						else
						  state<=filter0;
				
			down:
		      	begin
					   keyflag<=0;
						 if(pose)
						   begin
						    state<=filter1;
							 en_cnt<=1;
							end
							else 
							state<=down;
						end
			
			filter1:
					  if(cnt_full)
					     begin
						      state<=idel;
								en_cnt<=0;
								keystate<=1;
								keyflag<=1;
								end
						 else if(nege)
						     begin
								 en_cnt<=0;
								 state<=down;
								end
						else
						  state<=filter1;
		default:	
             begin
				 state<=idel;
			    keyflag<=0;
			    keystate<=1;
			    en_cnt<=0;
				 end
	  endcase	
end                    //状态机消抖模块结束，共四个状态


	 

	 
//计时器模块

always@(posedge  clk  or  negedge  rst)
      if(!rst)
            cnt<=0; //计时器自加模块
		else if(en_cnt)
		      cnt<=cnt+1'b1;
			 else
			   cnt<=20'd0;
	
always@(posedge  clk  or  negedge  rst)
  if(!rst)
     cnt_full<=1'b0;
	 else  if(cnt==999_999)//计时器判断时间到了还是没到，即cnt_full为1还是为0
	    cnt_full<=1'b1;
	else  
	   cnt_full<=1'b0;

endmodule
	   
	    
				
				
				
				
				
				
				