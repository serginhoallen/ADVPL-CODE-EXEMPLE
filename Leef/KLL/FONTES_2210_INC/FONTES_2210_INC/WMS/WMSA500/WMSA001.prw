#include 'protheus.ch'
#include 'parmtype.ch'
#Include "rwmake.ch"
#Include "tbiconn.ch"

/*/{Protheus.doc} WMSA001
JOB AUTOMÁTICO PARA DISPARO DE SERVIÇO PARA EXPEDIÇÃO
- LOCAL ORIGEM: 40/ENTRADAEXPED
- DESTINO: Sugerido via WMSQ001

@type function
@author Rafael Scheibler
@since 06/07/2019
@version P12.1.17

@return
/*/

user function WMSA001()

Local lAuto 	:= .T.

	//INICIA O AMBIENTE
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA '02' FILIAL '0203' USER 'job' PASSWORD 'job123' TABLES 'SIX,SX2,SX3,SX6,SB1,SD3,SBF,SC2,SBE,DC3,DCH,SB5,SD4,DCF,SDB' MODULO 'EST'

	U_WMSM001(lAuto)
	U_xConout(dToC(date()) + Space(1) + Time() + " - Iniciando rotina da Expedicao ... ")

	RESET ENVIRONMENT

Return(Nil)


User Function WMSM001(lAuto)

Local _cServR 	:= "905"	//SERVIÇO REQUISIÇÃO APANHEVL
Local _cServT	:= "906"	//SERVIÇO DE TRANSFERENCIA
Local _cEndR	:= ""
Local _cEndO	:= ""
Local cQuery	:= ""
Local aAlias	:= {}

PRIVATE cCusMed := ""

DBSelectARea("SX6")
cCusMed := GetMv("MV_CUSMED",.F.,"M")

U_xConout( dToC(date()) + Space(1) + Time() + ' - Iniciando procedimento para Expedicao ... ')

	DBSelectArea("SX6")
	DBSelectArea("SX2")
	DBSelectArea("SX3")
	DBSelectArea("SIX")
	DBSelectArea("SB1")

_cEndR	:= GETMV("ES_ENDSEP")	//ENDEREÇO REQUISIÇÃO
_cEndO	:= GETMV("ES_ENDEXP2") 	//ENDEREÇO DE ORIGEM

//Início da verificação dos Produtos Disponíveis
U_xConout( dToC(date()) + Space(1) + Time() + ' - Selecionando produtos para distribuir ... ')

cAlias1 := GetNextAlias()
cAlias2 := GetNextAlias()

//QUERY PARA ATENDER AS OPS - PRODUTOS COM EMPENHO NO 40
cQuery := "SELECT DISTINCT SBF.BF_PRODUTO,SB1.B1_LOCPAD "
cQuery += "FROM "+RetSqlName("SBF")+" SBF INNER JOIN "+RetSqlName("SB1")+" SB1 "
cQuery += " ON SBF.BF_PRODUTO = SB1.B1_COD "
cquery += "WHERE SBF.BF_LOCALIZ = '"+_cEndO+"' AND SBF.BF_LOCAL = '40' AND SBF.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' AND SBF.BF_QUANT > 0 "
cquery += "ORDER BY SBF.BF_PRODUTO"
DbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAlias1, .F., .T. )
(cAlias1)->(DBGoTOP())

