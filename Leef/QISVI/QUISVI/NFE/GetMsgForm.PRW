#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

User Function GetMsgForm(xDoc, xSerie)
Local aRetu := {}
Local cQry := ""  
Local cFLote := ""
Local cFLDesc := ""
Local cAux := ""

IIF( Select('TMP_SD2')  !=0, TMP_SD2->(DbCLoseArea()  ), )

cQry := "SELECT D2_COD FROM "+RetSqlName("SD2")+" "
cQry += "WHERE D2_FILIAL = '"+xFilial("SD2")+"' "
cQry += "AND D2_DOC = '"+xDoc+"' " 
cQry += "AND D2_SERIE = '"+xSerie+"' " 
cQry += "AND D_E_L_E_T_ = '' "
                   
DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),"TMP_SD2" ,.T. , .F. ) 

TMP_SD2->(DBGOTOP())
DO WHILE TMP_SD2->(!EOF())

cFLote := POSICIONE("SB1",1,xFilial("SB1")+TMP_SD2->D2_COD,"B1_FORMLOTE")	
	If !Empty(cFLote)
		cFLDesc := Strtran(Posicione("SM4",1,xFilial("SM4")+cFLote,"M4_FORMULA"),'"',"")
		cAux := "Formula Produto/Lote:" + ALLTRIM(TMP_SD2->D2_COD) +" - "+ ALLTRIM(cFLDesc)
		Aadd(aRetu,{cAux})
	EndIf	

TMP_SD2->(DBSKIP())
ENDDO
TMP_SD2->(DBCLOSEAREA())

Return(aRetu)
