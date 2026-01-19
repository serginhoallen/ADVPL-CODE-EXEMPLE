#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT010GRV  บAutor  ณFabricio Cargnin    บ Data ณ  02/25/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa ap๓s a grava็ใo da tabela de pre็os de compras    บฑฑ
ฑฑบ          ณ par atualizar dados na tabela SA5                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function MT010GRV()
************************
Local cQuery
Local nOpcao:=PARAMIXB[1]
Local aCabec:=PARAMIXB[2]
Local aItens:=PARAMIXB[3]
Local nLin
Local nPosItem	:=ASCAN(aCabec,{ |x| ALLTRIM(x[2])=="AIB_ITEM" })
Local nPosCodFor:=ASCAN(aCabec,{ |x| ALLTRIM(x[2])=="AIB_ZCODFO" })
Local lAjustaTab:=.F.

If nOpcao<>3 /// Exclusใo

	lAjustaTab:=(Aviso("Atualizar tabela do fornecedor","Deseja atualizar a tabela do fornecedor na amarra็ใo produto x fornecedor com a tabela atual?",{"Sim","Nao"})==1)


	
	cQuery:=" SELECT AIA_CODFOR, AIA_LOJFOR, AIB_CODPRO, AIB_ITEM FROM "+RetSqlName("AIA")+",  "+RetSqlName("AIB")+" "
	cQuery+=" WHERE "
	cQuery+=" 	AIA_FILIAL='"+xFilial("AIA")+"' AND AIA_CODTAB='"+AIA_CODTAB+"' AND AIA_CODFOR='"+AIA_CODFOR+"' AND AIA_LOJFOR='"+AIA_LOJFOR+"' AND AIA010.D_E_L_E_T_<>'*' AND
	cQuery+=" 	AIB_FILIAL=AIA_FILIAL AND AIB_CODTAB=AIA_CODTAB AND AIB010.D_E_L_E_T_<>'*' AND
	cQuery+=" 	NOT EXISTS (SELECT A5_PRODUTO FROM  "+RetSqlName("SA5")+" WHERE A5_FILIAL='"+xFilial("SA5")+"' AND A5_PRODUTO=AIB_CODPRO AND
	cQuery+=" 	A5_FORNECE=AIA_CODFOR AND A5_LOJA=AIA_LOJFOR AND SA5010.D_E_L_E_T_<>'*' )
	
	If Select("TABCOM") <> 0
		TABCOM->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TABCOM",.T.,.F.)
	
	SB1->(DBSetOrder(1))
	SB5->(DBSetOrder(1))
	SA2->(DBSetOrder(1))
	SA2->(DBSeek(xFilial("SA2")+AIA->(AIA_CODFOR+AIA_LOJFOR)))
	SA5->(DBSetOrder(1))
	While TABCOM->(!eof())
		
		If !SA5->(DBSeek(xFilial("SA5")+TABCOM->AIA_CODFOR+TABCOM->AIA_LOJFOR+TABCOM->AIB_CODPRO)) /// Tratativa para produtos com mais de uma faixa de pre็os
			
			nLin:=ASCAN(aItens,{ |x| ALLTRIM(x[1])==TABCOM->AIB_ITEM })
			
			If nLin<>0
				
				SB1->(DBSeek(xFilial("SA2")+TABCOM->AIB_CODPRO))
				
				Reclock("SA5",.t.)
				
				SA5->A5_FILIAL	:=xFilial("SA5")
				SA5->A5_PRODUTO	:=TABCOM->AIB_CODPRO
				SA5->A5_FORNECE	:=TABCOM->AIA_CODFOR
				SA5->A5_LOJA	:=TABCOM->AIA_LOJFOR
				SA5->A5_NOMEFOR	:=SA2->A2_NOME
				SA5->A5_NOMPROD	:=SB1->B1_DESC
				SA5->A5_CODPRF	:=aItens[nLin][nPosCodFor]
				
				SA5->(MSUnlock())
				
			Endif
			
		Endif
		
		TABCOM->(DBSkip())
	End


	If lAjustaTab

			cQueryUPD:= " UPDATE "+RetSqlName("SA5")+" SET A5_CODTAB='"+AIA->AIA_CODTAB+"' WHERE  A5_FILIAL='"+xFilial("SA5")+"'  AND "
			cQueryUPD+=" 	A5_FORNECE='"+AIA->AIA_CODFOR+"' AND A5_LOJA='"+AIA->AIA_LOJFOR+"' AND D_E_L_E_T_<>'*' "
			
			nStatus := 	TCSQLExec(cQueryUPD)
			
			If (nStatus < 0)
				Aviso("Inconsist๊ncia","Erro ao ajustar tabela na SA5 " + TCSQLError(),{"Voltar"})
			    Return
			Endif
	
	Endif

	
Endif

Return




User Function REPRSA5()
***********************


cQuery:=" SELECT DISTINCT AIA_CODFOR, AIA_LOJFOR, AIB_CODPRO FROM "+RetSqlName("AIA")+",  "+RetSqlName("AIB")+" "
cQuery+=" WHERE "
cQuery+=" 	AIA_FILIAL='"+xFilial("AIA")+"' AND AIA010.D_E_L_E_T_<>'*' AND
cQuery+=" 	AIB_FILIAL=AIA_FILIAL AND AIB_CODTAB=AIA_CODTAB AND AIB010.D_E_L_E_T_<>'*' AND
cQuery+=" 	NOT EXISTS (SELECT A5_PRODUTO FROM  "+RetSqlName("SA5")+" WHERE A5_FILIAL='"+xFilial("SA5")+"' AND A5_PRODUTO=AIB_CODPRO AND
cQuery+=" 	A5_FORNECE=AIA_CODFOR AND A5_LOJA=AIA_LOJFOR AND SA5010.D_E_L_E_T_<>'*' )

If Select("TABCOM") <> 0
	TABCOM->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TABCOM",.T.,.F.)


SB1->(DBSetOrder(1))
SB5->(DBSetOrder(1))
SA2->(DBSetOrder(1))
SA2->(DBSeek(xFilial("SA2")+AIA->(AIA_CODFOR+AIA_LOJFOR)))

While TABCOM->(!eof())
	
	If !SB5->(DBSeek(xFilial("SB5")+TABCOM->AIA_CODFOR+TABCOM->AIA_LOJFOR+TABCOM->AIB_CODPRO)) /// Tratativa para produtos com mais de uma faixa de pre็os
		
			
			SB1->(DBSeek(xFilial("SA2")+TABCOM->AIB_CODPRO))
			
			Reclock("SA5",.t.)
			
			SA5->A5_FILIAL	:=xFilial("SA5")
			SA5->A5_PRODUTO	:=TABCOM->AIB_CODPRO
			SA5->A5_FORNECE	:=TABCOM->AIA_CODFOR
			SA5->A5_LOJA	:=TABCOM->AIA_LOJFOR
			SA5->A5_NOMEFOR	:=SA2->A2_NOME
			SA5->A5_NOMPROD	:=SB1->B1_DESC
			
			SA5->(MSUnlock())
			
		
	Endif
	
	TABCOM->(DBSkip())
End


Return
