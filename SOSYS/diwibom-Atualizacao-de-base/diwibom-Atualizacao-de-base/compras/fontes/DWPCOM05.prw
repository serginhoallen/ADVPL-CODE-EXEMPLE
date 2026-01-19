#include 'protheus.ch'
#include 'parmtype.ch'
#include 'rwmake.ch'
#include 'totvs.ch'

User Function DWPCOM05()
	// Variaveis Locais da Funcao
	Local lISS		:= GetMV("MV_RNDISS")
	Local lCofins	:= GetMV("MV_RNDCOF")
	Local lPIS		:= GetMV("MV_RNDPIS")
	Local lCSLL		:= GetMV("MV_RNDCSL")
	Local lINSS		:= GetMV("MV_RNDINS")
	Local lIRRF		:= GetMV("MV_RNDIRF")
	Local _cUser	:= UPPER(ALLTRIM(Substr(cUsername,1,15)))
	
	If !_cUser $ Alltrim(GetMV("DW_ALTIMP")) 
		MsgAlert("Usuário sem permissão para alterar parâmetros de impostos","Permissão")
		Return
	Endif
	
	Private aComboBx1	:= {IIF(lISS,"Arredonda","Trunca")   ,IIF(!lISS,"Arredonda","Trunca")}
	Private aComboBx2	:= {IIF(lCofins,"Arredonda","Trunca"),IIF(!lCofins,"Arredonda","Trunca")}
	Private aComboBx3	:= {IIF(lPIS,"Arredonda","Trunca")   ,IIF(!lPIS,"Arredonda","Trunca")}
	Private aComboBx4	:= {IIF(lCSLL,"Arredonda","Trunca")  ,IIF(!lCSLL,"Arredonda","Trunca")}
	Private aComboBx5	:= {IIF(lINSS,"Arredonda","Trunca")  ,IIF(!lINSS,"Arredonda","Trunca")}
	Private aComboBx6	:= {IIF(lIRRF,"Arredonda","Trunca")  ,IIF(!lIRRF,"Arredonda","Trunca")}
	Private cComboBx1
	Private cComboBx2
	Private cComboBx3
	Private cComboBx4
	Private cComboBx5
	Private cComboBx6

	// Variaveis Private da Funcao
	Private oDlg				// Dialog Principal
	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.                        
	Private INCLUI := .F.                        
	Private ALTERA := .F.                        
	Private DELETA := .F.                        

	DEFINE MSDIALOG oDlg TITLE "Novo Formulário" FROM C(317),C(329) TO C(613),C(615) PIXEL

	// Cria Componentes Padroes do Sistema
	@ C(004),C(019) Say "Tela para definição de arredondamento/truncamento de impostos" Size C(113),C(015) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(024),C(047) ComboBox cComboBx1 Items aComboBx1 Size C(072),C(010) PIXEL OF oDlg
	@ C(026),C(026) Say "ISS" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(039),C(047) ComboBox cComboBx2 Items aComboBx2 Size C(072),C(010) PIXEL OF oDlg
	@ C(040),C(026) Say "Cofins" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(055),C(047) ComboBox cComboBx3 Items aComboBx3 Size C(072),C(010) PIXEL OF oDlg
	@ C(057),C(026) Say "PIS" Size C(012),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(071),C(047) ComboBox cComboBx4 Items aComboBx4 Size C(072),C(010) PIXEL OF oDlg
	@ C(073),C(026) Say "CSLL" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(087),C(047) ComboBox cComboBx5 Items aComboBx5 Size C(072),C(010) PIXEL OF oDlg
	@ C(088),C(026) Say "INSS" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(104),C(047) ComboBox cComboBx6 Items aComboBx6 Size C(072),C(010) PIXEL OF oDlg
	@ C(104),C(026) Say "IRRF" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(124),C(044) Button "Cancelar" Size C(033),C(012) PIXEL OF oDlg ACTION(oDlg:End())
	@ C(124),C(084) Button "Gravar" Size C(034),C(012) PIXEL OF oDlg ACTION(Grava())

	// Cria ExecBlocks dos Componentes Padroes do Sistema

	ACTIVATE MSDIALOG oDlg CENTERED 

Return

Static Function Grava()

	If MsgYesNo("Deseja gravar os parâmetros?","Confirma")
		//PutMV("MV_PCNFE",.f.)
		PutMV("MV_RNDISS", IIF(cComboBx1=="Arredonda",.T.,.F.))
		PutMV("MV_RNDCOF", IIF(cComboBx2=="Arredonda",.T.,.F.))
		PutMV("MV_RNDPIS", IIF(cComboBx3=="Arredonda",.T.,.F.))
		PutMV("MV_RNDCSL", IIF(cComboBx4=="Arredonda",.T.,.F.))
		PutMV("MV_RNDINS", IIF(cComboBx5=="Arredonda",.T.,.F.))
		PutMV("MV_RNDIRF", IIF(cComboBx6=="Arredonda",.T.,.F.))
		
		MsgInfo("Parâmetros alterados com sucesso","Aviso")
				
		oDlg:End()
	EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
