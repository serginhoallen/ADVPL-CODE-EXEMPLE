#Include 'totvs.ch'
#Include 'fileio.ch'
#Include 'tbiconn.ch'

//Posicoes Array do Texto
#Define P_D3_QUANT      01
#Define P_D3_CHAVEF1    02
#Define P_D3_COD        03
#Define P_D3_OP         04
#Define P_D3_EMISSAO    05

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | KLLM090 | Autor | Joao Mattos            | Data |22/06/2017|||
|||------------------------------------------------------------------------|||
||| Descricao | Importacao Movimentação Interna                            |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|||------------------------------------------------------------------------|||
|||  Uso      |                                                            |||
|||------------------------------------------------------------------------|||
|||                           ULTIMAS ALTERACOES                           |||
|||------------------------------------------------------------------------|||
||| Programador | Data   | Motivo da Alteracao                             |||
|||------------------------------------------------------------------------|||
|||             |        |                                                 |||
|||------------------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
User Function KLLM090()

Local aInfo     := {}
Local lOk       := .T.
Local cDescRot  := ""
Local cCadastro := "Importação Movimentação Interna Estoque"
Local bProcess  := {||}
Local oProcess  := Nil
Local aArea     := GetArea()

Private cperg 	:= "KLLM090"

Pergunte( cPerg, .F. )

aAdd( aInfo, { "Cancelar", 	{ |oPanelCenter| oPanelCenter:oWnd:End() },	"CANCEL"  })

bProcess := { |oProcess| M090Proc( oProcess, cPerg ) }

cDescRot := " Este programa tem o objetivo de "
cDescRot += " importar Movimento Interno do Estoque."

oProcess := TNewProcess():New( "KLLM090", cCadastro, bProcess, cDescRot, cPerg, aInfo,.T., 5, "", .T., .T. )

RestArea( aArea )

Return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | M090Proc| Autor | Joao Mattos            | Data |22/06/2017|||
|||------------------------------------------------------------------------|||
||| Descricao | Processamento da rotina                                    |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|============================================================================|
|============================================================================|*/
Static Function M090Proc( oProcess, cPerg )

Local cLog      := ""
Local cMsg      := ""
Local lOk       := .F.
Local cArq      := ""
Local cQuery    := ""
Local dDataIni  := CToD('')
Local dDataFin  := CToD('')
Local cAliasSD3 := GetNextAlias()

Private _cTipMov := ""
Private _cMesAno := ""

Pergunte( cPerg, .F. )
cArq     := MV_PAR01
_cMesAno := MV_PAR02
dDataIni := SToD(Substr(MV_PAR02,3,4) + Left(MV_PAR02,2) + "01")
dDataFin := LastDay(dDataIni)
_cTipMov  := MV_PAR03

cMsg := "KLLM090-Inicio da Importação do Movimento Interno"
oProcess:SaveLog(cMsg)

cMsg := "KLLM090-Excluindo Lançamentos MOD mes: " + Left(MV_PAR02,2) + "/Ano: " + Right(MV_PAR02,4)
oProcess:SaveLog(cMsg)

cQuery := " SELECT R_E_C_N_O_ "
cQuery += " FROM " + RetSqlName("SD3")
cQuery += " WHERE D3_FILIAL = '" + xFilial("SD3") + "' "
cQuery += "   AND D3_EMISSAO BETWEEN ('" + DToS(dDataIni) + "') AND ('" + DToS(dDataFin) + "') "
cQuery += "   AND SUBSTRING(D3_COD,1,3) = 'MOD' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasSD3,.F.,.T. )
dbGoTop()
While !Eof()

	dbSelectArea("SD3")
	dbGoTo((cAliasSD3)->R_E_C_N_O_)
	RecLock("SD3",.f.)
	dbDelete()
	MsUnLock()

	dbSelectArea(cAliasSD3)
	dbSkip()
EndDo

dbSelectArea(cAliasSD3)
dbCloseArea()

