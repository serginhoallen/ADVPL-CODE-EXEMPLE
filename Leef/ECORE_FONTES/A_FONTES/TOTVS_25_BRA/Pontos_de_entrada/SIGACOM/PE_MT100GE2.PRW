#Include 'Totvs.ch'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
#INCLUDE "PROTHEUS.CH"

user function mt100ge2()
	local aColSE2   := paramIxb[1]
	local nOpc      := paramIxb[2]
	local aHeadSE2  := paramIxb[3]
	Local nCODBAR   := aScan(aHeadSE2,{|x| AllTrim(x[2])=="E2_CBARRAS"})
	//local nX        := paramIxb[4]
	//local aParcelas := paramIxb[5]
	// Executa a gravação.  (assis 17/12/21 - Chamado 55415)
	if  (SF1->(FieldPos("F1_EXPCOD")) > 0) .and. (SE2->(FieldPos("E2_EXPCOD")) > 0)
		SE2->E2_EXPCOD :=SF1->F1_EXPCOD
	endif
	// Alert("Passando coim o nOPcv = "+ cvaltochar(nOPC))
	// Alert("REcno da Se2 -> " + cvaltochar(SE2->(Recno())))
	// Alert("nCodBar(Posicao no acols de duplicata) "+cvaltochar(nCODBAR))
	If nOpc == 1 //.. inclusao
		if nCODBAR >0
			cConteudo := alltrim(aColSE2[nCODBAR])
			cLinDig := ''
			cCobBar := ''
			If len(cConteudo) == 44
				cLinDig := FinCbLd(cConteudo)
				cCobBar := cConteudo
			elseif (len(cConteudo) == 47) .or. (len(cConteudo) == 48)
				cLinDig := cConteudo
				cCobBar := FinLdCb(cConteudo)
			endif
			//		Alert("Conteudo da barra " + CVALTOCHAR( cConteudo ))
			//		Alert("PRE Gravação " + CRLF +;
				//		"Linha Digitavel (cLinDig) " + CVALTOCHAR( cLinDig ) + CRLF +;
				//		"C.Barras Padrao  (cCobBar) " + CVALTOCHAR( cCobBar ) )
			SE2->E2_CBARRAS := cCobBar
			SE2->E2_CODBAR  := cCobBar
			SE2->E2_LINDIG  := cLinDig
			//		Alert("Pos Gravação " + CRLF +;
				//		"Linha Digitavel (SE2->E2_LINDIG) " + CVALTOCHAR( SE2->E2_LINDIG ) + CRLF +;
				//		"C.Barras Padrao  (SE2->E2_CODBAR) " + CVALTOCHAR( SE2->E2_CODBAR ) + CRLF +;
				//		"C.Barras  Custom  (SE2->E2_CBARRAS) " + CVALTOCHAR( SE2->E2_CBARRAS ) 	)
		endif
		//	Alert("Conteudo da barra " + CVALTOCHAR( cConteudo ))
	endif

return(nil)


// NAO USAR, ELE ABRE EM TODA SAIDA DE GET
// User Function MTCOLSE2()
// 	// O ponto de entrada MTCOLSE2 tem como objetivo manipular os dados do aCols de títulos a pagar (SE2) antes da gravação do documento de entrada e do título financeiro.
// 	// Obs: Ponto de entrada também é executado na visualização do documento de entrada.
// 	Local aColsE2 := PARAMIXB[1] //aCols de duplicatas
// 	Local nOpc    := PARAMIXB[2] //0-Tela de visualização / 1-Inclusão ou Classificação
// 	//Validações do cliente
// 	Local nCODBAR := 0
// 	Local n := 1
// //	local aLstFnc := {}
// //	Do While !Empty( ProcName( n ) )
// //		AADD(aLstFnc, ProcName( n++ ) )
// //	EndDo
// 	if nOpc  == 1
// 		// nCODBAR   := aScan(aColsE2,{|x| AllTrim(x[2])=="E2_CBARRAS"})
// 		// if !( (nCODBAR == 4) .and. (nCODBAR ==  0) )
// 		// 	aCdBrCl  := aColsE2[nCODBAR]
// 		// 	ASize(aColsE2,len(aColsE2)+1)
// 		// 	AIns(aColsE2,4 )
// 		// 	aColsE2[4]:=aCdBrCl
// 		// endif
// 	endif
// Return aColsE2


