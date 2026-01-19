#include "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "vkey.ch"

/*/{Protheus.doc} KLLA109
//Ressuprimento Manual
@type function
@author Celso Rene
@since 18/06/2019
@version P12.1.17
@return null
/*/

// Posições do array dos Componentes da OP ( aComp )
#DEFINE POS_NUM_OP		1
#DEFINE POS_SEQUEN_OP	2
#DEFINE POS_EMISSAO_OP	3
#DEFINE POS_COD_PROD	4
#DEFINE POS_DESC_PROD	5
#DEFINE POS_LOCAL		6
#DEFINE POS_QUANT		7
#DEFINE POS_B1PE		8
#DEFINE POS_OP_COMPLETA 9

User Function KLLA109()

	Private cCadastro := "Ressuprimento Manual"
	Private aRotina := {{ "Visualizar"	,"AxVisual"			, 0, 2},;
	{ "Incluir"		,"U_KLLA109I"		, 0, 3}}
	//{ "Legenda"	,"U_LegenZZA()"		, 0, 6}}

	Private cDelFunc := ".F." // Validacao para a exclusao. Pode-se utilizar ExecBlock
	Private cString := "ZZA"

	//Private aCores  := {{ 'Empty(ZZA_DOCDCF)' , 'DISABLE'  },;    // Inativo
	//                    { '!Empty(ZZA_DOCDCF)' , 'ENABLE' }} // Ativo

	dbSelectArea(cString)
	dbSetOrder(1)

	dbSelectArea(cString)
	mBrowse(6,1,22,75,cString)
	//mBrowse( 6,1,22,75,cString,,,,,,aCores,,,,,,,,)

Return()


