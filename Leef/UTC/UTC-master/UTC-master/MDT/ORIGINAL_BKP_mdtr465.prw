#INCLUDE "mdtr465.ch"
#Include "Protheus.ch"
#INCLUDE "TOPCONN.CH"

#DEFINE _nVERSAO 19 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTR465  ³ Autor ³ Marcio Costa          ³ Data ³ 12.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio do Atestado de Saude Ocupacional (ASO).           ³±±
±±³          ³Para cada exame medico obrigatorio previsto na NR7, o medico³±±
±±³          ³do trabalho devera emitir o Atestado de Saude Ocuacional -  ³±±
±±³          ³(ASO), em duas vias(ha opcao para se imprimir em ate 3 vias)³±±
±±³          ³Para emitir o ASO o programa devera obter os parametros     ³±±
±±³          ³de selecao: Numero do ASO De: Ate:. O programa buscara as   ³±±
±±³          ³informacoes para imprimir no aso nas tabelas:               ³±±
±±³          ³ TMY - Dados do Atestado ( data, medico, parecer etc..)     ³±±
±±³          ³ TMX - Riscos impressos no Aso - TMA - Nome dos Agentes     ³±±
±±³          ³ TM5 - Exames impressos no Aso - TM4 - Nome dos Exames      ³±±
±±³          ³       Dados do Funcionario (matricula, c.custo, funcao)    ³±±
±±³          ³ SRA - Dados do Funcionario (cpf,ctps,rg,admissao, nascim.) ³±±
±±³          ³ TMW - Parametros do PCMSO - medico coordenador             ³±±
±±³          ³                                                            ³±±
±±³          ³ Apos realizada a emissao do ASO, o programa atualiza o     ³±±
±±³          ³ campo data de emissao na tabela TMY.                       ³±±
±±³          ³ O usuario podera escolher entre tres modelos de ASO, sendo ³±±
±±³          ³ que no modelo 1 tera a opcao de imprimir 2 ASOs por pagina.³±±
±±³          ³ O ASO pode ser cancelado pelo usuario, os ASOs cancelados  ³±±
±±³          ³ nao serao impressos por este programa.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MDTR465void)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±

