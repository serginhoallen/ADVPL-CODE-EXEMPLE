#include 'totvs.ch'
#include 'TOPCONN.CH'
#Include 'Protheus.ch'

////////////////////////////////////////////////////////////////////
// Data: 	  20191015
// Autor:     Marchi
// Descrição: Realiza a atualização do custo Standard
////////////////////////////////////////////////////////////////////

User Function HDCSTSTD()

Local cDataFim := STOD("")
Local cDataIni := STOD("")
Local oDataFim := STOD("")
Local oDataIni := STOD("")
Local nStatus
Local lOk := .F.

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal

DEFINE MSDIALOG oDlg TITLE "Atualização de Custo Standard" FROM C(210),C(166) TO C(401),C(438) PIXEL

	// Cria Componentes Padroes do Sistema
	   //V      H
	@ C(019),C(020) Say "Data Inicial:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(019),C(091) Say "Data Final:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(030),C(020) MsGet oDataIni Var cDataIni Size C(040),C(009) COLOR CLR_BLACK Picture "99/99/9999" PIXEL OF oDlg
	@ C(030),C(091) MsGet oDataFim Var cDataFim Size C(040),C(009) COLOR CLR_BLACK Picture "99/99/9999" PIXEL OF oDlg
	@ C(067),C(031) Button "Atualizar" Size C(037),C(012) PIXEL OF oDlg Action ( lOk := .T., oDlg:End())
	@ C(067),C(072) Button "Cancelar" Size C(037),C(012) PIXEL OF oDlg Action ( lOk := .F. , oDlg:End() )

	// Cria ExecBlocks dos Componentes Padroes do Sistema

ACTIVATE MSDIALOG oDlg CENTERED 

If empty(cDataIni) .OR. empty(cDataFim)
	MsgAlert("Deve ser informado intervalo de datas!")
	Return
EndIf

If lOk
   
If MsgYesNo("Deseja realmente atualizar o custo standard?", "Atenção")

	//Salva o valor atual do B1_CUSTD no campo B1_HCUSTD2 para manter histórico
	nStatus := TcSqlExec("UPDATE "+RetSqlName("SB1")+;
						   " SET B1_HCUSTD2 = B1_CUSTD "+;
						 " WHERE D_E_L_E_T_ = '' "+;
					     "   AND B1_TIPO IN ('MP','BN','EM','ME') "+;
					     "   AND LEN(B1_COD) < 6 ")
					     
	If (nStatus < 0)
	    Alert("Falha na Execução! O processo será abortado!")
		conout("TCSQLError() = " + TCSQLError())
		Return
    EndIf				     
			  		  
	//Atualiza o custo standard
	nStatus := TcSqlExec("UPDATE "+RetSqlName("SB1")+;
			  "   SET B1_CUSTD = ISNULL((( "+;
			  "                               SELECT ROUND((SUM(D1_TOTAL) - ((9.25)/100 * SUM(D1_TOTAL)) - SUM(D1_VALICM)) / SUM(D1_QUANT),4) CUSTO_LIQ_UNIT "+;
			  "                                 FROM "+RetSqlName("SD1")+ " SD1 "+;
			  "								   WHERE SD1.D_E_L_E_T_ = '' "+;
			  "									 AND D1_COD = B1_COD "+;
			  "									 AND D1_QUANT <> 0 "+;
			  "									 AND D1_DTDIGIT BETWEEN "+DTOS(cDataIni)+" AND "+DTOS(cDataFim)+;
			  "									 AND D1_TES IN (SELECT F4_CODIGO "+;
			  "													  FROM "+RetSqlName("SF4")+" SF4 "+;
			  "													 WHERE SF4.D_E_L_E_T_ = '' "+;
			  "													   AND F4_DUPLIC = 'S' "+;
			  "													   AND F4_ESTOQUE = 'S' "+") " +") " +") "+" ,B1_CUSTD "+") "+;
			  " WHERE D_E_L_E_T_ = '' "+;
			  "   AND B1_TIPO IN ('MP','BN','EM','ME') "+;
			  "	  AND B1_COD NOT IN ('18022','18023','18024','14116') "+;     
			  "	  AND LEN(B1_COD) < 6 " )
			  
	If (nStatus < 0)
	    Alert("Falha na Execução!  O processo será abortado!")
		conout("TCSQLError() = " + TCSQLError())
		Return
    EndIf	
			 
	Else	
		Return
	EndIf
	
	MsgInfo("Registros Atualizados!", "Atualização Concluída")
			  			  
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