/*/{Protheus.doc} KLLA109I
//inclusao ressuprimento Manual
@type function
@author Celso Rene
@since 18/06/2019
@version P12.1.17
@return null
/*/
User Function KLLA109I()

	Local nx := 0

	Private nProdut
	Private nQuant
	Private nDatprv
	Private nDatnes
	Private nOpRefer
	Private nLinGetD
	Private cUser := cLocal := cEnder := ""
	Private dData

	Private cAliasX3 := GetNextAlias()

	// Variaveis para o controle da digitação
	nOpcx:=3

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(1))
	dbSeek("ZZA")

	nUsado:=0
	aHeader:={}
    While !Eof() .And. ((cAliasX3)->x3_arquivo == "ZZA")
        If AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_FILIAL" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_DATA";
		.Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_LOCAL" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_DOC" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_USUARI";
		.Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_STATUS" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_ACAO" .or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_DOCDCF" .or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_LOCALI"
			dbSkip()
			Loop
            Endif
        IF X3USO((cAliasX3)->X3_USADO) .AND. cNivel >= (cAliasX3)->X3_NIVEL
			nUsado := nUsado + 1
			AADD(aHeader,{ TRIM((cAliasX3)->X3_TITULO),(cAliasX3)->X3_CAMPO,;
			(cAliasX3)->X3_PICTURE,(cAliasX3)->X3_TAMANHO,(cAliasX3)->X3_DECIMAL,;
			"",(cAliasX3)->X3_USADO,;
			(cAliasX3)->X3_TIPO, (cAliasX3)->X3_ARQUIVO, (cAliasX3)->X3_CONTEXT } )
        Endif
		dbSkip()
    EndDo

    For nx := 1 to Len(aHeader)
        Do Case
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_PRODUT"
			nProdut  := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_QUANT"
			nQuant	 := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_DATPRV"
			nDatprv  := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_DATNES"
			nDatnes := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_OPREFE"
			nOpRefer := nx
        Endcase
    Next nx

	aCols:=Array(1,nUsado+1)

	dbSelectArea(cAliasX3)
	(cAliasX3)->(DBGotop())
	dbSeek("ZZA")

	nUsado := 0
    While !Eof() .And. ((cAliasX3)->X3_ARQUIVO == "ZZA")
        If AllTrim(X3_CAMPO) $ "ZZA_FILIAL|ZZA_DATA|ZZA_LOCAL|ZZA_DOC|ZZA_USUARI|ZZA_STATUS|ZZA_ACAO|ZZA_DOCDCF|ZZA_LOCALI"
			dbSkip()
			Loop
        EndIf
        If X3USO( (cAliasX3)->X3_USADO ) .AND. cNivel >= (cAliasX3)->X3_NIVEL
			nUsado := nUsado + 1
            If nOpcx == 3
                If (cAliasX3)->X3_TIPO == "C"
					aCOLS[1][nUsado] := SPACE((cAliasX3)->X3_TAMANHO)
                ElseIf (cAliasX3)->X3_TIPO == "N"
					aCOLS[1][nUsado] := 0
                ElseIf (cAliasX3)->X3_TIPO == "D"
					aCOLS[1][nUsado] := dDataBase
                ElseIf (cAliasX3)->X3_TIPO == "M"
					aCOLS[1][nUsado] := ""
                Else
					aCOLS[1][nUsado] := .F.
                EndIf
            EndIf
        EndIf
		dbSkip()
    EndDo

	aCOLS[1][nUsado+1] := .F.
	DbSelectArea("ZZA")
	DbSetOrder(1) // ZZA_FILIAL + ZZA_DOC
	cDoc := GetSx8Num("ZZA","ZZA_DOC")

    While ZZA->( DbSeek( xFilial( "ZZA" ) + cDoc ) )
		ConfirmSX8()
		cDoc := GetSx8Num( "ZZA", "ZZA_DOC" )
    EndDo
	cUser := AllTrim(SubStr(cUsuario,7,15))
	dData := Date()
	cLocal := Space( Len( ZZA->ZZA_LOCAL ) )
	cEnder := Space( Len( ZZA->ZZA_LOCALI ) )
	nLinGetD := ""

	RegToMemory( "ZZA", .T. )

	// ##################################################################################################################
	// Alteração realizada por Harald Hans Löschenkohl                                                                 ##
	// Conforme solicitação via e-mail da KLL, foi solicitado que na inclusão o campo ZZA_DATPRV ficasse em branco     ##
	// ##################################################################################################################
    For nx := 1 to Len(aCols)
		aCols[nx,nDatprv] := Ctod("  /  /    ")
    Next nx

	cTitulo := "Solicitações Manual"
	aC := {}
	// aC[n,1] = Nome da Variavel Ex.:"cCliente"
	// aC[n,2] = Array com coordenadas do Get [x,y], em
	// Windows estao em PIXEL
	// aC[n,3] = Titulo do Campo
	// aC[n,4] = Picture
	// aC[n,5] = Validacao
	// aC[n,6] = F3
	// aC[n,7] = Se campo e' editavel .t. se nao .f.
    #IFDEF WINDOWS
	AADD(aC,{"dData"  ,{15,10} ,"Data",,,,.F.})
	AADD(aC,{"cUser"  ,{15,70} ,"Usuário",,,,.F.})
	AADD(aC,{"cDoc"   ,{15,180},"Doc","@!",,,.F.})
	AADD(aC,{"cLocal" ,{15,260},"Local Necessidade","@!","ExistCpo('NNR',cLocal)","NNR",.T.})
	AADD(aC,{"cEnder" ,{15,340},"Endereço","@!","U_k109VEnd()","SBE",.T.})
    #ENDIF
	aR := {}
	// aR[n,1] = Nome da Variavel Ex.:"cCliente"
	// aR[n,2] = Array com coordenadas do Get [x,y], em
	// Windows estao em PIXEL
	// aR[n,3] = Titulo do Campo
	// aR[n,4] = Picture
	// aR[n,5] = Validacao
	// aR[n,6] = F3
	// aR[n,7] = Se campo e' editavel .t. se nao .f.
	AADD(aR,{"nLinGetD"	,{120,10},"KLL"	,,,,.F.})

        #IFDEF WINDOWS
	aCGD := {44,25,118,315}
        #ENDIF

	// http://tdn.totvs.com/pages/releaseview.action?pageId=6814982
            If Modelo2( cTitulo, aC, aR, aCGD, nOpcx, "U_LFA109VLL()"/*cLinhaOk*/, /*cTudoOk*/ "U_LFA109TOK()", /*aGetsD*/, /*bF4*/, /*cIniCpos*/, 999/*nMax*/, /*aCordW*/, /*lDelGetD*/, .T./*lMaximazed*/, /*aButtons*/ )

		GravaZZC()

            Else

		RollBackSx8()

            Endif


