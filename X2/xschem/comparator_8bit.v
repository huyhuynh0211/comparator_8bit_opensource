// sch_path: /home/huyhuynh/Documents/nam3ky1/VLSIdesign/project/X/xschem/comparator_8bit.sch
module comparator_8bit
(
  output wire GT,
  output wire EQ,
  output wire LT,
  inout wire VDD,
  inout wire GND,
  input wire [7:0] A,
  input wire [7:0] B
);
wire net10 ;
wire net11 ;
wire net12 ;
wire net13 ;
wire net14 ;
wire net15 ;
wire net16 ;
wire net17 ;
wire net18 ;
wire net19 ;
wire net20 ;
wire net21 ;
wire net22 ;
wire l7 ;
wire net1 ;
wire net2 ;
wire net3 ;
wire net4 ;
wire net5 ;
wire net6 ;
wire net7 ;
wire net8 ;
wire net9 ;

sky130_fd_sc_hd__inv_1
x26 ( 
 .A( A[7] ),
 .Y( net2 )
);


sky130_fd_sc_hd__inv_1
x19 ( 
 .A( B[6] ),
 .Y( net1 )
);


sky130_fd_sc_hd__inv_1
x20 ( 
 .A( B[5] ),
 .Y( net3 )
);


sky130_fd_sc_hd__inv_1
x21 ( 
 .A( B[4] ),
 .Y( net21 )
);


sky130_fd_sc_hd__inv_1
x22 ( 
 .A( B[3] ),
 .Y( net4 )
);


sky130_fd_sc_hd__inv_1
x23 ( 
 .A( B[2] ),
 .Y( net5 )
);


sky130_fd_sc_hd__inv_1
x24 ( 
 .A( B[1] ),
 .Y( net6 )
);


sky130_fd_sc_hd__inv_1
x25 ( 
 .A( B[0] ),
 .Y( net7 )
);


sky130_fd_sc_hd__a22oi_1
x1 ( 
 .A1( net2 ),
 .A2( B[7] ),
 .B1( A[6] ),
 .B2( net1 ),
 .Y( net8 )
);


sky130_fd_sc_hd__o22ai_1
x2 ( 
 .A1( A[6] ),
 .A2( net1 ),
 .B1( A[5] ),
 .B2( net3 ),
 .Y( net22 )
);


sky130_fd_sc_hd__a22oi_1
x3 ( 
 .A1( net3 ),
 .A2( A[5] ),
 .B1( A[4] ),
 .B2( net21 ),
 .Y( net9 )
);


sky130_fd_sc_hd__o22ai_1
x4 ( 
 .A1( net21 ),
 .A2( A[4] ),
 .B1( A[3] ),
 .B2( net4 ),
 .Y( net10 )
);


sky130_fd_sc_hd__a22oi_1
x5 ( 
 .A1( net4 ),
 .A2( A[3] ),
 .B1( A[2] ),
 .B2( net5 ),
 .Y( net13 )
);


sky130_fd_sc_hd__o22ai_1
x6 ( 
 .A1( A[2] ),
 .A2( net5 ),
 .B1( A[1] ),
 .B2( net6 ),
 .Y( net11 )
);


sky130_fd_sc_hd__a22oi_1
x7 ( 
 .A1( net6 ),
 .A2( A[1] ),
 .B1( A[0] ),
 .B2( net7 ),
 .Y( net12 )
);


sky130_fd_sc_hd__o22ai_1
x8 ( 
 .A1( net7 ),
 .A2( A[0] ),
 .B1( B[7] ),
 .B2( net2 ),
 .Y( net14 )
);


sky130_fd_sc_hd__o21ai_1
x9 ( 
 .A1( net9 ),
 .A2( net22 ),
 .B1( net8 ),
 .Y( net16 )
);


sky130_fd_sc_hd__nor2_1
x10 ( 
 .A( net10 ),
 .B( net22 ),
 .Y( net15 )
);


sky130_fd_sc_hd__o21ai_1
x11 ( 
 .A1( net12 ),
 .A2( net11 ),
 .B1( net13 ),
 .Y( net17 )
);


sky130_fd_sc_hd__nor2_1
x12 ( 
 .A( net11 ),
 .B( net14 ),
 .Y( net18 )
);


sky130_fd_sc_hd__nor2_1
x27 ( 
 .A( B[7] ),
 .B( net2 ),
 .Y( l7 )
);


sky130_fd_sc_hd__nand2_1
x28 ( 
 .A( net15 ),
 .B( net18 ),
 .Y( net20 )
);


sky130_fd_sc_hd__a21oi_1
x13 ( 
 .A1( net17 ),
 .A2( net15 ),
 .B1( net16 ),
 .Y( net19 )
);


sky130_fd_sc_hd__nor2_1
x29 ( 
 .A( l7 ),
 .B( net19 ),
 .Y( GT )
);


sky130_fd_sc_hd__nor3_1
x30 ( 
 .A( net16 ),
 .B( net17 ),
 .C( net20 ),
 .Y( EQ )
);


sky130_fd_sc_hd__a21o_1
x31 ( 
 .A1( net19 ),
 .A2( net20 ),
 .B1( l7 ),
 .X( LT )
);

endmodule
