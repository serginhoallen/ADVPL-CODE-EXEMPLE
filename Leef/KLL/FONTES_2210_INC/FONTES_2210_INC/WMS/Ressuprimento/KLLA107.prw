#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'msgraphi.ch'

#DEFINE  ENTER CHR(13)+CHR(10)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KLLA107   º Autor ³ Rodrigo C. Solutio º Data ³  28/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ tela para transferencias de material do Local Padrão do    º±±
±±º          ³ Produto para ressuprir os outros Almoxarifados             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User function KLLA107T( lConfTransferencia )

	Local cTitulo   := 'Transferências de Almoxarifados'
	Local cEndOri   := ''
	Local cArq		:= ''
	Local cOpRefer	:= ''
	Local cPctQTrans := PesqPict( "ZZC", "ZZC_QTRANS" )
	Local nTamLocal := TamSX3("D3_LOCAL")[1]
	Local nTamEnder := TamSX3("D3_LOCALIZ")[1]
	Local nTamLote  := TamSX3("D3_LOTECTL")[1]
	Local nTamNuLot := TamSX3("D3_NUMLOTE")[1]
	Local nI
	Local nReg		:= 0
	Local nOpcao	:= 0
	Local cFilSB2
	Local oDlg      := Nil
	Local lMark     := .T.
	Local lSaldoSemR:= .T.
	Local lErroSC0  := .F.
	Local oChk      := Nil
	Local cDocto    := ""
	Local _aTransfer:= {}
	Local cAlmOri, cDescrOri, cUmOri, nQtde, nQtde2, cUmDest, cProximo, cNumSeri, cLoteCtl, cNumLote, cLocaliz

	Private oOk     := LoadBitmap( GetResources(), "CHECKED" )
	Private oNo     := LoadBitmap( GetResources(), "UNCHECKED" )
	Private cFilial := ""

	Private lChk    := .T.
	Private oLbx    := Nil
	Private aVetor  := {}
	Private nQtrans := 0

	DEFAULT lConfTransferencia := .F.

	lMsErroAuto := .F.
	cFilSB2 := xFilial( "SB2" )

	_cQuery := "Select * From "+RetSqlName("ZZC")+" where D_E_L_E_T_ <> '*' AND ZZC_STATUS = 'N' "
	_cQuery += SFFilQuZZC()
	DbUseArea(.t.,"TOPCONECT",TcGenQry(,,_cQuery),"ZZCQ",.f.,.f.)

	Dbselectarea("ZZCQ")

	Procregua(10)
	//+-------------------------------------+
	//| Carrega o vetor conforme a condicao |
	//+-------------------------------------+
    While !Eof()

		cDesProd :=	AllTrim(Posicione('SB1', 1, xFilial('SB1') + ZZCQ->ZZC_PRODUT, 'B1_DESC'))

		nQtrans	:= ZZCQ->ZZC_QTRANS
		nQDispon := 0
		DbSelectArea("SB2")

        If DbSeek( xFilial("SB2") + ZZCQ->ZZC_PRODUT + ZZCQ->ZZC_LOCORI )

            // ###################################################################
			// Se tem Reserva, deverá incluir a quantidade no Saldo do Produto. ##
			// ###################################################################
            If !Empty( ZZCQ->ZZC_RESERV )
				lSaldoSemR := .F.
            Else
			    // #########################################
                // Esse é o valor padrão usado na rotina. ##
                // #########################################
				lSaldoSemR := .T.
            EndIf

			nQDispon := SaldoSB2(/*lNecessidade*/, .F./*lEmpenho*/, /*dDataFim*/, /*lConsTerc*/, /*lConsNPT*/, /*cAliasSB2*/, /*nQtdEmp*/, /*nQtdPrj*/, lSaldoSemR )

			// Jorge Alberto - Solutio - 31/01/2019 - Conforme orientação do Elisando via skype, foi comentada a chamada da
			// função padrão para pegar o que já está gravado na pre transferencia.
			//If ZZCQ->ZZC_QTRANS > nQDispon
			//     nQtrans := nQDispon
			//EndIf
        EndIf

        aAdd( aVetor, { lMark                    ,;
                        AllTrim(ZZCQ->ZZC_LOCDES),;
                        ZZCQ->ZZC_PRODUT         ,;
                        AllTrim(cDesProd)        ,;
                        nQDispon                 ,;
                        SB2->B2_SALPEDI          ,;
                        ZZCQ->ZZC_DTPRVE         ,;
                        nQtrans                  ,;
                        ZZCQ->R_E_C_N_O_         ,;
                        ""                       ,;
                        ZZCQ->ZZC_LOCORI         ,;
                        ZZCQ->ZZC_ENDORI         ,;
                        ZZCQ->ZZC_NUMSER         ,;
                        ZZCQ->ZZC_LOTECT         ,;
                        ZZCQ->ZZC_LOCALI         ,;
                        ZZCQ->ZZC_DOCZZA         ,;
                        ZZCQ->ZZC_RESERV         ,;
                        ZZCQ->ZZC_NUMLOT 		 ,;
                        ZZCQ->ZZC_OPREFE 		 })

		dbselectarea("ZZCQ")
		dbskip()

		incproc()
    Enddo

	dbselectarea("ZZCQ")
	dbclosearea()

	//+-----------------------------------------------+
	//| Monta a tela para usuario visualizar consulta |
	//+-----------------------------------------------+
    If Len( aVetor ) == 0
		Aviso( cTitulo, "Nao existem registros a consultar para que seja feita a Tranferência.", {"Ok"} )
		Return
    Endif

	DEFINE MSDIALOG oDlg1 TITLE "Transferência de Almoxarifados" FROM 0,0 TO 500,1000 PIXEL

	@ 005,005 LISTBOX oLbx FIELDS HEADER "", "Local Destino", "Produto","Descrição", "Saldo loc padr.", "Saldo PC", "Previsão de entrega", "Qtd Transf", "Doc", "OP Refer";
	SIZE 495,180 OF oDlg PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],oLbx:Refresh())

	oLbx:SetArray( aVetor )
	oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),;
						aVetor[oLbx:nAt,2],;
						aVetor[oLbx:nAt,3],;
						aVetor[oLbx:nAt,4],;
						Transform(aVetor[oLbx:nAt,5], cPctQTrans ),;
						aVetor[oLbx:nAt,6],;
						stod(aVetor[oLbx:nAt,7]),;
						aVetor[oLbx:nAt,8],;
						aVetor[oLbx:nAt,16],;
						aVetor[oLbx:nAt,19]}}

	@ 200,010 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg1 ON CLICK(aEval(aVetor,{|x| x[1]:=lChk}),oLbx:Refresh())
	@ 220,015 Button "Lista Transf" Size 037,012 PIXEL OF oDlg1 ACTION(U_KLLA107R(lChk))
    If lConfTransferencia
		@ 220,055 Button "Gera Transf" Size 037,012 PIXEL OF oDlg1 ACTION(oDlg1:End(), nOpcao := 1)
    EndIf
	@ 220,095 Button "Sair" Size 037,012 PIXEL OF oDlg1 ACTION(oDlg1:End(), nOpcao := 2)

	ACTIVATE MSDIALOG oDlg1 CENTERED

    If nOpcao <> 1
		Return
    EndIf

	DbSelectArea("SC0")
	DbSetOrder(1) // C0_FILIAL + C0_DOCRES

	cArq := AllTrim( GetTempPath() )

    For nI := 1 To Len(aVetor)

		lMark := aVetor[nI,1]

        If lMark

            BEGIN TRANSACTION

			/*
							1      2                          3                 4                 5         6                7                 8       9      10 11               12               13               14               15               16                17                18				19
			aAdd( aVetor, { lMark, alltrim(ZZCQ->ZZC_LOCDES), ZZCQ->ZZC_PRODUT,alltrim(cDesProd), nQDispon, SB2->B2_SALPEDI, ZZCQ->ZZC_DTPRVE, nQtrans,nRecno,"",ZZCQ->ZZC_LOCORI,ZZCQ->ZZC_ENDORI,ZZCQ->ZZC_NUMSER,ZZCQ->ZZC_LOTECT,ZZCQ->ZZC_LOCALI,ZZCQ->ZZC_DOCZZA, ZZCQ->ZZC_RESERV, ZZCQ->ZZC_NUMLOT, ZZCQ->ZZC_OPREFE })
			*/
                cCodPro     := aVetor[nI,3]
                cLocDest    := aVetor[nI,2]
                cAlmOri     := aVetor[nI,11]
                cEndOri     := aVetor[nI,12]
                cNumSeri    := AllTrim( aVetor[nI,13] )
                cLoteCtl    := AllTrim( aVetor[nI,14] )
                cNumLote    := AllTrim( aVetor[nI,18] )
                cOpRefer    := AllTrim( aVetor[nI,19] )//Posicione("ZZA",1,xFilial("ZZA")+aVetor[nI,16]+aVetor[nI,3],"ZZA_OPREFE" )

                // Jorge Alberto - Solutio - 09/11/2018 - A data do Vencimento deverá ser a mesma do Lote selecionado
                If Empty( cLoteCtl )
                    dVctoLote := dDataBase
                Else
                    // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
                    dVctoLote := Posicione("SB8",3, xFilial("SB8") + cCodPro + PadR(cAlmOri,nTamLocal,"") + PadR(cLoteCtl,nTamLote,""), "B8_DTVALID" )
                EndIf
			/*
			MsgInfo("Produto: " + cCodPro + ENTER +;
					"Almox Origem: " + PadR(cAlmOri,nTamLocal,"") + ENTER +;
					"Lote: " + PadR(cLoteCtl,nTamLote,"") + ENTER +;
					"Validade: " + DtoC( dVctoLote ) ) */

			cLocaliz    := AllTrim( aVetor[nI,15] )
			nQtde       := aVetor[nI,8]
			nQtde2      := 0
			lErroSC0    := .F.

			// Caso tenha Reserva ( SC0 ) deverá excluir antes de fazer a Transferência
                If !Empty( aVetor[nI,17] )

				SC0->( DbSeek( xFilial("SC0") + aVetor[nI,17] ) )

                    If !a430Reserv( {3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES, SC0->C0_OBS},;
							SC0->C0_NUM,;
							SC0->C0_PRODUTO,;
							SC0->C0_LOCAL,;
							SC0->C0_QUANT,;
					   		{SC0->C0_NUMLOTE, SC0->C0_LOTECTL, SC0->C0_LOCALIZ, SC0->C0_NUMSERI};
					  	   )
					MsgInfo( "Não foi possível excluir a Reserva número " + aVetor[nI,17], "Gestão de Ressuprimento")
					DisarmTransaction()
					lErroSC0 := .T.
                        EndIf
                EndIf

                If !lErroSC0

				cDocto := Criavar("D3_DOC")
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

				_aTransfer := {}
				aItem := {}

				AADD( _aTransfer, { cDocto, dDataBase } )

				SB1->(MsSeek(xFilial("SB1")+cCodPro))
				cDescrOri   := SB1->B1_DESC
				cUmOri      := SB1->B1_UM
				cDescrDest  := SB1->B1_DESC
				cUmDest     := SB1->B1_UM

				cProximo    := ProxNum()

	            // ################ ATENÇÃO ################
	            // no link abaixo está a documentação de como usar o execauto do MATA261 no P12 com campos e valores.
				// http://tdn.totvs.com/pages/releaseview.action?pageId=317318163
				// ################ ATENÇÃO ################

				//Origem
				aAdd(aItem, {"D3_COD"    , cCodPro,	 					NIL } )
				aAdd(aItem, {"D3_DESCRI" , cDescrOri, 					NIL } )
				aAdd(aItem, {"D3_UM"     , cUmOri,	   					NIL } )
				aAdd(aItem, {"D3_LOCAL"  , PadR(cAlmOri,nTamLocal,""),	NIL } )
				aAdd(aItem, {"D3_LOCALIZ", PadR(cEndOri,nTamEnder,""),	NIL } )
				//Destino
				aAdd(aItem, {"D3_COD"    , cCodPro,				  		NIL } )
				aAdd(aItem, {"D3_DESCRI" , cDescrDest,					NIL } )
				aAdd(aItem, {"D3_UM"     , cUmDest,				  		NIL } )
				aAdd(aItem, {"D3_LOCAL"  , PadR(cLocDest,nTamLocal,""),	NIL } )
				aAdd(aItem, {"D3_LOCALIZ", PadR(cLocaliz,nTamEnder,""),	NIL } )
				// Outros
				aAdd(aItem, {"D3_NUMSERI", cNumSeri,					NIL } )
				aAdd(aItem, {"D3_LOTECTL", PadR(cLoteCtl,nTamLote,""),	NIL } )
				aAdd(aItem, {"D3_NUMLOTE", PadR(cNumLote,nTamNuLot,""),	NIL } )
				// Jorge Alberto - Solutio - 09/11/2018 - Gravar a data do vencimento do Lote e não a data do dia.
				aAdd(aItem, {"D3_DTVALID", dVctoLote,					NIL } )
				aAdd(aItem, {"D3_POTENCI", 0,							NIL } )
				aAdd(aItem, {"D3_QUANT"  , nQtde,						NIL } )
				aAdd(aItem, {"D3_QTSEGUM", nQtde2,						NIL } )
				aAdd(aItem, {"D3_ESTORNO", "N",					   		NIL } )
				aAdd(aItem, {"D3_NUMSEQ" , cProximo,					NIL } )
				aAdd(aItem, {"D3_LOTECTL", PadR(cLoteCtl,nTamLote,""),	NIL } )
				// Jorge Alberto - Solutio - 09/11/2018 - Gravar a data do vencimento do Lote e não a data do dia.
				aAdd(aItem, {"D3_DTVALID", dVctoLote,					NIL } )
				aAdd(aItem, {"D3_ITEMGRD", "",							NIL } )
				aAdd(aItem, {"D3_OBSERVA", "Movimento por Ressuprimento",NIL } )
				// Jorge Alberto - Solutio - 31/10/2018 - Gravar a OP na Movimentação.
				aAdd(aItem, {"D3_OPREFER", cOpRefer,					NIL } )

				aAdd(_aTransfer,aItem)

	            // O loop abaixo é para mostrar uma mensagem com o conteúdo que será enviado para o MATA261.
	            /*
	            cMsg := ""
                    For nReg := 1 To Len( _aTransfer )

	           		cMsg += IIF( nReg == 1, "Cabecalho ", "Item " + StrZero( nReg-1, 3 ) ) + ENTER

                        For nItem := 1 To Len( _aTransfer[ nReg ] )

	           			cMsg += "Posição " + StrZero( nItem, 2 ) + ": "
                            If ValType( _aTransfer[ nReg, nItem ] ) == "C"
	            			cMsg += _aTransfer[ nReg, nItem ] + ENTER
                            ElseIf ValType( _aTransfer[ nReg, nItem ] ) == "N"
	            			cMsg += cValToChar( _aTransfer[ nReg, nItem ] ) + ENTER
                            ElseIf ValType( _aTransfer[ nReg, nItem ] ) == "D"
	            			cMsg += DtoC( _aTransfer[ nReg, nItem ] ) + ENTER
                            ElseIf ValType( _aTransfer[ nReg, nItem ] ) == "A"

	           				cMsg += "Campo " + PadR( _aTransfer[ nReg, nItem, 1 ], 10, "" ) + " => "
                                If ValType( _aTransfer[ nReg, nItem, 2 ] ) == "C"
	           					cMsg += _aTransfer[ nReg, nItem, 2 ] + ENTER
                                ElseIf ValType( _aTransfer[ nReg, nItem, 2 ] ) == "N"
	           					cMsg += cValToChar( _aTransfer[ nReg, nItem, 2 ] ) + ENTER
                                ElseIf ValType( _aTransfer[ nReg, nItem, 2 ] ) == "D"
	           					cMsg += DtoC( _aTransfer[ nReg, nItem, 2 ] ) + ENTER
                                EndIf

                            EndIf

                        Next
	            	cMsg += ENTER

                    Next
	            cArq := cArq + AllTrim(cDocto)+".txt"
	            MemoWrit( cArq, cMsg )
	            ShellExecute ( "open", cArq, "/open", "", 1 ) // Abre na tela o arquivo TXT com as informações
	            */

                    lMsErroAuto := .F.
                    lMsHelpAuto := .F. // se igual a .T. nao aparecem os Avisos

                    MsExecAuto({|x,y| mata261(x,y)},_aTransfer,3)

                    If lMsErroAuto
                        If Aviso("Pergunta","Transferencia nao gerada para o Produto " + AllTrim( cCodPro ) + ". Deseja visualizar o log?",{"Nao","Sim"},1,"Atencao") == 2
                            MostraErro()
                        EndIf
                        // Desfaz a movimentação da Reserva
                        DisarmTransaction()
                    Else

                        dbselectarea("ZZC")
                        dbgoto(aVetor[nI,9])
                        Reclock("ZZC",.F.)
                        ZZC->ZZC_QTRANS := nQtde
                        ZZC->ZZC_STATUS := "T"
                        ZZC->ZZC_D3_DOC := cDocto
                        ZZC->ZZC_RESERV := ""
                        msunlock()

                        If !Empty( aVetor[nI,16] )
                            DbSelectArea("ZZA")
                            DbSetOrder(1) // ZZA_FILIAL + ZZA_DOC + ZZA_PRODUT
                            If DbSeek( xFilial("ZZA") + aVetor[nI,16] + cCodPro )
                                While ZZA->( !EOF() ) .And. ZZA->ZZA_FILIAL + ZZA->ZZA_DOC + ZZA->ZZA_PRODUT == xFilial("ZZA") + aVetor[nI,16] + cCodPro

                                    // Jorge Alberto - Solutio - 06/02/2019 - Incluida a condição do IF
                                    If ZZA->ZZA_OPREFE == cOpRefer
                                        Reclock("ZZA",.F.)
                                        If ZZA->ZZA_QUANT == 0
                                            ZZA->ZZA_STATUS := "E" // Transferencia Totalmente Gerada
                                        Else
                                            ZZA->ZZA_STATUS := "T" // Transferencia Gerada
                                        EndIf
                                        msunlock()
                                    EndIf

                                    ZZA->( DbSkip() )
                                EndDo
                            EndIf
                        EndIf
                    EndIf

                EndIf

            END TRANSACTION

            _aTransfer := {}
            aItem := {}

        EndIf

    Next

    If !lMsErroAuto
        msgInfo("Transferencia Efetuada !", "Gestão de Ressuprimento")
    EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KLLA107R  º Autor ³                   º Data ³ 04/07/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Lista de transferências			                          º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function KLLA107R(lChk)

    Private titulo      := "Lista de Transferências"
    Private lEnd       	:= .F.
    Private limite     	:= 220
    Private tamanho    	:= "M"
    Private cNomeProg  	:= "KLLA107R"
    Private nTipo       := 18
    Private aReturn     := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 2}
    Private cPerg       := "KLLA107R"
    Private m_pag      	:= 00
    Private wnrel      	:= "KLLA107R"
    Private cStartPath	:= AllTrim(GetSrvProfString("StartPath",""))
    Private cLogoSch	:= "lgrl01.bmp"
    Private oFontC 		:= TFont():New( "Arial",,12,,.T.,,,,,.F. )
    Private oFontN 		:= TFont():New( "Arial",,10,,.F.,,,,,.F. )
    Private nLinha		:= 510
    Private aDados 		:= {}

    oPrint := TAvPrinter():New( "Lista transferências" )

    oPrint:Setup()
    //oPrint:SetPortrait() 			//	Retrato
    oPrint:SetLandscape()			//	Paisagem
    oPrint:SetPaperSize(9)       	//	(DMPAPER_A4)

    //	Retorna a orientação (Retrato ou Paisagem) do objeto.
    //If oPrint:GetOrientation()	!= 1		//	1=Portrait (retrato) ou 2=Landscape (paisagem).
    //	oPrint:SetPortrait()
    //EndIf
    oPrint:SetLandscape()

    PrintCabec()
    QueryCons()

    ImpComp()

    oPrint:EndPage()

    oPrint:Preview()
    oPrint:End()
    MS_FLUSH()

