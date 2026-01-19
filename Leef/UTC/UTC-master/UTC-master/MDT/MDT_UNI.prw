#include "rwmake.ch"
#include "colors.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

User Function MD_UNI()

	Local cCadastro := "Impressao da Ficha de Uniforme"
	Local aSays     := {}
	Local aButtons  := {}
	Local nOpca     := 0
	Local lPerg     := .F.
	//private _sArqLog := U_NomeLog ()
	//u_logID ()
	Private cPerg :=  padr("EPY_TNH",len(SX1->X1_GRUPO)," ")

	ValidPerg()
	Pergunte(cPerg,.F.)      // Pergunta no SX1

	AADD(aSays, "Este programa tem como objetivo imprimir ")
	AADD(aSays, "a Ficha de Uniforme em formato grafico.")
	AADD(aSays, "")
	AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg .Or. Pergunte(cPerg,.T.)) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )

	If nOpca == 1
		Processa( { |lEnd| _Gera() } )
	endif
return

// --------------------------------------------------------------------------
Static Function _TudoOk()
	Local _lRet     := .T.
Return _lRet


// --------------------------------------------------------------------------
Static Function _Gera()

	local _nVia      := 0
	local _sQuery    := ""
	local _sAliasQ   := ""
	local _aCodFol   := {}
	local _cNroHoras := &("{ || If(SRC->RC_QTDSEM > 0, SRC->RC_QTDSEM, SRC->RC_HORAS) }")
	local _aCodBenef := {}
	local aOrdBag    := {}
	local cMesArqRef := ""
	Local _nJ
	local cArqMov    := ""
	local cAliasMov  := ""
	local _dDatPag   := ctod ("")
	local _aInfo     := {}
	Local aGetMV:={}
	Local nCalcado:=0
	Local cTM0_NUMCAL:=""
	Local nX:=0
	Local _NUMFIC:=""
	Local _cpf:=""
	private _oPrn    := NIL
	Private _aLanca  := {}
	Private _aProve  := {}
	Private _aDesco  := {}
	Private _aBases  := {}
	private _oCour8N   := TFont():New("Courier New",,8,,.T.,,,,,.F.)
	private _oCour10   := TFont():New("Courier New",,10,,.F.,,,,,.F.)
	private _oCour10N  := TFont():New("Courier New",,10,,.T.,,,,,.F.)
	private _oCour12   := TFont():New("Courier New",,12,,.F.,,,,,.F.)
	private _oCour12N  := TFont():New("Courier New",,12,,.T.,,,,,.F.)
	private _oCour14N  := TFont():New("Courier New",,14,,.T.,,,,,.F.)
	private _oCour16N  := TFont():New("Courier New",,16,,.T.,,,,,.F.)
	private _oCour20N  := TFont():New("Courier New",,20,,.T.,,,,,.F.)
	private _oArial7   := TFont():New("Arial",,7,,.F.,,,,,.F.)
	private _oArial8   := TFont():New("Arial",,8,,.F.,,,,,.F.)
	private _oAria8N  := TFont():New("Arial",,8,,.T.,,,,,.F.)
	private _oArial8N  := TFont():New("Arial",,18,,.T.,,,,,.F.)
	private _oArial10N := TFont():New("Arial",,10,,.T.,,,,,.F.)
	private _oArial10  := TFont():New("Arial",,10,,.F.,,,,,.F.)
	private _oArial16N := TFont():New("Arial",,16,,.T.,,,,,.F.)
	private _sPosPag   := "S"  // Controla posicionamento na pagina: [S]uperior ou [I]nferior (2 recibos por folha A4).
	// Inicializa objeto para impressao
	oPrint:=TMSPrinter():New(" Relatorio de Ficha de Uniforme")
	oPrint:Setup()            // Impressora Padrão
	oPrint:SetPortrait()
	//oPrint:SetPaperSize(9)

	ProcRegua(RecCount())

	//MsgRun("Consultando base de dados, aguarde...","",{|| CursorWait(), OkProc() ,CursorArrow()})

	_nRet:=.T.
	If empty(mv_par07)
		cQuery := "SELECT * FROM " + RetSqlName('SRA') +" SRA "
		cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
		cQuery += " AND RA_MAT BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
		cQuery += " AND RA_FILIAL BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		cQuery += " AND RA_ADMISSA BETWEEN '" + DTOS(MV_PAR05) + "' AND '" + DTOS(MV_PAR06) + "'"
		cQuery += " AND RA_CATFUNC IN ('H','M')"
		cQuery += " ORDER BY RA_NOME"
		//cQuery += " AND RA_SITFOLH <> 'D'"
	ELSE
		cQuery := "SELECT * FROM " + RetSqlName('TMJ') +" TMJ, "+ RetSqlName('TM0') +" TM0"
		cQuery += " WHERE TMJ.D_E_L_E_T_ <> '*'
		cQuery += " AND TM0.D_E_L_E_T_ <> '*'
		cQuery += " AND TMJ_NUMFIC = TM0_NUMFIC
		cQuery += " AND TM0_FILFUN BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		cQuery += " AND TMJ_DTCONS BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		cQuery += " ORDER BY TM0_NOMFIC"
	Endif

	TCQUERY cQuery NEW ALIAS "TRB1"

	dbSelectArea("TRB1")
	DbGoTop()

	While !EOF()


		If empty(mv_par07)

			OkProc(trb1->ra_codfunc,trb1->ra_cc,trb1->ra_filial,_nRet)

			If _nRet
				_cNome:=TRB1->RA_NOME
				_cFuncao:=TRB1->RA_CODFUNC
				_cCC:=TRB1->RA_CC
				_cDescFun:=POSICIONE("SRJ",1,xFilial("SRJ")+_cFuncao,"RJ_DESC")
				_cDescc:= POSICIONE("CTT",1,xFilial("CTT")+_cCC,"CTT_DESC01")
				_dAdmissa:=TRB1->RA_ADMISSA
				_cMat:=TRB1->RA_MAT
					_cpf:= TRB1->RA_CIC
				_NUMFIC:=fTM0_NUMFIC(_cpf)
			Else
				_cNome:='NAO CADASTRADO LAUDO - VERIFIQUE'
				_cFuncao:=TRB1->RA_CC
				_cCC:=TRB1->RA_CC
				_cDescFun:=POSICIONE("SRJ",1,xFilial("SRJ")+_cFuncao,"RJ_DESC")
				_cDescc:= POSICIONE("CTT",1,xFilial("CTT")+_cCC,"CTT_DESC01")
				_dAdmissa:=TRB1->RA_ADMISSA
				_cMat:=TRB1->RA_MAT
				_NUMFIC:=TRB1->TM0_NUMCAL
			Endif
		Else

			OkProc(trb1->TM0_codfun,trb1->tm0_cc,trb1->TM0_filfun)

			_cNome:=TRB1->TM0_NOMFIC
			_cFuncao:=TRB1->TM0_CODFUN
			_cCC:=TRB1->TM0_CC
			_cDescFun:=POSICIONE("SRJ",1,xFilial("SRJ")+_cFuncao,"RJ_DESC")
			_cDescc:= POSICIONE("CTT",1,xFilial("CTT")+_cCC,"CTT_DESC01")
			//	_dAdmissa:=trb1->TMJ_DTCONS
			_dAdmissa:=ctod("")
			_cMat:=TRB1->TM0_MAT
		Endif
		//	dbSelectArea("TRB")
		//	DbGoTop()

		//	While !EOF()

		_nPagAtual := 1
		_nLinAtual := 0
		_nMargSup  := 40
		_nMargInf  := 50
		_nMargEsq  := 40
		_nAltPag   := 1600
		_nLargPag  := 2350
		_nVerba    := 0
		_oBrush    := TBrush():New( , CLR_HGRAY )
		_nlinha    := 0

		if _sPosPag == "S" // .or. mv_par09 == 1
			oPrint:StartPage ()
		endif

		_nMargSup = iif (_sPosPag == "S", 30, _nAltPag + 80)  //era 330

		//	oPrint:StartPage()
		lin := 250

		//	oPrint:SayBitMap(lin-20,45,NGLocLogo(),540,200)

		// Monta uma caixa em torno de todo o recibo.
		oPrint:Box(_nMargSup + 20, _nMargEsq + 20, _nMargSup + _nAltPag + 50, _nLargPag - _nMargEsq)
		// Cabecalho
		oPrint:Say (_nMargSup + 40,  _nMargEsq + 40, left (sm0 -> m0_nomecom, 55), _oCour14N, 100)
		oPrint:SayBitMap(_nMargSup + 80,  _nMargEsq + 40,NGLocLogo(),540,180)
		oPrint:Say (_nMargSup + 80,  _nMargEsq + 1000, "RECIBO DE UNIFORMES", _oArial8N, 100)
		oPrint:Say (_nMargSup + 80,  _nMargEsq + 1800, "Data de Admissao",_oArial8, 100)
		If !empty(_dAdmissa)
			oPrint:Say (_nMargSup + 150,  _nMargEsq + 1800, SUBSTR(_dAdmissa,7,2)+"/"+SUBSTR(_dAdmissa,5,2)+"/"+SUBSTR(_dAdmissa,1,4),_oArial8, 100)
		Endif
		oPrint:Say (_nMargSup + 280,  _nMargEsq + 100, "Nome:",_oArial8, 100)
		oPrint:Say (_nMargSup + 280,  _nMargEsq + 250,_cmat + "-"+ _cNome,_oArial8, 100)
		oPrint:Say (_nMargSup + 280,  _nMargEsq + 1500, "C. Custo:",_oArial8, 100)
		oPrint:Say (_nMargSup + 250,  _nMargEsq + 1700, _cDescc,_oArial8, 100)
		oPrint:Say (_nMargSup + 320,  _nMargEsq + 100, "Funcao:",_oArial8, 100)
		oPrint:Say (_nMargSup + 320,  _nMargEsq + 250, _cFuncao+" - "+_cDescFun,_oArial8, 100)
		oPrint:Say (_nMargSup + 350,  _nMargEsq + 100, "Trocas de Função/C Custo:",_oArial8, 100)
		oPrint:Say (_nMargSup + 350,  _nMargEsq + 1500,"Função:",_oArial8, 100)

		//LINHA INICIAL, COLUNA, INICIAL, LINHA FINAL, COLUNA FINAL
		//ENTÃO FAZ LINHA INICIAL E FINAL IGUAL... MUDA AS COLUNAS INICIAL E FINAL



		oPrint:Line(_nMargSup + 400,_nMargEsq + 30,_nMargSup + 400,_nMargEsq + 2250)
		oPrint:Say (_nMargSup + 450,  _nMargEsq + 750, "Pelo Presente Declaro ter recebido Uniformes abaixo por mim assinado:",_oArial8, 100)
		oPrint:Line(_nMargSup + 500,_nMargEsq + 30,_nMargSup + 500,_nMargEsq + 2250)
		oPrint:Say (_nMargSup + 550,  _nMargEsq + 100, "UNIFORMES",_oArial8, 100)
		oPrint:Say (_nMargSup + 550,  _nMargEsq + 1500,"ENTREGA",_oArial8, 100)
		oPrint:Line(_nMargSup + 600,_nMargEsq + 30,_nMargSup + 600,_nMargEsq + 2250)
		oPrint:Say (_nMargSup + 650,  _nMargEsq + 1100,"C.A                                    DATA                                                          ASSINATURA",_oArial8, 100)
		oPrint:Line(_nMargSup + 700,_nMargEsq + 30,_nMargSup + 700,_nMargEsq + 2250)

		dbSelectArea("TRB")
		DbGoTop()

		_nPos:= 750
		_cepiant:='xx'
		_nCont:=0
		_jFiz:="N"



		While !EOF()
			cTM0_NUMCAL:=""
			_cepi:= TRB->ZZ7_CODPRO
			If _cepi <> _cepiant