While (cAlias1)->(!Eof())

	_cProduto := (cAlias1)->BF_PRODUTO
	_cLocPAD  := (cAlias1)->B1_LOCPAD
	_cLocal	  := Padr( "40"   			, TamSx3("DC_LOCAL")  [1] )
	_cLoteCTL := Padr( " " 				, TamSx3("DC_LOTECTL")[1] )
	_cLocaliz := Padr( _cEndO 			, TamSx3("DC_LOCALIZ")[1] )
	_cNumSeri := Padr( " " 				, TamSx3("DC_NUMSERI")[1] )
	_cNumLote := Padr( " " 				, TamSx3("DC_NUMLOTE")[1] )

	//Consulta o saldo do produto no endereço - independente do lote
	nSaldoSBF := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
	nSaldoRF  := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
	nSaldoDISP := nSaldoSBF + nSaldoRF

	U_xConout("Processando o produto " + _cProduto + " - disponível: " + cvalToChar(nSaldoDISP))

	if nSaldoDisp > 0
		U_xConout("  localizando empenhos ...")

		cAlias3 := GetNextAlias()
		aadd(aAlias,cAlias3)

		//Busca de Empenhos
		cquerySD4 := "SELECT DISTINCT SD4.D4_LOCAL,SD4.D4_COD,SD4.D4_OP,SD4.D4_IDDCF,SUM(SD4.D4_QUANT) D4_QUANT,SC2.C2_PEDIDO,SC2.C2_ITEMPV,SD4.R_E_C_N_O_ RECNO "
		cquerySD4 += "FROM "+RetSqlName("SD4")+" SD4 INNER JOIN "+RetSqlName("SC2")+" SC2 ON SD4.D4_FILIAL = SC2.C2_FILIAL AND SD4.D4_OP = SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN "
		cquerySD4 += "WHERE SD4.D4_COD = '"+_cProduto+"' AND SD4.D4_LOCAL = '40' AND SD4.D4_QUANT > 0 AND SD4.D_E_L_E_T_ <> '*'  "
		cquerySD4 += "AND SC2.D_E_L_E_T_ <> '*' AND SC2.C2_PEDIDO <> ' ' "
		cquerySD4 += "GROUP BY SD4.D4_LOCAL,SD4.D4_COD,SD4.D4_OP,SD4.D4_IDDCF,SC2.C2_PEDIDO,SC2.C2_ITEMPV,SD4.R_E_C_N_O_ "
		cquerySD4 += "ORDER BY SD4.D4_OP,SC2.C2_ITEMPV "

		DbUseArea( .T., "TOPCONN", TcGenQry( , , cquerySD4 ), cAlias3, .F., .T. )
		(cAlias3)->(DBGoTOP())

		While (cAlias3)->(!EOF()) .and. nSaldoDISP > 0

			cOP		:= (cAlias3)->D4_OP
			cPedido	:= (cAlias3)->C2_PEDIDO
			cItemPV	:= (cAlias3)->C2_ITEMPV

			lEmbala := .f.

			//Verifica se há volume criado para a OP ...
			IF !EMPTY(cPedido) .and. !EMPTY(cItemPV)
				cqueryDCU := "SELECT COUNT(*) EMBALAGENS "
				cqueryDCU += "FROM "+RetSqlName("DCU")+" WHERE D_E_L_E_T_ <> '*' AND DCU_XOP = '"+cPedido+"' "
				DbUseArea( .T., "TOPCONN", TcGenQry( , , cqueryDCU ), "TMPDCU", .F., .T. )
				TMPDCU->(DBGoTOP())

				lEmbala := TMPDCU->EMBALAGENS > 0
				TMPDCU->(DBCloseArea())
			ENDIF

			lExec905 := .f.

			IF !EMPTY((cAlias3)->D4_IDDCF)

				_cServic  := Padr( "905" , TamSx3("DCF_SERVIC")[1])

				DBSelectArea("DCF")
				DBSetOrder(2) //DCF_FILIAL+DCF_SERVIC+DCF_DOCTO+DCF_SERIE+DCF_CLIFOR+DCF_LOJA+DCF_CODPRO
				IF !DBSeek(xFilial("DCF")+_cServic+cPedido)
					lExec905 := .t. //Pode Executar o serviço 905
				ENDIF

			ELSE

				lExec905 := .t. //Pode Executar o serviço 905

			ENDIF

			IF lEmbala .and. lExec905

				//VERIFICA O SALDO DISPONÍVEL
				nSaldoSBF := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
				nSaldoRF  := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
				nSaldoDISP := nSaldoSBF + nSaldoRF

				IF nSaldoDISP <= (cAlias3)->D4_QUANT
					U_xConout("  Atendendo OP " + (cAlias3)->D4_OP)

					DBSelectArea("SD4")
					SD4->(DBGoto((cAlias3)->RECNO)) //Posiciono no SD4

					//Se houver outro IDDCF - apago
					IF !EMPTY(SD4->D4_IDDCF)
						Reclock("SD4",.f.)
							SD4->D4_IDDCF := " "
						MsUnlock()
					ENDIF

					GerApanhe("40",_cServR,_cEndR,"40",_cEndO,_cProduto,nSaldoDISP,_cLoteCTL,cPedido,cOP)
				ELSE
					U_xConout("  Atendendo OP " + (cAlias3)->D4_OP)

					DBSelectArea("SD4")
					SD4->(DBGoto((cAlias3)->RECNO)) //Posiciono no SD4

					//Se houver outro IDDCF - apago
					IF !EMPTY(SD4->D4_IDDCF)
						Reclock("SD4",.f.)
							SD4->D4_IDDCF := " "
						MsUnlock()
					ENDIF

					GerApanhe("40",_cServR,_cEndR,"40",_cEndO,_cProduto,(cAlias3)->D4_QUANT,_cLoteCTL,cPedido,cOP)
				ENDIF

				//RECALCULA NOVAMENTE O SALDO DISPONÍVEL
				nSaldoSBF := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
				nSaldoRF  := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
				nSaldoDISP := nSaldoSBF + nSaldoRF

			ELSEIF !lEmbala
				U_xConout("OP " + cOP + " nao possui volume criado!")
			ELSEIF !lExec905
				U_xConout(" ... já executou 905")
			ENDIF

			(cAlias3)->(DBSkip())
		EndDo

		If select(cAlias3) <> 0
			(cAlias3)->(dbCloseArea())
		EndIf

	else
		U_xConout("sem saldo disponivel .... ")
	endif

	(cAlias1)->(DBSkip())
