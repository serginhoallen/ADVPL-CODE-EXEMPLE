#include 'rwmake.ch'

//---------------------------------------------------------------------|
//--------------------Leef - Douglas - 12/02/2022----------------------|
//----------------PE para gravar o conteúdo do campo C1_PROGRAM--------|

User Function MT120ISC()

	Local nPosProgram 	:= aScan(aHeader,{|x| Trim(x[2])=="C7_PROGRAM"}) 
 
	ACOLS[n,nPosProgram] := SC1->C1_PROGRAMA
	
Return .T.