Return()


/*/{Protheus.doc} LFA109VL
//Validacoes ressuprimebnto manual
@type function
@author Celso Rene
@since 18/06/2019
@version P12.1.17
@return null
/*/
User Function LFA109VL()

	Local 	 lRet     := .T.
	Local 	 cProd    := ""
	Local 	 cOpRef   := ""
	Local	 cAliAtu  := ""
	Local 	 cUsuOk   := ""
	Local 	 aArea    := {}
	Local 	 aTamD4OP := {}
	Local	 nPos     := 0
	Local    nTamOPRef:= TamSX3("ZZA_OPREFE")[1]
	Local    nPosProd := aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_PRODUT"})
	Local    nPosQuant:= aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_QUANT"})
	Local    nPosDat  := aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_DATNES"})
	//Local nPosOPRef := aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_OPREFE"})


    If !aCols[n][Len(aHeader)+1]

        If aCols[n][nPosQuant] <= 0
			MsgAlert( "É obrigatório que seja informada uma Quantidade maior do que zero.", "Informe uma Quantidade!" )
			lRet := .F.
        EndIf

        If Empty( aCols[n][nPosProd] )
			MsgAlert( "É obrigatório que seja informado um Produto.", "Informe um Produto!" )
			lRet := .F.
        EndIf

        If (Empty(aCols[n][nPosDat]) .or. aCols[n][nPosDat] < dDataBase )
			MsgAlert( "É obrigatório que seja informado data de previsão de entrega.", "Data Inválida!" )
			lRet := .F.
        EndIf


        If !Empty( cAliAtu )
			DbSelectArea( cAliAtu )
        EndIf

    EndIf // If !Empty( aCols[n][nPosOPRef] )


Return( lRet )