/*/
User Function __MDTR465()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  	 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LOCAL wnrel   := "MDTR465"
	LOCAL limite  := 80
	LOCAL cDesc1  := STR0001  //"Atestado de Saude Ocupacional ( ASO ). Relaciona as informacoes referentes aos"
	LOCAL cDesc2  := STR0002  //"exames realizados e os riscos a que o funcionario esta exposto. Atraves dos parametros"
	LOCAL cDesc3  := STR0003  //"pode optar em imprimir um por pagina ou dois ASO's iguais na mesma pagina"
	LOCAL cString := "TMY"
	LOCAL cNomeFunc	:=""
	lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

	PRIVATE nomeprog := "MDTR465"
	PRIVATE tamanho  := "P"
	PRIVATE aReturn  := { STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
	PRIVATE titulo   := STR0052+"-U__MDTR465" //"ATESTADO DE SAUDE OCUPACIONAL"
	PRIVATE ntipo    := 0
	PRIVATE nLastKey := 0
	PRIVATE cPerg    := If(!lSigaMdtPS,"MDT465    ","MDT465PS  ")
	PRIVATE cabec1 := "", cabec2 := ""
	PRIVATE nMdRel
	PRIVATE lDepto := NGCADICBASE( "TMY_NOVDEP", "A" , "TMY" , .F. )

	If !MDTRESTRI(cPrograma)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 			 			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		NGRETURNPRM(aNGBEGINPRM)
		Return .F.
	Endif

	/*----------------------------------
	//PERGUNTAS PADRÃO					 |
	| 01  De  Ficha ?                   |
	| 02  Ate Ficha ?                   |
	| 03  De  Dt. Programacao ?         |
	| 04  Ate Dt. Programacao ?         |
	| 05  ASOs por Pagina ?             |
	| 06  Cliente ?                     |
	| 07  Termo de Respons. ?           |
	| 08  Imprimir logomarca ?          |
	| 09  Listar Exames NR7 ?           |
	| 10  Modelo Impressao ?            |
	| 11  No. de Vias ?                 |
	| 12  Via entregue ao funcionario ? |
	| 13  Imprimir Apto c/ Restrições:  |
	|       1-como Inapto               |
	|       2-sem alteração             |
	| 14  Imprimir Riscos?              |
	| 15  Imprimir Parecer do Médico?   |
	| 16  Nome Atividade Func?          |
	| 17  Imprimir Restricoes?          |
	| 18  Agrupar exames por data ?     |
	| 19  Imp. Portador Deficiência?	 |
	| 20  Endereço de cobrança ?		 |
	|	      								 |
	//PERGUNTAS PRESTADOR DE SERVIÇO	 |
	| 01  De Cliente ?                  |
	| 02  Loja                          |
	| 03  Até Cliente ?                 |
	| 04  Loja								 |
	| 05  De  Ficha ?                   |
	| 06  Ate Ficha ?                   |
	| 07  De  Dt. Programacao ?         |
	| 08  Ate Dt. Programacao ?         |
	| 09  ASOs por Pagina ?             |
	| 10  Termo de Respons. ?           |
	| 11  Imprimir logomarca ?          |
	| 12  Listar Exames NR7 ?           |
	| 13  Modelo Impressao ?            |
	| 14  No. de Vias ?                 |
	| 15  Via entregue ao funcionario ? |
	| 16  Imprimir Apto c/ Restrições:  |
	|       1-como Inapto               |
	|       2-sem alteração             |
	| 17  Imprimir Riscos?              |
	| 18  Imprimir Parecer do Médico?   |
	| 19  Nome Atividade Func?          |
	| 20  Imprimir Restricoes?          |
	| 21  Agrupar exames por data?      |
	| 22  Imp. Portador Deficiência?	 |
	| 23  Endereço de cobrança ?		 |
	------------------------------------*/

	//msgalert("customizado")

	dbSelectArea("SX1")
	dbSetOrder(01)

	If lDepto
		If !dbSeek(cPerg+"21")
			RecLock("SX1",.T.)
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := "21"
			SX1->X1_PERGUNT := STR0233//"Imprimir por ?"
			SX1->X1_PERSPA  := STR0233//"Imprimir por ?"
			SX1->X1_PERENG  := STR0233//"Imprimir por ?"
			SX1->X1_VARIAVL := "mv_chl"
			SX1->X1_TIPO    := "N"
			SX1->X1_TAMANHO := 01
			SX1->X1_GSC     := "C"
			SX1->X1_PRESEL  := 01
			SX1->X1_VALID   := "NaoVazio()"
			SX1->X1_DEF01   := STR0234 //"Centro de Custo"
			SX1->X1_DEFSPA1 := STR0234 //"Centro de Custo"
			SX1->X1_DEFENG1 := STR0234 //"Centro de Custo"
			SX1->X1_DEF02   := STR0235 //"Departamento"
			SX1->X1_DEFSPA2 := STR0235 //"Departamento"
			SX1->X1_DEFENG2 := STR0235 //"Departamento"
			SX1->X1_VAR01   := "mv_par21"
			SX1->X1_PYME    := "N"
			MsUnLock("SX1")
			NgHelp("."+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"21.",STR0236,.T.) //"Indica se será impresso o Centro de Custo ou o Departamento utilizado."
		EndIf
	ENdif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte(cPerg,.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validação das Perguntas relacionadas as vias                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSigaMDTPS
		If (MV_PAR14 < MV_PAR15) .or. (MV_PAR15 > MV_PAR14)
			MsgInfo(STR0169,STR0168) // "O Número Total de Vias não pode ser menor que o número da via enviada ao funcionário"#"ATENÇÃO"
			MDTR465()
			Return .F.
		EndIf
	Else
		If (MV_PAR11 < MV_PAR12) .or. (MV_PAR12 > MV_PAR11)
			MsgInfo(STR0169,STR0168) // "O Número Total de Vias não pode ser menor que o número da via enviada ao funcionário"#"ATENÇÃO"
			MDTR465()
			Return .F.
		EndIf
	EndIf

	If nLastKey == 27
		Set Filter to
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		NGRETURNPRM(aNGBEGINPRM)
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey == 27
		Set Filter to
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		NGRETURNPRM(aNGBEGINPRM)
		Return
	Endif

	RptStatus({|lEnd| R465Imp(@lEnd,wnRel,titulo,tamanho)},titulo)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NGRETURNPRM(aNGBEGINPRM)

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R465Imp  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³18/04/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR465                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R465Imp(lEnd,wnRel,titulo,tamanho)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis para controle do cursor de progressao do relatorio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE lContinua := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contadores de linha e pagina                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE li := 80 ,m_pag := 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se deve comprimir ou nao                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE oPrint := TMSPrinter():New( OemToAnsi(STR0052) ) //"ATESTADO DE SAUDE OCUPACIONAL"

	lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

	If lSigaMdtps
		If mv_par13 == 2 .or. mv_par13 == 3
			oPrint:SetPortrait() //retrato
			oPrint:Setup()
		EndIf
	Else
		If mv_par10 == 2 .or. mv_par10 == 3
			oPrint:SetPortrait() //retrato
			oPrint:Setup()
		EndIf
	Endif
	nTipo  := IIF(aReturn[4]==1,15,18)
	lPrint := .F.

	If lSigaMdtps

		dbSelectArea("TMY")
		dbSetOrder(5)  //TMY_FILIAL+TMY_CLIENT+TMY_LOJA+TMY_NUMFIC+TMY_NUMASO
		DbSeek(xFilial("TMY")+mv_par01+mv_par02,.t.)
		SetRegua(LastRec())
		While !Eof() .AND. TMY->TMY_FILIAL == xFilial('TMY') .AND. TMY->(TMY_CLIENT+TMY_LOJA) <= mv_par03+mv_par04

			IncRegua()

			If TMY->TMY_NUMFIC < mv_par05 .or. TMY->TMY_NUMFIC > mv_par06
				dbSelectArea("TMY")
				dbSkip()
				Loop
			Endif

			If !EMPTY(TMY->TMY_DTCANC)
				dbSelectArea("TMY")
				dbSkip()
				loop
			Endif

			If TMY->TMY_DTPROG < MV_PAR07 .OR. TMY->TMY_DTPROG > MV_PAR08
				dbSelectArea("TMY")
				dbSkip()
				loop
			Endif

			//Asos p. Pag/Termo Resp/Imprimir Logo/Listar exames NR7/Modelo Impressao/Nº vias/Via entregue ao funcionario

			NGIMPRASO(MV_PAR09,MV_PAR10,MV_PAR11,MV_PAR12,MV_PAR13,MV_PAR14,MV_PAR15,MV_PAR16,MV_PAR17,MV_PAR18,MV_PAR19,MV_PAR20,MV_PAR21,MV_PAR23,If(lDepto,MV_PAR24,1)) // TAMBEM USO PELO PROGRAMA MDTA200

			dbSelectArea("TMY")
			DbSetOrder(5)
			dbskip()
		End

	Else

		dbSelectArea("TMY")
		dbSetOrder(2)
		DbSeek(xFilial("TMY")+mv_par01,.t.)

		SetRegua(LastRec())
		While lContinua                             .And.;
		!Eof()                                   .AND.;
		TMY->TMY_FILIAL == xFIlial('TMY')        .AND.;
		TMY->TMY_NUMFIC <= mv_par02

			If lEnd
				@ PROW()+1,001 PSay STR0015 //"CANCELADO PELO OPERADOR"
				Exit
			EndIf

			IncRegua()

			If !EMPTY(TMY->TMY_DTCANC)
				dbSelectArea("TMY")
				dbSkip()
				loop
			Endif

			If TMY->TMY_DTPROG < MV_PAR03 .OR. TMY->TMY_DTPROG > MV_PAR04
				dbSelectArea("TMY")
				dbSkip()
				loop
			Endif

			NGIMPRASO(MV_PAR05,MV_PAR07,MV_PAR08,MV_PAR09,MV_PAR10,MV_PAR11,MV_PAR12,MV_PAR13,MV_PAR14,MV_PAR15,MV_PAR16,MV_PAR17,MV_PAR18,MV_PAR20,If(lDepto,MV_PAR21,1)) // TAMBEM USO PELO PROGRAMA MDTA200

			dbSelectArea("TMY")
			DbSetOrder(2)
			dbskip()
		End

	Endif

	//EJECT

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve a condicao original do arquivo principal             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lPrint
		If lSigaMdtps
			If mv_Par13 == 2 .or. mv_Par13 == 3
				If aReturn[5] == 1
					oPrint:Preview()
				Else
					oPrint:Print()
				EndIf
			EndIf
		Else
			If mv_Par10 == 2 .or. mv_Par10 == 3
				If aReturn[5] == 1
					oPrint:Preview()
				Else
					oPrint:Print()
				EndIf
			EndIf
		Endif
	Else
		MsgInfo(STR0127)  //"Não há nada para imprimir no relatório."
		RetIndex("TMY")
		Set Filter To
		Return .F.
	Endif


	RetIndex("TMY")

	Set Filter To

	Set device to Screen

	If lSigaMdtps
		If aReturn[5] = 1 .AND. mv_par13 == 1
			Set Printer To
			dbCommitAll()
			OurSpool(wnrel)
		Endif
	Else
		If aReturn[5] = 1 .AND. mv_par10 == 1
			Set Printer To
			dbCommitAll()
			OurSpool(wnrel)
		Endif
	Endif
	MS_FLUSH()

	dbSelectArea("TMY")
Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NGIMPRASO ³ Autor ³ Inacio Luiz Kolling   ³ Data ³18/05/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do ASO                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR465  e MDTA200                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION NGIMPRASO(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar13,nPar14,nPar15,nPar16,nPar17,nPar18,nPar19,nCCouDep)
	Local cCCusto := ""
	Local cBarraSrv := "\"
	Local lRet      := .F.

	Default nPar16 := 1
	Default nPar17 := 2
	Default nPar18 := 2
	Default nPar19 := 1
	Default nCCouDep := 1

	Private nTipAtv := nPar16
	Private nTipEnd := nPar19

	If isSRVunix()  //servidor eh da familia Unix (linux, solaris, free-bsd, hp-ux, etc.)
		cBarraSrv := "/"
	Endif

	nTa1    := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
	nTa1L   := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
	nSizeTD := nTa1+nTa1L

	Private lDefisTM0 := NGCADICBASE("TM0_TIPDEF","A","TM0",.F.) //Indica se o campo existe

	Private cMvPar10 := cPar10
	Private lTM0 := .f.
	Private lSA1 := .f.
	Private cTELMED := "", cENDMED := ""
	Private cTELRES := "", cENDRES := ""
	Private cTERMO := If(Valtype(mvpar07)=="C",mvpar07,space(6))
	Private cDesCusto  := " "
	Private cDesFuncao := " "
	Private cLOGOM := If(Valtype(mvpar08)=="N",mvpar08,1)
	Private cAlias := "SI3"
	Private cDescr := "SI3->I3_DESC"
	Private aTMYCombo := MDTCbox("TMY_NATEXA"," ",1)
	Private aTMACombo := MDTCbox("TMA_GRISCO"," ",1)
	Private aDescAgents := {STR0191,STR0192,STR0193,STR0194,STR0195,STR0196,STR0197} //Passou a subst. a aTMACombo, pois agora os agentes devem estar no plural
	Private lTipRel	:= (cPar10 == 1)
	Private nTotVias  := nVias
	Private cRelExam  := SuperGetMv("MV_NGEXREL",.F.,"1") //Indica o padrao para o filtro de exames relacionados.
	Private cGrpExam  := If(nPar18==1,"2","1") //Indica se agrupa os exames por data no ASO.

	If cPar10 == 2 .or. cPar10 == 3
		PRIVATE cRootPath := GetPvProfString(GetEnvServer(),"RootPath","",GetADV97())
		PRIVATE cPathSiga := GetPvProfString( GetEnvServer(), "StartPath", "ERROR", GetADV97() )
		cPathSiga += IF( RIGHT(cPathSiga,1) != cBarraSrv,cBarraSrv,"")
		cPathSiga := IF( Substr(cPathSiga,1,1) != cBarraSrv,cBarraSrv+cPathSiga,cPathSiga)
		cRootPath := IF( RIGHT(cRootPath,1) == cBarraSrv,SubStr(cRootPath,1,Len(cRootPath)-1), cRootPath)
	EndIf

	If Alltrim(GETMV("MV_MCONTAB")) == "CTB"
		cAlias := "CTT"
		cDescr := "CTT->CTT_DESC01"
	Endif

	If lSigaMdtps

		DbSelectArea("TM0")
		DbSetOrder(1)
		DbSeek(xFilial("TM0")+TMY->TMY_NUMFIC)

		cCCusto := TM0->TM0_CC
		DbSelectArea("SRA")
		DbSetOrder(1)
		If DbSeek(TM0->TM0_FILFUN+TM0->TM0_MAT)

			If nCCouDep == 1 //Caso seja por Centro de Custo.
				DbSelectArea(cAlias)
				DbSetOrder(1)
				DbSeek(xFilial(cAlias)+SRA->RA_CC)
				cDesCusto  := Substr(Alltrim(SRA->RA_CC)+" - "+&cDescr,1,44)
			Else //Caso seja por Departamento.
				DbSelectArea("SQB")
				DbSetOrder(1)//QB_FILIAL+QB_DEPTO
				If DbSeek(xFilial("SQB")+SRA->RA_DEPTO)
					cDesCusto  := Substr(Alltrim(SRA->RA_DEPTO)+" - "+SQB->QB_DESCRIC,1,44)
				Endif
			Endif

			cFunSav := fFuncData( SRA->RA_FILIAL, SRA->RA_MAT, SRA->RA_CODFUNC, TMY->TMY_DTGERA )
			DbSelectArea("SRJ")
			DbSetOrder(1)
			DbSeek(xFilial("SRJ")+cFunSav)
			cDesFuncao := Substr(Alltrim(TM0->TM0_CODFUN)+" - "+SRJ->RJ_DESC,1,36)

		Else
			lTM0 := .t.
		EndIf

		_NOMECOM := SA1->A1_NOME
		_ENDCOB  := SA1->A1_END
		_CGC     := SA1->A1_CGC

		DbSelectArea("TMK")
		DbSetOrder(1)
		DbSeek(xFilial("TMK")+TMY->TMY_CODUSU)
		cNOMEMED := TMK->TMK_NOMUSU
		cCRMMDE  := TMK->TMK_NUMENT
		cTELMED  := TMK->TMK_TELUSU
		cENDMED  := TMK->TMK_ENDUSU
		lDo := .t.

		cNOMERES := "CRISTIANO MOJJEN BROLLO" //cNOMEMED
		cCRMRES  := "27739" //cCRMMDE
		cTELRES  := "(51) 3715.1777" //cTELMED
		cENDRES  := "RUA TOMAS FLORES, 392" //cENDMED
		DbSelectArea("TMW")
		Dbsetorder(1)
		Dbseek(xFilial("TMW")+"999999",.t.)
		Dbskip(-1)
		While !Bof() .and. lDo .and. xFilial("TMW") == TMW->TMW_FILIAL
			cDtgera := TMY->TMY_DTGERA
			If cCCusto < TMW->TMW_CCDE .OR. cCCusto > TMW->TMW_CCATE
				dbSelectArea("TMW")
				dbSkip(-1)
				Loop
			EndIf
			If cDtgera >= TMW->TMW_DTINIC .and. cDtgera <= TMW->TMW_DTFIM
				DbSelectArea("TMK")
				DbSetOrder(1)
				If DbSeek(xFilial("TMK")+TMW->TMW_CODUSU)
					cNOMERES := TMK->TMK_NOMUSU
					cCRMRES  := TMK->TMK_NUMENT
					cTELRES  := TMK->TMK_TELUSU
					cENDRES  := TMK->TMK_ENDUSU
					lDo := .f.
				Endif
			Endif
			Dbselectarea("TMW")
			Dbskip(-1)
		End

		cINDPAR := STR0118 // "Apto"
		If TMY->TMY_INDPAR == '2'
			cINDPAR := STR0119 // "Inapto"
		Elseif TMY->TMY_INDPAR == '3'
			If nPar13 == 1  //1-Imprimir Apto c/ Restrições como Inapto
				cINDPAR := STR0119 // "Inapto"
			Else
				cINDPAR := STR0160 // "Apto Com Restricoes"
			Endif
		Endif

		If cPar10 == 1 //modelo de impressao padrao
			IMPASOM1(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar14,nPar15,nPar17,nCCouDep)
		ElseIF cPar10 == 2 //modelo de impressao grafico 1
			IMPASOM2(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar14,nPar15,nPar17,nCCouDep)
		Else //modelo de impressao grafico 1
			IMPASOM3(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar13,nPar14,nPar15,nPar17,nCCouDep)
		EndIf

		lPrint := .T.

		dbSelectArea("TMY")
		If Empty(TMY->TMY_DTEMIS)
			RecLock('TMY',.F.)
			TMY->TMY_DTEMIS := stod("__/__/___") //DdataBase
			MsUnLock('TMY')
		Endif

	Else

		//Retorna para empresa correta
		aTblOpen := { { "SRJ" , 01 } , { "CTT" , 01 }, { "SQB" , 01} , { "TN5" , 01 }, { "SRA" , 01 }  }
		If IsInCallStack( "MDTA410" )
			cOldEmp := cEmpAsoOld
			cOldFil := cFilAsoOld
		EndIf
		If IsInCallStack( "MDTA200" ) .Or. IsInCallStack( "MDTA410" )
			If cOldEmp <> cEmpAnt .And. !Empty( cOldEmp )
				NGPrepTBL( aTblOpen , cEmpAnt , cFilAnt )
			ElseIf cOldFil <> cFilAnt .And. !Empty( cOldFil )
				cFilAnt := cOldFil
			EndIf
		EndIf
		If SuperGetMv("MV_NGMDTPS",.F.,"N") = "S" //Se o Cliente for prestadora de Servico testa o parametro de Cliente
			DbSelectArea("TM0")
			DbSelectArea("TM0")
			DbSetOrder(1)
			DbSeek(xFilial("TM0")+TMY->TMY_NUMFIC)

			If cPerg == "MDT465"
				If TM0->TM0_CLIENT <> MV_PAR06
					DbSelectArea("TMY")
					return
				EndIf
			Endif
			Dbselectarea("SA1")
			Dbsetorder(1)
			If Dbseek(xFilial("SA1")+TM0->TM0_CLIENT+TM0->TM0_LOJA)
				lSA1 := .t.
			Endif
		Endif

		aArea := GetArea()
		aAreaSM0 := SM0->( GetArea() )
		dbSelectArea( "SM0" )
		dbSeek( cEmpAnt + AllTrim( TMY->TMY_FILIAL ) )
		If Type("nTipEnd") == "N" .And. nTipEnd == 1          //Se Cobrança usa os endereços de cobrança )
			_NOMECOM := SM0->M0_NOMECOM
			_ENDCOB  := SM0->M0_ENDCOB
		Else 			//Se Fiscal usa os endereços de Fiscal
			_NOMECOM := SM0->M0_NOMECOM
			_ENDCOB  := SM0->M0_ENDENT
		EndIf
		_CGC     := SM0->M0_CGC
		RestArea(aAreaSM0)
		RestArea(aArea)

		DbSelectArea("TM0")
		DbSetOrder(1)
		DbSeek(xFilial("TM0")+TMY->TMY_NUMFIC)

		DbSelectArea("SRA")
		DbSetOrder(1)
		If DbSeek(TM0->TM0_FILFUN+TM0->TM0_MAT)

			If nCCouDep == 1 //Caso seja por Centro de Custo.
				DbSelectArea(cAlias)
				DbSetOrder(1)
				DbSeek(xFilial(cAlias)+SRA->RA_CC)
				cDesCusto  := Substr(Alltrim(SRA->RA_CC)+" - "+&cDescr,1,44)
			Else //Caso seja por Departamento.
				DbSelectArea("SQB")
				DbSetOrder(1)//QB_FILIAL+QB_DEPTO
				If DbSeek(xFilial("SQB")+SRA->RA_DEPTO)
					cDesCusto  := Substr(Alltrim(SRA->RA_DEPTO)+" - "+SQB->QB_DESCRIC,1,44)
				Endif
			Endif

			cFunSav := fFuncData( SRA->RA_FILIAL, SRA->RA_MAT, SRA->RA_CODFUNC, TMY->TMY_DTGERA )
			DbSelectArea("SRJ")
			DbSetOrder(1)
			DbSeek(xFilial("SRJ")+cFunSav)
			cDesFuncao := Substr(Alltrim(TM0->TM0_CODFUN)+" - "+SRJ->RJ_DESC,1,36)

			If TMY->TMY_NATEXA == "3"
				cFilMat := cFilAnt
				If TMY->(FieldPos("TMY_FILFUN")) > 0
					If !Empty(TMY->TMY_FILFUN)
						cFilMat := TMY->TMY_FILFUN
					Endif
				Endif

				If TMY->(FieldPos("TMY_CC")) > 0 .And. nCCouDep == 1 //Caso tenha um novo centro de custo.
					Dbselectarea(cAlias)
					Dbsetorder(1)
					If Dbseek(xFilial(cAlias,cFilMat)+TMY->TMY_CC)
						cDesCusto  := Substr(Alltrim(TMY->TMY_CC)+" - "+&cDescr,1,44)
					Endif
				ElseIf TMY->(FieldPos("TMY_NOVDEP")) > 0 .And. nCCouDep == 2 //Caso tenha um novo departamento. TMY_NOVDEP
					Dbselectarea("SQB")
					Dbsetorder(1)//QB_FILIAL+QB_DEPTO
					If DbSeek(xFilial("SQB")+TMY->TMY_NOVDEP)
						cDesCusto  := Substr(Alltrim(TMY->TMY_NOVDEP)+" - "+SQB->QB_DESCRIC,1,44)
					Endif
				Endif

				If TMY->(FieldPos("TMY_CODFUN")) > 0
					Dbselectarea("SRJ")
					Dbsetorder(1)
					If Dbseek(xFilial("SRJ",cFilMat)+TMY->TMY_CODFUN)
						cDesFuncao := Substr(Alltrim(TMY->TMY_CODFUN)+" - "+SRJ->RJ_DESC,1,36)
					Endif
				Endif
			Endif
		Else
			lTM0 := .t.
		EndIf

		DbSelectArea("TMK")
		DbSetOrder(1)
		DbSeek(xFilial("TMK")+TMY->TMY_CODUSU)
		cNOMEMED := TMK->TMK_NOMUSU
		cCRMMDE  := TMK->TMK_NUMENT
		cTELMED  := TMK->TMK_TELUSU
		cENDMED  := TMK->TMK_ENDUSU
		lDo := .t.
		cNOMERES := cNOMEMED
		cCRMRES  := cCRMMDE
		cTELRES  := cTELMED
		cENDRES  := cENDMED
		DbSelectArea("TMW")
		Dbsetorder(1)
		Dbseek(xFilial("TMW")+"999999",.t.)
		Dbskip(-1)
		While !Bof() .and. lDo .and. xFilial("TMW") == TMW->TMW_FILIAL
			cDtgera := TMY->TMY_DTGERA
			If cDtgera >= TMW->TMW_DTINIC .and. cDtgera <= TMW->TMW_DTFIM
				DbSelectArea("TMK")
				DbSetOrder(1)
				If DbSeek(xFilial("TMK")+TMW->TMW_CODUSU)
					cNOMERES := TMK->TMK_NOMUSU
					cCRMRES  := TMK->TMK_NUMENT
					cTELRES  := TMK->TMK_TELUSU
					cENDRES  := TMK->TMK_ENDUSU
					lDo := .f.
				Endif
			Endif
			Dbselectarea("TMW")
			Dbskip(-1)
		End

		cINDPAR := STR0118 // "Apto"
		If TMY->TMY_INDPAR == '2'
			cINDPAR := STR0119 // "Inapto"
		Elseif TMY->TMY_INDPAR == '3'
			If nPar13 == 1  //1-Imprimir Apto c/ Restrições como Inapto
				cINDPAR := STR0119 // "Inapto"
			Else
				cINDPAR := STR0160 // "Apto Com Restricoes"
			Endif
		Endif

		If cPar10 == 1 //modelo de impressao padrao
			IMPASOM1(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar14,nPar15,nPar17,nCCouDep)
		ElseIF cPar10 == 2 //modelo de impressao grafico 1
			IMPASOM2(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar14,nPar15,nPar17,nCCouDep)
		Else //modelo de impressao grafico 1
			IMPASOM3(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar13,nPar14,nPar15,nPar17,nCCouDep)
		EndIf

		lPrint := .T.

		dbSelectArea("TMY")
		If Empty(TMY->TMY_DTEMIS)
			Begin Transaction
				//-----------------------------------------------------------------------------
				// Faz a integração com o módulo de Produto Fiscal Unico - TAF ( nModulo 84 )
				//-----------------------------------------------------------------------------
				lRet := MDTASOTAF( 3 , .T. )

				RecLock('TMY',.F.)
				TMY->TMY_DTEMIS := stod("__/__/__")//dDataBase
				MsUnLock('TMY')
			End Transaction
		Endif

	Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IMPASOM1 ³ Autor ³ Inacio Luiz Kolling   ³ Data ³18/05/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do ASO modelo 1                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR465  e MDTA200                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IMPASOM1(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar14,nPar15,nPar17,nCCouDep)
	Local XX,yy,cc,LinhaCorrente,i,nLCorrente
	Local aCampos2 := {}
	Local nCampos := 0

	Private lTmpDFis  := If( Type("lDefisTM0")!="L" , .F. , If( lDefisTM0 , (TM0->TM0_TIPDEF<>"0" .And. !Empty(TM0->TM0_TIPDEF)) , .F. ) ) //Indica se o funcionario/candidato é deficiente
	Private lTitulo	:= .F.
	Private lQbVia 	:= .F.
	Private lPagIn    := .T.
	Private lFlag 		:= .T.
	Private nViaAtual := 0
	Private liFim
	Private aRiscos   := {}
	Private aEXAMES   := {}
	Private nPagAt 	:= 1
	Private nPagTot 	:= 1
	Private lImpObs   := .F.
	Private lImpRest  := .F.
	Private cObs      := ""
	Private cObsAd    := ""
	Private cObsRestri:= ""
	Private LinhasMemoObs
	Private LinhasAso
	Private LinhasRes
	Private cNomeFunc:=""

	Default nPar14 := 2
	Default nPar15 := 1
	Default nCCouDep := 1

	If ExistBlock("MDTR4652")
		cObsAd := ExecBlock("MDTR4652")
		If ValType(cObsAd) != "C"
			cObsAd := ""
		Endif
	Endif

	//Verifica restricoes
	If (nPar17 == 2) .or. (nPar17 == 3) .and. TMY->TMY_INDPAR == "3"
		cObsRestri := f465RESTRI(TMY->TMY_NUMFIC, TMY->TMY_DTPROG, nPar17)
	Endif

	nMdRel := 1

	If cLOGOM == 1//nao imprime logo
		liFim := 72
		li := 0
	Endif

	If lSigaMdtps

		For XX := 1 to nVias

			nPagAt := 1
			nPagTot := 1

			If cLOGOM == 2//imprime logo
				liFim := 55
				MDTR465LOG()
			Endif

			If (nViaAtual == 0) .or. (nViaAtual == 1) .or. (nViaAtual == 2)
				nViaAtual += 1
			EndIf

			MDTR465CBL(nVias, nViaAtual, lTmpDFis , nCCouDep)

			lPRIN   := .F.
			lFlag   := .T.

			/*Obtem total de paginas do relatorio.
			Chamada das funcoes para referente ao conteudo variavel do relatorio.
			aRiscos, aEXAMES, Memos TMY_DESCRI e TMZ->TMZ_DESCRI*/
			nPagTot := NGNRPAGASO(nImpNR7)

			Somalin(,nCCouDep)
			@Li,000 PSay STR0031 //"|---------------------------------  Riscos  -----------------------------------|"

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If lFlag
						lFlag := .F.
						Somalin(,nCCouDep)
						@Li,000 PSay "|"
						@Li,002 PSay SubStr(Alltrim(aRiscos[i][2]),1,37)
					Else
						lFlag := .T.
						@Li,041 PSay SubStr(Alltrim(aRiscos[i][2]),1,37)
						@Li,079 PSay "|"
					EndIf
				Next i
			ElseIf !lPRIN
				cTextoRis := STR0111 //"Não há risco ocupacional específico para a atividade."
				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,002 PSay MemoLine(cTextoRis,75,1)
				@Li,079 PSay "|"
			Endif

			If lFlag == .F.
				@Li,079 PSay "|"
			EndIf

			If ExistBlock( "MDTR4653" )
				ExecBlock( "MDTR4653" , .F. , .F. )
			Else
				lPRIN2 := .f.
				/*
				If cGrpExam == "2" //Agrupa os exames por Data
				aTmpExa := fExaAgrupado()
				For yy := 1 to Len(aTmpExa)

				If !lPRIN2
				Somalin(,nCCouDep)
				@Li,000 PSay STR0033 //"|---------------------------------  Exames  -----------------------------------|"
				lPRIN2 := .t.
				Endif
				nLMemo := MLCOUNT(aTmpExa[yy,3],60)
				For nLCorrente := 1 to nLMemo
				SomaLin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,002 PSay MemoLine(aTmpExa[yy,3],60,nLCorrente)
				If nLCorrente == 1
				@Li,065 PSay aTmpExa[yy,1] PICTURE '9999/9999/9999'
				Endif
				@Li,079 PSay "|"
				Next LCorrente
				Next yy
				Else
				*/
				//		    msgalert("entrei aqui")


				If !EMPTY(TMY->TMY_NOVFUN)
					_cFuncao:= TMY->TMY_NOVFUN
					_Ccc:=TMY->TMY_NOVCC
				Else
					_cFuncao:= POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CODFUN")
					_Ccc:=POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CC")
				EndIf
				cQuery := "SELECT * FROM " + RetSqlName('TN0') +" TN0," + RetSqlName('TN2') +" TN2," + RetSqlName('TO1') +" TO1" "
				cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
				cQuery += " AND TN2.D_E_L_E_T_ <> '*'
				cQuery += " AND TO1.D_E_L_E_T_ <> '*'
				cQuery += " AND TN0_CODFUN = '" + _cFuncao + "'"
				cQuery += " AND TN0_FILIAL = TN2_FILIAL"
				cQuery += " AND TN0_NUMRIS = TN2_NUMRIS"
				cQuery += " AND TN0_NUMRIS = TO1_NUMRIS"
				cQuery += " AND TO1_LAUDO = '" + mv_par21 + "'"
				cQuery += " AND TN0_CC = '" + _Ccc + "'"

				cQuery += " ORDER BY TN2_EXAME"

				TCQUERY cQuery NEW ALIAS "TRB1"



				_Exameant:= " "

				dbSelectArea("TRB1")
				DbGoTop()

				While !EOF()

					_DescExame:=POSICIONE("TM4",1,xFilial("TM4")+trb1->TN2_EXAME,"TM4_NOMEXA")

					If trb1->TN2_EXAME <> _Exameant
						//		msgalert(trb1->TN2_EXAME+" - " +_Exameant)
						oPrint:Say(lin,90,SubStr(_DescExame,1,40),oFont12)
						oPrint:Say(lin,1970,"____/____/____",oFont12)
						lin+=55
						lPRIN:=.t.
					Endif

					//	Next yy
					_Exameant:=trb1->TN2_EXAME

					dbSelectArea("TRB1")
					DbSkip()
				Enddo
				trb1 -> (dbclosearea ())
				//			Endif
				If !lPRIN2 .and. !lPRIN
					cTextoExa := STR0034 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."
					Somalin(,nCCouDep)
					@Li,000 PSay STR0033 //"|---------------------------------  Exames  -----------------------------------|"
					Somalin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,002 PSay MemoLine(cTextoExa,75,1)
					@Li,079 PSay "|"
					Somalin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,002 PSay MemoLine(cTextoExa,75,2)
					@Li,079 PSay "|"
				Endif
			EndIf

			lTitulo := .T.
			Somalin(,nCCouDep)
			lTitulo := .F.
			@Li,000 PSay STR0035 //"|------------------------------- Coordenador PCMSO ----------------------------|"

			Somalin(,nCCouDep)
			@Li,000 PSay STR0036 //"|Medico...:"
			@Li,012 PSAY Substr(cNOMERES,1,30)
			@Li,048 PSAY STR0037 //"Tel. Contato.:"
			If !empty(cTELRES)
				@Li,063 PSay cTELRES
			Endif
			@Li,079 PSay "|"

			Somalin(,nCCouDep)
			@Li,000 PSay STR0038         //"|Endereco..:"
			If !empty(cENDRES)
				@Li,012 PSay Substr(cENDRES,1,30)
			Endif

			@Li,057 PSay STR0045 //"CRM.:"
			@Li,063 PSAY cCRMRES PICTURE '999999999999'
			@Li,079 PSay "|"

			lTitulo := .T.
			Somalin(,nCCouDep)

			If (Li + 10) > liFim - 3
				@Li,000 PSAY Replicate("-",80)
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := Round((Len(cPagina)/2),1) - 1
				@055,(040 - nPosPag) PSAY cPagina
				nPagAt++
				lPagIn  := .F.
				Li := 0
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lQbVia  := .T.
			EndIf
			lTitulo := .F.
			@Li,000 PSay STR0040 //"|------------------------------- Realizacao -----------------------------------|"

			Somalin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 pSay STR0161+Str(nPar12,1)+STR0162 //"Declaro que recebi a "###"ª via do ASO"
			@Li,079 PSay "|"

			Somalin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,079 PSay "|"

			Somalin(,nCCouDep)
			@Li,000 PSay STR0041 //"|Assinatura.: ______________________________  Ass.: __________________________ |"
			If !Empty(SRA->RA_MAT)
				If !Empty(SRA->RA_NOMECMP)
					cNomeFunc:=SRA->RA_NOMECMP
				Else
					cNomeFunc:=SRA->RA_NOME
				Endif
			ELse
				cNomeFunc:=TM0->TM0_NUMFIC + ' - ' + TM0->TM0_NOMFIC
			Endif
			nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),28) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
			For LinhaCorrente := 1 To nLinhasMemo
				Somalin(,nCCouDep)
				cTexte :=MemoLine(cNomeFunc,28,LinhaCorrente)
				If LinhaCorrente == 1
					@Li,000 PSay STR0042 //"|Funcionario:"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0043 //"Resp:"
					@Li,050 PSay Substr(cNOMEMED,1,28)
					@Li,079 PSay "|"
				ElseIf LinhaCorrente == 2
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0045 //"CRM.:"
					@Li,050 PSay cCRMMDE
					@Li,079 PSay "|"
				ElseIf LinhaCorrente == 3
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0046 //"End.:"
					@Li,050 PSay Substr(cENDMED,1,26)
					@Li,079 PSay "|"
				ElseIf LinhaCorrente == 4
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0047 //"Tel.:"
					@Li,050 PSay cTELMED
					@Li,079 PSay "|"
				Else
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,079 PSay "|"
				EndIf
			Next LinhaCorrente
			Somalin(,nCCouDep)
			@Li,000 PSay STR0044 //"|Data.......:"
			@Li,015 PSay dDataBase PICTURE "9999/9999/99999"
			lPrintLin := .F.
			If LinhaCorrente <= 2
				@Li,044 PSay STR0045 //"CRM.:"
				@Li,050 PSay cCRMMDE
				@Li,079 PSay "|"
				Somalin(,nCCouDep)
				lPrintLin := .T.
			EndIf
			If LinhaCorrente <= 3
				If lPrintLin
					@Li,000 PSay "|"
				EndIf
				@Li,044 PSay STR0046 //"End.:"
				@Li,050 PSay  Substr(cENDMED,1,26)
				@Li,079 PSay "|"
				Somalin(,nCCouDep)
				lPrintLin := .T.
			EndIf
			If LinhaCorrente <= 4
				If lPrintLin
					@Li,000 PSay "|"
				EndIf
				@Li,044 PSay STR0047 //"Tel.:"
				@Li,050 PSay cTELMED
				@Li,079 PSay "|"
				Somalin(,nCCouDep)
				lPrintLin := .T.
			EndIf
			If !lPrintLin
				@Li,079 PSay "|"
				Somalin(,nCCouDep)
			EndIf
			@Li,000 PSay "|"
			@Li,079 PSay "|"

			Somalin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 PSay Replicate("-",78)
			@li,079 PSay "|"

			Somalin(,nCCouDep)
			@Li,000 PSay STR0048  //"|Parecer.:"
			If nPar15 == 1
				@Li,011 PSay  cINDPAR  PICTURE "@!"
				@Li,042 PSay STR0205 //"Natureza.:"
				If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
					@ Li,055 PSAY Substr(aTMYcombo[nIND],3,20) PICTURE "@!"
				Endif
				@Li,079 PSay "|"
				If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0 .AND. !Empty(TMY->TMY_NOVFUN)
					Somalin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,042 PSay STR0204+".:"//"Função"
					@Li,055 PSAY SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,17) PICTURE "@!"
					@li,079 PSay "|"
				Endif
			Else
				@Li,011 PSay "( )" + STR0118 + "   ( )" + STR0119 + "   ( )" + STR0160 //"Apto"#"Inapto"#"Apto Com Restricoes"
				@Li,079 PSay "|"
				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSay STR0205 //"Natureza.:"
				If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
					@ Li,014 PSAY Substr(aTMYcombo[nIND],3,20) PICTURE "@!"
				Endif
				@Li,079 PSay "|"
				If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0 .AND. !Empty(TMY->TMY_NOVFUN)
					Somalin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0204+".:"//"Função"
					@Li,014 PSAY SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,17) PICTURE "@!"
					@li,079 PSay "|"
				Endif
			Endif
			If TMY->(FieldPos("TMY_ALTURA")) > 0 .AND. !Empty( TMY->TMY_ALTURA )
				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSay STR0203 //"Trabalho em Altura:"
				@Li,014 PSAY AllTrim( NGRETSX3BOX( "TMY_ALTURA", TMY->TMY_ALTURA ) )
				@li,079 PSay "|"
			EndIf
			If TMY->(FieldPos("TMY_CONFIN")) > 0 .AND. !Empty( TMY->TMY_CONFIN )
				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSay STR0207 //"Trabalho espaço confinado:"
				@Li,031 PSAY AllTrim( NGRETSX3BOX( "TMY_CONFIN", TMY->TMY_CONFIN ) )
				@li,079 PSay "|"
			EndIf
			If TMY->(FieldPos("TMY_TMC")) > 0 .AND. !Empty( TMY->TMY_TMC )
				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSay STR0208 //"Transporte e movimentação de carga:"
				@Li,037 PSAY AllTrim( NGRETSX3BOX( "TMY_TMC", TMY->TMY_TMC ) )
				@li,079 PSay "|"
			EndIf

			If NGIFDICIONA("SX3","TY7",1,.F.)
				dbSelectArea( "TY7" )
				dbSetOrder( 1 )
				If dbSeek( xFilial("TY7") + TMY->TMY_NUMASO )
					While !Eof()
						If TY7->TY7_TIPERM == "1" .And. aScan( aCampos2, { |x| x[ 1 ] == "1" }) == 0
							aAdd( aCampos2, { "1" , STR0209 , STR0219 } )//"Plataforma:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "2" .And. aScan( aCampos2, { |x| x[ 1 ] == "2" }) == 0
							aAdd( aCampos2,{ "2", STR0210 , STR0219 } )//"Manutenção Civil:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "3" .And. aScan( aCampos2, { |x| x[ 1 ] == "3" }) == 0
							aAdd( aCampos2,{ "3" , STR0211 , STR0219 } )//"Explosivos:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "5" .And. aScan( aCampos2, { |x| x[ 1 ] == "5" }) == 0
							aAdd( aCampos2,{ "5" , STR0212 , STR0219 } )//"Escavações/Demolições:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "6" .And. aScan( aCampos2, { |x| x[ 1 ] == "6" }) == 0
							aAdd( aCampos2,{ "6" , STR0213 , STR0219 } )// "Eletricidade:"  ## "Sim"
						ElseIf TY7->TY7_TIPERM == "7" .And. aScan( aCampos2, { |x| x[ 1 ] == "7" }) == 0
							aAdd( aCampos2,{ "7" , STR0214 , STR0219 } )//"Solda (A Quente):" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "9" .And. aScan( aCampos2, { |x| x[ 1 ] == "9" }) == 0
							aAdd( aCampos2,{ "9" , STR0215 , STR0219 } )//"A Frio:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "A" .And. aScan( aCampos2, { |x| x[ 1 ] == "A" }) == 0
							aAdd( aCampos2,{ "A" , STR0216 , STR0219 } )//"Radiação:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "B" .And. aScan( aCampos2, { |x| x[ 1 ] == "B" }) == 0
							aAdd( aCampos2,{ "B" , STR0217 , STR0219 } )//"Pressão:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_ALTURA")) > 0 .And. TY7->TY7_TIPERM == "4" .And. aScan( aCampos2, { |x| x[ 1 ] == "4" }) == 0
							aAdd( aCampos2,{ "4" , STR0203 , STR0219 } )//"Altura:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_CONFIN")) > 0 .And. TY7->TY7_TIPERM == "8" .And. aScan( aCampos2, { |x| x[ 1 ] == "8" }) == 0
							aAdd( aCampos2,{ "8" , STR0207 , STR0219 } )//"Confinado:" ## "Sim"
						EndIf
						TY7->( dbSkip() )
					End
				Endif

				For nCampos := 1 To Len(aCampos2)
					Somalin(,nCCouDep)
					nLinhCamp := Len( aCampos2[ nCampos , 2 ] ) + 3
					@Li,000 PSay "|"
					@Li,001 PSay aCampos2[ nCampos , 2 ] //Imprime nome da permissão
					@Li,nLinhCamp PSAY Alltrim( aCampos2[ nCampos , 3 ] ) //Status da permissão
					@li,079 PSay "|"
				Next nCampos

				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@li,079 PSay "|"
			Endif

			lPRIN := .T.
			For LinhaCorrente := 1 to LinhasAso
				if !empty((MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente)))
					If lPRIN
						Somalin(,nCCouDep)
						@Li,000 PSay STR0050+":" //"|Procedimento"
						lPRIN := .F.
					Else
						Somalin(,nCCouDep)
						@Li,000 PSay "|"
					Endif

					@Li,015 PSAY (MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente))
					@Li,079 PSay "|"
				Else
					Exit
				Endif
			Next LinhaCorrente

			If lImpRest
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasRes
					If lPRIN
						lTitulo := .T.
						Somalin(,nCCouDep)
						lTitulo := .F.
						@Li,000 PSay STR0185//"|--------------------------------- Restrições ---------------------------------|"
						lPRIN := .f.
					Endif
					Somalin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,005 PSAY (MemoLine(cObsRestri,70,LinhaCorrente))
					@Li,079 PSay "|"
				Next LinhaCorrente
			Endif

			If lImpObs
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasMemoObs
					If lPRIN
						lTitulo := .T.
						Somalin(,nCCouDep)
						lTitulo := .F.
						@Li,000 PSay STR0051 //"|---------------------------------- Observação --------------------------------|"
						lPRIN := .f.
					Endif
					Somalin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,005 PSAY (MemoLine(cObs,70,LinhaCorrente))
					@Li,079 PSay "|"
				Next LinhaCorrente
			Endif

			If (Li + 1) <= (liFim - 3)
				Somalin(,nCCouDep)
			Else
				Li++
			EndIf
			@Li,000 PSay Replicate("-",80)

			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1

			If cLOGOM != 1 .or. nPORPAG != 2 .or. XX != 1 .or. Li > 34 .or. lQbVia
				If nPORPAG == 2 .and. XX > 1
					Somalin(,nCCouDep)
					@li+1,(040 - nPosPag) PSAY cPagina
				Else
					@liFim-1,(040 - nPosPag) PSAY cPagina
				Endif
			Endif

			If cLOGOM == 1 //sem logo
				If nPORPAG == 2  // Duas por p gina
					If XX == 1
						If Li < 35
							If !lQbVia
								Somalin(,nCCouDep)
								@Li,(040 - nPosPag) PSAY cPagina
								For cc := Li to 34
									Somalin(,nCCouDep)
								Next cc
							Else
								Li := 0
							EndIf
						Else
							Li := 0
						Endif
					Else
						Li := 0
					Endif
				Else
					Li := 0
				Endif
			Endif
			lQbVia := .F.
		Next XX

	Else

		For XX := 1 to nVias

			nPagAt := 1
			nPagTot := 1

			If cLOGOM == 2//imprime logo
				liFim := 55
				MDTR465LOG()
			Endif

			If (nViaAtual == 0) .or. (nViaAtual == 1) .or. (nViaAtual == 2)
				nViaAtual := nViaAtual + 1
			EndIf

			MDTR465CBL(nVias, nViaAtual, lTmpDFis, nCCouDep)

			lPRIN   := .F.
			lFlag   := .T.

			/*Obtem total de paginas do relatorio.
			Chamada das funcoes para referente ao conteudo variavel do relatorio.
			aRiscos, aEXAMES, Memos TMY_DESCRI e TMZ->TMZ_DESCRI*/
			nPagTot := NGNRPAGASO(nImpNR7)

			Somalin(,nCCouDep)
			@Li,000 PSay STR0031 //"|---------------------------------  Riscos  -----------------------------------|"

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If lFlag
						lFlag := .F.
						Somalin(,nCCouDep)
						@Li,000 PSay "|"
						@Li,002 PSay SubStr(Alltrim(aRiscos[i][2]),1,37)
					Else
						lFlag := .T.
						@Li,041 PSay SubStr(Alltrim(aRiscos[i][2]),1,37)
						@Li,079 PSay "|"
					EndIf
				Next i
			ElseIf !lPRIN
				cTextoRis := STR0111 //"Não há risco ocupacional específico para a atividade."
				Somalin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,002 PSay MemoLine(cTextoRis,75,1)
				@Li,079 PSay "|"
			EndIf

			If lFlag == .F.
				@Li,079 PSay "|"
			EndIf

			If ExistBlock( "MDTR4653" )
				ExecBlock( "MDTR4653" , .F. , .F. )

			Else


				lPRIN2 := .f.
				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					For yy := 1 to Len(aTmpExa)
						If !lPRIN2
							Somalin(,nCCouDep)
							@Li,000 PSay STR0033 //"|---------------------------------  Exames  -----------------------------------|"
							lPRIN2 := .t.
						Endif
						nLMemo := MLCOUNT(aTmpExa[yy,3],60)
						For nLCorrente := 1 to nLMemo
							SomaLin(,nCCouDep)
							@Li,000 PSay "|"
							@Li,002 PSay MemoLine(aTmpExa[yy,3],60,nLCorrente)
							If nLCorrente == 1
								@Li,065 PSay aTmpExa[yy,1] PICTURE '9999/9999/9999'
							Endif
							@Li,079 PSay "|"
						Next LCorrente
					Next yy
				Else


					For yy := 1 to len(aEXAMES)



						cExame := ""
						dDateResultado := ""

						//					If !Empty(aEXAMES[yy][2])
						DbSelectArea("TM5")
						dbSetOrder(06)
						DbSeek(xFilial('TM5')+TMY->TMY_NUMFIC+aEXAMES[yy][3])
						cExame := TM5->TM5_EXAME
						dDateResultado := TM5->TM5_DTRESU
						//					Endif

						If cRelExam == "2"
							If Empty(cExame)
								DbSelectArea("TKB")
								dbSetOrder(01)
								DbSeek(xFilial('TKB')+TMY->TMY_NUMASO+aEXAMES[yy][3])
								cExame := TKB->TKB_EXAME
								dDateResultado := ""
							Endif
						Endif

						If !lPRIN2
							Somalin(,nCCouDep)
							@Li,000 PSay STR0033 //"|---------------------------------  Exames  -----------------------------------|"
							lPRIN2 := .t.
						Endif

						If MOD(yy,2) <> 0
							Somalin(,nCCouDep)
							@Li,000 PSay "|"
							nCOL := 2
						Else
							SomaLin(,nCCouDep)
							@Li,000 PSay "|"
							//nCOL := 41
						Endif

						DbSelectArea("TM4")
						DbSetOrder(1)
						DbSeek(xFilial("TM4") + cExame)

						@Li,nCOL PSay SUBSTR(TM4->TM4_NOMEXA,1,38)
						@Li,nCOL+55 PSay dDateResultado PICTURE '9999/9999/9999'

						If nCOL > 30 .OR. yy == len(aEXAMES)
							@Li,079 PSay "|"
						else
							@Li,079 PSay "|"
						Endif

					Next yy
				Endif

				If !lPRIN2 .and. !lPRIN
					cTextoExa := STR0034 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."
					SomaLin(,nCCouDep)
					@Li,000 PSay STR0033 //"|---------------------------------  Exames  -----------------------------------|"
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,002 PSay MemoLine(cTextoExa,75,1)
					@Li,079 PSay "|"
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,002 PSay MemoLine(cTextoExa,75,2)
					@Li,079 PSay "|"
				Endif
			EndIf

			lTitulo := .T.
			SomaLin(,nCCouDep)
			lTitulo := .F.
			@Li,000 PSay STR0035 //"|------------------------------- Coordenador PCMSO ----------------------------|"
			SomaLin(,nCCouDep)
			@Li,000 PSay STR0036 //"|Medico...:"
			@Li,012 PSAY Substr(cNOMERES,1,30)
			@Li,048 PSAY STR0037 //"Tel. Contato.:"
			If !empty(cTELRES)
				@Li,063 PSay cTELRES
			Endif
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0038         //"|Endereco..:"
			If !empty(cENDRES)
				@Li,012 PSay Substr(cENDRES,1,30)
			Endif

			@Li,057 PSay STR0045 //"CRM.:"
			@Li,063 PSAY cCRMRES PICTURE '999999999999'
			@Li,079 PSay "|"

			lTitulo := .T.
			SomaLin(,nCCouDep)

			If (Li + 10) > liFim - 3
				@Li,000 PSAY Replicate("-",80)
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := Round((Len(cPagina)/2),1) - 1
				@055,(040 - nPosPag) PSAY cPagina
				nPagAt++
				lPagIn  := .F.
				Li := 0
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lQbVia  := .T.
			EndIf
			lTitulo := .F.

			@Li,000 PSay STR0040 //"|------------------------------- Realizacao -----------------------------------|"

			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 pSay STR0161+Str(nPar12,1)+STR0162 //"Declaro que recebi a "###"ª via do ASO"
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0041//"|Assinatura.: ____________________________  Ass.: ____________________________ |"

			If !Empty(SRA->RA_MAT)
				If !Empty(SRA->RA_NOMECMP)
					cNomeFunc:=SRA->RA_NOMECMP
				Else
					cNomeFunc:=SRA->RA_NOME
				Endif
			ELse
				cNomeFunc:=TM0->TM0_NUMFIC + '- ' + TM0->TM0_NOMFIC
			Endif
			nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),28) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
			For LinhaCorrente := 1 To nLinhasMemo
				SomaLin(,nCCouDep)
				cTexte :=MemoLine(cNomeFunc,28,LinhaCorrente)
				If LinhaCorrente == 1
					@Li,000 PSay STR0042 //"|Funcionario:"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0043 //"Resp:"
					@Li,050 PSay Substr(cNOMEMED,1,28)
					@Li,079 PSay "|"
				ElseIf LinhaCorrente == 2
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0045 //"CRM.:"
					@Li,050 PSay cCRMMDE
					@Li,079 PSay "|"
				ElseIf LinhaCorrente == 3
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0046 //"End.:"
					@Li,050 PSay Substr(cENDMED,1,26)
					@Li,079 PSay "|"
				ElseIf LinhaCorrente == 4
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,044 PSay STR0047 //"Tel.:"
					@Li,050 PSay cTELMED
					@Li,079 PSay "|"
				Else
					@Li,000 PSay "|"
					@Li,014 PSay Substr(cTexte,1,28)// Nome
					@Li,079 PSay "|"
				EndIf
			Next LinhaCorrente
			SomaLin(,nCCouDep)
			@Li,000 PSay STR0044 //"|Data.......:"
			@Li,015 PSay dDataBase PICTURE "9999/9999/9999"
			lPrintLin := .F.
			If LinhaCorrente <= 2
				@Li,044 PSay STR0045 //"CRM.:"
				@Li,050 PSay cCRMMDE
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				lPrintLin := .T.
			EndIf
			If LinhaCorrente <= 3
				If lPrintLin
					@Li,000 PSay "|"
				EndIf
				@Li,044 PSay STR0046 //"End.:"
				@Li,050 PSay  Substr(cENDMED,1,26)
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				lPrintLin := .T.
			EndIf
			If LinhaCorrente <= 4
				If lPrintLin
					@Li,000 PSay "|"
				EndIf
				@Li,044 PSay STR0047 //"Tel.:"
				@Li,050 PSay cTELMED
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				lPrintLin := .T.
			EndIf
			If !lPrintLin
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
			EndIf
			@Li,000 PSay "|"
			@Li,079 PSay "|"
			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 PSay Replicate("-",78)
			@li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0048  //"|Parecer.:"
			If nPar15 == 1
				@Li,011 PSay  cINDPAR  PICTURE "@!"
				@Li,041 PSay STR0205 //"Natureza.....:"
				If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
					@ Li,055 PSAY Substr(aTMYcombo[nIND],3,20) PICTURE "@!"
				Endif
				@Li,079 PSay "|"
				cNovFun := ""
				cNovCC	:= ""
				cNovTar	:= ""
				cDepto	:= ""
				If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0
					If TMY->(FieldPos("TMY_EMPFUT")) > 0 .And. TMY->(FieldPos("TMY_FILFUT")) > 0

						aTblOpen := { { "SRJ" , 01 } , { "CTT" , 01 }, { "SQB" , 01} , { "TN5" , 01 } }
						cEmpBkp	:= ""
						cFilBkp	:= ""
						cEmpFut := TMY->TMY_EMPFUT
						cFilFut := TMY->TMY_FILFUT

						If cEmpFut <> cEmpAnt .And. !Empty( cEmpFut )
							//Bkp da empresa e filial
							cEmpBkp := cEmpAnt
							cFilBkp := cFilAnt

							NGPrepTBL( aTblOpen , cEmpFut , cFilFut )

							cEmpAnt := cEmpFut
							cFilAnt := cFilFut
						ElseIf cFilFut <> cFilAnt .And. !Empty( cFilFut )
							cFilBkp := cFilAnt
							cFilAnt := cFilFut
						EndIf
						If !Empty( TMY->TMY_NOVCC )
							cNovCC := SubStr(NGSEEK("CTT",TMY->TMY_NOVCC,1,"CTT->CTT_DESC01"),1,23)
						EndIf
						If !Empty( TMY->TMY_NOVFUN )
							cNovFun := SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,23)
						EndIf
						If !Empty( TMY->TMY_NOVTAR )
							cNovTar := SubStr(NGSEEK("TN5",TMY->TMY_NOVTAR,1,"TN5->TN5_NOMTAR"),1,23)
						EndIf
						If TMY->(FieldPos("TMY_NOVDEP")) > 0
							If !Empty( TMY->TMY_NOVDEP )
								cDepto := SubStr(NGSEEK("SQB",TMY->TMY_NOVDEP,1,"SQB->QB_DESCRIC"),1,23)
							EndIf
						EndIf

						//Retorna para empresa e filial correta
						If !Empty( cEmpBkp ) .And. cEmpBkp <> cEmpAnt
							NGPrepTBL( aTblOpen , cEmpBkp , cFilBkp )

							cEmpAnt := cEmpBkp
							cFilAnt := cFilBkp
						ElseIf !Empty( cFilBkp ) .And. cFilBkp <> cFilAnt
							cFilAnt := cFilBkp
						EndIf

					EndIf

					If Empty( cNovCC )
						cNovCC := SubStr(NGSEEK("CTT",TMY->TMY_NOVCC,1,"CTT->CTT_DESC01"),1,23)
					EndIf
					If Empty( cNovFun )
						cNovFun := SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,23)
					EndIf
					If Empty( cNovTar )
						cNovTar := SubStr(NGSEEK("TN5",TMY->TMY_NOVTAR,1,"TN5->TN5_NOMTAR"),1,23)
					EndIf
					If TMY->(FieldPos("TMY_NOVDEP")) > 0
						If Empty( cDepto )
							cDepto := SubStr(NGSEEK("SQB",TMY->TMY_NOVDEP,1,"SQB->QB_DESCRIC"),1,23)
						EndIf
					EndIf
					SomaLin(,nCCouDep)

					@Li,000 PSay "|"
					@Li,041 PSay STR0242+"......:" //"Novo CC"
					@Li,055 PSAY cNovCC PICTURE "@!"
					@li,079 PSay "|"
					SomaLin(,nCCouDep)

					@Li,000 PSay "|"
					@Li,041 PSay STR0204+"..:"//"Nova Função"
					@Li,055 PSAY cNovFun PICTURE "@!"
					@li,079 PSay "|"
					SomaLin(,nCCouDep)

					@Li,000 PSay "|"
					@Li,041 PSay STR0243+"..:" //"Nova Tarefa"
					@Li,055 PSAY cNovTar PICTURE "@!"
					@li,079 PSay "|"

					If TMY->(FieldPos("TMY_NOVDEP")) > 0
						SomaLin(,nCCouDep)
						@Li,000 PSay "|"
						@Li,041 PSay STR0244+"....:" //"Novo Dep."
						@Li,055 PSAY cDepto PICTURE "@!"
						@li,079 PSay "|"
					EndIf
				Endif
				If TMY->(ColumnPos("TMY_ALTURA")) > 0 .AND. !Empty( TMY->TMY_ALTURA )
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0203 //"Trabalho em Altura:"
					@Li,021 PSAY AllTrim( NGRETSX3BOX( "TMY_ALTURA", TMY->TMY_ALTURA ) )
					@li,079 PSay "|"
				EndIf
				If TMY->(ColumnPos("TMY_CONFIN")) > 0 .AND. !Empty( TMY->TMY_CONFIN )
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0207 //"Trabalho em espaço confinado:"
					@Li,031 PSAY AllTrim( NGRETSX3BOX( "TMY_CONFIN", TMY->TMY_CONFIN ) )
					@li,079 PSay "|"
				EndIf
				If TMY->(ColumnPos("TMY_TMC")) > 0 .AND. !Empty( TMY->TMY_TMC )
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0208 //"Transporte e movimentação de carga:"
					@Li,037 PSAY AllTrim( NGRETSX3BOX( "TMY_TMC", TMY->TMY_TMC ) )
					@li,079 PSay "|"
				EndIf

				If NGIFDICIONA("SX3","TY7",1,.F.)
					dbSelectArea( "TY7" )
					dbSetOrder( 1 )
					If dbSeek( xFilial("TY7") + TMY->TMY_NUMASO )
						While !Eof()
							If TY7->TY7_TIPERM == "1" .And. aScan( aCampos2, { |x| x[ 1 ] == "1" }) == 0
								aAdd( aCampos2, { "1" , STR0209 , STR0219 } )//"Plataforma:" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "2" .And. aScan( aCampos2, { |x| x[ 1 ] == "2" }) == 0
								aAdd( aCampos2,{ "2", STR0210 , STR0219 } )//"Manutenção Civil:" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "3" .And. aScan( aCampos2, { |x| x[ 1 ] == "3" }) == 0
								aAdd( aCampos2,{ "3" , STR0211 , STR0219 } )//"Explosivos:" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "5" .And. aScan( aCampos2, { |x| x[ 1 ] == "5" }) == 0
								aAdd( aCampos2,{ "5" , STR0212 , STR0219 } )//"Escavações/Demolições:" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "6" .And. aScan( aCampos2, { |x| x[ 1 ] == "6" }) == 0
								aAdd( aCampos2,{ "6" , STR0213 , STR0219 } )// "Eletricidade:"  ## "Sim"
							ElseIf TY7->TY7_TIPERM == "7" .And. aScan( aCampos2, { |x| x[ 1 ] == "7" }) == 0
								aAdd( aCampos2,{ "7" , STR0214 , STR0219 } )//"Solda (A Quente):" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "9" .And. aScan( aCampos2, { |x| x[ 1 ] == "9" }) == 0
								aAdd( aCampos2,{ "9" , STR0215 , STR0219 } )//"A Frio:" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "A" .And. aScan( aCampos2, { |x| x[ 1 ] == "A" }) == 0
								aAdd( aCampos2,{ "A" , STR0216 , STR0219 } )//"Radiação:" ## "Sim"
							ElseIf TY7->TY7_TIPERM == "B" .And. aScan( aCampos2, { |x| x[ 1 ] == "B" }) == 0
								aAdd( aCampos2,{ "B" , STR0217 , STR0219 } )//"Pressão:" ## "Sim"
							ElseIf !TMY->(ColumnPos("TMY_ALTURA")) > 0 .And. TY7->TY7_TIPERM == "4" .And. aScan( aCampos2, { |x| x[ 1 ] == "4" }) == 0
								aAdd( aCampos2,{ "4" , STR0203 , STR0219 } )//"Altura:" ## "Sim"
							ElseIf !TMY->(ColumnPos("TMY_CONFIN")) > 0 .And. TY7->TY7_TIPERM == "8" .And. aScan( aCampos2, { |x| x[ 1 ] == "8" }) == 0
								aAdd( aCampos2,{ "8" , STR0207 , STR0219 } )//"Confinado:" ## "Sim"
							EndIf
							TY7->( dbSkip() )
						End
					Endif

					For nCampos := 1 To Len(aCampos2)
						SomaLin(,nCCouDep)
						nLinhCamp := Len( aCampos2[ nCampos , 2 ] ) + 3
						@Li,000 PSay "|"
						@Li,001 PSay aCampos2[ nCampos , 2 ] //Imprime nome da permissão
						@Li,nLinhCamp PSAY Alltrim( aCampos2[ nCampos , 3 ] ) //Status da permissão
						@li,079 PSay "|"
					Next nCampos

					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@li,079 PSay "|"
				Endif
			Else
				@Li,011 PSay "( )" + STR0118 + "   ( )" + STR0119 + "   ( )" + STR0160 //"Apto"#"Inapto"#"Apto Com Restricoes"
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSay STR0205 //"Natureza.:"
				If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
					@ Li,014 PSAY Substr(aTMYcombo[nIND],3,20) PICTURE "@!"
				Endif
				@Li,079 PSay "|"
				If TMY->TMY_NATEXA == "3" .AND. !Empty(TMY->TMY_NOVFUN)
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0204+".:"//"Função"
					@Li,014 PSAY SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,17) PICTURE "@!"
					@li,079 PSay "|"
				Endif
				If TMY->(ColumnPos("TMY_ALTURA")) > 0 .AND. !Empty( TMY->TMY_ALTURA )
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0203 //"Trabalho em Altura:"
					@Li,021 PSAY AllTrim( NGRETSX3BOX( "TMY_ALTURA", TMY->TMY_ALTURA ) ) PICTURE "@!"
					@li,079 PSay "|"
				EndIf
				If TMY->(ColumnPos("TMY_CONFIN")) > 0 .AND. !Empty( TMY->TMY_CONFIN )
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0207 //"Trabalho em espaço confinado:"
					@Li,031 PSAY AllTrim( NGRETSX3BOX( "TMY_CONFIN", TMY->TMY_CONFIN ) )
					@li,079 PSay "|"
				EndIf
				If TMY->(ColumnPos("TMY_TMC")) > 0 .AND. !Empty( TMY->TMY_TMC )
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSay STR0208 //"Transporte e movimentação de carga:"
					@Li,037 PSAY AllTrim( NGRETSX3BOX( "TMY_TMC", TMY->TMY_TMC ) )
					@li,079 PSay "|"
				EndIf
			Endif

			lPRIN := .T.
			For LinhaCorrente := 1 to LinhasAso
				if !empty((MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente)))
					If lPRIN
						SomaLin(,nCCouDep)
						@Li,000 PSay STR0050+":" //"|Procedimento"
						lPRIN := .F.
					Else
						SomaLin(,nCCouDep)
						@Li,000 PSay "|"
					Endif

					@Li,015 PSAY (MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente))
					@Li,079 PSay "|"
				Else
					Exit
				Endif
			Next LinhaCorrente

			If lImpRest
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasRes
					If lPRIN
						lTitulo := .T.
						SomaLin(,nCCouDep)
						lTitulo := .F.
						@Li,000 PSay STR0185//"|--------------------------------- Restrições ---------------------------------|"
						lPRIN := .f.
					Endif
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,005 PSAY (MemoLine(cObsRestri,70,LinhaCorrente))
					@Li,079 PSay "|"
				Next LinhaCorrente
			Endif

			If lImpObs
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasMemoObs
					If lPRIN
						lTitulo := .T.
						SomaLin(,nCCouDep)
						lTitulo := .F.
						@Li,000 PSay STR0051 //"|--------------------------------- Observação ---------------------------------|"
						lPRIN := .f.
					Endif
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,005 PSAY (MemoLine(cObs,70,LinhaCorrente))
					@Li,079 PSay "|"
				Next LinhaCorrente
			Endif

			If (Li + 1) <= (liFim - 3)
				SomaLin(,nCCouDep)
			Else
				Li++
			EndIf
			@Li,000 PSay Replicate("-",80)

			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1

			If cLOGOM != 1 .or. nPORPAG != 2 .or. XX != 1 .or. Li > 34 .or. lQbVia
				If nPORPAG == 2 .and. XX > 1
					SomaLin(,nCCouDep)
					@li+1,(040 - nPosPag) PSAY cPagina
				Else
					@liFim-2,(040 - nPosPag) PSAY cPagina
				Endif
			Endif

			If cLOGOM == 1 //sem logo
				If nPORPAG == 2  // Duas por p gina
					If XX == 1
						If Li < 35
							If !lQbVia
								SomaLin(,nCCouDep)
								@Li,(040 - nPosPag) PSAY cPagina
								For cc := Li to 34
									SomaLin(,nCCouDep)
								Next cc
							Else
								Li := 0
							EndIf
						Else
							Li := 0
						Endif
					Else
						Li := 0
					Endif
				Else
					Li := 0
				Endif
			Endif
			lQbVia := .F.
		Next XX

	Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IMPASOM2 ³ Autor ³ Liber de Esteban      ³ Data ³18/10/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do ASO modelo 2                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR465  e MDTA200                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IMPASOM2(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar14,nPar15,nPar17,nCCouDep)
	Local yy,xx,cc,LinhaCorrente, i,nLCorrente
	Local nLinhasMemo := 0
	Local cNomeFunc := ""
	Local cTexte :=""
	Local aCampos2 := {}
	Local nCampos := 0
	Private lTmpDFis  := (TM0->TM0_TIPDEF<>"0" .And. !Empty(TM0->TM0_TIPDEF))  //Indica se o funcionario/candidato é deficiente fisico
	Private nViaAtual := 0
	Private lTitulo   := .T.
	Private lImpObs   := .F.
	Private lImpRest  := .F.
	Private aRiscos   := {}
	Private aEXAMES   := {}
	Private cObsAd    := ""
	Private cObs      := ""
	Private cObsRestri:= ""
	Private nPagAt 	  := 1
	Private nPagTot   := 1
	Private LinhasMemoObs
	Private LinhasAso
	Private LinhasRes


	Default nPar14 := 2
	Default nPar15 := 1
	Default nCCouDep := 1

	If ExistBlock("MDTR4652")
		cObsAd := ExecBlock("MDTR4652")
		If ValType(cObsAd) != "C"
			cObsAd := ""
		Endif
	Endif


	//Verifica restricoes
	If (nPar17 == 2) .or. (nPar17 ==3) .and. TMY->TMY_INDPAR == "3"
		cObsRestri := f465RESTRI(TMY->TMY_NUMFIC, TMY->TMY_DTPROG, nPar17)
	Endif

	nMdRel := 2

	PRIVATE lin := 150
	PRIVATE oFont16,oFont14,oFont12,oFont11,oFont10,oFont09

	oFont08	:= TFont():New("ARIAL",08,08,,.F.,,,,.F.,.F.)
	oFont09	:= TFont():New("ARIAL",09,09,,.F.,,,,.F.,.F.)
	oFont10	:= TFont():New("ARIAL",10,10,,.F.,,,,.F.,.F.)
	oFont11	:= TFont():New("ARIAL",12,12,,.T.,,,,.T.,.F.)
	oFont12	:= TFont():New("ARIAL",12,12,,.F.,,,,.F.,.F.)
	oFont14	:= TFont():New("ARIAL",14,14,,.F.,,,,.F.,.F.)
	oFont16	:= TFont():New("ARIAL",16,16,,.T.,,,,.T.,.F.)

	If lSigaMdtps

		For XX := 1 to nVias
			oPrint:StartPage()

			nPagAt := 1
			nPagTot := 1

			oPrint:line(lin, 030, lin, 2350)

			If cLOGOM == 2
				MDTR465LOG()
				lin+=20
			EndIf

			If (nViaAtual == 0) .or. (nViaAtual == 1) .or. (nViaAtual == 2)
				nViaAtual := nViaAtual + 1
			EndIf

			lTitulo  := .T.
			MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
			lTitulo  := .F.

			lPRIN   := .F.
			lFlag   := .T.

			/*Obtem total de paginas do relatorio.
			Chamada das funcoes para referente ao conteudo variavel do relatorio.
			aRiscos, aEXAMES, Memos TMY_DESCRI e TMZ->TMZ_DESCRI*/
			nPagTot := NGNRPAGASO(nImpNR7)

			lin+=60
			oPrint:Line(lin+30,30,lin+30,1060)
			oPrint:Say(lin,1080,STR0069,oFont16) //"Riscos"
			oPrint:Line(lin+30,1290,lin+30,2350)

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If lFlag
						lFlag := .F.
						lin+=60
						oPrint:Say(lin,50,SubStr(Alltrim(aRiscos[i][2]),1,37)+If(Len(aRiscos) > 0 .And. i < Len(aRiscos),",",""),oFont12)
					Else
						lFlag := .T.
						oPrint:Say(lin,1150,SubStr(Alltrim(aRiscos[i][2]),1,37),oFont12)
					EndIf
				Next i
			ElseIf !lPRIN
				cTextoRis := STR0111 //"Não há risco ocupacional específico para a atividade."
				lin+=60
				oPrint:Say(lin,50,cTextoRis,oFont12)
			Endif

			If ExistBlock( "MDTR4653" )
				ExecBlock( "MDTR4653" , .F. , .F. , oPrint )
			Else
				// IMPRIME OS EXAMES
				lPRIN2 := .f.

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					For yy := 1 to Len(aTmpExa)
						If !lPRIN2
							lin+=60
							oPrint:Line(lin+30,30,lin+30,1050)
							oPrint:Say(lin,1075,STR0070,oFont16) //"Exames"
							oPrint:Line(lin+30,1310,lin+30,2350)
							lPRIN2 := .t.
						Endif
						nLMemo := MLCOUNT(aTmpExa[yy,3],70)
						For nLCorrente := 1 to nLMemo
							lin+=60
							If lin > 2820
								oPrint:Line(lin,030,lin,2350)
								oPrint:Line(150,030,lin,030)
								oPrint:Line(150,2350,lin,2350)
								cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
								nPosPag := (Len(cPagina)/2) - 1
								oPrint:Say(3000,(1175 - nPosPag),cPagina)
								nPagAt++
								oPrint:EndPage()
								oPrint:StartPage()
								lin := 150
								oPrint:line(lin, 030, lin, 2350)
								If cLOGOM == 2 //imprime logo
									MDTR465LOG()
									lin+=20
								Endif
								MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
							Endif
							oPrint:Say(lin,50,MemoLine(aTmpExa[yy,3],70,nLCorrente),oFont12)
							If nLCorrente == 1
								If Empty(aTmpExa[yy,1])
									oPrint:Say(lin,2150,"___/___/____",oFont12,,,,2)
								Else
									oPrint:Say(lin,2150,DTOC(aTmpExa[yy,1]),oFont12,,,,2)
								Endif
							Endif
						Next LCorrente
					Next yy
				Else
					For yy := 1 to len(aEXAMES)

						cExame := ""
						dDateResultado := ""

						//					If !Empty(aEXAMES[yy][2])
						DbSelectArea("TM5")
						dbSetOrder(08)
						dbSeek(xFilial('TM5')+TMY->TMY_NUMFIC)
						cExame := TM5->TM5_EXAME
						dDateResultado := DTOC(TM5->TM5_DTRESU)
						//					Endif

						If cRelExam == "2"
							If Empty(cExame)
								DbSelectArea("TKB")
								dbSetOrder(01)
								DbSeek(xFilial('TKB')+TMY->TMY_NUMASO+aEXAMES[yy][3])
								cExame := TKB->TKB_EXAME
								dDateResultado := ""
							Endif
						Endif

						If !lPRIN2
							lin+=60
							oPrint:Line(lin+30,30,lin+30,1050)
							oPrint:Say(lin,1075,STR0070,oFont16) //"Exames"
							oPrint:Line(lin+30,1310,lin+30,2350)
							lPRIN2 := .t.
						Endif

						DbSelectArea("TM4")
						DbSetOrder(1)
						DbSeek(xFilial("TM4") + cExame)
						lin+=60

						If lin > 2820
							oPrint:Line(lin,030,lin,2350)
							oPrint:Line(150,030,lin,030)
							oPrint:Line(150,2350,lin,2350)
							cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
							nPosPag := (Len(cPagina)/2) - 1
							oPrint:Say(3000,(1175 - nPosPag),cPagina)
							nPagAt++
							oPrint:EndPage()
							oPrint:StartPage()
							lin := 150
							oPrint:line(lin, 030, lin, 2350)
							If cLOGOM == 2 //imprime logo
								MDTR465LOG()
								lin+=20
							Endif
							MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
						Endif

						oPrint:Say(lin,50,SubStr(TM4->TM4_NOMEXA,1,40),oFont12)
						oPrint:Say(lin,1650,dDateResultado,oFont12)

					Next yy
				Endif

				If !lPRIN2 .and. !lPRIN
					cTextoExa := STR0034 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."
					lin+=60
					oPrint:Line(lin+30,30,lin+30,1050)
					oPrint:Say(lin,1075,STR0070,oFont16) //"Exames"
					oPrint:Line(lin+30,1310,lin+30,2350)
					lin+=60
					oPrint:Say(lin,60,cTextoExa,oFont12)
				Endif
			EndIf

			lTitulo := .T.
			Somalin(60,nCCouDep)
			lTitulo  := .F.

			oPrint:Line(lin+30,30,lin+30,875)
			oPrint:Say(lin,900,STR0071,oFont16) //"Coordenador PCMSO"
			oPrint:Line(lin+30,1515,lin+30,2350)
			Somalin(70,nCCouDep)

			oPrint:Say(lin,50,STR0072,oFont12) //"Medico . . . :"
			oPrint:Say(lin,310,Substr(cNOMERES,1,30),oFont12)
			oPrint:Say(lin,1550,STR0073,oFont12) //"Tel. Contato . :"
			If !empty(cTELRES)
				oPrint:Say(lin,1860,cTELRES,oFont12)
			Endif
			Somalin(60,nCCouDep)

			oPrint:Say(lin,50,STR0057,oFont12) //"Endereço . :"
			If !empty(cENDRES)
				oPrint:Say(lin,310,cENDRES,oFont12)
			Endif
			oPrint:Say(lin,1650,STR0074,oFont12) //"CRM . :"
			oPrint:Say(lin,1860,cCRMRES,oFont12)
			Somalin(60,nCCouDep)

			//--------- Realizacao -----------
			If (lin + 500) > 3000
				oPrint:Line(lin,030,lin,2350)
				oPrint:Line(150,030,lin,030)
				oPrint:Line(150,2350,lin,2350)
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 150
				oPrint:Line(lin,030,lin,2350)
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
					lin+=20
				Endif
				lTitulo := .T.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lTitulo  := .F.
			Endif
			oPrint:Line(lin+30,30,lin+30,1015)
			oPrint:Say(lin,1040,STR0075,oFont16) //"Realização"
			oPrint:Line(lin+30,1360,lin+30,2350)

			oPrint:Say(lin+70,50,STR0161+Str(nPar12,1)+STR0162,oFont12) // "Declaro que recebi a "###"ª via do ASO"
			Somalin(120,nCCouDep)

			oPrint:Say(lin+50,50,STR0076,oFont12) //"Assinatura. . :"
			oPrint:Line(lin+90,350,lin+90,1150)
			oPrint:Say(lin+50,1255,STR0077,oFont12) //"Ass . . :"
			oPrint:Line(lin+90,1440,lin+90,2300)
			Somalin(60,nCCouDep)
			If !Empty(SRA->RA_MAT)
				If !Empty(SRA->RA_NOMECMP)
					cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ SRA->RA_NOMECMP
				Else
					cNomeFunc:=  TM0->TM0_NUMFIC + ' - '+ SRA->RA_NOME
				Endif
			ELse
				cNomeFunc:= TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
			Endif

			oPrint:Say(lin+50,50,STR0078,oFont12) //"Funcionário. :"
			If !Empty(cNomeFunc)
				nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),30) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
				For LinhaCorrente := 1 To nLinhasMemo
					cTexte := MemoLine(cNomeFunc,30,LinhaCorrente)
					If LinhaCorrente > 1
					EndIf

					If nLinhasMemo == 1
						If LinhaCorrente == 1
							oPrint:Say(lin+50,350,cTexte,oFont12)// Imprime Atestado.
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
							oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
							Somalin(60,nCCouDep)
							oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
							//						oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
							oPrint:Say(lin+50,350,"___/___/____",oFont12)
							oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
							oPrint:Say(lin,1440,cCRMMDE,oFont12)
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
							oPrint:Say(lin,1440,cENDMED,oFont12)
							oPrint:Say(lin+70,1245,STR0083,oFont12) //"Tel . . . :"
							oPrint:Say(lin+70,1440,cTELMED,oFont12)
						EndIf
					ElseIf nLinhasMemo == 2
						If LinhaCorrente == 1
							oPrint:Say(lin+50,350,cTexte,oFont12)// Imprime Atestado.
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
							oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
							Somalin(60,nCCouDep)
						EndIf
						If LinhaCorrente == 2
							oPrint:Say(lin-10,350,cTexte,oFont12)// Imprime Atestado.
							oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
							oPrint:Say(lin,1440,cCRMMDE,oFont12)
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
							oPrint:Say(lin,1440,cENDMED,oFont12)
							oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
							//						oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
							oPrint:Say(lin+50,350,"___/___/____",oFont12)
							oPrint:Say(lin+50,1245,STR0083,oFont12) //"Tel . . . :"
							oPrint:Say(lin+50,1440,cTELMED,oFont12)
						Endif
					ElseIf nLinhasMemo == 3
						If LinhaCorrente == 1
							oPrint:Say(lin+50,350,cTexte,oFont12)// Imprime Atestado.
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
							oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
							Somalin(60,nCCouDep)
						Endif
						If LinhaCorrente == 2
							oPrint:Say(lin-10,350,cTexte,oFont12)// Imprime Atestado.
							oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
							oPrint:Say(lin,1440,cCRMMDE,oFont12)
							Somalin(60,nCCouDep)
						Endif
						If LinhaCorrente == 3
							oPrint:Say(lin-10,350,cTexte,oFont12)// Imprime Atestado.
							oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
							oPrint:Say(lin,1440,cENDMED,oFont12)
							oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
							//						oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
							oPrint:Say(lin+50,350,"___/___/____",oFont12)
							oPrint:Say(lin+50,1245,STR0083,oFont12) //"Tel . . . :"
							oPrint:Say(lin+50,1440,cTELMED,oFont12)
						Endif
					Endif
				Next LinhaCorrente
			Else
				oPrint:Say(lin+50,350,SubStr(SRA->RA_NOME,1,33),oFont12)
				Somalin(60,nCCouDep)
				oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
				oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
				Somalin(60,nCCouDep)
				oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
				//			oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
				oPrint:Say(lin+50,350,"___/___/____",oFont12)
				oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
				oPrint:Say(lin,1440,cCRMMDE,oFont12)
				Somalin(60,nCCouDep)

				oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
				oPrint:Say(lin,1440,cENDMED,oFont12)
				oPrint:Say(lin+70,1245,STR0083,oFont12) //"Tel . . . :"
				oPrint:Say(lin+70,1440,cTELMED,oFont12)
			Endif
			Somalin(150,nCCouDep)
			oPrint:Line(lin,030,lin,2350)
			Somalin(50,nCCouDep)
			oPrint:Say(lin,50,STR0084,oFont12)  //"Parecer . . . . . . :"
			If nPar15 == 1
				oPrint:Say(lin,400,cINDPAR,oFont11)
			Else
				oPrint:Say(lin,400,"( )" + STR0118 + "   ( )" + STR0119 + "   ( )" + STR0160,oFont12) //"Apto"#"Inapto"#"Apto Com Restricoes"
			Endif
			oPrint:Say(lin,1400,STR0085,oFont12) //"Natureza . . :"
			If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
				oPrint:Say(lin,1660,Substr(aTMYcombo[nIND],3,40),oFont11)
			Endif
			If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0 .AND. !Empty(TMY->TMY_NOVFUN)
				Somalin(50,nCCouDep)
				oPrint:Say(lin,1400,STR0204+" . . :",oFont12) //"Função"
				oPrint:Say(lin,1660,SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,20),oFont11)
			Endif
			lPRIN := .T.
			For LinhaCorrente := 1 to LinhasAso
				if !empty((MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente)))
					Somalin(60,nCCouDep)
					If lPRIN
						oPrint:Say(lin,50,STR0086,oFont12) //"Procedimento . :"
						lPRIN := .F.
					Endif

					oPrint:Say(lin,400,MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente),oFont12)
				Else
					Exit
				Endif
			Next LinhaCorrente

			If lImpRest
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasRes
					If lPRIN
						lTitulo := .T.
						Somalin(80,nCCouDep)
						lTitulo := .F.
						oPrint:Line(lin+30,30,lin+30,1015)
						oPrint:Say(lin,1040,STR0186,oFont16)//"Restrições"
						oPrint:Line(lin+30,1390,lin+30,2150)
						Somalin(10,nCCouDep)
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin,80,MemoLine(cObsRestri,105,LinhaCorrente),oFont12)
				Next LinhaCorrente
			Endif

			If lImpObs
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasMemoObs
					If lPRIN
						lTitulo := .T.
						Somalin(60,nCCouDep)
						lTitulo := .F.
						oPrint:Line(lin+30,30,lin+30,810)
						oPrint:Say(lin,835,STR0087,oFont16) //"Observação"
						oPrint:Line(lin+30,1615,lin+30,2150)
						Somalin(10,nCCouDep)
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin,80,MemoLine(cObs,75,LinhaCorrente),oFont12)

				Next LinhaCorrente
			Endif

			lin += 100
			oPrint:Line(lin,030,lin,2350)
			oPrint:Line(150,030,lin,030)
			oPrint:Line(150,2350,lin,2350)

			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)

			oPrint:EndPage()
			lin := 150
		Next XX

	Else

		For XX := 1 to nVias
			oPrint:StartPage()

			nPagAt := 1
			nPagTot := 1

			oPrint:line(lin, 030, lin, 2350)

			If cLOGOM == 2
				MDTR465LOG()
				lin+=20
			Endif

			If (nViaAtual == 0) .or. (nViaAtual == 1) .or. (nViaAtual == 2)
				nViaAtual := nViaAtual + 1
			EndIf

			lTitulo  := .T.
			MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
			lTitulo  := .F.

			lPRIN   := .F.
			lFlag   := .T.

			/*Obtem total de paginas do relatorio.
			Chamada das funcoes para referente ao conteudo variavel do relatorio.
			aRiscos, aEXAMES, Memos TMY_DESCRI e TMZ->TMZ_DESCRI*/
			nPagTot := NGNRPAGASO(nImpNR7)

			lin+=60
			oPrint:Line(lin+30,30,lin+30,1060)
			oPrint:Say(lin,1080,STR0069,oFont16) //"Riscos"
			oPrint:Line(lin+30,1290,lin+30,2350)

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If lFlag
						lFlag := .F.
						lin+=60
						oPrint:Say(lin,50,SubStr(Alltrim(aRiscos[i][2]),1,37)+If(Len(aRiscos) > 0 .And. i < Len(aRiscos),",",""),oFont12)
					Else
						lFlag := .T.
						oPrint:Say(lin,1150,SubStr(Alltrim(aRiscos[i][2]),1,37),oFont12)
					EndIf
				Next i
			ElseIf !lPRIN
				cTextoRis := STR0111 //"Não há risco ocupacional específico para a atividade."
				lin+=60
				oPrint:Say(lin,60,cTextoRis,oFont12)
			Endif

			If ExistBlock( "MDTR4653" )
				ExecBlock( "MDTR4653" , .F. , .F. , oPrint )
			Else
				lPRIN2 := .f.

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					For yy := 1 to Len(aTmpExa)
						If !lPRIN2
							lin+=60
							oPrint:Line(lin+30,30,lin+30,1050)
							oPrint:Say(lin,1075,STR0070,oFont16) //"Exames"
							oPrint:Line(lin+30,1310,lin+30,2350)
							lPRIN2 := .t.
						Endif
						nLMemo := MLCOUNT(aTmpExa[yy,3],70)
						For nLCorrente := 1 to nLMemo
							lin+=60
							If lin > 2820
								oPrint:Line(lin,030,lin,2350)
								oPrint:Line(150,030,lin,030)
								oPrint:Line(150,2350,lin,2350)
								cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
								nPosPag := (Len(cPagina)/2) - 1
								oPrint:Say(3000,(1175 - nPosPag),cPagina)
								nPagAt++
								oPrint:EndPage()
								oPrint:StartPage()
								lin := 150
								oPrint:line(lin, 030, lin, 2350)
								If cLOGOM == 2 //imprime logo
									MDTR465LOG()
									lin+=20
								Endif
								MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
							Endif
							oPrint:Say(lin,50,MemoLine(aTmpExa[yy,3],70,nLCorrente),oFont12)
							If nLCorrente == 1
								If Empty(aTmpExa[yy,1])
									oPrint:Say(lin,2150,"___/___/____",oFont12,,,,2)
								Else
									oPrint:Say(lin,2150,DTOC(aTmpExa[yy,1]),oFont12,,,,2)
								Endif
							Endif
						Next LCorrente
					Next yy
				Else
					For yy := 1 to len(aEXAMES)

						cExame := ""
						dDateResultado := ""

						//					If !Empty(aEXAMES[yy][2])
						DbSelectArea("TM5")
						dbSetOrder(08)
						dbSeek(xFilial('TM5')+TMY->TMY_NUMFIC)
						cExame := TM5->TM5_EXAME
						dDateResultado := DTOC(TM5->TM5_DTRESU)
						//					Endif

						If cRelExam == "2"
							If Empty(cExame)
								DbSelectArea("TKB")
								dbSetOrder(01)
								DbSeek(xFilial('TKB')+TMY->TMY_NUMASO+aEXAMES[yy][3])
								cExame := TKB->TKB_EXAME
								dDateResultado := ""
							Endif
						Endif

						If !lPRIN2
							lin+=60
							oPrint:Line(lin+30,30,lin+30,1050)
							oPrint:Say(lin,1075,STR0070,oFont16) //"Exames"
							oPrint:Line(lin+30,1310,lin+30,2350)
							lPRIN2 := .t.
						Endif

						DbSelectArea("TM4")
						DbSetOrder(1)
						DbSeek(xFilial("TM4") + cExame)
						lin+=60

						If lin > 2820
							oPrint:Line(lin,030,lin,2350)
							oPrint:Line(150,030,lin,030)
							oPrint:Line(150,2350,lin,2350)
							cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
							nPosPag := (Len(cPagina)/2) - 1
							oPrint:Say(3000,(1175 - nPosPag),cPagina)
							nPagAt++
							oPrint:EndPage()
							oPrint:StartPage()
							lin := 150
							oPrint:line(lin, 030, lin, 2350)
							If cLOGOM == 2 //imprime logo
								MDTR465LOG()
								lin+=20
							Endif
							MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
						Endif

						oPrint:Say(lin,50,SubStr(TM4->TM4_NOMEXA,1,40),oFont12)
						oPrint:Say(lin,1650,dDateResultado,oFont12)

					Next yy
				Endif

				If !lPRIN2 .and. !lPRIN
					cTextoExa := STR0034 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."
					lin+=60
					oPrint:Line(lin+30,30,lin+30,1050)
					oPrint:Say(lin,1075,STR0070,oFont16) //"Exames"
					oPrint:Line(lin+30,1310,lin+30,2350)
					lin+=60
					oPrint:Say(lin,60,cTextoExa,oFont12)
				Endif
			EndIf
			lTitulo := .T.
			Somalin(60,nCCouDep)
			lTitulo  := .F.

			oPrint:Line(lin+30,30,lin+30,875)
			oPrint:Say(lin,900,STR0071,oFont16) //"Coordenador PCMSO"
			oPrint:Line(lin+30,1515,lin+30,2350)
			Somalin(70,nCCouDep)

			oPrint:Say(lin,50,STR0072,oFont12) //"Medico . . . :"
			oPrint:Say(lin,310,Substr(cNOMERES,1,30),oFont12)
			oPrint:Say(lin,1550,STR0073,oFont12) //"Tel. Contato . :"
			If !empty(cTELRES)
				oPrint:Say(lin,1860,cTELRES,oFont12)
			Endif
			Somalin(60,nCCouDep)

			oPrint:Say(lin,50,STR0057,oFont12) //"Endereço . :"
			If !empty(cENDRES)
				oPrint:Say(lin,310,cENDRES,oFont12)
			Endif
			oPrint:Say(lin,1650,STR0074,oFont12) //"CRM . :"
			oPrint:Say(lin,1860,cCRMRES,oFont12)
			Somalin(60,nCCouDep)

			//--------- Realizacao -----------
			If (lin + 500) > 3000
				oPrint:Line(lin,030,lin,2350)
				oPrint:Line(150,030,lin,030)
				oPrint:Line(150,2350,lin,2350)
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 150
				oPrint:Line(lin,030,lin,2350)
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
					lin+=20
				Endif
				lTitulo := .T.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lTitulo  := .F.
			Endif
			oPrint:Line(lin+30,30,lin+30,1015)
			oPrint:Say(lin,1040,STR0075,oFont16) //"Realização"
			oPrint:Line(lin+30,1360,lin+30,2350)

			oPrint:Say(lin+70,50,STR0161+Str(nPar12,1)+STR0162,oFont12) // "Declaro que recebi a "###"ª via do ASO"

			Somalin(120,nCCouDep)

			oPrint:Say(lin+50,50,STR0076,oFont12) //"Assinatura. . :"
			oPrint:Line(lin+90,350,lin+90,1150)
			oPrint:Say(lin+50,1255,STR0077,oFont12) //"Ass . . :"
			oPrint:Line(lin+90,1440,lin+90,2300)
			Somalin(60,nCCouDep)
			If !Empty(SRA->RA_MAT)
				If !Empty(SRA->RA_NOMECMP)
					cNomeFunc:= SRA->RA_NOMECMP
				Else
					cNomeFunc:= SRA->RA_NOME
				Endif
			ELse
				cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
			Endif
			oPrint:Say(lin+50,50,STR0078,oFont12) //"Funcionário. :"
			If !Empty(cNomeFunc)
				nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),30) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
				For LinhaCorrente := 1 To nLinhasMemo
					cTexte := MemoLine(cNomeFunc,30,LinhaCorrente)
					If LinhaCorrente > 1
					EndIf

					If nLinhasMemo == 1
						If LinhaCorrente == 1
							oPrint:Say(lin+50,350,cTexte,oFont12)// Imprime Atestado.
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
							oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
							Somalin(60,nCCouDep)
							oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
							//						oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
							oPrint:Say(lin+50,350,"___/___/____",oFont12)
							oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
							oPrint:Say(lin,1440,cCRMMDE,oFont12)
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
							oPrint:Say(lin,1440,cENDMED,oFont12)
							oPrint:Say(lin+70,1245,STR0083,oFont12) //"Tel . . . :"
							oPrint:Say(lin+70,1440,cTELMED,oFont12)
						EndIf
					ElseIf nLinhasMemo == 2
						If LinhaCorrente == 1
							oPrint:Say(lin+50,350,cTexte,oFont12)// Imprime Atestado.
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
							oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
							Somalin(60,nCCouDep)
						EndIf
						If LinhaCorrente == 2
							oPrint:Say(lin-10,350,cTexte,oFont12)// Imprime Atestado.
							oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
							oPrint:Say(lin,1440,cCRMMDE,oFont12)
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
							oPrint:Say(lin,1440,cENDMED,oFont12)
							oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
							//						oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
							oPrint:Say(lin+50,350,"___/___/____",oFont12)
							oPrint:Say(lin+50,1245,STR0083,oFont12) //"Tel . . . :"
							oPrint:Say(lin+50,1440,cTELMED,oFont12)
						Endif
					ElseIf nLinhasMemo == 3
						If LinhaCorrente == 1
							oPrint:Say(lin+50,350,cTexte,oFont12)// Imprime Atestado.
							Somalin(60,nCCouDep)
							oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
							oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
							Somalin(60,nCCouDep)
						Endif
						If LinhaCorrente == 2
							oPrint:Say(lin-10,350,cTexte,oFont12)// Imprime Atestado.
							oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
							oPrint:Say(lin,1440,cCRMMDE,oFont12)
							Somalin(60,nCCouDep)
						Endif
						If LinhaCorrente == 3
							oPrint:Say(lin-10,350,cTexte,oFont12)// Imprime Atestado.
							oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
							oPrint:Say(lin,1440,cENDMED,oFont12)
							oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
							//						oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
							oPrint:Say(lin+50,350,"___/___/____",oFont12)
							oPrint:Say(lin+50,1245,STR0083,oFont12) //"Tel . . . :"
							oPrint:Say(lin+50,1440,cTELMED,oFont12)
						Endif
					Endif
				Next LinhaCorrente
			Else
				oPrint:Say(lin+50,350,SubStr(SRA->RA_NOME,1,33),oFont12)
				Somalin(60,nCCouDep)
				oPrint:Say(lin,1250,STR0079,oFont12) //"Resp . :"
				oPrint:Say(lin,1440,SubStr(cNOMEMED,1,30),oFont12)
				Somalin(60,nCCouDep)
				oPrint:Say(lin+50,47,STR0080,oFont12) //"Data. . . . . . . :"
				//			oPrint:Say(lin+50,350,DTOC(dDataBase),oFont12)
				oPrint:Say(lin+50,350,"___/___/____",oFont12)
				oPrint:Say(lin,1250,STR0081,oFont12) //"CRM . :"
				oPrint:Say(lin,1440,cCRMMDE,oFont12)
				Somalin(60,nCCouDep)

				oPrint:Say(lin,1248,STR0082,oFont12) //"End . . :"
				oPrint:Say(lin,1440,cENDMED,oFont12)
				oPrint:Say(lin+70,1245,STR0083,oFont12) //"Tel . . . :"
				oPrint:Say(lin+70,1440,cTELMED,oFont12)
			Endif
			Somalin(150,nCCouDep)
			oPrint:Line(lin,030,lin,2350)
			Somalin(50,nCCouDep)
			oPrint:Say(lin,50,STR0084,oFont12)  //"Parecer . . . . . . :"
			If nPar15 == 1
				oPrint:Say(lin,400,cINDPAR,oFont11)
			Else
				oPrint:Say(lin,400,"( )" + STR0118 + "   ( )" + STR0119 + "   ( )" + STR0160,oFont12) //"Apto"#"Inapto"#"Apto Com Restricoes"
			Endif
			oPrint:Say(lin,1250,STR0220+". . . . . . . . . . . . . . :", oFont12 ) //"Natureza . . :"
			If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
				oPrint:Say( lin, 1780, Alltrim( Substr( aTMYcombo[nIND], 3, 40 ) ), oFont11,,,, 0 )
			Endif
			cNovFun := ""
			cNovCC	:= ""
			cNovTar := ""
			cDepto	:= ""
			If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0
				If TMY->(FieldPos("TMY_EMPFUT")) > 0 .And. TMY->(FieldPos("TMY_FILFUT")) > 0

					aTblOpen := { { "SRJ" , 01 } , { "CTT" , 01 }, { "SQB" , 01} , { "TN5" , 01 } }
					cEmpBkp	:= ""
					cFilBkp	:= ""
					cEmpFut := TMY->TMY_EMPFUT
					cFilFut := TMY->TMY_FILFUT

					If cEmpFut <> cEmpAnt .And. !Empty( cEmpFut )
						//Bkp da empresa e filial
						cEmpBkp := cEmpAnt
						cFilBkp := cFilAnt

						NGPrepTBL( aTblOpen , cEmpFut , cFilFut )

						cEmpAnt := cEmpFut
						cFilAnt := cFilFut
					ElseIf cFilFut <> cFilAnt .And. !Empty( cFilFut )
						cFilBkp := cFilAnt
						cFilAnt := cFilFut
					EndIf

					If !Empty( TMY->TMY_NOVCC )
						cNovCC := SubStr(NGSEEK("CTT",TMY->TMY_NOVCC,1,"CTT->CTT_DESC01"),1,23)
					EndIf
					If !Empty(TMY->TMY_NOVFUN)
						cNovFun := SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,23)
					EndIf
					If !Empty( TMY->TMY_NOVTAR )
						cNovTar := SubStr(NGSEEK("TN5",TMY->TMY_NOVTAR,1,"TN5->TN5_NOMTAR"),1,23)
					EndIf
					If TMY->(FieldPos("TMY_NOVDEP")) > 0
						If !Empty( TMY->TMY_NOVDEP )
							cDepto := SubStr(NGSEEK("SQB",TMY->TMY_NOVDEP,1,"SQB->QB_DESCRIC"),1,23)
						EndIf
					EndIf

					//Retorna para empresa e filial correta
					If !Empty( cEmpBkp ) .And. cEmpBkp <> cEmpAnt
						NGPrepTBL( aTblOpen , cEmpBkp , cFilBkp )

						cEmpAnt := cEmpBkp
						cFilAnt := cFilBkp
					ElseIf !Empty( cFilBkp ) .And. cFilBkp <> cFilAnt
						cFilAnt := cFilBkp
					EndIf

				EndIf
				If Empty( cNovCC )
					cNovCC := SubStr(NGSEEK("CTT",TMY->TMY_NOVCC,1,"CTT->CTT_DESC01"),1,23)
				EndIf
				If Empty( cNovFun )
					cNovFun := SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,23)
				EndIf
				If Empty( cNovTar )
					cNovTar := SubStr(NGSEEK("TN5",TMY->TMY_NOVTAR,1,"TN5->TN5_NOMTAR"),1,23)
				EndIf
				If TMY->(FieldPos("TMY_NOVDEP")) > 0
					If Empty( cDepto )
						cDepto := SubStr(NGSEEK("SQB",TMY->TMY_NOVDEP,1,"SQB->QB_DESCRIC"),1,23)
					EndIf
				EndIf

				Somalin(50,nCCouDep)
				oPrint:Say(lin,1250,STR0242+". . . . . . . . . . . . . . :",oFont12) //"Novo CC"
				oPrint:Say(lin,1780,cNovCC,oFont11,,,, 0 )

				Somalin(50,nCCouDep)
				oPrint:Say(lin,1250,STR0204+". . . . . . . . . . :",oFont12) //"Nova Função"
				oPrint:Say(lin,1780,cNovFun,oFont11,,,, 0 )

				Somalin(50,nCCouDep)
				oPrint:Say(lin,1250,STR0243+". . . . . . . . . . . :",oFont12) //"Nova Tarefa"
				oPrint:Say(lin,1780,cNovTar,oFont11,,,, 0 )

				If TMY->(FieldPos("TMY_NOVDEP")) > 0
					Somalin(50,nCCouDep)
					oPrint:Say(lin,1250,STR0244+". . . . . . . . . . . . . :",oFont12) //"Novo Dep."
					oPrint:Say(lin,1780,cDepto,oFont11,,,, 0 )
				EndIf
			Endif
			Somalin(50,nCCouDep)
			If TMY->(FieldPos("TMY_ALTURA")) > 0 .AND. !Empty( TMY->TMY_ALTURA )
				Somalin(50,nCCouDep)
				oPrint:Say( lin, 1250, STR0221+". . . . . . . . . . . . . . . :", oFont12 ) //"Trabalho em Altura:"
				oPrint:Say( lin, 1990, AllTrim( NGRETSX3BOX( "TMY_ALTURA", TMY->TMY_ALTURA ) ), oFont11,,,, 0 )
			EndIf
			If TMY->(FieldPos("TMY_CONFIN")) > 0 .AND. !Empty( TMY->TMY_CONFIN )
				Somalin(50,nCCouDep)
				oPrint:Say( lin, 1250, STR0222+". . . . . :", oFont12 ) //"Trabalho em Espaço confinado:"
				oPrint:Say( lin, 1990, AllTrim( NGRETSX3BOX( "TMY_CONFIN", TMY->TMY_CONFIN ) ), oFont11,,,, 0 )
			EndIf
			If TMY->(FieldPos("TMY_TMC")) > 0 .AND. !Empty( TMY->TMY_TMC )
				Somalin(50,nCCouDep)
				oPrint:Say( lin, 1250, STR0208, oFont12 ) //"Transporte e movimentação de carga:"
				oPrint:Say( lin, 1990, AllTrim( NGRETSX3BOX( "TMY_TMC", TMY->TMY_TMC ) ), oFont11,,,, 0 )
			EndIf

			If NGIFDICIONA("SX3","TY7",1,.F.)
				dbSelectArea( "TY7" )
				dbSetOrder( 1 )
				If dbSeek( xFilial("TY7") + TMY->TMY_NUMASO )
					While !Eof()
						If TY7->TY7_TIPERM == "1" .And. aScan( aCampos2, { |x| x[ 1 ] == "1" }) == 0
							aAdd( aCampos2, { "1" , STR0223 , STR0219 } )//"Plataforma . . . . . . . . . . . . . . . . .  . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "2" .And. aScan( aCampos2, { |x| x[ 1 ] == "2" }) == 0
							aAdd( aCampos2,{ "2", STR0224 , STR0219 } )//"Manutenção Civil . . . . .  . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "3" .And. aScan( aCampos2, { |x| x[ 1 ] == "3" }) == 0
							aAdd( aCampos2,{ "3" , STR0225 , STR0219 } )//"Explosivos . . . . . . . .  . . . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "5" .And. aScan( aCampos2, { |x| x[ 1 ] == "5" }) == 0
							aAdd( aCampos2,{ "5" , STR0226 , STR0219 } )//"Escavações/Demolições . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "6" .And. aScan( aCampos2, { |x| x[ 1 ] == "6" }) == 0
							aAdd( aCampos2,{ "6" , STR0227 , STR0219 } )//"Eletricidade . . . . . . . .  . . . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "7" .And. aScan( aCampos2, { |x| x[ 1 ] == "7" }) == 0
							aAdd( aCampos2,{ "7" , STR0228 , STR0219 } )//"Solda (A Quente) . . . . .  . . . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "9" .And. aScan( aCampos2, { |x| x[ 1 ] == "9" }) == 0
							aAdd( aCampos2,{ "9" , STR0229 , STR0219 } )//"A Frio . . . . . . . . . .  . . . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "A" .And. aScan( aCampos2, { |x| x[ 1 ] == "A" }) == 0
							aAdd( aCampos2,{ "A" , STR0230 , STR0219 } )//"Radiação . . . . . . . . . .  . . . . . . . . . . . . :" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "B" .And. aScan( aCampos2, { |x| x[ 1 ] == "B" }) == 0
							aAdd( aCampos2,{ "B" , STR0231 , STR0219 } )//"Pressão . . . . . . . . . . . . . . . . . . . . . . :" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_ALTURA")) > 0 .And. TY7->TY7_TIPERM == "4" .And. aScan( aCampos2, { |x| x[ 1 ] == "4" }) == 0
							aAdd( aCampos2,{ "4" , STR0221+". . . . . . . . . . . . . . . :" , STR0219 } )//"Altura:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_CONFIN")) > 0 .And. TY7->TY7_TIPERM == "8" .And. aScan( aCampos2, { |x| x[ 1 ] == "8" }) == 0
							aAdd( aCampos2,{ "8" , STR0222+". . . . . :" , STR0219 } )//"Confinado:" ## "Sim"
						EndIf
						TY7->( dbSkip() )
					End
				Endif

				For nCampos := 1 To Len(aCampos2)
					Somalin(50,nCCouDep)
					oPrint:Say( lin, 1250, aCampos2[ nCampos , 2 ], oFont12 ) //Título
					oPrint:Say( lin, 1990, aCampos2[ nCampos , 3 ], oFont11,,,, 0 )
				Next nCampos
			Endif
			lPRIN := .T.
			For LinhaCorrente := 1 to LinhasAso
				if !empty((MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente)))
					Somalin(60,nCCouDep)
					If lPRIN
						oPrint:Say(lin,50,STR0086,oFont12) //"Procedimento . :"
						lPRIN := .F.
					Endif

					oPrint:Say(lin,400,MemoLine(TMY->TMY_DESCRI,63,LinhaCorrente),oFont12)
				Else
					Exit
				Endif
			Next LinhaCorrente

			If lImpRest
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasRes
					If lPRIN
						lTitulo := .T.
						Somalin(80,nCCouDep)
						lTitulo := .F.
						oPrint:Line(lin+30,30,lin+30,1015)
						oPrint:Say(lin,1040,STR0186,oFont16)//"Restrições"
						oPrint:Line(lin+30,1390,lin+30,2150)
						Somalin(10,nCCouDep)
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin,80,MemoLine(cObsRestri,105,LinhaCorrente),oFont12)
				Next LinhaCorrente
			Endif

			If lImpObs
				lPRIN := .T.
				For LinhaCorrente := 1 to LinhasMemoObs
					If lPRIN
						lTitulo := .T.
						Somalin(60,nCCouDep)
						lTitulo := .F.
						oPrint:Line(lin+30,30,lin+30,1015)
						oPrint:Say(lin,1040,STR0087,oFont16) //"Observação"
						oPrint:Line(lin+30,1390,lin+30,2150)
						Somalin(10,nCCouDep)
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin,80,MemoLine(cObs,105,LinhaCorrente),oFont12)
				Next LinhaCorrente
			Endif

			lin += 100
			oPrint:Line(lin,030,lin,2350)
			oPrint:Line(150,030,lin,030)
			oPrint:Line(150,2350,lin,2350)

			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)

			oPrint:EndPage()
			lin := 150
		Next XX

	Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IMPASOM3 ³ Autor ³ Liber De Esteban      ³ Data ³18/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do ASO modelo 3                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR465  e MDTA200                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IMPASOM3(nPORPAG,mvpar07,mvpar08,nImpNR7,cPar10,nVias,nPar12,nPar13,nPar14,nPar15,nPar17,nCCouDep)
	Local nAdd,nLCorrente,xx,yy, i
	Local nCont 	:= 0
	Local nImp 		:= 0
	Local nPosDesc 	:= 0
	Local nPosCamp 	:= 0
	Local aCampos 	:= {}
	Local aCampos2	:= {}
	Local nCampos		:= 0
	Local nLinha1 	:= 0
	Local nLinha2 	:= 0

	Private lTmpDFis  := If( Type("lDefisTM0")!="L" , .F. , If( lDefisTM0 , (TM0->TM0_TIPDEF<>"0" .And. !Empty(TM0->TM0_TIPDEF)) , .F. ) ) //Indica se o funcionario/candidato é deficiente fisico
	Private nViaAtual := 0
	Private lTitulo   := .F.
	Private lPagIn    := .T.
	Private _CIDADE, cNomeFunc, cCCFUNC
	Private aRiscos   := {}
	Private aEXAMES   := {}
	Private nPagAt 	:= 1
	Private nPagTot 	:= 1
	Private lImpObs   := .F.
	Private lImpRest  := .F.
	Private cObs      := ""
	Private cObsAd    := ""
	Private cObsRestri:= ""
	Private LinhasMemoObs
	Private LinhasRes
	Private cDescri
	Private lPRIN := .F.
	Private lPRIN2 := .F.

	Default nPar14 := 2
	Default nPar15 := 1
	Default nCCouDep := 1

	If ExistBlock("MDTR4652")
		cObsAd := ExecBlock("MDTR4652")
		If ValType(cObsAd) != "C"
			cObsAd := ""
		Endif
	Endif

	//Verifica restricoes
	If (nPar17 == 2) .Or. (nPar17 == 3) .and. TMY->TMY_INDPAR == "3"
		cObsRestri := f465RESTRI(TMY->TMY_NUMFIC, TMY->TMY_DTPROG, nPar17)
	Endif

	nMdRel := 3

	Private oFont16,oFont14,oFont13,oFont12,oFont11,oFont10,lin
	oFont08	:= TFont():New("ARIAL",08,08,,.F.,,,,.F.,.F.)
	oFont09	:= TFont():New("ARIAL",10,10,,.F.,,,,.F.,.F.)
	oFont10	:= TFont():New("ARIAL",10,10,,.T.,,,,.T.,.F.)
	oFont10x := TFont():New("ARIAL",10,10,,.F.,,,,.F.,.F.)
	oFont11	:= TFont():New("ARIAL",11,11,,.T.,,,,.T.,.F.)
	oFont12	:= TFont():New("ARIAL",12,12,,.F.,,,,.F.,.F.)
	oFont13 := TFont():New("ARIAL",12,12,,.T.,,,,.T.,.F.)
	oFont14 := TFont():New("ARIAL",14,14,,.F.,,,,.F.,.F.)
	oFont16	:= TFont():New("ARIAL",16,16,,.T.,,,,.T.,.F.)

	If lSigaMdtps

		For XX := 1 to nVias
			oPrint:StartPage()
			lPagIn  := .T.
			nPagAt 	:= 1
			lin := 250

			If cLOGOM == 2
				MDTR465LOG()
			EndIf

			If (nViaAtual == 0) .or. (nViaAtual == 1) .or. (nViaAtual == 2)
				nViaAtual := nViaAtual + 1
			EndIf

			MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)

			oPrint:Say(lin+30,70,STR0106,oFont11) //"FOI CLINICAMENTE EXAMINADO(A), DIA "
			oPrint:Say(lin+30,860,DTOC(TMY->TMY_DTGERA)+STR0107,oFont11)//",  ESTANDO EXPOSTOS AOS:"

			//Imprime os Riscos
			lin += 180
			nLinaux := lin + 80

			//oPrint:Box(lin,50,lin+100,2300)
			oPrint:Line(lin,55,lin,2295)
			oPrint:Line(lin+100,50,lin+100,2300)
			oPrint:Line(lin+5,50,lin+100,50)
			oPrint:Line(lin+5,2300,lin+100,2300)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)

			oPrint:Say(lin+30,900,STR0108,oFont13) //"RISCOS OCUPACIONAIS"

			lPRIN   := .F.
			lin     += 120

			/*Obtem total de paginas do relatorio.
			Chamada das funcoes para referente ao conteudo variavel do relatorio.
			aRiscos, aEXAMES, Memos TMY_DESCRI e TMZ->TMZ_DESCRI*/
			nPagTot := NGNRPAGASO(nImpNR7)

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If Len(aRiscos[i]) > 2
						oPrint:Say(lin,90,aRiscos[i][2],oFont13)
						nLMemo := MLCOUNT(aRiscos[i][3],70)
						For nLCorrente := 1 to nLMemo
							If !Empty((MemoLine(aRiscos[i][3],70,nLCorrente)))
								oPrint:Say(lin,620,MemoLine(aRiscos[i][3],63,nLCorrente),oFont12)
								lin += 55
							Endif
						Next LCorrente
					EndIf
					If i != Len(aRiscos) .and. Len(aRiscos[i+1]) > 2
						oPrint:Line(lin,50,lin,2300)
						lin += 15
					EndIf
				Next i
			ElseIf !lPRIN
				cTextoRis := STR0111 //"Não há risco ocupacional específico para a atividade."
				oPrint:Say(lin,90,cTextoRis,oFont12)
				lin += 50
			EndIf

			oPrint:Line(lin+5,55,lin+5,2295)
			oPrint:Line(lin+5,55,lin,50)
			oPrint:Line(lin+5,2295,lin,2300)

			oPrint:line(lin, 050, nLinaux, 050)
			oPrint:line(lin, 2300, nLinaux, 2300)

			lin += 30
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf
			// IMPRIME OS EXAMES
			If ExistBlock( "MDTR4653" )
				ExecBlock( "MDTR4653" , .F. , .F. , oPrint )
			Else
				//        MSGALERT("ENTREI AQUI")
				lPRIN  := .f.
				lPRIN2 := .f.

				nLinaux := lin + 5
				oPrint:Line(lin,55,lin,2295)
				oPrint:Line(lin+100,50,lin+100,2300)
				oPrint:Line(lin+5,50,lin+100,50)
				oPrint:Line(lin+5,2300,lin+100,2300)

				oPrint:Line(lin+5,50,lin,55)
				oPrint:Line(lin,2295,lin+5,2300)

				oPrint:Say(lin+30,1175,STR0112,oFont13,,,,2) //"REALIZOU OS SEGUINTES EXAMES OCUPACIONAIS"
				oPrint:Line(lin+100,50,lin+100,2300)
				If lPrin
					oPrint:Say(lin+130,900,STR0113,oFont13) //"TIPO"
					oPrint:Say(lin+130,1995,STR0114,oFont13) //"DATA"
					lin += 100
				EndIf
				lin += 100
				oPrint:Line(lin,50,lin,2300)
				lin+=20
				lAdd := .t.

				If !EMPTY(TMY->TMY_NOVFUN)
					_cFuncao:= TMY->TMY_NOVFUN
					_Ccc:=TMY->TMY_NOVCC
				Else
					_cFuncao:= POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CODFUN")
					_Ccc:=POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CC")

				EndIf
				//_dData:=STOD(POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_DTNASC"))
				nIdade:=GRetIdad(xFilial("TM0")+TMY->TMY_NUMFIC)

				cQuery := "SELECT * FROM " + RetSqlName('TN0') +" TN0," + RetSqlName('TN2') +" TN2," + RetSqlName('TO1') +" TO1," + RetSqlName('TMQ') +" TMQ "
				cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
				cQuery += " AND TN2.D_E_L_E_T_ <> '*'
				cQuery += " AND TO1.D_E_L_E_T_ <> '*'
				cQuery += " AND TN0_CODFUN = '" + _cFuncao + "'"
				cQuery += " AND TN0_FILIAL = TN2_FILIAL"
				cQuery += " AND TN0_NUMRIS = TN2_NUMRIS"
				cQuery += " AND TN0_NUMRIS = TO1_NUMRIS"
				cQuery += " AND TO1_LAUDO = '" + mv_par21 + "'"
				cQuery += " AND TN0_CC = '" + _Ccc + "'"
				cQuery += " AND TMQ.D_E_L_E_T_ <> '*'"
				cQuery += " AND TN2.TN2_FAIXA= TMQ.TMQ_FAIXA"
				//
				cQuery += " AND " + cValToChar(nIdade) + " <= TMQ.TMQ_1ATE" // CHAMADO 526
				cQuery += " AND " + cValToChar(nIdade) + " >= TMQ.TMQ_1DE" // CHAMADO 526
				cQuery += " ORDER BY TN2_EXAME"

				TCQUERY cQuery NEW ALIAS "TRB1"



				_Exameant:= " "

				dbSelectArea("TRB1")
				DbGoTop()

				While !EOF()

					_DescExame:=POSICIONE("TM4",1,xFilial("TM4")+trb1->TN2_EXAME,"TM4_NOMEXA")

					If trb1->TN2_EXAME <> _Exameant
						//		msgalert(trb1->TN2_EXAME+" - " +_Exameant)
						oPrint:Say(lin,90,SubStr(_DescExame,1,40),oFont12)
						oPrint:Say(lin,1970,"____/____/____",oFont12)
						lin+=55
						lPRIN:=.t.
					Endif

					//	Next yy
					_Exameant:=trb1->TN2_EXAME

					dbSelectArea("TRB1")
					DbSkip()
				Enddo
				trb1 -> (dbclosearea ())
				//			Endif

				If !lPRIN2 .and. !lPRIN
					cTextoExa := STR0115 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."

					oPrint:Say(lin,90,cTextoExa,oFont12)
					If !Empty(cDescri)
						oPrint:Line(lin+75,50,lin+75,2300)
						oPrint:Say(lin+90,90,STR0116,oFont13) //"OBSERVAÇÕES:"
						lin += 280
						nLMemo := MLCOUNT(cDescri,63)
						For nLCorrente := 1 to nLMemo
							If !empty((MemoLine(cDescri,63,nLCorrente)))
								oPrint:Say(lin+10,470,MemoLine(cDescri,63,nLCorrente),oFont12)
								lin += 50
							Endif
						Next LCorrente
						lin -= 40
					EndIf
				Else

					nAdd := -5
					If lAdd
						nAdd := 95
					EndIf
					If cGrpExam == "2" //Agrupa os exames por Data
						oPrint:line(lin-15, 2000, nLinaux+nAdd, 2000)
					Else
						oPrint:line(lin-15, 1820, nLinaux+nAdd, 1820)
					Endif
					oPrint:Say(lin+10,90,STR0116,oFont13) //"OBSERVAÇÕES:"
					If !Empty(cDescri)
						nLMemo := MLCOUNT(cDescri,90)
						For nLCorrente := 1 to nLMemo
							If !empty((MemoLine(cDescri,90,nLCorrente)))
								oPrint:Say(lin+10,470,MemoLine(cDescri,90,nLCorrente),oFont12)
								lin += 50
							Endif
						Next LCorrente
						lin -= 40
					EndIf
				Endif
			EndIf
			lin += 50

			oPrint:Line(lin+5,55,lin+5,2295)
			oPrint:Line(lin+5,55,lin,50)
			oPrint:Line(lin+5,2295,lin,2300)

			oPrint:line(lin, 050, nLinaux, 050)
			oPrint:line(lin, 2300, nLinaux, 2300)

			lin += 30
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			//PARECER
			oPrint:Line(lin,55,lin,2295)
			oPrint:Line(lin+350,55,lin+350,2295)
			oPrint:Line(lin+5,50,lin+345,50)
			oPrint:Line(lin+5,2300,lin+345,2300)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)
			oPrint:Line(lin+345,50,lin+350,55)
			oPrint:Line(lin+350,2295,lin+345,2300)

			oPrint:Say(lin+60,100,STR0117,oFont12) //"Sendo Considerado:"
			oPrint:Box(lin+50,600,lin+120,690)
			oPrint:Say(lin+60,720,STR0118,oFont13) //"Apto"
			oPrint:Box(lin+50,1000,lin+120,1090)
			oPrint:Say(lin+60,1120,STR0119,oFont13) //"Inapto"
			If nPar13 == 2  //2-Imprimir Apto c/ Restrições
				oPrint:Box(lin+50,1400,lin+120,1490)
				oPrint:Say(lin+60,1520,STR0160,oFont13)	 //"Apto Com Restrições"
			Endif

			If nPar15 == 1
				If TMY->TMY_INDPAR == '2'
					oPrint:Line(lin+50,1000,lin+120,1090)
					oPrint:Line(lin+120,1000,lin+50,1090)
				Elseif TMY->TMY_INDPAR == '3'
					If nPar13 == 1  //1-Nao Imprimir Apto c/ Restrições
						oPrint:Line(lin+50,1000,lin+120,1090)
						oPrint:Line(lin+120,1000,lin+50,1090)
					Else
						oPrint:Line(lin+50,1400,lin+120,1490)
						oPrint:Line(lin+120,1400,lin+50,1490)
					Endif
				Else
					oPrint:Line(lin+50,600,lin+120,690)
					oPrint:Line(lin+120,600,lin+50,690)
				EndIf
			Endif
			lin += 200
			oPrint:Say(lin,100,STR0049+Space(3)+NGRETSX3BOX("TMY_NATEXA",TMY->TMY_NATEXA),oFont11)
			Somalin(50,nCCouDep)
			If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0 .AND. !Empty(TMY->TMY_NOVFUN)
				oPrint:Say(lin,100,STR0204+".:"+Space(3)+SubStr(NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC"),1,20),oFont11)
			Endif

			nCont 	:= 0//Contador do For
			nImp 	:= 0//Contador de campos impressos
			aCampos := { { STR0207 , "TMY_CONFIN" } , ;//"Trabalho em espaço confinado:"
			{ STR0203 , "TMY_ALTURA" } , ;//"Trabalho em Altura:"
			{ STR0208 , "TMY_TMC" } }//"Transporte e movimentação de carga:"//Campos de trabalhos específicos

			//Imprime os campos de Trabalhos específicos em formato de array
			For nCont := 1 To Len( aCampos )
				//Verifica se o campo existe, existindo verifica se o campo não está vazio
				If TMY->( ColumnPos( aCampos[ nCont , 2 ] ) ) > 0 .And. !Empty( TMY->&( aCampos[ nCont , 2 ] ) )
					nImp++//Caso entre, incrementa o contador dos campos impressos
					If nImp % 2 == 0//Se for campo par, recomeça a linha para impressão
						nPosDesc := 100
						nPosCamp := 880
						Somalin(50,nCCouDep)
					Else
						//Se for campo ímpar, realiza a impressão na linha atual
						nPosDesc := 1110
						nPosCamp := 1880
					EndIf

					//Imprime as informações do campos conforme disposto na posição do array
					oPrint:Say( lin, nPosDesc, aCampos[ nCont , 1 ], oFont12 )
					oPrint:Say( lin, nPosCamp, AllTrim( NGRETSX3BOX( aCampos[ nCont , 2 ], TMY->&(aCampos[ nCont , 2 ]) ) ), oFont11,,,, 0 )
				EndIf
			Next nCont

			If NGIFDICIONA("SX3","TY7",1,.F.)
				dbSelectArea( "TY7" )
				dbSetOrder( 1 )
				If dbSeek( xFilial("TY7") + TMY->TMY_NUMASO )
					While !Eof()
						If TY7->TY7_TIPERM == "1" .And. aScan( aCampos2, { |x| x[ 1 ] == "1" }) == 0
							aAdd( aCampos2, { "1" , STR0209 , STR0219 } )//"Plataforma:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "2" .And. aScan( aCampos2, { |x| x[ 1 ] == "2" }) == 0
							aAdd( aCampos2,{ "2", STR0210 , STR0219 } )//"Manutenção Civil:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "3" .And. aScan( aCampos2, { |x| x[ 1 ] == "3" }) == 0
							aAdd( aCampos2,{ "3" , STR0211 , STR0219 } )//"Explosivos:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "5" .And. aScan( aCampos2, { |x| x[ 1 ] == "5" }) == 0
							aAdd( aCampos2,{ "5" , STR0212 , STR0219 } )//"Escavações/Demolições:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "6" .And. aScan( aCampos2, { |x| x[ 1 ] == "6" }) == 0
							aAdd( aCampos2,{ "6" , STR0213 , STR0219 } )//"Eletricidade:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "7" .And. aScan( aCampos2, { |x| x[ 1 ] == "7" }) == 0
							aAdd( aCampos2,{ "7" , STR0214 , STR0219 } )//"Solda (A Quente):" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "9" .And. aScan( aCampos2, { |x| x[ 1 ] == "9" }) == 0
							aAdd( aCampos2,{ "9" , STR0215 , STR0219 } )//"A Frio:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "A" .And. aScan( aCampos2, { |x| x[ 1 ] == "A" }) == 0
							aAdd( aCampos2,{ "A" , STR0216 , STR0219 } )//"Radiação:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "B" .And. aScan( aCampos2, { |x| x[ 1 ] == "B" }) == 0
							aAdd( aCampos2,{ "B" , STR0217 , STR0219 } )//"Pressão:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_ALTURA")) > 0 .And. TY7->TY7_TIPERM == "4" .And. aScan( aCampos2, { |x| x[ 1 ] == "4" }) == 0
							aAdd( aCampos2,{ "4" , STR0203 , STR0219 } )//"Altura:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_CONFIN")) > 0 .And. TY7->TY7_TIPERM == "8" .And. aScan( aCampos2, { |x| x[ 1 ] == "8" }) == 0
							aAdd( aCampos2,{ "8" , STR0207 , STR0219 } )//"Confinado:" ## "Sim"
						EndIf
						TY7->( dbSkip() )
					End
				Endif

				For nCampos := 1 To Len(aCampos2)
					Somalin(50,nCCouDep)
					oPrint:Say( lin, nPosDesc, aCampos2[ nCampos , 2 ], oFont12 )
					oPrint:Say( lin, nPosCamp, aCampos2[ nCampos , 3 ], oFont11,,,, 0 )
				Next nCampos
			Endif
			// OBSERVACAO
			lin += 190
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			If lImpRest
				lPRIN := .T.
				lFlag := .F.
				For nLCorrente := 1 to LinhasRes
					Somalin(60,nCCouDep)
					If lPRIN
						oPrint:Line(lin,55,lin,2295)         // Linha Horizontal superior do bloco
						oPrint:Line(lin+5,50,lin,55)         // Borda Superior Esquerda do bloco
						oPrint:Line(lin,2295,lin+5,2300)     // Borda Superior Direita do bloco
						oPrint:Line(lin+5,50,lin+100,50)     // Linha Vertical Esquerda do bloco
						oPrint:Line(lin+5,2300,lin+100,2300) // Linha Vertical Direita do bloco
						//oPrint:Line(lin+5,50,lin+155,50)     // Linha Vertical Esquerda do bloco
						//oPrint:Line(lin+5,2300,lin+155,2300) // Linha Vertical Direita do bloco

						oPrint:Say(lin+20,835,UPPER(STR0186),oFont13)//"Restrições"
						oPrint:Line(lin+80,50,lin+80,2300)
						Somalin(10,nCCouDep)

						lFlag := .T.
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin+20,80,MemoLine(cObsRestri,91,nLCorrente),oFont12)
					oPrint:Line(lin,50,lin+75,50)     // Linha Vertical esquerda do bloco
					oPrint:Line(lin,2300,lin+75,2300) // Linha Vertical direita do bloco
				Next nLCorrente

				If lFlag // Se imprimiu a Observacao
					oPrint:Line(lin+80,55,lin+80,2295)   // Linha Horizontal inferior do bloco
					oPrint:Line(lin+75,50,lin+80,55)     // Borda Inferior Esquerda do bloco
					oPrint:Line(lin+75,2300,lin+80,2295) // Borda Inferior Direita do bloco
					lin += 190
				EndIf
			Endif

			// OBSERVACAO
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			If lImpObs
				lPRIN := .T.
				lFlag := .F.
				For nLCorrente := 1 to LinhasMemoObs
					If lPRIN
						oPrint:Line(lin,55,lin,2295)         // Linha Horizontal superior do bloco
						oPrint:Line(lin+5,50,lin,55)         // Borda Superior Esquerda do bloco
						oPrint:Line(lin,2295,lin+5,2300)     // Borda Superior Direita do bloco
						oPrint:Line(lin+5,50,lin+100,50)     // Linha Vertical Esquerda do bloco
						oPrint:Line(lin+5,2300,lin+100,2300) // Linha Vertical Direita do bloco

						oPrint:Say(lin+20,835,UPPER(STR0087),oFont13) //"Termo de Responsabilidade"
						oPrint:Line(lin+80,50,lin+80,2300)
						Somalin(10,nCCouDep)

						lFlag := .T.
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin+20,80,MemoLine(cObs,105,nLCorrente),oFont12)
					oPrint:Line(lin,50,lin+75,50)     // Linha Vertical esquerda do bloco
					oPrint:Line(lin,2300,lin+75,2300) // Linha Vertical direita do bloco
				Next nLCorrente

				If lFlag // Se imprimiu a Observacao
					oPrint:Line(lin+80,55,lin+80,2295)   // Linha Horizontal inferior do bloco
					oPrint:Line(lin+75,50,lin+80,55)     // Borda Inferior Esquerda do bloco
					oPrint:Line(lin+75,2300,lin+80,2295) // Borda Inferior Direita do bloco
					lin += 120
				EndIf
			Endif

			//ASSINATURAS/CARIMBOS
			If (lin + 510) >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf
			oPrint:Line(lin,55,lin,1045)
			oPrint:Line(lin+510,55,lin+510,1045)
			oPrint:Line(lin+5,50,lin+505,50)
			oPrint:Line(lin+5,1050,lin+505,1050)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,1045,lin+5,1050)
			oPrint:Line(lin+505,50,lin+510,55)
			oPrint:Line(lin+510,1045,lin+505,1050)

			oPrint:Say(lin+50,130,_CIDADE + ", " ,oFont12)
			//		oPrint:Say(lin+50,600,DTOC(dDataBase),oFont12)
			oPrint:Say(lin+110,130,STR0161+Str(nPar12,1)+STR0162,oFont13) // "Declaro que recebi a "###"ª via do ASO"

			oPrint:Line(lin+390,130,lin+390,970)
			nNome   := len(Alltrim(cNomeFunc)) * 28
			nEspaco := (830 - (nNome))/2
			If !Empty(SRA->RA_MAT)
				If !Empty(SRA->RA_NOMECMP)
					cNomeFunc:= SRA->RA_NOMECMP
				Else
					cNomeFunc:= SRA->RA_NOME
				Endif
			ELse
				cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
			Endif
			oPrint:Say(lin+408,550,Alltrim(cNomeFunc),oFont08,,,,2)

			oPrint:Line(lin,1105,lin,2295)
			oPrint:Line(lin+510,1105,lin+510,2295)
			oPrint:Line(lin+5,1100,lin+505,1100)
			oPrint:Line(lin+5,2300,lin+505,2300)

			oPrint:Line(lin+5,1100,lin,1105)
			oPrint:Line(lin,2295,lin+5,2300)
			oPrint:Line(lin+505,1100,lin+510,1105)
			oPrint:Line(lin+510,2295,lin+505,2300)

			oPrint:Line(lin+155,1170,lin+155,2230)
			oPrint:Say(lin+165,1190,STR0121,oFont08) //"Medico Coordenador: "
			oPrint:Say(lin+165,1550, Substr(cNOMERES,1,30),oFont08)
			oPrint:Say(lin+205,1190,STR0122 + Alltrim(cENDRES),oFont08) //"End: "
			oPrint:Say(lin+205,1850,STR0123 + Alltrim(cTELRES),oFont08) //"Tel: "
			oPrint:Say(lin+245,1190,STR0124 + Alltrim(cCRMRES),oFont08) //"CRM: "

			oPrint:Line(lin+405,1170,lin+405,2230)
			oPrint:Say(lin+415,1190,STR0125,oFont08) //"Medico Examinador: "

			//////////////////////////////////////////////////////////

			oPrint:Say(lin+415,1530,Substr(cNOMEMED,1,30),oFont08)
			oPrint:Say(lin+455,1190,STR0124 + Alltrim(cCRMMDE),oFont08) //"CRM: "

			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
			nPagAt++

			oPrint:EndPage()
		Next XX

	Else

		For XX := 1 to nVias
			oPrint:StartPage()
			lPagIn  := .T.
			nPagAt 	:= 1

			lin := 250
			If cLOGOM == 2
				MDTR465LOG()
			EndIf

			If (nViaAtual == 0) .or. (nViaAtual == 1) .or. (nViaAtual == 2)
				nViaAtual := nViaAtual + 1
			EndIf

			MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)

			oPrint:Say(lin+30,70,STR0106,oFont11) //"FOI CLINICAMENTE EXAMINADO(A), DIA "
			oPrint:Say(lin+30,860,DTOC(TMY->TMY_DTGERA)+STR0107,oFont11) //",  ESTANDO EXPOSTOS AOS:"

			lin += 180
			nLinaux := lin + 80

			//oPrint:Box(lin,50,lin+100,2300)
			oPrint:Line(lin,55,lin,2295)
			oPrint:Line(lin+100,50,lin+100,2300)
			oPrint:Line(lin+5,50,lin+100,50)
			oPrint:Line(lin+5,2300,lin+100,2300)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)

			//Imprime os Riscos
			oPrint:Say(lin+30,900,STR0108,oFont13) //"RISCOS OCUPACIONAIS"

			lPRIN   := .F.
			lin     += 120

			/*Obtem total de paginas do relatorio.
			Chamada das funcoes para referente ao conteudo variavel do relatorio.
			aRiscos, aEXAMES, Memos TMY_DESCRI e TMZ->TMZ_DESCRI*/
			nPagTot := NGNRPAGASO(nImpNR7)

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If Len(aRiscos[i]) > 2
						oPrint:Say(lin,90,aRiscos[i][2],oFont13)
						nLMemo := MLCOUNT(aRiscos[i][3],70)
						For nLCorrente := 1 to nLMemo
							If !Empty((MemoLine(aRiscos[i][3],70,nLCorrente)))
								oPrint:Say(lin,620,MemoLine(aRiscos[i][3],63,nLCorrente),oFont12)
								lin += 55
							Endif
						Next nLCorrente
					EndIf
					If i != Len(aRiscos) .and. Len(aRiscos[i+1]) > 2
						oPrint:Line(lin,50,lin,2300)
						lin += 15
					EndIf
				Next i
			ElseIf !lPRIN
				cTextoRis := STR0111 //"Não há risco ocupacional específico para a atividade."
				oPrint:Say(lin,90,cTextoRis,oFont12)
				lin += 50
			EndIf

			oPrint:Line(lin+5,55,lin+5,2295)
			oPrint:Line(lin+5,55,lin,50)
			oPrint:Line(lin+5,2295,lin,2300)

			oPrint:line(lin, 050, nLinaux, 050)
			oPrint:line(lin, 2300, nLinaux, 2300)

			lin += 30
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			// IMPRIME OS EXAMES
			//		If ExistBlock( "MDTR4653" )
			//			ExecBlock( "MDTR4653" , .F. , .F. , oPrint )
			//		Else
			lPRIN  := .f.
			lPRIN2 := .f.

			nLinaux := lin + 5
			oPrint:Line(lin,55,lin,2295)
			oPrint:Line(lin+100,50,lin+100,2300)
			oPrint:Line(lin+5,50,lin+100,50)
			oPrint:Line(lin+5,2300,lin+100,2300)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)

			oPrint:Say(lin+30,550,STR0112,oFont13) //"REALIZOU OS SEGUINTES EXAMES OCUPACIONAIS"
			oPrint:Line(lin+100,50,lin+100,2300)
			If lPrin
				oPrint:Say(lin+130,900,STR0113,oFont13) //"TIPO"
				oPrint:Say(lin+130,1995,STR0114,oFont13) //"DATA"
				lin += 100
			EndIf
			lin += 100
			oPrint:Line(lin,50,lin,2300)
			lin+=20
			lAdd := .t.


			If !EMPTY(TMY->TMY_NOVFUN)
				_cFuncao:= TMY->TMY_NOVFUN
				_Ccc:=TMY->TMY_NOVCC
			Else
				_cFuncao:= POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CODFUN")
				_Ccc:=POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_CC")

			EndIf
			//	_dData:=STOD(POSICIONE("TM0",1,xFilial("TM0")+TMY->TMY_NUMFIC,"TM0->TM0_DTNASC"))


			nIdade:=GRetIdad(xFilial("TM0")+TMY->TMY_NUMFIC)
			cQuery := "SELECT * FROM " + RetSqlName('TN0') +" TN0," + RetSqlName('TN2') +" TN2," + RetSqlName('TO1') +" TO1,"+ RetSqlName('TMQ') +" TMQ "
			cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
			cQuery += " AND TN2.D_E_L_E_T_ <> '*'
			cQuery += " AND TO1.D_E_L_E_T_ <> '*'
			cQuery += " AND TN0_CODFUN = '" + _cFuncao + "'"
			cQuery += " AND TN0_FILIAL = TN2_FILIAL"
			cQuery += " AND TN0_NUMRIS = TN2_NUMRIS"
			cQuery += " AND TN0_NUMRIS = TO1_NUMRIS"
			cQuery += " AND TO1_LAUDO = '" + mv_par22 + "'"
			cQuery += " AND TN0_CC = '" + _Ccc + "'"
			cQuery += " AND TMQ.D_E_L_E_T_ <> '*'"
			cQuery += " AND TN2.TN2_FAIXA= TMQ.TMQ_FAIXA"
			cQuery += " AND " + cValToChar(nIdade) + " <= TMQ.TMQ_1ATE" // CHAMADO 526
			cQuery += " AND " + cValToChar(nIdade) + " >= TMQ.TMQ_1DE" // CHAMADO 526


			If TMY->TMY_NATEXA == "2"
				cQuery += " AND TN2_TIPOEX IN ('2','6','7','8','12','13','14','11')"
			Endif
			If TMY->TMY_NATEXA == "5"
				cQuery += " AND TN2_TIPOEX IN ('5','7','8','9','11','14','15')"
			Endif
			If TMY->TMY_NATEXA == "4"
				cQuery += " AND TN2_TIPOEX IN ('4','11','12','16')"
			Endif
			If TMY->TMY_NATEXA == "3"
				cQuery += " AND TN2_TIPOEX IN ('3','10','11','12','13','14','15','16')"
			Endif

			cQuery += " ORDER BY TN2_EXAME"

			TCQUERY cQuery NEW ALIAS "TRB1"
            //conout("################################")
			//conout(cquery)
			//conout("################################")
			//msgalert(cquery + " 3")

			_Exameant:= " "

			dbSelectArea("TRB1")
			DbGoTop()

			While !EOF()


				_DescExame:=POSICIONE("TM4",1,xFilial("TM4")+trb1->TN2_EXAME,"TM4_NOMEXA")

				If trb1->TN2_EXAME <> _Exameant


					//		msgalert(trb1->TN2_EXAME+" - " +_Exameant)
					oPrint:Say(lin,90,SubStr(_DescExame,1,40),oFont12)
					oPrint:Say(lin,1970,"____/____/____",oFont12)
					lin+=55
					lPRIN:= .T.

				Endif

				//	Next yy
				_Exameant:=trb1->TN2_EXAME

				dbSelectArea("TRB1")
				DbSkip()
			Enddo
			trb1 -> (dbclosearea ())

			If (!lPRIN2 .AND. !lPRIN)

				cTextoExa := STR0115 //"Não existe necessidade de exame médico complementar, somente consulta clínica ocupacional."
				oPrint:Say(lin,90,cTextoExa,oFont12)
				If !Empty(cDescri)
					oPrint:Line(lin+75,50,lin+75,2300)
					oPrint:Say(lin+90,90,STR0116,oFont13) //"OBSERVAÇÕES:"
					lin += 80
					nLMemo := MLCOUNT(cDescri,63)
					For nLCorrente := 1 to nLMemo
						If !empty((MemoLine(cDescri,63,nLCorrente)))
							oPrint:Say(lin+10,470,MemoLine(cDescri,63,nLCorrente),oFont12)
							lin += 50
						Endif
					Next LCorrente
					lin -= 40
				EndIf
			Else

				nAdd := -5
				If lAdd
					nAdd := 95
				EndIf
				If cGrpExam == "2" //Agrupa os exames por Data
					oPrint:line(lin-15, 2000, nLinaux+nAdd, 2000)
				Else
					oPrint:line(lin-15, 1820, nLinaux+nAdd, 1820)
				Endif
				oPrint:Say(lin+10,90,STR0116,oFont13) //"OBSERVAÇÕES:"
				If !Empty(cDescri)
					nLMemo := MLCOUNT(cDescri,90)
					For nLCorrente := 1 to nLMemo
						If !empty((MemoLine(cDescri,90,nLCorrente)))
							oPrint:Say(lin+10,470,MemoLine(cDescri,90,nLCorrente),oFont12)
							lin += 50
						Endif
					Next LCorrente
					lin -= 40
				EndIf
			Endif
			//		EndIf
			lin += 50

			//		msgalert(lin)

			oPrint:Line(lin+5,55,lin+5,2295)
			oPrint:Line(lin+5,55,lin,50)
			oPrint:Line(lin+5,2295,lin,2300)

			oPrint:line(lin, 050, nLinaux, 050)
			oPrint:line(lin, 2300, nLinaux, 2300)

			lin += 30
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			//PARECER
			oPrint:Line(lin,55,lin,2295)
			If !NGIFDICIONA("SX3","TY7",1,.F.)
				oPrint:Line(lin+450,55,lin+450,2295) //Linha inferior
				oPrint:Line(lin+5,50,lin+445,50) //Linha lateral esquerda
				oPrint:Line(lin+5,2300,lin+445,2300) //Linha lateral direita
				oPrint:Line(lin+445,50,lin+450,55) //canto inferior esquerdo
				oPrint:Line(lin+450,2295,lin+445,2300) //canto inferior direito
			EndIf

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)


			oPrint:Say(lin+60,100,STR0117,oFont12) //"Sendo Considerado:"
			oPrint:Box(lin+50,600,lin+120,690)
			oPrint:Say(lin+60,720,STR0118,oFont13) //"Apto"
			oPrint:Box(lin+50,1000,lin+120,1090)
			oPrint:Say(lin+60,1120,STR0119,oFont13) //"Inapto"
			If nPar13 == 2  //2-Imprimir Apto c/ Restrições
				oPrint:Box(lin+50,1400,lin+120,1490)
				oPrint:Say(lin+60,1520,STR0160,oFont13) //"Apto Com Restrições"
			Endif

			If nPar15 == 1
				If TMY->TMY_INDPAR == '2'
					oPrint:Line(lin+50,1000,lin+120,1090)
					oPrint:Line(lin+120,1000,lin+50,1090)
				Elseif TMY->TMY_INDPAR == '3'
					If nPar13 == 1  //1-Nao Imprimir Apto c/ Restrições
						oPrint:Line(lin+50,1000,lin+120,1090)
						oPrint:Line(lin+120,1000,lin+50,1090)
					Else
						oPrint:Line(lin+50,1400,lin+120,1490)
						oPrint:Line(lin+120,1400,lin+50,1490)
					Endif
				Else
					oPrint:Line(lin+50,600,lin+120,690)
					oPrint:Line(lin+120,600,lin+50,690)
				EndIf
			Endif
			lin += 200
			oPrint:Say(lin,100,STR0049+Space(3)+NGRETSX3BOX("TMY_NATEXA",TMY->TMY_NATEXA),oFont12)
			//Somalin(50,nCCouDep)
			cNovFun := ""
			cNovCC	:= ""
			cNovTar := ""
			cDepto	:= ""
			If TMY->TMY_NATEXA == "3" .AND. TMY->(FieldPos("TMY_NOVFUN")) > 0
				If TMY->(FieldPos("TMY_EMPFUT")) > 0 .And. TMY->(FieldPos("TMY_FILFUT")) > 0

					aTblOpen := { { "SRJ" , 01 } , { "CTT" , 01 }, { "SQB" , 01} , { "TN5" , 01 } }
					cEmpBkp	:= ""
					cFilBkp	:= ""
					cEmpFut := TMY->TMY_EMPFUT
					cFilFut := TMY->TMY_FILFUT

					If cEmpFut <> cEmpAnt .And. !Empty( cEmpFut )
						//Bkp da empresa e filial
						cEmpBkp := cEmpAnt
						cFilBkp := cFilAnt

						NGPrepTBL( aTblOpen , cEmpFut , cFilFut )

						cEmpAnt := cEmpFut
						cFilAnt := cFilFut
					ElseIf cFilFut <> cFilAnt .And. !Empty( cFilFut )
						cFilBkp := cFilAnt
						cFilAnt := cFilFut
					EndIf

					If !Empty( TMY->TMY_NOVCC )
						cNovCC := NGSEEK("CTT",TMY->TMY_NOVCC,1,"CTT->CTT_DESC01")
					EndIf
					If !Empty( TMY->TMY_NOVFUN )
						cNovFun := NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC")
					EndIf
					If !Empty( TMY->TMY_NOVTAR )
						cNovTar := NGSEEK("TN5",TMY->TMY_NOVTAR,1,"TN5->TN5_NOMTAR")
					EndIf
					If TMY->(FieldPos("TMY_NOVDEP")) > 0
						If !Empty( TMY->TMY_NOVDEP )
							cDepto := NGSEEK("SQB",TMY->TMY_NOVDEP,1,"SQB->QB_DESCRIC")
						EndIf
					EndIf

					//Retorna para empresa e filial correta
					If !Empty( cEmpBkp ) .And. cEmpBkp <> cEmpAnt
						NGPrepTBL( aTblOpen , cEmpBkp , cFilBkp )

						cEmpAnt := cEmpBkp
						cFilAnt := cFilBkp
					ElseIf !Empty( cFilBkp ) .And. cFilBkp <> cFilAnt
						cFilAnt := cFilBkp
					EndIf

				EndIf
				If Empty( cNovCC )
					cNovCC := NGSEEK("CTT",TMY->TMY_NOVCC,1,"CTT->CTT_DESC01")
				EndIf
				If Empty( cNovFun )
					cNovFun := NGSEEK("SRJ",TMY->TMY_NOVFUN,1,"SRJ->RJ_DESC")
				EndIf
				If Empty( cNovTar )
					cNovTar := NGSEEK("TN5",TMY->TMY_NOVTAR,1,"TN5->TN5_NOMTAR")
				EndIf
				If TMY->(FieldPos("TMY_NOVDEP")) > 0
					If Empty( cDepto )
						cDepto := NGSEEK("SQB",TMY->TMY_NOVDEP,1,"SQB->QB_DESCRIC")
					EndIf
				EndIf

				Somalin(50,nCCouDep)
				oPrint:Say(lin,100,STR0242+".........:"+Space(3)+cNovCC,oFont11) //"Novo CC"

				Somalin(50,nCCouDep)
				oPrint:Say(lin,100,STR0204+".:"+Space(3)+cNovFun,oFont11) //"Nova Função"

				Somalin(50,nCCouDep)
				oPrint:Say(lin,100,STR0243+"..:"+Space(3)+cNovTar,oFont11) //"Nova Tarefa"

				If TMY->(FieldPos("TMY_NOVDEP")) > 0
					Somalin(50,nCCouDep)
					oPrint:Say(lin,100,STR0244+"......:"+Space(3)+cDepto,oFont11) //"Novo Dep."
				EndIf
			Endif

			nCont 	:= 0//Contador do For
			nImp 	:= 0//Contador de campos impressos
			aCampos := { { STR0207 , "TMY_CONFIN" } , ;//"Trabalho em espaço confinado:"
			{ STR0203 , "TMY_ALTURA" } , ;//"Trabalho em Altura:"
			{ STR0208 , "TMY_TMC" } }//"Transporte e movimentação de carga:"//Campos de trabalhos específicos

			//Imprime os campos de Trabalhos específicos em formato de array
			For nCont := 1 To Len( aCampos )
				//Verifica se o campo existe, existindo verifica se o campo não está vazio
				If TMY->( ColumnPos( aCampos[ nCont , 2 ] ) ) > 0 .And. !Empty( TMY->&( aCampos[ nCont , 2 ] ) )
					nImp++//Caso entre, incrementa o contador dos campos impressos
					If nImp % 2 == 0//Se for campo par, recomeça a linha para impressão
						nPosDesc := 100
						nPosCamp := 880
						Somalin(50,nCCouDep)
					Else
						//Se for campo ímpar, realiza a impressão na linha atual
						nPosDesc := 1110
						nPosCamp := 1880
					EndIf

					//Imprime as informações do campos conforme disposto na posição do array
					oPrint:Say( lin, nPosDesc, aCampos[ nCont , 1 ], oFont12 )
					oPrint:Say( lin, nPosCamp, AllTrim( NGRETSX3BOX( aCampos[ nCont , 2 ], TMY->&(aCampos[ nCont , 2 ]) ) ), oFont11,,,, 0 )
				EndIf
			Next nCont

			If NGIFDICIONA("SX3","TY7",1,.F.)
				dbSelectArea( "TY7" )
				dbSetOrder( 1 )
				If dbSeek( xFilial("TY7") + TMY->TMY_NUMASO )
					While !Eof()
						If TY7->TY7_TIPERM == "1" .And. aScan( aCampos2, { |x| x[ 1 ] == "1" }) == 0
							aAdd( aCampos2, { "1" , STR0209 , STR0219 } )//"Plataforma:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "2" .And. aScan( aCampos2, { |x| x[ 1 ] == "2" }) == 0
							aAdd( aCampos2,{ "2", STR0210 , STR0219 } )//"Manutenção Civil:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "3" .And. aScan( aCampos2, { |x| x[ 1 ] == "3" }) == 0
							aAdd( aCampos2,{ "3" , STR0211 , STR0219 } )//"Explosivos:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "5" .And. aScan( aCampos2, { |x| x[ 1 ] == "5" }) == 0
							aAdd( aCampos2,{ "5" , STR0212 , STR0219 } )//"Escavações/Demolições:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "6" .And. aScan( aCampos2, { |x| x[ 1 ] == "6" }) == 0
							aAdd( aCampos2,{ "6" , STR0213 , STR0219 } )//"Eletricidade:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "7" .And. aScan( aCampos2, { |x| x[ 1 ] == "7" }) == 0
							aAdd( aCampos2,{ "7" , STR0214 , STR0219 } )//"Solda (A Quente):" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "9" .And. aScan( aCampos2, { |x| x[ 1 ] == "9" }) == 0
							aAdd( aCampos2,{ "9" , STR0215 , STR0219 } )//"A Frio:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "A" .And. aScan( aCampos2, { |x| x[ 1 ] == "A" }) == 0
							aAdd( aCampos2,{ "A" , STR0216 , STR0219 } )//"Radiação:" ## "Sim"
						ElseIf TY7->TY7_TIPERM == "B" .And. aScan( aCampos2, { |x| x[ 1 ] == "B" }) == 0
							aAdd( aCampos2,{ "B" , STR0217 , STR0219 } )//"Pressão:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_ALTURA")) > 0 .And. TY7->TY7_TIPERM == "4" .And. aScan( aCampos2, { |x| x[ 1 ] == "4" }) == 0
							aAdd( aCampos2,{ "4" , STR0203 , STR0219 } )//"Altura:" ## "Sim"
						ElseIf !TMY->(ColumnPos("TMY_CONFIN")) > 0 .And. TY7->TY7_TIPERM == "8" .And. aScan( aCampos2, { |x| x[ 1 ] == "8" }) == 0
							aAdd( aCampos2,{ "8" , STR0207 , STR0219 } )//"Confinado:" ## "Sim"
						EndIf
						TY7->( dbSkip() )
					End
				Endif

				For nCampos := 1 To Len(aCampos2)
					If nPosDesc == 100
						nPosDesc := 1110
						nPosCamp := 1880
					Else
						nPosDesc := 100
						nPosCamp := 880
						Somalin(50,nCCouDep)
					EndIf
					oPrint:Say( lin, nPosDesc, aCampos2[ nCampos , 2 ], oFont12 )
					oPrint:Say( lin, nPosCamp, aCampos2[ nCampos , 3 ], oFont11,,,, 0 )
				Next nCampos

				oPrint:Line(lin+150,55,lin+150,2295) //Linha horizontal
				oPrint:Line(nLinha1,50,lin+150,50) //Linha Vertical
				oPrint:Line(nLinha1,2300,lin+150,2300) //Linha Vertical
			Endif

			// OBSERVACAO
			lin += 190
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			If lImpRest
				lPRIN := .T.
				lFlag := .F.
				For nLCorrente := 1 to LinhasRes
					SOmalin(60,nCCouDep)
					If lPRIN
						oPrint:Line(lin,55,lin,2295)         // Linha Horizontal superior do bloco
						oPrint:Line(lin+5,50,lin,55)         // Borda Superior Esquerda do bloco
						oPrint:Line(lin,2295,lin+5,2300)     // Borda Superior Direita do bloco
						oPrint:Line(lin+5,50,lin+100,50)     // Linha Vertical Esquerda do bloco
						oPrint:Line(lin+5,2300,lin+100,2300) // Linha Vertical Direita do bloco
						//oPrint:Line(lin+5,50,lin+155,50)     // Linha Vertical Esquerda do bloco
						//oPrint:Line(lin+5,2300,lin+155,2300) // Linha Vertical Direita do bloco

						oPrint:Say(lin+20,835,UPPER(STR0186),oFont13)//"Restrições"
						oPrint:Line(lin+80,50,lin+80,2300)
						Somalin(10,nCCouDep)

						lFlag := .T.
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin+20,80,MemoLine(cObsRestri,75,nLCorrente),oFont12)
					oPrint:Line(lin,50,lin+75,50)     // Linha Vertical esquerda do bloco
					oPrint:Line(lin,2300,lin+75,2300) // Linha Vertical direita do bloco
				Next nLCorrente

				If lFlag // Se imprimiu a Observacao
					oPrint:Line(lin+80,55,lin+80,2295)   // Linha Horizontal inferior do bloco
					oPrint:Line(lin+75,50,lin+80,55)     // Borda Inferior Esquerda do bloco
					oPrint:Line(lin+75,2300,lin+80,2295) // Borda Inferior Direita do bloco
					lin += 190
				EndIf
			Endif

			// OBSERVACAO
			If lin >= 2821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1050
			EndIf

			If lImpObs
				lPRIN := .T.
				lFlag := .F.
				For nLCorrente := 1 to LinhasMemoObs
					If lPRIN
						oPrint:Line(lin,55,lin,2295)         // Linha Horizontal superior do bloco
						oPrint:Line(lin+5,50,lin,55)         // Borda Superior Esquerda do bloco
						oPrint:Line(lin,2295,lin+5,2300)     // Borda Superior Direita do bloco
						oPrint:Line(lin+5,50,lin+100,50)     // Linha Vertical Esquerda do bloco
						oPrint:Line(lin+5,2300,lin+100,2300) // Linha Vertical Direita do bloco
						//oPrint:Line(lin+5,50,lin+155,50)     // Linha Vertical Esquerda do bloco
						//oPrint:Line(lin+5,2300,lin+155,2300) // Linha Vertical Direita do bloco

						oPrint:Say(lin+20,835,UPPER(STR0087),oFont13) //"Observacao"
						oPrint:Line(lin+80,50,lin+80,2300)
						Somalin(10,nCCouDep)

						lFlag := .T.
						lPRIN := .f.
					Endif
					Somalin(60,nCCouDep)
					oPrint:Say(lin+20,80,MemoLine(cObs,105,nLCorrente),oFont12)
					oPrint:Line(lin,50,lin+75,50)     // Linha Vertical esquerda do bloco
					oPrint:Line(lin,2300,lin+75,2300) // Linha Vertical direita do bloco
				Next nLCorrente

				If lFlag // Se imprimiu a Observacao
					oPrint:Line(lin+80,55,lin+80,2295)   // Linha Horizontal inferior do bloco
					oPrint:Line(lin+75,50,lin+80,55)     // Borda Inferior Esquerda do bloco
					oPrint:Line(lin+75,2300,lin+80,2295) // Borda Inferior Direita do bloco
					lin += 120
				EndIf
			Endif

			//		msgalert(lin)
			//ASSINATURAS/CARIMBOS
			//		If (lin + 510) >= 2821
			If (lin + 510) >= 3821
				cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
				nPosPag := (Len(cPagina)/2) - 1
				oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
				nPagAt++
				oPrint:EndPage()
				oPrint:StartPage()
				lin := 250
				If cLOGOM == 2 //imprime logo
					MDTR465LOG()
				Endif
				lPagIn := .F.
				MDTR465CBL(nVias, nViaAtual, lTmpDFis,nCCouDep)
				lin := 1100
			EndIf
			lin+=100 // customizado
			oPrint:Line(lin,45,lin,1044)
			oPrint:Line(lin+510,55,lin+510,1045)
			oPrint:Line(lin+5,50,lin+505,50)
			oPrint:Line(lin+5,1050,lin+505,1050)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,1045,lin+5,1050)
			oPrint:Line(lin+505,50,lin+510,55)
			oPrint:Line(lin+510,1045,lin+505,1050)

			oPrint:Say(lin+50,130,_CIDADE + ", " ,oFont12)
			//		oPrint:Say(lin+50,600,DTOC(dDataBase),oFont12)
			oPrint:Say(lin+50,600,"___/___/____",oFont12)
			oPrint:Say(lin+110,130,STR0161+Str(nPar12,1)+STR0162,oFont13) //"Declaro que recebi a "###"ª via do ASO"

			oPrint:Line(lin+390,130,lin+390,970)
			nNome   := len(Alltrim(cNomeFunc)) * 28
			nEspaco := (830 - (nNome))/2
			If !Empty(SRA->RA_MAT)
				If !Empty(SRA->RA_NOMECMP)
					cNomeFunc:=SRA->RA_NOMECMP
				Else
					cNomeFunc:=SRA->RA_NOME
				Endif
			ELse
				dbSelectArea("TM0")
				dbSetOrder(1)

				cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
			Endif
			oPrint:Say(lin+408,550,Alltrim(cNomeFunc),oFont08,,,,2)

			oPrint:Line(lin,1105,lin,2295)
			oPrint:Line(lin+510,1105,lin+510,2295)
			oPrint:Line(lin+5,1100,lin+505,1100)
			oPrint:Line(lin+5,2300,lin+505,2300)

			oPrint:Line(lin+5,1100,lin,1105)
			oPrint:Line(lin,2295,lin+5,2300)
			oPrint:Line(lin+505,1100,lin+510,1105)
			oPrint:Line(lin+510,2295,lin+505,2300)

			cNOMERES := "ARTUR FERNANDO KAUFMANN" //cNOMEMED
			cCRMRES  := "023356" //cCRMMDE
			cTELRES  := "(51) 3741-1275   " //cTELMED
			cENDRES  := "RUA OSVALDO ARANHA,354  " //cENDMED

			cNOMEMED := POSICIONE("TMK",1,xFilial("TMK")+TMY->TMY_CODUSU,"TMK_NOMUSU")
			cCRMMDE  := POSICIONE("TMK",1,xFilial("TMK")+TMY->TMY_CODUSU,"TMK_NUMENT")
			cTELMED  := POSICIONE("TMK",1,xFilial("TMK")+TMY->TMY_CODUSU,"TMK_TELUSU")
			cENDMED  := POSICIONE("TMK",1,xFilial("TMK")+TMY->TMY_CODUSU,"TMK_ENDUSU")



			oPrint:Line(lin+155,1170,lin+155,2230)
			oPrint:Say(lin+165,1190,STR0121,oFont08) //"Medico Coordenador: "
			oPrint:Say(lin+165,1550,Substr(cNOMERES,1,30),oFont08)
			oPrint:Say(lin+205,1190,STR0122 + Alltrim(cENDRES),oFont08) //"End: "
			oPrint:Say(lin+205,1850,STR0123 + Alltrim(cTELRES),oFont08) //"Tel: "
			oPrint:Say(lin+245,1190,STR0124 + Alltrim(cCRMRES),oFont08) //"CRM: "

			oPrint:Line(lin+405,1170,lin+405,2230)
			oPrint:Say(lin+415,1190,STR0125,oFont08) //"Medico Examinador: "
			oPrint:Say(lin+415,1530,Substr(cNOMEMED,1,30),oFont08)
			oPrint:Say(lin+455,1190,STR0124 + Alltrim(cCRMMDE),oFont08) //"CRM: "

			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			//		oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
			nPagAt++

			oPrint:EndPage()
		Next XX

	Endif

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ SomaLin  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³   /06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Incrementa Linha inicial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function Somalin(nLinha,nCCouDep)

	Default nCCouDep := 1 //Caso não tenha usa o Centro de Custo

	If lTipRel
		Li ++
		If Li > (liFim - 3)
			@Li,000 PSay Replicate("-",80)
			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			@(Li+2),(040 - nPosPag) PSAY cPagina
			nPagAt++
			Li := 0
			If cLOGOM == 2 //imprime logo
				MDTR465LOG()
			Endif
			lPagIn := .F.
			MDTR465CBL(nTotVias, nViaAtual, lTmpDFis,nCCouDep)
			lQbVia := .T.
		Endif
	Elseif nMdRel == 2
		lin += nLinha
		If lin > (3000 - 180)
			oPrint:Line(lin,030,lin,2350)
			oPrint:Line(150,030,lin,030)
			oPrint:Line(150,2350,lin,2350)
			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
			nPagAt++
			oPrint:EndPage()
			oPrint:StartPage()
			lin := 150
			oPrint:line(lin, 030, lin, 2350)
			If cLOGOM == 2 //imprime logo
				MDTR465LOG()
				lin+=20
			Endif
			MDTR465CBL(nTotVias, nViaAtual, lTmpDFis,nCCouDep)
		Endif
	Elseif nMdRel == 3
		lin += nLinha
		If lin > (3000 - 180)
			oPrint:Line(lin+25,55,lin+25,2295)
			oPrint:Line(lin+15,50,lin+25,55)
			oPrint:Line(lin+15,2300,lin+25,2295)
			cPagina := STR0183 + CValToChar(nPagAt) + STR0184 + CValToChar(nPagTot)
			nPosPag := (Len(cPagina)/2) - 1
			oPrint:Say(3000,(1175 - nPosPag),cPagina,oFont12)
			nPagAt++
			oPrint:EndPage()
			oPrint:StartPage()
			lin := 250
			If cLOGOM == 2 //imprime logo
				MDTR465LOG()
			Endif
			lPagIn := .F.
			MDTR465CBL(nTotVias, nViaAtual, lTmpDFis,nCCouDep)
			lin := 1050
			oPrint:Line(lin-10,55,lin-10,2295)         // Linha Horizontal superior do bloco
			oPrint:Line(lin,50,lin-10,55)         // Borda Superior Esquerda do bloco
			oPrint:Line(lin-10,2295,lin,2300)     // Borda Superior Direita do bloco
			//lPRIN := .T.
		Endif
	EndIf