EndDo

(cAlias1)->(DBCloseArea()) //FIM DO PROCESSO DE ATENDIMENTO DE OPs - REFAZ A CONSULTA PRA VER O QUE FICOU

If select("(cAlias2)") <> 0
	(cAlias2)->(dbCloseArea())
EndIf

cQuery := "SELECT DISTINCT SBF.BF_PRODUTO,SBF.BF_LOTECTL,SBF.R_E_C_N_O_ RECNO "
cQuery += "FROM "+RetSqlName("SBF")+" SBF "
cquery += "WHERE SBF.D_E_L_E_T_ <> '*' "
cquery += "AND SBF.BF_LOCAL = '40' AND SBF.BF_LOCALIZ = '"+_cEndO+"' AND SBF.BF_QUANT > 0"
cquery += "ORDER BY SBF.BF_PRODUTO, SBF.BF_LOTECTL "
DbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAlias2, .F., .T. )
(cAlias2)->(DBGoTOP())

U_xConout(dToC(date()) + Space(1) + Time() + "Iniciando processo de armazenagem ... ")

While (cAlias2)->(!eof())

	_cLocal 	:= "40"
	_cProduto 	:= (cAlias2)->BF_PRODUTO
	_cLocaliz	:= _cEndO
	_cLoteCTL	:= (cAlias2)->BF_LOTECTL
	_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
	_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

	nSaldoSBF := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
	nSaldoRF  := WmsSaldoSBF(_cLocal,_cLocaliz,_cProduto,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
	nSaldoDISP := nSaldoSBF + nSaldoRF

	if nSaldoDISP > 0

		U_xConout("  Produto " + ALLTRIM(_cProduto) + " - quantidade: " + cvaltochar(nSaldoDISP) + " enviado para armazenamento." )
		GerTransf("40",_cServT," ",nSaldoDISP,(cAlias2)->RECNO)

	ENDIF

	(cAlias2)->(DBSkip())
Enddo
(cAlias2)->(DBCloseArea())

U_xConout( dToC(date()) + Space(1) + Time() + ' - Finalizando processo de armazenamento ... ')

return


//Rotina que Cria o Serviço WMS - para o APANHE NA ENTRADA DA EXPEDICAO
Static Function GerApanhe(cLocDes,cSrvReq,cEndReq,cLocOri,cEndOri,cProduto,nQuant,cLoteCTL,cPedido,cOP)

Local cDoctoDCF	:= cPedido //DOCUMENTO PRECISA SER O NRO DO PEDIDO
Local nPosDCF 	:= 0
Local lRet		:= .f.
Local cEstFis	:= ""

//Estrutura Física do Endereço
DBSelectARea("SBE")
DBSetOrder(1) //BE_FILIAL+BE_LOCAL+BE_LOCALIZ+BE_ESTFIS
if DBSeek(xFilial("SBE")+cLocDes+cEndReq)
	cEstFis := SBE->BE_ESTFIS
endif

//Serv x Tarefa
DBSelectArea("DC5")
DBSetOrder(1)
IF DBSeek(xFilial("DC5")+cSrvReq) //DC5_FILIAL+DC5_SERVIC+DC5_ORDEM >> SÓ TEM UM ITEM

    //Tarefa x Ativid
    DBSelectArea("DC6")
    DBSetOrder(1)
    IF DBSeek(xFilial("DC6")+DC5->DC5_TAREFA) // SÓ TEM UM ITEM

        cAtivid := DC6->DC6_ATIVID
        cTarefa := DC6->DC6_TAREFA
        nOrdST	:= DC6->DC6_ORDEM //Ordem do Serviço e Tarefa sempre são 01

    ENDIF //DC6

ENDIF

Begin Transaction
	aParam150     := Array(32)
	aParam150[01] := cProduto
	aParam150[02] := cLocOri
	aParam150[03] := cDoctoDCF
	aParam150[05] := ""
	aParam150[06] := nQuant
	aParam150[07] := dDatabase
	aParam150[09] := cSrvReq
	aParam150[10] := cTarefa
	aParam150[11] := cAtivid
	aParam150[17] := "SD4"
	aParam150[18] := ""
	aParam150[19] := ""
	aParam150[20] := cEndOri
	aParam150[21] := cEstFis
	aParam150[22] := 1 //-- Regra de Apanhe (1=LOTE/2=NUMERO DE SERIE/3=DATA)
	aParam150[25] := cLocDes
	aParam150[26] := cEndReq
	aParam150[27] := cEstFis
	CriaDCF('SD4',,,,aParam150,@nPosDCF)
	lRet := .t.
End Transaction

//Starta automaticamente o serviço no coletor
if lRet
	ConfirmSx8()

	dbSelectArea('DCF')
	DCF->(DbGoTo(nPosDCF))

	//Disparo do Serviço WMS - Automático
	U_DISPSRV(.f.,nPosDCF)

	IF "905" $ cSrvReq

		DBSelectArea("SD4")
		SD4->(DbGoTo(SD4TMP->RECNO))

		//Gravação do novo IDDCF
		RecLock('SD4',.F.)
			SD4->D4_IDDCF 	:= DCF->DCF_ID
		SD4->(MsUnLock())

	ENDIF

	U_xConout("    ApanheVL WMS gerado sob o ID " + DCF->DCF_ID )

else
	RollbackSX8()
endif

Return lRet


//Rotina que Cria o Serviço WMS - para a TRANSFERENCIA PARA O ARMAZÉM
//Dados normais de Transferencia + Serviço + Sugestão de Endereço WMS
Static Function GerTransf(cLocDes,cSrvT,cEndT,nQuant,nRecno)

Local cDocto		:= Criavar("D3_DOC")
Local cQuerySD3		:= ""
Local cEndDest		:= ""

PRIVATE aRegSD3	:={}
PRIVATE aCusto	:={}
Private aLibSDB	:={}

//Verificação Nro Documento SD3
cDocto := IIF(Empty(cDocto),GetSX8Num("SD3", "D3_DOC",,1),cDocto)

DBSelectArea("SD3")
DBSetOrder(2) //D3_FILIAL+D3_DOC+D3_COD
MsSeek(xFilial("SD3")+cDocto)

While Found()
	If ( __lSx8 )
		ConfirmSx8()
	EndIf
	// Se já existe essa numeração, deverá pegar um novo
	cDocto := GetSX8Num("SD3", "D3_DOC",,1)
	MsSeek(xFilial("SD3")+cDocto)
EndDo

DBSelectArea("SBF")
SBF->(DbGoTo(nRecno))

DBSelectArea("SB1")
DBSetOrder(1)
DBSeek(xFilial("SB1")+SBF->BF_PRODUTO)

DBSelectArea("SB5")
DBSetOrder(1)
DBSeek(xFilial("SB5")+SBF->BF_PRODUTO)

cLocal		:= Padr( SBF->BF_LOCAL 		, TamSx3("D3_LOCAL")[1] )
cProduto 	:= Padr( SBF->BF_PRODUTO 	, TamSx3("D3_COD")  [1] )
cEndOri		:= Padr( SBF->BF_LOCALIZ 	, TamSx3("D3_LOCALIZ")[1] )
cLoteCTL	:= Padr( SBF->BF_LOTECTL 	, TamSx3("D3_LOCALIZ")[1] )
cNumLote	:= Padr( SBF->BF_NUMLOTE 	, TamSx3("D3_LOCALIZ")[1] )
cNumSeri	:= Padr( SBF->BF_NUMSERI 	, TamSx3("D3_LOCALIZ")[1] )

//Segunda UM
nQuant2		:= ConvUm(cProduto,nQuant,0,2)

DBSelectArea("SB8")
DBSetOrder(3) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
DBSeek(xFilial("SB8")+SB1->B1_COD+cLocal+cLoteCTL)

//Dados da Movimentação - Quant/Validade/NumSeq
dDataValid  := SB8->B8_DTVALID

lVldZon		:= .f.
lVldSeq		:= .f.

//VALIDAÇÃO DA ZONA DE ARMAZENAGEM
DBSelectArea("SBE")
DBSetOrder(1)
DBSeek(xFilial("SBE")+"40"+cEndDest)

DBSelectArea("SB5")
DBSetOrder(1)
DBSeek(xFilial("SB5")+SB1->B1_COD)

IF SB5->B5_CODZON == SBE->BE_CODZON
	lVldZon := .T.
ELSE

	DBSelectArea("DCH")
	DBSetOrder(1) //DCH_FILIAL+DCH_CODPRO+DCH_CODZON

	IF !DbSeek(xFilial("DCH")+SB1->B1_COD+SBE->BE_CODZON)

		//Cria a Zona
		cQueryDCH := "SELECT MAX(DCH_ORDEM) ORDEM FROM "+RetSqlName("DCH")+" WHERE DCH_CODPRO = '"+SB1->B1_COD+"' AND D_E_L_E_T_ <> '*'"
		DbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryDCH ), "TMPDCH", .F., .T. )

		TMPDCH->(DBGoTOP())
		_ProxOrdem := SOMA1(TMPDCH->ORDEM)

		TMPDCH->(DBCloseArea())

		//Grava uma nova Zona x Produto
		Reclock("DCH",.t.)
			DCH->DCH_FILIAL	:= xFilial("DCH")
			DCH->DCH_CODPRO := SB1->B1_COD
			DCH->DCH_CODZON	:= SBE->BE_CODZON
			DCH->DCH_ORDEM	:= _ProxOrdem
		MsUnlock()
	ENDIF

	//Ou já tem a Zona ou Criou uma nova
	lVldZon := .T.