Return(.T.)


Static Function PrintCabec()

    oPrint:StartPage()

    nCol :=  320
    m_pag := m_pag + 1
    oPrint:Box( 050, 035, 320, 3450)

    If File(cStartPath+cLogoSch)
        //ALT, LARG
        oPrint:SayBitmap( 060, 040, cLogoSch, 310, 250 )
    EndIf

    oPrint:Say( 060, 0050+nCol, AllTrim(SM0->M0_NOME)+' / '+AllTrim(SM0->M0_FILIAL), oFontN, 1400, CLR_BLACK )
    oPrint:Say( 120, 0050+nCol, 'SIGA / '+cNomeProg+'.prw' , oFontN, 1400, CLR_BLACK )
    oPrint:Say( 120, 3020     , 'DT.Ref.: ' + DtoC(Date()) , oFontN, 1400, CLR_BLACK )
    oPrint:Say( 180, 0050+nCol, 'Hora:  ' + Time() , oFontN, 1400, CLR_BLACK )
    oPrint:Say( 180, 3020     , 'Emissão: ' + DtoC(dDataBase) , oFontN, 1400, CLR_BLACK )
    oPrint:Say( 240, 0050+nCol, 'Página: ' + cValToChar( m_pag ) , oFontN, 1400, CLR_BLACK )

    //	L1    C1    L2    C2
    //oPrint:Box( 750, 035 ,  900, 2400 )
    oPrint:Box( 350, 0035,  500, 3450 )
    oPrint:Say( 370, 1550,  'Transferências',	oFontC, 1400, CLR_BLACK )

    oPrint:Say( 440, 0050,  'Loc dest',    		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 0310,  'End. Dest', 		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 0620,  'Produto',			oFontN, 1400, CLR_BLACK )
    // Jorge Alberto - Solutio - 30/11/2018 - Alterado alguns campos conforme solicitação do Elisandro.
	/*
	oPrint:Say( 440, 1440,  'Prev Entrega',		oFontN, 1400, CLR_BLACK )
	oPrint:Say( 440, 1690,  'Qtd Transf',  		oFontN, 1400, CLR_BLACK )
	oPrint:Say( 440, 1910,  'Serie',			oFontN, 1400, CLR_BLACK )
	*/
    oPrint:Say( 440, 1400,  'Qtd Transf',		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 1690,  'Serie',	  		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 1980,  'Loc Orig',			oFontN, 1400, CLR_BLACK )

    oPrint:Say( 440, 2210,  'End. Orig',		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 2470,  'Lote',		   		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 2790,  'Documento',		oFontN, 1400, CLR_BLACK )
    oPrint:Say( 440, 3120,  'Op. Referencia',	oFontN, 1400, CLR_BLACK )