Return

/*
1         2         3         4         5         6         7         8
012345678901234567890123456789012345678901234567890123456789012345678901234567890

ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³<XXXXXXXXXXXXXXX>      ATESTADO DE SAUDE OCUPACIONAL          Num.: xxxxxxxxx ³
³SIGA/MDTR465                                         Emissao: dd/mm/aaaa hh:mm³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Funcionario.....: xxxxxx - xxxxxxxxxxxxxxxxxxxxxxxxxxxxx CPF.: xxx.xxx.xxx-xx ³
³Centro de Custo.: xxxxxxxxx - xxxxxxxxxxxxxxxxxxxx      CTPS.: xxxxxxxxxxxxx  ³
³Funcao..........: xxxx  -  xxxxxxxxxxxxxxxxxxxx          RG..: xxxxxxxxxxxxxxx³
³Nascimento......: xx/xx/xx     Admissao.: xx/xx/xx     Idade.: xx             ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  Riscos  ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx       xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx ³
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx       xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx ³
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx       xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx ³
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx       xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  Exames  ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx³
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx³
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx³
³ xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxx xx/xx/xx³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Coordenador PCMSO ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Medico...:  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx                          ³
³CRM......:  xxxxxxxxxxxx         Assinatura.:  ______________________________ ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Realizacao ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Assinatura.: ______________________________  Ass.: __________________________ ³
³Funcionario: xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  Resp: xxxxxxxxxxxxxxxxxxxxxxxxxx ³
³Data.......: xx/xx/xx                        CRM.: xxxxxxxxxxxx               ³
³Parecer....: xxxxxx                      Natureza: xxxxxxxxxxxxxxxxx          ³
³Procedimento xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx³
³xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fFuncData ³ Autor ³Denis Hyroshi de Souza ³ Data ³23/4/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a funcao  do funcionario na epoca do exame ou aso    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR475                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fFuncData(cFilTmp,cMatTmp,cFunTmp,dDataTmp)
	Local cFuncao  := cFunTmp
	Local dDTPROG  := stod(Space(8))

	dbSelectArea("SR7")
	dbSetOrder(1)
	dbSeek(cFilTmp+cMatTmp)
	While !Eof() .and. SR7->R7_FILIAL == cFilTmp .And. SR7->R7_MAT == cMatTmp
		If SR7->R7_DATA <= dDataTmp .and. (SR7->R7_DATA > dDTPROG .or. Empty(dDTPROG))
			dDTPROG := SR7->R7_DATA
			cFuncao := SR7->R7_FUNCAO
		Endif
		dbSelectArea("SR7")
		dbSkip()
	End

Return cFuncao

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RiscoASO  ³ Autor ³ Andrey Martim Pegorini³ Data ³10/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega riscos da função, da tarefa e do centro de custo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR465                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RiscoASO()
	Local aArea	   := GetArea()
	Local i, j
	Local aTempRis := {}
	Local dData
	Local cBkpEmp := cEmpAnt
	Local cBkpFil := cFilAnt

	Private aRiscos    := {}
	Private aRiscosAux := {}
	Private lRisco
	If lSigaMdtPS
		lRisco := SuperGetMV("MV_NGMDTRI",.F.,"1") == "1"
	Else
		lRisco := SuperGetMV("MV_NGMDTRI",.F.,"1") == "1"
	EndIf
	dbSelectArea("TMY")
	dData := If(!Empty(TMY->TMY_DTGERA), TMY->TMY_DTGERA, TMY->TMY_DTPROG)
	dbSelectArea("TM0")
	dbSetOrder(1)
	If dbSeek(xFilial("TM0")+TMY->TMY_NUMFIC)

		If lRisco

			aTempRis := MDTRETRIS(dData,TMY->TMY_NUMFIC,TMY->TMY_NATEXA,,'.and. TN0->TN0_LISASO $ "13"')[1]


		Else

			aTempRis := MDT465RIS()

		Endif

		For i:=1 to Len(aTempRis)
			If (nPos := aScan(aRiscos , {|x| x[1] == aTempRis[i][2]})) == 0
				//	TN0_FILIAL+TN0_AGENTE+TN0_NUMRIS	Agente + Num. Risco

				aArea := GetArea() // ARMAZENA A ÁREA ANTERIOR
				// REMOVE A NECESSIDADE DE PONTEIRAR OS CAMPOS
				DbSelectArea("TN0")

				// RECEBE O CONTEÚDO DE A3_NOME
				If Posicione("TN0", 2, FwXFilial("TN0") +  aTempRis[i][2]+ aTempRis[i][1], "TN0_IMPASO")=="S"
					aAdd ( aRiscos  , { aTempRis[i][2] } )
				EndIf
				RestArea(aArea)
			EndIf
		Next i

		If cMvPar10 != 3
			If Len(aRiscos) > 0
				//Abre a tabela de agentes da outra filial/empresa
				If TMY->(FieldPos("TMY_FILFUT")) > 0 .And. TMY->(FieldPos("TMY_EMPFUT")) > 0
					aTblOpen := { { "TMA" , 01 } }
					//Retorna para empresa e filial correta
					If !Empty( TMY->TMY_EMPFUT ) .And. TMY->TMY_EMPFUT <> cEmpAnt
						NGPrepTBL( aTblOpen , TMY->TMY_EMPFUT , TMY->TMY_FILFUT )

						cEmpAnt := TMY->TMY_EMPFUT
						cFilAnt := TMY->TMY_FILFUT
					ElseIf !Empty( TMY->TMY_FILFUT ) .And. TMY->TMY_FILFUT <> cFilAnt
						cFilAnt := TMY->TMY_FILFUT
					EndIf
				EndIf
				dbSelectArea("TMA")
				dbSetOrder(1)
				For i:=1 To Len(aRiscos)
					If dbSeek(xFilial("TMA") + aRiscos[i][1])
						aAdd ( aRiscos[i] , TMA->TMA_NOMAGE )
					EndIf
				Next i
			EndIf
		Else
			If Len(aRiscos) > 0
				aRiscosAux := aClone(aRiscos)
				aRiscos    := {}

				For i:=1 To Len(aTMACombo)
					//aAdd ( aRiscos , { SubStr(aTMACombo[i],1,1) ,STR0109 + Alltrim(SubStr(aTMAcombo[i],3,17)) + ": " } )//"Agentes "
					aAdd ( aRiscos , { SubStr(aTMACombo[i],1,1) ,STR0109 + Alltrim(SubStr(aDescAgents[i],0,14)) + ": " } )//"Agentes "
				Next i
				If TMY->(FieldPos("TMY_FILFUT")) > 0 .And. TMY->(FieldPos("TMY_EMPFUT")) > 0
					aTblOpen := { { "TMA" , 01 } }
					//Retorna para empresa e filial correta
					If !Empty( TMY->TMY_EMPFUT ) .And. TMY->TMY_EMPFUT <> cEmpAnt
						NGPrepTBL( aTblOpen , TMY->TMY_EMPFUT , TMY->TMY_FILFUT )

						cEmpAnt := TMY->TMY_EMPFUT
						cFilAnt := TMY->TMY_FILFUT
					ElseIf !Empty( TMY->TMY_FILFUT ) .And. TMY->TMY_FILFUT <> cFilAnt
						cFilAnt := TMY->TMY_FILFUT
					EndIf
				EndIf
				dbSelectArea("TMA")
				dbSetOrder(1)
				For i:=1 To Len(aRiscos)
					For j:=1 To Len(aRiscosAux)
						If dbSeek(xFilial("TMA") + aRiscosAux[j][1])
							If AllTrim(SubStr(TMA->TMA_GRISCO,1,1)) == aRiscos[i][1]
								If Len(aRiscos[i]) < 3
									aAdd ( aRiscos[i] , AllTrim(TMA->TMA_NOMAGE) )
								ElseIf !(Alltrim(TMA->TMA_NOMAGE) $ aRiscos[i][3])
									aRiscos[i][3] += ", " + Alltrim(TMA->TMA_NOMAGE)
								EndIf
							EndIf
						EndIf
					Next j
				Next i
			EndIf
		EndIf
	Endif

	//Retorna a empresa/filial
	If cEmpAnt <> cBkpEmp
		NGPrepTBL( aTblOpen , cBkpEmp , cBkpFil )
		cEmpAnt := cBkpEmp
		cFilAnt := cBkpFil
	ElseIf cFilAnt <> cBkpFil
		cFilAnt := cBkpFil
	EndIf

	RestArea(aArea)
Return aRiscos


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDTR465   ºAutor  ³Microsiga           º Data ³  09/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime cabeçalho para cada modelo                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDTR465CBL(nVias, nViaAtual, lTmpDFis, nCCouDep)
	Local nAdd
	Local nAtivid := If(Type("nTipAtv") == "N", nTipAtv, 1)
	Local cTPdef
	Local nPorDef := fMDT465VPD()// Verifica se eh chamado de MDTR465 ou MDTA200
	Local LinhaCorrente := 0
	Local nLinhasMemo := 0
	Local cNomeFunc :=""
	Local cFilTNY //Verifica a filial em que foi incluso o atestado(aso).

	Default nCCouDep := 1

	If nMdRel == 1

		If lSigaMdtps

			@Li,000 PSAY Replicate("-",80)
			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 PSay STR0053 //"Num .     :"
			@Li,011 PSay TMY->TMY_NUMASO PICTURE "@!"
			@Li,023 pSay STR0052 //"ATESTADO DE SAÚDE OCUPACIONAL"
			@Li,068 pSay STR0170 + Str(nViaAtual,1) + " / " + Str(nVias,1)
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0017 //"|SIGA/MDTR465                                         Emissao:"
			@Li,061 PSay dDataBase PICTURE "9999/9999/9999"
			@Li,072 PSay TIME()    PICTURE "99:99"
			@Li,079 PSay "|"

			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+TMY->(TMY_CLIENT+TMY_LOJA))

			_NOMECOM := SA1->A1_NOME
			_CGC     := SA1->A1_CGC
			_ENDCOB  := SA1->A1_END

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0018 //"|Empresa.: "
			@Li,011 PSay SubStr(_NOMECOM,1,40) PICTURE "@!"
			@Li,052 Psay STR0019//"Geracao:"
			@Li,061 Psay TMY->TMY_DTGERA PICTURE "9999/9999/9999"
			@Li,079 PSay '|'

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0020 //"|Endereco: "
			@Li,011 PSay Substr(_ENDCOB,1,40) PICTURE "@!"
			@Li,055 PSay STR0021//"CGC.: "
			@Li,061 PSay Substr(_CGC,1,18)
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 PSAY Replicate("-",78)
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			If lTM0
				@Li,000 PSay STR0022 //"|Candidato.......:"
				@Li,018 PSay TM0->TM0_NUMFIC PICTURE "@!"
				@Li,028 PSay "- "+Substr(TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC,1,28)
				@Li,058 PSay STR0030 //"CPF.:"
				@Li,063 PSay TM0->TM0_CPF PICTURE "@R XXX.XXX.XXX-XX"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				If nCCouDep == 1 //Caso seja centro de custo.
					@Li,000 PSay STR0023 //"|Centro de Custo.:"
					Dbselectarea(cAlias)
					Dbsetorder(1)
					Dbseek(xFilial(cAlias)+TM0->TM0_CC)
					If !Empty(TM0->TM0_CC)
						@Li,024 PSay Substr(Alltrim(TM0->TM0_CC)+" - "+&cDescr,1,32)
					EndIf
				ElseIf nCCouDep == 2 .And. TM0->(FieldPos("TM0_DEPTO")) > 0//Caso seja Departamento
					@Li,000 PSay STR0237 //"|Departamento....:"
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					If DbSeek(xFilial("SQB")+TM0->TM0_DEPTO)
						cDesCusto  := Substr(Alltrim(TM0->TM0_DEPTO)+" - "+SQB->QB_DESCRIC,1,30)
					Endif
				Endif

				@Li,057 PSay STR0024 //"CTPS.:"
				@Li,063 PSay TM0->TM0_NUMCP PICTURE "@!"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				Dbselectarea("SRJ")
				Dbsetorder(1)
				Dbseek(xFilial("SRJ")+TM0->TM0_CODFUN)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					@Li,000 PSAY STR0176 //"|Cargo...........:"
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					@Li,018 PSAY AllTrim(TM0->TM0_CODFUN)+" - "+Substr(SQ3->Q3_DESCSUM,1,28)
				Else
					@Li,000 PSAY STR0025 //"|Atual Funcao..........:"
					If !Empty(TM0->TM0_CODFUN)
						@Li,024 PSAY AllTrim(TM0->TM0_CODFUN)+" - "+Substr(SRJ->RJ_DESC,1,28)
					EndIf
				Endif
				@Li,059 PSAY 'RG.:'
				@Li,063 PSAY Substr(TM0->TM0_RG,1,15) PICTURE "@!"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				@Li,000 PSAY STR0026 //"|Nascimento......:"
				@Li,024 PSAY TM0->TM0_DTNASC PICTURE '9999/9999/9999'
				IF Empty(TM0->TM0_MAT) .And. TMY->TMY_NATEXA = "1"
					@Li,037 PSAY STR0027 //"Admissao.:"
					@Li,048 PSAY "___/___/____"//Date() PICTURE '9999/9999/9999'
				Endif
				@Li,056 PSAY STR0028 //"Idade.:"
				@Li,063 PSay fCalcIdade(TM0->TM0_DTNASC)  PICTURE '99'
				@Li,079 PSay "|"

				If nPorDef == 1
					SomaLin(,nCCouDep)
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					ElseIf lTmpDFis
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					Else
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0009 //Nao
						@Li,079 PSay "|"
					Endif
				EndIf
			Else
				@Li,000 PSay STR0029 //"|Funcionario.....:"
				@Li,024 PSay SRA->RA_MAT PICTURE "@!"
				If !Empty(SRA->RA_MAT)
					If !Empty(SRA->RA_NOMECMP)
						cNomeFunc:=SRA->RA_NOMECMP
					Else
						cNomeFunc:= SRA->RA_NOME
					Endif
				ELse
					cNomeFunc:= TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
				Endif
				nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),40) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
				For LinhaCorrente := 1 To nLinhasMemo
					cTexte := MemoLine(cNomeFunc,45,LinhaCorrente)
					If LinhaCorrente > 1
						//	@Li,000 PSay "|"
					EndIf
					If LinhaCorrente == 1
						@Li,031 PSay "-"+Substr(cTexte,1,40)// Nome
						@Li,079 PSay "|"
					Else
						SomaLin(,nCCouDep) //Pula linha
						@Li,000 PSay "|"
						@Li,032 PSay Substr(cTexte,1,40)// Nome
						@Li,079 PSay "|"
					EndIf

				Next LinhaCorrente
				SomaLin(,nCCouDep)
				If nCCouDep == 1//Caso seja Centro de Custo
					@Li,000 PSay STR0023 //"|Centro de Custo.:"
				Else //Caso seja Departamento
					@Li,000 PSay STR0237 //"|Departamento....:"
				Endif
				If !Empty(cDesCusto)
					@Li,024 PSay Substr(cDesCusto,1,32)
				EndIf
				@Li,058 PSay STR0030 //"CPF.:"
				@Li,063 PSay SRA->RA_CIC PICTURE "@R XXX.XXX.XXX-XX"
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+SRA->RA_CODFUNC)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					@Li,000 PSAY STR0176 //"|Cargo...........:"
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					@Li,018 PSAY AllTrim(SRJ->RJ_CARGO)+" - "+Substr(SQ3->Q3_DESCSUM,1,28)
				Else
					@Li,000 PSAY STR0025 //"|Atual Funcao..........:"
					@Li,024 PSAY Substr(cDesFuncao,1,30)
				Endif
				@Li,057 PSay STR0024 //"CTPS.:"
				@Li,063 PSay SRA->RA_NUMCP PICTURE "@!"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				@Li,000 PSAY STR0026 //"|Nascimento......:"
				@Li,024 PSAY SRA->RA_NASC PICTURE '9999/9999/9999'
				@Li,037 PSAY STR0027 //"Admissao.:"
				@Li,048 PSAY SRA->RA_ADMISSA PICTURE '9999/9999/9999'
				@Li,059 PSAY 'RG.:'
				@Li,063 PSAY Substr(SRA->RA_RG,1,15) PICTURE "@!"
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSAY STR0206 //"Idade.:"
				@Li,024 PSay fCalcIdade(SRA->RA_NASC)  PICTURE '99'
				@Li,079 PSay "|"
				If nPorDef == 1
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					ElseIf lTmpDFis
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					Else
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0009 //Nao
						@Li,079 PSay "|"
					EndIf
				EndIf
			EndIf

			If !lPagIn
				If !lTitulo
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSAY Replicate("-",78)
					@Li,079 PSay "|"
					SomaLin(,nCCouDep)
				Else
					SomaLin(,nCCouDep)
				Endif
				lPagIn := .T.
			Endif

		Else

			@Li,000 PSAY Replicate("-",80)
			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 PSay STR0053 //"Num .     :"
			@Li,011 PSay TMY->TMY_NUMASO PICTURE "@!"
			@Li,023 pSay STR0052 //"ATESTADO DE SAÚDE OCUPACIONAL"
			@Li,068 pSay STR0170 + Str(nViaAtual,1) + " / " + Str(nVias,1)
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0017 //"|SIGA/MDTR465                                         Emissao:"
			@Li,061 PSay dDataBase PICTURE "9999/9999/9999"
			@Li,072 PSay TIME()    PICTURE "99:99"
			@Li,079 PSay "|"

			If !lSA1
				aArea := GetArea()
				aAreaSM0 := SM0->( GetArea() )

				cFilTNY := If( FWModeAccess("TMY") == "C", cFilAnt, AllTrim( TMY->TMY_FILIAL ) )

				dbSelectArea( "SM0" )
				dbSeek( cEmpAnt + cFilTNY )
				If Type("nTipEnd") == "N" .And. nTipEnd == 1          //Se Cobrança usa os endereços de cobrança )
					_NOMECOM := SM0->M0_NOMECOM
					_ENDCOB  := SM0->M0_ENDCOB
				Else 			//Se Fiscal usa os endereços de Fiscal
					_NOMECOM := SM0->M0_NOMECOM
					_ENDCOB  := SM0->M0_ENDENT
				EndIf
				_CGC     := SM0->M0_CGC
				RestArea(aAreaSM0)
				RestArea(aArea)
			Else
				_NOMECOM := SA1->A1_NOME
				_CGC     := SA1->A1_CGC
				_ENDCOB  := SA1->A1_END
			Endif

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0018 //"|Empresa.: "
			@Li,011 PSay SubStr(_NOMECOM,1,40) PICTURE "@!"
			@Li,052 Psay STR0019 //"Geracao:"
			@Li,061 Psay TMY->TMY_DTGERA PICTURE "9999/9999/9999"
			@Li,079 PSay '|'

			SomaLin(,nCCouDep)
			@Li,000 PSay STR0020 //"|Endereco: "
			@Li,011 PSay Substr(_ENDCOB,1,40) PICTURE "@!"
			@Li,055 PSay STR0021 //"CGC.: "
			@Li,061 PSay Substr(_CGC,1,18)
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			@Li,000 PSay "|"
			@Li,001 PSAY Replicate("-",78)
			@Li,079 PSay "|"

			SomaLin(,nCCouDep)
			If lTM0
				@Li,000 PSay STR0022 //"|Candidato.......:"
				@Li,018 PSay TM0->TM0_NUMFIC PICTURE "@!"
				@Li,028 PSay "- "+Substr(TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC,1,28)

				@Li,058 PSay STR0030 //"CPF.:"
				@Li,063 PSay TM0->TM0_CPF PICTURE "@R XXX.XXX.XXX-XX"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				If nCCouDep == 1 //Caso seja centro de custo.
					@Li,000 PSay STR0023 //"|Centro de Custo.:"
					Dbselectarea(cAlias)
					Dbsetorder(1)
					Dbseek(xFilial(cAlias)+TM0->TM0_CC)
					If !Empty(TM0->TM0_CC)
						@Li,024 PSay Substr(Alltrim(TM0->TM0_CC)+" - "+&cDescr,1,32)
					EndIf
				ElseIf nCCouDep == 2 .And. TM0->(FieldPos("TM0_DEPTO")) > 0//Caso seja Departamento
					@Li,000 PSay STR0237 //"|Departamento....:"
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					DbSeek(xFilial("SQB")+TM0->TM0_DEPTO)
					If !Empty(TM0->TM0_DEPTO)
						cDesCusto  := Substr(Alltrim(TM0->TM0_DEPTO)+" - "+SQB->QB_DESCRIC,1,32)
					Endif
				Endif

				@Li,057 PSay STR0024 //"CTPS.:"
				@Li,063 PSay TM0->TM0_NUMCP PICTURE "@!"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				Dbselectarea("SRJ")
				Dbsetorder(1)
				Dbseek(xFilial("SRJ")+TM0->TM0_CODFUN)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					@Li,000 PSAY STR0176 //"|Cargo...........:"
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					@Li,018 PSAY AllTrim(SRJ->RJ_CARGO)+" - "+Substr(SQ3->Q3_DESCSUM,1,28)
				Else
					@Li,000 PSAY STR0025 //"|Atual Funcao..........:"
					If !Empty(TM0->TM0_CODFUN)
						@Li,024 PSAY AllTrim(TM0->TM0_CODFUN)+" - "+Substr(SRJ->RJ_DESC,1,28)
					EndIf
				Endif
				@Li,059 PSAY 'RG.:'
				@Li,063 PSAY Substr(TM0->TM0_RG,1,15) PICTURE "@!"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)
				@Li,000 PSAY STR0026 //"|Nascimento......:"
				@Li,024 PSAY TM0->TM0_DTNASC PICTURE '9999/9999/9999'
				IF Empty(TM0->TM0_MAT) .And. TMY->TMY_NATEXA = "1"
					@Li,037 PSAY STR0027 //"Admissao.:"
					@Li,048 PSAY "___/___/____"//Date() PICTURE '9999/9999/9999'
				Endif
				@Li,056 PSAY STR0028 //"Idade.:"
				@Li,063 PSay fCalcIdade(TM0->TM0_DTNASC)  PICTURE '99'
				@Li,079 PSay "|"
				If nPorDef == 1
					SomaLin(,nCCouDep)
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					ElseIf lTmpDFis
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					Else
						//SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0009 //Nao
						@Li,079 PSay "|"
					Endif
				EndIf
			Else
				@Li,000 PSay STR0029 //"|Funcionario.....:"
				@Li,024 PSay SRA->RA_MAT PICTURE "@!"
				If !Empty(SRA->RA_MAT)
					If !Empty(SRA->RA_NOMECMP)
						cNomeFunc:= SRA->RA_NOMECMP
					Else
						cNomeFunc:= SRA->RA_NOME
					Endif
				ELse
					cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
				Endif
				nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),40) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
				For LinhaCorrente := 1 To nLinhasMemo
					cTexte := MemoLine(cNomeFunc,45,LinhaCorrente)
					If LinhaCorrente == 1
						@Li,031 PSay "-"+Substr(cTexte,1,40)// Nome
						@Li,079 PSay "|"
					Else
						SomaLin(,nCCouDep)
						@Li,000 PSay "|"
						@Li,032 PSay Substr(cTexte,1,40)// Nome
						@Li,079 PSay "|"
					EndIf

				Next LinhaCorrente
				SomaLin(,nCCouDep)
				If nCCouDep == 1//Caso seja Centro de Custo
					@Li,000 PSay STR0023 //"|Centro de Custo.:"
				Else //Caso seja Departamento
					@Li,000 PSay STR0237 //"|Departamento....:"
				Endif
				If !Empty(cDesCusto)
					@Li,024 PSay Substr(cDesCusto,1,32)
				EndIf
				@Li,058 PSay STR0030 //"CPF.:"
				@Li,063 PSay SRA->RA_CIC PICTURE "@R XXX.XXX.XXX-XX"
				@Li,079 PSay "|"

				SomaLin(,nCCouDep)

				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+SRA->RA_CODFUNC)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					@Li,000 PSAY STR0176 //"|Cargo...........:"
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					@Li,018 PSAY AllTrim(SRJ->RJ_CARGO)+" - "+Substr(SQ3->Q3_DESCSUM,1,28)
				Else
					@Li,000 PSAY STR0025 //"|Atual Funcao..........:"
					@Li,024 PSAY Substr(cDesFuncao,1,30)
				Endif
				@Li,057 PSay STR0024 //"CTPS.:"
				@Li,063 PSay SRA->RA_NUMCP PICTURE "@!"
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				@Li,000 PSAY STR0026 //"|Nascimento......:"
				@Li,024 PSAY SRA->RA_NASC PICTURE '9999/9999/9999'
				@Li,037 PSAY STR0027 //"Admissao.:"
				@Li,048 PSAY SRA->RA_ADMISSA PICTURE '9999/9999/9999'
				@Li,059 PSAY 'RG.:'
				@Li,063 PSAY Substr(SRA->RA_RG,1,15) PICTURE "@!"
				@Li,079 PSay "|"
				SomaLin(,nCCouDep)
				@Li,000 PSay "|"
				@Li,001 PSAY STR0206 //"Idade.:"
				@Li,024 PSay fCalcIdade(SRA->RA_NASC)  PICTURE '99'
				@Li,079 PSay "|"

				If nPorDef == 1
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					ElseIf lTmpDFis
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0010 //Sim
						@Li,079 PSay "|"
					Else
						SomaLin(,nCCouDep)
						@Li,000 PSAY "|" + STR0126 //"|Portador de Deficiência:"
						@Li,025 PSAY STR0009 //Nao
						@Li,079 PSay "|"
					Endif
				EndIf
			EndIf

			If !lPagIn
				If !lTitulo
					SomaLin(,nCCouDep)
					@Li,000 PSay "|"
					@Li,001 PSAY Replicate("-",78)
					@Li,079 PSay "|"
					SomaLin(,nCCouDep)
				Else
					SomaLin(,nCCouDep)
				Endif
				lPagIn := .T.
			Endif

		Endif

	ElseIf nMdRel == 2

		If lSigaMdtps

			oPrint:Say(lin,2047,STR0170+":",oFont14) //"Via "
			oPrint:Say(lin,2180,Str(nViaAtual,1),oFont14)
			oPrint:Say(lin,2210," / ",oFont14)
			oPrint:Say(lin,2250,Str(nVias,1),oFont14)

			lin+=90
			oPrint:Say(lin,670,STR0052,oFont16) //"ATESTADO DE SAUDE OCUPACIONAL"
			oPrint:Say(lin,2000,STR0164,oFont14) //"Num . :"
			oPrint:Say(lin,2180,TMY->TMY_NUMASO,oFont14)
			lin += 160
			oPrint:Say(lin, 50,STR0088,oFont12) //"SIGA\MDTR465"
			oPrint:Say(lin,1647,STR0054,oFont12) //"Emissão . :"
			//		oPrint:Say(lin,1900,DTOC(dDataBase),oFont12)
			oPrint:Say(lin,1900,"___/___/____",oFont12)
			oPrint:Say(lin,2170,TIME(),oFont12)

			lin += 60

			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+TMY->(TMY_CLIENT+TMY_LOJA))
			_NOMECOM := SA1->A1_NOME
			_CGC     := SA1->A1_CGC
			_ENDCOB  := SA1->A1_END

			oPrint:Say(lin,50,STR0055,oFont12) //"Empresa. . :"
			oPrint:Say(lin,320,SubStr(_NOMECOM,1,40),oFont12)
			oPrint:Say(lin,1647,STR0056,oFont12) //"Geração . :"
			oPrint:Say(lin,1900,DTOC(TMY->TMY_DTGERA),oFont12)

			lin += 60

			oPrint:Say(lin,50,STR0057,oFont12) //"Endereço . :"
			oPrint:Say(lin,320,_ENDCOB,oFont12)
			oPrint:Say(lin,1647,STR0058,oFont12) //"CGC . . . . :"
			oPrint:Say(lin,1900,_CGC,oFont12)

			lin += 60
			oPrint:line(lin, 30, lin, 2350)
			lin += 60

			If lTM0

				oPrint:Say(lin,50,STR0059,oFont12) //"Candidato. . . . . . :"
				If !Empty(TM0->TM0_NUMFIC)
					oPrint:Say(lin,520,TM0->TM0_NUMFIC+" - "+TM0->TM0_NOMFIC,oFont12)
				EndIf
				oPrint:Say(lin,1647,STR0068,oFont12) //"CPF . . . . . :"
				oPrint:Say(lin,1900,TM0->TM0_CPF,oFont12)
				lin+=60
				If nCCouDep == 1 //Caso seja centro de custo.
					oPrint:Say(lin,50,STR0060,oFont12) //"Centro de Custo. :"
					dbSelectArea(cAlias)
					dbSetOrder(01)
					dbSeek(xFilial(cAlias)+TM0->TM0_CC)
					If !Empty(TM0->TM0_CC)
						oPrint:Say(lin,520,TM0->TM0_CC+" - "+&cDescr,oFont12)
					EndIf
				ElseIf nCCouDep == 2 .And. TM0->(FieldPos("TM0_DEPTO")) > 0//Caso seja Departamento
					oPrint:Say(lin,50,STR0238,oFont12) //"Departamento. . . . . . . :"
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					DbSeek(xFilial("SQB")+TM0->TM0_DEPTO)
					If !Empty(TM0->TM0_DEPTO)
						oPrint:Say(lin,520,TM0->TM0_DEPTO+" - "+SQB->QB_DESCRIC,oFont12)
					Endif
				Endif

				oPrint:Say(lin,1645,STR0061,oFont12) //"CTPS . . . . :"
				oPrint:Say(lin,1900,TM0->TM0_NUMCP,oFont12)

				lin+=60

				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+TM0->TM0_CODFUN)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					oPrint:Say(lin,50,STR0177,oFont12) //"Cargo . . . . . . . . :"
					If !Empty(SRJ->RJ_CARGO)
						oPrint:Say(lin,520,AllTrim(SRJ->RJ_CARGO)+" - "+Substr(SQ3->Q3_DESCSUM,1,28),oFont12)
					EndIf
				Else
					oPrint:Say(lin,50,STR0062,oFont12) //"Função. . . . . . . . :"
					If !Empty(TM0->TM0_CODFUN)
						oPrint:Say(lin,520,TM0->TM0_CODFUN+" - "+SRJ->RJ_DESC,oFont12)
					EndIf
				Endif

				oPrint:Say(lin,1647,STR0063,oFont12) //"RG . . . . . . :"
				oPrint:Say(lin,1900,TM0->TM0_RG,oFont12)

				lin+=60

				oPrint:Say(lin,50,STR0064,oFont12) //"Nascimento . . . . :"
				oPrint:Say(lin,520,DTOC(TM0->TM0_DTNASC),oFont12)
				IF Empty(TM0->TM0_MAT) .And. TMY->TMY_NATEXA = "1"
					oPrint:Say(lin,940,STR0065,oFont12) //"Admissao . :"
					oPrint:Say(lin,1200,/*DTOC(Date())*/"___/___/____",oFont12)
				Endif
				oPrint:Say(lin,1647,STR0066,oFont12) //"Idade . . . . :"
				oPrint:Say(lin,1900,Alltrim(STR(fCalcIdade(TM0->TM0_DTNASC))),oFont12)

				lin+=60
				If nPorDef == 1
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					ElseIf lTmpDFis
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					Else
						oPrint:Say(lin,50,STR0126 + " " + STR0009,oFont12) //"Portador de Deficiência: Nao"
					Endif
				EndIf
			Else
				oPrint:Say(lin,50,STR0067,oFont12) //"Funcionário . . . . :"
				oPrint:Say(lin,520,SRA->RA_MAT+" - ")
				If !Empty(SRA->RA_MAT)
					If !Empty(SRA->RA_NOMECMP)
						cNomeFunc:=SRA->RA_NOMECMP
					Else
						cNomeFunc:=SRA->RA_NOME
					Endif
				ELse
					cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
				Endif
				nLinhasMemo := MLCOUNT(Alltrim(cNomeFunc),45) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
				For LinhaCorrente := 1 To nLinhasMemo
					cTexte := MemoLine(cNomeFunc,45,LinhaCorrente)
					If LinhaCorrente > 1
					Endif
					If LinhaCorrente ==1
						oPrint:Say(lin,680,Substr(cTexte,1,45),oFont12)// Imprime Atestado.
					Else
						lin+=60 //Pula linha
						oPrint:Say(lin,681,Substr(cTexte,1,45),oFont12)// Imprime Atestado.
					Endif
				Next LinhaCorrente
				lin+=60 //Pula linha
				If nCCouDep == 1 //Caso seja Centro de Custo
					oPrint:Say(lin,50,STR0060,oFont12) //"Centro de Custo. :"
				Else //Caso seja Departamento
					oPrint:Say(lin,50,STR0238,oFont12) //"Departamento. . . . . . . :"
				Endif
				oPrint:Say(lin,520,cDescusto,oFont12)
				oPrint:Say(lin,1647,STR0068,oFont12) //"CPF . . . . . :"
				oPrint:Say(lin,1900,SRA->RA_CIC,oFont12)
				lin+=60
				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+SRA->RA_CODFUNC)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					oPrint:Say(lin,50,STR0177,oFont12) //"Cargo . . . . . . . . :"
					oPrint:Say(lin,520,AllTrim(SRJ->RJ_CARGO)+ " - "+Substr(SQ3->Q3_DESCSUM,1,28),oFont12)
				Else
					oPrint:Say(lin,50,STR0062,oFont12) //"Função. . . . . . . . :"
					oPrint:Say(lin,520,cDesFuncao,oFont12)
				Endif
				oPrint:Say(lin,1647,STR0061,oFont12) //"CTPS . . . . :"
				oPrint:Say(lin,1900,SRA->RA_NUMCP,oFont12)
				lin+=60
				oPrint:Say(lin,50,STR0064,oFont12) //"Nascimento . . . . :"
				oPrint:Say(lin,520,DTOC(SRA->RA_NASC),oFont12)
				oPrint:Say(lin,940,STR0065,oFont12) //"Admissao . :"
				oPrint:Say(lin,1200,DTOC(SRA->RA_ADMISSA),oFont12)
				oPrint:Say(lin,1647,STR0063,oFont12) //"RG . . . . . . :"
				oPrint:Say(lin,1900,substr(SRA->RA_RG,1,15),oFont12)
				lin+=60
				oPrint:Say(lin,50,STR0066,oFont12) //"Idade . . . . :"
				oPrint:Say(lin,520,Alltrim(STR(fCalcIdade(SRA->RA_NASC))),oFont12)
				lin+=60
				If nPorDef == 1
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					ElseIf lTmpDFis
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					Else
						oPrint:Say(lin,50,STR0126 + " " + STR0009,oFont12) //"Portador de Deficiência: Nao"
					Endif
				Endif
			EndIf

			If !lTitulo
				lin += 60
				oPrint:Line(lin,030,lin,2350)
				lin += 20
			Else
				lin += 40
			Endif

		Else

			oPrint:Say(lin,2047,STR0170+":",oFont14) //"Via "
			oPrint:Say(lin,2180,Str(nViaAtual,1),oFont14)
			oPrint:Say(lin,2210," / ",oFont14)
			oPrint:Say(lin,2250,Str(nVias,1),oFont14)

			lin+=90
			oPrint:Say(lin,670,STR0052,oFont16) //"ATESTADO DE SAUDE OCUPACIONAL"
			oPrint:Say(lin,2000,STR0164,oFont14) //"Num . :"
			oPrint:Say(lin,2180,TMY->TMY_NUMASO,oFont14)
			lin += 160
			oPrint:Say(lin, 50,STR0088,oFont12) //"SIGA\MDTR465"
			oPrint:Say(lin,1647,STR0054,oFont12) //"Emissão . :"
			//		oPrint:Say(lin,1900,DTOC(dDataBase),oFont12)
			oPrint:Say(lin,1900,"___/___/___",oFont12)
			oPrint:Say(lin,2170,TIME(),oFont12)

			lin += 60

			If !lSA1
				aArea := GetArea()
				aAreaSM0 := SM0->( GetArea() )

				cFilTNY := If( FWModeAccess("TMY") == "C", cFilAnt, AllTrim( TMY->TMY_FILIAL ) )

				dbSelectArea( "SM0" )
				dbSeek( cEmpAnt + cFilTNY )
				If Type("nTipEnd") == "N" .And. nTipEnd == 1          //Se Cobrança usa os endereços de cobrança )
					_NOMECOM := SM0->M0_NOMECOM
					_ENDCOB  := SM0->M0_ENDCOB
				Else 			//Se Fiscal usa os endereços de Fiscal
					_NOMECOM := SM0->M0_NOMECOM
					_ENDCOB  := SM0->M0_ENDENT
				EndIf
				_CGC     := SM0->M0_CGC
				RestArea(aAreaSM0)
				RestArea(aArea)
			Else
				_NOMECOM := SA1->A1_NOME
				_CGC     := SA1->A1_CGC
				_ENDCOB  := SA1->A1_END
			Endif

			oPrint:Say(lin,50,STR0055,oFont12) //"Empresa. . :"
			oPrint:Say(lin,320,SubStr(_NOMECOM,1,40),oFont12)
			oPrint:Say(lin,1647,STR0056,oFont12) //"Geração . :"
			oPrint:Say(lin,1900,DTOC(TMY->TMY_DTGERA),oFont12)

			lin += 60

			oPrint:Say(lin,50,STR0057,oFont12) //"Endereço . :"
			oPrint:Say(lin,320,_ENDCOB,oFont12)
			oPrint:Say(lin,1647,STR0058,oFont12) //"CGC . . . . :"
			oPrint:Say(lin,1900,_CGC,oFont12)

			lin += 60
			oPrint:line(lin, 30, lin, 2350)
			lin += 60

			If lTM0

				oPrint:Say(lin,50,STR0059,oFont12) //"Candidato. . . . . . :"
				oPrint:Say(lin,445,TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC,oFont12)
				oPrint:Say(lin,1647,STR0068,oFont12) //"CPF . . . . . :"
				oPrint:Say(lin,1900,TM0->TM0_CPF,oFont12)
				lin+=60
				If nCCouDep == 1 //Caso seja centro de custo.
					oPrint:Say(lin,50,STR0060,oFont12) //"Centro de Custo. :"
					dbSelectArea(cAlias)
					dbSetOrder(01)
					dbSeek(xFilial(cAlias)+TM0->TM0_CC)
					If !Empty(TM0->TM0_CC)
						oPrint:Say(lin,445,TM0->TM0_CC+" - "+&cDescr,oFont12)
					EndIf
				ElseIf nCCouDep == 2 .And. TM0->(FieldPos("TM0_DEPTO")) > 0//Caso seja Departamento
					oPrint:Say(lin,50,STR0238,oFont12) //"Departamento. . . . . . . :"
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					DbSeek(xFilial("SQB")+TM0->TM0_DEPTO)
					If !Empty(TM0->TM0_DEPTO)
						oPrint:Say(lin,445,TM0->TM0_DEPTO+" - "+SQB->QB_DESCRIC,oFont12)
					Endif
				Endif

				oPrint:Say(lin,1645,STR0061,oFont12) //"CTPS . . . . :"
				oPrint:Say(lin,1900,TM0->TM0_NUMCP,oFont12)

				lin+=60

				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+TM0->TM0_CODFUN)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					oPrint:Say(lin,50,STR0177,oFont12) //"Cargo . . . . . . . . :"
					oPrint:Say(lin,520,AllTrim(SRJ->RJ_CARGO)+" - "+Substr(SQ3->Q3_DESCSUM,1,28),oFont12)
				Else
					oPrint:Say(lin,50,STR0062,oFont12) //"Função. . . . . . . . :"
					If !Empty(TM0->TM0_CODFUN)
						oPrint:Say(lin,520,TM0->TM0_CODFUN+" - "+SRJ->RJ_DESC,oFont12)
					EndIf
				Endif
				oPrint:Say(lin,1647,STR0063,oFont12) //"RG . . . . . . :"
				oPrint:Say(lin,1900,TM0->TM0_RG,oFont12)

				lin+=60

				oPrint:Say(lin,50,STR0064,oFont12) //"Nascimento . . . . :"
				oPrint:Say(lin,520,DTOC(TM0->TM0_DTNASC),oFont12)
				IF Empty(TM0->TM0_MAT) .And. TMY->TMY_NATEXA = "1"
					oPrint:Say(lin,940,STR0065,oFont12) //"Admissao . :"
					oPrint:Say(lin,1200,/*DTOC(Date())*/"___/___/____",oFont12)
				Endif
				oPrint:Say(lin,1647,STR0066,oFont12) //"Idade . . . . :"
				oPrint:Say(lin,1900,Alltrim(STR(fCalcIdade(TM0->TM0_DTNASC))),oFont12)

				lin+=60

				If nPorDef == 1
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					ElseIf lTmpDFis
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					Else
						oPrint:Say(lin,50,STR0126 + " " + STR0009,oFont12) //"Portador de Deficiência: Nao"
					Endif
				EndIf
			Else
				oPrint:Say(lin,50,STR0067,oFont12) //"Funcionário . . . . :"
				oPrint:Say(lin,520,SRA->RA_MAT+" - ")
				If !Empty(SRA->RA_MAT)
					If !Empty(SRA->RA_NOMECMP)
						cNomeFunc:=SRA->RA_NOMECMP
					Else
						cNomeFunc:=SRA->RA_NOME
					Endif
				ELse
					cNomeFunc:=TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
				Endif
				nLinhasMemo := MLCOUNT(AllTrim(cNomeFunc),45) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
				For LinhaCorrente := 1 To nLinhasMemo
					cTexte := MemoLine(cNomeFunc,45,LinhaCorrente)
					If LinhaCorrente > 1
					Endif
					If LinhaCorrente ==1
						oPrint:Say(lin,680,Substr(cTexte,1,45),oFont12)// Imprime Atestado.
					Else
						lin+=60 //Pula linha
						oPrint:Say(lin,681,Substr(cTexte,1,45),oFont12)// Imprime Atestado.
					Endif
				Next LinhaCorrente
				lin+=60 //Pula linha
				If nCCouDep == 1 //Caso seja Centro de Custo
					oPrint:Say(lin,50,STR0060,oFont12) //"Centro de Custo. :"
				Else //Caso seja Departamento
					oPrint:Say(lin,50,STR0238,oFont12) //"Departamento. . . . . . . :"
				Endif
				oPrint:Say(lin,520,cDescusto,oFont12)
				oPrint:Say(lin,1647,STR0068,oFont12) //"CPF . . . . . :"
				oPrint:Say(lin,1900,SRA->RA_CIC,oFont12)
				lin+=60
				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+SRA->RA_CODFUNC)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					oPrint:Say(lin,50,STR0177,oFont12) //"Cargo . . . . . . . . :"
					oPrint:Say(lin,520,AllTrim(SRJ->RJ_CARGO)+" - "+Substr(SQ3->Q3_DESCSUM,1,28),oFont12)
				Else
					oPrint:Say(lin,50,STR0062,oFont12) //"Função. . . . . . . . :"
					oPrint:Say(lin,520,cDesFuncao,oFont12)
				Endif
				oPrint:Say(lin,1647,STR0061,oFont12) //"CTPS . . . . :"
				oPrint:Say(lin,1900,SRA->RA_NUMCP,oFont12)
				lin+=60
				oPrint:Say(lin,50,STR0064,oFont12) //"Nascimento . . . . :"
				oPrint:Say(lin,520,DTOC(SRA->RA_NASC),oFont12)
				oPrint:Say(lin,940,STR0065,oFont12) //"Admissao . :"
				oPrint:Say(lin,1200,DTOC(SRA->RA_ADMISSA),oFont12)
				oPrint:Say(lin,1647,STR0063,oFont12) //"RG . . . . . . :"
				oPrint:Say(lin,1900,substr(SRA->RA_RG,1,15),oFont12)
				lin+=60
				oPrint:Say(lin,50,STR0066,oFont12) //"Idade . . . . :"
				oPrint:Say(lin,520,Alltrim(STR(fCalcIdade(SRA->RA_NASC))),oFont12)
				lin+=60
				If nPorDef == 1
					If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					ElseIf lTmpDFis
						oPrint:Say(lin,50,STR0126 + " " + STR0010,oFont12) //"Portador de Deficiência: Sim"
					Else
						oPrint:Say(lin,50,STR0126 + " " + STR0009,oFont12) //"Portador de Deficiência: Nao"
					Endif
				EndIf
			EndIf

			If !lTitulo
				lin += 60
				oPrint:Line(lin,030,lin,2350)
				lin += 20
			Else
				lin += 40
			Endif

		Endif

	ElseIf nMdRel == 3

		If lSigaMdtps
			//oPrint:Box(lin,895,lin+245,1410)
			For nAdd := 0 to 3
				oPrint:Line(lin-nAdd,900+nAdd,lin-nAdd,1405-nAdd)
			Next nAdd
			For nAdd := 0 to 8
				oPrint:Line(lin+245+nAdd,900+nAdd,lin+245+nAdd,1405)
			Next nAdd
			For nAdd := 0 to 3
				oPrint:Line(lin+5+nAdd,895-nAdd,lin+240-nAdd,895-nAdd)
			Next nAdd
			For nAdd := 0 to 8
				oPrint:Line(lin+5+nAdd,1410+nAdd,lin+240,1410+nAdd)
			Next nAdd

			oPrint:Line(lin+5,895,lin,895)
			oPrint:Line(lin+240,895,lin+245,895)
			oPrint:Line(lin,1405,lin+5,1410)
			For nAdd := 0 to 8
				oPrint:Line(lin+245+nAdd,1405,lin+240,1410+nAdd)
			Next nAdd

			lin+=20
			oPrint:Say(lin,910,STR0098,oFont16) //"ASO - ATESTADO"
			oPrint:Say(lin+70,1000,STR0099,oFont16) //"DE SAÚDE"
			oPrint:Say(lin+140,940,STR0100,oFont16) //"OCUPACIONAL"

			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+TMY->(TMY_CLIENT+TMY_LOJA))
			_NOMECOM := SA1->A1_NOME
			_CGC     := SA1->A1_CGC
			_ENDCOB  := SA1->A1_END
			_CIDADE  := Alltrim(SA1->A1_MUN)
			_ESTADO  := SA1->A1_EST
			_TEL     := "(" + Alltrim(SA1->A1_DDD) + ")" + SA1->A1_TEL

			oPrint:Say(lin+20,1470,SubStr(_NOMECOM,1,40),oFont10)
			oPrint:Say(lin+70,1470,_ENDCOB,oFont10)
			oPrint:Say(lin+120,1470,_CIDADE + " - " + _ESTADO,oFont10)
			oPrint:Say(lin+120,1870," - "+STR0163+ _TEL,oFont10) // "Tel. "
			oPrint:Say(lin+170,1470,"CNPJ.",oFont10)
			oPrint:Say(lin+170,1620,Transform(_CGC,"@R 99.999.999/9999-99"),oFont10)

			lin += 270

			//oPrint:Box(lin,50,lin+180,2300)
			oPrint:Line(lin,55,lin,2295)
			oPrint:Line(lin+180,55,lin+180,2295)
			oPrint:Line(lin+5,50,lin+175,50)
			oPrint:Line(lin+5,2300,lin+175,2300)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)
			oPrint:Line(lin+175,50,lin+180,55)
			oPrint:Line(lin+180,2295,lin+175,2300)

			If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
				oPrint:Say(lin+60,750,STR0178+SUbstr(aTMYcombo[nIND],3,20),oFont16) //"Tipo de Exame: "
			Endif

			oPrint:Say(lin+040,2050,STR0170+":"+Space(2)+Str(nViaAtual,1)+" / "+Str(nVias,1),oFont12) //"Via "

			oPrint:Say(lin+120,2015,STR0164+ Alltrim(TMY->TMY_NUMASO),oFont12) // "Num. : "

			If lTM0

				cCCFUNC := " "
				If nCCouDep == 1 //Caso seja centro de custo.
					dbSelectArea(cAlias)
					dbSetOrder(01)
					dbSeek(xFilial(cAlias)+TM0->TM0_CC)
					cCCFUNC :=TM0->TM0_CC +' - ' + Alltrim(&cDescr)
				ElseIf nCCouDep == 2 .And. TM0->(FieldPos("TM0_DEPTO")) > 0//Caso seja Departamento
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					If DbSeek(xFilial("SQB")+TM0->TM0_DEPTO)
						cCCFUNC := TM0->TM0_DEPTO + ' - ' + Alltrim(SQB->QB_DESCRIC)
					Endif
				Endif

				If !Empty(cCCFUNC)
					cCCFUNC += " / "
				EndIf

				dbSelectarea("SRJ")
				dbSetorder(1)
				dbSeek(xFilial("SRJ")+TM0->TM0_CODFUN)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					cCCFUNC += SRJ->RJ_CARGO + ' - '+ Alltrim(Substr(SQ3->Q3_DESCSUM,1,28))
				Else
					cCCFUNC += TM0->TM0_CODFUN+ ' - '+  Alltrim(SRJ->RJ_DESC)
				Endif


				cNomeFunc  := TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
				cRG   		:= TM0->TM0_RG
				cRE  		:= TM0->TM0_MAT
				nIdade 		:= Alltrim(STR(fCalcIdade(TM0->TM0_DTNASC)))
			Else
				dbSelectArea("SRA")
				dbSetOrder(1)
				dbSeek(TM0->TM0_FILFUN+TM0->TM0_MAT)

				dbSelectArea(cAlias)
				dbSetOrder(01)
				dbSeek(xFilial(cAlias)+SRA->RA_CC)

				cFunSav := fFuncData( SRA->RA_FILIAL, SRA->RA_MAT, SRA->RA_CODFUNC, TMY->TMY_DTGERA )
				Dbselectarea("SRJ")
				Dbsetorder(1)
				Dbseek(xFilial("SRJ")+cFunSav)
				c1DesCusto  := SRA->RA_CC + "- " + Alltrim(&cDescr)

				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					c1DesFuncao := TM0->TM0_CODFUN+ '-' + Alltrim(Substr(SQ3->Q3_DESCSUM,1,28))
				Else
					c1DesFuncao := TM0->TM0_CODFUN+ '-' +Alltrim(SRJ->RJ_DESC)
				Endif

				cCCFUNC :=  c1DesCusto + " / " + c1DesFuncao

				if  !Empty(SRA->RA_NOMECMP)
					cNomeFunc:=""
					nLinhasMemo := MLCOUNT(SRA->RA_NOMECMP,40) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
					For LinhaCorrente := 1 To nLinhasMemo
						cTexte := MemoLine(SRA->RA_NOMECMP,40,LinhaCorrente)
						oPrint:Say(lin+340,90,cTexte,oFont12) // Imprime Atestado.
						Somalin(40,nCCouDep) //Pula linha
					Next LinhaCorrente
				Else
					cNomeFunc := SRA->RA_NOME
				Endif

				cRG     := SRA->RA_RG
				cRE     := SRA->RA_MAT
				nIdade  := Alltrim(STR(fCalcIdade(SRA->RA_NASC)))
			EndIf

			lin += 210

			//oPrint:Box(lin,50,lin+300,2300)
			oPrint:Line(lin,55,lin,2295)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)

			If lPagIn
				oPrint:Line(lin+350,55,lin+350,2295)//Linha Horizontal Baixo
				oPrint:Line(lin+5,50,lin+345,50) //Linha Vertical Direita
				oPrint:Line(lin+5,2300,lin+345,2300) //Linha Vertical Esquerda
				oPrint:Line(lin+345,50,lin+350,55) //Borda Esquerda Baixo
				oPrint:Line(lin+350,2295,lin+345,2300) //Borda Direita Baixo
			Else
				oPrint:Line(lin+5,50,lin+245,50) //Linha Vertical Direita
				oPrint:Line(lin+5,2300,lin+245,2300) //Linha Vertical Esquerda
				oPrint:Line(lin+245,50,lin+250,55) //Borda Esquerda Baixo
				oPrint:Line(lin+250,2295,lin+245,2300) //Borda Direita Baixo
			Endif

			oPrint:Line(lin,1300,lin+150,1300)
			oPrint:Line(lin,1800,lin+150,1800)
			oPrint:Say(lin+10,70,STR0101,oFont10) //"ATESTO QUE O EMPREGADO SR.(A):"
			If !Empty(cNomeFunc)
				oPrint:Say(lin+50,90,cNomeFunc,oFont12)
			EndIf

			If nPorDef == 1
				oPrint:Say(lin+100,70,STR0126,oFont10) //"Portador de Deficiência:"

				If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
					oPrint:Say(lin+101,500,STR0010,oFont10x)  //Sim
				ElseIf lTmpDFis
					oPrint:Say(lin+101,500,STR0010,oFont10x)  //Sim
				Else
					oPrint:Say(lin+101,500,STR0009,oFont10x)  //Nao
				Endif
			EndIf

			oPrint:Say(lin+10,1320,STR0102,oFont10) //"RG"
			oPrint:Say(lin+10,1390,cRG,oFont12)
			oPrint:Say(lin+10,1820,STR0103,oFont10) //"IDADE"
			oPrint:Say(lin+10,1960,nIdade,oFont12)

			oPrint:Line(lin+60,1300,lin+60,2300)

			oPrint:Say(lin+80,1320,STR0105,oFont10) //"RE"
			oPrint:Say(lin+80,1390,cRE,oFont12)
			oPrint:Say(lin+80,1820,"NIT:",oFont10) //"NIT"
			If !Empty(SRA->RA_PIS)
				oPrint:Say(lin+80,1890,Transform(SRA->RA_PIS,"@R 999.99999.99-9"),oFont12)
			Endif

			lin += 150
			oPrint:Line(lin,50,lin,2300)

			If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
				If nCCouDep == 1 //Caso seja centro de custo.
					oPrint:Say(lin+10,70,STR0179,oFont10) //"CENTRO DE CUSTO / CARGO"
				Else //Caso seja Departamento
					oPrint:Say(lin+10,70,STR0239,oFont10) //"ATUAL DEPARTAMENTO / CARGO"
				Endif
			Else
				If nCCouDep == 1 //Caso seja centro de custo.
					oPrint:Say(lin+10,70,STR0104,oFont10) //"CENTRO DE CUSTO / FUNÇÃO"
				Else //Caso seja Departamento
					oPrint:Say(lin+10,70,STR0240,oFont10) //"ATUAL DEPARTAMENTO / FUNÇÃO"
				Endif
			Endif
			oPrint:Say(lin+50,90,cCCFUNC,oFont12)
			lin += 100
			oPrint:Line(lin,55,lin,2295)

		Else

			//oPrint:Box(lin,895,lin+245,1410)
			For nAdd := 0 to 3
				oPrint:Line(lin-nAdd,900+nAdd,lin-nAdd,1405-nAdd)
			Next nAdd
			For nAdd := 0 to 8
				oPrint:Line(lin+245+nAdd,900+nAdd,lin+245+nAdd,1405)
			Next nAdd
			For nAdd := 0 to 3
				oPrint:Line(lin+5+nAdd,895-nAdd,lin+240-nAdd,895-nAdd)
			Next nAdd
			For nAdd := 0 to 8
				oPrint:Line(lin+5+nAdd,1410+nAdd,lin+240,1410+nAdd)
			Next nAdd

			oPrint:Line(lin+5,895,lin,895)
			oPrint:Line(lin+240,895,lin+245,895)
			oPrint:Line(lin,1405,lin+5,1410)
			For nAdd := 0 to 8
				oPrint:Line(lin+245+nAdd,1405,lin+240,1410+nAdd)
			Next nAdd

			lin+=20
			oPrint:Say(lin,910,STR0098,oFont16) //"ASO - ATESTADO"
			oPrint:Say(lin+70,1000,STR0099,oFont16) //"DE SAÚDE"
			oPrint:Say(lin+140,940,STR0100,oFont16) //"OCUPACIONAL"

			If !lSA1
				aArea := GetArea()
				aAreaSM0 := SM0->( GetArea() )

				cFilTNY := If( FWModeAccess("TMY") == "C", cFilAnt, AllTrim( TMY->TMY_FILIAL ) )

				dbSelectArea( "SM0" )
				dbSeek( cEmpAnt + cFilTNY )
				If Type("nTipEnd") == "N" .And. nTipEnd == 1          //Se Cobrança usa os endereços de cobrança )
					_NOMECOM := SM0->M0_NOMECOM
					_ENDCOB  := SM0->M0_ENDCOB
					_CIDADE  := Alltrim(SM0->M0_CIDCOB)
					_ESTADO  := SM0->M0_ESTCOB
					_TEL     := SM0->M0_TEL
				Else 			//Se Fiscal usa os endereços de Fiscal
					_NOMECOM := SM0->M0_NOMECOM
					_ENDCOB  := SM0->M0_ENDENT
					_CIDADE  := Alltrim(SM0->M0_CIDENT)
					_ESTADO  := SM0->M0_ESTENT
					_TEL     := SM0->M0_TEL
				EndIf
				_CGC     := SM0->M0_CGC
				RestArea(aAreaSM0)
				RestArea(aArea)
			Else
				_NOMECOM := SA1->A1_NOME
				_CGC     := SA1->A1_CGC
				_ENDCOB  := SA1->A1_END
				_CIDADE  := Alltrim(SA1->A1_MUN)
				_ESTADO  := SA1->A1_EST
				_TEL     := "(" + Alltrim(SA1->A1_DDD) + ")" + SA1->A1_TEL
			Endif

			oPrint:Say(lin+20,1470,SubStr(_NOMECOM,1,40),oFont10)
			oPrint:Say(lin+70,1470,_ENDCOB,oFont10)
			oPrint:Say(lin+120,1470,_CIDADE + " - " + _ESTADO,oFont10)
			oPrint:Say(lin+120,1870," - "+STR0163+ _TEL,oFont10) // "Tel. "
			oPrint:Say(lin+170,1470,STR0165,oFont10) //"CNPJ."
			oPrint:Say(lin+170,1620,Transform(_CGC,"@R 99.999.999/9999-99"),oFont10)

			lin += 270

			//oPrint:Box(lin,50,lin+180,2300)
			oPrint:Line(lin,55,lin,2295)
			oPrint:Line(lin+180,55,lin+180,2295)
			oPrint:Line(lin+5,50,lin+175,50)
			oPrint:Line(lin+5,2300,lin+175,2300)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)
			oPrint:Line(lin+175,50,lin+180,55)
			oPrint:Line(lin+180,2295,lin+175,2300)

			If (nIND := aScan(aTMYcombo,{|x| Upper(Substr(x,1,1)) == Substr(TMY->TMY_NATEXA,1,1)})) > 0
				oPrint:Say(lin+60,750,STR0178+SUbstr(aTMYcombo[nIND],3,20),oFont16) //"Tipo de Exame: "
			Endif

			oPrint:Say(lin+040,2050,STR0170+":"+Space(2)+Str(nViaAtual,1)+" / "+Str(nVias,1),oFont12) //"Via "

			oPrint:Say(lin+120,2015,STR0164+ Alltrim(TMY->TMY_NUMASO),oFont12) // "Num. : "

			If lTM0

				cCCFUNC := " "
				If nCCouDep == 1 //Caso seja centro de custo.
					dbSelectArea(cAlias)
					dbSetOrder(01)
					dbSeek(xFilial(cAlias)+TM0->TM0_CC)




					cCCFUNC := TM0->TM0_CC + "- " +  Alltrim(&cDescr)
				ElseIf nCCouDep == 2 .And. TM0->(FieldPos("TM0_DEPTO")) > 0//Caso seja Departamento
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					If DbSeek(xFilial("SQB")+TM0->TM0_DEPTO)
						cCCFUNC :=  TM0->TM0_CC + "- " +   Alltrim(SQB->QB_DESCRIC)
					Endif
				Endif

				If !Empty(cCCFUNC)
					cCCFUNC += " / "
				EndIf

				Dbselectarea("SRJ")
				Dbsetorder(1)
				Dbseek(xFilial("SRJ")+TM0->TM0_CODFUN)
				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					cCCFUNC +=  SRJ->RJ_CARGO+ "- " +  Alltrim(Substr(SQ3->Q3_DESCSUM,1,28))
				Else
					cCCFUNC += TM0->TM0_CODFUN+ "- " + Alltrim(SRJ->RJ_DESC)
				Endif

				cNomeFunc  := TM0->TM0_NUMFIC + ' - '+ TM0->TM0_NOMFIC
				cRG    		:= TM0->TM0_RG
				cRE    		:= TM0->TM0_MAT
				cTPdef := TM0->TM0_TIPDEF
				nIdade := Alltrim(STR(fCalcIdade(TM0->TM0_DTNASC)))
			Else
				dbSelectArea("SRA")
				dbSetOrder(1)
				dbSeek(TM0->TM0_FILFUN+TM0->TM0_MAT)

				dbSelectArea(cAlias)
				dbSetOrder(01)
				dbSeek(xFilial(cAlias)+SRA->RA_CC)
				cFunSav := fFuncData( SRA->RA_FILIAL, SRA->RA_MAT, SRA->RA_CODFUNC, TMY->TMY_DTGERA )


				If nCCouDep == 1 //Caso seja centro de custo.
					Dbselectarea("SRJ")
					Dbsetorder(1)
					Dbseek(xFilial("SRJ")+cFunSav)
					c1DesCusto  := SRA->RA_CC + "- " +  Alltrim(&cDescr)
				ElseIf nCCouDep == 2 //Caso seja Departamento
					DbSelectArea("SQB")
					DbSetOrder(1)//QB_FILIAL+QB_DEPTO
					If DbSeek(xFilial("SQB")+SRA->RA_DEPTO)
						c1DesCusto  := SRA->RA_CC +  Alltrim(SQB->QB_DESCRIC)
					Endif
				Endif

				If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
					dbSelectArea("SQ3")
					dbSetOrder(1)
					dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
					c1DesFuncao := TM0->TM0_CODFUN  + '-' + Alltrim(Substr(SQ3->Q3_DESCSUM,1,28))
				Else
					c1DesFuncao :=  TM0->TM0_CODFUN + '-' + Alltrim(SRJ->RJ_DESC)
				Endif

				If TMY->TMY_NATEXA == "3"
					cFilMat := cFilAnt
					If TMY->(FieldPos("TMY_FILFUN")) > 0
						If !Empty(TMY->TMY_FILFUN)
							cFilMat := TMY->TMY_FILFUN
						Endif
					Endif

					If nCCouDep == 1 //Caso seja centro de custo.
						If TMY->(FieldPos("TMY_CC")) > 0
							Dbselectarea(cAlias)
							Dbsetorder(1)
							If Dbseek(xFilial(cAlias,cFilMat)+TMY->TMY_CC)
								c1DesCusto  :=SRA->RA_CC + "- " +  Alltrim(&cDescr)
							Endif
						Endif
					ElseIf nCCouDep == 2 .And. TMY->(FieldPos("TMY_NOVDEP")) > 0//Caso seja Departamento
						DbSelectArea("SQB")
						DbSetOrder(1)//QB_FILIAL+QB_DEPTO
						If DbSeek(xFilial("SQB",cFilMat)+TMY->TMY_NOVDEP)
							c1DesCusto := SRA->RA_CC + "- " +   Alltrim(SQB->QB_DESCRIC)
						Endif
					Endif

					If TMY->(FieldPos("TMY_CODFUN")) > 0
						Dbselectarea("SRJ")
						Dbsetorder(1)
						If Dbseek(xFilial("SRJ",cFilMat)+TMY->TMY_CODFUN)
							If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
								dbSelectArea("SQ3")
								dbSetOrder(1)
								dbSeek(xFilial("SQ3")+SRJ->RJ_CARGO)
								c1DesFuncao := TM0->TM0_CODFUN + '-' + Alltrim(Substr(SQ3->Q3_DESCSUM,1,28))
							Else
								c1DesFuncao := TM0->TM0_CODFUN+ '-' + Alltrim(SRJ->RJ_DESC)
							Endif
						Endif
					Endif
				Endif
				cCCFUNC :=  c1DesCusto + " / " + c1DesFuncao

				if  !Empty(SRA->RA_NOMECMP)
					cNomeFunc:=""
					nLinhasMemo := MLCOUNT(SRA->RA_NOMECMP,40) 	// quanto o nome atingir 40 caracter ele quebra e joga pra baixo
					For LinhaCorrente := 1 To nLinhasMemo
						cTexte := MemoLine(SRA->RA_NOMECMP,40,LinhaCorrente)
						oPrint:Say(lin+340,90,cTexte,oFont12) // Imprime Atestado.
						Somalin(40,nCCouDep) //Pula linha
					Next LinhaCorrente
				Else
					cNomeFunc := SRA->RA_NOME
				Endif
				cRG     := SRA->RA_RG
				cRE     := SRA->RA_MAT
				cTPdef  := SRA->RA_TPDEFFI
				nIdade  := Alltrim(STR(fCalcIdade(SRA->RA_NASC)))
			EndIf

			lin += 210

			//oPrint:Box(lin,50,lin+300,2300)
			oPrint:Line(lin,55,lin,2295)

			oPrint:Line(lin+5,50,lin,55)
			oPrint:Line(lin,2295,lin+5,2300)

			If lPagIn
				oPrint:Line(lin+350,55,lin+350,2295)//Linha Horizontal Baixo
				oPrint:Line(lin+5,50,lin+345,50) //Linha Vertical Direita
				oPrint:Line(lin+5,2300,lin+345,2300) //Linha Vertical Esquerda
				oPrint:Line(lin+345,50,lin+350,55) //Borda Esquerda Baixo
				oPrint:Line(lin+350,2295,lin+345,2300) //Borda Direita Baixo
			Else
				oPrint:Line(lin+5,50,lin+245,50) //Linha Vertical Direita
				oPrint:Line(lin+5,2300,lin+245,2300) //Linha Vertical Esquerda
				oPrint:Line(lin+245,50,lin+250,55) //Borda Esquerda Baixo
				oPrint:Line(lin+250,2295,lin+245,2300) //Borda Direita Baixo
			Endif

			oPrint:Line(lin,1300,lin+150,1300)
			oPrint:Line(lin,1800,lin+150,1800)
			oPrint:Say(lin+10,70,STR0101,oFont10) //"ATESTO QUE O EMPREGADO SR.(A):"
			If !Empty(cNomeFunc)
				oPrint:Say(lin+50,90,cNomeFunc,oFont12)
			EndIf

			If nPorDef == 1
				oPrint:Say(lin+100,70,STR0126,oFont10) //"Portador de Deficiência:"

				If !lDefisTM0 .And. SRA->RA_TPDEFFI <> "0"
					oPrint:Say(lin+101,500,STR0010,oFont10x)
				ElseIf lTmpDFis
					oPrint:Say(lin+101,500,STR0010,oFont10x)
				Else
					oPrint:Say(lin+101,500,STR0009,oFont10x)  //Nao
				Endif
			EndIf

			oPrint:Say(lin+10,1320,STR0102,oFont10) //"RG"
			oPrint:Say(lin+10,1390,cRG,oFont12)
			oPrint:Say(lin+10,1820,STR0103,oFont10) //"IDADE"
			oPrint:Say(lin+10,1960,nIdade,oFont12)

			oPrint:Line(lin+60,1300,lin+60,2300)

			oPrint:Say(lin+80,1320,STR0105,oFont10) //"RE"
			oPrint:Say(lin+80,1390,cRE,oFont12)
			oPrint:Say(lin+80,1820,"NIT:",oFont10) //"NIT"
			If !Empty(SRA->RA_PIS)
				oPrint:Say(lin+80,1890,Transform(SRA->RA_PIS,"@R 999.99999.99-9"),oFont12)
			Endif

			lin += 150
			oPrint:Line(lin,50,lin,2300)

			If nAtivid == 2 .and. !Empty(SRJ->RJ_CARGO)
				If nCCouDep == 1 //Caso seja centro de custo.
					oPrint:Say(lin+10,70,STR0179,oFont10) //"CENTRO DE CUSTO / CARGO"
				Else //Caso seja Departamento
					oPrint:Say(lin+10,70,STR0239,oFont10) //"DEPARTAMENTO / CARGO"
				Endif
			Else
				If nCCouDep == 1 //Caso seja centro de custo.
					oPrint:Say(lin+10,70,STR0104,oFont10) //"CENTRO DE CUSTO / FUNÇÃO"
				Else //Caso seja Departamento
					oPrint:Say(lin+10,70,STR0240,oFont10) //"DEPARTAMENTO / FUNÇÃO"
				Endif
			Endif
			oPrint:Say(lin+50,90,cCCFUNC,oFont12)
			lin += 100
			oPrint:Line(lin,55,lin,2295)
		Endif

	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDTR465   ºAutor  ³Microsiga           º Data ³  09/20/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime cabeçalho com logomarca                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDTR465LOG

	If nMdRel == 1
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	ElseIf nMdRel == 2
		oPrint:sayBitMap(lin+30,40,NGLocLogo(),580,160) // 590x190 ou 580x160
	ElseIf nMdRel == 3
		oPrint:sayBitMap(lin+30,230,NGLocLogo(),585,200)
	Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³f465RESTRIºAutor  ³Roger Rodrigues     º Data ³  05/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna texto com todas restricoes do funcionario           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MDTR465                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function f465RESTRI(cNumFic, dDataProg, nPar17)
	Local aArea		:= GetArea()
	Local cRestri	:= ""

	dbSelectArea("TMF")
	dbSetOrder(1)
	dbSeek(xFilial("TMF")+cNumFic)
	While !eof () .and. xFilial("TMF")+cNumFic == TMF->(TMF_FILIAL+TMF_NUMFIC)
		//Verifica se esta nas datas
		If TMF->TMF_DTINIC > dDataProg .or. (!Empty(TMF->TMF_DTFIM) .and. TMF->TMF_DTFIM < dDataProg)
			dbSelectArea("TMF")
			dbSkip()
			Loop
		Endif
		dbSelectArea("TME")
		dbSetOrder(1)
		If dbSeek(xFilial("TME")+TMF->TMF_RESTRI)
			If nPar17 == 2
				cRestri += Capital(AllTrim(TME->TME_NOMRES))+"; "
			Else
				cRestri += Capital(AllTrim(TME->TME_NOMRES))+ chr(13) + chr(10)
			EndIf
		Endif
		dbSelectArea("TMF")
		dbSkip()
	End

	RestArea(aArea)