ENDIF

//VALIDACAO DA SEQ. ABASTECIMENTO
DBSelectArea("DC3")
DBSetOrder(2) //DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_TPESTR
IF DbSeek(xFilial("DC3")+SB1->B1_COD+cLocal+SBE->BE_ESTFIS)
	lVldSeq := .T.
ELSE
	//Cria a Sequencia

	cQueryDC3 := "SELECT MAX(DC3_ORDEM) ORDEM FROM "+RetSqlName("DC3")+" WHERE DC3_CODPRO = '"+SB1->B1_COD+"' AND DC3_LOCAL = '"+cLocDes+"' AND D_E_L_E_T_ <> '*' "
	DbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryDC3 ), "TMPDC3", .F., .T. )

	TMPDC3->(DBGoTOP())
	_ProxOrdem := SOMA1(TMPDC3->ORDEM)

	TMPDC3->(DBCloseArea())

	//Grava uma Seq Abastecimento para o 40
	RecLock("DC3",.t.)
		DC3->DC3_FILIAL := xFilial("DC3")
		DC3->DC3_LOCAL	:= cLocDes
		DC3->DC3_CODPRO := SB1->B1_COD
		DC3->DC3_ORDEM	:= _ProxOrdem
		DC3->DC3_TPESTR := SBE->BE_ESTFIS
		DC3->DC3_CODNOR	:= "000001" //PICKING
		DC3->DC3_TIPEND := "4" //Tipo de Endereço - compartilha com outros produtos
		DC3->DC3_TIPSEP := "3"
		DC3->DC3_EMBDES := "1"
		DC3->DC3_PRIEND := "1"
	MsUnlock()

	lVldSeq := .t.
