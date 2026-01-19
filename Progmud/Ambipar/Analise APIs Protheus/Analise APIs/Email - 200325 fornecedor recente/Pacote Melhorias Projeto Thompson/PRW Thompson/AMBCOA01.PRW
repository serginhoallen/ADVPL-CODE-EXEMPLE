#include 'Protheus.ch'
#include 'Rwmake.ch'
#include 'Topconn.ch'
#include 'Colors.ch'
#include 'Font.ch'
#include 'Totvs.ch'
#include 'TBICONN.ch'
#INCLUDE "FILEIO.CH"

#define CRLF Chr(13) + Chr(10)
#DEFINE cEOL CHR(13)+CHR(10)

#Define REGRA_GERAL        "G"
#Define ABASTECIMENTO      "A"
#Define BOLETO_BANCARIO     1
#Define PAG_BOLETO         "B"
#Define PAG_DEPOSITO       "D"

/*AMBCOA01
Rotina Classifica notas fiscal gravando no sf1/sd1 

Autor 		Roberto Velasco      
Data 		10/01/2022
@obs		AtualizaÁ„o 2024.09.24. Eurai Rapelli - #118773 - Mensagem de erro Indevida Monitor XML Chamado origem 118692
*/
User Function AMBCOA01(aEmp)
	Local nOpca				:= 0
	Local aSays				:= {}
	Local aButtons			:= {}
	local cCadastro  		:= "ClassificaÁ„o NFe Retorno"
	Local lJob := IIF(Select("SX6") == 0,.T.,.F.)

	Private cUSERnam    	:= ""
	Private nRecnoSm0   	:= 0

	Default aEmp := {"00","01010"}

	//≥Prepara o ambiente para ser executado via job ou via menu
	If lJob

		//		PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" FUNNAME "MATA103" TABLES "SD1","SF1","SB6","ZNF","ZNI","SA2","SA1"
		//PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" MODULO "COM" FUNNAME "MATA103"
		U_FSCONFEMP(aEmp[1],aEmp[2])

		ConOut("")
		ConOut("------------------------------------------------------------------------------------------")
		ConOut("  INICIANDO AGENDAMENTO OCPFAT001 - Classificando NFe Retorno "+DTOC(dDataBase)+" "+Time() )
		ConOut("-------------------------------------------------------------------------------------------")
		ConOut("")

		cUSERnam    	:= AllTrim(UsrRetname("000000"))

		ProcNFe(lJob)

		ConOut("")
		ConOut("------------------------------------------------------------------------------------")
		ConOut("  FIM AGENDAMENTO OCPFAT001 - Classificando NFe Retorno "+DTOC(dDataBase)+" "+Time() )
		ConOut("------------------------------------------------------------------------------------")
		ConOut("")
		//RESET ENVIRONMENT
		RpcClearEnv()
	Else
		//≥ Monta tela principal da rotina
		Aadd(aSays,OemToAnsi("Este programa tem como objetivo a ClassificaÁ„o NFe Retorno ") )
		Aadd(aSays,OemToAnsi("dos xml.s importado pelo monitor") )
		Aadd(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
		Aadd(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
		FormBatch( cCadastro, aSays, aButtons )
		If nOpca == 1
			cUSERnam    	:= AllTrim(UsrRetname(__CUSERID))
			MsAguarde({|| ProcNFe(lJob)},"Processando...")
			MsgInfo("Finalizada ClassificaÁ„o NFe Retorno")
		Endif
	Endif

Return( Nil )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±≥FunÁ„o    ProcNFe      ≥ Autor ≥Roberto Velasco      ≥ Data ≥10/01/2022≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina Classifica notas fiscal gravando no sf1/sd1         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ Motivo da Alteracao                             ≥±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ProcNFe(lJob)
	Local nk := 0
	Local cError	:= ""
	Local cWarning	:= ""
	Local cTpRegra  := REGRA_GERAL
	Local lAbre_Chamado := .T.

	Local aForCad		  := {}
	Local nPosFor		  := 0
	//Local nMV_PAR15       := 0
	Local cUser_Inc := ""
	Local lIntegra_Thompson := SuperGetMv("AM_IFISTHO",.F.,.F.) //Par‚metro que indica se, para a filial, haver· integraÁ„o das informaÁıes fiscais com o Thompson

	Private cFilNFe       := ""  //SubStr(cNumEmp,3,2)
	Private cEmpNFe       := ""  //SubStr(cNumEmp,1,2)
	Private nPrunitZni    := 0
	Private lMsErroAuto   := .F.
	Private cProdut       := ""
	Private cOrigem       := ""
	Private nQtdaDistr    := 0
	Private cClifor       := ""
	Private cLojafor      := ""
	Private cBlqFor       := ""
	Private cDoc          := ""
	Private cSerie        := ""
	Private cChaveNfe     := ""
	Private dDtemis       := ctod("  /  /  ")

	Private czNIItem      := ""
	Private cZNFXML       := ''
	Private ca2xlocal     := ""
	Private aMensag       := {}
	private nvlrdif:=      1
	PRIVATE NVLEAUX
	Private lGeraDoc	  := .T.
	private lRet          :=  .F.
	private lSemItens     :=  .F.
	Private cTES          := ""
	Private cflag56906    := ""
	Private nItem         := 0
	private aCabec	      := {}
	private aLinha	      := {}
	Private aItens	      := {}
	private cQuery	      := ""
	private nRegs
	Private cClvl         := ""
	Private	cCond         := ''
	Private	cNatur        := ''
	Private cCFOP         := ''
	Private cNCM          := ""
	Private cCRPISC       := ""
	Private cDuplic       := ""
	Private	cESTOQU       :=  "N"
	Private cCodprod      :=  ""
	Private cChamado      :=  ""
	Private cTime         :=  ""
	Private lContinua     :=  .T.
	Private cB1MSBLQL     :=  ''
	Private	cRetPlacas    := ''
	Private cCodEmp       :=  Substring(cNumEmp,3,2)
	Private cConta        := ""
	Private cCusto        := ""
	Private cItemCta      := ""
	Private cPerg		  := PadR("AMBCOA01", 10)
	Private cCfopRem      := GetMV("AM_CFREMES",.F.,"5554|5555|5902|5908|5909|5910|5915|5916|5920|5949") //5929(Cupom),5667(Outra unidade da feredaÁ„o) 6656(Comum)
	Private cIdAdm 		  := ""
	Private lMSHelpAuto     := .T.
	Private lFinanceiro     := .F.
	Private _cChamado	:= ""
	Private cCodPrdZZI	:= ""
	Private cDocPre		:= ""
	Private cTipo_Pagamento := ""

	AjustaSX1(cPerg)

	If lJob
		Pergunte(cPerg, .F.)
		mv_par01 := dDataBase
		mv_par02 := dDataBase
		mv_par03 := CriaVar('F1_CHVNFE',.F.)
		mv_par04 := Replicate('Z',TamSX3('F1_CHVNFE')[1])
		mv_par05 := CriaVar('F1_FORNECE',.F.)
		mv_par06 := CriaVar('F1_LOJA',.F.)
		mv_par07 := Replicate('Z',TamSX3('F1_FORNECE')[1])
		mv_par08 := Replicate('Z',TamSX3('F1_LOJA')[1])
		mv_par09 := CriaVar('F1_DOC',.F.)
		mv_par10 := CriaVar('F1_SERIE',.F.)
		mv_par11 := Replicate('Z',TamSX3('F1_DOC')[1])
		mv_par12 := Replicate('Z',TamSX3('F1_SERIE')[1])
		mv_par13 := CriaVar('A1_CGC',.F.)
		mv_par14 := Replicate('Z',TamSX3('A1_CGC')[1])
	Else
		Pergunte(cPerg, .T.)
	EndIf

	cFilNFe :=  Alltrim(SM0->M0_CODFIL)
	cEmpNFe :=  Alltrim(SM0->M0_CODIGO)

	//nMV_PAR15 := MV_PAR15

	//ValidaÁ„o apenas considerada se execuÁ„o manual do programa
	//Inserido por Joaquim Novaes - 07/11/2024
	If !lJob
		ProcNFSF1(@aMensag)
	EndIf

	QRYSF1(lJob)

	QSF1->(DbSelectArea("QSF1"))
	QSF1->(DbGoTop())
	QSF1->(ProcRegua(RecCount()))

	While (QSF1->(!Eof()))
		aMensag			:= {}
		nPosFor			:= 0
		cClifor        	:= QSF1->A2_COD
		cLojafor       	:= QSF1->A2_LOJA
		cBlqFor			:= allTrim(QSF1->A2_MSBLQL)
		cDocPre 		:= QSF1->F1_DOC
		cUser_Inc       := QSF1->USER_INC

		If lIntegra_Thompson
			lAbre_Chamado := .T. //Indica que dever· abrir chamado no Thompson
		Else
			lAbre_Chamado := .F. //Indica que dever· abrir chamado no Thompson para a filial
		EndIf

		//If !Empty(QSF1->F1_ZZTPPGT)
		cTipo_Pagamento := IIF(QSF1->F1_ZZTPPGT == "B",PAG_BOLETO,PAG_DEPOSITO)
		//Else
		//	cTipo_Pagamento := IIf(nMV_PAR15 == BOLETO_BANCARIO,PAG_BOLETO,PAG_DEPOSITO)
		//EndIf

		// Valida se o fornecedor foi cadastrado neste processo:
		if empty(cClifor)
			nPosFor := aScan(aForCad, {|aFor| aFor[01] == QSF1->ZNF_CNPJ})
			if nPosFor > 0
				cClifor		:= aForCad[nPosFor][02]
				cLojafor	:= aForCad[nPosFor][03]
			endIf
		endIf

		If QSF1->TEM_XML = 'NAO'
			CONOUT("XML n„o armazenado "  + QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC)
			Aadd(aMensag  , {"", "XML n„o armazenado"})
			lGeraDoc     := .F.
			cChaveNfe      := QSF1->ZNF_CHAVE
			dDtemis        := Stod(QSF1->ZNF_DTEMIS)
			lSemItens		:= .T.
			GrvLog()
			QSF1->(Dbskip())
			loop
		Endif

		If Empty(QSF1->ZNF_CHAVE)
			CONOUT("Chave NF-e no  Monitor em Branco "  + QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC)
			Aadd(aMensag  , {"", "Chave NF-e no  Monitor em Branco"})
			lGeraDoc     := .F.
			cChaveNfe      := QSF1->ZNF_CHAVE
			dDtemis        := Stod(QSF1->ZNF_DTEMIS)
			GrvLog()
			QSF1->(Dbskip())
			loop
		Endif

		ZNI->(dbSelectArea("ZNI"))
		ZNI->(dbSetOrder(1))
		If !(ZNI->( dbSeek( cFilNFe + QSF1->ZNF_CHAVE) ))
			CONOUT("Chave NF-e em branco  "  + QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC)
			Aadd(aMensag  , {"", "N„o localizou chave correspondente nos itens do monitor"})
			lGeraDoc     := .F.
			cChaveNfe      := QSF1->ZNF_CHAVE
			dDtemis        := Stod(QSF1->ZNF_DTEMIS)
			GrvLog()
			QSF1->(Dbskip())
			loop
		Endif

		If Empty(cClifor)
			// Elizabete - Logithink - 13/10/22
			aRetSA2 := U_AMBCOA05(QSF1->REGZNF, QSF1->ZNF_CHAVE)
			If !aRetSA2[1]
				CONOUT( aRetSA2[2] + " Doc:"+ QSF1->F1_DOC )
				Aadd(aMensag  , {"", aRetSA2[2] + " Doc:"+ QSF1->F1_DOC})
				lGeraDoc   := .F.
				cChaveNfe  := QSF1->ZNF_CHAVE
				dDtemis    := Stod(QSF1->ZNF_DTEMIS)
				GrvLog()
				QSF1->(Dbskip())
				loop
			else
				cClifor		:= padR(aRetSA2[3], TamSX3("A2_COD")[1])
				cLojafor	:= padR(aRetSA2[4], TamSX3("A2_LOJA")[1])
				cBlqFor		:= ""

				aAdd(aForCad, {aRetSA2[5], aRetSA2[3], aRetSA2[4]})
			EndIf
		Endif

		If cBlqFor == "1"
			CONOUT("Codigo fornecedor Bloqueado para uso"  + QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC)
			Aadd(aMensag  , {"", "Codigo fornecedor Bloqueado para uso "+ QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC})
			lGeraDoc		:= .F.
			cChaveNfe		:= QSF1->ZNF_CHAVE
			dDtemis			:= Stod(QSF1->ZNF_DTEMIS)
			GrvLog()
			QSF1->(Dbskip())
			loop
		Endif

		iF  !empty(QSF1->F1_FORNECE+QSF1->F1_LOJA)
			If cClifor+cLojafor   <>   QSF1->F1_FORNECE+QSF1->F1_LOJA
				CONOUT("Codigo fornecedor digitado diverge com fornecedor do Monitor"  + QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC)
				Aadd(aMensag  , {"", "Codigo fornecedor digitado diverge com fornecedor do Monitor"})
				lGeraDoc     := .F.
				cChaveNfe         := QSF1->ZNF_CHAVE
				dDtemis        := Stod(QSF1->ZNF_DTEMIS)
				GrvLog()
				QSF1->(Dbskip())
				loop
			Endif
		Endif

		If date() <= getMv("MV_ULMES")    // DEFINIR SE A DATA … DATE OU A MESMA EMISSAO
			conout("Data digitaÁ„o  da nota Menor que ˙ltimo Fechamento Estoque")
			Aadd(aMensag  , {"", "Data Emissao da nota Menor que ˙ltimo Fechamento Estoque"})
			lGeraDoc := .F.
			GrvLog()
			QSF1->(Dbskip())
			loop
		EndIf

		// O bloco de cÛdigo abaixo foi retirado em 21/5/23 pois agora È permitido lanÁar a prÈ-nota do zero.
		// If empty(QSF1->F1_DOC+QSF1->F1_SERIE) .AND. empty(QSF1->ZNF_ZZGRCR) .AND. Substring(cNumEmp,3,2) <> '14'   //sÛ empresa 14 pode ter znf sem pre-nota
		// 	CONOUT("* Documento Sem PrÈ-Nota "  + QSF1->F1_FORNECE + "/"+ QSF1->F1_LOJA + "Doc:"+ QSF1->F1_DOC)
		// 	Aadd(aMensag  , {"", "Documento Sem PrÈ-Nota"})
		// 	lGeraDoc	:= .F.
		// 	cChaveNfe	:= QSF1->ZNF_CHAVE
		// 	dDtemis		:= Stod(QSF1->ZNF_DTEMIS)
		// 	GrvLog()
		// 	QSF1->(Dbskip())
		// 	loop
		// Endif

		If !empty(QSF1->F1_DOC+QSF1->F1_SERIE) .AND. !empty(QSF1->ZNF_ZZGRCR)
			conout("Administradora " + allTrim(QSF1->ZNF_ZZGRCR) + " selecionada e nota fiscal j· lanÁada no sistema.")
			Aadd(aMensag, {"", "Administradora " + allTrim(QSF1->ZNF_ZZGRCR) + " selecionada e nota fiscal j· lanÁada no sistema."})
			lGeraDoc	:= .F.
			cChaveNfe	:= QSF1->ZNF_CHAVE
			dDtemis		:= Stod(QSF1->ZNF_DTEMIS)
			GrvLog()
			QSF1->(Dbskip())
			loop
		Endif

		// Realizar a leitura do XML e verificar se existe a Tag <DUP>
		If Empty(QSF1->(F1_DOC + F1_SERIE)) .And. SubString(cNumEmp, 3, 2) <> "14"
			If QSF1->ZNF_TPDOC == "NF-e"
				ZNF->(DbGoto(QSF1->REGZNF))
				oNFXML	:= XmlParser(ZNF->ZNF_XML, "_", @cError, @cWarning)
				If Empty(cError)
					If Type("oNFXML:_nfeProc") <> "O"
						ConOut("N„o foi possÌvel realizar o Parser nas informaÁıes do XML do Documento ")
						aAdd(aMensag, { AllTrim(QSF1->ZNF_CHAVE), "N„o foi possÌvel realizar o Parser nas informaÁıes do XML do Documento "})
						lGeraDoc := .F.
					Else
						If Type("oNFXML:_NfeProc:_NFe:_infNFe:_cobr:_dup") == "A"
							lFinanceiro	:= .T.
						EndIf
					EndIf
				Else
					ConOut("N„o foi possÌvel a leitura do XML do Documento ")
					aAdd(aMensag, { AllTrim(QSF1->ZNF_CHAVE), "N„o foi possÌvel a leitura do XML do Documento "})
					lGeraDoc := .F.
				EndIf
				If !lGeraDoc
					GrvLog()
					QSF1->(Dbskip())
					Loop
				EndIf
				FreeObj(oNFXML)
			EndIf
		EndIf

		cChaveNfe      := QSF1->ZNF_CHAVE
		dDtemis        := Stod(QSF1->ZNF_DTEMIS)
		cDoc           := Substr(QSF1->ZNF_CHAVE,26,9)
		cSerie         := Substr(QSF1->ZNF_CHAVE,23,3)
		cEspecie       := Iif(QSF1->ZNF_TPDOC = 'NF-e','SPED','')
		nValor         := QSF1->ZNF_VALOR
		cCond          := ".20" // CondiÁ„o de pagamento padr„o para classificaÁ„o

		If SF1->(DbSeek(Xfilial("SF1") + Substr(QSF1->ZNF_CHAVE,26,9) + Substr(QSF1->ZNF_CHAVE,23,3) + cClifor + cLojaFor)) //verifico novamente pelo documento porque pode ter nf classif com chave em branco
			If !Empty(SF1->F1_COND)
				cCond := SF1->F1_COND
			EndIf
			If SD1->(DbSeek(xFilial("SD1") + Substr(QSF1->ZNF_CHAVE,26,9) + Substr(QSF1->ZNF_CHAVE,23,3) + cClifor + cLojaFor))
				If !(Empty(SD1->D1_TES))
					conout("Nota fiscal j· Classificada anteriormente - Verifique a chave em branco")
					Aadd(aMensag  , {"", "Nota fiscal j· Classificada anteriormente - Verifique a chave em branco"})
					lGeraDoc := .F.
					GrvLog()
					QSF1->(Dbskip())
					loop
				Else
					nopca := 4 // Classificar
				Endif
			else
				nopca := 3 // Incluir
			Endif
		else
			nopca := 3 // Incluir
		Endif

		nItem			:= 0
		lGeraDoc		:= .T.
		aMensag         := {}
		lSemItens  		:= .F.
		cTes			:= "   "

		If Select("QSD1") > 0
			QSD1->(DbCloseArea())
		Endif

		cQuery	:=  " SELECT  SD1_1.R_E_C_N_O_ AS SD1RECNO, ISNULL(ZNI_CHAVE,'') ZNI_CHAVE ,       	"+cEOL
		cQuery	+=  " ZNI_CFOP,ZNI_PRODUT,ZNI_ITEM, ZNI_QCOM,ZNI_VUNCOM ,ZNI_VUNTRI,ZNI_QTRIB ,  	"+cEOL
		cQuery	+=  " ZNI_PISCST,ZNI_COFCST,ZNI_ICMCST,ZNI_CSOSN,ZNI_CFOP, ZNI_IPICST,ZNI_NCM,   	"+cEOL
		cQuery	+=  " ZNI_VDESC,ZNI_DESC,														 	"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_ITEM,'')     D1_ITEM,                                   		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_CONTA,'')    D1_CONTA,                                  		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_CC,   '')    D1_CC,                                     		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_ITEMCTA,'')  D1_ITEMCTA,                                		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_CLVL,'')     D1_CLVL,                                   		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_ZZGRUPO,'')  D1_ZZGRUPO,                                		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_ZZITAUX,'')  D1_ZZITAUX,                                 		"+cEOL
		cQuery	+=  " ISNULL(SD1_1.D1_COD,'')      D1_COD                                     		"+cEOL

		//cQuery	+=  " ISNULL(SD1_2.D1_ITEM,'')  	D1_ITEM2,                                 		"+cEOL
		//cQuery	+=  " ISNULL(SD1_2.D1_ZZITAUX,'') 	D1_ZITAUX2                                 		"+cEOL

		cQuery	+=  " FROM  "+RetSqlName("ZNI")+ " ZNI	 								    	 	"+cEOL

		cQuery	+=  " LEFT JOIN "+RetSqlName("SD1")+ " SD1_1                                       	"+cEOL
		cQuery	+=  "	ON	SD1_1.D1_FILIAL			= '" + QSF1->F1_FILIAL	+"'						"+cEOL
		cQuery	+=  "	AND SD1_1.D1_DOC			= '" + QSF1->F1_DOC		+"'						"+cEOL
		cQuery	+=  "	AND SD1_1.D1_SERIE			= '" + QSF1->F1_SERIE	+"'					 	"+cEOL
		cQuery	+=  "	AND SD1_1.D1_FORNECE		= '" + QSF1->F1_FORNECE+"'					 	"+cEOL
		cQuery	+=  "	AND SD1_1.D1_LOJA    		= '" + QSF1->F1_LOJA   +"'					 	"+cEOL
		cQuery	+=  "   AND RIGHT(REPLICATE('0', 4) + LTRIM(RTRIM(SD1_1.D1_ZZITAUX)), 4) = ZNI_ITEM "+cEOL
		cQuery	+=	"	AND SD1_1.D_E_L_E_T_		= ' '						 		 		 	"+cEOL

		// Faz novo join com a SD1, sem amarrar com o D1_ZZITAUX, para puxar a referencia deste campo da SD1