Return AllTrim(cRestri)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³Microsiga           º Data ³  09/20/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Controle de Pagina                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function NGNRPAGASO(nImpNR7)
	Local nCont,yy
	Local nPagTot := 1
	Local nPag := 1
	Local nLinAt := 27
	Local nControl
	Local nLine
	Local nLCorrente, i
	Local cNomeFunc:=""
	Local aRet
	If nMdRel == 1

		If lSigaMdtps

			nControl := 18

			aRiscos := RiscoASO()

			If !Empty(Len(aRiscos))
				nLinRis := If(Len(aRiscos)%2 == 0,(Len(aRiscos)/2),(Int(Len(aRiscos)/2)) + 1)
				For nCont := 1 To nLinRis
					If nControl > (liFim - 3)
						nPag++
						nControl := 18
					EndIf
					nControl++
				Next nCont
			Else
				nControl += MLCOUNT(STR0111,75)
			Endif

			nLine := nControl

			aEXAMES := {}

			If ExistBlock( "MDTR4654" )
				aRet := ExecBlock( "MDTR4654" , .F. , .F. , { nLine , nPag , nControl } )
				//			msgalert(xFilial('TM5')+TMY->TMY_NUMFIC)
				If Type( "aRet" ) == "A" .And. Len( aRet ) >= 3
					nLine := aRet[ 1 ]
					nPag := aRet[ 2 ]
					nControl := aRet[ 3 ]
				EndIf
			Else

				DbSelectArea("TM5")
				dbSetOrder(01)  //TM5_FILIAL+TM5_NUMASO+TM5_CC
				dbSeek(xFilial('TM5')+TMY->TMY_NUMFIC)

				//			msgalert(xFilial('TM5')+TMY->TMY_NUMFIC)

				While !Eof()

					cChavtm5 := TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTRESU)+TM5->TM5_EXAME

					//				If !Empty(TM5->TM5_DTRESU)
					If nImpNR7 == 1
						If aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
						Endif
					Elseif Alltrim(TM5->TM5_EXAME) != "NR7"
						If aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
						Endif
					Endif
					//				Endif

					dbSelectArea("TON")
					dbskip()
				End

				If cRelExam == "2"

					//				msgalert("estou aqui")

					DbSelectArea("TKB")
					dbSetOrder(01)
					dbSeek(xFilial('TKB')+TMY->TMY_NUMFIC)

					While !Eof()                                   .AND.;
					TKB->TKB_FILIAL == xFIlial("TKB")        .AND.;
					TMY->TMY_NUMASO == TKB->TKB_NUMASO

						cChavtm5 := TKB->TKB_EXAME
						//					MSGALERT("0I 11")
						If IF(nImpNR7 == 1,.t.,Alltrim(TKB->TKB_EXAME) != "NR7" ) .and.;
						aScan(aExames,{|x| x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{,,TKB->TKB_EXAME,,})
						Endif

						dbSelectArea("TKB")
						dbskip()
					Enddo

				Endif

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					If Len(aTmpExa) > 0
						nControl := nLine + 1
					Endif
					For yy := 1 to Len(aTmpExa)
						nLMemo := MLCOUNT(aTmpExa[yy,3],60)
						For nLCorrente := 1 to nLMemo
							If nControl > (liFim - 3)
								nPag++
								nControl := 18
							EndIf
							nControl++
						Next LCorrente
					Next yy
				Else
					If Len(aEXAMES) > 0
						nControl := nLine + 1
						For nCont := 1 To Len(aEXAMES)
							If nControl > (liFim - 3)
								nPag++
								nControl := 18
							EndIf
							nControl++
						Next nCont
					EndIf
				Endif
			EndIf
			/**/

			/* Verifica tamanho de Coordenador PCMSO */
			nLine := nControl
			nControl := 3

			If (nLine + nControl) > (liFim - 3)
				nPag++
				nLine := 18 + (nControl - (52 - nLine))
			Else
				nLine += nControl
			EndIf
			/**/

			/* Verifica tamanho de Realizacao */
			nControl := 11

			If (nLine + nControl) > (liFim - 3)
				nPag++
				nLine := 18 + (nControl - 1)
			Else
				nLine += nControl
			EndIf
			/**/

			/*PROCEDIMENTO*/
			LinhasAso := MLCOUNT(TMY->TMY_DESCRI,63)
			For nCont := 1 to LinhasAso
				If !Empty((MemoLine(TMY->TMY_DESCRI,63,nCont)))
					If nLine > (liFim - 3)
						nPag++
						nLine := 18
					EndIf
					nLine++
				Else
					Exit
				Endif
			Next nCont
			/**/

			/*RESTRICOES*/
			If !Empty(cObsRestri)

				lImpRest := .T.

				LinhasRes := MLCOUNT(cObsRestri,93)

				For nCont := 1 To LinhasRes
					If nLine > (liFim - 3)
						nPag++
						nLine := 18
					EndIf
					nLine++
				Next nCont

			Endif
			/**/

			/*OBSERVACAO*/
			If !Empty(cTERMO) .OR. !Empty(cObsAd)

				lImpObs := .T.

				Dbselectarea("TMZ")
				Dbsetorder(01)
				Dbseek(xFilial("TMZ")+cTERMO)

				cObs := AllTrim(TMZ->TMZ_DESCRI)

				If !Empty(cObs) .AND. !Empty(cObsAd)
					cObs += CHR(13)+CHR(10) + CHR(13)+CHR(10) + cObsAd
				Elseif !Empty(cObsAd)
					cObs := cObsAd
				Endif

				LinhasMemoObs := MLCOUNT(cObs,110)

				For nCont := 1 To LinhasMemoObs
					If nLine > (liFim - 3)
						nPag++
						nLine := 18
					EndIf
					nLine++
				Next nCont

			Endif
			/**/

		Else

			nControl := 18

			aRiscos := RiscoASO()

			If !Empty(Len(aRiscos))
				nLinRis := If(Len(aRiscos)%2 == 0,(Len(aRiscos)/2),(Int(Len(aRiscos)/2)) + 1)
				For nCont := 1 To nLinRis
					If nControl > (liFim - 3)
						nPag++
						nControl := 18
					EndIf
					nControl++
				Next nCont
			Else
				nControl += MLCOUNT(STR0111,75)
			Endif

			nLine := nControl

			aEXAMES := {}
			If ExistBlock( "MDTR4654" )
				aRet := ExecBlock( "MDTR4654" , .F. , .F. , { nLine , nPag , nControl } )
				If Type( "aRet" ) == "A" .And. Len( aRet ) >= 3
					nLine := aRet[ 1 ]
					nPag := aRet[ 2 ]
					nControl := aRet[ 3 ]
				EndIf
			Else

				DbSelectArea("TM5")
				dbSetOrder(01)
				dbSeek(xFilial('TM5')+TMY->TMY_NUMFIC)

				While !Eof() .AND. TM5->TM5_FILIAL == xFIlial("TM5") .and. TM5->TM5_NUMFIC == TMY->TMY_NUMFIC .AND.TM5->TM5_DTPROG >= MV_PAR03

					cChavtm5 := TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTRESU)+TM5->TM5_EXAME

					//				If iif(nImpNR7 == 1,.t.,Alltrim(TM5->TM5_EXAME) != "NR7" ) .and.;
					//				aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
					// 				msgalert(TM5->TM5_NUMFIC,TM5->TM5_EXAME)

					aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
					//				Endif

					dbSelectArea("TM5")
					dbskip()
				Enddo

				If cRelExam == "2"

					DbSelectArea("TKB")
					dbSetOrder(01)
					dbSeek(xFilial('TKB')+TMY->TMY_NUMASO)

					While !Eof()                                   .AND.;
					TKB->TKB_FILIAL == xFIlial("TKB")        .AND.;
					TMY->TMY_NUMASO == TKB->TKB_NUMASO

						cChavtm5 := TKB->TKB_EXAME

						//					MSGALERT("0I 2")
						If IF(nImpNR7 == 1,.t.,Alltrim(TKB->TKB_EXAME) != "NR7" ) .and.;
						aScan(aExames,{|x| x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{,,TKB->TKB_EXAME,,})
						Endif

						dbSelectArea("TKB")
						dbskip()
					Enddo

				Endif

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					If Len(aTmpExa) > 0
						nControl := nLine + 1
					Endif
					For yy := 1 to Len(aTmpExa)
						nLMemo := MLCOUNT(aTmpExa[yy,3],60)
						For nLCorrente := 1 to nLMemo
							If nControl > (liFim - 3)
								nPag++
								nControl := 18
							EndIf
							nControl++
						Next LCorrente
					Next yy
				Else
					If Len(aEXAMES) > 0
						nControl := nLine + 1
						For nCont := 1 To Len(aEXAMES)
							If nControl > (liFim - 3)
								nPag++
								nControl := 18
							EndIf
							nControl++
						Next nCont
					EndIf
				Endif
			EndIf
			/**/

			/* Verifica tamanho de Coordenador PCMSO */
			nLine := nControl
			nControl := 3

			If (nLine + nControl) > (liFim - 3)
				nPag++
				nLine := 18 + (nControl - (52 - nLine))
			Else
				nLine += nControl
			EndIf
			/**/

			/* Verifica tamanho de Realizacao */
			nControl := 11

			If (nLine + nControl) > (liFim - 3)
				nPag++
				nLine := 18 + (nControl - 1)
			Else
				nLine += nControl
			EndIf
			/**/

			/*PROCEDIMENTO*/
			LinhasAso := MLCOUNT(TMY->TMY_DESCRI,63)
			For nCont := 1 to LinhasAso
				If !Empty((MemoLine(TMY->TMY_DESCRI,63,nCont)))
					If nLine > (liFim - 3)
						nPag++
						nLine := 18
					EndIf
					nLine++
				Else
					Exit
				Endif
			Next nCont
			/**/

			/*RESTRICOES*/
			If !Empty(cObsRestri)

				lImpRest := .T.

				LinhasRes := MLCOUNT(cObsRestri,70)

				For nCont := 1 To LinhasRes
					If nLine > (liFim - 3)
						nPag++
						nLine := 18
					EndIf
					nLine++
				Next nCont

			Endif
			/**/

			/*OBSERVACAO*/
			If !Empty(cTERMO) .OR. !Empty(cObsAd)

				lImpObs := .T.

				Dbselectarea("TMZ")
				Dbsetorder(01)
				Dbseek(xFilial("TMZ")+cTERMO)

				cObs := AllTrim(TMZ->TMZ_DESCRI)

				If !Empty(cObs) .AND. !Empty(cObsAd)
					cObs += CHR(13)+CHR(10) + CHR(13)+CHR(10) + cObsAd
				Elseif !Empty(cObsAd)
					cObs := cObsAd
				Endif

				LinhasMemoObs := MLCOUNT(cObs,110)

				For nCont := 1 To LinhasMemoObs
					If nLine > (liFim - 3)
						nPag++
						nLine := 18
					EndIf
					nLine++
				Next nCont

			Endif
			/**/
		Endif

	ElseIf nMdRel == 2

		If lSigaMdtps

			nControl := 1000

			aRiscos := RiscoASO()

			If !Empty(Len(aRiscos))
				nLinRis := (If(Len(aRiscos)%2 == 0,(Len(aRiscos)/2),(Int(Len(aRiscos)/2) + 1)))
				For nCont := 1 To nLinRis
					If nControl > 2820
						nPag++
						nControl := 1000
					EndIf
					nControl += 60
				Next nCont
			Else
				nControl += 120
			Endif

			nLine := nControl

			/*EXAMES*/
			If ExistBlock( "MDTR4654" )
				aRet := ExecBlock( "MDTR4654" , .F. , .F. , { nLine , nPag , nControl } )
				If Type( "aRet" ) == "A" .And. Len( aRet ) >= 3
					nLine := aRet[ 1 ]
					nPag := aRet[ 2 ]
					nControl := aRet[ 3 ]
				EndIf
			Else
				DbSelectArea("TM5")
				dbSetOrder(18)  //TM5_FILIAL+TM5_NUMASO+TM5_CC
				dbSeek(xFilial('TM5')+TMY->TMY_NUMASO+TMY->(TMY_CLIENT+TMY_LOJA))

				//			MSGALERT("0I 3")
				While !Eof()                                   .AND.;
				TM5->TM5_FILIAL == xFIlial('TM5')        .AND.;
				TMY->TMY_NUMASO == TM5->TM5_NUMASO       .AND.;
				TMY->(TMY_CLIENT+TMY_LOJA) == SubStr(TM5->TM5_CC,1,nSizeTD)

					cChavtm5 := TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTRESU)+TM5->TM5_EXAME

					If iif(nImpNR7 == 1,.t.,Alltrim(TM5->TM5_EXAME) != "NR7" ) .and. ;
					aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
						aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
					Endif

					//				IF(nImpNR7 == 1,.t.,Alltrim(TM5->TM5_EXAME) != "NR7" ) .and.;
					//					aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
					//					aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
					//				Endif

					dbSelectArea("TM5")
					dbskip()

				Enddo

				If cRelExam == "2"

					DbSelectArea("TKB")
					dbSetOrder(01)
					dbSeek(xFilial('TKB')+TMY->TMY_NUMASO)

					While lContinua                          .AND.;
					!Eof()                             .AND.;
					TKB->TKB_FILIAL == xFIlial('TKB')  .AND.;
					TMY->TMY_NUMASO == TKB->TKB_NUMASO

						cChavtm5 := TKB->TKB_EXAME

						//					MSGALERT("0I 4")
						If IF(nImpNR7 == 1,.t.,Alltrim(TKB->TKB_EXAME) != "NR7" ) .and.;
						aScan(aExames,{|x| x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{,,TKB->TKB_EXAME,,})
						Endif

						dbSelectArea("TKB")
						dbskip()

					Enddo

				Endif

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					For yy := 1 to Len(aTmpExa)
						nLMemo := MLCOUNT(aTmpExa[yy,3],70)
						For nLCorrente := 1 to nLMemo
							If nControl > 2820
								nPag++
								nControl := 1000
							EndIf
							nControl += 60
						Next LCorrente
					Next yy
				Else
					If Len(aEXAMES) > 0
						For nCont := 1 To Len(aEXAMES)
							If nControl > 2820
								nPag++
								nControl := 1000
							EndIf
							nControl += 60
						Next nCont
					EndIf
				Endif
			EndIf
			/**/

			/* Verifica tamanho de Coordenador PCMSO */
			nLine := nControl
			nControl := 180

			If (nLine + nControl) > 2820
				nPag++
				nLine := 1000 + (nControl - (2820 - nLine))
			Else
				nLine += nControl
			EndIf
			/**/

			/* Verifica tamanho de Realizacao */
			nControl := 710

			If (nLine + nControl) > 2820
				nPag++
				nLine := 1000 + (nControl - (2820 - nLine))
			Else
				nLine += nControl
			EndIf
			/**/

			/*PROCEDIMENTO*/
			LinhasAso := MLCOUNT(TMY->TMY_DESCRI,63)
			For nCont := 1 to LinhasAso
				If !Empty((MemoLine(TMY->TMY_DESCRI,63,nCont)))
					If nLine > 2820
						nPag++
						nLine := 1000
					EndIf
					nLine += 60
				Else
					Exit
				Endif
			Next nCont
			/**/

			/*RESTRICOES*/
			If !Empty(cObsRestri)

				lImpRest := .T.

				LinhasRes := MLCOUNT(cObsRestri,90)
				nLine += 60
				If nLine > 2820
					nPag++
					nLine := 1000
				EndIf
				For nCont := 1 To LinhasRes
					If nLine > 2820
						nPag++
						nLine := 1000
					EndIf
					nLine += 60
				Next nCont

			Endif
			/**/

			/*OBSERVACAO*/
			If !Empty(cTERMO) .OR. !Empty(cObsAd)

				lImpObs := .T.

				Dbselectarea("TMZ")
				Dbsetorder(01)
				Dbseek(xFilial("TMZ")+cTERMO)

				cObs := AllTrim(TMZ->TMZ_DESCRI)

				If !Empty(cObs) .AND. !Empty(cObsAd)
					cObs += CHR(13)+CHR(10) + CHR(13)+CHR(10) + cObsAd
				Elseif !Empty(cObsAd)
					cObs := cObsAd
				Endif

				LinhasMemoObs := MLCOUNT(cObs,110)
				nLine += 60
				If nLine > 2820
					nPag++
					nLine := 1000
				EndIf
				For nCont := 1 To LinhasMemoObs
					If nLine > 2820
						nPag++
						nLine := 1000
					EndIf
					nLine += 60
				Next nCont

			Endif
			/**/

		Else

			nControl := 1000

			aRiscos := RiscoASO()

			If !Empty(Len(aRiscos))
				nLinRis := (If(Len(aRiscos)%2 == 0,(Len(aRiscos)/2),(Int(Len(aRiscos)/2) + 1)))
				For nCont := 1 To nLinRis
					If nControl > 2820
						nPag++
						nControl := 1000
					EndIf
					nControl += 60
				Next nCont
			Else
				nControl += 120
			Endif

			nLine := nControl


			/*EXAMES*/
			If ExistBlock( "MDTR4654" )
				aRet := ExecBlock( "MDTR4654" , .F. , .F. , { nLine , nPag , nControl } )
				If Type( "aRet" ) == "A" .And. Len( aRet ) >= 3
					nLine := aRet[ 1 ]
					nPag := aRet[ 2 ]
					nControl := aRet[ 3 ]
				EndIf
			Else
				DbSelectArea("TM5")
				dbSetOrder(04)
				dbSeek(xFilial('TM5')+TMY->TMY_NUMASO)

				//			MSGALERT("0I 5")

				While lContinua                          .AND.;
				!Eof()                             .AND.;
				TM5->TM5_FILIAL == xFIlial('TM5')  .AND.;
				TMY->TMY_NUMASO == TM5->TM5_NUMASO

					cChavtm5 := TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTRESU)+TM5->TM5_EXAME

					If iif(nImpNR7 == 1,.t.,Alltrim(TM5->TM5_EXAME) != "NR7" ) .and.;
					aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
						aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
					Endif



					dbSelectArea("TM5")
					dbskip()

				Enddo

				If cRelExam == "2"

					DbSelectArea("TKB")
					dbSetOrder(01)
					dbSeek(xFilial('TKB')+TMY->TMY_NUMASO)

					While lContinua                          .AND.;
					!Eof()                             .AND.;
					TKB->TKB_FILIAL == xFIlial('TKB')  .AND.;
					TMY->TMY_NUMASO == TKB->TKB_NUMASO

						cChavtm5 := TKB->TKB_EXAME
						//					MSGALERT("OI 6")
						If IF(nImpNR7 == 1,.t.,Alltrim(TKB->TKB_EXAME) != "NR7" ) .and.;
						aScan(aExames,{|x| x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{,,TKB->TKB_EXAME,,})
						Endif

						dbSelectArea("TKB")
						dbskip()

					Enddo

				Endif

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					For yy := 1 to Len(aTmpExa)
						nLMemo := MLCOUNT(aTmpExa[yy,3],70)
						For nLCorrente := 1 to nLMemo
							If nControl > 2820
								nPag++
								nControl := 1000
							EndIf
							nControl += 60
						Next LCorrente
					Next yy
				Else
					If Len(aEXAMES) > 0
						For nCont := 1 To Len(aEXAMES)
							If nControl > 2820
								nPag++
								nControl := 1000
							EndIf
							nControl += 60
						Next nCont
					EndIf
				Endif
			EndIf
			/**/

			/* Verifica tamanho de Coordenador PCMSO */
			nLine := nControl
			nControl := 180

			If (nLine + nControl) > 2820
				nPag++
				nLine := 1000 + (nControl - (2820 - nLine))
			Else
				nLine += nControl
			EndIf
			/**/

			/* Verifica tamanho de Realizacao */
			nControl := 710

			If (nLine + nControl) > 2820
				nPag++
				nLine := 1000 + (nControl - (2820 - nLine))
			Else
				nLine += nControl
			EndIf
			/**/

			/*PROCEDIMENTO*/
			LinhasAso := MLCOUNT(TMY->TMY_DESCRI,63)
			For nCont := 1 to LinhasAso
				If !Empty((MemoLine(TMY->TMY_DESCRI,63,nCont)))
					If nLine > 2820
						nPag++
						nLine := 1000
					EndIf
					nLine += 60
				Else
					Exit
				Endif
			Next nCont
			/**/

			/*RESTRICOES*/
			If !Empty(cObsRestri)

				lImpRest := .T.

				LinhasRes := MLCOUNT(cObsRestri,90)
				nLine += 60
				If nLine > 2820
					nPag++
					nLine := 1000
				EndIf
				For nCont := 1 To LinhasRes
					If nLine > 2820
						nPag++
						nLine := 1000
					EndIf
					nLine += 60
				Next nCont

			Endif
			/**/

			/*OBSERVACAO*/
			If !Empty(cTERMO) .OR. !Empty(cObsAd)

				lImpObs := .T. //Imprime Observacao

				Dbselectarea("TMZ")
				Dbsetorder(01)
				Dbseek(xFilial("TMZ")+cTERMO)

				cObs := AllTrim(TMZ->TMZ_DESCRI)

				If !Empty(cObs) .AND. !Empty(cObsAd)
					cObs += CHR(13)+CHR(10) + CHR(13)+CHR(10) + cObsAd
				Elseif !Empty(cObsAd)
					cObs := cObsAd
				Endif

				LinhasMemoObs := MLCOUNT(cObs,110)
				nLine += 60
				If nLine > 2820
					nPag++
					nLine := 1000
				EndIf
				For nCont := 1 To LinhasMemoObs
					If nLine > 2820
						nPag++
						nLine := 1000
					EndIf
					nLine += 60
				Next nCont

			Endif
			/**/
		Endif

	Elseif nMdRel == 3

		If lSigaMdtps

			nControl := 1300

			//Array contendos os riscos impressos no Atestado
			aRiscos := RiscoASO()

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If Len(aRiscos[i]) > 2
						nLMemo := MLCOUNT(aRiscos[i][3],70)
						For nLCorrente := 1 to nLMemo
							If !Empty((MemoLine(aRiscos[i][3],70,nLCorrente)))
								nControl += 55
							Endif
						Next nLCorrente
						If i != Len(aRiscos) .and. Len(aRiscos[i+1]) > 2
							nControl += 15
						EndIf
					EndIf
				Next i
			ElseIf !lPRIN
				nControl += 50
			EndIf

			nControl += 150
			nLine := nControl

			If ExistBlock( "MDTR4654" )
				aRet := ExecBlock( "MDTR4654" , .F. , .F. , { nLine , nPag , nControl } )
				If Type( "aRet" ) == "A" .And. Len( aRet ) >= 3
					nLine := aRet[ 1 ]
					nPag := aRet[ 2 ]
					nControl := aRet[ 3 ]
				EndIf
			Else
				DbSelectArea("TM5")
				dbSetOrder(18)  //TM5_FILIAL+TM5_NUMASO+TM5_CC
				dbSeek(xFilial('TM5')+TMY->TMY_NUMASO+TMY->(TMY_CLIENT+TMY_LOJA))

				While !Eof()                                   .AND.;
				TM5->TM5_FILIAL == xFIlial('TM5')        .AND.;
				TMY->TMY_NUMASO == TM5->TM5_NUMASO       .AND.;
				TMY->(TMY_CLIENT+TMY_LOJA) == SubStr(TM5->TM5_CC,1,nSizeTD)

					cChavtm5 := TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTRESU)+TM5->TM5_EXAME

					//				MSGALERT("OI 7")
					IF iif(nImpNR7 == 1,.t.,Alltrim(TM5->TM5_EXAME) != "NR7" ) .and.;
					aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
						aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
						lPRIN := .t.
					Endif

					dbSelectArea("TM5")
					dbskip()

				End

				If cRelExam == "2"

					DbSelectArea("TKB")
					dbSetOrder(01)
					dbSeek(xFilial('TKB')+TMY->TMY_NUMASO)

					While lContinua                            .AND.;
					!Eof()                                 .AND.;
					TKB->TKB_FILIAL == xFIlial('TKB')  .AND.;
					TMY->TMY_NUMASO == TKB->TKB_NUMASO

						cChavtm5 := TKB->TKB_EXAME
						MSGALER("0I 8")
						If IF(nImpNR7 == 1,.t.,Alltrim(TKB->TKB_EXAME) != "NR7" ) .and.;
						aScan(aExames,{|x| x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{,,TKB->TKB_EXAME,,})
							lPRIN := .t.
						Endif

						dbSelectArea("TKB")
						dbskip()

					End
				Endif

				lPRIN  := .f.
				lPRIN2 := .f.

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					If Len(aTmpExa) > 0
						nControl := nLine
						lPRIN2 := .t.
					Else
						nControl += 70
					Endif
					For yy := 1 to Len(aTmpExa)
						nLMemo := MLCOUNT(aTmpExa[yy,3],70)
						For nLCorrente := 1 to nLMemo
							If nControl + 70 > 2820
								nPag++
								nControl := 950
							EndIf
							nControl += 70
						Next LCorrente
					Next yy
				Else
					If Len(aEXAMES) > 0
						lPRIN2 := .t.
						nControl := nLine + 1
						For nCont := 1 To Len(aEXAMES)
							If nControl + 70 > 2820
								nPag++
								nControl := 1050
							EndIf
							nControl += 70
						Next nCont
						/*Else
						nControl += 70*/
					EndIf
				Endif
			EndIf

			If !lPRIN2 .and. !lPRIN
				cDescri := Alltrim(TMY->TMY_DESCRI)
				If !Empty(cDescri)
					nControl += 80
					nLMemo := MLCOUNT(cDescri,90)
					For nLCorrente := 1 to nLMemo
						If !empty((MemoLine(cDescri,90,nLCorrente)))
							nControl += 50
						Endif
					Next LCorrente
					nControl -= 40
				EndIf
			Else
				cDescri := Alltrim(TMY->TMY_DESCRI)
				If !Empty(cDescri)
					nLMemo := MLCOUNT(cDescri,90)
					For nLCorrente := 1 to nLMemo
						If !empty((MemoLine(cDescri,90,nLCorrente)))
							nControl += 50
						Endif
					Next LCorrente
					nControl -= 40
				EndIf
			Endif

			//PARECER
			nLine := nControl
			If nControl + 270 > 2820
				nPag++
				nControl := 1050
			Endif
			nControl += 270

			/*RESTRICOES*/
			If !Empty(cObsRestri)

				lImpRest := .T.

				LinhasRes := MLCOUNT(cObsRestri,91)

				For nCont := 1 To LinhasRes
					If nControl > 2820
						nPag++
						nControl := 1050
					EndIf
					nControl += 60
				Next nCont
				nLine := nControl
				If nControl + 190 > 2820
					nPag++
					nControl := 1050
				Endif
				nControl += 190

			Endif
			/**/

			/*OBSERVACAO*/
			If !Empty(cTERMO) .OR. !Empty(cObsAd)

				lImpObs := .T.

				Dbselectarea("TMZ")
				Dbsetorder(01)
				Dbseek(xFilial("TMZ")+cTERMO)

				cObs := AllTrim(TMZ->TMZ_DESCRI)

				If !Empty(cObs) .AND. !Empty(cObsAd)
					cObs += CHR(13)+CHR(10) + CHR(13)+CHR(10) + cObsAd
				Elseif !Empty(cObsAd)
					cObs := cObsAd
				Endif

				LinhasMemoObs := MLCOUNT(cObs,110)

				For nCont := 1 To LinhasMemoObs
					If nControl > 2820
						nPag++
						nControl := 1050
					EndIf
					nControl += 60
				Next nCont
			Endif
			/**/

			nControl += 120
			If (nControl + 510) > 2820
				nPag++
			Endif

		Else

			nControl := 1300

			aRiscos := RiscoASO()

			If Len(aRiscos) > 0
				lPRIN := .T.
				For i:=1 To Len(aRiscos)
					If Len(aRiscos[i]) > 2
						nLMemo := MLCOUNT(aRiscos[i][3],70)
						For nLCorrente := 1 to nLMemo
							If !Empty((MemoLine(aRiscos[i][3],70,nLCorrente)))
								nControl += 55
							Endif
						Next nLCorrente
						If i != Len(aRiscos) .and. Len(aRiscos[i+1]) > 2
							nControl += 15
						EndIf
					EndIf
				Next i
			ElseIf !lPRIN
				nControl += 50
			EndIf

			nControl += 150
			nLine := nControl

			If ExistBlock( "MDTR4654" )
				aRet := ExecBlock( "MDTR4654" , .F. , .F. , { nLine , nPag , nControl } )
				If Type( "aRet" ) == "A" .And. Len( aRet ) >= 3
					nLine := aRet[ 1 ]
					nPag := aRet[ 2 ]
					nControl := aRet[ 3 ]
				EndIf
			Else

				DbSelectArea("TM5")
				dbSetOrder(01)
				dbSeek(xFilial('TM5')+TMY->TMY_NUMFIC)

				While !Eof() .AND. TM5->TM5_FILIAL == xFIlial("TM5") .and. TM5->TM5_NUMFIC == TMY->TMY_NUMFIC .AND.TM5->TM5_DTPROG >= MV_PAR03

					cChavtm5 := TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTRESU)+TM5->TM5_EXAME

					//				If iif(nImpNR7 == 1,.t.,Alltrim(TM5->TM5_EXAME) != "NR7" ) .and.;
					//				aScan(aExames,{|x| x[1]+DTOS(x[4])+x[3] == cChavtm5 }) == 0
					// 				msgalert(TM5->TM5_NUMFIC,TM5->TM5_EXAME)

					aadd(aEXAMES,{TM5->TM5_NUMFIC,TM5->TM5_DTPROG,TM5->TM5_EXAME,TM5->TM5_DTRESU,TM5->TM5_HRPROG})
					//				Endif

					dbSelectArea("TM5")
					dbskip()
				Enddo


				If cRelExam == "2"

					DbSelectArea("TKB")
					dbSetOrder(01)
					dbSeek(xFilial('TKB')+TMY->TMY_NUMASO)

					While lContinua                            .AND.;
					!Eof()                                 .AND.;
					TKB->TKB_FILIAL == xFIlial('TKB')  .AND.;
					TMY->TMY_NUMASO == TKB->TKB_NUMASO

						cChavtm5 := TKB->TKB_EXAME
						//					MSGALERT("OI 10")
						If IF(nImpNR7 == 1,.t.,Alltrim(TKB->TKB_EXAME) != "NR7" ) .and.;
						aScan(aExames,{|x| x[3] == cChavtm5 }) == 0
							aadd(aEXAMES,{,,TKB->TKB_EXAME,,})
							lPRIN := .t.
						Endif

						dbSelectArea("TKB")
						dbskip()

					End
				Endif

				lPRIN  := .f.
				lPRIN2 := .f.

				If cGrpExam == "2" //Agrupa os exames por Data
					aTmpExa := fExaAgrupado()
					If Len(aTmpExa) > 0
						nControl := nLine
						lPRIN2 := .t.
					Else
						nControl += 70
					Endif
					For yy := 1 to Len(aTmpExa)
						nLMemo := MLCOUNT(aTmpExa[yy,3],70)
						For nLCorrente := 1 to nLMemo
							If nControl + 70 > 2820
								nPag++
								nControl := 950
							EndIf
							nControl += 70
						Next LCorrente
					Next yy
				Else
					If Len(aEXAMES) > 0
						lPRIN2 := .t.
						nControl := nLine + 1
						For nCont := 1 To Len(aEXAMES)
							If nControl + 70 > 2820
								nPag++
								nControl := 1050
							EndIf
							nControl += 70
						Next nCont
						/*Else
						nControl += 70*/
					EndIf
				Endif
			EndIf
			If !lPRIN2 .and. !lPRIN
				cDescri := Alltrim(TMY->TMY_DESCRI)
				If !Empty(cDescri)
					nControl += 80
					nLMemo := MLCOUNT(cDescri,90)
					For nLCorrente := 1 to nLMemo
						If !empty((MemoLine(cDescri,90,nLCorrente)))
							nControl += 50
						Endif
					Next LCorrente
					nControl -= 40
				EndIf
			Else
				cDescri := Alltrim(TMY->TMY_DESCRI)
				If !Empty(cDescri)
					nLMemo := MLCOUNT(cDescri,90)
					For nLCorrente := 1 to nLMemo
						If !empty((MemoLine(cDescri,90,nLCorrente)))
							nControl += 50
						Endif
					Next LCorrente
					nControl -= 40
				EndIf
			Endif

			nLine := nControl
			If nControl + 270 > 2820
				nPag++
				nControl := 1050
			Endif
			nControl += 270

			/*RESTRICOES*/
			If !Empty(cObsRestri)

				lImpRest := .T.

				LinhasRes := MLCOUNT(cObsRestri,91)
				nControl += 10
				For nCont := 1 To LinhasRes
					If nControl > 2820
						nPag++
						nControl := 1050
					EndIf
					nControl += 60
				Next nCont
				nLine := nControl
				If nControl + 190 > 2820
					nPag++
					nControl := 1050
				Endif
				nControl += 190
			Endif
			/**/

			/*OBSERVACAO*/
			If !Empty(cTERMO) .OR. !Empty(cObsAd)

				lImpObs := .T.

				Dbselectarea("TMZ")
				Dbsetorder(01)
				Dbseek(xFilial("TMZ")+cTERMO)

				cObs := AllTrim(TMZ->TMZ_DESCRI)

				If !Empty(cObs) .AND. !Empty(cObsAd)
					cObs += CHR(13)+CHR(10) + CHR(13)+CHR(10) + cObsAd
				Elseif !Empty(cObsAd)
					cObs := cObsAd
				Endif

				LinhasMemoObs := MLCOUNT(cObs,105)

				For nCont := 1 To LinhasMemoObs
					If nControl > 2820
						nPag++
						nControl := 1050
					EndIf
					nControl += 60
				Next nCont
			Endif
			/**/

			nControl += 120
			If (nControl + 510) > 2820
				nPag++
			Endif
		Endif

	Endif