// Customizações desejadas para adição do campo no grid de informações
User Function MT103SE2
	//Local aHead:= PARAMIXB[1]
	//Local lVisual:= PARAMIXB[2]
	Local aRet:= {}
	Local nI := 0
	Local aCampos := {"E2_CBARRAS"}
	Local aAreaSE2 := getarea()
	dbSelectArea("SX3")
	dbSetOrder(2)		// X3_CAMPO
	For nI := 1 to Len(aCampos)
		If SX3->(dbSeek(aCampos[nI],.F.))
			AADD(aRet,{ TRIM(X3Titulo()),SX3->X3_CAMPO, SX3->X3_PICTURE,SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL, "",SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,;
				SX3->X3_CBOX, SX3->X3_RELACAO, ".T." })
		endif
	next
	restarea(aAreaSE2)
Return (aRet)



User function MT100TOK
	Local lRet:=.t.
	Local lCmpExp:=.T.
	private  LEEF001:=""
	private  LEEF002:=""
	private  LEEF003:=''
	private  LEEF004:=""
	private  LEEF005:=""
	private  LEEF006:=""
	private  LEEF007:=""
	private  LEEF008:=""
	LINGUA()

	// Gatilho para preencher o campo D1_EC05DB quando o D1_EC10D é preenchido Ch 63913 - Sérgio
	// assis comentou o a linha abaixo em 06/02/24 
	// if(EMPTY(M->D1_EC10D),.T.,!EMPTY(M->D1_EC05DB))

	// Testa se existe os campos customizados para o Cod,. de Identificação do Financeiro.  55415
	if  (SF1->(FieldPos("F1_EXPCOD")) > 0) .and. (SE2->(FieldPos("E2_EXPCOD")) > 0)
		If ExistBlock("MT103DCF") .And. Type("aDanfeComp") == "A"
			if LEN(aDanfeComp)=0
				lCmpExp:=.f.
			else
				nPOSECOD := aScan(aDanfeComp,{|x| alltrim(x[1]) == "F1_EXPCOD"})
				if nPOSECOD > 0
					if empty(aDanfeComp[nPOSECOD,2])
						lCmpExp:=.f.
					endif
				endif
			endif
			if !(lCmpExp)
				if !(FWIsInCallStack("U_P3gaJ5on") )
					if !isblind()
						Alert(LEEF006 + CRLF + LEEF007)
						lRet:= MSGBOX(LEEF005,LEEF004,"YESNO")
					endif
				endif
			endif
			lMt100Tok:=.F.
		endif
	endif
	// Cod. Ident. Financeiro   55415
return(lRet)

User Function MT103DCF
	Local lInclui := PARAMIXB[1]
	Local lAltera := PARAMIXB[2]
	//	Local lVisual := PARAMIXB[3]
	Local aCamposPar := PARAMIXB[4]
	Local cCodigo := ''
	private  LEEF001:=""
	private  LEEF002:=""
	private  LEEF003:=''
	private  LEEF004:=""
	private  LEEF005:=""
	private  LEEF006:=""
	private  LEEF007:=""
	private  LEEF008:=""
	LINGUA()
	if (lInclui .or. lAltera)
		if  (SF1->(FieldPos("F1_EXPCOD")) > 0) .and. (SE2->(FieldPos("E2_EXPCOD")) > 0)
			nPOSECOD := aScan(aCamposPar,{|x| alltrim(x[1]) == "F1_EXPCOD"})
			cCodigo:=iif(nPOSECOD=0,CRIAVAR("F1_EXPCOD"),aCamposPar[nPOSECOD,2])
			cCodigo:=doTela(cCodigo)
			if nPOSECOD>0
				aCamposPar[nPOSECOD,2]:=cCodigo
			else
				aadd(aCamposPar,{"F1_EXPCOD",cCodigo})
			endif
		endif
	endif
