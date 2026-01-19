#Include "PROTHEUS.CH"  


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSC1tela  ¦ Autor ¦ Eduardo Sousa    ¦ Data ¦ 2019/07/11   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Tela de aprovacao de solicitacao de compras				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fSC1tela
	local aArea := getArea()
	//Declaracao de variaveis
	Local oGet1
	Local cGet1 := ""
	Local oGet2
	Local cGet2 := ""
	Local oGet3
	Local cGet3 := ""
	Local oGet4
	Local cGet4 := ""
	Local oGet5
	Local cGet5 := ""
	Local oGroup1
	Local oSay1
	Local oSay2
	Local oSay3
	Local oSay4
	Local oSay5
	Local oSay6

	Local gwCodAp := ""
	Local gwNomeAp := ""

	Local gwBox := ""
	Local cCampo := "C1_XSTAP"

	Static oDlg

	if Empty(SC1->C1_XSTAP)
		MsgInfo("A Solicitacao de Compras nao possui aprovacao","Nao possui aprovacao(fSC1tela)")
		restArea(aArea)
		return
	endif


	//Atribuir valores para as variaveis
	//Solicitacao
	cGet1 := SC1->C1_NUM
	//Aprovador

	DbSelectArea("SAK")
	SAK->(DbSetOrder(1))//AK_FILIAL, AK_COD, R_E_C_N_O_, D_E_L_E_T_
	SAK->(DbGoTop())


	gwAprov := SC1->C1_XAPSC
	if SAK->(DbSeek(xFilial("SAK")+ gwAprov))
		gwCodAp := SAK->AK_USER
		gwNomeAp := UsrRetName(gwCodAp) 
	endif

	cGet2 := gwNomeAp
	//Data
	cGet3 := SC1->C1_XDTAPV 
	//Hora
	cGet4 := SC1->C1_XHRAPV 
	//Status da SC - 0=Aprovado;1=Em Aprovacao;2=Rejeitado                                                                                           
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))//

	If SX3->(dbSeek( cCampo ))
		gwcBox := SX3->X3_CBOX
		gwaBox := StrTokArr( SX3->X3_CBOX, ";")
		gwStatus := Val(SC1->C1_XSTAP)
		cGet5 := RIGHT(gwaBox[gwStatus+1],len(gwaBox[gwStatus+1])- AT("=",gwaBox[gwStatus+1]))
	endif

	DEFINE MSDIALOG oDlg TITLE "Log Aprovacao" FROM 000, 000  TO 250, 500 COLORS 0, 16777215 PIXEL

	//@ -001, 000 GROUP oGroup1 TO 124, 250 PROMPT "Log Aprovacao" OF oDlg COLOR 0, 16777215 PIXEL
	@ 025, 025 SAY oSay1 PROMPT "Solicitacao" SIZE 030, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 025, 057 MSGET oGet1 VAR cGet1 SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 025, 132 SAY oSay2 PROMPT "Aprovador" SIZE 030, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 025, 165 MSGET oGet2 VAR cGet2 SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 050, 025 SAY oSay3 PROMPT "Data" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 050, 057 MSGET oGet3 VAR cGet3 SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 050, 132 SAY oSay4 PROMPT "Hora" SIZE 030, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 050, 165 MSGET oGet4 VAR cGet4 SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 075, 025 SAY oSay6 PROMPT "Status" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 075, 057 MSGET oGet5 VAR cGet5 SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 100, 100 BUTTON oButton1 PROMPT "Fechar" SIZE 037, 012 OF oDlg ACTION oDlg:end() PIXEL

	ACTIVATE MSDIALOG oDlg CENTERED

	restArea(aArea)
return