/*/{Protheus.doc} LFA109TOK
//Ressuprimento Manual - validacao TOK
@type function
@author Celso Rene
@since 18/06/2019
@version P12.1.17
@return null
/*/
User Function LFA109TOK()

	Local _lRet := .T.
	Local nx

    For nx := 1 to Len(aCols)
		// Se não está deletada a linha irá gravar
        If aCols[nx][Len(aHeader)+1]

			Loop

        EndIf

		_cProduto  := PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] )
		_cLocOrig  := Alltrim(Posicione("SB1", 1, xFilial("SB1") + PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] ), "B1_LOCPAD"))

		//SALDOS NA ORIGEM
		DbSelectArea("SB2")
		dbsetorder(1)
        If DbSeek( xFilial("SB2") + PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] ) + _cLocOrig )
			nSaldoOr := SB2->B2_QATU
        Else
			nSaldoOr := 0
        EndIf

		//POSICIONANDO PRODUTO
		dbselectarea("SB1")
		dbsetorder(1)
		dbseek(xFilial("SB1") + PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] ) )

		//cDesProd :=	Alltrim( SB1->B1_DESC )
		cLocaliz := SB1->B1_LOCALIZ			//ALTERAÇÃO RAFAEL SCHEIBLER - 26/02/2019

		//SALDOS NO DESTINO - UTILIZAR A SBF PARA VERIFICAÇÃO, CASO CONTROLE ENDEREÇO
		nQDispLoc := 0

		_cOpcao    := "2" 	// 1=Nenhuma, 2=Req WMS
		_cProduto  := PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] )
		_nQuant    := aCols[nx,nQuant]
		_cLocOrig  := Alltrim(Posicione("SB1", 1, xFilial("SB1") + _cProduto, "B1_LOCPAD"))
		_cLocdest  := cLocal
		_cEndereco := PADR( cEnder , TAMSX3("C0_LOCALIZ")[1] )

		_cEndReq 	:= ""
		_cEstFis 	:= ""
		_cServReq	:= ""

		dbSelectArea("SB5")
		SB5->(dbSetOrder(1))
        If SB5->(dbSeek(xFilial("SB5")+_cProduto))
			_cEndReq  := SB5->B5_ENDREQ
			_cEstFisP := SB5->B5_CODZON

			// Se o endereco nao estiver vazio, busca a estrutura fisica
            If !Empty(_cEndReq)
				dbSelectArea("SBE")
				SBE->(dbSetOrder(1))
                If SBE->(dbSeek(xFilial("SBE")+_cLocOrig+_cEndReq))
					_cEstFis := SBE->BE_ESTFIS
                EndIf
            EndIf

			_cServReq := SB5->B5_SERVREQ

        EndIf

		lApanhe := .F.

		//Procuro o Apanhe na SX5
		DBSelectArea("SX5")
		DBSetOrder(1)
        IF DBSeek(xFilial("SX5")+"L6"+_cServReq)

            IF "DLAPANHE()" $ SX5->X5_DESCRI
				lApanhe := .t.
            ENDIF

        ENDIF

        if lApanhe

			_lRet := .F.

			//Serv x Tarefa
			DBSelectArea("DC5")
			DBSetOrder(1)

            IF DBSeek(xFilial("DC5")+_cServReq) //DC5_FILIAL+DC5_SERVIC+DC5_ORDEM >> SÓ TEM UM ITEM

				//Tarefa x Ativid
				DBSelectArea("DC6")
				DBSetOrder(1)
                IF DBSeek(xFilial("DC6")+DC5->DC5_TAREFA) // SÓ TEM UM ITEM

					_lRet := .T.

                ENDIF //DC6

            ENDIF


        elseIf(lApanhe == .F. .or. _lRet == .F. )

			MsgAlert("Problema ao processar apanhe para a linha: " + cValtoChar(nx) +" referente a solicitação manual, verifique o produto: " +;
			Alltrim(_cProduto)  + " - cadastro complemento do produto - serviço WMS.","# Processamento apanhe - Gera DCF!" )

			_lRet := .F.
			nx := Len(aCols) + 1


        EndIf //lapanhe


    Next nx


Return(_lRet )



/*/{Protheus.doc} k109VEnd
//Ressuprimento Manual - Validando Local + Endereco informado no cabec do Ressuprimento
@type function
@author Celso Rene
@since 18/06/2019
@version P12.1.17
@return null
/*/
User Function k109VEnd()

	Local _lRet := .T.

	dbSelectArea("SBE")
	dbSetOrder(1) //BE_FILIAL+BE_LOCAL+BE_LOCALIZ+BE_ESTFIS
	dbSeek(xFilial("SBE") + cLocal + cEnder)
    If !( Found() .and. SBE->BE_STATUS <> "3" )
		_lRet := .F.
		MsgAlert("Não localizado registro, conforme Local e Endereço informado!","# Endereço não localizado!")
    EndIf


Return(_lRet )


/*/{Protheus.doc} LFA109TOK
//Ressuprimento Manual - Grava ZZC + CriaDCF + SDB - disparo servico WMS
@type function
@author Celso Rene
@since 18/06/2019
@version P12.1.17
@return null
/*/
Static Function GravaZZC()