Return()


Static Function QueryCons()

    Local nReg, nqTrans
    Local cLocdes, cProdut, cdtPrev, clocaliz, cNumSeri, cLoteCtl, cDoc, cLocOrig
    Local cOpRefer	:= ''

    nReg := 0

    For nReg := 1 To Len(aVetor)

        If aVetor[nReg,1] // Se está marcado

//                 1      2                          3                4                  5         6                 7                8       9      10 11               12               13               14               15               16
// aAdd( aVetor, { lMark, alltrim(ZZCQ->ZZC_LOCDES), ZZCQ->ZZC_PRODUT,alltrim(cDesProd), nQDispon, SB2->B2_SALPEDI, ZZCQ->ZZC_DTPRVE, nQtrans,nRecno,"",ZZCQ->ZZC_LOCORI,ZZCQ->ZZC_ENDORI,ZZCQ->ZZC_NUMSER,ZZCQ->ZZC_LOTECT,ZZCQ->ZZC_LOCALI,ZZCQ->ZZC_DOCZZA })
            cLocdes  := AllTrim( aVetor[nReg,2] )// + " - " + Left( AllTrim( Posicione( "NNR", 1, xFilial("NNR") + aVetor[nReg,2], "NNR_DESCRI" ) ), 15 )
            cProdut  := AllTrim( aVetor[nReg,3] ) + " - " + Left( aVetor[nReg,4], 20 )
            cdtPrev  := aVetor[nReg,7]
            nqTrans  := aVetor[nReg,8]
            cLocOrig := AllTrim( aVetor[nReg,11] )
            cEndOrig := AllTrim( aVetor[nReg,12] )// + " - " + Alltrim(Posicione("SBE", 1, xFilial("SBE") + aVetor[nReg,11] + aVetor[nReg,12], "BE_DESCRIC"))
            clocaliz := AllTrim( aVetor[nReg,15] )// + " - " + Left( Alltrim(Posicione("SBE", 1, xFilial("SBE") + aVetor[nReg,2] + aVetor[nReg,15], "BE_DESCRIC")), 15 )
            cNumSeri := AllTrim( aVetor[nReg,13] )
            cLoteCtl := AllTrim( aVetor[nReg,14] )
            cDoc	 := AllTrim( aVetor[nReg,16] )
            cOpRefer := AllTrim( aVetor[nReg,19] ) //Posicione("ZZA",1,xFilial("ZZA")+aVetor[nReg,16]+aVetor[nReg,3],"ZZA_OPREFE" )
            //DbSelectArea("SB2")
            //DbSeek(xFilial("SB2") + aVetor[nReg,3] + aVetor[nReg,2] )
            //nQDispon := SaldoSB2()
            //nSaldoPC := Posicione("SB2", 1, xFilial("SB2") + aVetor[nReg,3] + aVetor[nReg,2], "B2_SALPEDI")
            //  1      , 2      , 3      , 4      , 5       , 6       , 7       , 8   , 9       , 10      , 11
            Aadd(aDados, { cLocdes, cProdut, cdtPrev, nqTrans, clocaliz, cNumSeri, cLoteCtl, cDoc, cEndOrig, cOpRefer, cLocOrig } )

        EndIf
    Next