Return nPag

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MDT465RISºAutor  ³Jackson Machado	  º Data ³  26/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna um array com os riscos ligados ao atestado         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MDT465RIS()
	Private aRet := {}

	dbSelectArea("TMX")
	dbSetOrder(1)
	dbSeek(xFilial("TMX")+TMY->TMY_NUMASO)

	While !eof() .AND. xFilial("TMX") == TMX->TMX_FILIAL .AND. TMX->TMX_NUMASO == TMY->TMY_NUMASO
		dbSelectArea("TN0")
		dbSetOrder(1)
		If dbSeek(xFilial("TN0")+TMX->TMX_NUMRIS)

			If (!Empty(TN0->TN0_DTELIM) .and. TN0->TN0_DTELIM <  dDataBase)
				dbSelectArea("TMX")
				dbSkip()
				Loop
			Endif

			aAdd(aRet,{TN0->TN0_NUMRIS,TN0->TN0_AGENTE})
		Endif
		dbSelectArea("TMX")
		dbSkip()
	End

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fExaAgrupado ºAutor  ³ Denis           º Data ³  05/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Agrupa os exames por data                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MDTR465                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fExaAgrupado()
	Local aTM5    := {}
	Local cExame,dDateResultado,yy,nPos,xx

	For yy := 1 to Len(aEXAMES)

		cExame := ""
		dDateResultado := StoD("")
		//	If !Empty(aEXAMES[yy][2])
		dbSelectArea("TM5")
		dbSetOrder(01)
		dbSeek(xFilial('TM5')+TMY->TMY_NUMFIC)
		cExame := TM5->TM5_EXAME
		dDateResultado := TM5->TM5_DTRESU
		//	Endif
		If cRelExam == "2"
			If Empty(cExame)
				dbSelectArea("TKB")
				dbSetOrder(01)
				dbSeek(xFilial('TKB')+TMY->TMY_NUMASO+aEXAMES[yy][3])
				cExame := TKB->TKB_EXAME
				dDateResultado := StoD("")
			Endif
		Endif
		dbSelectArea("TM4")
		dbSetOrder(1)
		dbSeek( xFilial("TM4") + cExame )
		If !Empty(TM4->TM4_NOMEXA)
			nPos := aScan(aTM5 , {|x| x[1] == dDateResultado })
			If nPos == 0
				aAdd( aTM5 , { dDateResultado , {} , "" } )
				nPos := Len(aTM5)
			EndIf
			aAdd( aTM5[nPos,2] , Alltrim(TM4->TM4_NOMEXA) )
		Endif
	Next yy

	aSort( aTM5,,, { |x,y| x[1] < y[1] } )
	For yy := 1 to Len(aTM5)
		aSort( aTM5[yy,2],,, { |x,y| x < y } )
		For xx := 1 to Len(aTM5[yy,2])
			If xx > 1
				If Len(aTM5[yy,2]) == xx
					aTM5[yy,3] += " e "
				Else
					aTM5[yy,3] += ", "
				Endif
			Endif
			aTM5[yy,3] += aTM5[yy,2,xx]
		Next xx
	Next yy

