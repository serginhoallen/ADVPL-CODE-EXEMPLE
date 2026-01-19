#INCLUDE "FB_R510.CH"
#Include "PROTHEUS.Ch"                    
#Include "FILEIO.Ch"                    

#DEFINE CRLF CHR(13)+CHR(10)
#DEFINE PIPE "|"

#DEFINE DT			1
#DEFINE PREFI		2
#DEFINE TIT			3
#DEFINE PARCELA	4
#DEFINE COD_CLI	5
#DEFINE NOM_CLI	6
#DEFINE DT_EMIS	7
#DEFINE DT_VENC	8
#DEFINE HIST		9
#DEFINE DEBITO		10
#DEFINE CREDITO	11

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR510  ³ Autor ³ Daniel Tadashi Batori ³ Data ³ 01.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Auxiliar Clientes / Fornecedores				        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR510(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FB_R510()

FINR510R3() 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FINR510R3³ Autor ³ Wagner Xavier 		³ Data ³ 25.11.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Auxiliar Clientes / Fornecedores					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR510R3(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FinR510R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cDesc1 := OemToAnsi(STR0001)  //"Este programa ir  emitir o Diario Auxiliar de Clientes ou Fornecedores."
LOCAL cDesc2 := OemToAnsi(STR0002)  //"Poder  imprimir os valores financeiros, ou demonstrar somente os valo-"
LOCAL cDesc3 := OemToAnsi(STR0003)  //"res originais."
LOCAL wnrel
LOCAL aTam	 := TAMSX3("E1_CLIENTE")
LOCAL Tamanho:=IIF(aTam[1] > 6 ,"G","M")
LOCAL cString:="SE1"
Local _cRet := ""
Local _lOk  := .T.
Local aSays :={}
Local aButtons:={}
Local nOpca := 0
Local _lRet := .F.
Private _lPerg := .F.


PRIVATE titulo := OemToAnsi(STR0004)  //"Diario Auxiliar de Clientes/Fornecedores"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aReturn := { OemToAnsi(STR0005), 1,OemToAnsi(STR0006), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeprog:= "FB_R510"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE _cPerg	:= PADR("FB_R510", LEN(SX1->X1_GRUPO))
PRIVATE cTipos  := ""   
Private _cNamArq := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
validperg()
pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01			// A partir de 							 ³
//³ mv_par02			// Ate a data							 ³
//³ mv_par03			// Cliente / Fornecedor 				 ³
//³ mv_par04			// Do Codigo							 ³
//³ mv_par05			// Ate o Codigo							 ³
//³ mv_par06			// Pagina Inicial 						 ³
//³ mv_par07			// Pagina Final							 ³
//³ mv_par09			// Imprime (Todos / Normais / Adiant.) 	 ³
//³ mv_par10			// Prefixo de							 ³
//³ mv_par11			// Prefixo ate 							 ³
//³ mv_par12			// Lista Por 1 - Filial 	 2 -Empresa  ³
//³ mv_par13			// Seleciona Tipos?						 ³
//³ mv_par14			// Natureza de  ?                        ³
//³ mv_par15			// Natureza ate ?                        ³
//³ mv_par16			// Converte por ?                        ³
//³ mv_par17			// Lista Bx Estornadas ?                 ³
//³ mv_par18			// Historico 		                     ³
//³ mv_par19			// Filtra Contas Contab ? 	             ³
//³ mv_par20			// Conta Inicial ?		                 ³
//³ mv_par21			// Conta Final ?	                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 	  	  				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Inicializa o log de processamento

//ProcLogIni( aButtons )
AADD(aSays, "Este programa tem como objetivo Gerar o Arquivo para compor a ECD ")

AADD(aButtons, { 5,.T.,{|| _lPerg := Pergunte(_cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( _lPerg .or. Pergunte(_cPerg,.T. ), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( "Geração do Arquivo da ECD", aSays, aButtons,, 220, 560 )

If nOpca == 1
	IF !Empty(mv_par22)
		Processa( { |lEnd| _lRet := _Continua() } )
	else
		MsgStop("Nome do Arquivo deve ser informado.","Parametro 22")
	endif
	IF _lRet
		MsgInfo("Arquivo "+_cNamArq+" gerado com Sucesso.")
	endif
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FA510Imp ³ Autor ³ Wagner Xavier         ³ Data ³ 25.11.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Auxiliar Clientes / Fornecedores					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA510Imp(lEnd,wnRel,cString)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _Continua(lEnd,wnRel,cString)

LOCAL CbCont,CbTxt
LOCAL cNome,cIdent,aCampos:={},cNomeArq,nCompress,nC,nQuebra:=0
LOCAL nTotTit:=0,nTotDeb:=0,nTotCrd:=0
LOCAL nGerTit:=0,nGerDeb:=0,nGerCrd:=0
LOCAL dEmissao,dVencto
LOCAL nValliq
LOCAL nIndex
LOCAL aInd:={}
LOCAL cCondE1:=cCondE2:=cCondE5:=""
LOCAL cIndE1 :=cIndE2 :=cIndE5 :=""
LOCAL nTamNro:= TamSx3("E1_NUM")[1]
Local aStru := SE1->(dbStruct()), ni
Local aVariaveis := {}, aSavSet := {}
LOCAL aTam	 := TAMSX3("E1_CLIENTE")
LOCAL limite := IIF(aTam[1] > 6 ,220,132)
LOCAL Tamanho:= IIF(aTam[1] > 6 ,"G","M")
Local aColu	 := {}
Local nMoedaT		:=	1
Local cAliasTmp
Local aDados := Array(9)
Local nVlFin := 0
Local dDataConv
Local nX
Local cSimb  	:=	""
Local cSimbolo	:=	""
Local lTemBxCan := .F.
Local n, i
Local x         := 0
Local nTamSalto := 0       
Local cCampos 	:= ""

Private _cDir	:= "exporta"
Private _cArq	:= ""
Private _cArqNm := alltrim (Upper(mv_par22))
Private nHdl
Private nDecs     := GetMv("MV_CENT")
Private _cString := ""
          
MakeDir("\" + _cDir)
_cArq := "\"+_cDir+"\" + _cArqNm
_cNamArq := _cArq

nHdl := fcreate(_cArq)

if nHdl < 0
	alert("Arquivo " + _cArq + " nao pode ser criado! ")
	Return(.F.)
endif   

FClose(nHdl)

If ExistBlock("FR510TIP")
   cTipos   := ExecBlock("FR510TIP")
Endif

If cPaisLoc != "BRA"
	For nX := 1 to MoedFin()
		cSimbolo := GetMv("MV_SIMB"+Str(nX,1))
		If !Empty(cSimbolo)
			cSimb    += PadR(cSimbolo,3)+","
		EndIf
		cSimbolo    := ""
	Next nX
	cSimb  := Substr(cSimb,1,len(cSimb)-1)  //Contem os simbolos das moedas utilizadas pelo sistema
EndIf                                        //para realizar o filtro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impress„o dos Termos (Abertura / Encerramento)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se seleciona tipos						           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par13 == 1
	finRTipos()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ For‡a ser por filial quando exista somente 1 filial,indepen- ³
//³ dente da resposta                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mv_par12 := Iif(SM0->(Reccount())==1,1,mv_par12)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo:= OemToAnsi(STR0007)   +IIF(mv_par03==1,OemToAnsi(STR0008),OemToAnsi(STR0009))  //"DIARIO AUXILIAR DE C/C "###"CLIENTES"###"FORNECEDORES"

IF mv_par03==1
	cNome :=OemToAnsi(STR0010)  //"NOME DO CLIENTE              "
	cIdent:=OemToAnsi(STR0011)  //"CLIENTE"
Else
	cNome :=OemToAnsi(STR0012)  //"NOME DO FORNECEDOR            "
	cIdent:=OemToAnsi(STR0013)  //"FORNEC "
Endif

nCompress:=aReturn[4]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("E1_CLIENTE")
AADD(aCampos,{"CODIGO"  ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_LOJA")
AADD(aCampos,{"LOJA"    ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_EMISSAO")
AADD(aCampos,{"DATAX"    ,"D",aTam[1],aTam[2]})
AADD(aCampos,{"NUMERO"  ,"C",16,0})
aTam:=TamSX3("E1_EMISSAO")
AADD(aCampos,{"EMISSAO" ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("E1_VENCREA")
AADD(aCampos,{"VENCREA","D",aTam[1],aTam[2]})
aTam:=TamSX3("E1_VLCRUZ")
AADD(aCampos,{"VALOR"   ,"N",aTam[1],aTam[2]})
AADD(aCampos,{"HISTOR"  ,"C",40,0})
AADD(aCampos,{"DC"      ,"C",1,0})
cNomeArq:=CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "cNomeArq", if(.F. .OR. .F., !.F., NIL), .F. )
IndRegua("cNomeArq",cNomeArq,"Dtos(DataX)+Numero+Codigo+DC",,,OemToAnsi(STR0016))  //"Selecionando Registros..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza e grava titulos a receber dentro dos parametros     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par03 == 1
	dbSelectArea("SE1")
	dbSetOrder(6)
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			cCondE1:=".T."     
			cCampos := 	"E1_FILIAL,	E1_PREFIXO, E1_NUM,     E1_PARCELA, E1_TIPO,  	E1_NATUREZ, E1_CLIENTE,"+; 
						"E1_LOJA,	E1_NOMCLI, 	E1_EMISSAO, E1_VENCTO,  E1_VENCREA, E1_VALOR, 	E1_BAIXA,  "+;
						"E1_HIST,   E1_SITUACA, E1_SALDO, 	E1_VALLIQ, 	E1_MOEDA,   E1_VLCRUZ , E1_DTFATUR,"+; 
						"E1_NUMNOTA,E1_SERIE,  E1_STATUS, 	E1_TXMOEDA, E1_DESDOBR "
			cQuery := "SELECT " + cCampos + "FROM " + RetSqlName("SE1") + " WHERE"
			cIndE1	:=IndexKey()

			If mv_par12 = 1
				cQuery += " E1_FILIAL = '" + xFilial("SE1") + "' AND "
			else
				cQuery += " E1_FILIAL BETWEEN '  ' AND 'ZZ' AND"
				cIndE1 :=Right(cIndE1,Len(cIndE1)-10)
			Endif
			cIndE1 := SqlOrder(cIndE1)

			dbSelectArea("SE1")
			dbCloseArea()
			dbSelectArea("SA1")

			cQuery += " E1_EMISSAO BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
			cQuery += " AND E1_CLIENTE BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
			cQuery += " AND E1_EMISSAO <= '" + DTOS(dDataBase) + "'"
			cQuery += " AND E1_TIPO NOT LIKE 'PR%'"
			If cPaisLoc <> "BRA"
				cQuery += " AND E1_TIPO NOT IN ('"+cSimb+"')"
			Endif
			cQuery += " AND E1_PREFIXO BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "'"
			cQuery += " AND E1_NATUREZ BETWEEN '" + mv_par14 + "' AND '" + mv_par15 + "'"
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY " + cIndE1

			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE1', .F., .T.)

			For ni := 1 to Len(aStru)
				If (aStru[ni,2] != 'C') .and. ( aStru[ni,1] $ cCampos)
					TCSetField('SE1', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next 
			cCampos := ""
		else
	#ENDIF
		If mv_par12 = 1
			dbSeek(xFilial()+Dtos(mv_par01),.t.)
			cCondE1:="xFilial()==E1_FILIAL .and. E1_EMISSAO>=mv_par01 .and. E1_EMISSAO<=mv_par02"
		Else
			cArqTrab :=CriaTrab(NIL,.F.)
			AADD(aInd,cArqTrab)
			cIndE1	:=IndexKey()
			cIndE1	:=Right(cIndE1,Len(cIndE1)-10)
			IndRegua("SE1",cArqTrab,cIndE1,,cCondE1,OemToAnsi(STR0016))  //"Selecionando Registros..."
			cCondE1:="E1_EMISSAO>=mv_par01 .and. E1_EMISSAO<=mv_par02"
			dbCommit()
			nIndex:=RetIndex("SE1")
			dbSelectArea("SE1")
			#IFNDEF TOP
				dbSetIndex(cArqTrab+OrdBagExt())
			#ENDIF

			dbSetOrder(nIndex+1)
			dbSeek(Dtos(mv_par01),.t.)
		Endif

		#IFDEF TOP
		Endif
		#ENDIF

	dbSelectArea("SE1")

	While !Eof() .and. &(cCondE1)

		IF SE1->E1_CLIENTE < mv_par04 .or. SE1->E1_CLIENTE > mv_par05 .or. SE1->E1_EMISSAO > dDataBase
			SE1->(dbSkip())
			Loop
		Endif
		
		IF SE1->E1_TIPO $ MVPROVIS
			SE1->(dbSkip())
			Loop
		Endif

		//Seleciona clientes por Conta Contabil
		If mv_par19 == 1
			dbSelectArea("SA1")
			MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
			If SA1->A1_CONTA < mv_par20 .or. SA1->A1_CONTA > mv_par21
				dbSelectArea("SE1")
				SE1->(dbSkip())
				Loop
			EndIf
		EndIf

		If mv_par09 == 2 .and. SE1->E1_TIPO $ MVRECANT
			SE1->(dbSkip())
			Loop
		Endif
		If mv_par09 == 3 .and. !(SE1->E1_TIPO $ MVRECANT)
			SE1->(dbSkip())
			Loop
		Endif
        If cPaisLoc <> "BRA" .And. IsMoney(SE1->E1_TIPO)
			SE1->(dbSkip())
			Loop
		Endif
        If !Empty( mv_par10 )
			If SE1->E1_PREFIXO < mv_par10
				SE1->(dbSkip())
				Loop
			Endif
		Endif

		If !Empty( mv_par11 )
			If SE1->E1_PREFIXO > mv_par11
				SE1->(dbSkip())
				Loop
			Endif
		Endif

     	If ( SE1->E1_NATUREZ < mv_par14 .Or. SE1->E1_NATUREZ > mv_par15 )
			SE1->(dbSkip())
			Loop
		Endif

		If ! Inside(SE1->E1_TIPO)
			SE1->(dbSkip())
			Loop
		Endif
      
		If AliasIndic("FI7")
			dbSelectArea("FI7")
			dbSetOrder(2)
		  	If !(FI7->(MsSeek(xFilial("FI7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))) .And. SE1->E1_DESDOBR $ "1#S"
				dbSelectArea("SE1")
			  	SE1->(dbSkip())
				Loop
			EndIf
		EndIf	
		If mv_par16 == 1
			dDataConv := SE1->E1_EMISSAO
		Elseif mv_par16 == 2
			dDataConv := dDataBase
		Elseif mv_par16 == 3
			dDataConv := SE1->E1_VENCREA
		Else
			dDataConv := mv_par02
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava debito no arquivo de trabalho - Emiss„o			     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("cNomeArq",.T.)
		Replace CODIGO 	With SE1->E1_CLIENTE
		Replace LOJA		With SE1->E1_LOJA
		Replace DATAX		With SE1->E1_EMISSAO
//		Replace NUMERO 	With SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
		Replace NUMERO 	With SE1->E1_NUM
		Replace EMISSAO	With SE1->E1_EMISSAO
		Replace VALOR		With If(mv_par16==1,SE1->E1_VLCRUZ,xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)))
		Replace HISTOR 	With Iif(Empty(SE1->E1_HIST),STR0031,SE1->E1_HIST)
		Replace VENCREA	With SE1->E1_VENCREA

		IF !SE1->E1_TIPO $ MVABATIM+"/"+MVRECANT+"/"+MV_CRNEG+"/PIS#COF#CSL" //PIS/COF/CSL = PCC Baixa CR
			Replace DC		With "D"
		Else
			Replace DC		With "C"    //Abatimentos/RA/NCC
		Endif
		MsUnlock()
		dbSelectArea("SE1")
		SE1->(dbSkip())
	Enddo
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			DBSelectArea("SE1")
			DbCloseArea()
			ChkFile("SE1")
		Endif
	#ENDIF
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza e grava titulos a pagar dentro dos parametros		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par03 == 2
	aStru := SE2->(dbStruct())
	dbSelectArea("SE2")
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			cCondE2:=".T."
			cCampos := 	"E2_FILIAL, E2_PREFIXO, E2_NUM,		E2_PARCELA, E2_TIPO, 	E2_NATUREZ, E2_FORNECE, "+; 
						"E2_LOJA, 	E2_NOMFOR, 	E2_EMISSAO, E2_VENCTO, 	E2_VENCREA, E2_VALOR, 	E2_BAIXA,"+;
						"E2_EMIS1, 	E2_HIST, 	E2_SALDO, 	E2_VALLIQ, 	E2_MOEDA, 	E2_FATURA, 	E2_VLCRUZ,"+;
						"E2_DTFATUR, E2_TXMOEDA, E2_DESDOBR " 
			cQuery := "SELECT " + cCampos + "FROM " + RetSqlName("SE2") + " WHERE"
			cIndE2	:=IndexKey()
			If mv_par12 = 1
				cQuery += " E2_FILIAL = '" + xFilial("SE2") + "' AND "
			else
				cQuery += " E2_FILIAL BETWEEN '  ' AND 'ZZ' AND"
				cIndE2 :=Right(cIndE2,Len(cIndE2)-10)
			Endif
			cIndE2 := SqlOrder(cIndE2)

			dbSelectArea("SE2")
			dbCloseArea()
			dbSelectArea("SA1")

			cQuery += " E2_EMIS1 BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
			cQuery += " AND E2_FORNECE BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
			cQuery += " AND E2_EMIS1 <= '" + DTOS(dDataBase) + "'"
			cQuery += " AND E2_PREFIXO BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "'"
			cQuery += " AND E2_NATUREZ BETWEEN '" + mv_par14 + "' AND '" + mv_par15 + "'"
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY " + cIndE2

			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE2', .F., .T.)

			For ni := 1 to Len(aStru)
				If (aStru[ni,2] != 'C') .and. (aStru[ni,1] $ cCampos)
					TCSetField('SE2', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next
			cCampos := ""
		Else
	#ENDIF
		If mv_par12 = 1
			dbSetOrder(7)
			dbSeek(xFilial()+Dtos(mv_par01),.T.)
			cCondE2:="xFilial()==E2_FILIAL .and. E2_EMIS1>=mv_par01 .and. E2_EMIS1<=mv_par02"
		Else
			cArqTrab:=CriaTrab(NIL,.F.)
			AADD(aInd,cArqTrab)
         cIndE2:="Dtos(E2_EMIS1)+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE"
         IndRegua("SE2",cArqTrab,cIndE2,,,OemToAnsi(STR0016)) //"Selecionando Registros..."
			cCondE2:="E2_EMIS1>=mv_par01 .and. E2_EMIS1<=mv_par02"
			dbCommit()
			nIndex:=RetIndex("SE2")
			dbSelectArea("SE2")
			#IFNDEF TOP
				dbSetIndex(cArqTrab+OrdBagExt())
			#ENDIF
			dbSetOrder(nIndex+1)
			dbSeek(Dtos(mv_par01),.T.)
		Endif
		#IFDEF TOP
		Endif
		#ENDIF

	While SE2->(!Eof()) .and. &(cCondE2)

		IF SE2->E2_FORNECE < mv_par04 .or. SE2->E2_FORNECE > mv_par05 .or. SE2->E2_EMIS1 > dDataBase
			SE2->(dbSkip())
			Loop
		Endif

		If mv_par03 == 1 .or. SE2->E2_TIPO $ MVPROVIS
			SE2->(dbSkip())
			Loop
		Endif

		//Seleciona clientes por Conta Contabil
		If mv_par19 == 1
			dbSelectArea("SA2")
			MsSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
			If SA2->A2_CONTA < mv_par20 .or. SA2->A2_CONTA > mv_par21
				dbSelectArea("SE2")
				SE2->(dbSkip())
				Loop
			EndIf
		EndIf

		If mv_par09 == 2 .and. (SE2->E2_TIPO $ MVPAGANT)
			SE2->(dbSkip())
			Loop
		Endif

		If mv_par09 == 3 .and. ! ( SE2->E2_TIPO $ MVPAGANT)
			SE2->(dbSkip())
			Loop
		Endif

		If !Empty( mv_par10 )
			If SE2->E2_PREFIXO < mv_par10
				SE2->(dbSkip())
				Loop
			Endif
		Endif

		If !Empty( mv_par11 )
			If SE2->E2_PREFIXO > mv_par11
				SE2->(dbSkip())
				Loop
			Endif
		Endif

		If ( SE2->E2_NATUREZ < mv_par14 .Or. SE2->E2_NATUREZ > mv_par15 )
			SE2->(dbSkip())
			Loop
		Endif

		If !Inside(SE2->E2_TIPO)
			SE2->(dbSkip())
			Loop
		Endif
		
		If AliasIndic("FI8")
			dbSelectArea("FI8")	
			dbSetOrder(2)
		  	If !(FI8->(MsSeek(xFilial("FI8")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))) .And. SE2->E2_DESDOBR $ "1#S"
				dbSelectArea("SE2")
			  	SE2->(dbSkip())
				Loop
			EndIf
		EndIf	
		If mv_par16 == 1
			dDataConv := SE2->E2_EMIS1			// emissao da contabilizacao
		Elseif mv_par16 == 2
			dDataConv := dDataBase
		Elseif mv_par16 == 3
			dDataConv := SE2->E2_VENCREA
		Else
			dDataConv := mv_par02
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava credito no arquivo de trabalho	- Emiss„o              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("cNomeArq",.T.)
		Replace CODIGO  With SE2->E2_FORNECE
		Replace LOJA	 With SE2->E2_LOJA
		Replace DATAX	 With SE2->E2_EMIS1
//		Replace NUMERO  With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
		Replace NUMERO  With SE2->E2_NUM
		Replace EMISSAO With SE2->E2_EMISSAO
		Replace VALOR	 With If(mv_par16==1,SE2->E2_VLCRUZ,xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0)))
		Replace HISTOR  With Iif(Empty(SE2->E2_HIST),STR0031,SE2->E2_HIST)
		Replace VENCREA With SE2->E2_VENCREA

		If !(SE2->E2_TIPO $ MVABATIM) .and. ! ( SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG)
			Replace DC		With "C"
		Else
			Replace DC		With "D"    //Abatimentos
		Endif
		MsUnlock()
		//Abatimentos que fizeram parte da fatura
		IF SE2->E2_TIPO $ MVABATIM .and. !Empty(SE2->E2_FATURA) .and. ;
				SE2->E2_FATURA != "NOTFAT" .and. SE2->E2_DTFATUR <= mv_par02

			Reclock("cNomeArq",.T.)
			Replace CODIGO 	With SE2->E2_FORNECE
			Replace LOJA		With SE2->E2_LOJA
			Replace DATAX		With SE2->E2_DTFATUR
//			Replace NUMERO 	With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
			Replace NUMERO 	With SE2->E2_NUM
			Replace EMISSAO	With SE2->E2_DTFATUR
			Replace VALOR		With If(mv_par16==1,SE2->E2_VLCRUZ,xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,dDataConv))
			Replace HISTOR 	With STR0035 + SE2->E2_FATURA  //"BX EMIS FAT "
			Replace VENCREA	With SE2->E2_VENCREA
			Replace DC		With "C"
			MsUnlock()
		Endif	
                 
		dbSelectArea("SE2")
		SE2->(dbSkip())
	Enddo

	#IFDEF TOP
		If TcSrvType() != "AS/400"
			DBSelectArea("SE2")
			DbCloseArea()
			ChkFile("SE2")
		Endif
	#ENDIF
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza na movimenta‡„o banc ria, os titulos do periodo	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")
dbSetOrder(4)

#IFDEF TOP
	If TcSrvType() != "AS/400"
		cAliasTmp := "NEWSE5"
		aStru := SE5->(dbStruct())
		cCondE5:=".T."                
		cCampos := 	"E5_FILIAL, E5_DATA, E5_TIPO, E5_MOEDA, E5_VALOR, E5_NATUREZ, E5_BANCO,"+;
					"E5_AGENCIA, E5_CONTA, E5_NUMCHEQ, E5_VENCTO, E5_RECPAG, E5_HISTOR, "+;
					"E5_TIPODOC, E5_VLMOED2, E5_SITUACA, E5_PREFIXO, E5_NUMERO, E5_PARCELA,"+;
					"E5_CLIFOR, E5_LOJA, E5_DTDIGIT, E5_MOTBX, E5_SEQ, E5_ORDREC, E5_VLJUROS,"+;
					"E5_VLMULTA, E5_VLCORRE, E5_VLDESCO, E5_FATURA, E5_TXMOEDA, E5_CLIENTE, "+;
					"E5_FORNECE, E5_VRETPIS, E5_VRETCOF, E5_VRETCSL, E5_PRETPIS, E5_PRETCOF,"+;
					"E5_PRETCSL"
		cQuery := "SELECT " + cCampos + "FROM " + RetSqlName("SE5") + " WHERE"
		cIndE5	:=IndexKey()
		If mv_par12 = 1
			cQuery += " E5_FILIAL = '" + xFilial("SE5") + "' AND "
		else
			cQuery += " E5_FILIAL BETWEEN '  ' AND 'ZZ' AND"	
			cIndE5 :=Right(cIndE5,Len(cIndE5)-10)
		Endif
		cIndE5 := SqlOrder(cIndE5)
		dbSelectArea("SA1")

		cQuery += " E5_DTDIGIT BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
		cQuery += " AND E5_NUMERO <> '" +space(TamSX3("E5_NUMERO")[1])+"'"
		cQuery += " AND E5_SITUACA <> 'C'"
		cQuery += " AND E5_DTDIGIT <= '"+DTOS(dDataBase)+ "'"
		cQuery += " AND E5_CLIFOR BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
		cQuery += " AND E5_PREFIXO BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "'"
		cQuery += " AND E5_NATUREZ BETWEEN '" + mv_par14 + "' AND '" + mv_par15 + "'"
		cQuery += " AND E5_TIPODOC IN ('VL','VM','BA','CP','LJ','V2','ES','PA','RA')" 
		cQuery += " AND D_E_L_E_T_ <> '*'"
        If cPaisLoc <> "BRA"
			cQuery += " AND (E5_TIPO NOT IN ('"+cSimb+"') AND E5_TIPODOC <> 'LJ' ) "
		Endif
        If mv_par03 == 1
			cQuery += " AND ((E5_RECPAG = 'R')"
			cQuery += " OR (E5_TIPODOC = 'ES' AND E5_RECPAG = 'P')"
			cQuery += " OR (E5_TIPO IN ('"+MV_CRNEG+"','"+MVRECANT+"') AND E5_RECPAG = 'P'))"
		Endif
		If mv_par03 == 2
			cQuery += " AND ((E5_RECPAG = 'P')"
			cQuery += " OR  (E5_TIPODOC = 'ES' AND E5_RECPAG = 'R')"
			cQuery += " OR  (E5_TIPO IN ('"+MV_CPNEG+"','"+MVPAGANT+"') AND E5_RECPAG = 'R'))"
		Endif

		cQuery += " ORDER BY " + cIndE5

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTmp, .F., .T.)

		For ni := 1 to Len(aStru)
			If (aStru[ni,2] != 'C') .and. (aStru[ni,1] $ cCampos)
				TCSetField(cAliasTmp, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
			Endif
		Next
		cCampos := ""
	Else
#ENDIF
	cAliasTmp := "SE5"
	If mv_par12 = 1
		dbSeek(xFilial(),.T.)
		cCondE5:="xFilial()==E5_FILIAL"
	Else
		cArqTrab :=CriaTrab(NIL,.F.)
		AADD(aInd,cArqTrab)
		cIndE5	:=IndexKey()
		cIndE5	:=Right(cIndE5,Len(cIndE5)-10)
		IndRegua("SE5",cArqTrab,cIndE5,,,OemToAnsi(STR0016))  //"Selecionando Registros..."
		cCondE5:=".T."
		dbCommit()
		nIndex:=RetIndex("SE5")
		dbSelectArea("SE5")
		#IFNDEF TOP
			dbSetIndex(cArqTrab+ordBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
	Endif

	#IFDEF TOP
	Endif
	#ENDIF

If mv_par12 == 2
	If mv_par03 == 1
		// SE1
		dbSelectArea("SE1")
		dbSetOrder(1)
		cArqTrab :=CriaTrab(NIL,.F.)
		AADD(aInd,cArqTrab)
		cIndE1	:=IndexKey()
		cIndE1	:=Right(cIndE1,Len(cIndE1)-10)
		IndRegua("SE1",cArqTrab,cIndE1,,,OemToAnsi(STR0016)) //"Selecionando Registros..."
		dbCommit()
		nIndex:=RetIndex("SE1")
		dbSelectArea("SE1")
		#IFNDEF TOP
			dbSetIndex(cArqTrab+OrdBagExT())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGotop()
	Endif
	If mv_par03 == 2
		// SE2
		dbSelectArea("SE2")
		dbSetOrder(1)
		cArqTrab :=CriaTrab(NIL,.F.)
		AADD(aInd,cArqTrab)
		cIndE2	:=IndexKey()
		cIndE2	:=Right(cIndE2,Len(cIndE2)-10)
		IndRegua("SE2",cArqTrab,cIndE2,,,OemToAnsi(STR0016) )  //"Selecionando Registros..."
		dbCommit()
		nIndex:=RetIndex("SE2")
		dbSelectArea("SE2")
		#IFNDEF TOP
			dbSetIndex(cArqTrab+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
	Endif
Endif

dbSelectArea(cAliasTmp)

While !Eof() .and. &(cCondE5)

	IF (Empty(E5_NUMERO)) .or. (E5_SITUACA = "C") .or. (E5_DTDIGIT > dDataBase)
		dbskip()
		Loop
	Endif
	If	!(cAliasTmp)->E5_TIPODOC $ "VL/VM/BA/CP/V2/LJ/ES/PA/RA"
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	If (cAliasTmp)->E5_MOTBX == "DSD"
		(cAliasTmp)->(dbSkip())
		Loop
	EndIf	
    //Ignorar baixas do Loja de titulos a vista
	If cPaisLoc <> "BRA" .And. E5_RECPAG=='R' .And. IsMoney((cAliasTmp)->E5_TIPO) .And. E5_TIPODOC == "LJ"
		(cAliasTmp)->(dbSkip())
		Loop
    EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe estorno para esta baixa                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lTemBxCan := .F.
	dbSelectArea(cAliasTmp)
	If TemBxCanc(	(cAliasTmp)->(	E5_PREFIXO+E5_NUMERO	+;
										   E5_PARCELA+E5_TIPO	+;
											E5_CLIFOR+E5_LOJA+E5_SEQ))
		If mv_par17 == 2
			(cAliasTmp)->( dbSkip())
			Loop
		Else
			lTemBxCan := .T.
		EndIf
	Endif

	//Movimentacao de Adiantamentos (PA/RA)
	If	(E5_TIPO $ MVRECANT .and. E5_TIPODOC == "RA") .or. (E5_TIPO $ MVPAGANT .and. E5_TIPODOC == "PA")
		dbskip()
		Loop
	Endif

	If	((cAliasTmp)->E5_TIPO $ MVRECANT) .and. (cAliasTmp)->E5_TIPODOC == "ES" .and. mv_par03 == 1
		dbSelectArea("SE1")
		If mv_par12 = 1
			SE1->(dbSetOrder(1))
			SE1->(dbSeek(xFilial()+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))
		Else
			SE1->(dbSeek((cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))
		Endif
		If !(Found())
			dbSelectArea(cAliasTmp)
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif

	If	((cAliasTmp)->E5_TIPO $ MVPAGANT) .and. (cAliasTmp)->E5_TIPODOC == "ES"  .and. mv_par03 == 2
		dbSelectArea("SE2")
		If mv_par12 = 1
			SE2->(dbSetOrder(1))
			SE2->(dbSeek(xFilial()+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
		Else
			SE2->(dbSeek((cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
		Endif
		If !(Found())
			dbSelectArea(cAliasTmp)
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif
	dbSelectArea(cAliasTmp)

	IF E5_DTDIGIT < mv_par01 .or. E5_DTDIGIT > mv_par02 
		dbskip()
		Loop
	Endif

	IF E5_CLIFOR < mv_par04  .or. E5_CLIFOR > mv_par05 
		dbskip()
		Loop
	Endif

	If !Empty( mv_par10 )											 
		If (cAliasTmp)->E5_PREFIXO < mv_par10
			dbskip()
			Loop
		Endif
	Endif

	If !Empty( mv_par11 )
		If (cAliasTmp)->E5_PREFIXO > mv_par11									  
			dbskip()
			Loop
		Endif
	Endif
	If ( (cAliasTmp)->E5_NATUREZ < mv_par14 .Or. (cAliasTmp)->E5_NATUREZ > mv_par15 ) 
		dbskip()
		Loop
	Endif

	If (cAliasTmp)->E5_RECPAG == "R" .and. mv_par03 == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par09 == 2 .and. (E5_TIPO $ MVRECANT) // So'Normais
			dbskip()
			Loop
		Endif

		If mv_par09 == 3 .and. !(E5_TIPO $ MVRECANT)  //So'Adiantamentos
			dbskip()
			Loop
		Endif

	ElseIf (cAliasTmp)->E5_RECPAG == "P" .and. mv_par03 == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par09 == 2 .and. (E5_TIPO $ MVPAGANT) // So'Normais
			dbskip()
			Loop
		Endif
		If mv_par09 == 3 .and. !(E5_TIPO $ MVPAGANT) //So'Adiantamentos
			dbskip()
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ignora PA's pagos com Junta de Cheque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (E5_TIPO $ MVPAGANT) .and. E5_TIPODOC == "BA" .And. !E5_MOTBX $ "CMP"
			dbskip()
			Loop
		Endif
	Endif

	If mv_par03 == 1 .and. (cAliasTmp)->E5_RECPAG == "R" .and. (cAliasTmp)->E5_TIPODOC =="ES" .and. !((cAliasTmp)->E5_TIPO $ MVRECANT+"/"+MV_CRNEG)
		dbskip()
		loop
	Elseif mv_par03 == 2 .and. (cAliasTmp)->E5_RECPAG == "P" .and. (cAliasTmp)->E5_TIPODOC =="ES"  .and. !((cAliasTmp)->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG)
		dbskip()
		loop
	Endif

	IF mv_par03 == 1 .and. (cAliasTmp)->E5_RECPAG != "R"
		If (!((cAliasTmp)->E5_TIPO $ MVRECANT+"/"+MV_CRNEG ) .AND. (cAliasTmp)->E5_TIPODOC !="ES") .or. ; //Baixa de RA
			((cAliasTmp)->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .AND. (cAliasTmp)->E5_TIPODOC =="ES") .or. ; //Estorno da Baixa de PA
			(( (cAliasTmp)->E5_TIPO $ MVRECANT) .AND. mv_par09 == 2).or. ;
			(!((cAliasTmp)->E5_TIPO $ MVRECANT) .AND. mv_par09 == 3)

			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif
	IF mv_par03 == 2 .and. (cAliasTmp)->E5_RECPAG != "P"
		If (!( (cAliasTmp)->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG ) .AND. (cAliasTmp)->E5_TIPODOC !="ES") .or.;   //Baixa de PA
			((cAliasTmp)->E5_TIPO $ MVRECANT+"/"+MV_CRNEG .AND. (cAliasTmp)->E5_TIPODOC =="ES") .or. ; //Estorno da Baixa de RA
			(( (cAliasTmp)->E5_TIPO $ MVPAGANT) .AND. mv_par09 == 2).or. ;
			(!((cAliasTmp)->E5_TIPO $ MVPAGANT) .AND. mv_par09 == 3)

			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif

	If mv_par03 == 1 		 // Se for baixa de adiantamentos
		If (cAliasTmp)->E5_RECPAG == "R" .and. E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .AND. (cAliasTmp)->E5_TIPODOC $ "VL/BA/DC/D2/MT/JR/J2/M2/CM/C2/CX"
			dbskip()
			LOOP
		Endif
	Endif

	If mv_par03 == 2			// Se for baixa de adiantamentos
		If (cAliasTmp)->E5_RECPAG == "P" .and. E5_TIPO $ MVRECANT+"/"+MV_CRNEG .AND. (cAliasTmp)->E5_TIPODOC $ "VL/BA/DC/D2/MT/JR/J2/M2/CM/C2/CX"
			dbskip()
			LOOP
		Endif
	Endif

	If cPaisLoc<>"BRA" .and. E5_TIPO=="EF |TF" .and. !Empty(E5_ORDREC)
		dbskip()
		Loop
	Endif

	If ! Inside((cAliasTmp)->E5_TIPO)
		dbskip()
		Loop
	Endif

	IF Empty(E5_NUMERO) .or. E5_SITUACA = "C"
		dbSkip()
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza o cliente ou fornecedor								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCarteira := E5_RECPAG
	If E5_RECPAG == "R"
		If ( E5_TIPO$ MVPAGANT+"/"+MV_CPNEG).and.E5_TIPODOC $ "BAüVL" ;
				.OR. E5_TIPODOC =="ES"
			cCarteira := "P"        //Baixa de adiantamento (inverte)
		Endif
		IF	(E5_TIPO$ MVRECANT+"/"+MV_CRNEG)
			cCarteira := "R"		  //Cancelamento da Baixa Adiantamento
		Endif
	Endif

	If E5_RECPAG == "P"
		If (E5_TIPO$MVRECANT+"/"+MV_CRNEG).and.E5_TIPODOC $ "BAüVL" ;
				.OR. E5_TIPODOC =="ES"
			cCarteira := "R"        //Baixa de adiantamento (inverte)
		Endif
		IF	(E5_TIPO$ MVPAGANT+"/"+MV_CPNEG)
			cCarteira := "P"		  //Cancelamento da Baixa Adiantamento
		Endif
	Endif

	dbSelectArea(cAliasTmp)
	IF cCarteira == "R"
		If mv_par12 = 1
			SE1->(dbSetOrder(1))
			SE1->(dbSeek(xFilial()+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))
		Else
			SE1->(dbSeek((cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))
		Endif
		If SE1->(!Found())
			dbSelectArea(cAliasTmp)
			DbSkip()
			Loop
		Else
			//Seleciona clientes por Conta Contabil
			If mv_par19 == 1
				dbSelectArea("SA1")
				MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
				If SA1->A1_CONTA < mv_par20 .or. SA1->A1_CONTA > mv_par21
					dbSelectArea(cAliasTmp)
					dbSkip()
					Loop
				Endif
			Endif			
		Endif
	Else
		If mv_par12 = 1
			SE2->(dbSetOrder(1))
			SE2->(dbSeek(xFilial()+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
		Else
			SE2->(dbSeek((cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
		Endif
		If SE2->(!Found())
			dbSelectArea(cAliasTmp)
			DbSkip()
			Loop
		Else
			//Seleciona clientes por Conta Contabil
			If mv_par19 == 1
				dbSelectArea("SA2")
				MsSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
				If SA2->A2_CONTA < mv_par20 .or. SA2->A2_CONTA > mv_par21
					dbSelectArea(cAliasTmp)
					dbSkip()
					Loop
				Endif
			Endif	
		Endif
	Endif
	IF cCarteira == "R"
		dEmissao:=SE1->E1_EMISSAO
		dVencto :=SE1->E1_VENCREA
		nMoedaT	:=	SE1->E1_MOEDA
		If mv_par16 == 1
			dDataConv := SE1->E1_EMISSAO
		Elseif mv_par16 == 2
			dDataConv := dDataBase
		Elseif mv_par16 == 3
			dDataConv := SE1->E1_VENCREA
		Else
			dDataConv := mv_par02
		Endif
	Else
		dEmissao:=SE2->E2_EMISSAO
		dVencto :=SE2->E2_VENCREA
		nMoedaT	:=	SE2->E2_MOEDA
		If mv_par16 == 1
			dDataConv := SE2->E2_EMIS1
		Elseif mv_par16 == 2
			dDataConv := dDataBase
		Elseif mv_par16 == 3
			dDataConv := SE2->E2_VENCREA
		Else
			dDataConv := mv_par02
		Endif
	Endif
	aDados[1] := (cAliasTmp)->E5_CLIFOR
	aDados[2] := (cAliasTmp)->E5_LOJA
	aDados[3] := (cAliasTmp)->E5_DTDIGIT
//	aDados[4] := (cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA)
	aDados[4] := (cAliasTmp)->(E5_NUMERO)
	aDados[5] := (cAliasTmp)->E5_DATA
	aDados[6] := (cAliasTmp)->E5_HISTOR
	aDados[7] := (cAliasTmp)->E5_RECPAG
	aDados[8] := (cAliasTmp)->E5_TIPO
	aDados[9] := (cAliasTmp)->E5_TIPODOC
	JaImpDsPCC := .F.

	nValliq := IIf(cPaisLoc=="BRA",(cAliasTmp)->E5_VALOR,xMoeda((cAliasTmp)->E5_VLMOED2,nMoedaT,1,IIf(mv_par16!=1,dDataConv,(cAliasTmp)->E5_DATA)))
	If mv_par08 == 2  //  Nao Imprime valor Financeiro
		If cPaisLoc == "BRA"
			nValliq -=	(cAliasTmp)->(E5_VLJUROS + E5_VLMULTA + E5_VLCORRE - E5_VLDESCO)
		Else
			nVlFin := (cAliasTmp)->(E5_VLJUROS + E5_VLMULTA + E5_VLCORRE - E5_VLDESCO)

			//Converto titulos em moeda forte para data limite do relat[orio
			If mv_par16!=1
				//Acho valor em dolar do dia da baixa
				nVlFin := Round(NoRound(xMoeda(nVlFin,1,nMoedaT,(cAliasTmp)->E5_DATA,3),3),2)

				//Acho valor em dolar do dia da data conforme mv_par16
				nVlFin := Round(NoRound(xMoeda(nVlFin,nMoedaT,1,dDataConv,3),3),2)
			Endif	
			nValliq -=	nVlFin
		Endif
	Endif
	If (cAliasTmp)->E5_TIPODOC == "VM" // Correcao Monetaria
		GravaTrab("C",dEmissao,dVencto,nValliq,aDados,dDataConv,cAliasTmp)  // Registro principal
	Else
		GravaTrab("B",dEmissao,dVencto,nValliq,aDados,dDataConv,cAliasTmp)  // Registro principal
	Endif
	dbSelectArea(cAliasTmp)
	If mv_par08 == 1 .and. !lTemBxCan  // Imprime valor financeiro
		For n := 1 to 4
			DO CASE
				CASE n == 1		
					cCampo := "E5_VLJUROS"
					cTipo  := "J"
					aDados[6] := STR0036 //"Juros s/ Baixa"
				CASE n == 2		
					cCampo := "E5_VLMULTA"
					cTipo  := "M"
					aDados[6] := STR0037 //"Multa s/ Baixa"
				CASE n == 3		
					cCampo := "E5_VLDESCO"
					cTipo  := "D"
					aDados[6] := STR0038 //"Desconto s/ Baixa"
				CASE n == 4		
					cCampo := "E5_VLCORRE"
					cTipo  := "C"
					aDados[6] := STR0039 //"C.Monetaria s/ Baixa"
			ENDCASE
			If &(cCampo) != 0 .and. cPaisLoc == "BRA"
				GravaTrab(cTipo,dEmissao,dVencto,&(cCampo),aDados,dDataConv,cAliasTmp)  // Registro principal	

			ElseIf &(cCampo) != 0 .and. cPaisLoc != "BRA"
				nVlFin := &(cCampo)
	
				//Converto titulos em moeda forte para data limite do relat[orio
				If mv_par16!=1
					//Acho valor em dolar do dia da baixa
					nVlFin := Round(NoRound(xMoeda(nVlFin,1,nMoedaT,(cAliasTmp)->E5_DATA,3),3),2)

					//Acho valor em dolar do dia limite do relat[orio
					nVlFin := Round(NoRound(xMoeda(nVlFin,nMoedaT,1,dDataConv,3),3),2)
				Endif	
			Endif
		Next				
	Endif
	dbSelectArea(cAliasTmp)
	dbSkip()
Enddo
#IFDEF TOP
	If TcSrvType() != "AS/400"
		DBSelectArea(cAliasTmp)
		DbCloseArea()
		ChkFile("SE5")
	Endif
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia rotina de impressao											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cNomeArq")
dbGoTop()

ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com colunas da impressao										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam	:= TAMSX3("E1_CLIENTE")
aColu := IIF (aTam[1] > 6,{053,073,084,095,117,132},{039,059,070,081,103,118})

nHdl := FOpen (_cArq,FO_READWRITE + FO_EXCLUSIVE)
     
/*
	_cString := "|I510|CONTA|CONTA|C|11||12|"+ CRLF
	_cString += "|I510|CODIGO|CODIGO|C|6||7|"+ CRLF
	_cString += "|I510|LOJA|LOJA|C|2||5|"+ CRLF
	_cString += "|I510|NOME|NOME|C|30||30|"+ CRLF
	_cString += "|I510|DATAX|ENTRADA|C|8||8|"+ CRLF
	_cString += "|I510|NUMERO|NUMERO|C|7||7|"+ CRLF
	_cString += "|I510|EMISSAO|EMISSAO|C|8||8|"+ CRLF
	_cString += "|I510|VENC|VENCTO|C|8||8|"+ CRLF
	_cString += "|I510|VALOR|VALOR|N|8|2|10|"+ CRLF
	_cString += "|I510|HISTORICO|HISTORICO|C|49||49|"+ CRLF
	_cString += "|I510|DC|DC|C|1||3|"+ CRLF
	FWrite(nHdl,_cString)

If nHdl == -1   
   MsgStop('Erro de abertura : FERROR '+str(ferror(),4))
Else   
   MsgStop('Arquivo aberto com sucesso.')   
Endif
*/

While !Eof()

	IncProc()             

	_cString := ""
/*
	_cString := "PIPE + "I550" + PIPE "
*/
	IF mv_par03==1
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1") + cNomeArq->CODIGO + cNomeArq->LOJA))
	else
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2") + cNomeArq->CODIGO + cNomeArq->LOJA))
	endif

	_cString += alltrim (iif (mv_par03==1,SA1->A1_CONTA,"211010001")) + PIPE //alltrim (iif (mv_par03==1,SA1->A1_CONTA,SA2->A2_CONTA)) + PIPE
	_cString += alltrim (cNomeArq->CODIGO) + PIPE
	_cString += alltrim (cNomeArq->LOJA) + PIPE                     
	_cString += Left (iif (mv_par03==1,SA1->A1_NOME,SA2->A2_NOME),30) + PIPE    
	_cString += alltrim (DtoC(cNomeArq->DATAX)) + PIPE
	_cString += alltrim (cNomeArq->NUMERO) + PIPE
	_cString += alltrim (DtoC(cNomeArq->EMISSAO)) + PIPE
	_cString += alltrim (DtoC(cNomeArq->VENCREA)) + PIPE
	_cString += alltrim (Transform (VALOR,"@e 999999999.99")) + PIPE
	_cString += alltrim (cNomeArq->HISTOR) + PIPE
	_cString += alltrim (cNomeArq->DC) + CRLF

	FWrite (nHdl,_cString )
	dbSkip()
Enddo

FClose(nHdl)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga arquivo e indice temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cNomeArq")
dbCloseArea()
Ferase(cNomeArq+GetDBExtension())
Ferase(cNomeArq+OrdBagExt())

#IFDEF TOP
	If TcSrvType() != "AS/400"
		dbSelectArea("SE1")
		dbCloseArea()
		ChKFile("SE1")
		dbSelectArea("SE1")
		dbSetOrder(1)

		dbSelectArea("SE2")
		dbCloseArea()
		ChKFile("SE2")
		dbSelectArea("SE2")
		dbSetOrder(1)

		dbSelectArea("SE5")
		dbSetOrder(1)
	Else
#ENDIF
		dbSelectArea("SE1")
		RetIndex("SE1")
		dbSetOrder(1)
		Set Filter To
	
		dbSelectArea("SE2")
		RetIndex("SE2")
		dbSetOrder(1)
		Set Filter To
	
		dbSelectArea("SE5")
		RetIndex("SE5")
		dbSetOrder(1)
		Set Filter To
#IFDEF TOP
	Endif
#ENDIF

For nI:=1 to Len(aInd)
	If File(aInd[nI]+OrdBagExt())
		Ferase(aInd[nI]+OrdBagExt())
	Endif
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GravaTrab³ Autor ³ Wagner Xavier 		  ³ Data ³ 25.11.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registro de trabalho.										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GravaTrab() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaTrab(cTipo,dEmissao,dVencto,nValor,aDados,dDataConv,cAliasTmp)
LOCAL cDCR,cDCP,cAlias:=Alias()
Local nMoedaBco	:=	1
Local aImp10925 := {}
Local nX := 0
Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ; 
				 !Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
				 !Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
				 !Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta vetor com os impostos que devem gerar movimentos de historico ³
//³Apenas movimentos a pagar ou estorno de pagamentos                	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aDados[7] == 'P' .and. aDados[9] != 'ES') .or. (aDados[7] == 'R' .and. aDados[9] = 'ES')
	aadd(aImp10925,{cAliasTmp+"->E5_VRETPIS","Pis"})
	aadd(aImp10925,{cAliasTmp+"->E5_VRETCOF","Cofins"})
	aadd(aImp10925,{cAliasTmp+"->E5_VRETCSL","Csll"})  
Endif

If cPaisLoc	# "BRA"
	If !Empty((cAliasTmp)->E5_BANCO+(cAliasTmp)->E5_AGENCIA+(cAliasTmp)->E5_CONTA)
		SA6->(DbSetOrder(1))
		SA6->(DbSeek(xFilial()+(cAliasTmp)->E5_BANCO+(cAliasTmp)->E5_AGENCIA+(cAliasTmp)->E5_CONTA))
		nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
	EnDif
	nValor	:=	Iif( nValor=Nil,Round(xMoeda((cAliasTmp)->E5_VALOR,nMoedaBco,1,IIf(mv_par16!=1,dDataConv,(cAliasTmp)->E5_DATA),nDecs+1),nDecs),nValor )
Endif

If cTipo $ "B#D"
	cDCR="C"
	cDCP="D"
ElseIf cTipo $ "C"
	If nValor < 0   //Variacao monetaria negativa
		cDCR="C"
		cDCP="D"
		nValor := ABS(nValor)
	Else			
		cDCR="D"
		cDCP="C"
	Endif		
Else
	cDCR="D"
	cDCP="C"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registro no arquivo de trabalho 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reclock("cNomeArq",.t.)
Replace CODIGO  With aDados[1]	// SE5->E5_CLIFOR
Replace LOJA	 With aDados[2]	// SE5->E5_LOJA
Replace DATAX	 With aDados[3]	// SE5->E5_DTDIGIT
Replace NUMERO  With aDados[4]	// SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA
Replace VALOR	 With nValor
Replace EMISSAO With dEmissao
Replace HISTOR  With Iif(Empty(aDados[6]) .Or.;
                         Upper(aDados[6]) = Upper(OemToAnsi(STR0033)),;  // "Valor recebido s/ Titulo"
                         OemtoAnsi(STR0034), aDados[6]) // "Baixa de Titulo"
Replace VENCREA With dVencto

IF aDados[7] = "R" 					//SE5->E5_RECPAG
	Replace DC With Iif((!(aDados[8] $ MVRECANT+"/"+MV_CRNEG) .or.;      //TIPO
		aDados[9]=="ES" ) .and. (!(aDados[8] $ MVPAGANT+"/"+MV_CPNEG .and. (cAliasTmp)->E5_MOTBX = "CMP" .and. aDados[9]=="ES")) ;  //Estorno de compensacao do adiantamento
		,cDCR,cDCP)      //TIPODOC  VALOR
Else
	Replace DC With Iif((!( aDados[8] $ MVPAGANT+"/"+MV_CPNEG) .or. ;
		aDados[9]=="ES" ) .and. (!( aDados[8] $ MVRECANT+"/"+MV_CRNEG .and. (cAliasTmp)->E5_MOTBX = "CMP" .and. aDados[9]=="ES")) ;   //Estorno de compensacao do adiantamento
		,cDCP,cDCR) 
Endif

//Gera movimentos de histórico em casos de retenção de pis, cofins e csll
For nX:= 1 To Len(aImp10925)
	If &(aImp10925[nX][1]) > 0 .And. lPccBaixa .And. Empty((cAliasTmp)->(E5_PRETPIS+E5_PRETCOF+E5_PRETCSL)) .And. !JaImpDsPCC						
		Reclock("cNomeArq",.T.)
		Replace CODIGO		With (cAliasTmp)->E5_CLIFOR
		Replace LOJA		With (cAliasTmp)->E5_LOJA
		Replace DATAX		With (cAliasTmp)->E5_DATA
//		Replace NUMERO		With (cAliasTmp)->E5_PREFIXO+(cAliasTmp)->E5_NUMERO+(cAliasTmp)->E5_PARCELA
		Replace NUMERO		With (cAliasTmp)->E5_NUMERO
		Replace EMISSAO	With (cAliasTmp)->E5_DATA
		Replace VALOR		With &(aImp10925[nX][1])
		Replace HISTOR		With STR0040 + " - " + aImp10925[nX][2]  //Desc.Imposto
		Replace VENCREA	With (cAliasTmp)->E5_DATA
		Replace DC			With "D"
		MsUnlock()
	Endif
Next 

JaImpDsPCC := .T.

MsUnlock()
dbSelectArea(cAlias)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Inside 	³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³         																	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function InSide(cTp)
IF mv_par13 != 1 .And. Empty(cTipos)
	Return .t.
Else
	Return (cTp$cTipos)
Endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Evandro Mugnol       ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG  VARIAVL   TIPO  TAM DEC PRESEL GSC  VALID         	VAR01       DEF01              	DEFSPA1             DEFENG1             CNT01 VAR02 	DEF02              DEFSPA2          DEFENG2             CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    PYME   GRPSXG
AADD(_aRegs,{_cPerg,"01","A partir de ?         				",	"",	 "",		"mv_ch1",	"D",	08, 0, 0, 		"G", "", 			"mv_par01",	"",						"",                 "",                 "",	 "",	"",				    "",			    	"",		    		  "",	  "",   "",    "",      "",       "",	"",	  "",	 "",      "",      "",   "",   "",		"",		 "",	  "",	"",	  "S",	 ""})
AADD(_aRegs,{_cPerg,"02","Ate a Data ?         					",	"",	 "",		"mv_ch2",	"D",	08, 0, 0, 		"G", "", 			"mv_par02",	"",						"",                 "",                 "",	 "",	"",				    "",		    		"",			    	  "",   "",   "",    "",       "",      "",	"",	  "",	 "",      "",      "",   "",   "",		"",		 "",	  "",	"",	  "S",   ""})
AADD(_aRegs,{_cPerg,"03","Referente a ?        	  				",	"",	 "",		"mv_ch3",	"N",	01, 0, 0, 		"C", "", 			"mv_par03",	"Clientes",          "",                 "",                 "",	 "",	"Fornecedores",    "",	    			"",				     "",   "",   "",    "",       "",      "",	"",	  "",	 "",      "",      "",   "",   "",		"",		 "",	  "",	"",	  "S",   ""})
AADD(_aRegs,{_cPerg,"04","Do codigo ?          	 				",	"",	 "",		"mv_ch4",	"C",	06, 0, 0, 		"G", "", 			"mv_par04",	"",						"",                 "",                 "",	 "",	"",				    "",   				"",					  "",   "",   "",    "",       "",      "",	"",	  "",	 "",      "",      "",   "",   "",		"",		 "",	  "",	"",   "S",	 ""})
AADD(_aRegs,{_cPerg,"05","Ate o codigo ?                	   ",  "",   "",    	"mv_ch5",	"C", 	06, 0, 1, 		"G", "", 			"mv_par05", "",                 	"",                 "",                 "",   "", 	"",  			       "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"06","Apartir da Folha ?            	   ",  "",   "",    	"mv_ch6",	"N", 	03, 0, 1, 		"G", "", 			"mv_par06", "",                 	"",                 "",                 "",   "", 	"",  			       "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"07","Ate a Folha ?                 	   ",  "",   "",    	"mv_ch7",	"N", 	03, 0, 1, 		"G", "", 			"mv_par07", "",                 	"",                 "",                 "",   "", 	"", 			       "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"08","Impr.Vlr.Financeiro ?         	   ",  "",   "",    	"mv_cha",	"N", 	01, 0, 1, 		"C", "", 			"mv_par08", "Sim",               "",                 "",                 "",   "", 	"Nao",             "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"09","Imprime ?                     	   ",  "",   "",    	"mv_chb",	"N", 	01, 0, 1, 		"C", "", 			"mv_par09", "Todos",            	"",                 "",                 "",   "", 	"Normais",         "",              "",                 "",   "",   "Adiantamentos","","",    "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"10","Prefixo de ?                  	   ",  "",   "",    	"mv_chc",	"C", 	03, 0, 1, 		"G", "", 			"mv_par10", "",                  "",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"11","Prefixo Ate ?                 	   ",  "",   "",    	"mv_chd",	"C", 	03, 0, 1, 		"G", "", 			"mv_par11", "",                 	"",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"12","Gera por: ?                	  	   ",  "",   "",    	"mv_che",	"N", 	01, 0, 1, 		"C", "", 			"mv_par12", "Filial",        	   "",                 "",                 "",   "", 	"Empresa",         "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"13","Seleciona tipos ?             	   ",  "",   "",    	"mv_chf",	"N", 	01, 0, 1, 		"C", "", 			"mv_par13", "Sim",          	   "",                 "",                 "",   "", 	"Nao",             "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"14","Natureza de ?                 	   ",  "",   "",    	"mv_chg",	"C", 	10, 0, 1, 		"G", "", 			"mv_par14", "",                 	"",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SED","S",   ""})
AADD(_aRegs,{_cPerg,"15","Natureza ate ?                	   ",  "",   "",    	"mv_chh",	"C", 	10, 0, 1, 		"G", "", 			"mv_par15", "",	               "",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SED","S",   ""})
AADD(_aRegs,{_cPerg,"16","Converte por ?                	   ",  "",   "",    	"mv_chi",	"N", 	01, 0, 1, 		"C", "", 			"mv_par16", "Data de Emissao",  	"",                 "",                 "",   "", 	"Data Base",       "",              "",                 "",   "",   "Vencto",     "",      "",      "","","Data Final","","",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"17","Lista Estorno Baixa ?         	   ",  "",   "",    	"mv_chj",	"N", 	01, 0, 1, 		"C", "", 			"mv_par17", "Sim",              	"",                 "",                 "",   "", 	"Nao",             "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"18","Historico ?                   	   ",  "",   "",    	"mv_chm",	"N", 	01, 0, 1, 		"C", "", 			"mv_par18", "Parcial",	         "",                 "",                 "",   "", 	"Total",           "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"19","Filtra Contas Contabeis ?     	   ",  "",   "",    	"mv_chn",	"N", 	01, 0, 1, 		"C", "", 			"mv_par19", "Sim",              	"",                 "",                 "",   "", 	"Nao",             "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"20","Conta Inicial ?               	   ",  "",   "",    	"mv_cho",	"C", 	20, 0, 1, 		"G", "", 			"mv_par20", "",                 	"",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"21","Conta Final ?                 	   ",  "",   "",    	"mv_chp",	"C", 	20, 0, 1, 		"G", "", 			"mv_par21", "",                 	"",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})
AADD(_aRegs,{_cPerg,"22","Nome do arquivo texto ?       	   ",  "",   "",    	"mv_chq",	"C", 	50, 0, 1, 		"G", "naovazio()","mv_par22", "",                 	"",                 "",                 "",   "", 	"",                "",              "",                 "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   ""})


// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
/*/              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Informe a data inicial a ser considerada", " no filtro.                             ", "                                        "}})
AADD (_aHelps, {"02", {"Informe a data final a ser considerada  ", "no filtro.                              ", "                                        "}})
AADD (_aHelps, {"03", {"Selecione o tipo desejado, cliente ou   ", "fornecedor.                             ", "                                        "}})
AADD (_aHelps, {"04", {"Informe o codigo incial a ser considerad", "o no filtro.                            ", "                                        "}})
AADD (_aHelps, {"05", {"Informe o codigo final a ser considerado", " no filtro.                             ", "                                        "}})
AADD (_aHelps, {"06", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"07", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"08", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"09", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"10", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"11", {"Informe a data inicial a ser considerada", " no filtro.                             ", "                                        "}})
AADD (_aHelps, {"12", {"Informe a data final a ser considerada  ", "no filtro.                              ", "                                        "}})
AADD (_aHelps, {"13", {"Numero do orçamento final               ", "                                        ", "                                        "}})
AADD (_aHelps, {"14", {"Data inicial de emissao dos orçamentos. ", "                                        ", "                                        "}})
AADD (_aHelps, {"15", {"Data final de emissao dos orçamentos.   ", "                                        ", "                                        "}})
AADD (_aHelps, {"16", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"17", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"18", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"19", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"20", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"21", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"22", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"23", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"24", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
AADD (_aHelps, {"25", {"Informe se o orçamento deve ou não ser  ", "visualizado antes da impressão.         ", "                                        "}})
*/


DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (_cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (_cPerg, .T.)
do while ! eof () .and. x1_grupo == _cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(_cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return