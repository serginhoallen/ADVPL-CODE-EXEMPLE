#include 'protheus.ch'
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³NOVO2     ºAutor  ³Microsiga           º Data ³  01/13/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MA651FIL()
Local cRet		:= ParamIXB[ 1 ]
Local cPerg		:= 'M651FI    '
//   Alert("MA651fill ")  
//   alert(cRet)
//   alert(valtype(cRet))
//   
//   alert(mv_par01) //01                                        
//   alert(valtype(mv_par01))
//   
//   alert(mv_par02) // 02
//   alert(valtype(mv_par02))
//   
//   alert(mv_par03)         // nao existia 
//   alert(valtype(mv_par03))// nao existia 
If Pergunte(cPerg, .T.)
	/*If !Empty(MV_PAR03)  // era 03
       c_usuario:=Alltrim(UsrRetName(MV_PAR03))
		cRet += " .and. C2_UGB >= '" + MV_PAR01 + "' .and. C2_UGB <= '" + MV_PAR02 + "' .and.  Alltrim(FWLeUserlg('C2_USERLGI'))  = '" + c_usuario +"' "
    Else*/
	 	cRet += " .and. C2_UGB >= '" + MV_PAR01 + "' .and. C2_UGB <= '" + MV_PAR02 + "' "
		
	//EndIf
EndIf
//alert(cRet)
Return( cRet )