Local nx

    For nx := 1 to Len(aCols)
		// Se não está deletada a linha irá gravar
        If aCols[nx][Len(aHeader)+1]

			Loop

        EndIf

		_cProduto  := PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] )
		_cLocOrig  := Alltrim(Posicione("SB1", 1, xFilial("SB1") + PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] ), "B1_LOCPAD"))

		//SALDOS NA ORIGEM
		DbSelectArea("SB2")
		dbsetorder(1)
        If DbSeek( xFilial("SB2") + PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] ) + _cLocOrig )
			nSaldoOr := SB2->B2_QATU
        Else
			nSaldoOr := 0
        EndIf

		//POSICIONANDO PRODUTO
		dbselectarea("SB1")
		dbsetorder(1)
		dbseek(xFilial("SB1") + PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] ) )

		//cDesProd :=	Alltrim( SB1->B1_DESC )
		cLocaliz := SB1->B1_LOCALIZ			//ALTERAÇÃO RAFAEL SCHEIBLER - 26/02/2019

		//SALDOS NO DESTINO - UTILIZAR A SBF PARA VERIFICAÇÃO, CASO CONTROLE ENDEREÇO
        IF cLocaliz <> "S"

			DbSelectArea("SB2")
			dbsetorder(1)
            If DbSeek(xFilial("SB2") + SB1->B1_COD + _cLocOrig )
				nQDispLoc := SaldoSB2()
            Else
				nQDispLoc := 0
            EndIf

        ELSE

			//Retorna o valor Total da SBF para o LOCAL + PRODUTO + ENDEREÇO
			nQDispLoc := 0 //SaldoSBF()

        ENDIF

		_cOpcao    := "2" 	// 1=Nenhuma, 2=Req WMS
		_cProduto  := PADR( aCols[nx,nProdut]  , TAMSX3("B1_COD")[1] )
		_nQuant    := aCols[nx,nQuant]
		_cSolicit  := cUser
		_nsaldoOr  := nSaldoOr
		_cDoc      := cDoc
		////_nRecno	  := aVetor[nVetor,P_REC_ZZA]
		_cUM		= Alltrim(Posicione("SB1", 1, xFilial("SB1") + _cProduto, "B1_UM"))
		_nQtdpc    := Posicione("SB2", 1, xFilial("SB2") + _cProduto + _cLocOrig, "B2_SALPEDI")
		_cLocOrig  := Alltrim(Posicione("SB1", 1, xFilial("SB1") + _cProduto, "B1_LOCPAD"))
		_cLocdest  := cLocal
		_cLote     := ""
		_cSubLote  := ""
		_cNumSerie := ""
		_cEndereco := PADR( cEnder , TAMSX3("C0_LOCALIZ")[1] )
		_cEndOrig  := "" //PADR( aVetor[nVetor,P_END_ORIG] , TAMSX3("C0_LOCALIZ")[1] )
		_lReservar := .F.
		_cOpRefe   := aCols[nx,nOpRefer]

		_cEndReq 	:= ""
		_cEstFis 	:= ""
		_cServReq	:= ""
		_cDoctoDCF 	:= GetSX8Num('DCF','DCF_DOCTO')
		_nPosDCF    	:= 0

		DBSelectArea("DCF")
		dbOrderNickName("DCFDOC")
		MsSeek(xFilial("DCF")+_cDoctoDCF)

		While Found()
			If ( __lSx8 )
				ConfirmSx8()
			EndIf
			// Se já existe essa numeração, deverá pegar um novo
			_cDoctoDCF := GetSX8Num('DCF','DCF_DOCTO')
			MsSeek(xFilial("DCF")+_cDoctoDCF)
		EndDo

		//Rafael Scheibler - 27/02/2019 - Opção especial para KLL
		dbSelectArea("SB5")
		SB5->(dbSetOrder(1))
        If SB5->(dbSeek(xFilial("SB5")+_cProduto))
			_cEndReq  := SB5->B5_ENDREQ
			_cEstFisP := SB5->B5_CODZON

			// Se o endereco nao estiver vazio, busca a estrutura fisica
            If !Empty(_cEndReq)
				dbSelectArea("SBE")
				SBE->(dbSetOrder(1))
                If SBE->(dbSeek(xFilial("SBE")+_cLocOrig+_cEndReq))
					_cEstFis := SBE->BE_ESTFIS
                EndIf
            EndIf

			_cServReq := SB5->B5_SERVREQ
        EndIf

		lApanhe := .f.

		//Procuro o Apanhe na SX5
		DBSelectArea("SX5")
		DBSetOrder(1)
        IF DBSeek(xFilial("SX5")+"L6"+_cServReq)

            IF "DLAPANHE()" $ SX5->X5_DESCRI
				lApanhe := .t.
            ENDIF

        ENDIF

        if lApanhe

			//verificando necessidade -
            If (aCols[nx,nDatnes] <= dDataBase )

                Begin Transaction

					//Serv x Tarefa
					DBSelectArea("DC5")
					DBSetOrder(1)

                    IF DBSeek(xFilial("DC5")+_cServReq) //DC5_FILIAL+DC5_SERVIC+DC5_ORDEM >> SÓ TEM UM ITEM

						//Tarefa x Ativid
						DBSelectArea("DC6")
						DBSetOrder(1)
                        IF DBSeek(xFilial("DC6")+DC5->DC5_TAREFA) // SÓ TEM UM ITEM

							_cAtivid := DC6->DC6_ATIVID
							_cTarefa := DC6->DC6_TAREFA
							_nOrdST	 := DC6->DC6_ORDEM //Ordem do Serviço e Tarefa sempre são 01

                        ENDIF //DC6

                    ENDIF


					//Extraido do WMSA500
					// Matriz para criacao da DCF -- idem ao processo manual de requisição x wms
					aParam150     := Array(32)
					aParam150[01] := _cProduto
					aParam150[02] := _cLocOrig
					aParam150[03] := _cDoctoDCF
					aParam150[05] := ""
					aParam150[06] := _nQuant
					aParam150[07] := dDatabase
					aParam150[09] := _cServReq
					aParam150[17] := "SD4"
					aParam150[18] := ""//cLote
					aParam150[19] := ""//cSubLote
					aParam150[26] := _cEndReq
					aParam150[27] := _cEstFis
					CriaDCF('SD4',,,,aParam150,@_nPosDCF)

					//End Transaction

					ConfirmSx8()

					DbSelectArea("ZZA")
					DbSetOrder(1)

					Reclock("ZZA",.T.)
					ZZA->ZZA_FILIAL	:= xfilial("ZZA")
					ZZA->ZZA_DATA	:= dData
					ZZA->ZZA_DOC	:= cDoc
					ZZA->ZZA_DOCDCF	:= _cDoctoDCF
					ZZA->ZZA_PRODUT	:= aCols[nx,nProdut]
					ZZA->ZZA_LOCAL	:= cLocal
					ZZA->ZZA_QUANT	:= _nQuant
					ZZA->ZZA_DATPRV	:= aCols[nx,nDatprv]
					ZZA->ZZA_STATUS	:= "T"  //Pre transf. gerada
					ZZA->ZZA_USUARI	:= cUser
					ZZA->ZZA_DATNES	:= aCols[nx,nDatnes]
					ZZA->ZZA_OPREFE	:= aCols[nx,nOpRefer]
					ZZA->ZZA_LOCALI  := cEnder
					ZZA->(MsUnlock())

					//Disparo automático da tarefa
					U_DISPSRV(.F.,_nPosDCF)

					//Gravação do Registro conforme os apanhes gerados na rotina CRIADCF
					DBSelectArea("DCF")
					DBGoTo(_nPosDCF)

					DBSelectArea("SDB")

					SET FILTER TO DB_IDDCF == DCF->DCF_ID .AND. DB_ORIGEM == DCF->DCF_ORIGEM .AND. DB_DOC = DCF->DCF_DOCTO
					SDB->(DBGotop())

                    While SDB->(!eof())

						//Efetuo a gravação do registro
						RecLock("ZZC",.T.)
						ZZC->ZZC_FILIAL := xfilial("ZZC")
						ZZC->ZZC_LOCORI := _cLocOrig
						ZZC->ZZC_ENDORI := SDB->DB_LOCALIZ //cEndOrig
						ZZC->ZZC_LOCDES := _cLocdest
						ZZC->ZZC_PRODUT := _cProduto
						ZZC->ZZC_QTDPC  := 0 //_nQtdpc
						ZZC->ZZC_DTPRVE := Date()
						ZZC->ZZC_QTRANS := SDB->DB_QUANT
						ZZC->ZZC_NUMSER := _cNumSerie
						ZZC->ZZC_LOTECT := SDB->DB_LOTECTL //O cria DCF é quem faz a escolha dos lotes ...
						ZZC->ZZC_NUMLOT := _cSubLote
						ZZC->ZZC_LOCALI := _cEndereco
						ZZC->ZZC_STATUS := "W" //Disparado Serviço WMS (ajustada legenda)
						ZZC->ZZC_RESERV := "" //_cNumRes
						ZZC->ZZC_DOCDCF := _cDoctoDCF//RECEBE O NRO DO DOCUMENTO GERADO PELA DCF
						ZZC->ZZC_OPREFE := _cOpRefe
						ZZC->(MsUnlock())

						SDB->(DBSkip())


                    EndDo

					//Removo o Filtro da SDB
					DBSelectArea("SDB")
					SET FILTER TO

                End Transaction


            Else //nao gerou servico DCF conforme necessidade

				//guardando informacoes para servico ser executado na rotina KLLA106.prw
				Reclock("ZZA",.T.)
				ZZA->ZZA_FILIAL	:= xfilial("ZZA")
				ZZA->ZZA_DATA	:= dData
				ZZA->ZZA_DOC	:= cDoc
				ZZA->ZZA_DOCDCF	:= ""
				ZZA->ZZA_PRODUT	:= aCols[nx,nProdut]
				ZZA->ZZA_LOCAL	:= cLocal
				ZZA->ZZA_QUANT	:= _nQuant
				ZZA->ZZA_DATPRV	:= aCols[nx,nDatprv]
				ZZA->ZZA_STATUS	:= "A"  //Aguardando
				ZZA->ZZA_USUARI	:= cUser
				ZZA->ZZA_DATNES	:= aCols[nx,nDatnes]
				ZZA->ZZA_OPREFE	:= aCols[nx,nOpRefer]
				ZZA->ZZA_LOCALI  := cEnder
				ZZA->(MsUnlock())

            EndIf


        Else

			MsgAlert("Não processou apanhe para a linha: " + cValtoChar(nx) +" referente a solicitação manual, verifique cadastro " +;
			"complemento do produto: "+ Alltrim(_cProduto)  + " - serviço WMS.","# Não gerou DCF!" )

			dbSelectArea("ZZC")
			RollBackSx8()
			DisarmTransaction()


        EndIf //lapanhe


    Next nx

	MsgInfo( "Operação finalizada!!!", "Gestão de Ressuprimento Manual" )


Return()


/*/{Protheus.doc} LegenZZA
Legendas - Tela ZZA
@author Celso Rene
@since 18/06/2019
@version 1.0
@type function
/*/
User Function LegenZZA()

	BrwLegenda("Legendas - # Ressuprimento Manual","Legenda",{{"ENABLE"    ,"Gerou pré Trans. DCF"},;
	{"DISABLE"    ,"Não gerou pré Trans. DCF"}})

Return()