// CHAMADO 869
				aGetMV:= StrTokArr( SUPERGETMV("MV_MDT002", .T., "CALÇA"), "," )
				//TM0_UTC001
				For nX=1 to Len(aGetMV)
					If  At( ALLTRIM(aGetMV[nX]), ALLTRIM(TRB->B1_DESC) )>0
						cTM0_NUMCAL:=" TAM. " + cValToChar(POSICIONE("TM0",1,XFILIAL("TM0") + _NUMFIC,"TM0_UTC001"))

						Exit
					EndIf
				Next nX


				aGetMV:= StrTokArr( SUPERGETMV("MV_MDT003", .T., "CAMISETA"), "," )
				//TM0_TAMMAO
				For nX=1 to Len(aGetMV)
					If  At( ALLTRIM(aGetMV[nX]), ALLTRIM(TRB->B1_DESC) )>0
						cTM0_NUMCAL:=" TAM. " + fRetTam(cValToChar(POSICIONE("TM0",1,XFILIAL("TM0") + _NUMFIC,"TM0_TAMMAO")))

						Exit
					EndIf
				Next nX

				aGetMV:= StrTokArr( SUPERGETMV("MV_MDT004", .T., "JAQUETA"), "," )
				//TM0_COMPPE
				For nX=1 to Len(aGetMV)
					If  At( ALLTRIM(aGetMV[nX]), ALLTRIM(TRB->B1_DESC) )>0
						cTM0_NUMCAL:=" TAM. " + fRetTam(cValToChar(POSICIONE("TM0",1,XFILIAL("TM0") + _NUMFIC,"TM0_COMPPE")))

						Exit
					EndIf
				Next nX

