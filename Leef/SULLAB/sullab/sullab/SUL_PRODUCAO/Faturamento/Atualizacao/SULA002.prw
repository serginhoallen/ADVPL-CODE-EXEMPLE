#Include 'Protheus.ch'
#include 'rwmake.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} SULA002
Lê arquivo de retorno do cliente, para gerar pedido de venda.
Chamada da função.
@type function
@author Mauro Silva
@since 14/05/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
                                                   	
User Function SULA002()

	Local nOpc			:= 0
	
	Private _cCond		:= Space(3)
	Private _oCond
	Private _cNatur		:= Space(10)
	Private _oNatur
	Private aTFrete		:= {"C=CIF","F=FOB","T=Por conta terceiros","S=Sem frete"}
	Private cTFrete
	Private _cDtEntr	:= Date()
	Private _oDtEntr
	Private cTOper		:= Space(2)
	Private oTOper
	Private aFile		:= {}
		Private _cPath		:= ""
	Private _oPath
	Private _oDlg
	
	Private aAutoAux	:= {}
	Private aCabec		:= {}
	Private aItens		:= {}
	Private cCodTab		:= ""
	Private cCondPag	:= ""
	Private lMSErroAuto	:= .F.
	Private cItemSeq	:= Replicate( "0" , GetSx3Cache( "C6_ITEM" , "X3_TAMANHO" ) )
	
	Public lAutoPV := .T.
	
	DEFINE MSDIALOG _oDlg TITLE "Gera Pedido de Venda" FROM C(187),C(410) TO C(604),C(906) PIXEL
	
	@ C(025),C(025) Say "Cond.Pagto:" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(022),C(065) MsGet _oCond Var _cCond F3("SE4") Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
	
	@ C(040),C(025) Say "Natureza:" Size C(025),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(037),C(065) MsGet _oNatur Var _cNatur F3("SED") Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
	
	@ C(055),C(025) Say "Tipo Frete:" Size C(027),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(052),C(065) ComboBox cTFrete Items aTFrete Size C(072),C(010) PIXEL OF _oDlg
	
	@ C(070),C(025) Say "Data Entrega:"	 Size C(035),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(067),C(065) MsGet _oDtEntr Var _cDtEntr Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
	
	@ C(085),C(025) Say "Tipo Oper.:" Size C(028),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(082),C(065) MsGet oTOper Var cTOper F3("DJ") Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg

	@ C(125),C(025) Say "Selecione o arquivo a ser importado, para a geração do pedido de venda." Size C(176),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(142),C(182) Button "Arquivo:" Size C(037),C(012) ACTION(SOLA002A()) PIXEL OF _oDlg
	@ C(145),C(025) MsGet _oPath Var _cPath Size C(150),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
	
	@ C(175),C(040) Button "Confirma" Size C(037),C(012) ACTION(nOpc := 1, _oDlg:End() ) PIXEL OF _oDlg
	@ C(175),C(165) Button "Cancela" Size C(037),C(012) ACTION(nOpc := 0, _oDlg:End() ) PIXEL OF _oDlg

	ACTIVATE MSDIALOG _oDlg CENTERED

	If nOpc == 1 .And. !Empty(Alltrim(_cPath))
		aFile := FileToArr( @_cPath )
		Processa( {|| SOLA002B() }," Processando..","Aguarde....." )		
	Else
		Alert("Abortado pelo usuário.")
	EndIf

Return()

/*/{Protheus.doc} SOLA002A
Selecão de arquivo e gravação do caminho em variável.
Chamada da função.
@type function
@author Mauro Silva
@since 14/05/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function SOLA002A()

	_cPath :=	cGetFile("CSV | *.csv" , "Excel (CSV)", NIL, NIL, .F., GETF_LOCALHARD, .F.)
	DlgRefresh(_oDlg)

Return()

/*/{Protheus.doc} SOLA002B
Recebe array com produtos, para gerar pedido
com os que possuírem quantidade informada.
@type function
@author Mauro Silva
@since 14/05/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function SOLA002B()

	Local aCli			:= {}
	Local aRet 			:= {}
	Local nCont			:= 0
	Local nCont1		:= 0
	Local cAco			:= ""
	Local lRet			:= .F.
	Local lPed			:= .F.
	Local _cTes			:= ""
	
	aCli := SEPARA(aFile[1], ';', .T.)

	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+StrTran(aCli[1],CHR(160),""))
	
		// Monta o pedido de venda.
		aCabec := {	;
			{"C5_TIPO"		,"N"				,Nil},;
			{"C5_CLIENTE"	,SA1->A1_COD		,Nil},;
			{"C5_LOJACLI"	,SA1->A1_LOJA		,Nil},;
			{"C5_CONDPAG"	,_cCond				,Nil},; 
			{"C5_NATUREZ"	,_cNatur			,Nil},;
			{"C5_TABELA"	,SA1->A1_TABELA		,Nil},;
			{"C5_TPFRETE"	,cTFrete			,Nil};
			}
	
		For nCont :=  3 to Len(aFile)
			If nCont >= 3
				// Separa os itens da linha.
				aRet := SEPARA(aFile[nCont], ';', .T.)
								
				// Confirma se algum produto tem quantiade.
				If Val(aRet[3]) > 0
					lPed := .T.
					cItemSeq :=	Soma1( cItemSeq )
					//MaTesInt ( nEntSaicTpOpercClieForcLoja [ cTipoCF ]cProduto [ cCampo ]cTipoCli ) --> cTesRet
					_cTes		:= MaTesInt(2, cTOper, SA1->A1_COD, SA1->A1_LOJA, "C", aRet[1], NIL)
					aAutoAux	:=	{;
						{"C6_ITEM"		,cItemSeq						,Nil},;
						{"C6_PRODUTO"	,StrTran(aRet[1],CHR(160),"")	,Nil},;
						{"C6_QTDVEN"	,Val(aRet[3])					,Nil},;
						{"C6_OPER"		,cTOper							,Nil},;
						{"C6_TES"		,_cTes			   				,Nil},;
						{"C6_ENTREG"	,_cDtEntr		   				,Nil}}
					
					aAdd( aItens, aAutoAux )
				EndIf
		
			EndIf
		Next nCont
		
		If lPed
			Begin Transaction
		
				MSExecAuto(	{	|	x,y,z	|	Mata410(x,y,z)	},	aCabec,	aItens,	3	)
		
				If lMSErroAuto
					Alert(MostraErro())
				Else

					cMsgInfo := ""        
				 	cMsgInfo += "[SUCESSO]" + CRLF
				 	cMsgInfo += "Pedido " + Alltrim(SC5->C5_NUM) + " gerado para o cliente: "+ Alltrim(SA1->A1_NOME) +"."
									
					MSGINFO(cMsgInfo)
					
				EndIf
			End Transaction
		Else
			Alert("Não foi gerado pedido, pois não há produto com quantidade informada!")
		EndIf
	
	EndIf
	SA1->(DbCloseArea())


Return()



/*/{Protheus.doc} C
Montagem de tela.
@type function
@author Mauro Silva
@since 17/05/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function C(nTam)
	Local nHRes	:=	oMainWnd:nClientWidth
	If nHRes == 640
		nTam *= 0.8
	ElseIf (nHRes == 798).Or.(nHRes == 800)
		nTam *= 1
	Else
		nTam *= 1.28
	EndIf
                                                                                
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90
		EndIf
	EndIf
Return Int(nTam)