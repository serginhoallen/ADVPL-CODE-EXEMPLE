#Include 'Protheus.ch'   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT100GE2  ºAutor  ³ Experfite          º Data ³  07/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. para gravar informacoes complementares no titulo      º±±
±±º          ³ a pagar                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT100GE2()
	//-- desabilitado pois o controle do titulos a pagar é realizado por filial.

	Local 	cCusto   	:= 	''
	Local 	cItemCta 	:= 	''
	Local 	cClVl    	:= 	''
	Local 	aArea    	:= 	GetArea()
	Local 	aAreaSD1 	:= 	SD1->(GetArea())
	Local 	aAreaSDE 	:= 	SDE->(GetArea())
	Local 	nOpc     	:= 	PARAMIXB[2]
	Local	cZZ_ESPTEL	:=	SuperGetMV("ZZ_ESPTEL",,"NFSC|NTSC|NTST")	

	SD1->(dbSetOrder(1))
	SDE->(dbSetOrder(1))
	If SD1->(dbSeek(xFilial('SD1')+SE2->(E2_NUM+E2_PREFIXO+E2_FORNECE+E2_LOJA)))
		If SD1->D1_RATEIO == '1' //-- Tem Rateio
			cCusto   := Posicione('SDE',1,xFilial('SDE')+SE2->(E2_NUM+E2_PREFIXO+E2_FORNECE+E2_LOJA),'DE_CC')
			cItemCta := SDE->DE_ITEMCTA
			cClVl    := SDE->DE_CLVL
		Else
			cCusto   := SD1->D1_CC
			cItemCta := SD1->D1_ITEMCTA
			cClVl    := SD1->D1_CLVL
		EndIf	
		RecLock('SE2',.F.)
		SE2->E2_CCC   := cCusto
		SE2->E2_ITEMC := cItemCta
		SE2->E2_CLVLCR:= cClVl
		If nOpc == 1 //.. inclusao 
			SE2->E2_ZZCHAMA := _cChamado
		EndIf	
		MsUnLock()	
	EndIf

	If AllTrim(SF1->F1_ESPECIE) $ cZZ_ESPTEL 
		If MsgYesNo("Esta é uma Nota Fiscal de Telecom, você deseja que ela seja faturada para outra Operadora/Fornecedor?")
			fFatTelecom()
		EndIf
	EndIf
	RestArea(aAreaSDE)
	RestArea(aAreaSD1)
	RestArea(aArea)
Return