/*		cQuery	+=  " LEFT JOIN "+RetSqlName("SD1")+ " SD1_2                                       	"+cEOL
		cQuery	+=  "	ON	SD1_2.D1_FILIAL			= '" + QSF1->F1_FILIAL	+"'						"+cEOL
		cQuery	+=  "	AND SD1_2.D1_DOC			= '" + QSF1->F1_DOC		+"'						"+cEOL
		cQuery	+=  "	AND SD1_2.D1_SERIE			= '" + QSF1->F1_SERIE	+"'					 	"+cEOL
		cQuery	+=  "	AND SD1_2.D1_FORNECE		= '" + QSF1->F1_FORNECE+"'					 	"+cEOL
		cQuery	+=  "	AND SD1_2.D1_LOJA    		= '" + QSF1->F1_LOJA   +"'					 	"+cEOL
		cQuery	+=	"	AND SD1_2.D_E_L_E_T_		= ' '						 		 		 	"+cEOL
*/
		cQuery	+=  " WHERE	ZNI.ZNI_FILIAL      = '" + QSF1->ZNF_FILIAL + "'		     	 		"+cEOL
		cQuery	+=  " 	AND	ZNI_CHAVE           = '" + QSF1->ZNF_CHAVE + "'		    			 	"+cEOL
		cQuery	+=	"	AND ZNI.D_E_L_E_T_		= ' '			 		 		 					"+cEOL

		cQuery	+=  "  ORDER BY SD1_1.D1_FILIAL ,SD1_1.D1_DOC, SD1_1.D1_SERIE, SD1_1.D1_FORNECE, SD1_1.D1_LOJA, SD1_1.D1_ITEM"+cEOL

		TcQuery cQuery New Alias "QSD1"

		QSD1->(DbSelectArea("QSD1"))

		lContinua	:= .T.
		lErroRegra	:= .F.

		if QSD1->(!Eof())
			While (QSD1->(!Eof()))
				cCFOP		:=  Iif(Substr(QSD1->ZNI_CFOP,1,1) == "5", QSD1->ZNI_CFOP , Iif(Substr(QSD1->ZNI_CFOP,1,1) == "6", "5" + Substr(QSD1->ZNI_CFOP,2,3),Iif(Substr(QSD1->ZNI_CFOP,1,1) = "7", "5" + Substr(QSD1->ZNI_CFOP,2,3),"    ")))
				cNCM		:=  QSD1->ZNI_NCM
				cDuplic		:=  ''
				lExecItem	:= .T.

				//Se CFOP <> nota de remessa - N„o abre chamado no Thompson
				If lAbre_Chamado .AND. cCFOP $ cCfopRem
					lAbre_Chamado := .F.
				EndIf

				// Consiste se, caso a nota esteja lanÁada como prÈ-nota, se o item do XML foi preenchido no campo D1_ZZITAUX
				if !empty(QSF1->F1_DOC)
					if empty(QSD1->D1_ZZITAUX)
						conout("Item com o campo D1_ZZITAUX em branco, faltou cadastrar a ref. do XML")
						Aadd(aMensag, {QSD1->D1_ITEM, "Item[" + allTrim(QSD1->D1_ITEM) + "] com o campo D1_ZZITAUX em branco, faltou cadastrar a ref. do XML"})
						lErroRegra	:= .T.
						lExecItem	:= .F.
					endIf
				endIf

				// N„o executa a regra do grupo 01 caso estiver configurado incorretamente.
				// Neste caso, valida a relaÁ„o de CFOP's para notas com vÌnculo de administradora.
				if !empty(QSF1->ZNF_ZZGRCR)
					if (Alltrim(cCFOP) $ cCfopRem)
						conout("O CFOP no XML[" + allTrim(QSD1->ZNI_CFOP) + "] est· fora da relaÁ„o permitida para o grupo de controladoria 01")
						Aadd(aMensag, {"", "O CFOP no XML[" + allTrim(QSD1->ZNI_CFOP) + "] est· fora da relaÁ„o permitida para o grupo de controladoria 01"})
						lErroRegra	:= .T.
						lExecItem	:= .F.
					endIf
				endIf

				if !empty(cCFOP)
					if (Alltrim(cCFOP) == '6949')
						conout("O CFOP n„o est· disponÌvel para uso!")
						Aadd(aMensag, {"", "O CFOP[" + allTrim(QSD1->ZNI_CFOP) + "] n„o est· disponÌvel para uso! "})
						lErroRegra	:= .T.
						lExecItem	:= .F.
					endIf
				endIf

				if lExecItem
					cPlacas := U_PesqPlac(QSF1->ZNF_INFCPL)
					If (!empty(cPlacas) .OR. !empty(QSF1->ZNF_ZZGRCR)) .AND. !(Alltrim(cCFOP) $ cCfopRem) .AND. empty(QSF1->F1_DOC+QSF1->F1_SERIE)
						grupoAbast_01(cPlacas)
						cTpRegra := ABASTECIMENTO
					else
						ATU_REGRA_GERAL()
					endIf
				endIf

				QSD1->(Dbskip())
			Enddo
		else
			conout("Os itens da nota n„o foram localizados na tabela ZNI")
			Aadd(aMensag, {"", "Os itens da nota n„o foram localizados na tabela ZNI"})
			lSemItens	:= .T.
			lGeraDoc	:= .F.
		endIf

		If lErroRegra .OR. !empty(aMensag)
			lGeraDoc := .F.
		EndIf

		QSD1->(DbCloseArea())

		If lGeraDoc
			If cTpRegra == ABASTECIMENTO
				/* TODA NF TEM UM N⁄MERO DE CHAMADO ATRELADO - CARREGAR COMO AUTOMACAO */
				cTime		:= time()
				cTime		:= substr(cTime, 1, 2) + substr(cTime, 4, 2) + substr(cTime, 7, 2)
				cChamado	:= "AUTOMACAO_" + dtos(dDtemis) + cTime
				_cChamado	:= cChamado	// vari·vel utilizada no ponto de entrada MT100TOK
				/***********************************************************************/
			EndIf

			aadd(aCabec, {"F1_TIPO",	    'N'                                  ,NIL})
			aadd(aCabec, {"F1_FORMUL",		"N" 		                    	 ,NIL})
			aadd(aCabec, {"F1_DOC",		    cDoc	   	                         ,NIL})
			aadd(aCabec, {"F1_SERIE",	    cSerie	                             ,NIL})
			aadd(aCabec, {"F1_EMISSAO",	    dDtemis	                             ,NIL})
			aadd(aCabec, {"F1_FORNECE",  	cClifor                              ,NIL})
			aadd(aCabec, {"F1_LOJA",	    cLojafor	          	             ,NIL})
			aadd(aCabec, {"F1_ESPECIE",	    cEspecie      	                     ,NIL})
			aadd(aCabec, {"F1_VALBRUT",  	nValor                               ,NIL})
			aadd(aCabec, {"F1_VALMERC",   	nValor                               ,NIL})
			aadd(aCabec, {"F1_COND",		cCond                                ,NIL})
			aadd(aCabec, {"F1_CHVNFE",		cChaveNfe                            ,NIL})
			aadd(aCabec, {"F1_HORA"   ,  	Time()                               ,NIL})
			If cTpRegra == ABASTECIMENTO
				aadd(aCabec, {"F1_ZZCHAMA"   ,  cChamado	                         ,NIL})
				aadd(aCabec, {"E2_ZZCHAMA"   ,  cChamado	                         ,NIL})
			EndIf
			aadd(aCabec, {"E2_NATUREZ"   ,  cNatur	                             ,NIL})

			Begin Transaction
				lMsErroAuto := .F.
				lMsHelpAuto := .T.

				MSExecAuto({|x, y, z| MATA103(x, y, z)}, aCabec, aItens, nopca) // Classificacao de PrÈ-Nota

				If !lMsErroAuto
					If cTpRegra == REGRA_GERAL
						If lAbre_Chamado
							//F1_ZZCHAMA PREENCHIDO: Ocorre quando tipo de chamado CP.023
							//Para todos os demais tipos de chamado, F1_ZZCHAMA fica em branco
							//Dessa maneira, ao invÈs de fazer testes pelo campo F1_ZZTPCHA, verifico apenas se o campo F1_ZZCHAMA
							//est· em branco, para entender que o chamado precisa ser aberto.
							//Por Joaquim Novaes
							//Em 30/01/2025
							If Empty(SF1->F1_ZZCHAMA)
								lContinua := U_ABRE_AMCHATHO(lJob,cUser_Inc,SF1->F1_ZZTPCHA)
							Else
								cChamado := SF1->F1_ZZCHAMA
							EndIf

							//Pegar Responsabilidade do chamado
							If lContinua
								lContinua := U_RESP_AMCHATHO(lJob,cUser_Inc,SF1->F1_ZZTPCHA,SF1->F1_ZZCHAMA)
							EndIf

							If lContinua
								lContinua := U_ATEND_AMCHATHO(lJob,cUser_Inc,SF1->F1_ZZTPCHA)
							EndIf
							
							If lContinua
								If Empty(SF1->F1_ZZCHAMA)
									If SF1->(RecLock("SF1",.F.))
										SF1->F1_ZZCHAMA := cChamado
										SF1->(MsUnlock())
									EndIf
								EndIf

								SE2->(dbSelectArea("SE2"))
								SE2->(dbSetOrder(6)) // E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
								SE2->( dbSeek( xFilial("SE2") + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_SERIE + SF1->F1_DOC))

								While !SE2->( Eof() ) .and.  SE2->E2_FILIAL == SF1->F1_FILIAL .and. SE2->E2_FORNECE == SF1->F1_FORNECE ;
										.and.  SE2->E2_LOJA   == SF1->F1_LOJA   .and. SE2->E2_PREFIXO == SF1->F1_SERIE   ;
										.and.  SE2->E2_NUM    == SF1->F1_DOC
									If SE2->(RecLock("SE2",.F.))
										SE2->E2_ZZCHAMA  := SF1->F1_ZZCHAMA
										SE2->(MsUnLock())
									Endif
									SE2->(Dbskip())
								Enddo

								// Elizabete - 30/09/22 - Inclus„o da gravaÁ„o do campo ref ao chamado
								ZNF->(dbGoto(QSF1->REGZNF))
								If ZNF->(RecLock("ZNF",.F.))
									ZNF->ZNF_ZZCHAM	:= SF1->F1_ZZCHAMA
									ZNF->(MsUnLock())
								EndIf

								CONOUT("Nota fiscal " + QSF1->ZNF_CHAVE +  " Classificada com sucesso.")
								Aadd(aMensag  , {"", "Nota fiscal Classificada com Sucesso"})
							Else
								DisarmTransaction()
							EndIf
						EndIf


					EndIf
				Else
					cPathErro 	:= "C:\Temp\erros_notas\"
					If ! ExistDir(cPathErro)
						FWMakeDir(cPathErro)
					EndIf
					cLogName	:= "Erro_" + AllTrim(cChaveNfe) + '_' + DToS(dDataBase) + '_' + StrTran(Time(),":","") + ".txt"
					cErroRot 	:= MostraErro(cPathErro, cLogName)

					//Pegando log do ExecAuto
					aLogAuto := GetAutoGRLog()
					cErr103 := ""
					For nk := 1 To Len(aLogAuto)
						cErr103 += ALLTRIM(aLogAuto[nk]) + CRLF
					Next
					CONOUT("Erro na classificaÁ„o da nota fiscal " + QSF1->ZNF_CHAVE)
					Aadd(aMensag  , {"", "Erro na classificaÁ„o da nota fiscal "+cErr103})

					lGeraDoc := .F.

					DisarmTransaction()
				EndIf
			End Transaction
		endIf

		aItens:={}
		aLinha:={}
		aCabec:={}

		grvlog()

		QSF1->(DbSelectarea("QSF1"))
		QSF1->(DbSkip())
	EndDo

	If Select("QSF1") > 0
		QSF1->(DbCloseArea())
	Endif