cMsg := "KLLM090-Excluidos Lançamentos MOD mes: " + Left(MV_PAR02,2) + "/Ano: " + Right(MV_PAR02,4)
oProcess:SaveLog(cMsg)

If !( lOk := File( cArq ) )

	cLog := "O arquivo " + Trim( cArq ) + " nao existe."
	oProcess:SaveLog(cLog)

ElseIf !( lOk := "CSV" $ Upper( cArq ) )

	cLog := "O arquivo " + Trim( cArq ) + " deve conter a extensao '.CSV'."
	oProcess:SaveLog(cLog)

EndIf

If lOk

	M090Intgr( oProcess, cArq )
EndIf

cMsg := "KLLM090-Fim da Importação do Movimento Interno"
oProcess:SaveLog(cMsg)

Return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    |M090Intgr| Autor | Joao Mattos            | Data |22/06/2017|||
|||------------------------------------------------------------------------|||
||| Descricao | Importa Movimento do Estoque                               |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|============================================================================|
|============================================================================|*/
Static Function M090Intgr( oProcess, cArq )

	Local cMsg      := ""

	cMsg := "KLLM090-Inicio Processamento da Importacao do Movimento Interno do Estoque"
	oProcess:SaveLog(cMsg)

	M090Read( oProcess, cArq )

	cMsg := "KLLM090-Fim Processamento da Importacao do Movimento Interno do Estoque"
	oProcess:SaveLog(cMsg)

Return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | M090Read| Autor | Joao Mattos            | Data |22/06/2017|||
|||------------------------------------------------------------------------|||
||| Descricao | Leitura do arquivo                                         |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|============================================================================|
|============================================================================|
*/
Static Function M090Read( oProcess, cArquivo )

Local aLinha     := {}
Local aDados	 := {}
Local cLog       := ""
Local lOk        := .T.
Local lErro      := .F. // indica que houve algum erro
Local nHandle    := 0
Local nQuant     := 0
Local cChaveF1   := ""
Local cProduto   := ""
Local cOP        := ""
Local dDtEmissao := CToD('')
Local lInicio    := .T.

nHandle := FT_FUse(cArquivo)

// Verifica se arquivo esta com erro
If nHandle == -1

	Aviso( "Atenção!","Erro na abertura do arquivo: " + cArquivo, { "OK" } )

	lOk   := .F.
	lErro := .T.
EndIf

If lOk

	// Posiciona na primeria linha
	FT_FGoTop()

	oProcess:SetRegua1(0)

	cLog := "Leitura... Arquivo " + cArquivo
	oProcess:IncRegua1(cLog)

	While !FT_FEOF()

		// Le a linha do arquivo delimitado por ponto e virgula e transforma em um Array
		aLinha := Separa(FT_FReadLn(),';',.T.)

		If !lInicio

			nQuant     := Val( StrTran(aLinha[P_D3_QUANT],",",".") )
			cChaveF1   := aLinha[P_D3_CHAVEF1]
			cProduto   := aLinha[P_D3_COD]
			cOP        := aLinha[P_D3_OP]
			dDtEmissao := SToD( Substr(aLinha[P_D3_EMISSAO],7,4) + Substr(aLinha[P_D3_EMISSAO],4,2) + Substr(aLinha[P_D3_EMISSAO],1,2) )

			aAdd( aDados, { nQuant, cChaveF1, cProduto, cOP, dDtEmissao } )
		Else

			lInicio := .f.
		EndIf

		// Pula para próxima linha
	   	FT_FSKIP()

	EndDo // !FT_FEOF()

	// Fecha o Arquivo
	FT_FUSE()

EndIf // lOk

// Importacao da Movimentacao Interna do Estoque
If Len(aDados) > 0

	M090Imp(aDados)
EndIf

return ( nil )

