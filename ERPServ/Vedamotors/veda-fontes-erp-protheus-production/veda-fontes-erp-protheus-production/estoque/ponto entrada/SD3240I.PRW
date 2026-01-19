//#INCLUDE "rwmake.ch"
//#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |SD3240I   º Autor ³ Carlos Eduardo     º Data ³  27/064/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada na inclusão de movimento interno          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function SD3240I()  
/*	//// Desabilitado e substituido pelo PE MT241SD3 (Após Transação)
	_nRecSD4 := SD4->(RecNo())
	_aArea := GetArea()

	_cTM := SD3->D3_TM
	_cAtuEmp := Posicione("SF5", 1, xFilial("SF5")+_cTM, "F5_ATUEMP")
	_cCod := SD3->D3_COD
	_cOP := SD3->D3_OP
	_nQuant := SD3->D3_QUANT
	
	If _cAtuEmp == "S" .And. !Empty(_cOP) .And. _cTM >= "500" .and. .F.
		
		dbSelectArea("SD4")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(xFilial("SD4")+_cCod+_cOP)
			
			// Faz ajuste de empenho da OP para zerar os empenhos. 
			// Ver PE MA380BUT que trata a variavel private de zerar empenhos
			If SD4->D4_QUANT > 0
				aVetor := {}
				
				lMsErroAuto := .F.			
				aVetor:={ {"D4_OP",_cOP,NIL},; 
								 {"D4_COD",_cCod,NIL},;
								 {"D4_LOCAL",SD4->D4_LOCAL,NIL},;
								 {"D4_QUANT",SD4->D4_QUANT,NIL}}
				MSExecAuto({|x,y| mata380(x,y)},aVetor,4) //Alteração
				
				If lMsErroAuto
					MostraErro()
				Endif
			EndIf
				
		EndIf		
	EndIf
	
	SD4->(dbGoTo(_nRecSD4))
	_aArea := GetArea()
*/	
Return 
/*/