#INCLUDE "MLFINR565.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR565  ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 25/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Recibo de Adiantamentos do Caixinha	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR5565(void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function MLFR565()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cDesc1 := STR0001 //"Este relatorio ir  imprimir o recibo de adiantamentos"
LOCAL cDesc2 := STR0002 //"ou despesas efetuadas no Caixinha"
LOCAL cDesc3 := ""
LOCAL wnrel
LOCAL cString:="SEU"
LOCAL Tamanho := "P"    
Local _aAreax := U_SALVAAMB()

PRIVATE titulo := STR0003 //"Recibo de Despesas ou Adiantamento do Caixinha"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aReturn := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE aLinha  := { },nLastKey := 0
//PRIVATE cPerg   := "FNR565"
PRIVATE cPerg   := Padr("AFI565",Len(SX1->X1_GRUPO))
PRIVATE lMenu := .T.   //Controla se o relatorio foi chamado do menu ou da rotina de caixinha
PRIVATE nomeprog:= "ML_FINR565"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01            // Caixa De		                         ³
//³ mv_par02            // Caixa Ate                            ³
//³ mv_par03            // Data De                              ³
//³ mv_par04            // Data Ate                             ³
//³ mv_par05            // Numero do Documento De               ³
//³ mv_par06            // Numero do Documento Ate              ³
//³ mv_par07            // Recibos Por Pagina (1 ou 2)          ³
//³ mv_par08            // Emissao/Reemissão/Todos			       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ProcName(1) == "FA560INCLUI"
	cPerg := ""
	lMenu := .F.
Else
	pergunte(cperg,.F.) 
Endif
                 
If IsInCallStack("FA560INCLUI")
	pergunte(cperg,.F.) 
	U_GravaSX1(cPerg,"01",SEU->EU_CAIXA)
	U_GravaSX1(cPerg,"02",SEU->EU_CAIXA)
	U_GravaSX1(cPerg,"03",SEU->EU_EMISSAO)
	U_GravaSX1(cPerg,"04",SEU->EU_EMISSAO)
	U_GravaSX1(cPerg,"05",SEU->EU_NUM)
	U_GravaSX1(cPerg,"06",SEU->EU_NUM)
	pergunte(cperg,.F.) 	
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := "ML_FINR565"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,Tamanho,"",IIf(lMenu,.T.,.F.))

If nLastKey == 27
	U_SALVAAMB(_aAreax)
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27  
	U_SALVAAMB(_aAreax)
	Return
Endif
RptStatus({|lEnd| Fa565Imp(@lEnd,wnRel,cString)},titulo)

U_SALVAAMB(_aAreax)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA565Imp ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 25.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Recibo de Adiantamentos do Caixinha	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA565Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³          ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³          ³ cString - Mensagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FA565Imp(lEnd,wnRel,cString)

LOCAL CbCont
LOCAL CbTxt

LOCAL cChave
Local cExtenso:= ""
Local cExt1 := ""
Local cExt2 := ""
Local nTamData := 8
Local cMoeda := GetMv("MV_SIMB1")
Local aAreaSEU := SEU->(GetArea())
Local lRecFirst := .T.  //Controla se estou imprimindo o primeiro ou o segundo recibo
Local aRecno := {}
Local nX

#IFDEF TOP
	Local nI := 0
	Local aStru := {}
#ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont	:= 0
li 		:= 80
m_pag 	:= 1


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtragem dos recibos a serem impressos. Apenas se relatorio ³
//³ for chamado do Menu														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMenu
	dbSelectArea("SEU")
	dbSetOrder(4)		//Caixa/Dt. Digitacao/Numero
	#IFDEF TOP
		aStru		:= SEU->(dbStruct())
		cCondE5	:= ".T."
		cChave	:= "EU_FILIAL+EU_CAIXA+EU_EMISSAO+EU_NUM"
		cChave	:= SqlOrder(cChave)
	
		dbSelectArea("SEU")
		dbCloseArea()
		dbSelectArea("SA1")
		
		cQuery := ""
		aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
		cQuery := "SELECT "+SubStr(cQuery,2)
		cQuery +=         ",R_E_C_N_O_ RECSEU "
		cQuery += " FROM " + RetSqlName("SEU") + " WHERE"
		cQuery += " EU_FILIAL = '" + xFilial("SEU") + "'"
		cQuery += " AND EU_CAIXA	BETWEEN '" + mv_par01 + "' AND '" + mv_par02+ "'"	
		cQuery += " AND EU_EMISSAO	BETWEEN '" + Dtos(mv_par03) + "' AND '" + Dtos(mv_par04) + "'"   
		cQuery += " AND EU_NRCOMP	BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
		cQuery += " AND EU_TIPO IN ('01')"
		//cQuery += " AND EU_TIPO IN ('00','01')"
