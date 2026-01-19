#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.CH"
#Include 'Totvs.ch'
//Posicoes Array dos Pedidos de Venda (aPedVenda)

User Function CT105LOK()
Local lret:=.T.           
Local cTexto:=""
If Select("TMP") > 0  
	If !empty(TMP->CT2_EC10C)
		If Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_MSBLQL")=='1'
			cTexto+="Linha "+TMP->CT2_LINHA+": Account "+TMP->CT2_EC10C+" bloqueada"+Chr(13)+Chr(10)
		End
	End
	If !empty(TMP->CT2_EC10D)
		If Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_MSBLQL")=='1'
			cTexto+="Linha "+TMP->CT2_LINHA+": Account "+TMP->CT2_EC10D+" bloqueada"
		end
	End
	If !empty(cTexto)
		MsgInfo(cTexto,"Atenção....")
		lret:=.f.
	End
END

RETURN lret