Return()

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±≥FunÁ„o    QRYSF1      ≥ Autor ≥Roberto Velasco      ≥ Data ≥10/01/2022≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina L  BASE SF1 - PrÈ-nota                          	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ Motivo da Alteracao                             ≥±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static  Function QRYSF1(lJob)

	cQuery	:=	" SELECT ZNF_FILIAL, ISNULL(F1_FILIAL,'') F1_FILIAL,LTRIM(RTRIM(ISNULL(F1_DOC,''))) F1_DOC," + cEOL
	cQuery	+=	"  LTRIM(RTRIM(ISNULL(F1_SERIE,''))) F1_SERIE, LTRIM(RTRIM(ISNULL(F1_FORNECE,''))) F1_FORNECE, LTRIM(RTRIM(ISNULL(F1_LOJA,''))) F1_LOJA," + cEOL
	cQuery	+=	"  ISNULL(F1_EMISSAO,'') F1_EMISSAO, ISNULL(F1_CHVNFE,'') F1_CHVNFE, ISNULL(F1_DUPL,'') F1_DUPL, " + cEOL
	cQuery	+=	"  ISNULL(D1_TES,'') D1_TES,ISNULL(F1_STATUS,'') F1_STATUS, LTRIM(RTRIM(ISNULL(F1_ESPECIE,''))) F1_ESPECIE, " + cEOL
	cQuery	+=	"  F1_VALBRUT, F1_VALMERC ,F1_BASEICM, F1_VALICM,F1_COND, A2_MSBLQL," + cEOL
	cQuery	+=	"  F1_VALIPI,F1_BRICMS, F1_ICMSRET,F1_DESPESA," + cEOL
	cQuery	+=	"  ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), ZNF_INFCPL)),'') AS ZNF_INFCPL ," + cEOL
	cQuery	+=	"  LTRIM(RTRIM(ISNULL(ZNF_CHAVE,''))) as ZNF_CHAVE,ZNF_DTEMIS,LTRIM(RTRIM(ZNF_TPDOC)) ZNF_TPDOC,ZNF_VALOR," + cEOL
	cQuery	+=	"  LTRIM(RTRIM(ISNULL(A2_COD,''))) A2_COD, LTRIM(RTRIM(A2_LOJA)) A2_LOJA, LTRIM(RTRIM(A2_NOME)) A2_NOME,ZNF.R_E_C_N_O_ AS REGZNF, ZNF_ZZGRCR," + cEOL
	cQuery	+=	"  ZNF_CNPJ," + cEOL

	cQuery	+=	"	CASE WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') = ''" + cEOL
	cQuery	+=	"			THEN 'NAO'" + cEOL
	cQuery	+=	"		WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') <> ''" + cEOL
	cQuery	+=	"			THEN 'SIM'" + cEOL
	cQuery	+=	"		ELSE 'NAO'" + cEOL
	cQuery	+=	"	END AS TEM_XML," + cEOL
	cQuery  +=  "  ISNULL(F1_ZZTPPGT,'') F1_ZZTPPGT," + cEOL
	cQuery  +=  "  CASE WHEN F1_USERLGI <> '' AND SUBSTRING(F1_USERLGI, 03, 1) <> ' ' THEN" + cEOL
	cQuery  +=  "  		SUBSTRING(F1_USERLGI,11,1)+SUBSTRING(F1_USERLGI,15,1)+SUBSTRING(F1_USERLGI,19,1)+SUBSTRING(F1_USERLGI,02,1)+SUBSTRING(F1_USERLGI,06,1)+SUBSTRING(F1_USERLGI,10,1)+SUBSTRING(F1_USERLGI,14,1)" + cEOL
	cQuery  +=  "  ELSE" + cEOL
	cQuery  +=  "  		''" + cEOL
	cQuery  +=  "  END USER_INC" + cEOL
	cQuery	+=	"  FROM " + retSqlName("ZNF") + " ZNF " + cEOL

	cQuery  +=  " INNER JOIN " + retSqlName("SA2") + " SA2 "					+ cEOL
	cQuery	+=	"	ON	SA2.A2_FILIAL	=  SUBSTRING(ZNF_FILIAL,1,2)"		+ cEOL
	cQuery	+=	"	AND	SA2.A2_CGC		=  ZNF_CNPJ"						+ cEOL
	cQuery	+=	"	AND	SA2.A2_COD		NOT LIKE '%UNIAO%'"					+ cEOL
	cQuery	+= "	AND SA2.D_E_L_E_T_	= ' '"								+ cEOL

	cQuery	+=	"  INNER JOIN "+RetSqlName("SF1")+" SF1"					+ cEOL
	cQuery	+=	"	ON	SF1.F1_FILIAL   	=  ZNF.ZNF_FILIAL"				+ cEOL
	cQuery	+=  "   AND RIGHT(REPLICATE('0', 9) + LTRIM(RTRIM(F1_DOC)), 9) = SUBSTRING(ZNF_CHAVE,26,9)" + cEOL
	cQuery	+=  "   AND RIGHT(REPLICATE('0', 3) + LTRIM(RTRIM(F1_SERIE)), 3) = SUBSTRING(ZNF_CHAVE,23,3)" + cEOL
	cQuery	+=	"	AND F1_FORNECE    		= A2_COD"						+ cEOL
	cQuery	+=	"	AND F1_LOJA       		= A2_LOJA"						+ cEOL
	cQuery	+=	"	AND F1_ESPECIE        	IN ('SPED')"					+ cEOL
	cQuery  +=  "   AND F1_ZZTPCHA          NOT IN ('FS.003')"				+ cEOL
	cQuery	+=	"	AND	SF1.D_E_L_E_T_		= ' '"							+ cEOL

	cQuery	+=	"  INNER JOIN " + RetSqlName("SD1") + " SD1"				+ cEOL
	cQuery	+=	"	ON	SD1.D1_FILIAL	= SF1.F1_FILIAL"					+ cEOL
	cQuery	+=  "   AND D1_DOC = F1_DOC" + cEOL
	cQuery	+=  "   AND D1_SERIE = F1_SERIE" + cEOL
	cQuery	+=	"	AND SD1.D1_FORNECE	= SF1.F1_FORNECE"					+ cEOL
	cQuery	+=	"	AND SD1.D1_LOJA		= SF1.F1_LOJA"						+ cEOL
	cQuery  += 	"	AND SD1.D_E_L_E_T_	= ' '"								+ cEOL

	cQuery	+=	"  WHERE	ZNF_FILIAL   	 = '" + cFilNFe + "'"			+ cEOL
	cQuery	+=	"		AND	ZNF_DTEMIS   	>= '" +Dtos(mv_par01)+"' "		+ cEOL
	cQuery	+=	"		AND	ZNF_DTEMIS   	<= '" +Dtos(mv_par02)+"' "		+ cEOL
	cQuery	+=	"		AND	ZNF_CHAVE    	>= '" +mv_par03+"' "			+ cEOL
	cQuery	+=	"		AND	ZNF_CHAVE    	<= '" +mv_par04+"' "			+ cEOL
	cQuery	+=	"		AND	A2_COD       	>= '" +mv_par05+"' "			+ cEOL
	cQuery	+=	"		AND	A2_LOJA      	>= '" +mv_par06+"' "			+ cEOL
	cQuery	+=	"		AND	A2_COD       	<= '" +mv_par07+"' "			+ cEOL
	cQuery	+=	"		AND	A2_LOJA      	<= '" +mv_par08+"' "			+ cEOL
	cQuery	+=	"		AND	F1_DOC       	>= '" +mv_par09+"' "			+ cEOL
	cQuery	+=	"		AND	F1_SERIE     	>= '" +mv_par10+"' "			+ cEOL
	cQuery	+=	"		AND	F1_DOC       	<= '" +mv_par11+"' "			+ cEOL
	cQuery	+=	"		AND	F1_SERIE     	<= '" +mv_par12+"' "			+ cEOL
	cQuery	+=	"		AND	ZNF_CNPJ    	>= '" +mv_par13+"' "			+ cEOL
	cQuery	+=	"		AND	ZNF_CNPJ    	<= '" +mv_par14+"' "			+ cEOL
	cQuery	+=	" 		AND	UPPER(ZNF_TPDOC) = 'NF-E'"						+ cEOL
	cQuery	+=	"		AND	F1_STATUS    	<> 'A'"							+ cEOL
	cQuery	+=	"		AND	D1_TES       	= ''"							+ cEOL
	cQuery	+=	"		AND	ZNF_SITNFE		IN ('1','9')"					+ cEOL
	//cQuery  +=  "   AND ZNF_CHAVE IN ('51240184046101024700551010007505121182686835','51240184046101024700551010007505491372321978')"
	cQuery	+=	"		AND	ZNF.D_E_L_E_T_	= ''"							+ cEOL

	cQuery	+=	"  GROUP BY ZNF_FILIAL, F1_FILIAL ,F1_DOC, F1_SERIE, F1_FORNECE,F1_LOJA,F1_EMISSAO, F1_CHVNFE,  "+cEOL
	cQuery	+=	"  F1_STATUS ,F1_ESPECIE ,F1_VALBRUT, F1_VALMERC ,F1_BASEICM, F1_VALICM,    F1_DUPL,  "+cEOL
	cQuery	+=	"  F1_VALIPI,F1_BRICMS, F1_ICMSRET,   F1_COND   ,F1_DESPESA ,F1_ZZTPPGT,  F1_USERLGI,      D1_TES,  "+cEOL
	cQuery	+=	"  ZNF_CHAVE,ZNF_DTEMIS,ZNF_TPDOC,ZNF_VALOR   , ZNF_INFCPL,      "+cEOL
	cQuery	+=	"  A2_COD, A2_LOJA, A2_NOME, ZNF.R_E_C_N_O_, A2_MSBLQL, ZNF_ZZGRCR,   "+cEOL
	cQuery	+=	"  ZNF.ZNF_CNPJ," + cEOL

	cQuery	+=	"	CASE WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') = ''" + cEOL
	cQuery	+=	"			THEN 'NAO'" + cEOL
	cQuery	+=	"		WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') <> ''" + cEOL
	cQuery	+=	"			THEN 'SIM'" + cEOL
	cQuery	+=	"		ELSE 'NAO'" + cEOL
	cQuery	+=	"	END" + cEOL

	cQuery	+=	"  UNION ALL " + cEOL

	cQuery	+=	" SELECT ZNF_FILIAL, '' F1_FILIAL,'' F1_DOC," + cEOL
	cQuery	+=	"  '' F1_SERIE, '' F1_FORNECE, '' F1_LOJA," + cEOL
	cQuery	+=	"  '' F1_EMISSAO, '' F1_CHVNFE, '' F1_DUPL, " + cEOL
	cQuery	+=	"  '' D1_TES,'' F1_STATUS, '' F1_ESPECIE, " + cEOL
	cQuery	+=	"  0 F1_VALBRUT, 0 F1_VALMERC ,0 F1_BASEICM, 0 F1_VALICM,'' F1_COND, A2_MSBLQL," + cEOL
	cQuery	+=	"  0 F1_VALIPI,0 F1_BRICMS, 0 F1_ICMSRET,0 F1_DESPESA," + cEOL
	cQuery	+=	"  ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), ZNF_INFCPL)),'') AS ZNF_INFCPL ," + cEOL
	cQuery	+=	"  LTRIM(RTRIM(ISNULL(ZNF_CHAVE,''))) as ZNF_CHAVE,ZNF_DTEMIS,LTRIM(RTRIM(ZNF_TPDOC)) ZNF_TPDOC,ZNF_VALOR," + cEOL
	cQuery	+=	"  LTRIM(RTRIM(ISNULL(A2_COD,''))) A2_COD, LTRIM(RTRIM(A2_LOJA)) A2_LOJA, LTRIM(RTRIM(A2_NOME)) A2_NOME,ZNF.R_E_C_N_O_ AS REGZNF, ZNF_ZZGRCR," + cEOL
	cQuery	+=	"  ZNF_CNPJ," + cEOL

	cQuery	+=	"	CASE WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') = ''" + cEOL
	cQuery	+=	"			THEN 'NAO'" + cEOL
	cQuery	+=	"		WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') <> ''" + cEOL
	cQuery	+=	"			THEN 'SIM'" + cEOL
	cQuery	+=	"		ELSE 'NAO'" + cEOL
	cQuery	+=	"	END AS TEM_XML," + cEOL
	cQuery  +=  "  '' F1_ZZTPPGT, '' USER_INC"
	cQuery	+=	"  FROM 	"+RetSqlName("ZNF")+ " ZNF    "+cEOL

	cQuery  +=  " LEFT JOIN " + RetSqlName("SA2") + " SA2"					+ cEOL
	cQuery	+=	"	ON	SA2.A2_FILIAL     =  SUBSTRING(ZNF_FILIAL,1,2)"		+ cEOL
	cQuery	+=	"	AND	SA2.A2_COD		NOT LIKE '%UNIAO%'"					+ cEOL
	cQuery	+=	"	AND	SA2.A2_CGC        =  ZNF_CNPJ"						+ cEOL
	cQuery	+= "	AND SA2.D_E_L_E_T_	= ' '"								+ cEOL
	cQuery	+=	"	AND A2_COD			>= '" + mv_par05 + "'"				+ cEOL
	cQuery	+=	"	AND A2_LOJA			>= '" + mv_par06 + "'"				+ cEOL
	cQuery	+=	"	AND A2_COD			<= '" + mv_par07 + "'"				+ cEOL
	cQuery	+=	"	AND A2_LOJA			<= '" + mv_par08 + "'"				+ cEOL

	/*
	cQuery	+=	" LEFT JOIN "+RetSqlName("SF1")+" SF1"						+ cEOL
	cQuery	+=	"	ON	SF1.F1_FILIAL	=  ZNF.ZNF_FILIAL"					+ cEOL
	cQuery	+=	"	AND	F1_ESPECIE		IN ('SPED')"						+ cEOL
	cQuery	+=  "   AND RIGHT(REPLICATE('0', 9) + LTRIM(RTRIM(F1_DOC)), 9) = SUBSTRING(ZNF_CHAVE,26,9)" + cEOL
	cQuery	+=  "   AND RIGHT(REPLICATE('0', 3) + LTRIM(RTRIM(F1_SERIE)), 3) = SUBSTRING(ZNF_CHAVE,23,3)" + cEOL
	cQuery	+=	"	AND	F1_FORNECE		= A2_COD"							+ cEOL
	cQuery	+=	"	AND	F1_LOJA       	= A2_LOJA"							+ cEOL
	cQuery	+=	"	AND	SF1.D_E_L_E_T_	= ' '"								+ cEOL

	cQuery	+=	"  LEFT JOIN " + RetSqlName("SD1") + " SD1"					+ cEOL
	cQuery	+=	"	ON	SD1.D1_FILIAL	= SF1.F1_FILIAL"					+ cEOL
	cQuery	+=  "   AND RIGHT(REPLICATE('0', 9) + LTRIM(RTRIM(D1_DOC)), 9) = SUBSTRING(ZNF_CHAVE,26,9)" + cEOL
	cQuery	+=  "   AND RIGHT(REPLICATE('0', 3) + LTRIM(RTRIM(D1_SERIE)), 3) = SUBSTRING(ZNF_CHAVE,23,3)" + cEOL
	cQuery	+=	"	AND SD1.D1_FORNECE	= SF1.F1_FORNECE"					+ cEOL
	cQuery	+=	"	AND SD1.D1_LOJA		= SF1.F1_LOJA"						+ cEOL
	cQuery  += 	"	AND SD1.D_E_L_E_T_	= ' '"								+ cEOL
	*/

	cQuery	+=	" WHERE ZNF_FILIAL      = '" + cFilNFe + "'"			+ cEOL
	cQuery	+=	"	AND ZNF_DTEMIS		>= '" +Dtos(mv_par01)+"'"		+ cEOL
	cQuery	+=	"	AND ZNF_DTEMIS		<= '" +Dtos(mv_par02)+"'"		+ cEOL
	cQuery	+=	"	AND ZNF_CHAVE		>= '" +mv_par03+"'"				+ cEOL
	cQuery	+=	"	AND ZNF_CHAVE		<= '" +mv_par04+"'"				+ cEOL
	cQuery	+=	"	AND ZNF_CNPJ		>= '" +mv_par13+"'"				+ cEOL
	cQuery	+=	"	AND ZNF_CNPJ		<= '" +mv_par14+"'"				+ cEOL
	cQuery	+=	"	AND UPPER(ZNF_TPDOC) = 'NF-E'"						+ cEOL
	cQuery	+=	"	AND ZNF_SITNFE		IN ('1','9')"					+ cEOL
	//cQuery	+=	"	AND F1_DOC			IS  NULL"						+ cEOL
	//cQuery  +=  "   AND ZNF_CHAVE IN ('51240184046101024700551010007505121182686835','51240184046101024700551010007505491372321978')"+ cEOL
	cQuery  +=  "   AND ZNF_CHAVE IN ("+ cEOL
	cQuery  +=  "   	SELECT TOP(1) ZNI_CHAVE"+ cEOL
	cQuery  +=  "   	FROM "+RetSqlName("ZNI")+" ZNI"+ cEOL
	cQuery  +=  "   	WHERE"+ cEOL
	cQuery  +=  "   	ZNI_FILIAL = '"+cFilNFe+"' AND"+ cEOL
	cQuery  +=  "   	ZNI_CHAVE = ZNF_CHAVE AND"+ cEOL
	cQuery  +=  "   	ZNI_CFOP IN ('5949','6949','7949','5554','6554','7554','5555','6555','7555','5902','6902','7902','5908','6908','7908','5909','6909','7909','5910','6910','7910','5915','6915','7915','5916','6916','7916','5920','6920','7920','5901','6901','7901') AND"+ cEOL
	cQuery  +=  "   	ZNI.D_E_L_E_T_ = ''"+ cEOL
	cQuery  +=  "   )"+ cEOL
	cQuery  +=  "   AND ZNF_CHAVE NOT IN ("+ cEOL
	cQuery  +=  "   	SELECT TOP(1) F1_CHVNFE"+ cEOL
	cQuery  +=  "   	FROM "+RetSqlName("SF1")+" SF1"+ cEOL
	cQuery  +=  "   	WHERE"+ cEOL
	cQuery  +=  "   	F1_FILIAL = '"+cFilNFe+"' AND"+ cEOL
	cQuery  +=  "   	F1_CHVNFE = ZNF_CHAVE AND"+ cEOL
	cQuery  +=  "   	SF1.D_E_L_E_T_ = ''"+ cEOL
	cQuery  +=  "   )"+ cEOL
	cQuery	+=	"	AND ZNF.D_E_L_E_T_ = ''"							+ cEOL

	cQuery	+=	"  Group by ZNF_FILIAL, "+cEOL
	cQuery	+=	"  ZNF_CHAVE,ZNF_DTEMIS,ZNF_TPDOC,ZNF_VALOR   , ZNF_INFCPL,      "+cEOL
	cQuery	+=	"  A2_COD, A2_LOJA, A2_NOME, ZNF.R_E_C_N_O_, A2_MSBLQL, ZNF_ZZGRCR,  "+cEOL
	cQuery	+=	"  ZNF.ZNF_CNPJ," + cEOL

	cQuery	+=	"	CASE WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') = ''" + cEOL
	cQuery	+=	"			THEN 'NAO'" + cEOL
	cQuery	+=	"		WHEN ISNULL(CAST(CAST(ZNF_XML AS VARBINARY(8000)) AS VARCHAR(8000)),'') <> ''" + cEOL
	cQuery	+=	"			THEN 'SIM'" + cEOL
	cQuery	+=	"		ELSE 'NAO'" + cEOL
	cQuery	+=	"	END" + cEOL

	//cQuery	+=	"  ORDER BY F1_FILIAL, F1_FORNECE, F1_LOJA ,F1_EMISSAO, F1_DOC, F1_SERIE   "+cEOL
	cQuery  +=  " ORDER BY A2_COD,A2_LOJA,ZNF_CHAVE"

	TcQuery cQuery New Alias "QSF1"

	Count to nRegs

