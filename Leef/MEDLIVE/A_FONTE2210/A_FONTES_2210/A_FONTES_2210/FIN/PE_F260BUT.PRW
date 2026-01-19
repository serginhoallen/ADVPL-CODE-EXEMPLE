//---------------------------------------------------------------------------|
//|----------------Leef - Douglas - 18/11/2022 CH61802-----------------------|
//|--------PE_F260BUT - cria botÃ£o no aÃ§Ãµes relacionadas do FINA260 ------/

#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"                                         //  FONTE COM CALCVALS - 10/07/20
#INCLUDE "FWMVCDEF.CH"

User Function F260BUT()
	local aTeste := PARAMIXB
	aAdd(aTeste,{'Alteraracao Forn.','U_ALTFOR',0,5 })
Return aTeste


//---------------------------------------------------------------------------|
//----------------Leef - Douglas - 18/11/2022 CH61802------------------------|
//-------ALTFOR.PRW - FunÃ§Ã£o chamada no PE_F260BUT-------------------------|
//-----------Abre tela para alterar dados do registro selecionado------------|
//-----------------------Tabela FIg para conciliaÃ§Ã£o-----------------------|

User Function ALTFOR()
	Local lRet	    := .T.
	Local cTitTela  := "Alteracao de dados do Fornecedor"
	Private aHeader := {}
	Private aFig    := {}
	Private cFor    := FIG->FIG_FORNEC
	Private cNfor   := FIG->FIG_NOMFOR
	Private cLjfor  := FIG->FIG_LOJA
	Private cCnpj   := FIG->FIG_CNPJ
	Private cTit    := FIG->FIG_TITULO
	Private cVenc   := FIG->FIG_VENCTO
	Private cNewfor := space(6)
	Private cNnfor  := space(20)
	Private cNljfor := space(2)
	Private cNcnpj  := space(14)





	DEFINE MSDIALOG oDlgConf TITLE cTitTela FROM 001,001 TO 271,500 PIXEL

	//@ 034,010 SAY "Tí­tulo" SIZE 050,010 PIXEL OF oDlgConf
	//@ 047,010 SAY cTit SIZE 050,010 PICTURE "@!"  PIXEL OF oDlgConf
	//@ 065,010 SAY "Vencimento" SIZE 050,010 PIXEL OF oDlgConf
	//@ 078,010 SAY cVenc SIZE 050,010 PICTURE "@D 99/99/9999"  PIXEL OF oDlgConf

	@ 005,060 SAY "Fornecedor" SIZE 050,010 PIXEL OF oDlgConf
	@ 005,110 SAY cFor SIZE 050,010 PICTURE "@!"  PIXEL OF oDlgConf
	@ 018,060 SAY "Novo Fornecedor" SIZE 050,010 PIXEL OF oDlgConf
	@ 018,110 MSGET o_Dado	VAR cNewfor 	SIZE 040,8 PICTURE "@!" WHEN .T. PIXEL OF oDlgConf

	@ 031,060 SAY "Nome" SIZE 050,010    PIXEL OF oDlgConf
	@ 031,110 SAY cNfor SIZE 150,010  PICTURE "@!"  PIXEL OF oDlgConf
	@ 044,060 SAY "Novo Nome" SIZE 050,010 PIXEL OF oDlgConf
	@ 044,110 MSGET o_Dado1	VAR cNnfor 	SIZE 120,8 PICTURE "@!" WHEN .T. PIXEL OF oDlgConf

	@ 057,060 SAY "Loja" SIZE 050,010    PIXEL OF oDlgConf
	@ 057,110 SAY cLjfor SIZE 050,010  PICTURE "@!"  PIXEL OF oDlgConf
	@ 070,060 SAY "Nova Loja" SIZE 050,010 PIXEL OF oDlgConf
	@ 070,110 MSGET o_Dado2	VAR cNljfor 	SIZE 040,8 PICTURE "@!" WHEN .T. PIXEL OF oDlgConf

	@ 083,060 SAY "CNPJ" SIZE 050,010    PIXEL OF oDlgConf
	@ 083,110 SAY cCnpj SIZE 050,010  PICTURE "@!"  PIXEL OF oDlgConf
	@ 096,060 SAY "Novo CNPJ" SIZE 050,010 PIXEL OF oDlgConf
	@ 096,110 MSGET o_Dado3	VAR cNcnpj 	SIZE 050,10 PICTURE "@!" WHEN .T. PIXEL OF oDlgConf

	@ 115,080 Button "&Atualizar !"	Size 030,012 PIXEL OF oDlgConf Action(iIf(A101ALT(cFor,cLjfor,cTit,cVenc,cNewfor,cNnfor,cNljfor,cNcnpj),(lRet:=.T.),Nil),oDlgConf:End())
	@ 115,135 Button "&Sair" 		Size 030,012 PIXEL OF oDlgConf Action(oDlgConf:End())

	ACTIVATE MSDIALOG oDlgConf CENTERED

Return(lRet)

Static Function A101ALT(cFor,cLjfor,cTit,cVenc,cNewfor,cNnfor,cNljfor,cNcnpj)

	DEFAULT cNewfor := ""
	DEFAULT cNnfor  := ""
	DEFAULT cNljfor := ""
	DEFAULT cNcnpj  := ""
	Local lRet	    := .T.
	Local aFig      := GetArea()
	Local cFig      := GetNextAlias()


	If ApMsgYesNo("Deseja confirmar a alteração dos dados do fornecedor para conciliação?","ATENÇÃO - ")

		cQuery:=" SELECT FIG_FORNEC, FIG_NOMFOR, FIG_LOJA, FIG_CNPJ, FIG_DTCONC, R_E_C_N_O_ RECNO "
		cQuery+=" FROM "+retsqlname("FIG")+" FIG "
		cQuery+=" WHERE FIG_FORNEC = '"+cFor+"' AND FIG_LOJA = '"+cLjfor+"' AND FIG_CNPJ = '"+cCnpj+"' AND FIG_DTCONC = ''"

		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cFig,.F.,.T.)
		(cFig)->(dbgotop())
		do while !((cFig)->(EOF()))

			DbSelectArea("FIG")
			FIG->(DBGOTO((cFig)->RECNO))
			RecLock("FIG",.f.)
			If alltrim(cNewfor) <> ""
				FIG->FIG_FORNEC := cNewfor
			ENDIF
			If alltrim(cNnfor) <> ""
				FIG->FIG_NOMFOR   := cNnfor
			ENDIF
			If alltrim(cNljfor) <> ""
				FIG->FIG_LOJA := cNljfor
			ENDIF
			If alltrim(cNewfor) <> ""
				FIG->FIG_CNPJ := cNcnpj
			ENDIF
			msunlock()
			(cFig)->(DbSkip())
		Enddo
		(cFig)->(dbclosearea())
		Alert("Parametro Alterado com sucesso","Alteração")
        
		
	Else
		lRet	:= .F.
	Endif

RestArea(aFig)
oDlgConf:refresh()
Return (lRet)
