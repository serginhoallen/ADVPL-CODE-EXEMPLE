#include 'totvs.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "RWMAKE.CH"

User Function NWLLOG(lGeralog, nOpc, aDados, cCampo, cTexto)
	**************************************************
	Local i
	Local j 
	Local cDescri
	Default aDados 	 := {}
	Default lGeralog := .F.

	If lGeralog
		If nOpc == 1 //Nota Fiscal
			cDescri := "****************************** NOTA FISCAL ******************************"
		ElseIf nOpc == 2 //Itens da Nota
			cDescri := "*************************** ITENS NOTA FISCAL ***************************"
		ElseIf nOpc == 3 //Itens CD5
			cDescri := "******************************* ITENS CD5 *******************************"
		ElseIf nOpc == 4 //Itens Invoice
			cDescri := "**************************** ITENS INVOICE ******************************"
		ElseIf nOpc == 5 //Itens Imposto
			cDescri := "**************************** ITENS IMPOSTO ******************************"
		ElseIf nOpc == 6 //Deletando Nota
			cDescri := "**************************** DELETANDO NOTA ******************************"
		ElseIf nOpc == 7 //Deletando Itens
			cDescri := "**************************** DELETANDO ITENS ******************************"
		ElseIf nOpc == 10 //Gravando Nota e Itens
			cDescri := "**************************** GRAVANDO NOTA ******************************"
		ElseIf nOpc == 11 //Gravando CD5
			cDescri := "***************************** GRAVANDO CD5 ******************************"
		ElseIf nOpc == 12 //Gravando CTD
			cDescri := "***************************** GRAVANDO CTD ******************************"
		ElseIf nOpc == 13 //Gravando Titulo Impostos
			cDescri := "********************** GRAVANDO TITULO IMPOSTOS *************************"
		ElseIf nOpc == 14 //Gravando Titulo Invoice
			cDescri := "*********************** GRAVANDO TITULO INVOICE *************************"
		ElseIf nOpc == 15 //Gravando Titulo Fechamento
			cDescri := "******************* GRAVANDO TITULO FECHAMENTO PAGAR ********************"
		ElseIf nOpc == 16 //Gravando Titulo Fechamento
			cDescri := "****************** GRAVANDO TITULO FECHAMENTO RECEBER *******************"
		ElseIf nOpc == 17 //Itens Titulo Fechamento
			cDescri := "******************* ITENS TITULO FECHAMENTO PAGAR ********************"
		ElseIf nOpc == 18 //Itens Titulo Fechamento
			cDescri := "****************** ITENS TITULO FECHAMENTO RECEBER *******************"	
		ElseIf nOpc == 98 //Gravando Titulo Invoice
			cDescri := "**************************** CAMPO ESPECIFICO ***************************"
		ElseIf nOpc == 99 //Tudo executado com sucesso
			cDescri := "****************** FINALIZADO INTEGRACAO COM SUCESSO ********************"
		EndIf

		If Len(aDados) > 0
			For i := 1 to len(aDados) 
				If i == 1
					Conout(cDescri)
				EndIf
				If nOpc == 1 .Or. nOpc == 2 .Or. nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 5 .Or. nOpc == 6 .Or. nOpc == 7 .Or. nOpc == 14 .Or. nOpc == 17
					For j := 1 to len(aDados[i])	
						If nOpc == 1 .Or. nOpc == 6 .Or. nOpc == 7 .Or. nOpc == 17
							If valtype(aDados[i][2]) == "D"
								Conout(Alltrim(aDados[i][1]) + " " + valtype(aDados[i][2]) + ": " + DTOC(aDados[i][2]))
							ElseIf valtype(aDados[i][2]) == "C"
								Conout(Alltrim(aDados[i][1]) + " " + valtype(aDados[i][2]) + ": " + Alltrim(aDados[i][2]))
							ElseIf valtype(aDados[i][2]) == "N"
								Conout(cValtoChar(Alltrim(aDados[i][1])) + " " + valtype(aDados[i][2]) + ": " + Alltrim(Str(aDados[i][2])))
							Else
								Conout(cValtoChar(Alltrim(aDados[i][1])) + " " + valtype(aDados[i][2]) + ": " + cValtoChar(Alltrim(aDados[i][2])))
							Endif
						Else
							If valtype(aDados[i][j][2]) == "D"
								Conout(Alltrim(aDados[i][j][1]) + " " + valtype(aDados[i][j][2]) + ": " + DTOC(aDados[i][j][2]))
							ElseIf valtype(aDados[i][j][2]) == "C"
								Conout(Alltrim(aDados[i][j][1]) + " "+ valtype(aDados[i][j][2]) +": " + Alltrim(aDados[i][j][2]))
							ElseIf valtype(aDados[i][j][2]) == "N"
								Conout(cValtoChar(Alltrim(aDados[i][j][1])) + " "+ valtype(aDados[i][j][2]) +": " + Alltrim(Str(aDados[i][j][2])))
							Else
								Conout(cValtoChar(Alltrim(aDados[i][j][1])) + " "+ valtype(aDados[i][j][2]) +": " + cValtoChar(Alltrim(aDados[i][j][2])))
							Endif
						EndIf
					Next j
				EndIf
				
			Next i
		ElseIf !Empty(cCampo) .And. !Empty(cTexto)
			Conout(cDescri)
			Conout(cValtoChar(cTexto) + cValtoChar(cCampo))
		Else
			Conout(cDescri)
		EndIf

	EndIf