Return()


Static Function ImpComp()

    Local nX := 0
    Local cPctQTrans := PesqPict( "ZZC", "ZZC_QTRANS" )

    // Jorge Alberto - Solutio - 06/02/2019 - Conforme solicitação do Elisandro via skype, foi incluída a ordenação por Produto.
    aSort( aDados,,, {|x,y| x[2] < y[2] } )

    For nX := 1 To Len(aDados)

        If nLinha > 2400
            oPrint:EndPage()
            PrintCabec()
            nLinha := 510
        EndIf

        oPrint:Say( nLinha, 0050,  aDados[nX][01], 		   		oFontN, 1400, CLR_BLACK 	)	//	Local Destino
        oPrint:Say( nLinha, 0310,  aDados[nX][05], 		   		oFontN, 1400, CLR_BLACK 	)	//	Localização
        oPrint:Say( nLinha, 0620,  aDados[nX][02], 		 		oFontN, 1400, CLR_BLACK 	)	//	Produto
        // Jorge Alberto - Solutio - 30/11/2018 - Alterado alguns campos conforme solicitação do Elisandro.
		/*
		oPrint:Say( nLinha, 1440,  DtoC(StoD(aDados[nX][03])),	oFontN, 1400, CLR_BLACK 	)	//	Previsão de entrega
		oPrint:Say( nLinha, 1830,  cValToChar(aDados[nX][04]),	oFontN, 1400, CLR_BLACK,, 1 )	//	Qtd Transf com alinhamento a Direita
		oPrint:Say( nLinha, 1880,  aDados[nX][06], 	   			oFontN, 1400, CLR_BLACK 	)	//	Serie
		*/
        oPrint:Say( nLinha, 1520,  Transform(aDados[nX][04],cPctQTrans),	oFontN, 1400, CLR_BLACK,, 1	)	//	Qtd Transf com alinhamento a Direita
        oPrint:Say( nLinha, 1690,  aDados[nX][06],				oFontN, 1400, CLR_BLACK,, 1	)	//	Serie
        oPrint:Say( nLinha, 1980,  aDados[nX][11], 	   			oFontN, 1400, CLR_BLACK 	)	//	Local Origem

        oPrint:Say( nLinha, 2210,  aDados[nX][09], 	   			oFontN, 1400, CLR_BLACK 	)	//	Endereço Origem
        oPrint:Say( nLinha, 2470,  aDados[nX][07], 	   			oFontN, 1400, CLR_BLACK 	)	//	Lote
        oPrint:Say( nLinha, 2790,  aDados[nX][08], 	   			oFontN, 1400, CLR_BLACK 	)	//	Documento
        // Jorge Alberto - Solutio - 31/10/2018 - Incluído campo
        oPrint:Say( nLinha, 3120,  aDados[nX][10], 	   			oFontN, 1400, CLR_BLACK 	)	//	OP Referencia

        If nX > 1
            oPrint:LINE(nLinha-10, 030, nlinha-10, 3450 )
        EndIf

        nLinha += 060
    Next
    oPrint:LINE(nLinha-10, 030, nlinha-10, 3450 )

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ SFFilQuZZC³ Autor³ Tiago Welter-Solutio ³ Data ³ 11/09/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa os filtras da query para a tabela ZZA              ³±±
±±³          ³                        									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cQuery - String da query                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Lifemed                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SFFilQuZZC()

	Local iTmp := 0
    Private _cQuery := ""
	Private aAlmox	:= StrTokArr( MV_PAR01, ";" ) //contem a lista de almoxarifados

    If Len(aAlmox) > 1

       // ###########################################################################
       // Alterado por Harald Hans Löschenkoh, conforme e-mail recebido da Lifemed ##
       // Considerar o Local de Destino e não o Local de Origem                    ##
       // ###########################################################################
	   // _cQuery += " AND ZZC_LOCORI IN ( "
       _cQuery += " AND ZZC_LOCDES IN ( "
        For iTmp := 1 To Len(aAlmox)
            If iTmp == Len(aAlmox)
				_cQuery += "'"+AllTrim(aAlmox[iTmp])+"'"
            Else
				_cQuery += "'"+AllTrim(aAlmox[iTmp])+"',"
            EndIf
        Next iTmp
		_cQuery += ")"
    Else
        If !Empty(MV_PAR01)
           // ###########################################################################
           // Alterado por Harald Hans Löschenkoh, conforme e-mail recebido da Lifemed ##
           // Considerar o Local de Destino e não o Local de Origem                    ##
           // ###########################################################################
		   // _cQuery += " AND ZZC_LOCORI = '"+AllTrim(MV_PAR01)+"'"
 		   _cQuery += " AND ZZC_LOCDES = '"+AllTrim(MV_PAR01)+"'"
        EndIf
    EndIf

    If !Empty(MV_PAR02) .Or. !Empty(MV_PAR03)
        If !Empty(MV_PAR02) .And. !Empty(MV_PAR03)
			_cQuery += " AND ZZC_DTPRVE >= '"+DTOS(MV_PAR02)+"' AND ZZC_DTPRVE <= '"+DTOS(MV_PAR03)+"'"
        ElseIf !Empty(MV_PAR02) .And. Empty(MV_PAR03)
			_cQuery += " AND ZZC_DTPRVE >= '"+DTOS(MV_PAR02)+"'"
        ElseIf Empty(MV_PAR02) .And. !Empty(MV_PAR03)
			_cQuery += " AND ZZC_DTPRVE <= '"+DTOS(MV_PAR03)+"'"
        EndIf
    EndIf

    If !Empty(MV_PAR04) .Or. !Empty(MV_PAR05)
        If !Empty(MV_PAR04) .And. !Empty(MV_PAR05)
			_cQuery += " AND ZZC_DOCZZA >= '"+AllTrim(MV_PAR04)+"' AND ZZC_DOCZZA <= '"+AllTrim(MV_PAR05)+"'"
        ElseIf !Empty(MV_PAR04) .And. Empty(MV_PAR05)
			_cQuery += " AND ZZC_DOCZZA >= '"+AllTrim(MV_PAR04)+"'"
        ElseIf Empty(MV_PAR04) .And. !Empty(MV_PAR05)
			_cQuery += " AND ZZC_DOCZZA <= '"+AllTrim(MV_PAR05)+"'"
        EndIf
    EndIf

	// Jorge Alberto - Solutio - 06/02/2019 - Inclusão do filtro
    If !Empty(MV_PAR06) .Or. !Empty(MV_PAR07)
        If !Empty(MV_PAR06) .And. !Empty(MV_PAR07)
			_cQuery += " AND ZZC_OPREFE >= '"+AllTrim(MV_PAR06)+"' AND ZZC_OPREFE <= '"+AllTrim(MV_PAR07)+"'"
        ElseIf !Empty(MV_PAR06) .And. Empty(MV_PAR07)
			_cQuery += " AND ZZC_OPREFE >= '"+AllTrim(MV_PAR06)+"'"
        ElseIf Empty(MV_PAR06) .And. !Empty(MV_PAR07)
			_cQuery += " AND ZZC_OPREFE <= '"+AllTrim(MV_PAR07)+"'"
        EndIf
    EndIf

