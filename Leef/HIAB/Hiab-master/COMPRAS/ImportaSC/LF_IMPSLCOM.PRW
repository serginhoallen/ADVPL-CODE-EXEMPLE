
#include "rwmake.ch"
#include "totvs.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LFMT110  ³ Autor ³ JPTHERUDE      ³ Data ³ 03/04/2023            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Execauto para importar solicitação de compras                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IMPSLCOM                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ Motivo da Alteracao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
*/

USER FUNCTION IMPSLCOM

	local aRet   := {}
	local nx     := 0 //controla as linhas
	//local area   := getarea

	//Variaveis para validar o arquivo x rotina
	//Colunas de titulo a serem validadas

	//Importação das Solicitacoe de compras CAMPOS esperados
	//PRODUTO;QUANTIDADE;NECESSIDADE;OBSERVAÇÃO;CENTRO CUSTO;FORNECEDOR

	//Validação PRINCIPAL: PRODUTO
	//Validação secundaria: necessidade maior que emissão

	local nColPrd:= 0
	local nColQtd:= 0
	local nColNec:=  0
	local nColObs:=  0
	local nColCC :=  0
	local nColFor:=  0
	local aItensSC := {}
	local aCabSC := {}
	local _cMsg  := "LOG DE TRANSACOES" + Chr(13) + Chr(10)
	Private lMsHelpAuto := .T.
	PRIVATE lMsErroAuto := .F.

	//Atribui array da abertura do arquivo com o aRet
	aReadF:=u_readfile()
	aRet:=aReadF[1]
	cArq:=aReadF[2]
	cArquivo    := "C:\temp\LOG_IMPORTASC_"+ UsrFullName( ) +  ".txt"
	_cMsg += cArq + " ARQUIVO IMPORTACAO" + Chr(13) + Chr(10)

	// Localiza nas linhas (a primeira é o titulo das colunas) e alimenta variaveis
	nColPrd:=  ascan(aret[1], {|x| x="PRODUTO"})
	nColQtd:=  ascan(aret[1], {|x| x="QUANTIDADE"})
	nColNec:=  ascan(aret[1], {|x| x="NECESSIDADE"})
	nColObs:=  ascan(aret[1], {|x| x="OBSERVAÇÃO"})
	nColCC :=  ascan(aret[1], {|x| x="CENTRO CUSTO"})
	nColFor:=  ascan(aret[1], {|x| x="FORNECEDOR"})

	//
	nItem := 1
	for nx:=2 to len(aRet)

		if empty(aret[nx][ncolprd])
			alert(aret[nx][ncolprd] + " Produto não preenchido! Abortada importação")
			_cMsg += aret[nx][ncolprd] + " PRODUTO N EXISTE - ERRO" + Chr(13) + Chr(10)
			MEMOWRITE( cArquivo, _cMsg )

			RETURN

		else
			dbselectarea("SB1")
			// Verifica existencia do PRODUTO
			DbSetOrder(1) // B1_FILIAL+B1_COD
			DbSeek(xFilial("SB1") + aret[nx][ncolprd])
			IF !FOUND()
				alert(aret[nx][ncolprd] + " Produto NAO EXISTE! Abortada importação")
				_cMsg += aret[nx][ncolprd] + " PRODUTO N EXISTE - ERRO" + Chr(13) + Chr(10)
				MEMOWRITE( cArquivo, _cMsg )
				RETURN
			endif
			// VALIDAÇÃO DO TIPO CHAMADO 67968 - ASSIS EM  19/09/23 -
			if !(U_LFVLDC1( aret[nx][ncolprd] ,@_cMsg))  //  Rotina no final deste Arquivo .
				LOOP
			endif
		ENDIF

		//Validar fornecedor como pedido no chamado
		if !empty(aret[nx][nColFor])
			dbselectarea("SA2")
			// Verifica existencia do FORNECEDOR
			DbSetOrder(1) // A2_FILIAL+A2_COD
			DbSeek(xFilial("SA2") + aret[nx][nColFor])
			IF !FOUND()
				alert(aret[nx][nColFor] + " Fornecedor NAO EXISTE! Abortada importação")
				_cMsg += aret[nx][nColFor] + " FORNECEDOR NAO EXISTE - ERRO" + Chr(13) + Chr(10)
				MEMOWRITE( cArquivo, _cMsg )
				RETURN
			endif
		endif
		Aadd(aItensSC, {{"C1_ITEM" ,StrZero(nItem,len(SC1->C1_ITEM)),Nil}, ;
			{"C1_PRODUTO", aret[nx][ncolprd]                 , NIL}, ;
			{"C1_QUANT"  , VAL(aret[nx][ncolqtd])           , NIL}, ;
			{"C1_DATPRF" , CTOD(aret[nx][ncolnec])          , NIL}, ;
			{"C1_OBS"    , aret[nx][ncolobs]                , NIL}, ;
			{"C1_CC"     , aret[nx][ncolcc]                 , NIL}, ;
			{"C1_APROV"  , "L"                              , NIL}, ;
			{"C1_FORNECE", aret[nx][ncolfor]                , NIL}})

		nItem++
	next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verifica numero da SC |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC1")
	cDoc := GetSXENum("SC1","C1_NUM")
	ConfirmSX8()



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Monta cabecalho |
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	aadd(aCabSC,{"C1_NUM" ,cDoc})
	aadd(aCabSC,{"C1_SOLICIT",UsrFullName(RetCodUsr())})
	aadd(aCabSC,{"C1_EMISSAO",dDataBase})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Teste de Inclusao - Execução Rotina Automática |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//MSExecAuto({|x,y,z| mata110(x,y,z)},aCabSC,aItensSC,3) //Inclusao
	MSExecAuto({|x,y| mata110(x,y)},aCabSC,aItensSC)
	If !lMsErroAuto
		_cMsg += cDoc + " IMPORTACAO REALIZADA - SUCESSO" + Chr(13) + Chr(10)
		MEMOWRITE( cArquivo, _cMsg )
		Alert("SUCESSO CONSULTE LOG NO C:\TEMP " + cArquivo)
		MemoWrite("C:\temp\saida.txt", VarInfo("aRet", aRet, , .F.))
		MemoWrite("C:\temp\saidasol.txt", VarInfo("aItensSC", aItensSC, , .F.))

	Else
		MostraErro()
		_cMsg += cDoc + " NAO IMPORTADO - ERRO" + Chr(13) + Chr(10)
		MEMOWRITE( cArquivo, _cMsg )
		alert("ERRO CONSULTE LOG E REVISE ARQUIVO " +  cArquivo )
	endif
	//

