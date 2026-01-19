#Include "protheus.ch"
#Include "rwmake.ch"
#Include "tbiconn.ch"

/*/{Protheus.doc} KLLTW01
Efetua a transferência de produtos via WMS.

@type function
@author Rafael Scheibler
@since 06/11/2018
@version P12.1.017

@return NIL
/*/

User Function KLLTW01()

Local _cLocProc := GETMV("MV_LOCPROC")

Local aReg := {}
Local lMsErroAuto := .F.
Local lMsHelpAuto := .F.

Private aEtiq := {}

DBSelectArea("TMP")
DBGoTop()

While TMP->(!Eof())

	cProduto 	:= Padr( TMP->PRODUTO , TamSx3("B1_COD")[1] )
	cLoteCTL	:= Padr( TMP->LOTE 	  , TamSx3("DC_LOTECTL")[1] )
	cLocOri		:= TMP->LOCAL
	cTransf		:= ""

	IF !EMPTY(TMP->OK)

		//Pulo as pendências WMS
		IF TMP->PENDENTE <> 0
			Alert("Produto " + TMP->PRODUTO + "Lote " + TMP->LOTE + " com pendência WMS ou Saldo insuficiente para transferência!")
			TMP->(DBSKIP())
			LOOP
		ENDIF

		//Verifica se é OP e se tem EMPENHOxENDEREÇO

		IF !"RESSUPRIMENTO" $ TMP->OP
			DBSelectArea("SC2")
			DBSetOrder(1)
			DBSeek(xFilial("SC2")+TMP->OP)

			_cLocalOP := SC2->C2_LOCAL

			aEtiq := {}

			MsgRun( "Aguarde Transferencia" ,, { || TRAlmox(cProduto,cLocOri,TMP->ENDERECO,_cLocalOP," ",cLoteCTL,TMP->OP,TMP->QTDE,TMP->RECNOZZC,TMP->RECNOSDB) } )

			if len(aEtiq) > 0 
				if len(aEtiq[1]) == 9 
					//etiqueta granel
					U_KLLE008(aEtiq[1])
				elseif len(aEtiq[1]) == 7
					//etiqueta unitaria
					U_KLLE008B(aEtiq[1])
				endif
			endif

		ELSE
			aEtiq := {}

			//EFETUA A TRANSFERÊNCIA DE RESSUPRIMENTO
			MsgRun( "Aguarde Transferencia" ,, { || TRAlmox(cProduto,TMP->LOCAL,TMP->ENDERECO," "," ",cLoteCTL,TMP->OP,TMP->QTDE,TMP->RECNOZZC,TMP->RECNOSDB) } )

			
			if len(aEtiq) > 0 
				if len(aEtiq[1]) == 9 
					//etiqueta granel
					U_KLLE008(aEtiq[1])
				elseif len(aEtiq[1]) == 7
					//etiqueta unitaria
					U_KLLE008B(aEtiq[1])
				endif
			endif

		ENDIF
	endif
	TMP->(DBSkip())
Enddo

MsgInfo("Processo concluído.","F I M")

Return .t.


/*
FUNÇÃO PARA EFETUAR A TRANSFERÊNCIA DE ALMOX DE PRODUTO CONFORME REGRAS WMS
- CRIA ZONA ALTERNATIVA SE NECESSÁRIO
- CRIA SEQUENCIA DE ABASTECIMENTO SE NECESSÁRIO
- RETORNA ALMOX+ENDEREÇO DE DESTINO
*/
Static Function TRAlmox(cProduto,cLocOri,cEndOri,cLocDes,cEndDes,cLoteCTL,cOP,nQuant,nRECZZC,nRECSDB)

Local _aTransfer 	:= {}
Local _nSaldo		:= 0
Local cRet			:= ""
Local cDocto

Private lMsErroAuto := .F.
Private INCLUI := .T.

//Controle para não repetição de Documento
cDocto := Criavar("D3_DOC")
cDocto := IIF(Empty(cDocto),GetSX8Num("SD3", "D3_DOC",,1),cDocto)

DBSelectArea("SD3")
DBSetOrder(3) //D3_FILIAL+D3_DOC+D3_COD
MsSeek(xFilial("SD3")+cDocto)