ENDIF

IF lVldZon .and. lVldSeq

	//Busca Sugestão de Endereço - somente depois de validar OK Zona e Seq. Abast
	_cAlias := U_WMSQ001(cProduto,cLocal,SBF->BF_ESTFIS,cLoteCTL,cNumLote,"4",.F.,.F.,SB5->B5_CODZON,.T.," "," ")
	(_cAlias)->(DBGoTop())
	cEndDest		:= Padr( (_cAlias)->BE_LOCALIZ	, TamSx3("D3_LOCALIZ")[1] )
	(_cAlias)->(DBCloseArea())

	cCAT83O := ""
	cCAT83D := ""
	cLoteDigiD	:= SPACE(TamSx3("D3_LOCALIZ")[1])
	dDtVldDest	:= CTOD("  /  /    ")

	_cPrograma := "DLGXFUN"

	if a260Processa(cProduto,;
					cLocal,;
					nQuant,;
					cDocto,;
					dDataBase,;
					nQuant2,;
					cNumLote,;
					cLoteCTL,;
					dDataValid,;
					cNumSeri,;
					cEndOri,;
					cProduto,;
					cLocal,;
					cEndDest,;
					.F.,Nil,Nil,_cPrograma,Nil,;
					cSrvT,;
					Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,;
					0,;
					cLoteDigiD,;
					dDtVldDest,;
					cCAT83O,;
					cCAT83D)

		// Processa Gatilhos
	    EvalTrigger()
	    If __lSX8
	    	ConfirmSX8()
	    	lRet := .t.
	    EndIf

	    //Inicia os servicos WMS
	    cquerySD3 := "SELECT DISTINCT D3_FILIAL,D3_DOC,D3_NUMSEQ,DCF.DCF_ID,DCF.R_E_C_N_O_ AS RECNO "
	    cquerySD3 += "FROM "+RetSqlName("SD3")+" SD3 INNER JOIN "+RetSqlName("DCF")+" DCF ON DCF.DCF_NUMSEQ = SD3.D3_NUMSEQ "
	    cquerySD3 += "WHERE SD3.D_E_L_E_T_ <> '*' AND DCF.D_E_L_E_T_ <> '*' "
	    cquerySD3 += "AND D3_DOC = '"+cDocto+"' AND DCF.DCF_SERVIC = '906' AND SD3.D3_SERVIC = '906' "
	    cquerySD3 += "AND DCF.DCF_STSERV = '1' "

	    DbUseArea( .T., "TOPCONN", TcGenQry( , , cquerySD3 ), "WMSSD3", .F., .T. )
	    WMSSD3->(DBGoTOP())

	    nPosDCF :=  WMSSD3->RECNO
	    WMSSD3->(DBCloseArea())

	    DBSelectArea("DCF")
	    DBGoto(nPosDCF)

	    //Disparo automático da tarefa
		U_DISPSRV(.f.,nPosDCF)

		U_xConout("    Transferencia WMS gerado sob o ID " + DCF->DCF_ID )

    Else
    	If __lSX8
    		RollBackSX8()
    	EndIf
    EndIf

ENDIF

Return lRet