// CHAMADO 869

				oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100,TRB->ZZ7_CODPRO,_oArial8, 100)

				oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 400,RTRIM(TRB->B1_DESC) + cTM0_NUMCAL ,_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1000 ,"_______________",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1300,"____/____/_____",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1600,"___________________________________",_oArial8, 100)
				_nPos += 50
				SumLine(180)
				_ncont+=1
			Endif
			//	oPrint:Line(lin+140,800,lin+145,800)
			//	oPrint:Line(lin,1500,lin+5,1505)
			//	oPrint:Line(lin+145,1500,lin+140,1505)


			dbSelectArea("TRB")
			_cepiant:=TRB->ZZ7_CODPRO
			DbSkip()
		Enddo

		trb -> (dbclosearea ())

		If _nCont < 10
			_nCont:= (10 - _nCont)
			For _nJ := 1 to _nCont
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +100,"__________________________________________",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1000,"_______________",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1300,"____/____/_____",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1600,"___________________________________",_oArial8, 100)
				_nPos += 50
				SumLine(180)
				_nCont-=1
				_jFiz:="S"
			Next
		Endif


		If _nCont == 0 .and. _jFiz == "N"
			_nCont:=10
			For _nJ := 1 to _nCont
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +100,"__________________________________________",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1000,"_______________",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1300,"____/____/_____",_oArial8, 100)
				oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1600,"___________________________________",_oArial8, 100)
				_nPos += 50
				SumLine(180)
				_nCont-=1
			Next
		Endif

		_nPos+=45
		oPrint:Line(_nMargSup + _nPos,_nMargEsq + 30,_nMargSup + _nPos,_nMargEsq + 2250)
		_nPos+=45
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "Outro Sim, estou ciente da obrigatoriedade de seu uso, bem como da devolução do mesmo no término do contrato de trabalho ou indenização no caso de dano ou extravio, ",_oArial8, 100)
		_nPos+=45
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "conforme NR-6 da Portaria Ministerial No. 3.214 de 08.06.78, alterada com a portaria No. 6 de 09.03.83",_oArial8, 100)
		_nPos+=45
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "Nesta data recebi orientação quanto aos aspectos relacionados ao uso correto, higienização, conservação e importancia dos Uniformes",_oArial8, 100)
		_nPos+=80
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "__________________________________________________",_oArial8, 100)
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 1000, "__________________________________________________",_oArial8, 100)
		_nPos+=40
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "                          Empregado                      ",_oArial8, 100)
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 1000, "                           SESMT                        ",_oArial8, 100)


		// Inverte local de impressao (inferior/superior) do proximo recibo.
		if _sPosPag == "I" //.or. mv_par09 == 1  // Um recibo por folha
			_sPosPag = "S"
		else
			_sPosPag = "I"
		endif

		// Se a proxima impressao eh na parte superior da folha, entao eh por que a folha atual deve ser terminada.
		if _sPosPag == "S"
			oPrint:EndPage()
		endif

		//	oPrint:EndPage()

		dbSelectArea("TRB1")
		DbSkip()
	Enddo

	//	trb -> (dbclosearea ())

	oPrint:Preview()
	//	oPrint:Print()

