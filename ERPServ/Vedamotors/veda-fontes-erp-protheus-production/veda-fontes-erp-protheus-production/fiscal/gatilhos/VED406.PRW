#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED406    ºAutor  ³Fabricio Cargnin    º Data ³  06/23/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilho utilizado na rotina de complemento de dados da NF  º±±
±±º          ³ na rotina MATA920 (Grid Exportação e tabela CDL)           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function VED406()
**********************
Local lRet		:=.T.
Local cQuery

Local nPosItem:=GdFieldPos("CD5_ITEM")
/*Local nPosTPIMP:=GdFieldPos("CD5_TPIMP")
Local nPosCod:=GdFieldPos("CD5_DOCIMP")
Local nPosCod:=GdFieldPos("CD5_DOC")
Local nPosCod:=GdFieldPos("CD5_SERIE")
Local nPosCod:=GdFieldPos("CD5_ESPEC")
Local nPosCod:=GdFieldPos("CD5_FORNEC")
Local nPosCod:=GdFieldPos("CD5_LOJA")
Local nPosCod:=GdFieldPos("CD5_BSPIS")
Local nPosCod:=GdFieldPos("CD5_ALPIS")
Local nPosCod:=GdFieldPos("CD5_VLPIS")
Local nPosCod:=GdFieldPos("CD5_BSPIS")
Local nPosCod:=GdFieldPos("CD5_ALCOF")
Local nPosCod:=GdFieldPos("CD5_VLCOF")
Local nPosCod:=GdFieldPos("CD5_ACDRAV")
Local nPosCod:=GdFieldPos("CD5_DTPPIS")
Local nPosCod:=GdFieldPos("CD5_DTPCOF")
Local nPosCod:=GdFieldPos("CD5_LOCAL")
Local nPosCod:=GdFieldPos("CD5_NDI")
Local nPosCod:=GdFieldPos("CD5_DTDI")
Local nPosCod:=GdFieldPos("CD5_LOCDES")
Local nPosCod:=GdFieldPos("CD5_UFDES")
Local nPosCod:=GdFieldPos("CD5_DTDES")
Local nPosCod:=GdFieldPos("CD5_CODEXP")
Local nPosCod:=GdFieldPos("CD5_NADIC")
Local nPosCod:=GdFieldPos("CD5_LOJEXP")
Local nPosCod:=GdFieldPos("CD5_LOJFAB")*/

Local i
Local aArea:=GetArea()
Local aAreaSX7:=SX7->(GetArea())
Local cRetorno:= M->CD5_UFTERC
Local j

If len(acols)==1 .and. Aviso("Preenchimento Automático","Deseja preencher automaticamente os demais itens da nota replicando as informações da 1a linha da Grid?",{"Sim","Não"})==1
	
	cQuery:= " SELECT D2_COD, D2_ITEM FROM "+RetSqlName("SD2")
	cQuery+= " WHERE D2_FILIAL='"+xFilial("SD2")+"' AND D2_DOC='"+SD2->D2_DOC+"' AND D2_SERIE='"+SD2->D2_SERIE+"' AND "
	cQuery+= " 		D_E_L_E_T_<>'*' AND D2_ITEM<>'"+aCols[1][nPosItem]+"' ORDER BY D2_ITEM "
	
	If Select("VD_SD2") <> 0
		VD_SD2->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"VD_SD2",.T.,.F.)
	
	While VD_SD2->(!Eof())
		
		aadd(aCOLS,Array(Len(aHeader)+1))
		aCols[len(aCols),nPosItem]:=VD_SD2->D2_ITEM
		//aCols[len(aCols),nPosItem]:=VD_SD2->D2_ITEM
		For i:=1 to len(aCols[1])
			If /*i<>nPosCod .and.*/i<>nPosItem   
				aCols[len(aCols)][i]:=aCols[1][i]
			Endif
		Next i
		VD_SD2->(dbSkip())
	End
ElseIf n==1 .and. len(aCols)>1 .and. Aviso("Preenchimento Automático","Deseja preencher automaticamente os demais itens da nota replicando as informações da 1a linha da Grid?",{"Sim","Não"})==1

    For j:=2 to len(aCols)
		For i:=2 to len(aCols[j])
			
			IF (aCols[1][i]<>aCols[j][i]) .and. !Empty(aCols[1][i])
				aCols[j][i]:=aCols[1][i]
			Endif
		Next i
    Next j

Endif

RestArea(aArea)
RestArea(aAreaSX7)

Return cRetorno