Return

User Function fBscSF1(cGuid)
***************************
Local aRet := {}

cQry += " SELECT F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO, F1_ZCODOP
cQry += " FROM " + RetSqlName("SF1")
cQry += " WHERE F1_ZGUID = '" + cGuid + "' 
cQry += " AND D_E_L_E_T_ <> '*'

If Select("Qra") <> 0
	Qra->(dbCloseArea())
Endif

dbUseArea (.T., "TOPCONN", TCGenQry(,,cQry),"Qra",.T.,.T.)

While Qra->(!Eof())
	AAdd(aRet ,{Qra->F1_DOC, Qra->F1_SERIE, Qra->F1_FORNECE, Qra->F1_LOJA, Qra->F1_TIPO, Qra->F1_ZCODOP})
	Qra->(DbSkip())
EndDo

Return aRet

User Function zPutSX1(cGrupo, cOrdem, cTexto, cMVPar, cVariavel, cTipoCamp, nTamanho, nDecimal, cTipoPar, cValid, cF3, cPicture, cDef01, cDef02, cDef03, cDef04, cDef05, cHelp)
	Local aArea       := GetArea()
	Local cChaveHelp  := ""
	Local nPreSel     := 0
	Default cGrupo    := Space(10)
	Default cOrdem    := Space(02)
	Default cTexto    := Space(30)
	Default cMVPar    := Space(15)
	Default cVariavel := Space(6)
	Default cTipoCamp := Space(1)
	Default nTamanho  := 0
	Default nDecimal  := 0
	Default cTipoPar  := "G"
	Default cValid    := Space(60)
	Default cF3       := Space(6)
	Default cPicture  := Space(40)
	Default cDef01    := Space(15)
	Default cDef02    := Space(15)
	Default cDef03    := Space(15)
	Default cDef04    := Space(15)
	Default cDef05    := Space(15)
	Default cHelp     := ""
	
	//Se tiver Grupo, Ordem, Texto, Parâmetro, Variável, Tipo e Tamanho, continua para a criação do parâmetro
	If !Empty(cGrupo) .And. !Empty(cOrdem) .And. !Empty(cTexto) .And. !Empty(cMVPar) .And. !Empty(cVariavel) .And. !Empty(cTipoCamp) .And. nTamanho != 0
		
		//Definição de variáveis
		cGrupo     := PadR(cGrupo, Len(SX1->X1_GRUPO), " ")           //Adiciona espaços a direita para utilização no DbSeek
		cChaveHelp := "P." + AllTrim(cGrupo) + AllTrim(cOrdem) + "."  //Define o nome da pergunta
		cMVPar     := Upper(cMVPar)                                   //Deixa o MV_PAR tudo em maiúsculo
		nPreSel    := Iif(cTipoPar == "C", 1, 0)                      //Se for Combo, o pré-selecionado será o Primeiro
		cDef01     := Iif(cTipoPar == "F", "56", cDef01)              //Se for File, muda a definição para ser tanto Servidor quanto Local
		nTamanho   := Iif(nTamanho > 60, 60, nTamanho)                //Se o tamanho for maior que 60, volta para 60 - Limitação do Protheus
		nDecimal   := Iif(nDecimal > 9,  9,  nDecimal)                //Se o decimal for maior que 9, volta para 9
		nDecimal   := Iif(cTipoPar == "N", nDecimal, 0)               //Se não for parâmetro do tipo numérico, será 0 o Decimal
		cTipoCamp  := Upper(cTipoCamp)                                //Deixa o tipo do Campo em maiúsculo
		cTipoCamp  := Iif(! cTipoCamp $ 'C;D;N;', 'C', cTipoCamp)     //Se o tipo do Campo não estiver entre Caracter / Data / Numérico, será Caracter
		cTipoPar   := Upper(cTipoPar)                                 //Deixa o tipo do Parâmetro em maiúsculo
		cTipoPar   := Iif(Empty(cTipoPar), 'G', cTipoPar)             //Se o tipo do Parâmetro estiver em branco, será um Get
		nTamanho   := Iif(cTipoPar == "C", 1, nTamanho)               //Se for Combo, o tamanho será 1
	
		DbSelectArea('SX1')
		SX1->(DbSetOrder(1)) // Grupo + Ordem
	
		//Se não conseguir posicionar, a pergunta será criada
		If ! SX1->(DbSeek(cGrupo + cOrdem))
			RecLock('SX1', .T.)
				X1_GRUPO   := cGrupo
				X1_ORDEM   := cOrdem
				X1_PERGUNT := cTexto
				X1_PERSPA  := cTexto
				X1_PERENG  := cTexto
				X1_VAR01   := cMVPar
				X1_VARIAVL := cVariavel
				X1_TIPO    := cTipoCamp
				X1_TAMANHO := nTamanho
				X1_DECIMAL := nDecimal
				X1_GSC     := cTipoPar
				X1_VALID   := cValid
				X1_F3      := cF3
				X1_PICTURE := cPicture
				X1_DEF01   := cDef01
				X1_DEFSPA1 := cDef01
				X1_DEFENG1 := cDef01
				X1_DEF02   := cDef02
				X1_DEFSPA2 := cDef02
				X1_DEFENG2 := cDef02
				X1_DEF03   := cDef03
				X1_DEFSPA3 := cDef03
				X1_DEFENG3 := cDef03
				X1_DEF04   := cDef04
				X1_DEFSPA4 := cDef04
				X1_DEFENG4 := cDef04
				X1_DEF05   := cDef05
				X1_DEFSPA5 := cDef05
				X1_DEFENG5 := cDef05
				X1_PRESEL  := nPreSel
				
				//Se tiver Help da Pergunta
				If !Empty(cHelp)
					X1_HELP    := ""
					
					fPutHelp(cChaveHelp, cHelp)
				EndIf
			SX1->(MsUnlock())
		EndIf
	EndIf
	
	RestArea(aArea)
