#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณu_CodigoLP  บAutor  ณDiego Bueno       บ Data ณ  04/02/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtem o codigo do LP para ser utilizado nos historicos.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGACTB                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CodigoLP() 

if( Type("cPadrao") <> 'C' )
	cPadrao := ''
endif
   
If cPadrao == 'C03' .And. IIF(POSICIONE("SRJ",1,xFilial("SRJ")+SRA->RA_CODFUNC,"RJ_FUNCAO")="0161",SRZ->RZ_VAL,0) > 0
	cPadrao+='|03'                                                                                                                                                                        
ElseIf cPadrao == 'B21' .And. IIF(POSICIONE("SRA",1,xFilial("SRA")+SRZ->RZ_MAT,"RA_CATFUNC")=="A",SRZ->RZ_VAL,0) > 0
	cPadrao+='|02'                                                                                                                                                                        
ElseIf cPadrao == 'B01' .And. IIF(POSICIONE("SRA",1,xFilial("SRA")+SRZ->RZ_MAT,"RA_CATFUNC")= "P",SRZ->RZ_VAL,0) > 0
	cPadrao+='|02'                                                                                                                                                                        
ElseIf cPadrao == 'C03' .And. IIF(POSICIONE("SRA",1,xFilial("SRA")+SRZ->RZ_MAT,"RA_CATFUNC")= "P",SRZ->RZ_VAL,0) > 0
	cPadrao+='|02'                                                                                                                                                                        
ElseIf cPadrao == 'A36' .And. IIF(POSICIONE("SRA",1,xFilial("SRA")+SRZ->RZ_MAT,"RA_CATFUNC")= "P",SRZ->RZ_VAL,0) > 0
	cPadrao+='|02'                                                                                                                                                                        
ElseIf cPadrao >= 'A  ' .And. IIF(SRZ->RZ_VAL<0,SRZ->RZ_VAL*(-1),0) > 0
	cPadrao+='|02'                                                                                                                                                                        
ElseIf cPadrao >= 'A  ' .And. SRZ->RZ_VAL > 0
	cPadrao+='|01'                                                	
EndIf

Return(cPadrao) // A variavel cPadrao existe apenas em tempo de execucao, impedindo na digitacao de formulas para o historico.