Return .T.
// CHAMADO 869
Static Function fRetTam(_tam)


	DO CASE
		CASE _tam ='1'
		Return "PP"
		CASE _tam ='2'
		Return "P"
		CASE _tam ='3'
		Return "M"
		CASE _tam ='4'
		Return "G"
		CASE _tam ='5'
		Return "GG"
		CASE _tam ='6'
		Return "EG"
		CASE _tam ='7'
		Return "EEGG"
		OTHERWISE
		Return "NÃO ENCONTRADO"
	ENDCASE


Return
// CHAMADO 869
Static Function ValidPerg
	//PutSx1(cPerg,"01","Data emissao de   ?","Data emissao de   ?","Data emissao de   ?","mv_ch1","D",8,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a data inicial do relatorios","intervalo de datas para a geracao do"," relatório!"},{},{})
	//PutSx1(cPerg,"02","Data emissao ate  ?","Data emissao ate  ?","Data emissao ate  ?","mv_ch2","D",8,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a data final do relatorios","intervalo de datas para a geracao do"," relatório!"},{},{})

	Local cAlias := Alias()
	Local aRegs := {}
	Local i,j

	// Grupo//Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Matricula De   ?","Data emissao de   ?","Data emissao de   ?","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	AADD(aRegs,{cPerg,"02","Matricula Ate  ?","Data emissao ate  ?","Data emissao ate  ?","mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	AADD(aRegs,{cPerg,"03","Filial De      ?","Data emissao de   ?","Data emissao de   ?","mv_ch3","C",4,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	AADD(aRegs,{cPerg,"04","Filial Ate     ?","Data emissao ate  ?","Data emissao ate  ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	AADD(aRegs,{cPerg,"05","Admissao De    ?","Data emissao de   ?","Data emissao de   ?","mv_ch5","D",8,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"06","Admissao Ate   ?","Data emissao ate  ?","Data emissao ate  ?","mv_ch6","D",8,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"07","Agendamento De ?","Data emissao de   ?","Data emissao de   ?","mv_ch7","D",8,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08","Agendamento Ate?","Data emissao ate  ?","Data emissao ate  ?","mv_ch8","D",8,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"09","Laudo          ?","Laudo             ?","Laudo             ?","mv_ch9","C",12,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","TO0",""})

	PutSX1Help("P."+cPerg+"01.",{"Informe a Matricula Inicial do relatorios    ","intervalo de datas para a geracao do    "," relatório!                          ","                                        "})
	PutSX1Help("P."+cPerg+"02.",{"Informe a Matricula final do relatorio       ","intervalo de datas para a geraçãos do   "," relatório!                          ","                                        "})
	PutSX1Help("P."+cPerg+"03.",{"Informe a Filial Inicial do relatorios    ","intervalo de datas para a geracao do    "," relatório!                          ","                                        "})
	PutSX1Help("P."+cPerg+"04.",{"Informe a Filial final do relatorio       ","intervalo de datas para a geraçãos do   "," relatório!                          ","                                        "})

	DbSelectArea("SX1")
	DbSetOrder(1)
	//cPerg := PADR(cPerg,6)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return