Return()

/*/{Protheus.doc} grupoAbast_01
Regras atreladas ao Grupo de Abastecimento - 01

@type 		function
@author 	Marcos Bortoluci
@since 		23/08/2022
/*/
static function grupoAbast_01(cPlacas)
	local lContinua		:= .T. // RETORNA .T. PARA NA VOLTA IR PARA A REGRA GERAL
	local nZ			:= 1
	local nQtdPlacas	:= 0
	local cObs			:= Substr(Alltrim(QSF1->ZNF_INFCPL), 1, 250)
	local aPlacas		:= {}
	local nQtdItem		:= QSD1->ZNI_QCOM

	/* Entidades Cont·beis padrıes, para caso n„o encontre a placa do veÌculo no XML */
	cGrpCont   := padR("01"		, TamSX3("D1_ZZGRUPO")[1])

	aPlacas 	:= Separa(cPlacas, ",", .F.) // Retorna array com as placas das observ
	nQtdPlacas  := Iif(Len(aplacas)= 0, 1, Len(aplacas))

	lAchouPlaca := .F.

	for nZ := 1 to nQtdPlacas
		if len(aplacas) <>  0
			ZZO->(Dbselectarea("ZZO"))
			if ZZO->(Dbseek(xFilial("ZZO")+Alltrim(aPlacas[nZ])))
				cConta      := padR("4110501", TamSX3("D1_CONTA")[1])
				cCusto     	:= ZZO->ZZO_CC
				cItemcta   	:= ZZO->ZZO_ITEMCT
				cClVl      	:= ZZO->ZZO_CLVL
				lAchouPlaca := .T.
			endIf
		endIf
	next

	cIdAdm := ""

	if lAchouPlaca 	 // Tem a placa no XML e na tabela de frotas ZZO - CTF
		nQtdItem	:= QSD1->ZNI_QCOM / nQtdPlacas
		cIdAdm		:= "1"		// CTF
	elseIf Len(aplacas) > 0 	// Tem a placa no XML, mas n„o na ZZO - REPOM
		nQtdItem	:= QSD1->ZNI_QCOM / nQtdPlacas
		cIdAdm		:= "2"		// REPOM
	endIf

	// Input manual se È CTF/REPOM ou TICKET pelo Monitor ou rotina AMBIMPTK
	// Sempre considera o que o usu·rio informou antes da regra padr„o do XML(Se tem placa ou n„o)
	If !empty(QSF1->ZNF_ZZGRCR)
		cIdAdm := IIF(ALLTRIM(Upper(QSF1->ZNF_ZZGRCR)) == "CTF", "1",;
			IIF(ALLTRIM(Upper(QSF1->ZNF_ZZGRCR)) == "REPOM", "2",;
			IIF(ALLTRIM(Upper(QSF1->ZNF_ZZGRCR)) == "TICKET", "3",;
			IIF(ALLTRIM(Upper(QSF1->ZNF_ZZGRCR)) == "FLEX", "4",;
			IIF(ALLTRIM(Upper(QSF1->ZNF_ZZGRCR)) == "CARGO", "5", "6")))))
	EndIf

	If !empty(cIdAdm)
		lGeraDoc := Valida_Item(lAchouPlaca, ABASTECIMENTO)
	Else
		conout("Administradora do CombustÌvel n„o identificada p/ o Doc: " + QSF1->F1_DOC  + " Serie: "+ QSF1->F1_SERIE)
		Aadd(aMensag  , {"", "Administradora do CombustÌvel n„o identificada p/ o Doc: " + QSF1->F1_DOC  + " Serie: "+ QSF1->F1_SERIE})
		lGeraDoc := .F.
	EndIf

	//Valida se a chave j· foi lanÁada incorretamente em outra nota fiscal:
	SF1->(dbSelectArea("SF1"))
	SF1->(dbSetOrder(8)) // F1_FILIAL+F1_CHVNFE
	if SF1->(dbSeek(xFilial("SF1")  + QSF1->ZNF_CHAVE))
		conout("Chave j· lanÁada em outra nota fiscal(grupo abastecimento): " + QSF1->ZNF_CHAVE)
		Aadd(aMensag  , {"", "Chave j· lanÁada em outra nota fiscal(grupo abastecimento): " + QSF1->ZNF_CHAVE})
		lGeraDoc := .F.
	endIf

	If lGeraDoc
		For nZ :=1 to nQtdPlacas
			aLinha := {}
			nItem :=  nItem + 1

			aadd(aLinha, {"D1_FILIAL",	        QSF1->ZNF_FILIAL,             NIL})
			aadd(aLinha, {'D1_ITEM',			StrZero(nItem,4) , 		      NIL})
			aadd(aLinha, {'D1_COD',				cCodprod ,	        	      NIL})
			aadd(aLinha, {'D1_QUANT',			nQtdItem ,		              NIL})
			aadd(aLinha, {'D1_VUNIT',			QSD1->ZNI_VUNCOM  ,	    	  NIL})
			aadd(aLinha, {'D1_TOTAL',			nQtdItem * QSD1->ZNI_VUNCOM,  NIL})
			aadd(aLinha, {'D1_VALDESC',			QSD1->ZNI_VDESC  ,	    	  NIL})
			aadd(aLinha, {'D1_LOCAL',			"02",	            		  NIL})
			aAdd(aLinha, {'D1_TES',				cTes,  				          NIL})
			aAdd(aLinha, {'D1_ZZDESCP',			QSD1->ZNI_DESC,		    	  NIL})
			aAdd(aLinha, {'D1_ZNCM',			SB1->B1_POSIPI,		          NIL})
			aAdd(aLinha, {'D1_ZZGRUPO',			cGrpCont,		              NIL})
			aAdd(aLinha, {'D1_CONTA',	    	cConta ,      	 		      NIL})
			aAdd(aLinha, {'D1_CC',				cCusto  ,			          NIL})
			aAdd(aLinha, {'D1_ITEMCTA',			cItemcta ,			          NIL})
			aAdd(aLinha, {'D1_CLVL',		    cClVl,	                      NIL})
			aAdd(aLinha, {'D1_ZZITAUX',		    QSD1->ZNI_ITEM,	              NIL})
			aAdd(aLinha, {'D1_ZZOBS',			cObs,				          NIL})

			aadd(aItens, aLinha)
		Next
	Endif