While Found()
	If ( __lSx8 )
		ConfirmSx8()
	EndIf
	// Se já existe essa numeração, deverá pegar um novo
	cDocto := GetSX8Num('SD3','D3_DOC',,1)
	MsSeek(xFilial("SD3")+cDocto)
EndDo

//CABEÇALHO DA TRANSFERÊNCIA
_aTransfer 	:= {{cDocto,dDataBase}}

cProduto := Padr( cProduto 	, TamSx3("B1_COD")[1] )

DBSelectArea("SB1")
DBSetOrder(1)
DBSeek(xFilial("SB1")+cProduto)

//Dados do Produto
cDescri   	:= SB1->B1_DESC
cUM      	:= SB1->B1_UM
cEndOri		:= Padr( cEndOri 	, TamSx3("D3_LOCALIZ")[1] )
cEndDes		:= Padr( cEndDes 	, TamSx3("D3_LOCALIZ")[1] )

//DESTINO
IF "RESSUPRIMENTO" $ cOP

	DBSelectArea("ZZC")
	DBGoTO(nRECZZC)

	cLocDes  := ZZC->ZZC_LOCDES
	cEndDes  := ZZC->ZZC_LOCALI

	_cObs := "Transf Ressuprimento"

ELSE

	DBSelectArea("SC2")
	DBSetOrder(1)
	DBSeek(xFilial("SC2")+cOP)

	cLocDes := SC2->C2_LOCAL
	_cObs := "Transf OP " + ALLTRIM(cOP)

	//Endereço vai buscar do Recurso - Novo campo personalizado SH1_ENDPROC
	//ENDEREÇO DE PROCESSO

	DBSelectArea("SG2")
	DBSetOrder(1)
	IF DBSeek(xFilial("SG2")+SC2->C2_PRODUTO+SC2->C2_ROTEIRO)

		DBSelectArea("SH1")
		DBSetOrder(1)
		IF DBSeek(xFilial("SH1")+SG2->G2_RECURSO)
			cEndDes := SH1->H1_ENDSER //CAMPO ANTIGAMENTE USADO
		ENDIF
	ELSEIF cLocDes == "40"
		cEndDes := Padr( GETMV("ES_ENDEXP2") , TamSx3("DC_LOCALIZ")[1] ) //Op do 40 é ENTRADAALMOX sempre?!
	ENDIF
ENDIF

DBSelectArea("SB8")
DBSetOrder(3) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
DBSeek(xFilial("SB8")+SB1->B1_COD+cLocOri+cLoteCTL)

dDataValid  := SB8->B8_DTVALID
nQtde2      := ConvUm(cProduto,nQuant,0,2)
cProximo    := ProxNum()

lVldZon		:= .f.
lVldSeq		:= .f.

//VALIDAÇÃO DA ZONA DE ARMAZENAGEM
DBSelectArea("SB5")
DBSetOrder(1)
DBSeek(xFilial("SB5")+SB1->B1_COD)

DBSelectArea("SBE")
DBSetOrder(1)
DBSeek(xFilial("SBE")+cLocDes+cEndDes)

IF SB5->B5_CODZON == SBE->BE_CODZON
	lVldZon := .f.
ELSE
	//Valida Prod x Zona - No endereço de destino
	DBSelectArea("DCH")
	DBSetOrder(1)//DCH_FILIAL+DCH_CODPRO+DCH_CODZON
	IF DBSeek(xFilial("DCH")+SB1->B1_COD+SBE->BE_CODZON)
		lVldZon := .t.
	ELSE
		//Crio a zona alternativa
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

		lVldZon := .t.
	ENDIF
ENDIF

//VALIDACAO DA SEQ. ABASTECIMENTO
DBSelectArea("DC3")
DBSetOrder(2) //DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_TPESTR
IF DbSeek(xFilial("DC3")+SB1->B1_COD+cLocDes+SBE->BE_ESTFIS)
	lVldSeq := .t.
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

