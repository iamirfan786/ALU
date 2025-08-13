module project(A,B,select,M,Cin,C,D);
  input [3:0] A,B;
  input [1:0] select;
  input M,Cin;
  assign Cin=M;
  output reg [3:0] C,D;
  always @(A or B  or select or M or Cin or C or D)
  case(select)
 3'b00: 
  begin
  
    C[0] = (A[0]^(B[0]^M))^Cin;
  D[0] = (A[0]&(B[0]^M))|((A[0]^(B[0]^M))&Cin);
 
   C[1] = (A[1]^(B[1]^M))^D[0];
   D[1] = (A[1]&(B[1]^M))|((A[1]^(B[1]^M))&D[0]);
 
  C[2] = (A[2]^(B[2]^M))^D[1];
   D[2] = (A[2]&(B[2]^M))|((A[2]^(B[2]^M))&D[1]);
 
   C[3] = (A[3]^(B[3]^M))^D[2];
   D[3] = (A[3]&(B[3]^M))|((A[3]^(B[3]^M))&D[2]);
   if(M==1 && D[3]==0)
       C=((!C)+1);

  end
  
3'b01:

  begin

   C[0]=!A[0];
   C[1]=!A[1];          
   C[2]=!A[2];
   C[3]=!A[3];
  
   D[0]=!B[0];
   D[1]=!B[1];
   D[2]=!B[2];
   D[3]=!B[3];

end

3'b10:

begin
  
  C[0]=(A[0]|B[0]);
  C[1]=(A[1]|B[1]);
  C[2]=(A[2]|B[2]);
  C[3]=(A[3]|B[3]);
  

end

3'b11:

  begin

   C[0]=(A[0]&B[0]);
   C[1]=(A[1]&B[1]);
   C[2]=(A[2]&B[2]);
   C[3]=(A[3]&B[3]);
  
end
endcase
endmodule

