#include 'totvs.ch'
#include 'TOPCONN.CH'
#Include 'Protheus.ch'

User Function CM010MNU()

  Local ExpA1 := PARAMIXB[1]//Validações do usuário Return ExpA1

  aadd(ExpA1,{"Atual. Custo" ,"U_HDATUCUS()" , 0 , 1,0, .F.})

  //aAdd(aRotina ,{"Reimpressão Etiq.","U_FB104EST()"	, 0 , 1,0,.F.} )

Return ExpA1

User Function HDATUCUS()

Local cFornFin	 := "ZZZZZZZZ"
Local cFornIni	 := Space(25)
Local cLojaFin	 := "ZZZZ"
Local cLojaIni	 := Space(25)
Local oFornFin
Local oFornIni
Local oLojaFin
Local oLojaIni
Local lOk := .F.

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario

Private cCRLF       := CHR(13) + CHR(10)

DEFINE MSDIALOG oDlg TITLE "Atualização de Custo Standard" FROM C(210),C(166) TO C(401),C(438) PIXEL

	// Cria Componentes Padroes do Sistema
	@ C(009),C(020) Say "Fornecedor De:" Size C(050),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(009),C(091) Say "Loja De:" Size C(030),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(020),C(020) MsGet oFornIni Var cFornIni Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(020),C(091) MsGet oLojaIni Var cLojaIni Size C(017),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(040),C(020) Say "Fornecedor Até:" Size C(054),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(040),C(091) Say "Loja Até:" Size C(043),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(050),C(020) MsGet oFornFin Var cFornFin Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(050),C(091) MsGet oLojaFin Var cLojaFin Size C(019),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(067),C(026) Button "OK" Size C(037),C(012) PIXEL OF oDlg Action ( lOk := .T. , oDlg:End() )
	@ C(067),C(067) Button "Cancelar" Size C(037),C(012) PIXEL OF oDlg Action ( lOk := .F. , oDlg:End() )

	// Cria ExecBlocks dos Componentes Padroes do Sistema

ACTIVATE MSDIALOG oDlg CENTERED 

If lOk

	cAliasTmp := GetNextAlias()
				
	cQuery := " SELECT * " + cCRLF 
	cQuery += " FROM " + RetSQLName("AIB") + " AIB " + cCRLF
	cQuery += " WHERE AIB.D_E_L_E_T_ = '' " + cCRLF
	cQuery += "   AND AIB_CODFOR BETWEEN '"+ cFornIni +"' AND '"+ cFornFin +"' "  + cCRLF
    cQuery += "   AND AIB_LOJFOR BETWEEN '"+ cLojaIni +"' AND '"+ cLojaFin +"' " + cCRLF	
	cQuery += "   AND AIB_HATCUS = '1' " + cCRLF
	cQuery += "   AND AIB_HCUSTD > 0 "
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )	
	dbSelectArea(cAliasTmp)
		
	Do While !(cAliasTmp)->(EOF())

		dbSelectArea("SB1")	
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1") + (cAliasTmp)->AIB_CODPRO))
		
		If FOUND() 
	 		RecLock("SB1",.F.)
			SB1->B1_HCUSTD2	 := SB1->B1_CUSTD
			SB1->B1_CUSTD    := (cAliasTmp)->AIB_HCUSTD					
			MSUNLOCK()		
		EndIf 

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
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)                                                                