Return

/*---------------------------------------------------*
 | Função: fPutHelp                                  |
 | Desc:   Função que insere o Help do Parametro     |
 *---------------------------------------------------*/

Static Function fPutHelp(cKey, cHelp, lUpdate)
	Local cFilePor  := "SIGAHLP.HLP"
	Local cFileEng  := "SIGAHLE.HLE"
	Local cFileSpa  := "SIGAHLS.HLS"
	Local nRet      := 0
	Default cKey    := ""
	Default cHelp   := ""
	Default lUpdate := .F.
	
	//Se a Chave ou o Help estiverem em branco
	If Empty(cKey) .Or. Empty(cHelp)
		Return
	EndIf
	
	//**************************** Português
	nRet := SPF_SEEK(cFilePor, cKey, 1)
	
	//Se não encontrar, será inclusão
	If nRet < 0
		SPF_INSERT(cFilePor, cKey, , , cHelp)
	
	//Senão, será atualização
	Else
		If lUpdate
			SPF_UPDATE(cFilePor, nRet, cKey, , , cHelp)
		EndIf
	EndIf
	
	
	
	//**************************** Inglês
	nRet := SPF_SEEK(cFileEng, cKey, 1)
	
	//Se não encontrar, será inclusão
	If nRet < 0
		SPF_INSERT(cFileEng, cKey, , , cHelp)
	
	//Senão, será atualização
	Else
		If lUpdate
			SPF_UPDATE(cFileEng, nRet, cKey, , , cHelp)
		EndIf
	EndIf
	
	
	
	//**************************** Espanhol
	nRet := SPF_SEEK(cFileSpa, cKey, 1)
	
	//Se não encontrar, será inclusão
	If nRet < 0
		SPF_INSERT(cFileSpa, cKey, , , cHelp)
	
	//Senão, será atualização
	Else
		If lUpdate
			SPF_UPDATE(cFileSpa, nRet, cKey, , , cHelp)
		EndIf
	EndIf