Return aTM5
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCalcIdadeºAutor  ³ Jackson Machado    º Data ³  23/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula a idade				                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MDTR465                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCalcIdade(dNasc)
	Local nIdade := 0
	nIdade := YEAR(DATE()) - YEAR(dNasc)

	If MONTH(dNasc) > MONTH(DATE())
		nIdade--
	Elseif MONTH(dNasc) == MONTH(DATE())
		If DAY(dNasc) > DAY(DATE())
			nIdade--
		Endif
	Endif

Return nIdade
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMDT465VPDºAutor  ³Guilherme Benkendorfº Data ³  04/12/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida parametro para Portador de deficiencia MDTR465		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MDTR465                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT465VPD()
	Local xResult

	If IsInCallStack("MDTR465")
		If lSigaMdtps
			xResult := MV_PAR22
		Else
			xResult := MV_PAR19
		Endif
	Else
		xResult := MV_PAR14
	EndIf

	If ValType( xResult ) <> "N"
		xResult := 2
	EndIf

Return xResult
Static function GRetIdad(cIdx)
	/**
	* Verifica Idade
	* Recebe data de nascimento e data atual
	* Retorna idade
	* Desenv: - TOTVSBH
	*/
	Local cMesDiaNasc := ''
	Local cMesDiaBase := ''
	Local nIdade := 0
	Local dtNasc:=dDataBase
	Local dtBase := dDataBase
	Local cDataNasc:=""
	//Trata parametros nulos

	cDataNasc := TM0->TM0_DTNASC

	dtNasc:=cDataNasc

	cMesDiaNasc     := STRZERO(MONTH(dtNasc),2)+""+STRZERO(DAY(dtNasc),2)
	cMesDiaBase     := STRZERO(MONTH(dtBase),2)+""+STRZERO(DAY(dtBase),2)
	nIdade          := YEAR(dtBase)-YEAR(dtNasc)

	If ( nIdade > 0 ) .AND. (cMesDiaNasc > cMesDiaBase)
		nIdade--
	EndIf

return(nIdade)