Return aCamposPar

static Function doTela(cExpCod)
	PRIVATE oFont:= TFont():New("Arial",,14,.T.)
	PRIVATE oSay
	private  LEEF001:=""
	private  LEEF002:=""
	private  LEEF003:=''
	private  LEEF004:=""
	private  LEEF005:=""
	private  LEEF006:=""
	private  LEEF007:=""
	private  LEEF008:=""
	LINGUA()
	if !((SF1->(FieldPos("F1_EXPCOD")) > 0) .and. (SE2->(FieldPos("E2_EXPCOD")) > 0))
		if !isblind()
			Alert("F1_EXPCOD/E2_EXPCOD "+LEEF008)
		endif
		Return(cExpCod)
	endif
	Default cExpCod := iif( (SF1->(FieldPos("F1_EXPCOD")) > 0) .and. (SE2->(FieldPos("E2_EXPCOD")) > 0),CRIAVAR("F1_EXPCOD"),'')
	if !Isblind()
		DEFINE MSDIALOG oDlg FROM 0,0 TO 80,350 PIXEL TITLE LEEF002
		oSay := TSay():New( 10, 05, {|| LEEF001 },oDlg,, oFont,,,, .T., CLR_BLACK,CLR_WHITE )
		oSay:lTransparent:= .F.
		@ 10,60 MSGET oData VAR cExpCod PICTURE "@X" WHEN .T. SIZE 55, 10 OF oDlg PIXEL HASBUTTON
		oBtn2 := TButton():New( 22,05,LEEF003,oDlg,{||oDlg:End()},037,012,,,,.T.,,"",,,,.F. )
		ACTIVATE MSDIALOG oDlg CENTERED
	endif
return(cExpCod)

STATIC FUNCTION LINGUA()
	if __LANGUAGE=='ENGLISH'
		LEEF001:="Financial code"
		LEEF002:="Enter the Financial code"
		LEEF003:='Close'
		LEEF004:="Attention"
		LEEF005:="Do you want to save the invoice anyway?"
		LEEF006="Custom field Finance Code not entered"
		LEEF007:="Check the DANFE Information Tab and click on the 'More info' button"
		LEEF008:="Not Exist"

	else
		if __LANGUAGE=='PORTUGUESE'
			LEEF001:="Código Financeiro"
			LEEF002:="Digite o Códgio do Financeiro"
			LEEF003:='Fechar'
			LEEF004:="Atenção"
			LEEF005:="Deseja Salvar a nota fiscal assim mesmo ?"
			LEEF006:="Campo Customizado 'Cod. do Financeiro' não foi digitado."
			LEEF007:="Verificar a Aba Informações da DANFE e clique no Botão 'Mais inf'"
			LEEF008:="Não Existe na Empresa e Filial"
		else
			LEEF001:="Código de Finanzas"
			LEEF002:="Ingrese el código de Finanzas"
			LEEF003:='Cerrar
			LEEF004:="Atención"
			LEEF005:="¿Quieres guardar la factura de todos modos?"
			LEEF006:="No se ingresó el campo personalizado 'Codigo de Finanzas'"
			LEEF007:="Consulte la pestaña de información de DANFE y haga clic en el botón 'Más información'"
			LEEF008:="No Tiene"
		endif
	endif
return




//********************************************




// User Function MT103CLAS()
// 
// 	Local aColsDup := Paramixb[1]
// 	Local cNat := Paramixb[2]
// 
// // Customizações diversas
// 
// Return