/*
|============================================================================|
|============================================================================|
|||------------------------------------------------------------------------|||
||| Funcao    | M090Imp | Autor | Joao Mattos            | Data  22/06/2017|||
|||------------------------------------------------------------------------|||
||| Descricao | Importacao da Movimentacao Interna do Estoque              |||
|||------------------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||------------------------------------------------------------------------|||
||| Parametros|                                                            |||
|||------------------------------------------------------------------------|||
||| Retorno   |                                                            |||
|============================================================================|
|============================================================================|*/
Static Function M090Imp( aDados )

Local nX		  := 0
Local aCab		  := {}
Local aItem		  := {}
Local aItens	  := {}
Local cMsg		  := ""
Local cLocDestino := ""
Local _DDATRF     := CTOD(SPACE(8))
Local lVoltaDT    := .f.
Local nTotReg	  := Len(aDados)
Local nTotProc	  := 0

SB1->( dbSetOrder(1) )

aAdd(aCab, {"D3_DOC" 		, 	"MOD" + _cMesAno,	NIL} )
aAdd(aCab, {"D3_TM" 		, 	_cTipMov,	NIL} )
aAdd(aCab, {"D3_EMISSAO"	,	aDados[Len(aDados)][P_D3_EMISSAO],	NIL} )

For nX := 1 To Len(aDados)

    //Rafael Scheibler - Alteração para apontar MODs para Ops Encerradas
    //Verificação OP Encerrada
    //-- Posiciona tabela SC2

    aItem := {}

    lAutoErrNoFile := .T.
    lMsErroAuto    := .F.

    DBSelectArea("SC2")
    SC2->(dbSetOrder(1)) //C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD
    DBSeek(xFilial("SC2")+aDados[nX][P_D3_OP])

    IF FOUND()
    	IF !EMPTY(C2_DATRF) //Achou o registro e C2_DATRF preenchido
    		_DDATRF := SC2->C2_DATRF
    		RECLOCK("SC2", .F.)
    			SC2->C2_DATRF := CTOD(SPACE(8))
    		MSUNLOCK()
    		lVoltaDT := .t.
    	ENDIF

    	cLocDestino := ""

    	SB1->( dbSeek(xFilial("SB1") + aDados[nX][P_D3_COD] ) )

    	aAdd( aItem, {"D3_COD"		, aDados[nX][P_D3_COD]		,	NIL	})
    	aAdd( aItem, {"D3_UM"		, SB1->B1_UM				,	NIL	})
    	aAdd( aItem, {"D3_QUANT"	, aDados[nX][P_D3_QUANT]	,	NIL	})
    	aAdd( aItem, {"D3_LOCAL"	, "01"						,	NIL	})
    	aAdd( aItem, {"D3_CHAVEF1"	, aDados[nX][P_D3_CHAVEF1]	,	NIL	})
    	aAdd( aItem, {"D3_OP"		, aDados[nX][P_D3_OP]		,	NIL	})

    	aAdd(aItens, aItem)

    	//Grava os dados somente se a quantidade for maior que ZERO
    	if aDados[nX][P_D3_QUANT] > 0
    		MSExecAuto({|x,y,z| MATA241(x,y,z)},aCab,aItens,3)
    	endif

    ENDIF

	If lMsErroAuto
		cMsg := "Problema ao executar movimentacao de entrada" + CRLF
		cMsg += "Mensagem: " + CRLF
		aMsg := GetAutoGRLog()
		aEval(aMsg,{|x| cMsg += x + CRLF })
		Aviso( "Atenção!",cMsg, { "OK" } )
		aItens	 := {}
	Else
		aItens	 := {}
		nTotProc ++
	EndIf

	if lVoltaDT
		RECLOCK("SC2", .F.)
    		SC2->C2_DATRF := _DDATRF
    	MSUNLOCK()
    	lVoltaDT := .f.
    	_DDATRF := CTOD(SPACE(8))
	endif



Next nX

MsgInfo ( "Processados "+cValtoChar(nTotProc)+" de "+cValtoChar(nTotReg)+" registros do arquivo.", "FIM" )

return ( nil )