Return

User Function NoActNwl(cString)
	*********************************
	Local cChar  := ""
	Local nX     := 0 
	Local nY     := 0
	Local cVogal := "aeiouAEIOU"
	Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
	Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
	Local cTrema := "äëïöü"+"ÄËÏÖÜ"
	Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
	Local cTio   := "ãõÃÕ"
	Local cCecid := "çÇ"
	Local cMaior := "&lt;"
	Local cMenor := "&gt;"

	For nX:= 1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
			nY:= At(cChar,cAgudo)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCircu)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTrema)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCrase)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf		
			nY:= At(cChar,cTio)
			If nY > 0          
				cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
			EndIf		
			nY:= At(cChar,cCecid)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("cC",nY,1))
			EndIf
		Endif
	Next

	If cMaior$ cString 
		cString := strTran( cString, cMaior, "" ) 
	EndIf
	If cMenor$ cString 
		cString := strTran( cString, cMenor, "" )
	EndIf

	cString := StrTran( cString, CRLF, " " )

	For nX:=1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		If (Asc(cChar) < 32 .Or. Asc(cChar) > 123) .and. !cChar $ '|' 
			cString:=StrTran(cString,cChar,".")
		Endif
	Next nX
Return cString

User function BscDoc(cEmp, cfil, cOP, cNFCodForn, cNFLojForn, cNumero,  cSerie)
*******************************************************************************
Local aRet := {}
Local cQry := ""

cQry += " select F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA
cQry += " FROM  "+RetSqlName("SF1")+" "
cQry += " WHERE F1_DOC =  '" + cNumero + "' 
cQry += " AND F1_SERIE = '" + cSerie + "'
cQry += " AND F1_FORNECE = '"  + cNFCodForn + "' 
cQry += " AND F1_LOJA = '"  + cNFLojForn + "'
cQry += " AND F1_FILIAL = '" + cfil + "'
cQry += " AND F1_ZCODOP = '"  + cOP + "'
cQry += " AND D_E_L_E_T_ <> '*'

If Select("Qrb") <> 0
	Qrb->(dbCloseArea())
Endif

dbUseArea (.T., "TOPCONN", TCGenQry(,,cQry),"Qrb",.T.,.T.)

While Qrb->(!Eof())
	aAdd(aRet,{Qrb->F1_DOC, Qrb->F1_SERIE, Qrb->F1_FORNECE, Qrb->F1_LOJA})
	Qrb->(DbSkip())
EndDo

Return aRet

User function fRetNwl(cPedido, cFuncao, cJSON)	
*******************************************
Local aRet := {}