return



// ## ROTINAS INCLUSAS PARA O CHAMADO 67968 - ASSIS 19/09/23 - 1652
User Function LFVLDC1(cCodPro,cTxt,cCampo)
	Local lRet 	  		:= .F.
	Local cTipoB1 		:= ''
	Local cVarPar 		:= "LF_C1TIPOK"
	Local lLF_C1TIPOK 	:= iif(GetNewPar(cVarPar, "") == "", .F. , .T.)
	Local cTIPOSC1		:= iif(lLF_C1TIPOK , GetMV(cVarPar),"PI")
	Local cReadVar 		:= ReadVar()
	Local cConteudo		:= &(ReadVar())
	local lMata110		:= (funname() == 'MATA110')
	Default cCodPro     := ''
	default cCampo		:= "C1_PRODUTO"
	Default cTxt  		:= ''
//	Local AutoReadVar 	:= ''
// 	AutoReadVar  := "M->" +Upper(AllTrim(cCampo))
//     If Type("&AutoReadVar")== "U" .or. Empty(&AutoReadVar)
// 	endif
	If !Empty(cConteudo) .and. empty(cCodPro)
	   cCodPro := cConteudo
	if cCampo$cReadVar
			lRet := .T.
		endif
	endif
	IF !(lLF_C1TIPOK)
		VLDSX6(cVarPar)
	ENDIF
	if lRet
		lLF_C1TIPOK := iif(GetNewPar(cVarPar, "") == "", .F. , .T.)
		cTIPOSC1	:= iif(lLF_C1TIPOK , GetMV(cVarPar),"PI")
		cTipoB1 	:= alltrim(Posicione("SB1",1,xFilial("SB1")+cCodPro,"B1_TIPO"))
		lRet:=!(cTipoB1$cTIPOSC1)
		if !(lRet)
			cTxt += 'Produto :' + alltrim(cCodPro) + '  Não foi incluísod na Solicitação, motivo : é um Tipo de Produto negado no Parametro ('+cVarPar+')-> ('+cTIPOSC1+')' + CRLF
			if lMata110
				FWAlertWarning('Produto :' + alltrim(cCodPro) + '  Não foi incluísod na Solicitação, motivo : é um Tipo de Produto negado no Parametro ('+cVarPar+')-> ('+cTIPOSC1+')', "Leef - LFVLDC1() ")
			endif
		endif
	endif
return(lRet)

STATIC FUNCTION  VLDSX6(cVarPar)
	If !SX6->( DbSeek( Space( Len( xFilial("SB1") ) ) + cVarPar ) )
		if RecLock("SX6", .T.)
			SX6->X6_VAR     := cVarPar
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Tipo dos Produto que serão negados a inclusão da Solicitação de compra."
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := "PI;"
			SX6->X6_PROPRI  := 'U'
			SX6->( MsUnlock() )
		endif
	EndIf
Return
