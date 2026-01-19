#Include "Protheus.ch"
#Include "Rwmake.ch"
// usar no valid iif(FindFunction("U_ShwMnd"),U_ShwMnd(),.T.)
User Function ShwMnd()
	Local nE1_TxMoeda := nTxMoeda
	Local cE1_PRE:=SE1->E1_PREFIXO
	Local cE1_NUM:=SE1->E1_NUM
	Local cE1_PAR:=SE1->E1_PARCELA
	Local cE1_CLI:=SE1->E1_CLIENTE
	Local cA1_NOM:=POSICIONE("SA1",1,XFILIAL("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,"A1_NOME")
	Local cE1_EMI:=SE1->E1_EMISSAO
	Local cE1_VEN:=SE1->E1_VENCREA
	Local nE1_MOE:=SE1->E1_MOEDA
	Local cMsg1:=''
	Local cMsg2:=''
	Local cTitj:='' 
	Local cCBut:=''
	
	if IsInCallStack("FINA070")
		If __LANGUAGE=='PORTUGUESE'
			cMsg1:= "Saindo com Taxa Contratada: "
			cMsg2:= "Confirma o Ajuste da Taxa ?"
			cTitj:= 'Taxa Contratada'
			cCBut:= 'Fechar'
		elseif __LANGUAGE=='SPANISH'
			cMsg1:= "Salindo con Tasa Contratada: "
			cMsg2:= "¿Confirma el ajuste de la tarifa?"
			cTitj:= 'Tasa Contratada'
			cCBut:= 'Cerrar'
		else
			cMsg1:='Leaving with Contracted Rate'
			cMsg2:='Confirm the Rate Adjustment?'
			cTitj:='Contracted Rate'
			cCBut:= 'Close'
		endif
		if cEmpAnt == '03' .AND. cPaisLoc == "MEX"
			DEFINE MSDIALOG oDlg FROM 0,0 TO 195,650 PIXEL TITLE cTitj
			@ 02,005 say TitSX3('E1_PREFIXO') SIZE 120, 07 OF oDlg PIXEL
			@ 02,040 say " : "+ cE1_PRE SIZE 120, 07 OF oDlg PIXEL
			@ 12,005 say TitSX3('E1_NUM') SIZE 120, 07 OF oDlg PIXEL
			@ 12,040 say " : "+ cE1_NUM SIZE 120, 07 OF oDlg PIXEL
			@ 22,005 say TitSX3('E1_PARCELA') SIZE 120, 07 OF oDlg PIXEL
			@ 22,040 say " : "+ cE1_PAR SIZE 120, 07 OF oDlg PIXEL
			@ 32,005 say TitSX3('A1_NOME') SIZE 120, 07 OF oDlg PIXEL
			@ 32,040 say " : "+ cE1_CLI+ '-' +cA1_NOM SIZE 180, 07 OF oDlg PIXEL
			@ 42,005 say TitSX3('E1_EMISSAO') SIZE 120, 07 OF oDlg PIXEL
			@ 42,040 say " : "+ dtoc(cE1_EMI) SIZE 120, 07 OF oDlg PIXEL
			@ 52,005 say TitSX3('E1_VENCREA') SIZE 120, 07 OF oDlg PIXEL
			@ 52,040 say " : "+ dtoc(cE1_VEN) SIZE 120, 07 OF oDlg PIXEL
			@ 62,005 say TitSX3('E1_MOEDA') SIZE 120, 07 OF oDlg PIXEL
			@ 62,040 say " : "+ cValtoChar(nE1_MOE)+ ' ' + GetNMoeda(nE1_MOE) SIZE 120, 07 OF oDlg PIXEL

			@ 72,005 SAY cTitj+" : " SIZE 53, 07 OF oDlg PIXEL
			@ 72,065 MSGET oTxMoeda VAR nE1_TxMoeda  SIZE 65, 08 OF oDlg PIXEL HASBUTTON Picture PesqPict( "SM2","M2_MOEDA"+AllTrim(Str(SE1->E1_MOEDA)))
			oBtn2 := TButton():New( 82,05,cCBut,oDlg,{||oDlg:End()},037,012,,,,.T.,,"",,,,.F. )
			ACTIVATE MSDIALOG oDlg CENTERED
			if MSGYESNO(cMsg1 + transform(nE1_TxMoeda,'@E 999,999.9999')+ CRLF + cMsg2 )
				nTxMoeda := nE1_TxMoeda
				RecLock("SE1",.F.)
				SE1->E1_TXMOEDA := nTxMoeda
				MSUNLOCK()
			endif
		endif
	endif
Return(.t.)


Static Function TitSX3(cCampo)
	Local bTitulo := 'No Head Field'
	SX3->(dbSetOrder(2))
	if SX3->( DbSeek( cCampo ) )
		bTitulo:=X3Titulo()
	endif
	bTitulo:=alltrim(bTitulo)
Return(bTitulo)

static Function GetNMoeda(nE1_MOE)
Local cVarMoe := ''
Local cNomMoe := ''
cVarMoe := "MV_MOEDA"+alltrim(cVAltoChar(nE1_MOE))
cNomMoe := AllTrim( SuperGetMv(cVarMoe,.F.,"Falta Parametro "+cVarMoe ) )
if alltrim(cNomMoe) = ''
	 cNomMoe := "Sem Descricao no Parametro " + cVarMoe
endif
return(cNomMoe)
