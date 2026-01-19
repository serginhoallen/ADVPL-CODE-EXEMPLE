#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT650OPPV ºAutor  ³Fabricio Cargnin    º Data ³  09/15/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE após geracao de OP por vendas para complemento de campos º±±
±±º          ³específicos do cliente.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function MT650OPPV()
*************************
Local aOPs:=Paramixb
Local i
Local cNumOP
Local aSave:=SaveArea1({"SC2","SC5","SA1"})
Local aAlias:=GetArea()

If Funname()=="VED170" .and.len(aOPs[2])>0
	
	SC2->(DBSetOrder(1))
	SC5->(DBSetOrder(1))
	SA1->(DBSetOrder(1))
	
	Pergunte("MT650OPP",.F.)
	
	For i:=1 to len(aOPs[2])
		
		SC5->(DBSeek(xFilial("SC5")+oProd:aCols[1][gdFieldPos("C6_NUM" , oProd:aHeader)]))
		SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
		
		SC2->(DBSeek(xFilial("SC2")+aOPs[2][i][1]+aOPs[2][i][2]))
	
		While SC2->(C2_FILIAL+C2_NUM+C2_ITEM)==xFilial("SC2")+aOPs[2][i][1]+aOPs[2][i][2]
			
			If(aScan(aVD171OPS, {|x| AllTrim(Upper(x)) == AllTrim(SC2->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN))}))=0
				aadd(aVD171OPS,SC2->(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN))	//// Variável utilizada para impressão das OPs geradas no programa VED170
			Endif	
			
			Reclock("SC2",.F.)
			SC2->C2_CLIENT2	:=SA1->A1_COD
			SC2->C2_NOMCLI	:=SA1->A1_NOME
			SC2->C2_PEDV2	:=SC5->C5_NUM
			If SC2->C2_SEQUEN>'001'
				SC2->C2_DTPRO:=mv_par02
			Else
				SC2->C2_DTPRO:=mv_par01
			Endif
			
			SC2->(MSUnlock())
			SC2->(DBSkip())

		End
	Next i
	
	Pergunte("MTA651",.F.)

Endif

RestArea1(aSave)
RestArea(aAlias)

Return