Return _cQuery

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A10Filtros³ Autor³ Tiago Welter-Solutio ³ Data ³ 11/09/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Abre a tela de Parâmetros para filtrar os dados a serem    ³±±
±±³          ³ mostrados nas rotinas  									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTpAcao - Tipo da acao a ser executada 					  ³±±
±±³          ³ 1 - executa o calculo de ressuprimento 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Lifemed                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function A107Filtros(nTpAcao)
	Local aDados 	:= {} //array com os dados da pergunta
	Local cPerg 	:= "KLLA107CAL" //nome da pergunta no SX1

    If !pergunte(cPerg,.T.)
		Return(.T.)
    EndIf

	//verifica a acao a ser executada
    If nTpAcao == 3
		//executa a confirmação de ressuprimento
		U_KLLA107T(.T.)
    ElseIf nTpAcao == 2
		//executa a opcao de separacao
		U_KLLA107T(.F.)
    EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A102Filtros³ Autor³ Tiago Welter-Solutio ³ Data ³ 11/09/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Abre a tela de Parâmetros para filtrar os dados a serem    ³±±
±±³          ³ mostrados nas rotinas  									  ³±±
±±³          ³ Harald Hans Löschenkohl (03/10/2018)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTpAcao - Tipo da acao a ser executada 					  ³±±
±±³          ³ 1 - executa o calculo de ressuprimento 					  ³±±
±±³          ³ Função criada igual a anterior porque a pergunta alterou   ³±±
±±³          ³ para separação e confirmação                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Lifemed                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function A1072Filtros(nTpAcao)
	Local aDados 	:= {}           // Array com os dados da pergunta
	Local cPerg 	:= "KLLA107CAL" //nome da pergunta no SX1

    If !pergunte(cPerg,.T.)
		Return(.T.)
    EndIf

	//verifica a acao a ser executada
    If nTpAcao == 3
		//executa a confirmação de ressuprimento
		U_KLLA107T(.T.)
    ElseIf nTpAcao == 2
		//executa a opcao de separacao
		U_KLLA107T(.F.)
    EndIf

Return .T.
