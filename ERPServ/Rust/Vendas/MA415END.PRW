#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA415END º Autor ³Cesar Chena         º Data ³ 19/02/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para tratamento do campo Status nas       º±±
±±º          ³ Propostas/Orcamentos de Venda.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 Rust / Resinar                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MA415END

Local _aArea    := GetArea()
Local _aAreaSCJ := SCJ->(GetArea())
Local _aAreaSCK := SCK->(GetArea())
Local _Confirm   := ParamIXB[1]
Local _Rotina    := ParamIXB[2]

//msgstop(SCJ->CJ_STATUS)

//msgstop(_aRotina)

If _Rotina == 1    // inclusao

	If Reclock("SCJ",.f.)
		SCJ->CJ_STATUS := "D"
		If SCJ->CJ_STATUS == "R"
			SCJ->CJ_ENVIADA := "N"
    	Endif        
	    If SCJ->CJ_DUPLIC == "S"
			SCJ->CJ_STATUS := "E"
	    Endif
		If SCJ->CJ_ENVIADA == "S"
			SCJ->CJ_STATUS := "A"
    	Endif        
		MsUnlock()    
    Endif
    
/*
    If _Confirm == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza numero da ultima proposta se nao confirmada a inclusao  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		UltOrc   := GetMv("MV_ULTPROP")
		_UltOrc  := Substr(UltOrc,2,4)
		_Prox    := Val(_UltOrc)-1
		_ProxOrc := Substr(UltOrc,1,1)+StrZero(_Prox,4)+"A"
		PutMv("MV_ULTPROP",_ProxOrc)    
    Endif
*/

ElseIf _Rotina == 2    // alteracao

	If Reclock("SCJ",.f.)
		If SCJ->CJ_ENVIADA == "S"
			SCJ->CJ_STATUS := "A"
		Else
			SCJ->CJ_STATUS := "D"
		Endif
	   	If SCJ->CJ_DUPLIC == "S"
			SCJ->CJ_STATUS := "E"	    
		Endif
		MsUnlock()	
    Endif                

Endif

SCJ->(RestArea(_aAreaSCJ))
SCK->(RestArea(_aAreaSCK))
RestArea(_aArea)
                                    
//msgstop(SCJ->CJ_STATUS)

Return(.t.)