/**************************
Função que retorna a query
***************************/
Static Function OkProc(_cFuncao,_cCentro,_xfilial)

	//DESCUBRO SE A FUNCAO ESTA NO PPRA

	cQuery := "SELECT * FROM " + RetSqlName('TN0') +" TN0, " + RetSqlName('TO1') +" TO1"
	cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
	cQuery += " AND TO1.D_E_L_E_T_ <> '*'
	cQuery += " AND TN0_CODFUN = '" + _cFuncao + "'"
	cQuery += " AND TN0_DTELIM = ' '
	cQuery += " AND TN0_NUMRIS = TO1_NUMRIS
	cQuery += " AND TO1_LAUDO = '" + MV_PAR09 + "'"
	TCQUERY cQuery NEW ALIAS "TRB10"

	dbSelectArea("TRB10")
	DbGoTop()

	If !EOF()
		_nRet:=.T.
	Else
		_nRet:=.F.
		msgalert("A Funcao " + _cFuncao + " nao esta cadastrada no Laudo " + mv_par09 + " Verifique")
	Endif

	trb10 -> (dbclosearea ())

	//If _nRet

	//Se esta no PPRA prossigo
	cQuery := "SELECT ZZ7_CODPRO,B1_DESC FROM " + RetSqlName('ZZ7') +" ZZ7, " + RetSqlName('SB1') +" SB1 "
	cQuery += " WHERE ZZ7.D_E_L_E_T_ <> '*'
	cQuery += " AND SB1.D_E_L_E_T_ <> '*'
	cQuery += " AND ZZ7_CODFUN = '" + _cFuncao + "'"
	cQuery += " AND ZZ7_CC = '" + _cCentro + "'"
	cQuery += " AND ZZ7_FILIAL = '" + _xFilial + "'"
	cQuery += " AND ZZ7_CODPRO = B1_COD"

	TCQUERY cQuery NEW ALIAS "TRB"

	//msgalert(cQuery)
	//Endif

Return

Static Function SumLine(nLinhas)
	Local nOldLin   := lin
	nOldLin += nLinhas

	// Se o numero de linhas ultrapassar 3200 pixels, cria uma nova pag.
	If nOldLin > 3200
		lin += nLinhas
		oPrint:Line(lin,50,lin,2300)
		oPrint:EndPage()
		oPrint:StartPage()	//Inicio de uma nova Pag.
		lin := 255
		oPrint:Line(lin,50  ,lin+10,50  )
		oPrint:Line(lin,2300,lin+10,2300)
		oPrint:Line(lin,50  ,lin   ,2300)
		lin += 5
	Else
		lin := nOldLin
	EndIf

Return

Static Function fTM0_NUMFIC(_cpf)
	Local aArea:= GetArea()
	Local cTM0_NUMFIC:=""

	Local cQuery := "SELECT TOP 1 TM0_NUMFIC FROM TM0010 WHERE TM0_CPF='"+ _cpf + "' ORDER BY TM0_NUMFIC DESC "
	TcQuery cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo


		cTM0_NUMFIC:=QRY->TM0_NUMFIC

		QRY->(dbSkip()) //Anda 1 registro pra frente
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho

	RestArea(aArea)

Return cTM0_NUMFIC