//		cQuery += " AND EU_NUM	BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
		If mv_par08 == 1
			cQuery += " AND EU_IMPRESS <> 'S'"
		ElseIf mv_par08 == 2
			cQuery += " AND EU_IMPRESS = 'S'"
		Endif					
		cQuery += " AND D_E_L_E_T_ <> '*'"
		cQuery += " ORDER BY " + cChave
				
		cQuery := ChangeQuery(cQuery)
				
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SEU', .F., .T.)
	
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				TCSetField('SEU', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
			Endif
		Next
	#ELSE
		//cCondE5	+='EU_TIPO$"00/01".and.'
		cCondE5	:='EU_FILIAL=="'+xFilial()+'".and.'
		cCondE5	+='EU_TIPO$"01".and.'
		cCondE5	+='EU_CAIXA>="'+mv_par01+'".And.'
		cCondE5	+='EU_CAIXA<="'+mv_par02+'".And.'
		cCondE5	+='DTOS(EU_EMISSAO)>="'+DTOS(mv_par03)+'".And.'
		cCondE5	+='DTOS(EU_EMISSAO)<="'+DTOS(mv_par04)+'".And.'
		If mv_par08 == 1
			cCondE5	+='EU_IMPRESS!="S".And.'
		ElseIf mv_par08 == 2
			cCondE5	+='EU_IMPRESS=="S".And.'		
		Endif
		cCondE5	+='EU_NUM>="'+mv_par05+'".And.'
		cCondE5	+='EU_NUM<="'+mv_par06+'"'
	
		cIndex	:= CriaTrab(nil,.f.)
		cChave	:= "EU_FILIAL+EU_CAIXA+DTOS(EU_EMISSAO)+EU_NUM"

		IndRegua("SEU",cIndex,cChave,,cCondE5,STR0006) //"Selecionando Registros..."
		nIndex := RetIndex("SEU")
		DbSelectArea("SEU")
		DbSetIndex(cIndex+OrdBagExt())
		DbSetOrder(nIndex+1)
		DbGoTop()
	#ENDIF
Endif	

SetRegua(RecCount())
fr565Param()  // Imprime folha de parametos se foi chamado do menu

While !Eof()

	IF lEnd
		@Prow()+1,001 PSAY OemToAnsi(STR0007) //"CANCELADO PELO OPERADOR"
		Exit
	EndIF

	IncRegua()
	If lMenu
		If mv_par07 == 1 .or. lRecFirst  // Se for um recibo por folha 
			lRecFirst := .F.
         li := 00
		ElseIf !lRecFirst
			lRecFirst := .T.		
         li := 32
   	Endif
	Else
		li := 00		
	Endif	

	// Cabecalho
	@ li,00 PSAY __PrtFatLine()
	li++
	@ li,00 PSAY __PrtLogo()
	li++
	@ li,00 PSAY __PrtFatLine()
	li+= 2
	@ li,00 PSAY __PrtLeft(SM0->M0_NOME)		// Empresa
	@ li,00 PSAY __PrtRight(STR0013+DTOC(dDataBase))	// Data EmissÆo do relatorio
	li++
	@ li,00 PSAY __PrtCenter(IIF(EU_TIPO == "00", STR0011,STR0012))	// Descri‡Æo do tipo de recibo
	li++
	@ li,00 PSAY __PrtCenter(STR0014+EU_NUM)	// Nro do Recibo
	li++
	@ li,00 PSAY __PrtCenter("Documento: "+SEU->EU_NRCOMP)	// Nro do doc

	nTamData := Len(DTOC(EU_EMISSAO))                  
	cBenef := ALLTRIM(EU_BENEF)           
	cValor := cMoeda+" "+ AllTrim(Transform(EU_VALOR-EU_DSALVIN,PesqPict("SEU","EU_VALOR",19,1)))

	li+=2
	@ li ,00 PSAY __PrtRight(cValor)
	li+=3
	@li,10 PSAY STR0008+DTOC(EU_EMISSAO)+ STR0009 //"Recebi em "###" a quantia de "

	aAreaSEU := SEU->(GetArea())
	cExtenso:= Extenso( SEU->EU_VALOR-SEU->EU_DSALVIN,.F.,1 )
	RestArea(aAreaSEU)
	Fr565Exten(cExtenso,@cExt1,@cExt2)

	@li,PCOL() PSAY cExt1

	If !Empty(cExt2) .or. Len(cExt1) >= 38
		li++
		@li,00 PSAY Alltrim(cExt2) +"."
	Else
		@li,PCOL()+2 PSAY "."		
	Endif	
	li++
	@li,00 PSAY STR0010+ALLTRIM(EU_HISTOR)+"." //"Este valor refere-se a "
	li+= 5
	@li,00 PSAY __PrtCenter(Replicate("-",Len(EU_BENEF)+6)) //"_______________"
	li++
	@li,00 PSAY __PrtCenter(AllTrim(EU_CAIXA)+" - "+cBenef)  //XXX - XXXXXXX
	@li+9,00 PSAY __PrtFatLine()

	#IFDEF TOP               
		If lMenu
			AAdd(aRecno,SEU->RECSEU)
	   Endif
	#ELSE
		dbSelectArea("SEU")
		RecLock("SEU")
		SEU->EU_IMPRESS := "S"
		MsUnlock()
	#ENDIF	
		
	//Se estou imprimindo via inclusao de movimento.	
	If !lMenu
		Exit
	Else
		dbSkip()
	Endif

Enddo

If lMenu
	#IFDEF TOP
		dbSelectArea("SEU")
		dbCloseArea()
		ChKFile("SEU")
		dbSelectArea("SEU")
		dbSetOrder(1)
	#ELSE
		dbSelectArea("SEU")
		dbClearFil()
		RetIndex( "SEU" )
		If !Empty(cIndex)
			FErase (cIndex+OrdBagExt())
		Endif
		dbSetOrder(1)
	#ENDIF
Endif	
// Atualiza flag de recibo impresso.
dbSelectArea("SEU")
For nX := 1 To Len(aRecno)
	DbGoto(aRecno[nX])
	RecLock("SEU")
	SEU->EU_IMPRESS := "S"
	MsUnlock()	
Next
If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif
MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fr565Param³ Autor ³ Mauricio Pequim Jr	  ³Data  ³ 24.04.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cabe‡alho do recibo  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³fr565cabec() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fr565Param()

Local cAlias
Local nLargura := 080
Local nLin:=0
Local aDriver := ReadDriver()
Local nCont:= 0 
Local cVar
Local uVar
Local cPicture
Local lWin := .f.
Local nRow
Local nCol
Local cNomprg:= "FINR565"

#DEFINE INIFIELD    Chr(27)+Chr(02)+Chr(01)
#DEFINE FIMFIELD    Chr(27)+Chr(02)+Chr(02)
#DEFINE INIPARAM    Chr(27)+Chr(04)+Chr(01)
#DEFINE FIMPARAM    Chr(27)+Chr(04)+Chr(02)

lPerg := If(GetMv("MV_IMPSX1") == "S" .and. lMenu ,.T.,.F.)

Private cSuf:=""

If TYPE("__DRIVER") == "C"
	If "DEFAULT"$__DRIVER
		lWin := .t.
	EndIf
EndIf

IF aReturn[5] == 1   // imprime em disco
   lWin := .f.    // Se eh disco , nao eh windows
Endif

nRow := PRow()
nCol := PCol()
SetPrc(0,0)
If aReturn[5] <> 2 // Se nao for via Windows manda os caracteres para setar a impressora
	If !lWin .and. __cInternet == Nil
		@ 0,0 PSAY &(aDriver[1])
	EndIf
EndIF
If GetMV("MV_CANSALT",,.T.) // Saltar uma página na impressão
	If GetMv("MV_SALTPAG",,"S") != "N"
		Setprc(nRow,nCol)
	EndIf	
Endif
// Impressão da lista de parametros quando solicitada
If lPerg .and. Substr(cAcesso,101,1) == "S"
	// Imprime o cabecalho padrao
	nLin := SendCabec(lWin, nLargura, cNomPrg, RptParam+" - "+Alltrim(Titulo), "", "", .F.)
	cAlias := Alias()
	DbSelectArea("SX1")
	DbSeek(cPerg)
	@ nLin+=2, 5 PSAY INIPARAM
	While !EOF() .AND. X1_GRUPO = cPerg
		cVar := "MV_PAR"+StrZero(Val(X1_ORDEM),2,0)
		@(nLin+=2),5 PSAY INIFIELD+RptPerg+" "+ X1_ORDEM + " : "+ AllTrim(X1Pergunt())+FIMFIELD
		If X1_GSC == "C"
			xStr:=StrZero(&cVar,2)
			If ( &(cVar)==1 )
				@ nLin,Pcol()+3 PSAY INIFIELD+X1Def01()+FIMFIELD
			ElseIf ( &(cVar)==2 )
				@ nLin,Pcol()+3 PSAY INIFIELD+X1Def02()+FIMFIELD
			ElseIf ( &(cVar)==3 )
				@ nLin,Pcol()+3 PSAY INIFIELD+X1Def03()+FIMFIELD
			ElseIf ( &(cVar)==4 )
				@ nLin,Pcol()+3 PSAY INIFIELD+X1Def04()+FIMFIELD
			ElseIf ( &(cVar)==5 )
				@ nLin,Pcol()+3 PSAY INIFIELD+X1Def05()+FIMFIELD
			Else					
				@ nLin,Pcol()+3 PSAY INIFIELD+''+FIMFIELD
			EndIf
		Else
			uVar := &(cVar)
			If ValType(uVar) == "N"
				cPicture:= "@E "+Replicate("9",X1_TAMANHO-X1_DECIMAL-1)
				If( X1_DECIMAL>0 )
					cPicture+="."+Replicate("9",X1_DECIMAL)
				Else
					cPicture+="9"
				EndIf
				@nLin,Pcol()+3 PSAY INIFIELD+Transform(Alltrim(Str(uVar)),cPicture)+FIMFIELD
			Elseif ValType(uVar) == "D"
				@nLin,Pcol()+3 PSAY INIFIELD+DTOC(uVar)+FIMFIELD
			Else
				@nLin,Pcol()+3 PSAY INIFIELD+uVar+FIMFIELD
			EndIf
		EndIf
		DbSkip()
	Enddo
	cFiltro := Iif (!Empty(aReturn[7]),MontDescr("SEU",aReturn[7]),"")
	nCont := 1
	If !Empty(cFiltro)
		nLin+=2
		@ nLin,5  PSAY  INIFIELD+ STR0015 + Substr(cFiltro,nCont,nLargura-19)+FIMFIELD   //"Filtro      : "
		While Len(AllTrim(Substr(cFiltro,nCont))) > (nLargura-19)
			nCont += nLargura - 19
			nLin+=1
			@ nLin,19	PSAY	INIFIELD+Substr(cFiltro,nCont,nLargura-19)+FIMFIELD
		Enddo
		nLin++
	EndIf
	nLin++
	@ nLin ,00  PSAY __PrtFatLine()+FIMPARAM
	DbSelectArea(cAlias)
EndIf
m_pag++
If Subs(__cLogSiga,4,1) == "S"
	__LogPages()
EndIf

Return nLin


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fr565Exten³ Autor ³ Mauricio Pequim Jr.	  ³ Data ³ 25.04.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Extenso para o recibo de caixinha           					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³Fr565Exten() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

static FUNCTION Fr565Exten(cExtenso,cExt1,cExt2)

cExt1 := SubStr (cExtenso,1,39) // 1.a linha do extenso
nLoop := Len(cExt1)

While .T.
	If Len(cExtenso) == Len(cExt1)
		Exit
	EndIf

	If SubStr(cExtenso,Len(cExt1),1) == " " 
		Exit
	EndIf

	cExt1 := SubStr( cExtenso,1,nLoop )
	nLoop --
Enddo

cExt2 := SubStr(cExtenso,Len(cExt1)+1,80) // 2.a linha do extenso
IF !Empty(cExt2)
	cExt1 := StrTran(cExt1," ","  ",,39-Len(cExt1))
Endif

Return