Return(lContinua)


/*/{Protheus.doc} Regra_Geral
Regras gerais atreladas a todos os grupos sem especificidades

@type 	function
@author Elizabete de Oliveira
@since 	23/09/2022
/*/
Static Function ATU_REGRA_GERAL()
	Local nQtdItem	:= QSD1->ZNI_QCOM
	Local cObs		:= SubStr(AllTrim(QSF1->ZNF_INFCPL), 1, 250)
	Local cQuery	:= ""
	local lPedRateio := PedRateio()
	Private oNFXML	:= Nil

	cGrpCont	:= PadR("01", TamSX3("D1_ZZGRUPO")[1])

	cQuery	:= "SELECT R_E_C_N_O_ AS RECNO" + CRLF
	cQuery	+= "   FROM " + RetSQLName("SF1") + " SF1" + CRLF
	cQuery	+= "   WHERE " + CRLF
	cQuery	+= "     SF1.F1_FILIAL = '" + xFilial("SF1") + "'" + CRLF
	cQuery	+= "   	 AND RIGHT(REPLICATE('0', 9) + LTRIM(RTRIM(F1_DOC)), 9) = '" + SubStr(QSF1->ZNF_CHAVE,26,9) + "'" + CRLF
	cQuery	+= "   	 AND RIGHT(REPLICATE('0', 3) + LTRIM(RTRIM(F1_SERIE)), 3) = '" + SubStr(QSF1->ZNF_CHAVE,23,3) + "'" + CRLF
	cQuery	+= "   	 AND F1_FORNECE = '" + QSF1->A2_COD + "'" + CRLF
	cQuery	+= "   	 AND F1_LOJA = '" + QSF1->A2_LOJA + "'" + CRLF
	cQuery	+= "     AND SF1.D_E_L_E_T_ <> '*'"

	If Select("QRYAUX") > 0; QRYAUX->(DbCloseArea()); EndIf
		TcQuery cQuery New  Alias "QRYAUX"

		DbSelectArea("QRYAUX")

		If ! QRYAUX->(EoF()) .And. QSD1->SD1RECNO == 0
			conout("Item da Nota Fiscal n„o Identificado (SD1) porÈm a Nota Fiscal existe (SF1) Nota: " + SubStr(QSF1->ZNF_CHAVE,26,9) + " Serie:" + SubStr(QSF1->ZNF_CHAVE,23,3))
			Aadd(aMensag  , { SubStr(QSF1->ZNF_CHAVE,26,9), "Item da Nota Fiscal n„o Identificado (SD1) porÈm a Nota Fiscal existe (SF1) Nota: " + SubStr(QSF1->ZNF_CHAVE,26,9) + " Serie:" + SubStr(QSF1->ZNF_CHAVE,23,3)})
			lGeraDoc := .F.
		EndIf

		QRYAUX->(DbCloseArea())

		If QSD1->SD1RECNO > 0
			SD1->(dbGoto(QSD1->SD1RECNO))
			If Alltrim(cCFOP) $ cCfopRem
				cGrpCont   := 	"*"
			Else
				cGrpCont   :=	SD1->D1_ZZGRUPO
			Endif

			cIdAdm	   := " "
			cORIGEM    :=  Posicione("SB1",1,Substr(cFilNFe,1,2) + space(03)+SD1->D1_COD,"B1_ORIGEM")
			ctipoProd  :=  Posicione("SB1",1,Substr(cFilNFe,1,2) + space(03)+SD1->D1_COD,"B1_TIPO")
			cCodProd   :=  SD1->D1_COD

			cClvl      :=  Alltrim(SD1->D1_CLVL)
			cIcmCst    :=  Alltrim(QSD1->ZNI_ICMCST)
			cPiscst    :=  Alltrim(QSD1->ZNI_PISCST)
			cCofcst    :=  Alltrim(QSD1->ZNI_COFCST)
			cIpiCst    :=  Alltrim(QSD1->ZNI_IPICST)

			cCusto      :=  Alltrim(SD1->D1_CC)
			cItemcta	:=  Alltrim(SD1->D1_ITEMCTA)

			If Empty(QSD1->D1_ZZITAUX)
				conout("Item da Nota fiscal sem referencia na tabela item do Monitor campo D1_ZZITAUX : " +  "  Doc :" + QSF1->F1_DOC  + " Serie:"+ QSF1->F1_SERIE)
				Aadd(aMensag  , { QSD1-> D1_ITEM, "Item NFe s/refer. na tabela item do Monitor campo D1_ZZITAUX : " +  "  Doc :" + QSF1->F1_DOC  + " Serie:"+ QSF1->F1_SERIE})
				lGeraDoc := .F.
			Endif

			If Empty(QSD1->ZNI_CHAVE)
				conout("Item da Nota fiscal sem referencia na tabela item do Monitor:" + QSD1-> D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie)
				Aadd(aMensag  , { QSD1-> D1_ITEM, "Item NFe s/refer. sem referencia na tabela item do Monitor" + QSD1-> D1_ITEM + "  Doc :" + cDoc  + " Serie:"+ cSerie})
				lGeraDoc := .F.
			Endif
			if !lPedRateio // Inclus„o referente ao chamado #110011 - Eduarda Menezes.
				If Empty(QSD1->D1_CONTA)
					conout("Cta.contabil(D1_CONTA) s/ informaÁıes  Item :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie)
					Aadd(aMensag  , { QSD1-> D1_ITEM, "Cta.contabil(D1_CONTA) s/ informaÁıes :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie})
					lGeraDoc := .F.
				Endif
				If Empty(QSD1->D1_CC)
					conout("Centro de Custo(D1_CC) s/ informaÁıes  Item :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie)
					Aadd(aMensag  , { QSD1-> D1_ITEM, "Centro de Custo(D1_CC) s/ informaÁıes :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie})
					lGeraDoc := .F.
				Endif
				If Empty(QSD1->D1_ITEMCTA)
					conout("Item Conta(D1_ITEMCTA) s/ informaÁıes  Item :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie)
					Aadd(aMensag  , { QSD1-> D1_ITEM, "Item Conta(D1_ITEMCTA) s/ informaÁıes :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie})
					lGeraDoc := .F.
				Endif
				If Empty(QSD1->D1_CLVL)
					conout("Classe de Valor(D1_CLVL) s/ informaÁıes  Item :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie)
					Aadd(aMensag  , { QSD1-> D1_ITEM, "Classe de Valor(D1_CLVL) s/ informaÁıes :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie})
					lGeraDoc := .F.
				Endif
			Endif

			If Empty(QSD1->D1_ZZGRUPO)
				conout("Grupo Controladoria(D1_ZZGRUPO) s/ informaÁıes  Item :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie)
				Aadd(aMensag  , { QSD1-> D1_ITEM, "Grupo Controladoria(D1_ZZGRUPO) s/ informaÁıes :" + QSD1->D1_ITEM +  "  Doc :" + cDoc  + " Serie:"+ cSerie})
				lGeraDoc := .F.
			Endif

			lGeraDoc := Valida_Item(.F., REGRA_GERAL)

			If lGeraDoc
				If AllTrim(SF4->F4_DUPLIC) == "S" .Or. lFinanceiro
					If  Empty(SD1->D1_PEDIDO)
						conout("item nota fiscal sem numero Pedido de compras ")
						Aadd(aMensag  , { QSD1-> D1_ITEM, "item nota fiscal sem numero Pedido de compras "})
						lGeraDoc := .F.
					Else
						SC7->(dbSelectArea("SC7"))
						SC7->(dbSetOrder(1)) // C7_FILIAL+C7_NUM
						If  !SC7->( dbSeek( xFilial("SC7")  + SD1->D1_PEDIDO+SD1->D1_ITEMPC) )
							conout("Pedido de compras n„o localizado  Pedido :" + SD1->D1_PEDIDO +  "  iTEM :" + SD1->D1_ITEMPC )
							Aadd(aMensag  , { QSD1-> D1_ITEM, "Pedido de compras n„o localizado  Pedido :" + SD1->D1_PEDIDO +  "  iTEM :" + SD1->D1_ITEMPC })
							lGeraDoc := .F.
						Else
							If Empty(SF1->F1_COND)
								cCond := SC7->C7_COND
							EndIf
							If (SC7->C7_QUANT - SC7->C7_QUJE)  < SD1->D1_QUANT
								conout("Pedido de compras sem saldo Suficente  :" + SD1->D1_PEDIDO +  "  iTEM :" + SD1->D1_ITEMPC )
								Aadd(aMensag  , { QSD1-> D1_ITEM, "compras sem saldo Suficente  : " + SD1->D1_PEDIDO +  "  iTEM :" + SD1->D1_ITEMPC })
								lGeraDoc := .F.
							Endif
						EndIf
					EndIf
				EndIf
			EndIf
		Else
			cIdAdm		:= " "
			cCodprod	:= Posicione("SA5", 14, xFilial("SA5") + QSF1->(A2_COD + A2_LOJA) + ZNI->ZNI_PRODUT, "A5_PRODUTO")
			cGrpCont	:= "*"

			If lGeraDoc
				lGeraDoc := Valida_Item(.F., REGRA_GERAL)
			EndIf

			cCodprod	:= Posicione("SA5", 14, xFilial("SA5") + QSF1->(A2_COD + A2_LOJA) + ZNI->ZNI_PRODUT, "A5_PRODUTO")
			If Empty(cCodprod)
				cCodprod	:= cCodPrdZZI
			EndIf

			If Empty(cCodprod) .Or. cCodprod == Nil
				ConOut("Produto n„o possui amarraÁ„o na tabela Fornecedor x Produto (SA5). Verifique cadastro do produto : " + ZNI->ZNI_PRODUT)
				aAdd(aMensag, {"", "Produto sem amarraÁ„o com o Fornecedor - Verifique a tabela SA5 p/ o Produto : " + ZNI->ZNI_PRODUT})
				lGeraDoc := .F.
			EndIf

			If lGeraDoc
				If SF4->F4_DUPLIC == "S"
					ConOut("TES do item da nota fiscal gera financeiro. Esta nota precisar· ser informada manualmente ")
					aAdd(aMensag, { AllTrim(cCodprod), "TES do item da nota fiscal gera financeiro. Esta nota precisar· ser informada manualmente "})
					lGeraDoc := .F.
				ElseIf lFinanceiro
					ConOut("Existem informaÁıes financeiras na Tag <DUP> do XML. Esta nota precisar· ser informada manualmente ")
					aAdd(aMensag, { AllTrim(cCodprod), "Existem informaÁıes financeiras na Tag <DUP> do XML. Esta nota precisar· ser informada manualmente "})
					lGeraDoc := .F.
				EndIf
			EndIf
		EndIf

		If lGeraDoc
			nItem    :=  nItem + 1
			aLinha	 := {}

			If QSD1->SD1RECNO > 0

				//Aadd(aMensag  , { QSD1-> D1_ITEM, "OK"})
				aadd(aLinha, {"D1_FILIAL",	        SD1->D1_FILIAL	,             	NIL})
				aadd(aLinha, {"D1_ITEM",	        SD1->D1_ITEM	,             	NIL})
				aadd(aLinha, {'D1_COD',				SD1->D1_COD		, 	            NIL})
				aadd(aLinha, {'D1_QUANT',			SD1->D1_QUANT	,	            NIL})
				aadd(aLinha, {'D1_VUNIT',			SD1->D1_VUNIT	,		        NIL})
				aadd(aLinha, {'D1_TOTAL',			SD1->D1_TOTAL	,		        NIL})
				aadd(aLinha, {'D1_VALDESC',			SD1->D1_VALDESC	,		        NIL})
				aadd(aLinha, {'D1_LOCAL',			SD1->D1_LOCAL	,		        NIL})
				aAdd(aLinha, {'D1_TES',				cTes			,               NIL})
				aAdd(aLinha, {'D1_ZZGRUPO',			SD1->D1_ZZGRUPO	,				NIL})
				aAdd(aLinha, {'D1_CONTA',			SD1->D1_CONTA	,				NIL})
				aAdd(aLinha, {'D1_CC',				SD1->D1_CC		,				NIL})
				aAdd(aLinha, {'D1_ITEMCTA',			SD1->D1_ITEMCTA	,				NIL})
				aAdd(aLinha, {'D1_CLVL',			SD1->D1_CLVL	,				NIL})
				aAdd(aLinha, {'D1_ZZITAUX',			SD1->D1_ZZITAUX	,				NIL})
				aAdd(aLinha, {'D1_ZZOBS',			SD1->D1_ZZOBS	,				NIL})
				aadd(aLinha, {"LINPOS",				'D1_ITEM'		,				SD1->D1_ITEM})
			Else
				aadd(aLinha, {"D1_FILIAL",	        QSF1->ZNF_FILIAL,             NIL})
				aadd(aLinha, {'D1_ITEM',			StrZero(nItem,4) , 		      NIL})
				aadd(aLinha, {'D1_COD',				cCodprod ,	        	      NIL})
				aadd(aLinha, {'D1_QUANT',			nQtdItem ,		              NIL})
				aadd(aLinha, {'D1_VUNIT',			QSD1->ZNI_VUNCOM  ,	    	  NIL})
				aadd(aLinha, {'D1_TOTAL',			nQtdItem * QSD1->ZNI_VUNCOM,  NIL})
				aadd(aLinha, {'D1_VALDESC',			QSD1->ZNI_VDESC  ,	    	  NIL})
				aadd(aLinha, {'D1_LOCAL',			"02",	            		  NIL})
				aAdd(aLinha, {'D1_TES',				cTes,  				          NIL})
				aAdd(aLinha, {'D1_ZZDESCP',			QSD1->ZNI_DESC,		    	  NIL})
				aAdd(aLinha, {'D1_ZZGRUPO',			IIf(cGrpCont <> "*", cGrpCont, Posicione("SB1", 1, xFilial("SB1") + cCodprod, "B1_ZZGRUCT")) ,		              NIL})
				aAdd(aLinha, {'D1_CONTA',	    	cConta ,      	 		      NIL})
				aAdd(aLinha, {'D1_CC',				cCusto  ,			          NIL})
				aAdd(aLinha, {'D1_ITEMCTA',			cItemcta ,			          NIL})
				aAdd(aLinha, {'D1_CLVL',		    cClVl,	                      NIL})
				aAdd(aLinha, {'D1_ZZITAUX',		    QSD1->ZNI_ITEM,	              NIL})
				aAdd(aLinha, {'D1_ZZOBS',			cObs,				          NIL})
			EndIf

			aadd(aItens, aLinha)

		EndIf
		Return(lGeraDoc)

/*/{Protheus.doc} Valida_Item
Valida o Item, consistindo o produto e TES

@type function
@author Elizabete de Oliveira 
@since 23/09/2022
/*/
static function Valida_Item(lPlaca, cTpRegra)
	local lValida	 := .T.
	local lPedRateio := PedRateio()
	local aRegs 	 := {}

	aRegs := PesqConf()
	If aRegs[1] > 0
		ZZH->(dbGoto(aRegs[1]))
		cNatur := ZZH->ZZH_CODNAT
		If QSD1->SD1RECNO = 0
			If Empty(cNatur) .Or. Left(cNatur,1) == "*"
				cNatur	:= Posicione("SA2", 1, xFilial("SA2") + QSF1->(A2_COD + A2_LOJA), "A2_NATUREZ")
			EndIf
			If EMPTY(cNatur)
				conout("Natureza n„o informada - verifique tabela de configuraÁ„o do Grupo:" + cGrpCont)
				Aadd(aMensag  , {"", "Natureza n„o informada - verifique tabela de configuraÁ„o do Grupo :" + cGrpCont})
				lValida := .F.
			EndIf
		Else
			If Empty(cNatur) .Or. Left(cNatur,1) == "*"
				cNatur	:= Posicione("SA2", 1, xFilial("SA2") + QSF1->(A2_COD + A2_LOJA), "A2_NATUREZ")
			EndIf
		EndIf
		SED->(dbSetOrder(1))
		If SED->(dbSeek(xFilial("SED") + cNatur))
			If SED->ED_MSBLQL == '1'
				conout("Natureza bloqueada - verifique cadastro da natureza:" + cNatur )
				Aadd(aMensag  , {"", "Natureza bloqueada - verifique cadastro da natureza:" + cNatur})
				lValida := .F.
			EndIf
		Else
			conout("Natureza n„o cadastrada - verifique cadastro da natureza:" + cNatur )
			Aadd(aMensag  , {"", "Natureza n„o cadastrada - verifique cadastro da natureza:" + cNatur})
			lValida := .F.
		EndIf
		If !lPlaca
			If QSD1->SD1RECNO = 0
				cConta		:= ZZH->ZZH_CONTA
				cCusto		:= ZZH->ZZH_CC
				cItemCta	:= ZZH->ZZH_ITEMCT
				cClVl		:= ZZH->ZZH_CLVL
			Else
				cConta		:= QSD1->D1_CONTA
				cCusto		:= QSD1->D1_CC
				cItemCta	:= QSD1->D1_ITEMCTA
				cClVl		:= QSD1->D1_CLVL
			EndIf
			if !lPedRateio // Inclus„o referente ao chamado #110011 - Eduarda Menezes.
				If EMPTY(cConta)
					If QSD1->SD1RECNO = 0
						conout("Conta Cont·bil n„o informada - verifique tabela de configuraÁ„o do Grupo: " + cGrpCont)
						Aadd(aMensag  , {"", "Conta Cont·bil n„o informada - verifique tabela de configuraÁ„o do Grupo : " + cGrpCont})
					Else
						conout("Conta Cont·bil n„o informada - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9))
						Aadd(aMensag  , {"", "Conta Cont·bil n„o informada - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9)})
					EndIf
					lValida := .F.
				Else
					CT1->(dbSetOrder(1))
					If CT1->(dbSeek(xFilial("CT1") + cConta))
						If CT1->CT1_BLOQ == '1'
							conout("Conta bloqueada - verifique cadastro de contas :" + cConta )
							Aadd(aMensag  , {"", "Conta bloqueada - verifique cadastro de contas:" + cConta})
							lValida := .F.
						EndIf
					Else
						conout("Conta n„o cadastrada - verifique cadastro de contas :" + cConta)
						Aadd(aMensag  , {"", "Conta n„o cadastrada - verifique cadastro de contas:" + cConta})
						lValida := .F.
					EndIf
				EndIf
				If EMPTY(cCusto)
					If QSD1->SD1RECNO = 0
						conout("Centro de Custos n„o informado - verifique tabela de configuraÁ„o do Grupo: " + cGrpCont)
						Aadd(aMensag  , {"", "Centro de Custos n„o informado - verifique tabela de configuraÁ„o do Grupo: " + cGrpCont})
					Else
						conout("Centro de Custos n„o informado - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9))
						Aadd(aMensag  , {"", "Centro de Custos n„o informado - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9)})
					EndIf
					lValida := .F.
				Else
					CTT->(dbSetOrder(1))
					If CTT->(dbSeek(xFilial("CTT") + cCusto))
						If CTT->CTT_BLOQ == '1'
							conout("Centro de Custos bloqueado - verifique cadastro de C.Custos:" + cCusto )
							Aadd(aMensag  , {"", "Centro de Custos bloqueado - verifique cadastro de C.Custos:" + cCusto})
							lValida := .F.
						EndIf
					Else
						conout("Centro de Custos n„o cadastrado - verifique cadastro de C.Custos:" + cCusto)
						Aadd(aMensag  , {"", "Centro de Custos n„o cadastrado - verifique cadastro de C.Custos:" + cCusto})
						lValida := .F.
					EndIf
				EndIf

				If EMPTY(cItemCta)
					If QSD1->SD1RECNO = 0
						conout("Item Conta n„o informada - verifique tabela de configuraÁ„o do Grupo: " + cGrpCont)
						Aadd(aMensag  , {"", "Item Conta n„o informada - verifique tabela de configuraÁ„o do Grupo: " + cGrpCont})
					Else
						conout("Item Conta n„o informada - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9))
						Aadd(aMensag  , {"", "Item Conta n„o informada - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9)})
					EndIf
					lValida := .F.
				Else
					CTD->(dbSetOrder(1))
					If CTD->(dbSeek(xFilial("CTD") + cItemCta))
						If CTD->CTD_BLOQ == '1'
							conout("Item Conta bloqueada - verifique cadastro de Item Conta:" + cItemCta )
							Aadd(aMensag  , {"", "Item Conta bloqueada - verifique cadastro de Item Conta:" + cItemCta})
							lValida := .F.
						EndIf
					Else
						conout("Item Conta n„o cadastrada - verifique cadastro de Item Conta:" + cItemCta)
						Aadd(aMensag  , {"", "Item Conta n„o cadastrada - verifique cadastro de Item Conta:" + cItemCta})
						lValida := .F.
					EndIf
				EndIf

				If EMPTY(cClVl)
					If QSD1->SD1RECNO = 0
						conout("Classe de Valor n„o informada - verifique tabela de configuraÁ„o do Grupo:" + cGrpCont)
						Aadd(aMensag  , {"", "Classe de Valor n„o informada - verifique tabela de configuraÁ„o do Grupo :" + cGrpCont})
					Else
						conout("Classe de Valor n„o informada - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9))
						Aadd(aMensag  , {"", "Classe de Valor n„o informada - verifique os itens da Nota: " + SubStr(QSD1->ZNI_CHAVE,26,9)})
					EndIf
					lValida := .F.
				Else
					CTH->(dbSetOrder(1))
					If CTH->(dbSeek(xFilial("CTH") + cClVl))
						If CTH->CTH_BLOQ == '1'
							conout("Classe de Valor bloqueada - verifique cadastro de Classe de Valor:" + cClVl )
							Aadd(aMensag  , {"", "Classe de Valor bloqueada - verifique cadastro de Classe de Valor:" + cClVl})
							lValida := .F.
						EndIf
					Else
						conout("Classe de Valor n„o cadastrada - verifique cadastro de Classe de Valor:" + cClVl)
						Aadd(aMensag  , {"", "Classe de Valor n„o cadastrada - verifique cadastro de Classe de Valor:" + cClVl})
						lValida := .F.
					EndIf
				EndIf

				If cTpRegra == ABASTECIMENTO
					If EMPTY(ZZH->ZZH_CONDPA)
						conout("Cond. Pagto. em branco - verifique cadastro de configuraÁ„o de TES.")
						Aadd(aMensag  , {"", "Cond. Pagto. em branco - verifique cadastro de configuraÁ„o de TES."})
						lValida := .F.
					elseIf Empty(SF1->F1_COND)
						cCond := ZZH->ZZH_CONDPA
						SE4->(dbSetOrder(1))
						If SE4->(dbSeek(xFilial("SE4") + ZZH->ZZH_CONDPA))
							If SE4->E4_MSBLQL == '1'
								conout("Cond. Pagto. " + allTrim(ZZH->ZZH_CONDPA) + " bloqueada - verifique cadastro de configuraÁ„o de TES.")
								Aadd(aMensag  , {"", "Cond. Pagto. " + allTrim(ZZH->ZZH_CONDPA) + " bloqueada - verifique cadastro de configuraÁ„o de TES."})
								lValida := .F.
							EndIf
						Else
							conout("Cond. Pagto. " + allTrim(ZZH->ZZH_CONDPA) + " n„o existe - verifique cadastro de configuraÁ„o de TES.")
							Aadd(aMensag  , {"", "Cond. Pagto. " + allTrim(ZZH->ZZH_CONDPA) + " n„o existe - verifique cadastro de configuraÁ„o de TES."})
							lValida := .F.
						EndIf
					endIf
				EndIf
			EndIf
		EndIf
	Else
		If !Empty(cIdAdm)
			cDscAdm := IIF(cIdAdm == "1", "CTF",;
				IIF(cIdAdm == "2", "REPOM",;
				IIF(cIdAdm == "3", "TICKET",;
				IIF(cIdAdm == "4", "AMBIPAR FLEX",;
				IIF(cIdAdm == "5", "AMBIPAR CARGO", "")))))
			cMensag	:= "ConfiguraÁ„o p/ o Grupo/Empresa/Adm n„o encontrada - verifique configuraÁ„o : Grupo:" + cGrpCont + " Empresa:" + cCodEmp + " Adm:" + cDscAdm
		else
			cMensag := "ConfiguraÁ„o p/ o Grupo/Empresa n„o encontrada - verifique configuraÁ„o : Grupo:" + cGrpCont + " Empresa:" + cCodEmp
		endif
		conout(cMensag)
		Aadd(aMensag  , {"", cMensag})
		lValida := .F.
	EndIf

	If aRegs[2] > 0
		ZZI->(dbGoto(aRegs[2]))
		If QSD1->SD1RECNO = 0
			If EMPTY(ZZI->ZZI_COD)
				conout("Produto n„o informado - verifique tabela de configuraÁ„o do Grupo:" + cGrpCont + " NCM: " + cNcm )
				Aadd(aMensag  , {"", "Produto n„o informado - verifique tabela de configuraÁ„o do Grupo:" + cGrpCont + " NCM: " + cNcm})
				lValida := .F.
			Else
				If Left(ZZI->ZZI_COD,1) <> "*"
					cCodprod	:= ZZI->ZZI_COD
					cCodPrdZZI	:= ZZI->ZZI_COD
				EndIf
			EndIf
		Else
			cCodprod	:= QSD1->D1_COD
			cCodPrdZZI	:= QSD1->D1_COD
		EndIf
		SB1->(dbSetOrder(1)) // B2_FILIAL+B2_PRODUTO
		If SB1->(dbSeek(xFilial("SB1") + cCodprod))
			If SB1->B1_MSBLQL == '1'
				conout("Produto bloqueado - verifique cadastro do produto :" + cCodprod)
				Aadd(aMensag  , {"", "Produto bloqueado - verifique cadastro do produto :" + cCodprod})
				lValida := .F.
			EndIf
			If allTrim(SB1->B1_ZZGRUCT) != allTrim(ZZI->ZZI_GRUPO) .And. allTrim(ZZI->ZZI_GRUPO) <> "*"
				conout("O produto " + allTrim(SB1->B1_COD) + " [grupo controladoria: " + allTrim(SB1->B1_ZZGRUCT) + "] n„o pertence ao grupo de controladoria " + allTrim(ZZI->ZZI_GRUPO))
				Aadd(aMensag  , {"", "O produto " + allTrim(SB1->B1_COD) + " [grupo controladoria: " + allTrim(SB1->B1_ZZGRUCT) + "] n„o pertence ao grupo de controladoria " + allTrim(ZZI->ZZI_GRUPO)})
				lValida := .F.
			EndIf
		Else
			conout("Produto n„o encontrado - verifique cadastro do produto :" + cCodprod)
			Aadd(aMensag  , {"", "Produto n„o encontrado - verifique cadastro do produto :" + cCodprod})
			lValida	:= .F.
		EndIf
		// EndIf
	else
		If !Empty(cIdAdm)
			cDscAdm	:= IIF(cIdAdm == "1", "CTF",;
				IIF(cIdAdm == "2", "REPOM",;
				IIF(cIdAdm == "3", "TICKET",;
				IIF(cIdAdm == "4", "AMBIPAR FLEX",;
				IIF(cIdAdm == "5", "AMBIPAR CARGO", "")))))
			cMensag	:= "ConfiguraÁ„o p/ o Grupo/Empresa/Adm/NCM n„o encontrada - verifique configuraÁ„o : Grupo:" + cGrpCont + " Empresa:" + cCodEmp + " Adm:" + cDscAdm + " Ncm:" + cNcm
		else
			cMensag := "ConfiguraÁ„o p/ o Grupo/Empresa n„o encontrada - verifique configuraÁ„o : Grupo:" + cGrpCont + " Empresa:" + cCodEmp + " Ncm:" + cNcm
		endif
		conout(cMensag)
		Aadd(aMensag, {"", cMensag})
		lValida := .F.
	EndIf

	If aRegs[3] > 0
		ZZL->(dbGoto(aRegs[3]))
		cTes := ZZL->ZZL_TES
		If (Empty(cTes))		// Se vazio È porque o ncn n„o est· na regra grupo e deve ser processado em outra regra
			conout("Tes N„o localizada na tabela de Sugest„o Grupo:"  + cGrpCont + "  Doc :" + cDoc  + " Serie:"+ cSerie)
			Aadd(aMensag  , { QSD1-> D1_ITEM, "Tes N„o localizada na tabela de Sugest„o Grupo:"  + cGrpCont + "  item:" + SD1->D1_ITEM})
			lValida	:= .F.
		Else
			SF4->(dbSelectArea("SF4"))
			SF4->(dbSetOrder(1)) // B2_FILIAL+B2_PRODUTO
			If SF4->( dbSeek( xFilial("SF4") + cTes ) )
				If SF4->F4_MSBLQL == '1'
					conout("Tes Bloqueada - Verifique Cadastro Tes :" + cTes +  "  Doc :" + QSF1->F1_DOC  + " Serie:"+ QSF1->F1_SERIE)
					Aadd(aMensag  , {QSD1-> D1_ITEM, "Tes Bloqueada - Verifique Cadastro Tes :" + cTes + "  Doc :" + QSF1->F1_DOC  + " Serie:"+ QSF1->F1_SERIE})
					lValida	:= .F.
				Endif
			Else
				conout("Tes N„o Cadastrada - Verifique Cadastro Tes :" + cTes +  "  Doc :" + QSF1->F1_DOC  + " Serie:"+ QSF1->F1_SERIE)
				Aadd(aMensag  , {QSD1-> D1_ITEM, "Tes N„o Cadastrada - Verifique Cadastro Tes :" + cTes + "  Doc :"+ QSF1->F1_DOC  + " Serie:"+ QSF1->F1_SERIE})
				lValida	:= .F.
			EndIf
		EndIf
	Else
		If !Empty(cIdAdm)
			cDscAdm	:= IIF(cIdAdm == "1", "CTF",;
				IIF(cIdAdm == "2", "REPOM",;
				IIF(cIdAdm == "3", "TICKET",;
				IIF(cIdAdm == "4", "AMBIPAR FLEX",;
				IIF(cIdAdm == "5", "AMBIPAR CARGO", "")))))
			cMensag	:= "Tes n„o localizada na configuraÁ„o do Grupo/Empresa/Adm/NCM - verifique configuraÁ„o : Grupo:" + cGrpCont + " Empresa:" + cCodEmp + " Adm:" + cDscAdm + " Ncm:" + cNcm
		else
			cMensag := "Tes n„o localizada na configuraÁ„o do Grupo/Empresa/NCM - verifique configuraÁ„o : Grupo:" + cGrpCont + " Empresa:" + cCodEmp + " Ncm:" + cNcm
		endif

		conout(cMensag)
		Aadd(aMensag, {"", cMensag})
		lValida := .F.
	EndIf
Return lValida


/*/{Protheus.doc} Grvlog
Realiza a gravaÁ„o do Log de processamento

@type 	function
@author Roberto Velasco / Marcos Bortoluci
@since 	23/08/2022
/*/
static function Grvlog()
	local nZ := 0

	ZLG->(dbSelectArea("ZLG"))
	ZLG->(dbSetOrder(1))
	If  ZLG->( dbSeek(cFilNFe + cChaveNfe))
		While !ZLG->( Eof() ) .and. ZLG->ZLG_FILIAL == cFilNFe .and. ZLG->ZLG_CHAVE = cChaveNfe
			If ZLG->(RecLock("ZLG",.F.))
				ZLG->(DbDelete())
				ZLG->(MsUnLock())
			Endif
			ZLG->( dbSkip() )
		Enddo
	Endif

	for nZ := 1 to Len(aMensag)
		ZLG->(dbSelectArea("ZLG"))
		ZLG->(dbSetOrder(1))
		if ZLG->(RecLock("ZLG",.T.))
			ZLG->ZLG_FILIAL  := cFilNFe
			ZLG->ZLG_CHAVE   := cChaveNfe
			ZLG->ZLG_ITEM 	 := aMensag[nZ][01]
			ZLG->ZLG_ZZMSGR  := aMensag[nZ][02]
			ZLG->ZLG_USER    :=  cUSERnam
			ZLG->ZLG_DATA    := date()
			ZLG->ZLG_HORA    := Time()
			ZLG->ZLG_ZZDTEM  := dDtemis
			ZLG->ZLG_ZZMSGC  := iif(lGeraDoc,"Importado","Erro")
			ZLG->(MsUnLock())
		endIf
	next

	if lSemItens
		cCodLeg := '4' // NF-e sem XML ou sem itens armazenado
	elseIf lGeraDoc
		cCodLeg := '2' // LanÁamento efetuado com sucesso
	else
		cCodLeg := '3' // Erro no processamento
	EndIf

	ZNF->(dbSelectArea("ZNF"))
	ZNF->(dbSetOrder(1))
	If ZNF->( dbSeek(cFilNFe   + cChaveNfe) )
		ZNF->(RecLock("ZNF",.F.))
		ZNF->ZNF_ZZSTNF    := cCodLeg
		If  lGeraDoc
			ZNF->ZNF_DOC       := Substr(cChaveNfe,26,9)
			ZNF->ZNF_SERIE     := Substr(cChaveNfe,23,3)
			ZNF->ZNF_FORNECE   := cClifor
			ZNF->ZNF_LOJA      := cLojafor
		Endif
		ZNF->(MsUnLock())
	Endif

	aMensag		:= {}
	lGeraDoc	:= .T.
	lSemItens	:= .F.
	cCodLeg		:= ''
return()


/*/{Protheus.doc} PesqConf
Pesquisa as configuraÁıes conforme grupo/Empresa atrelada ao cen·rio Fiscal da Ambipar

@type function
@author Roberto Velasco / Marcos Bortoluci / Elizabete de Oliveira
@since 23/08/2022
/*/
static function PesqConf()
	Local nRegZZH := 0, nRegZZI := 0, nRegZZL := 0

	cCFOP :=  Iif(Substr(QSD1->ZNI_CFOP,1,1) == "5", QSD1->ZNI_CFOP , Iif(Substr(QSD1->ZNI_CFOP,1,1) == "6", "5" + Substr(QSD1->ZNI_CFOP,2,3),Iif(Substr(QSD1->ZNI_CFOP,1,1) = "7", "5" + Substr(QSD1->ZNI_CFOP,2,3),"    ")))

	cQuery	:= " SELECT ZZG_FILIAL, ZZG_ESPECI, ZZG_GRUPO, ZZH_CRPISC,ZZH_CODEMP, ZZH_EXCEMP,ZZI_NCM, "+cEOL
	cQuery	+= " ZZI_EXCNCM,ZZJ_CFOP ,ZZJ_EXCCF,ZZK_CSTICM,ZZK_EXCST,ZZL_TES, ZZH.R_E_C_N_O_ AS REGZZH, "+cEOL
	cQuery	+= " ZZI.R_E_C_N_O_ AS REGZZI, ZZL.R_E_C_N_O_ AS REGZZL "+cEOL

	cQuery	+= " FROM "+RetSqlName("ZZG")+ " ZZG        " + cEOL

	cQuery	+= " INNER  JOIN "+RetSqlName("ZZH")+ " ZZH      "+cEOL
	cQuery	+= "  ON ZZH_FILIAL = '"+xFilial("ZZH")+"'      "+cEOL
	cQuery	+= " AND ZZH_ESPECI  = ZZG_ESPECI               "+cEOL		// EMPRESA
	cQuery	+= " AND ZZH_GRUPO   = ZZG_GRUPO                "+cEOL
	cQuery	+= "  AND ZZH_CODEMP IN ('"+Xfilial("ZNF")+"','*')           "+cEOL
	cQuery	+= " AND ZZH.D_E_L_E_T_ = ''                    "+cEOL

	cQuery	+= " INNER  JOIN "+RetSqlName("ZZI")+ " ZZI      "+cEOL
	cQuery	+= "  ON ZZI_FILIAL  = '"+xFilial("ZZI")+"'     "+cEOL
	cQuery	+= " AND ZZI_ESPECI  = ZZG_ESPECI               "+cEOL
	cQuery	+= " AND ZZI_GRUPO   = ZZG_GRUPO                "+cEOL		// NCM
	cQuery	+= " AND ZZI_CODEMP  = ZZH_CODEMP               "+cEOL
	cQuery	+= " AND ZZI_CRPISC  = ZZH_CRPISC               "+cEOL
	cQuery	+= " AND ZZI.D_E_L_E_T_ = ''                    "+cEOL

	cQuery	+= " INNER  JOIN "+RetSqlName("ZZJ")+ " ZZJ      "+cEOL
	cQuery	+= "  ON ZZJ_FILIAL = '"+xFilial("ZZJ")+"'      "+cEOL
	cQuery	+= " AND ZZJ_ESPECI  = ZZG_ESPECI               "+cEOL
	cQuery	+= " AND ZZJ_GRUPO   = ZZG_GRUPO                "+cEOL		// CFOP
	cQuery	+= " AND ZZJ_CODEMP  = ZZH_CODEMP               "+cEOL
	cQuery	+= " AND ZZJ_CRPISC  = ZZH_CRPISC               "+cEOL
	cQuery	+= " AND ZZJ_NCM     = ZZI_NCM                  "+cEOL
	cQuery	+= " AND ZZJ.D_E_L_E_T_ = ''                    "+cEOL

	cQuery	+= " INNER  JOIN "+RetSqlName("ZZK")+ " ZZK      "+cEOL
	cQuery	+= "  ON ZZK_FILIAL = '"+xFilial("ZZK")+"'      "+cEOL
	cQuery	+= " AND ZZK_ESPECI  = ZZG_ESPECI               "+cEOL
	cQuery	+= " AND ZZK_GRUPO   = ZZG_GRUPO                "+cEOL		// CST
	cQuery	+= " AND ZZK_CODEMP  = ZZH_CODEMP               "+cEOL
	cQuery	+= " AND ZZK_CRPISC  = ZZH_CRPISC               "+cEOL
	cQuery	+= " AND ZZK_NCM     = ZZI_NCM                  "+cEOL
	cQuery	+= " AND ZZK_CFOP    = ZZJ_CFOP                 "+cEOL
	cQuery	+= " AND ZZK.D_E_L_E_T_ = ''                    "+cEOL

	cQuery	+= " INNER  JOIN "+RetSqlName("ZZL")+ " ZZL      "+cEOL
	cQuery	+= "  ON ZZL_FILIAL  = '"+xFilial("ZZL")+"'     "+cEOL
	cQuery	+= " AND ZZL_ESPECI  = ZZG_ESPECI               "+cEOL
	cQuery	+= " AND ZZL_GRUPO   = ZZG_GRUPO                "+cEOL		// TES
	cQuery	+= " AND ZZL_CODEMP  = ZZH_CODEMP               "+cEOL
	cQuery	+= " AND ZZL_CRPISC  = ZZH_CRPISC               "+cEOL
	cQuery	+= " AND ZZL_NCM     = ZZI_NCM                  "+cEOL
	cQuery	+= " AND ZZL_CFOP    = ZZJ_CFOP                 "+cEOL
	cQuery	+= " AND ZZL_CSTICM  = ZZK_CSTICM               "+cEOL
	cQuery	+= " AND ZZL.D_E_L_E_T_ = ''                    "+cEOL

	cQuery	+= " WHERE " + cEOL
	cQuery	+= " ZZG_FILIAL         = '"+xFilial("ZZK")+"'  "+cEOL
	cQuery	+= " AND  ZZG_GRUPO     = '"+cGrpCont+"'        "+cEOL
	cQuery  += " AND  ZZG_ESPECI = '"+cEspecie+"'"+cEOL
	If Empty(cGrpCont) .Or. cGrpCont == "*"
		cQuery	+= " AND  LTRIM(RTRIM(ZZH_CRPISC)) = ''" + cEOL
	Else
		cQuery	+= " AND  LTRIM(RTRIM(ZZH_CRPISC)) IN('"+cIdAdm+"')" + cEOL
	EndIf
	cQuery	+= " AND ZZG.D_E_L_E_T_ = ''                    "+cEOL

	cQuery	+= " GROUP BY ZZG_FILIAL, ZZH_CODEMP, ZZG_GRUPO, ZZH_CRPISC, ZZH_EXCEMP, "+cEOL
	cQuery	+= "  ZZI_NCM, ZZI_EXCNCM, ZZJ_CFOP, ZZJ_EXCCF, ZZK_CSTICM, ZZK_EXCST,   "+cEOL
	cQuery	+= "  ZZG_ESPECI, ZZL_TES, ZZH.R_E_C_N_O_, ZZI.R_E_C_N_O_, ZZL.R_E_C_N_O_  "+cEOL

	cQuery	+= "  ORDER BY ZZG_FILIAL,ZZH_CODEMP DESC, ZZG_GRUPO, ZZH_CRPISC, ZZH_EXCEMP,  "+cEOL
	cQuery	+= "  ZZI_NCM DESC, ZZI_EXCNCM, ZZJ_CFOP DESC, ZZJ_EXCCF DESC, ZZK_CSTICM DESC, ZZK_EXCST DESC "

	TcQuery cQuery New  Alias "QZZG"

	QZZG->(DbSelectArea("QZZG"))
	While   QZZG->(!Eof())
		If	Alltrim(QZZG->ZZG_ESPECI) == Alltrim(cEspecie)
			If	Alltrim(QZZG->ZZG_GRUPO) == Alltrim(cGrpCont) .Or. Empty(QZZG->ZZH_CRPISC)
				If	((Substr(QZZG->ZZH_CODEMP,1,2) == Alltrim(cCodEmp) .AND. Substr(QZZG->ZZH_CODEMP,1,5) == Xfilial("ZNF")) .OR. Alltrim(QZZG->ZZH_CODEMP) == '*')
					If	(Substr(QZZG->ZZH_EXCEMP,1,2) <> cCodEmp) .AND. (Substr(QZZG->ZZH_EXCEMP,1,5) <> Xfilial("ZNF"))
						nRegZZH := QZZG->REGZZH
						If	(Alltrim(QZZG->ZZI_NCM) == Alltrim(cNCM) .OR. Alltrim(QZZG->ZZI_NCM)== '*')
							If	(Alltrim(QZZG->ZZI_EXCNCM) <> Alltrim(cNCM))
								nRegZZI := QZZG->REGZZI
								If	(Alltrim(QZZG->ZZJ_CFOP) == Alltrim(cCFOP) .OR. Alltrim(QZZG->ZZJ_CFOP) == '*' )
									If 	(Alltrim(QZZG->ZZJ_EXCCF) <> Alltrim(cCFOP))
										If	((Alltrim(QZZG->ZZK_CSTICM) == Alltrim(QSD1->ZNI_ICMCST) .OR. Alltrim(QZZG->ZZK_CSTICM) == '*' ) .OR. ;
												(Alltrim(QZZG->ZZK_CSTICM) == Alltrim(QSD1->ZNI_CSOSN)))
											If !empty(QZZG->ZZL_TES)
												nRegZZL := QZZG->REGZZL
												exit
											Endif
										Endif
									Endif
								Endif
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif

		QZZG->(dbskip())
	EndDo

	If Select("QZZG") > 0
		QZZG->(DbCloseArea())
	Endif
Return({nRegZZH, nRegZZI, nRegZZL})


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±≥FunÁ„o    PesqPlac     ≥ Autor ≥Roberto Velasco     ≥ Data ≥25/05/2022≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina pesquisa placa infcpl do xml (zng)               	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ Motivo da Alteracao                             ≥±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function PesqPlac(cZNFInfcpl)
	local ny  ,nx
	local cRetPlacas     	:= ''

	DEFAULT cZNFInfcpl		:= ''

	For Nx:=1 to    LEN(Alltrim(cZNFInfcpl))      //QSF1->ZNF_INFCPL
		cDadospla := Upper(Substr(cZNFInfcpl, nX, 5))
		If  cDadospla == "PLACA"
			cAuxil  :=  Alltrim(Substring(cZNFInfcpl, nX+5, 14))

			nRetorno:= ''

			For Ny:=1 to    LEN(cAuxil)

				If    IsAlpha( SubStr(cAuxil, NY, 1) ) .and.  len(nRetorno)   <=  3
					nRetorno :=     nRetorno  + SubStr(cAuxil, NY, 1)
				Else
					If      len(nRetorno)     =     3
						if 	 SubStr(cAuxil, NY, 1)  =   '-'
							nRetorno :=     nRetorno  + SubStr(cAuxil, NY, 1)
							Ny += 1
						else
							nRetorno :=   nRetorno +  "-"   + SubStr(cAuxil, NY, 1)
							Ny += 1
						Endif
					Endif
				Endif

				If len(nRetorno)   >  3 .and. ;
						(IsDigit (SubStr(cAuxil, NY, 1)) .or.   IsAlpha( SubStr(cAuxil, NY, 1) ))
					nRetorno :=     nRetorno  + SubStr(cAuxil, NY, 1)
				Endif

				iF len(nRetorno)   = 8
					cRetPlacas     := nRetorno + ','
					Exit
				Endif
			next

			nx := nx+7
		EndIf
	next

	// Remove a ˙ltima vÌrgula:
	if right(allTrim(cRetPlacas), 1) == ","
		cRetPlacas := subStr(cRetPlacas, 1, len(cRetPlacas) - 1)
	endIf

Return(cRetPlacas)


static function AjustaSX1(cPerg)
	U_ZZPUTSX1(cPerg, "01" , "Data de Emiss„o de ?"  	, "Data de Emiss„o de ?" , "Data de Emiss„o de ?"     ,"mv_ch1" ,"D",08,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR01","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "02" , "Data de Emiss„o atÈ ?" 	, "Data de Emiss„o atÈ ?", "Data de Emiss„o atÈ ?"    ,"mv_ch2" ,"D",08,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR02","","","","","","","","","","","","","","","","")

	U_ZZPUTSX1(cPerg, "03" , "Chave Nfe de    ?"  		, "Chave Nfe de    ?"	 , "Chave Nfe de    ?"  	  ,"mv_ch3" ,"C",44,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR02","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "04" , "Chave Nfe AtÈ   ?"  		, "Chave Nfe AtÈ   ?"	 , "Chave Nfe AtÈ   ?" 	      ,"mv_ch4" ,"C",44,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR03","","","","","","","","","","","","","","","","")

	U_ZZPUTSX1(cPerg, "05" , "Cod. Fornec  de ?"  		, "Cod. Fornec  de ?" 	 , "Cod. Fornec  de ?" 		  ,"mv_ch5" ,"C",08,0,0,"G",/*"Valid Param"*/,"SA2" ,"","","MV_PAR05","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "06" , "Loja Fornec  de ?"  		, "Loja Fornec  de ?" 	 , "Loja Fornec  de ?" 		  ,"mv_ch6" ,"C",04,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR06","","","","","","","","","","","","","","","","")

	U_ZZPUTSX1(cPerg, "07" , "Cod. Fornec AtÈ ?"  		, "Cod. Fornec  AtÈ ?" 	 , "Cod. Fornec AtÈ ?" 		  ,"mv_ch7" ,"C",08,0,0,"G",/*"Valid Param"*/,"SA2" ,"","","MV_PAR07","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "08" , "Loja Fornec AtÈ ?"  		, "Loja Fornec  AtÈ ?" 	 , "Loja Fornec AtÈ ?" 		  ,"mv_ch8" ,"C",04,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR08","","","","","","","","","","","","","","","","")

	U_ZZPUTSX1(cPerg, "09" , "Doc   de        ?"  		, "Doc   de        ?" 	 ,  "Doc   de       ?"  	  ,"mv_ch9" ,"C",09,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR09","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "10" , "Serie de        ?"  		, "Serie de        ?" 	 ,  "Serie de       ?" 	      ,"mv_cha" ,"C",03,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR10","","","","","","","","","","","","","","","","")

	U_ZZPUTSX1(cPerg, "11" , "Doc   AtÈ       ?"  		, "Doc   de        ?" 	 ,  "Doc   AtÈ      ?"  	  ,"mv_chb" ,"C",09,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR11","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "12" , "Serie AtÈ       ?"  		, "Serie de        ?" 	 ,  "Serie AtÈ      ?" 	      ,"mv_chc" ,"C",03,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR12","","","","","","","","","","","","","","","","")

	U_ZZPUTSX1(cPerg, "13" , "CNPJ de         ?"  		, "CNPJ de         ?"	 , "CNPJ de         ?" 	      ,"mv_chd" ,"C",14,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR13","","","","","","","","","","","","","","","","")
	U_ZZPUTSX1(cPerg, "14" , "CNPJ AtÈ        ?"  		, "Chave Nfe AtÈ   ?"	 , "Chave Nfe AtÈ   ?" 	      ,"mv_che" ,"C",14,0,0,"G",/*"Valid Param"*/,""    ,"","","MV_PAR14","","","","","","","","","","","","","","","","")

	//U_ZZPUTSX1(cPerg, "15" , "Tipo Pagamento  ?"        , "Tipo Pagamento  ?"    , "Tipo Pagamento  ?"        ,"mv_chf", "N",01,0,2,"C",/*"Valid Param"*/,""    ,"","","mv_par15","Boleto","","","","Deposito","","","","","","","","","","","")
Return



Static Function ProcNFSF1(aMensag)

	Local cQuery	:= ""

	cQuery	:= "SELECT DISTINCT SF1.F1_DOC, SF1.F1_SERIE"
	cQuery	+= "   FROM " + RetSQLName("SF1") + " SF1"
	cQuery	+= "        INNER JOIN " + RetSQLName("SD1") + " SD1"
	cQuery	+= "           ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE"
	cQuery	+= "              AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA AND SD1.D_E_L_E_T_ <> '*'"
	cQuery	+= "        INNER JOIN " + RetSQLName("SA2") + " SA2"
	cQuery	+= "           ON SA2.A2_FILIAL = '" + xFilial("SA2") + "'" + " AND SA2.A2_COD = SF1.F1_FORNECE AND SA2.A2_LOJA = SF1.F1_LOJA"
	cQuery	+= "              AND SA2.D_E_L_E_T_ <> '*'"
	cQuery	+= "   WHERE "
	cQuery	+= "         SF1.F1_FILIAL = '" + xFilial("SF1") + "'"
	cQuery	+= "         AND SF1.F1_STATUS = ' '"
	cQuery	+= "         AND SF1.F1_DTDIGIT >= '" + DToS(mv_par01) + "'"
	cQuery	+= "         AND SF1.F1_DTDIGIT <= '" + DToS(mv_par02) + "'"
	cQuery	+= "         AND F1_ESPECIE = 'SPED'"
	cQuery	+= "         AND SF1.D_E_L_E_T_ <> '*'"
	cQuery	+= "         AND SF1.F1_SERIE + SF1.F1_DOC NOT IN"
	cQuery	+= "                                             (SELECT SUBSTRING(ZNF_CHAVE,2,12)"
	cQuery	+= "                                                     FROM " + RetSQLName("ZNF") + " ZNF"
	cQuery	+= "                                                     WHERE ZNF.ZNF_FILIAL = SF1.F1_FILIAL"
	cQuery	+= "                                                           AND SUBSTRING(ZNF.ZNF_CHAVE,23,12) = SF1.F1_SERIE + SF1.F1_DOC"
	cQuery	+= "                                                           AND ZNF.D_E_L_E_T_ <> '*'"
	cQuery	+= "                                                           AND ZNF.ZNF_CNPJ = SA2.A2_CGC)"

	If Select("QRYPROC") > 0
		QRYPROC->(DbCloseArea())
	EndIf

	TcQuery cQuery New  Alias "QRYPROC"

	DbSelectArea("QRYPROC")
	QRYPROC->(DbGoTop())

	Do While !QRYPROC->(EoF())
		ConOut("NF " + QRYPROC->F1_DOC + " n„o foi lanÁada pelo Monitor, n„o È possÌvel automatizar a classificaÁ„o.")
		aAdd(aMensag, {"", "NF " + QRYPROC->F1_DOC + " n„o foi lanÁada pelo Monitor, n„o È possÌvel automatizar a classificaÁ„o."})
		QRYPROC->(DbSkip())
	Enddo

	QRYPROC->(DbCloseArea())

Return Nil

/*/{Protheus.doc} PedRateio
Pesquisa se a nota possui Pedido de compra informado.
E se o Pedido possui Rateio geral ou por linha.

@type 	function
@author Eduarda Menezes
@since 	01/03/2024
/*/
Static function PedRateio()
	local lRet := .F.

	If !Empty(cDocPre)
		SC7->(dbSelectArea("SC7"))
		SC7->(dbSetOrder(1)) // C7_FILIAL+C7_NUM
		If  !SC7->( dbSeek( xFilial("SC7")  + SD1->D1_PEDIDO+SD1->D1_ITEMPC) )
			lRet := .F.
		else
			// Rateio no Item do Pedido
			if !Empty(SC7->C7_CC)

				cConta    := SC7->C7_CONTA
				cCusto	  := SC7->C7_CC
				cItemCta  := SC7->C7_ITEMCTA
				cClVl	  := SC7->C7_CLVL
				lRet 	  := .T.
			else
				// Rateio Geral
				SCH->(dbSelectArea("SCH"))
				SCH->(dbSetOrder(2)) //CH_FILIAL+CH_PEDIDO+CH_ITEMPD+CH_ITEM//
				If SCH->( dbSeek( xFilial("SC7") + SD1->D1_PEDIDO+SD1->D1_ITEMPC+'01') )
					lRet := .T.
				endif
			endif
		endif
	EndIf
Return lRet