If lGeralog
	MemoWrite("C:\TOTVS\NWL_JSON\" + cPedido + cFuncao + ".txt",cJSON)
EndIf

oRestClient:SetPostParams(cJSON)
aHeadJSon := {}
aadd(aHeadJSon,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
aadd(aHeadJSon,'Content-Type: application/json;odata=verbose')
aadd(aHeadJSon,'Cache-Control: no-cache')

If oRestClient:Post(aHeadJSon)
	cRetorno := DecodeUtf8(oRestClient:GetResult())
	lReturn := .T.
Else
	cRetorno := DecodeUtf8(oRestClient:cResult)
	lReturn := .F.
EndIf

If lGeralog
	MemoWrite("C:\TOTVS\NWL_JSON\" + cPedido + "_retorno.txt",cRetorno)
EndIf

aAdd(aRet, {cPedido , cRetorno})

Return aRet

User function fNWLInv(cChave)
*****************************
Local aDadosTit := {}	
Local aArea := GetArea()
Local cQry := ""

cQry += " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_FILIAL, E2_VALOR, E2_ZGID
cQry += " FROM " + RetSQLnAME("SE2")
cQry += " WHERE D_E_L_E_T_ <> '*' "
cQry += " AND E2_ZKEYF1 = '" + SM0->M0_CODIGO +  FWCodFil() + cChave + "'"

If Select("Qra") <> 0
	Qra->(dbCloseArea())
Endif

dbUseArea (.T., "TOPCONN", TCGenQry(,,cQry),"Qra",.T.,.T.)

While Qra->(!Eof())
	aAdd(aDadosTit,{E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_FILIAL, E2_VALOR, Alltrim(E2_ZGID)  })
	//AAdd(aDadosTit ,{Qra->CT1_CONTA})
	Qra->(DbSkip())
EndDo

/*
SE2->(DbGoTop())
SE2->(DbOrderNickName("KEYF1"))
If SE2->(DbSeek(xFilial("SE2") + SM0->M0_CODIGO +  FWCodFil()  + cChave)) //SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO)))
 	While SE2->(!EOF()) .And. SE2->(DbSeek(xFilial("SE2") + SM0->M0_CODIGO +  FWCodFil()  + cChave))	
 		//If Alltrim(SE2->E2_ZKEYF1) == SM0->M0_CODIGO +  FWCodFil()+cChave
 			aAdd(aDadosTit,{SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_FORNECE, SE2->E2_LOJA, SE2->E2_FILIAL, SE2->E2_VALOR, Alltrim(SE2->E2_ZGID)  })
 		//EndIf
	SE2->(DbSkip())
   EndDo 
EndIf
*/

RestArea(aArea)
Return aDadosTit

User function NWLLOC()
**********************
Local cLocal := SB1->B1_LOCPAD

If SD1->D1_LOCAL == Padr(GetMV("MV_CQ"),TamSX3("D1_LOCAL")[1])	
	cQuery:=" SELECT SUM(CONTADOR) CONTADOR FROM (SELECT COUNT(*) CONTADOR FROM "
	cQuery+=RetSqlTab("SF8")+","+RetSqlTab("SD7")+","+RetSqlTab("SD1")
	cQuery+=" WHERE "
	cQuery+=" F8_FILIAL='"+xFilial("SF8")+"' AND F8_NFDIFRE='"+SD1->D1_DOC+"' AND F8_SEDIFRE='"+SD1->D1_SERIE+"'  AND F8_TRANSP='"+SD1->D1_FORNECE+"' AND F8_LOJTRAN='"+SD1->D1_LOJA+"' AND "
	cQuery+=" D1_FILIAL='"+xFilial("SD1")+"' AND D1_DOC=F8_NFORIG AND D1_SERIE=F8_SERORIG AND D1_FORNECE=F8_FORNECE AND D1_LOJA=F8_LOJA AND   "
	cQuery+=" D7_FILIAL='"+xFilial("SD7")+"' AND D7_NUMERO=D1_NUMCQ AND D7_LIBERA<>'S'  AND D7_PRODUTO=D1_COD AND  "
	cQuery+=RetSqlDel("SF8")+" AND "
	cQuery+=RetSqlDel("SD7")+" AND "
	cQuery+=RetSqlDel("SD1")
	
	cQuery+=" UNION ALL "
	
	cQuery+=" SELECT COUNT(*) CONTADOR FROM "       /// NF de importação lançada pelo EIC não gera registro na SF8 antes de classificar.
	cQuery+=RetSqlTab("SD1")+","+RetSqlTab("SD7")
	cQuery+=" WHERE "
	cQuery+=" D1_FILIAL='"+xFilial("SD1")+"' AND D1_DOC='"+SD1->D1_NFORI+"' AND D1_SERIE='"+SD1->D1_SERIORI+"' AND D1_ITEM='"+SD1->D1_ITEMORI+"'  AND   "    ///
	cQuery+=" D7_FILIAL='"+xFilial("SD7")+"' AND D7_NUMERO=D1_NUMCQ AND D7_LIBERA<>'S' AND D7_PRODUTO=D1_COD AND  "
	cQuery+=RetSqlDel("SD7")+" AND "
	cQuery+=RetSqlDel("SD1")
	cQuery+=" ) AS TAB "
	
	
	If Select("QSD1") <> 0
		QSD1->(dbCloseArea())
	End
	
	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSD1",.T.,.F.)
	
	SB2->(DBSetOrder(1))
	If SB2->(DBSeek(xFilial("SB2")+SD1->D1_COD+Padr(GetMV("MV_CQ"),TamSX3("B2_LOCAL")[1])))
		If SB2->B2_QATU==0
			lSaldo98 := .F.
		Endif
	Endif
	
	If QSD1->CONTADOR == 0 .or. !lSaldo98   /// Produto da NF orifinal não está mais bloqueado na qualidade  ou saldo do armazém 98 está zerado
		lRet:=.f.
		cLocal := SB1->B1_LOCPAD
	Endif
EndIf

Return cLocal

User Function fTeste()
**********************
Local cUrl           := "https://plassondobrasil-502be0.pipedrive.com/v1/deals?limit=500&api_token=c94bd2981adc97930758fc18d1a311cd6707f505"
Local sPostRet	:= ""
Local nTimeOut := 120
Local aHeadOut := {}
Local cHeadRet := ""
Local sPostRet := ""
Local oObj 

AAdd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

RpcSetEnv("01","01")
sPostRet := HttpGet(cUrl     ,'',nTimeOut,aHeadOut,@cHeadRet)

if !empty(sPostRet)
  FWJsonDeserialize(DecodeUtf8(sPostRet),@oObj)
EndIf

Return

User Function NwlCTd(cProcesso)
*******************************
Local lRet 		:= .t.
Local cCTDITEM 	:= ""
Local i
Local lGeralog	 := SuperGetMv("NWL_GERLOG",,.F.)

u_NWLLOG(lGeralog,12)

//-----------------------------------------------------------------------------------------------
//Cadastrar Item Contábil Somente se não estiver cadastrado
cCTDITEM :=  cProcesso //Substr(cProcesso,5,len(Alltrim(cProcesso)))

CTD->(dbSetOrder( 1 ) )
IF !CTD->(DbSeek( xFilial("CTD") + cCTDITEM ))

	aDadosCTD:= {{"CTD_FILIAL" , xFilial("CTD")	   , Nil},;
	{"CTD_ITEM"   , cCTDITEM           , Nil},;
	{"CTD_CLASSE" , "2"			   , Nil},;
	{"CTD_DESC01" , "IMPORTACAO - " + cCTDITEM, Nil},;
	{"CTD_BLOQ"   , "2"			   , Nil},;
	{"CTD_DTEXIS" , CTOD("01/01/01")  , Nil},;
	{"CTD_ITLP"   , cCTDITEM           , Nil}}

	lAutoErrNoFile := .T.
	lMsHelpAuto := .T.
	lMsErroAuto := .F.
	MSExecAuto({|x, y| CTBA040(x, y)},aDadosCTD, 3)
	
	If lMsErroAuto	
		DisarmTransaction()

		aErroLog := GetAutoGRLog()
		cErroLog := ""
		For i := 1 to Len(aErroLog)
			cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
		Next i
		cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na gravação do Item Contábil.',cErroLog))

		cMSG := cErroLog

		::RETORNO:Codigo   := '3' 
		::RETORNO:Mensagem := cErroLog
		::RETORNO:Sucesso  := .F.
		::RETORNO:Retorno  := ''
		::RETORNO:NumNF    := ''
		::RETORNO:SerNF    := ''
		aAdd(::RETORNO:ItRet,WSClassNew("ItensRet"))
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Ordem := ''
		::RETORNO:ItRet[Len(::RETORNO:ItRet)]:Chave := ''
		
		aAdd(::RETORNO:ItInvoice,WSClassNew("ItensRetInvoice"))
		::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:Gid 	:= ''
		::RETORNO:ItInvoice[Len(::RETORNO:ItInvoice)]:ChaveInvoice := ''

		u_NWLLOG(lGeralog, 98,,cMSG,"cMSG: ")
		RestArea(aArea)	
		Return .T.

	EndIf

	//EndIf					
EndIf
//Chamada para Log
u_NWLLOG(lGeralog,12)

Return lRet