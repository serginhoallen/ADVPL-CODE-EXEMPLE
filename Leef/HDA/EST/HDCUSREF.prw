#include 'totvs.ch'
#include 'TOPCONN.CH'
#Include 'Protheus.ch'

User Function HDCUSREF()

// Variaveis Locais da Funcao
Local cProdIni	 := Space(25)
Local cProdFin	 := "ZZZZZZZZZZZZZZZ"
Local cRefIni	 := Space(25)
Local cRefFin	 := "ZZZZZZZZZZZZZZZ"
Local lOk        := .F.

Local ocProdFin
Local ocProdIni
Local ocRefFin
Local ocRefIni

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario

Private cCRLF       := CHR(13) + CHR(10)


DEFINE MSDIALOG oDlg TITLE "Atualiza Custo pelo Produto Referencial" FROM C(178),C(181) TO C(379),C(705) PIXEL

	// Cria Componentes Padroes do Sistema
	@ C(010),C(019) Say "Produto De:" Size C(033),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(010),C(139) Say "Produto Até:" Size C(033),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(020),C(019) MsGet ocProdIni Var cProdIni F3 "SB1" Size C(100),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg	
	@ C(020),C(139) MsGet ocProdFin Var cProdFin F3 "SB1" Size C(100),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(040),C(019) Say "Referência De:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(040),C(139) Say "Referência Até:" Size C(038),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(050),C(019) MsGet ocRefIni Var cRefIni F3 "SB1" Size C(100),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(050),C(139) MsGet ocRefFin Var cRefFin F3 "SB1" Size C(100),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(075),C(078) Button "Confirmar" Size C(050),C(012) PIXEL OF oDlg Action ( lOk := .T. , oDlg:End() )
	@ C(075),C(132) Button "Cancelar" Size C(050),C(012) PIXEL OF oDlg Action ( lOk := .F. , oDlg:End() )


	// Cria ExecBlocks dos Componentes Padroes do Sistema
ACTIVATE MSDIALOG oDlg CENTERED

If lOk

	cAliasTmp := GetNextAlias()
				
	cQuery := " SELECT REF.B1_CUSTD CUSTO_REF, SB1.* " + cCRLF 
	cQuery += " FROM " + RetSQLName("SB1") + " SB1 " + cCRLF
	cQuery += " INNER JOIN " + RetSQLName("SB1") + " REF ON SB1.B1_HCODREF = REF.B1_COD AND REF.D_E_L_E_T_ = '' " + cCRLF
	cQuery += " WHERE SB1.D_E_L_E_T_ = '' " + cCRLF
	cQuery += "   AND SB1.B1_COD BETWEEN '"+ cProdIni +"' AND '"+ cProdFin +"' "  + cCRLF
    cQuery += "   AND SB1.B1_HCODREF BETWEEN '"+ cRefIni +"' AND '"+ cRefFin +"' " + cCRLF
    cQuery += "   AND SB1.B1_TIPO = 'PA' " + cCRLF
	cQuery += "   AND SB1.B1_CUSTD > 0 "
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )	
	dbSelectArea(cAliasTmp)
		
	Do While !(cAliasTmp)->(EOF())

		cAliasTmp2 := GetNextAlias()
				
		cQuery := " SELECT * " + cCRLF 
		cQuery += " FROM " + RetSQLName("SG1") + " SG1 " + cCRLF
		cQuery += " WHERE SG1.D_E_L_E_T_ = '' " + cCRLF
		cQuery += "   AND SG1.G1_COD = '" + (cAliasTmp)->B1_COD + "'"
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp2, .F., .T. )	
		dbSelectArea(cAliasTmp2)
		
		If !eof((cAliasTmp2)) 
			(cAliasTMP2)->(DbCloseArea())
		Else
	
			(cAliasTMP2)->(DbCloseArea())
			
			dbSelectArea("SB1")	
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1") + (cAliasTmp)->B1_COD))
			
			If FOUND() 
		 		RecLock("SB1",.F.)
				SB1->B1_HCUSTD2	 := SB1->B1_CUSTD
				SB1->B1_CUSTD    := (cAliasTmp)->CUSTO_REF					
				MSUNLOCK()		
			EndIf 
		EndIf
		
		dbSelectArea(cAliasTmp)
		(cAliasTMP)->(dbSkip())
		
    EndDo

    (cAliasTMP)->(DbCloseArea())
  
EndIf

Return(.T.)


Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)