static function fFatTelecom() 
	Local 	oGet1	
	Local 	oGet2
	Local 	oGet3	
	Local 	oSay1
	Local 	oSay2
	Local 	oSay3
	Local	nOpcA		:=	0
	Local 	aArray		:=	{}
	Local	aTit 		:=	{}
	Local	cAliasQ		:=	GetNextAlias()
	Local	dDtBaseBkp	:=	dDatabase
	Local	cDtVenc		:=	""

	Private lMsErroAuto := .F.
	Private	cCodFor 	:= 	CriaVar("E2_FORNECE",.F.)
	Private	cLojFor 	:= 	CriaVar("E2_LOJA",.F.)
	Private	cNomFor 	:= 	CriaVar("A2_NOME",.F.)

	Static oDlg

	DEFINE MSDIALOG oDlg TITLE "Selecione o Fornecedor que será Faturado" FROM 000, 000  TO 150, 500 COLORS 0, 16777215 PIXEL

	@ 021, 116 SAY oSay2 PROMPT "Loja" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 021, 004 SAY oSay1 PROMPT "Fornecedor" SIZE 036, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 041, 004 SAY oSay3 PROMPT "Razão Social" SIZE 041, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 018, 041 MSGET oGet1 VAR cCodFor SIZE 060, 010 OF oDlg COLORS 0, 16777215 ON CHANGE (TrazDesc(), oGet3:Refresh()) Valid (TrazDesc(), oGet3:Refresh()) F3 "SA2" PIXEL
	@ 018, 144 MSGET oGet2 VAR cLojFor SIZE 060, 010 OF oDlg COLORS 0, 16777215 ON CHANGE (TrazDesc(), oGet3:Refresh()) Valid (TrazDesc(), oGet3:Refresh()) PIXEL
	@ 039, 051 MSGET oGet3 VAR cNomFor SIZE 192, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||If(fVldTel(), (nOpcA:=1, oDlg:End()), nOpcA:=0)},{||oDlg:End()},,{})

	If nOpcA == 1
		BeginSQL Alias cAliasQ
		SELECT 
			E2_PREFIXO,
			E2_NUM,
			E2_PARCELA,
			E2_TIPO,	
			E2_VENCREA,
			E2_FORNECE,
			E2_LOJA, 
			E2_NATUREZ
		FROM 
			%TABLE:SE2% AS SE2
		WHERE
			SE2.%NOTDEL% AND
			E2_FILIAL = %EXP:SF1->F1_FILIAL% AND
			E2_PREFIXO = %EXP:SF1->F1_SERIE% AND 
			E2_NUM = %EXP:SF1->F1_DOC% AND 
			E2_FORNECE = %EXP:SF1->F1_FORNECE% AND 
			E2_LOJA = %EXP:SF1->F1_LOJA% AND 
			E2_TIPO = 'NF'
		ORDER BY
			E2_PARCELA
		EndSQL

		cDtVenc := (cAliasQ)->E2_VENCREA	
		dDataBase := StoD(cDtVenc)

		aTit := {{;						
					(cAliasQ)->E2_PREFIXO,;	//[13,1] 	Prefixo
					(cAliasQ)->E2_NUM,;		//[13,2]	Número
					(cAliasQ)->E2_PARCELA,;	//[13,3]	Parcela
					(cAliasQ)->E2_TIPO,;	//[13,4]	Tipo
					.F. }}					//[13,5]	Título localizado na geração de fatura (lógico). Iniciar com falso	

		aArray := {	(cAliasQ)->E2_PREFIXO,; //[01]	Prefixo
					"FT",; 					//[02]	Tipo
					(cAliasQ)->E2_NUM,; 	//[03]	Numero da Fatura (se o numero estiver em branco obtêm pelo FINA290)
					(cAliasQ)->E2_NATUREZ,;	//[04]	Natureza
					CtoD("01/01/2001"),; 	//[05]	Data de
					CtoD("31/12/2050"),; 	//[06]	Data até
					(cAliasQ)->E2_FORNECE,;	//[07]	Fornecedor
					(cAliasQ)->E2_LOJA,; 	//[08]	Loja
					cCodFor,;				//[09]	Fornecedor para geração
					cLojFor,;				//[10]	Loja do fornecedor para geração
					".01",; 				//[11]	Condição de pagto /* a vista */
					01,;					//[12]	Moeda
					aTit,;					//[13]	array com os títulos da fatura
					0,;						//[14]	Valor de decréscimo
					0}						//[15]	Valor de acréscimo

		(cAliasQ)->(dbCloseArea())

		MsExecAuto( { |x,y| FINA290(x,y)},3,aArray,) //3=SELECIONAR  4=CANCELAR		

		dDatabase := dDtBaseBkp	

		If lMsErroAuto
			Alert("Houve um erro na geração da Fatura, verifique o erro e corrija para as próximas. Você pode excluir a NF e lançar novamente ou fazer a fatura manualmente.")
			MostraErro()
		Else
			Aviso("Fatura Telecom","Fatura gerada com sucesso!",{"OK"})
		Endif	
	EndIf
Return

static function TrazDesc()
	If !Empty(cCodFor) .and. !Empty(cLojFor)
		SA2->(DbSetOrder(1))
		If SA2->(DBSeek(xFilial("SA2")+cCodFor+cLojFor))
			cNomFor := SA2->A2_NOME
		EndIf
	EndIf			
return(.T.)

static function fVldTel()
	Local	lRet		:=	.T.

	If Empty(cNomFor) .and. (!Empty(cCodFor) .or. !Empty(cLojFor))
		Alert("Informe um Fornecedor válido")
		lRet := .F.
	EndIf
return(lRet)


