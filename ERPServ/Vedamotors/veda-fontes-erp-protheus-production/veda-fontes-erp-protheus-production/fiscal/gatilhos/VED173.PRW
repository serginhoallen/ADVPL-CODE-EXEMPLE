#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED173    ºAutor  ³Fabricio Cargnin    º Data ³  06/23/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilho utilizado na rotina de complemento de dados da NF  º±±
±±º          ³ na rotina MATA920 (Grid Exportação e tabela CDL)           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function VED173()
**********************
Local lRet		:=.T.
Local cQuery
Local nPosCod	:=GdFieldPos("CDL_PRODNF")
Local nPosItem	:=GdFieldPos("CDL_ITEMNF")
Local i
Local aArea:=GetArea()
Local aAreaSX7:=SX7->(GetArea())
Local cRetorno:= M->CDL_LOCDES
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
		aCols[len(aCols),nPosCod]:=VD_SD2->D2_COD
		aCols[len(aCols),nPosItem]:=VD_SD2->D2_ITEM
		For i:=1 to len(aCols[1])
			If i<>nPosCod .and.i<>nPosItem   
				aCols[len(aCols)][i]:=aCols[1][i]
			Endif
		Next i
		VD_SD2->(dbSkip())
	End
ElseIf n==1 .and. len(aCols)>1 .and. Aviso("Preenchimento Automático","Deseja preencher automaticamente os demais itens da nota replicando as informações da 1a linha da Grid?",{"Sim","Não"})==1

    For j:=2 to len(aCols)
		For i:=1 to len(aCols[j])
			//If Empty(aCols[j][i]).and. !Empty(aCols[1][i])
			IF (aCols[1][i]<>aCols[j][i]) .and. !Empty(aCols[1][i])
				aCols[j][i]:=aCols[1][i]
			Endif
		Next i
    Next j

Endif

RestArea(aArea)
RestArea(aAreaSX7)

Return cRetorno