IF lVldZon .and. lVldSeq .and. !empty(cEndDes)

	DBSelectArea("SB2")
	DBSetOrder(2) //B2_FILIAL+B2_LOCAL+B2_COD
	IF !DBSeek(xFilial("SB2")+cLocDes+cProduto)
		CriaSB2(cProduto,cLocDes)
	ENDIF

	aAdd(_aTransfer,{	cProduto,;
						cDescri,;
						cUM,;
						cLocOri,;
						cEndOri,;
						cProduto,;
						cDescri,;
						cUM,;
						cLocDes,;
						cEndDes,;
						space(20),;
						cLoteCTL,;
						space(6),;
						dDataValid,;
						0,;
						nQuant,;
						nQtde2,;
						space(1),;
						cProximo,;
						cLoteCTL,;
						dDataValid,;
						space(3),;
						space(3),;
						space(3),;
						_cObs})

	//INICIO EXECUÇÃO DO EXECAUTO
	if Len(_aTransfer) > 1
		MsExecAuto({|x,y| mata261(x,y)},_aTransfer,3)
	endif

	If lmsErroAuto
		if Aviso("Pergunta","Transferencia nao gerada. Deseja visualizar o log?",{"Sim","Nao"},1,"Atencao")=1
			MostraErro()
			RollBackSX8()
		endif
	else
			
		ConfirmSx8()

		cRet := cLocDes+cEndDes

		//Atualiza dados na ZZC e/ou SDB
		DBSelectArea("SDB")
		DBGoto(nRECSDB)
		Reclock("SDB",.f.)
			SDB->DB_TROK := "*" //marca como transferencia efetuada (desta convocacao)
		MsUnlock()

		IF ("RESSUPRIMENTO" $ cOP)

			DBSelectArea("ZZC")
			DBGoto(nRECZZC)

			RecLock("ZZC",.f.)
				ZZC->ZZC_STATUS := 'T' //Transferência efetuada
			MsUnlock()

			dbSelectArea("ZZA")
			ZZA->(dbGoTop())
			ZZA->(dbSetOrder(4))
			dbSeek(xFilial("ZZA") + ZZC->ZZC_DOCDCF)
			If ( Found() )
				RecLock("ZZA",.F.)
					ZZA->ZZA_STATUS := "E" //Transferência efetuada
				ZZA->(MsUnlock())
			EndIf

		ENDIF

		cMensagem := "PRODUTO: " + cProduto + " LOTE: " + cLoteCTL +CHR(13) + CHR(10)
		cMensagem += "TRANSFERÊNCIA EXECUTADA COM SUCESSO!" +CHR(13) + CHR(10) +CHR(13) + CHR(10)
		cMensagem += "LEVAR O PRODUTO PARA " +CHR(13) + CHR(10)
		cMensagem += "O ARM: " + cLocDes + " -  ENDEREÇO: " + cEndDes

		//processo para impressao etiqueta - granel
		dbSelectArea("CB0")
		//dbSetOrder(12)
		dbOrderNickName("XSEQ")
		dbSeek(xFilial("CB0") + SDB->DB_NUMSEQ )
		If ( Found() )

			//ajustando local de destino - CB0
			dbSelectArea("CB0")
			RecLock("CB0",.F.)
			CB0->CB0_LOCAL 	:= cLocDes
			CB0->CB0_LOCALI	:= cEndDes
			CB0->CB0_NFENT	:= SDB->DB_DOC
			CB0->CB0_SERIEE := SDB->DB_SERIE
			If (Empty(CB0->CB0_OP) .and. !("RESSUPRIMENTO" $ cOP))
				CB0->CB0_OP     := cOP
			EndIf
			CB0->(MsUnlock())

			If MsgYesNo( cMensagem , "Deseja reimprimir a etiqueta I.D. ?" )
				//chamada rotina para impressao da etiqueta granel
				aadd(aEtiq,{CB0->CB0_CODETI,CB0->CB0_CODPRO,CB0->CB0_QTDE,CB0->CB0_LOTE,CB0->CB0_LOCAL,CB0->CB0_LOCALI,CB0->CB0_OP, CB0->CB0_NFENT, CB0->CB0_SERIEE})			
			EndIf
		Else
			aadd(aEtiq,{cProduto,cDescri,cLoteCTL,cLocDES,cEndDES,cDocto,nQuant})
			AVISO("MOV. PRODUTO", cMensagem, { "Fechar" }, 3)
		EndIf
	EndIf
Else
	if empty(cEndDes)
		Alert("Endereço de destino não é válido. VERIFIQUE!")
	endif
endif

Return
