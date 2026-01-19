#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FINR940.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FINR940	³ Autor ³ Nilton Pereira        ³ Data ³ 02.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de titulos a receber com rentencao PIS/Cofins/CSLL ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR940(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function FB601FAT()

Local cDesc1    := STR0001 //"Imprime a relacao dos titulos a receber que sofreram retencao de Impostos"
Local cDesc2    := ""
Local cDesc3    := ""
Local wnrel
Local cString   := "SE1" //Contas a Receber
Local nRegEmp   := SM0->(RecNo())
Local aTam	    := TAMSX3("E1_NUM")

Private titulo  := ""
Private cabec1  := ""
Private cabec2  := ""
Private aLinha  := {}
Private aReturn := { STR0002, 1,STR0003, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private aOrd    := { STR0004,STR0005} //"Por Codigo Cliente"###"Por Nome Cliente"
Private cPerg	:= "FB601FAT"
Private nJuros  := 0
Private nLastKey:= 0
Private nomeprog:= "FINR940"
Private tamanho := "G"
Private aDados 	:= {}
Private _aCabec 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ValidPerg(cPerg)
//SetKey (VK_F12,{|a,b| AcessaPerg("cPerg",.T.)})
			
pergunte("cPerg",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := STR0006 //"Titulos a Receber com retencao de Impostos"
cabec1 := STR0007 //"Codigo         Nome do Cliente                CGC"
cabec2 := STR0008 //"     Prf Numero      Pc  Tipo  Dt Emissao Dt.Vencto   Valor Original                      Valor IRFF       Valor ISS      Valor INSS       Valor PIS    Valor COFINS      Valor CSLL   Valor Liquido"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros    ³
//³ mv_par01       // Do Cliente            ³
//³ mv_par02       // Ate o Cliente         ³
//³ mv_par03       // Da loja               ³
//³ mv_par04       // Ate a loja            ³
//³ mv_par05       // Da DaTa               ³
//³ mv_par06       // Ate Data              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a fun‡„o SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//wnrel:="FINR940"            //Nome Default do relatorio em Disco
//wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,"",.F.)

RptStatus({|lEnd| FA940Imp(@lEnd,cString)},titulo)  // Chamada do Relatorio

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FA940Imp ³ Autor ³ Nilton Pereira        ³ Data ³ 29.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de impressao dos titulos com rentecao de impostos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA940Imp(lEnd,WnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd	  - A‡Æo do Codeblock                                ³±±
±±³			 ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³			 ³ cString - Mensagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA940Imp(lEnd,cString)

Local CbCont
Local CbTxt
Local cCGCAnt
Local cChaveSe1
Local lContinua	:= .T.
Local nTitCli	:= 0
Local nTitRel	:= 0
Local nVlCliOri	:= 0
Local nVlCliIns	:= 0
Local nVlCliLiq	:= 0
Local nVlTotOri	:= 0
Local nVlTotIns	:= 0
Local nVlTotPis	:= 0
Local nVlTotCof	:= 0
Local nVlTotCsl	:= 0
Local nVlTotIrf	:= 0 
Local nVlCliIrf	:= 0
Local nVlTotIss	:= 0 
Local nVlCliIss	:= 0
Local nVlTotSes	:= 0 
Local nVlCliSes	:= 0
Local nVlCliPis	:= 0
Local nVlCliCof	:= 0
Local nVlCliCsl	:= 0
Local nVlTotLiq	:= 0
Local aCampos	:= {}                                   
Local cCodCli	:= ""
Local cLojCli	:= ""
Local cNomCli	:= ""                       
Local aTamNum	:= TAMSX3("E1_NUM")
Local nOrdem	:= aReturn[8]   
Local nValBase := 0
Local lPendRet := .F.
Local lTitRtImp:= .F.
Local lContrAbt := !Empty( SE1->( FieldPos( "E1_SABTPIS" ) ) ) .And. !Empty( SE1->( FieldPos( "E1_SABTCOF" ) ) ) .And. ; 
						 !Empty( SE1->( FieldPos( "E1_SABTCSL" ) ) ) 
Local nValorLiq := 0

//Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lPccBxCr	:= If (FindFunction("FPccBxCr"),FPccBxCr(),.F.)
Local nPis		:= 0
Local nCofins	:= 0
Local nCsll		:= 0		
Local lQuery	:= .F.

//Controla o Pis Cofins e Csll na RA (1 = Controla retenção de impostos no RA; ou 2 = Não controla retenção de impostos no RA(default))
Local lRaRtImp  := If (FindFunction("FRaRtImp"),FRaRtImp(),.F.)


Local aCampos		:= {}
Local aDados		:= {}
Local oExcel 		:= FWMSEXCEL():New()
Local cWorkSheet	:= "Acompanhamento Excel"
Local cMainTable	:= "Tabela1"

	//-----------------------------------------------------
	// Construção do topo do Excel
	//-----------------------------------------------------
	oExcel:AddworkSheet(cWorkSheet)
	oExcel:AddTable   (cWorkSheet , cMainTable)
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Codigo do Cliente"		,1,1, /*totalizadores*/) //CODIGO
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Loja"					,1,1, /*totalizadores*/) //LOJA
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Nome do Cliente"		,1,1, /*totalizadores*/) //NOMECLI
	oExcel:AddColumn  (cWorkSheet , cMainTable, "CNPJ"					,1,1, /*totalizadores*/) //CGC
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Org. Públ"				,1,1, /*totalizadores*/) //A1_SORG
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Número do título"		,1,1, /*totalizadores*/) //E1_NUM
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Cod Produto"			,1,1, /*totalizadores*/) //SD2->D2_COD
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Descrição Item"		,1,1, /*totalizadores*/) //SC6->C6_DESCRI
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Tipo de Saída"			,1,1, /*totalizadores*/) //SD2->D2_TES
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor Original"		,1,1, /*totalizadores*/) //TRB->VALBASE
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Aliq. ISS"				,1,1, /*totalizadores*/) //SD2->D2_ALQISS
	oExcel:AddColumn  (cWorkSheet , cMainTable, "ISS Retido"			,1,1, /*totalizadores*/) //VALISS
	oExcel:AddColumn  (cWorkSheet , cMainTable, "ISS Não Retido"		,1,1, /*totalizadores*/) //
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Aliq. INSS"			,1,1, /*totalizadores*/) //SD2->ALIQINS
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor INSS"			,1,1, /*totalizadores*/) //
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Aliq. IRRF"			,1,1, /*totalizadores*/) //D2_ALQIRRF
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor IRRF"			,1,1, /*totalizadores*/) //VALIRRF
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor PIS"				,1,1, /*totalizadores*/) //
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor Cofins"			,1,1, /*totalizadores*/) //
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor CSLL"			,1,1, /*totalizadores*/) //
	oExcel:AddColumn  (cWorkSheet , cMainTable, "Valor Líquido"			,1,1, /*totalizadores*/) //
	
	
	

#IFDEF TOP
	lQuery	:= .T.
#ELSE
	Local nIndexSE1
#ENDIF

aCampos	:= {	{"CODIGO"	,"C",06,0 },;
				{"LOJA"	,"C",02,0 },;
				{"NOMECLI"	,"C",40,0 },;
				{"CGC"		,"C",14,0 },;
				{"PREFIXO"	,"C",03,0 },;
				{"NUM"		,"C",aTamNum[1],0 },;
				{"PARCELA"	,"C",TamSx3("E1_PARCELA")[1],0 },;
				{"RECISS"	,"C",03,0 },;
				{"TIPO"		,"C",03,0 },;
				{"EMISSAO"	,"D",08,0 },;
				{"VENCTO"	,"D",08,0 },;
				{"VALBASE"  ,"N",17,2 },;
				{"VALINSS"	,"N",17,2 },;
				{"VALPIS"	,"N",17,2 },;
				{"VALCOF"	,"N",17,2 },;
				{"VALCSLL"	,"N",17,2 },;
				{"VALIRRF"	,"N",17,2 },;
				{"VALISS"	,"N",17,2 },;
				{"SABTCOF"	,"N",17,2 },;
				{"SABTCSL"	,"N",17,2 },;
				{"SABTPIS"	,"N",17,2 },;
				{"BAIXA"    ,"D",08,0 },;
				{"MOEDA"    ,"N",02,0 }}
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= ""
cbcont	:= 1
li 		:= 80
m_pag 	:= 1

dbSelectArea("SE1")

If nOrdem == 1  //Por Codigo
	dbSetOrder(6)
Else            //Por Nome
	dbSetOrder(2)
Endif

cChaveSe1 := IndexKey()

If lQuery
	If nOrdem == 1  //Por Codigo
		cOrder := "CODIGO,LOJA,PREFIXO,NUM,PARCELA,TIPO"
	ElseIf nOrdem == 2         //Por Nome
		cOrder := "NOMECLI,PREFIXO,NUM,PARCELA,TIPO"
	Endif
	
	cQuery := "SELECT A1_COD CODIGO,A1_LOJA LOJA,A1_NOME NOMECLI,A1_CGC CGC,A1_RECISS RECISS,E1_PREFIXO PREFIXO,"
	cQuery += " E1_NUM NUM,E1_PARCELA PARCELA,E1_TIPO TIPO,E1_EMISSAO EMISSAO,E1_VENCREA VENCTO,"
	cQuery += " E1_IRRF VALIRRF,E1_ISS VALISS,E1_INSS VALINSS,"
	cQuery += " E1_PIS VALPIS,E1_COFINS VALCOF,E1_CSLL VALCSLL,E1_BAIXA BAIXA, E1_MOEDA MOEDA,"	
	cQuery += " E1_VALOR VALBASE,E1_SALDO VALSALDO, "
	cQuery += " A1_SORG, "
	cQuery += " D2_SERIE, D2_DOC "

	If lContrAbt
		cQuery += " ,E1_SABTPIS SABTPIS,E1_SABTCOF SABTCOF, E1_SABTCSL SABTCSL"
	Endif

	cQuery += " FROM "+RetSqlName("SE1")+" SE1 INNER JOIN "
	cQuery +=         RetSqlName("SA1")+" SA1 "
	cQuery += " ON SE1.E1_CLIENTE  =  SA1.A1_COD"
	cQuery += " AND SE1.E1_LOJA  =  SA1.A1_LOJA"
	cQuery += " LEFT JOIN " 
	cQuery +=   RetSqlName("SD2")+" SD2 "
	cQuery +=   "ON " + xFilial("SE1")+"SE1.E1_PREFIXO+SE1.E1_NUM = "+xFilial("SD2")+"SD2.D2_SERIE+SD2.D2_DOC"
	
	cQuery += " WHERE SE1.E1_CLIENTE  between '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SE1.E1_LOJA     between '" + mv_par03 + "' AND '" + mv_par04 + "'"
	cQuery += " AND (E1_PIS > 0 OR E1_COFINS > 0"
	cQuery += " OR E1_CSLL > 0 OR E1_IRRF > 0 "
	cQuery += " OR E1_INSS > 0 OR E1_ISS > 0)"
	cQuery += " AND SE1.E1_VENCREA  between '" + DTOS(mv_par07)  + "' AND '" + DTOS(mv_par08) + "'"
	cQuery += " AND SE1.E1_EMISSAO  between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
	cQuery += " AND SE1.E1_EMISSAO  <= '"      + DTOS(dDataBase) + "' AND "
	cQuery += RetSQLCond("SE1,SA1")

	cQuery += " ORDER BY "+ cOrder
	cQuery := ChangeQuery(cQuery) 
	

	dbSelectArea("SE1")
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRB', .F., .T.)
ELSE
	cIndexSe1 := CriaTrab(nil,.f.)
	IndRegua("SE1",cIndexSe1,cChaveSe1,,FR940IndR(),STR0009)  //"Selecionando Registros..."
	nIndexSE1 := RetIndex("SE1")
	dbSetIndex(cIndexSe1+OrdBagExt())
	dbSetOrder(nIndexSE1+1)
	dbSeek(xFilial("SE1"))

	cArqTrab := CriaTrab( aCampos )
	dbUseArea( .T.,, cArqTrab, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
	If nOrdem == 1  //Por Codigo
		IndRegua("TRB",cArqTrab,"CODIGO+LOJA",,,)
	Else            //Por Nome
		IndRegua("TRB",cArqTrab,"NOMECLI",,,)
	Endif
	dbSetIndex( cArqTrab +OrdBagExt())

	dbSelectArea("SE1")				

	While !Eof()   // SE1        
	
		dbSelectArea("SA1")			
		dbSetOrder(1)
		
		If dbSeek(xFilial()+SE1->(E1_CLIENTE+E1_LOJA))
			
			nValBase	:= SE1->E1_VALOR
			
			dbSelectArea("TRB")
			RecLock("TRB",.T.)	
			TRB->CODIGO		:= SA1->A1_COD
			TRB->LOJA		:= SA1->A1_LOJA
			TRB->NOMECLI	:= SA1->A1_NOME 
			TRB->CGC			:= SA1->A1_CGC
			TRB->RECISS		:= SA1->A1_RECISS
			TRB->PREFIXO	:= SE1->E1_PREFIXO
			TRB->NUM			:= SE1->E1_NUM
			TRB->PARCELA	:= SE1->E1_PARCELA
			TRB->TIPO		:= SE1->E1_TIPO
			TRB->EMISSAO	:= SE1->E1_EMISSAO
			TRB->VENCTO		:= SE1->E1_VENCREA
			TRB->VALBASE	:= nValBase
			TRB->VALINSS	:= SE1->E1_INSS

			If lPccBxCr
				//Funcao que retorna o valor dos impostos retidos
            FVPcc(TRB->(PREFIXO+NUM+PARCELA+TIPO+CODIGO+LOJA),@nPis,@nCofins,@nCsll)
				TRB->VALPIS		:= nPis
				TRB->VALCOF		:= nCofins
				TRB->VALCSLL	:= nCsll
				TRB->SABTCOF   := 0
				TRB->SABTCSL   := 0
				TRB->SABTPIS   := 0
			Else
				TRB->VALPIS		:= SE1->E1_PIS
				TRB->VALCOF		:= SE1->E1_COFINS
				TRB->VALCSLL	:= SE1->E1_CSLL   
	
				If lContrAbt
					TRB->SABTCOF   := SE1->E1_SABTCOF
					TRB->SABTCSL   := SE1->E1_SABTCSL
					TRB->SABTPIS   := SE1->E1_SABTPIS	
				Else
					TRB->SABTCOF   := 0
					TRB->SABTCSL   := 0
					TRB->SABTPIS   := 0
				Endif
			Endif
			
			TRB->VALIRRF	:= SE1->E1_IRRF
			TRB->VALISS		:= SE1->E1_ISS 
			TRB->BAIXA		:= SE1->E1_BAIXA
			TRB->MOEDA		:= SE1->E1_MOEDA
			MSUnlock()             
		Endif
		dbSelectArea("SE1")
		dbSkip()
	EndDo
	dbSelectArea("TRB")
	dbGoTop()
ENDIF

SetRegua(TRB->(Reccount()))

While !Eof() 
	IF lEnd
		Alert("Cancelado!")
		lContinua := .F.
		Exit
	EndIF
	IncRegua()

	//Aadd _aCabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))


	If TRB->RECISS == "2" .And. GetNewPar("MV_DESCISS",.F.) == .T. .And.;
		(TRB->VALIRRF+TRB->VALINSS+TRB->VALPIS+TRB->VALCOF+TRB->VALCSLL) == 0
		TRB->(dbSkip())
		Loop
	EndIf
	
	nTitCli		:= 0
	nVlCliOri	:= 0
	nVlCliIns	:= 0
	nVlCliLiq	:= 0
	nVlCliPis	:= 0
	nVlCliCof	:= 0
	nVlCliCsl	:= 0
	nVlCliSes	:= 0
	nVlCliIrf	:= 0
	nVlCliIss	:= 0
	nValBase	:= 0

	li++

	cCodCli		:= TRB->CODIGO
	cLojCli		:= TRB->LOJA
	cNomCli		:= TRB->NOMECLI                       
	cCGCAnt		:= TRB->CGC    
	
	li++
	While !EOF() .And. cCodCli+cLojCli == TRB->(CODIGO+LOJA) .And. 	cNomCli == TRB->NOMECLI                       
		
		lPendRet  := .F. 
		lTitRtImp := .F.

		If ChkAbtImp(TRB->PREFIXO,TRB->NUM,TRB->PARCELA,TRB->MOEDA,"V",TRB->BAIXA) > 0
			lTitRtImp := .T.
		EndIf

		If	lContrAbt .And. (TRB->SABTCOF + TRB->SABTCSL +	TRB->SABTPIS) > 0
			lPendRet := .T.
		Endif			

		If	lTitRtImp .and. !lPendRet
			nPis		:= TRB->VALPIS
			nCofins	:= TRB->VALCOF
			nCsll		:= TRB->VALCSLL			
			nValorLiq:= TRB->(VALBASE - VALIRRF - VALINSS - VALPIS- VALCOF - VALCSLL)
		Else
			nPis		:= 0
			nCofins	:= 0
			nCsll		:= 0
			nValorLiq:= TRB->(VALBASE - VALIRRF - VALINSS)
		Endif			

		If lPccBxCr
			nPis		:= 0
			nCofins	:= 0
			nCsll		:= 0
			If TRB->VALSALDO == TRB->VALBASE //Ainda não houve baixa, exibo os valores que serão retidos através de AB-
				nPis		:= TRB->VALPIS
				nCofins		:= TRB->VALCOF
				nCsll		:= TRB->VALCSLL	
			Else
				FVPcc (TRB->(PREFIXO+NUM+PARCELA+TIPO+CODIGO+LOJA),@nPis,@nCofins,@nCsll) 
				If lRaRtImp .AND. (TRB->TIPO $ MVRECANT)				
					nValorLiq:= TRB->(VALBASE - VALIRRF - VALINSS )					
				Else
					nValorLiq:= TRB->(VALBASE - VALIRRF - VALINSS - nPis - nCofins - nCsll)					
				EndIf
			EndIf	
		Endif

		If TRB->RECISS == "1" .And. GetNewPar("MV_DESCISS",.F.) == .T.
			nValorLiq -= TRB->VALISS
		EndIf
		
		IF li > 58
			//cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
		EndIF
		
		Aadd (aDados, Alltrim(TRB->CODIGO)+" - "+Alltrim(TRB->LOJA) )
		Aadd (aDados, Substr(TRB->LOJA,1,30) )
		Aadd (aDados, TRB->NOMECLI )
		Aadd (aDados, transform(TRB->CGC,"@R 99.999.999/9999-99" )) //Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99") )
		Aadd (aDados, TRB->A1_SORG ) //Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99") )
		Aadd (aDados, TRB->E1_NUM ) //Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99") )
		Aadd (aDados, TRB->D2_COD ) //Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99") )
		SC6->(dbSetOrder(4))
		If SC6->(MsSeek(xFilial("SC6")+TRB->E1_PREFIXO+TRB->E1_NUM))
			Aadd (aDados, TRB->D2_COD ) //Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99") )
		Else
			Aadd (aDados, "" ) //Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99") )
		EndIf
		AADD (aDados,  TRB->C6_DESCRI	)
		AADD (aDados,  TRB->D2_TES	)
		AADD (aDados,  TRB->VALBASE	)
		AADD (aDados,  TRB->D2_ALQISS )
		AADD (aDados,  VALISS ) // ISS Retido
		AADD (aDados,  VALISS ) // ISS n Retido 
		AADD (aDados,  SD2->ALIQINS ) // 
		AADD (aDados,  TRB->VALINSS ) // 
		AADD (aDados,  TRB->D2_ALQIRRF ) // Aliq IRRF
		AADD (aDados,  TRB->VALIRRF )
		
		AADD (aDados,  nPis )
		AADD (aDados,  nCofins )
		AADD (aDados,  nCsll )
		
		AADD (aDados,  nValorLiq )
		
		/*
		AADD (aDados,  TRB->PARCELA )
		AADD (aDados,  TRB->TIPO )

		#IFDEF TOP
			AADD (aDados, STOD(TRB->EMISSAO) )
			AADD (aDados, STOD(TRB->VENCTO) )
			AADD (aDados, TRB->VALBASE ) //Picture tm (TRB->VALBASE ,15)			
		#ELSE
			AADD (aDados, TRB->EMISSAO )
			AADD (aDados, TRB->VENCTO )
			AADD (aDados, TRB->VALBASE	)//	Picture tm (TRB->VALBASE ,15)
		#ENDIF     
		AADD (aDados, TRB->VALIRRF	)//	Picture tm (TRB->VALIRRF ,15)
		AADD (aDados, IIf(TRB->RECISS=="2",0,TRB->VALISS) )	//		Picture tm (TRB->VALISS  ,15)
		AADD (aDados, TRB->VALINSS  ) //	Picture tm (TRB->VALINSS ,15)

		AADD (aDados, nPis	)//	Picture tm (nPis  ,15)
		AADD (aDados, nCofins )//	Picture tm (nCofins  ,15)
		AADD (aDados, nCsll	)//	Picture tm (nCsll ,15)

		AADD (aDados, nValorLiq )// Picture tm (nValorLiq  ,15)

		If (nPis + nCofins + nCsll) > 0 .And. !lPendRet .And. !lTitRtImp
			//@li, 197 PSAY "A"
		EndIf		
		*/
		li++
		nTitCli++
		nVlCliOri += TRB->VALBASE
		nVlCliLiq += nValorLiq
		nVlCliIns += TRB->VALINSS
		nVlCliPis += nPis
		nVlCliCof += nCofins
		nVlCliCsl += nCsll
		nVlCliIrf += TRB->VALIRRF                  
		nVlCliIss += IIf(TRB->RECISS=="2",0,TRB->VALISS)
		oExcel:AddRow(cWorkSheet , cMainTable, aDados)
		
		dbSkip()
	Enddo	
	li++
	IF nVlCliOri > 0 
		//SubTot940(nTitCli,nVlCliOri,nVlCliIns,nVlCliLiq,cNomCli,cCgcAnt,nVlCliPis,nVlCliCof,nVlCliCsl,nVlCliSes,nVlCliIrf,nVlCliIss)
	Endif

	nTitRel	 += nTitCli
	nVlTotOri += nVlCliOri
	nVlTotLiq += nVlCliLiq
	nVlTotIns += nVlCliIns       
	nVlTotPis += nVlCliPis
	nVlTotCof += nVlCliCof
	nVlTotCsl += nVlCliCsl
	nVlTotIrf += nVlCliIrf
	nVlTotIss += nVlCliIss
	
Enddo

/*
IF li != 80
	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
	EndIF
	
	If lPendRet
		IF li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
		EndIF
		@li, 001 PSAY STR0011	 //"A = Os valores de Pis,Cofins e Csll deste titulo foram retidos em outro titulo."
		@li++
	Endif
	Roda(cbcont,cbtxt,"G")
EndIF

//Set Device To Screen
*/
If !lQuery
	dbSelectArea("SE1")
	dbClearFil()
	RetIndex( "SE1" )
	If !Empty(cIndexSE1)
		FErase (cIndexSE1+OrdBagExt())
	Endif
	dbSetOrder(1)
	TRB->(dbCloseArea())
	fErase( cArqTrab + GetDBExtension() )
	fErase( cArqTrab + OrdBagExt() )

ELSE
	dbSelectArea("SE1")
	dbCloseArea()
	ChKFile("SE1")
	dbSelectArea("SE1")
	dbSetOrder(1)
	TRB->(dbCloseArea())
ENDIF

If aReturn[5] = 1
	//Set Printer TO
	dbCommitAll()
	//Ourspool(wnrel)
Endif

	//aDados := TotGeR940(nVlTotOri,nVlTotIns,nVlTotPis,nVlTotCof,nVlTotCsl,nVlTotLiq,nTitRel,nVlTotIrf,nVlTotIss,nVlTotSes)
	//oExcel:AddRow(cWorkSheet , cMainTable, aDados)
	
	oExcel:Activate()
	cArq := "C:\temp\Acompanhamento.xml"  // nome sem espaços e sem acentos senão oExcelApp não funciona.
	cDir := "C:\temp\"	
	
	If !ExistDir(cDir)
		MakeDir(cDir)
	EndIf
	
	oExcel:GetXMLFile(cArq)	
	
	If ApOleClient( 'MsExcel' )
	 	oExcelApp := MsExcel():New()
	
	    oExcelApp:WorkBooks:Open(cArq)
	
	    oExcelApp:SetVisible(.T.)
	EndIf
		
	MsgInfo("Arquivo de Excel gerado: " + cArq + ".")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SubTot940 ³ Autor ³ Nilton Pereira        ³ Data ³ 02.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprimir SubTotal do Relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ SubTot940()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function SubTot940(nTitCli,nVlCliOri,nVlCliIns,nVlCliLiq,cNomCli,cCgcAnt,nVlCliPis,nVlCliCof,nVlCliCsl,nVlCliSes,nVlCliIrf,nVlCliIss)

@li,000 PSAY Replicate("-",220)                              
li+=1     
@li,000 PSAY STR0012 + Substr(cNomCli,1,09)  //"Total Cliente  - "

@li,030 PSAY " ("+ALLTRIM(STR(nTitCli))+" "+IiF(nTitCli > 1,STR0013,STR0014)+")" //"TITULOS"###"TITULO"

@li,053 PSAY nVlCliOri		Picture TM(nVlCliOri,15)
@li,085 PSAY nVlCliIrf		Picture TM(nVlCliIrf,15)
@li,101 PSAY nVlCliIss		Picture TM(nVlCliIss,15)
@li,117 PSAY nVlCliIns		Picture TM(nVlCliIns,15)
@li,133 PSAY nVlCliPis		Picture TM(nVlCliLiq,15)
@li,149 PSAY nVlCliCof		Picture TM(nVlCliLiq,15)
@li,165 PSAY nVlCliCsl		Picture TM(nVlCliLiq,15)
@li,181 PSAY nVlCliLiq		Picture TM(nVlCliLiq,15)

li++
@li,000 PSAY Replicate("-",220)
li++
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ TotGeR940³ Autor ³ Nilton Pereira        ³ Data ³ 02.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprimir total do relatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ TotGeR940()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Finr940                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function TotGeR940(nVlTotOri,nVlTotIns,nVlTotPis,nVlTotCof,nVlTotCsl,nVlTotLiq,nTitRel,nVlTotIrf,nVlTotIss,nVlTotSes)

@li,000 PSAY Replicate("_",220)
li+= 2
@li,000 PSAY STR0015 //"TOTAL GERAL      ----> "
@li,030 PSAY "("+ALLTRIM(STR(nTitRel))+" "+IIF(nTitRel > 1,STR0013,STR0014)+")"	 //"TITULOS"###"TITULO"
@li,053 PSAY nVlTotOri	   Picture TM(nVlTotOri,15)
@li,085 PSAY nVlTotIrf		Picture TM(nVlTotIrf,15)
@li,101 PSAY nVlTotIss		Picture TM(nVlTotIss,15)
@li,117 PSAY nVlTotIns	   Picture TM(nVlTotIns,15)
@li,133 PSAY nVlTotPis		Picture TM(nVlTotPis,15)
@li,149 PSAY nVlTotCof		Picture TM(nVlTotCof,15)
@li,165 PSAY nVlTotCsl		Picture TM(nVlTotCsl,15)
@li,181 PSAY nVlTotLiq	   Picture TM(nVlTotLiq,15)
li++
@li,000 PSAY Replicate("_",220)
li++
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FR940IndR ³ Autor ³ Nilton Pereira        ³ Data ³ 01.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio	                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Finr940                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#IFNDEF TOP
	Static Function FR940IndR()
	Local cFiltro
	
	cFiltro := ' E1_FILIAL=="'+xFilial("SE1")+'".AND.'
	cFiltro += ' E1_CLIENTE>="'+mv_par01+'" .AND. E1_CLIENTE<="'+mv_par02+'" .AND.'
	cFiltro += ' E1_LOJA>="'+mv_par03+'" .AND. E1_LOJA<="'+mv_par04+'" .AND.'
	cFiltro += ' (E1_PIS > 0 .OR. E1_COFINS > 0 .OR.' 
	cFiltro += ' E1_CSLL > 0 .OR. E1_IRRF > 0 .OR.'
	cFiltro += ' E1_INSS > 0 .OR. E1_ISS > 0) .AND.'                 
	cFiltro += ' DTOS(E1_VENCREA) >="'+DTOS(mv_par07)+'".And.DTOS(E1_VENCREA)<="'+DTOS(mv_par08)+'".AND.'
	cFiltro += ' DTOS(E1_EMISSAO) >="'+DTOS(mv_par05)+'".And.DTOS(E1_EMISSAO)<="'+DTOS(mv_par06)+'".AND.'
	cFiltro += ' DTOS(E1_EMISSAO) <="'+DTOS(dDataBase)+'"'

	Return cFiltro
#ENDIF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkAbtImp ³ Autor ³ Ricardo A. Canteras   ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Soma titulos de abatimento relacionado aos impostos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ChkAbtImp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Prefixo,Numero,Parcela,Moeda,Saldo ou Valor,Data            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FINR940                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChkAbtImp(cPrefixo,cNumero,cParcela,nMoeda,cCpo,dData)

Local cAlias:=Alias()
Local nRec:=RecNo()
Local nTotAbImp := 0

//Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lPccBxCr	:= If (FindFunction("FPccBxCr"),FPccBxCr(),.F.)
Local nPccBxCr := 0

dData :=IIF(dData==NIL,dDataBase,dData)
nMoeda:=IIF(nMoeda==NIL,1,nMoeda)

cCampo	:= IIF( cCpo == "V", "E1_VALOR" , "E1_SALDO" )

If Select("__SE1") == 0
	ChkFile("SE1",.F.,"__SE1")
Else
	dbSelectArea("__SE1")
Endif

dbSetOrder( 1 )
dbSeek( xFilial("SE1")+cPrefixo+cNumero+cParcela )

While !Eof() .And. E1_FILIAL == xFilial("SE1") .And. E1_PREFIXO == cPrefixo .And.;
		E1_NUM == cNumero .And. E1_PARCELA == cParcela
	If E1_TIPO != 'AB-' .And. E1_TIPO $ MVCSABT+"/"+MVCFABT+"/"+MVPIABT
		nTotAbImp +=xMoeda(&cCampo,E1_MOEDA, nMoeda,dData) 
	Endif
	dbSkip()
Enddo

dbSetOrder( 1 )

dbSelectArea( cAlias )
dbGoTo( nRec )                     

Return ( nTotAbImp )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FPccBxCr	ºAutor  ³Mauricio Pequim Jr. º Data ³  03/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para obter valor total de PCC retido na baixa CR    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico - PCC Baixa CR                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Static Function FVPcc(cChave,nPis,nCofins,nCsll)

Local aArea := GetArea()


DEFAULT cChave := ""
DEFAULT nPis	:= 0
DEFAULT nCofins:= 0
DEFAULT nCsll	:= 0		

If !Empty(cChave)
	dbSelectArea("SE5")
	dbSetOrder(7) //Prefixo+Numero+Parcela+Tipo+CliFor+Loja+SeqBx
	If MsSeek(xFilial("SE5")+cChave)
		While !Eof() .and. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == xFilial("SE5")+cChave

			IF SE5->E5_SITUACA != 'C' .and. !TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)) 
				If Empty(SE5->E5_PRETPIS)
					nPis	+= SE5->E5_VRETPIS					
				Endif
				If Empty(SE5->E5_PRETCOF)
					nCofins	+= SE5->E5_VRETCOF					
				Endif
				If Empty(SE5->E5_PRETCSL)
					nCsll	+= SE5->E5_VRETCSL					
				Endif
			Endif
			dbSkip()
		Enddo
	Else
		nPis		:= 0
		nCofins	:= 0
		nCsll		:= 0		
	Endif			
Endif

RestArea(aArea)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ ValidPerg ³ Autor ³ Lucas A. Maffazioli        ³ Data ³ 26/02/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Função auxiliar para tratamento de perguntas	com cópia de SX1     ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg(cPerg)

	local _cAlias 	:= Alias ()
	local _aRegs 	:= {}
	Local cPerg   	:= PadR(cPerg,Len(SX1->X1_GRUPO))
	Local cOrPerg	:= Padr("FIN940",Len(SX1->X1_GRUPO))
	Local aHelp		:= {}
	Local cHelp		:= ""
	Local aPrgs		:= {}
	Local aArea		:= SX1->(GetArea())


//          GRUPO  ORDEM PERGUNT                 PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01 DEFSPA1 DEFENG1 CNT01 VAR02 DEF02  DEFSPA2 DEFENG2 CNT02 VAR03 DEF03     DEFSPA3   DEFENG3   CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05    F3     GRPSXG PYME   HELP   PICTURE
	SX1->( dbSetOrder(1) )
	If SX1->(MsSeek( cOrPerg ))
		
		While SX1->X1_GRUPO == cOrPerg
			//If SX1->X1_ORDEM != "20"
				AADD(_aRegs, { cPerg,SX1->X1_ORDEM,SX1->X1_PERGUNT,SX1->X1_PERSPA,SX1->X1_PERENG,SX1->X1_VARIAVL,;
				SX1->X1_TIPO,SX1->X1_TAMANHO,SX1->X1_DECIMAL,SX1->X1_PRESEL,SX1->X1_GSC,SX1->X1_VALID,SX1->X1_VAR01,;
				SX1->X1_DEF01,SX1->X1_DEFSPA1,SX1->X1_DEFENG1,SX1->X1_CNT01,SX1->X1_VAR02,SX1->X1_DEF02,;
				SX1->X1_DEFSPA2,SX1->X1_DEFENG2,SX1->X1_CNT02,SX1->X1_VAR03,SX1->X1_DEF03,SX1->X1_DEFSPA3,;
				SX1->X1_DEFENG3,SX1->X1_CNT03,SX1->X1_VAR04,SX1->X1_DEF04,SX1->X1_DEFSPA4,SX1->X1_DEFENG4,SX1->X1_CNT04,;
				SX1->X1_VAR05,SX1->X1_DEF05,SX1->X1_DEFSPA5,SX1->X1_DEFENG5,SX1->X1_CNT05,;
				SX1->X1_F3,SX1->X1_PYME,SX1->X1_GRPSXG,SX1->X1_HELP,SX1->X1_PICTURE,SX1->X1_IDFIL })
			//EndIf
			SX1->(dbSkip())
		EndDo
	EndIf
	
	AADD( _aRegs ,  {cPerg,"09","Da Nota    ?"                 ,"",    "",    "mv_ch9","C" ,12     ,0      ,0     ,"G",""    ,"mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","DA0" , "" })
	// SE1->E1_PREFIXO+SE1->E1_NUM
	AADD( _aRegs ,  {cPerg,"10","Até Nota   ?"                 ,"",    "",    "mv_cha","C" ,12     ,0      ,0     ,"G",""    ,"mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","DA0" , "" })
	AADD( _aRegs ,  {cPerg,"11","Da TES     ?"                 ,"",    "",    "mv_chb","C" ,3      ,0      ,0     ,"G",""    ,"mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SF4" , "" })
	AADD( _aRegs ,  {cPerg,"12","Até TES    ?"                 ,"",    "",    "mv_chc","C" ,3      ,0      ,0     ,"G",""    ,"mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SF4" , "" })

	
	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock ("SX1", .T.)
		else
			RecLock ("SX1", .F.)
		endif
		For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut (_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock ()
	Next

// Deleta perguntas excedentes (se existirem no SX1)
	DbSeek (cPerg + soma1 (_aRegs [len (_aRegs), 2]), .T.)
	do while ! eof () .and. x1_grupo == cPerg
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
		dbskip ()
	enddo
	DbSelectArea (_cAlias)

Return 