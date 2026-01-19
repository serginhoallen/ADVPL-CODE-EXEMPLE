#INCLUDE "RWMAKE.CH"
#INCLUDE "MSOLE.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FB901GCT	³ Autor ³ Lucas A. Maffazioli   ³ Data ³ 10.09.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Exclusivo para cliente Medilar                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// alt+f9 mostra variaveis macro no WORD

User Function FB901GCT()

private oDlg  	:= NIL
private aVars   := {}
Private cPerg   := PADR("FB901GCT", LEN(SX1->X1_GRUPO), " ")
private aRadio  := {}
private nRadio  := 1

private _cContrat  := ""
private _cClient  := ""


ValidPerg()

If Pergunte("FB901GCT", .T.)
	fWord_Imp()
EndIf

Return( NIL )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fWord_Imp() ³  Autor ³  Lucas A. Maffazioli   ³   Data ³30.10.14³  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Descricao ³ Impressao do word. Aqui é definidos os paths de destino e template³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static function fWord_Imp()
Local aPerg				:= {}
Local aParam 			:= {}
Private _cTipoCgc		:= "J"// campo flag para diferenciar CPF DE CNPJ 

_xAdmissa     := "" 
_xDescfun     := "" 
_xEstCiv      := "" 
_xHorar       := ""
_xTipoSal     := ""
cFileSave     := Space(100) //"C:\Temp\Contrato"
cDocTemplate  := "C:\Temp\PROPOSTA MODELO.dot"  // arquivo template .dot
nCopias       := val(mv_par03)
lImpress      := ( mv_par04 == 1 )
dData         := "Caxias do Sul, "+alltrim(str(day(DDATABASE),2,0))+" de "+mesextenso(month(DDATABASE))+" de "+str(year(DDATABASE),4,0)

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Inicializa o Ole com o MS-Word 97 ( 8.0 )                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
BeginMsOle()

CN9->(dbSetOrder(1))
If CN9->( MsSeek(xFilial("CN9")+mv_par01+mv_par02) )
	oWord := OLE_CreateLink() // cria objeto
	_cClient := CN9->CN9_CLIENT
	
	//AADD(aPerg,{6,"Caminho do arquivo gerado",cFileSave,"","","",080,.T.,"Arquivos word(.doc) |*.doc"})

	OLE_NewFile( oWord , cDocTemplate )
	fCpos_Word()

	//U_ShowArray(aVars)
	For x := 1 To Len( aVars )
		OLE_SetDocumentVar( oWord , aVars[x,1] , aVars[x,2] )
	Next
	
	OLE_UpDateFields( oWord )
	
	////////////////////////////////
	// Destino do arquivo
	IF lImpress
		For nX := 1 To nCopias
			OLE_SetProperty( oWord, '208', .F. ) 
			OLE_PrintFile( oWord )
		Next nX
		
		OLE_CloseLink(oWord)
	Else
		cFileSave := cGetFile ( 'Arquivo DOC|*.DOC', "Caminho do arquivo gerado", 1, "C:\temp", .T., GETF_LOCALHARD+GETF_NETWORKDRIVE, .F. ) 

		//cFileSave += AllTrim(mv_par01)
		OLE_SaveAsFile(oWord,cFileSave,,,.F.,oleWdFormatDocument) //Salva na temp local
		//OLE_SaveAsFile(oWord,"C:\temp\teste.doc",,,.F.,oleWdFormatDocument) //Salva na temp local
		//OLE_SaveAsFile(oWord,cFileSave+"-"+_cClient+".doc",,,.F.,oleWdFormatDocument) //Salva na temp local
		//OLE_SaveAsFile(oWord,"D:\Totvs\ERP\Protheus11\Protheus_Data\sigaWord\contrato"+"_"+AD1->AD1_NROPOR+"-"+AD1->AD1_REVISA+".doc",,,.F.,oleWdFormatDocument) //Salva o documento em servidor
		//FECHA ARQUIVO WORD
		//OLE_CloseFile( oWord )
		
		OLE_CloseLink(oWord)
		
		
		shellExecute("Open", cFileSave, "", "C:\", 3 )
	EndIF
	
	// Fecha o Word
	
Else

MsgAlert("Contrato não encontrado.")

EndIf
		


//Close(oDlg)
	
Return( NIL )

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Alimentacao das variaveis do word
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fCpos_Word()
Local cLn    		:= CHR(13)+CHR(10)
Local cText    		:= ""
Local cPags    		:= ""
Local cTotPags		:= ""
Local aText    		:= {"TESTE"}
Local cPagamento	:= ""
Local cEstadoCons	:= ""
Local cData  		:= DTOC(DATE())
Local cData30		:= DTOC(DaySum(DATE(),30))

////////////////////////////
// Dados da empresa atual
Local cEmpCod		:= SM0->M0_CODIGO
Local cEmpCodF		:= SM0->M0_CODFIL
Local cEmpFili		:= SM0->M0_FILIAL
Local cEmpRaz		:= SM0->M0_NOMECOM
Local cEmpCgc		:= SM0->M0_CGC
Local cEmpIe		:= SM0->M0_INSC
Local cEmpEnd		:= SM0->M0_ENDCOB
Local cEmpComp		:= SM0->M0_COMPCOB
Local cEmpBair		:= SM0->M0_BAIRCOB
Local cEmpCida		:= SM0->M0_CIDCOB
Local cEmpEst		:= SM0->M0_ESTCOB

Local aTemp			:= {}

Local nTotContrat	:= 0

Local cRazSoc		:= ""
Local cEnder 		:= ""
Local cCEP   		:= ""
Local cCNPJ  		:= ""
Local cINSC  		:= ""
Local cSite  		:= ""
Local cEmail 		:= ""
Local cContat		:= ""
Local cTel   		:= ""
Local aEquip 		:= {}
Local cDetalhe		:= ""
Local cCondicao		:= ""
Local cEntrega		:= ""
Local cCondCor		:= ""
Local cProdsmList	:= ""
Local cCnb			:= ""
Local cTipoCb		:= "CNPJ: " //tipo de cgc que sera escrito no documento
Local cTemp			:= ""
Local cToteDesc		:= ""
Local nTotalItens	:= 0

Local cVigencia		:= "" 

Local nI			:= 0 //tipo de cgc que sera escrito no documento


////////////////////////////////////
// Variaveis de controle interno
Local cTipoCon 	:= ""
Local cContrat 	:= _cContrat := mv_par01
SB1->(dbSetOrder(1))
CNA->(dbSetOrder(1))
CND->(dbSetOrder(1))
SE4->(dbSetOrder(1))

CND->( MsSeek(xFilial("CND")+cContrat+mv_par02) )


//////////////////////////////////
// Verifica tipo de contrato

If SA1->(MsSeek( xFilial("SA1")+CN9->CN9_CLIENT ))
	SYA->(MsSeek( xFilial("SYA")+SA1->A1_PAIS ))
	
	_cTipoCgc := SA1->A1_PESSOA                        
	If _cTipoCgc =='F'
		cTipoCb := "CPF: "
	EndIf
	
	aAdd( aVars , { "A1_NOME"		, SA1->A1_NOME }) 
	aAdd( aVars , { "A1_COD"		, SA1->A1_COD }) 
	aAdd( aVars , { "A1_END"		, sPC(SA1->A1_END) }) 
	//aAdd( aVars , { "A1_ENDCOMP"	, SA1->A1_ENDCOMP })  - Não existe.
	aAdd( aVars , { "A1_BAIRRO"		, Spc(SA1->A1_BAIRRO) }) 
	//aAdd( aVars , { "A1_NAC"		, Spc(FBuscaCpo("SX5", 1, xFilial("SA1")+"34"+SA1->A1_NAC, "X5_DESCRI")) }) 
	aAdd( aVars , { "A1_MUN"		, Spc(SA1->A1_MUN) }) 
	aAdd( aVars , { "A1_EST"		, Spc(SA1->A1_EST) }) 
	aAdd( aVars , { "A1_CEP"		, Spc(SA1->A1_CEP) }) 
	aAdd( aVars , { "A1_INSCRM"		, Spc(SA1->A1_INSCRM) }) 
	aAdd( aVars , { "A1_INSCR"		, Spc(SA1->A1_INSCR) }) 
	aAdd( aVars , { "A1_CGC"		, cTipoCb + SA1->A1_CGC }) 
	aAdd( aVars , { "A1_CGC2"		, SA1->A1_CGC }) 
	aAdd( aVars , { "A1_DDD"		, SA1->A1_DDD }) 
	aAdd( aVars , { "A1_TEL"		, SA1->A1_TEL }) 
	
EndIf
	

////////////////////////
// Dados do contrato
SE4->(MsSeek( xFilial("SE4")+CN9->CN9_CONDPG  ))

aAdd( aVars , { "CN9_NUMERO"	, CN9->CN9_NUMERO }) 
//aAdd( aVars , { "CN9_FILORI"	, CN9->CN9_FILORI })  -- nao existe
aAdd( aVars , { "CN9_DTINIC"	, zDtExtenso(CN9->CN9_DTINIC) })  //// Datas devem ser por extenso.
aAdd( aVars , { "CN9_DTFIM"		, zDtExtenso(CN9->CN9_DTFIM) }) 
aAdd( aVars , { "CN9_DTASSI"	, zDtExtenso(CN9->CN9_DTASSI)  }) 
aAdd( aVars , { "CN9_UNVIGE"	, CN9->CN9_UNVIGE }) 
//aAdd( aVars , { "CN9_OBJCTO"	, CN9->CN9_OBJCTO })  -- nao existe
//aAdd( aVars , { "CN9_ALTCLA"	, CN9->CN9_ALTCLA })  -- nao existe
aAdd( aVars , { "CN9_INDICE"	, Spc(CN9->CN9_INDICE) }) 
aAdd( aVars , { "CN9_CONDPG"	, Spc(CN9->CN9_CONDPG) }) 
aAdd( aVars , { "CN9_MPZENT"	, Spc(CN9->CN9_MPZENT) }) 
aAdd( aVars , { "CN9_MPZVAL"	, Spc(CN9->CN9_MPZVAL) }) 
aAdd( aVars , { "CN9_CLIENT"	, Alltrim(FBUSCACPO("SA1", 1, XFILIAL("SA1")+CN9->CN9_CLIENT,"A1_NOME"))  }) 

cTemp := Alltrim( MSMM(/*cChave  */ CN9->CN9_CODOBJ,/*nTam */ 400,/*nLin */ ,/*cString */ cTemp, /*nOpc*/ 3,;
					/*nTamSize*/,/*lWrap*/ ,/*cAlias*/ 'CN9',/*cCpoChave*/ 'CN9_CODOBJ') )	

aAdd( aVars , { "CN9_OBJCTO"	, Spc(cTemp) }) 
aAdd( aVars , { "DESC_COD_PAG"	, Spc(SE4->E4_DESCRI) }) 

// Bem móvel
cVigencia := cValtoChar(CN9->CN9_VIGE)
Do Case
	Case CN9->CN9_UNVIGE == "1"
		cVigencia += " dias"
	Case CN9->CN9_UNVIGE == "2"
		cVigencia += " meses"
	Case CN9->CN9_UNVIGE == "3"
		cVigencia += " anos"
	Case CN9->CN9_UNVIGE == "4"
		cVigencia := "indeterminado"
EndCase


SE4->( MsSeek(xFilial("SE4")+CND->CND_CONDPG) )
// Condição especial de pagamento
If CN9->CN9_CONDPG == "147"
	aVetor := {"1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J"}
	cPagamento := "Codição de pagamento " +CN9->CN9_CONDPG+ " em: "
	
	For nCount := 1 To Len(aVetor) // Campos de parcelas
		cPagamento += (CN9->CN9_DATA+aVetor[nCount]) + ", " + (CN9->CN9_PARC+aVetor[nCount])
		If nCount != Len(aVetor)
			cPagamento += "; "
		EndIf
	Next
	
Else
	
	cPagamento := "R$ " + Alltrim(TRANSFORM( CND->CND_VLTOT, X3Picture("CND_VLTOT")) ) + " (" +Extenso(CND->CND_VLTOT) + "), com a condição: " + SE4->E4_COND
EndIf
aAdd( aVars , { "PAGAMENTO"	, cPagamento }) 
	
aAdd( aVars , { "CN9_VIGE"	, cVigencia }) 

aAdd( aVars , { "DATA"		, zDtExtenso(DATE())  }) 

//aAdd( aVars , { "CN9_DESCPG	"	, CN9->CN9_DESCPG })  -- nao existe


CNA->( MsSeek(xFilial("CNA")+cContrat) )


// Laço para impressão de intens CNB
CNB->(dBSetOrder(1))

If(CNB->(MsSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA)))
	// PE 2/2015      
	//alert(CN9->CN9_REVISA)
	While !CNB->(Eof()) .AND. ((xFilial("CN9")+CN9->CN9_NUMERO+CN9->CN9_REVISA) == (xFilial("CNB")+CNB->CNB_CONTRA+CNB->CNB_REVISA))
	//While nI < 4
		//If mv_par05 == 1
			If Empty(CNB->CNB_MVIGEN)
				CNB->(dbSkip())
				LOOP
			EndIf
		//EndIf
		
		
		aAdd( aTemp , { CNB->CNB_MVIGEN , CNB->CNB_PRODUT  }) 

		nI++
		SB1->(MsSeek(xFilial("SB1")+CNB->CNB_PRODUT))
		iF SB5->(MsSeek(xFilial("SB5")+CNB->CNB_PRODUT))
			//MsgInfo()
		EndIF
		SAH->(MsSeek(xFilial("SAH")+CNB->CNB_UM))
		
		
		cPags += cValtoChar(nI) + ". "+ Alltrim(CNB->CNB_DESCRI) +" - R$ " + AllTrim(Transform(CNB->CNB_VLTOT, X3Picture("CND_VLTOT")))  + cLn
		nTotContrat += CNB->CNB_VLTOT 
		
		
		OLE_SetDocumentVar(oWord,"cProd1"+Alltrim(str(nI))  ,AllTrim(SB1->B1_COD)  )
		
		OLE_SetDocumentVar(oWord,"cItem1"+Alltrim(str(nI))  ,CNB->CNB_MITLIC    )
		OLE_SetDocumentVar(oWord,"cUnid1"+Alltrim(str(nI))  ,AllTrim(SAH->AH_DESCPO)      )
		OLE_SetDocumentVar(oWord,"cDesc1"+Alltrim(str(nI))  , Spc(CNB->CNB_DESCRI)   )
		OLE_SetDocumentVar(oWord,"cNomCom1"+Alltrim(str(nI))  	,SB5->B5_MARCA       )
		OLE_SetDocumentVar(oWord,"cFabric1"+Alltrim(str(nI))  	, Spc(SB1->B1_FABRIC)   )
		OLE_SetDocumentVar(oWord,"cProc1"+Alltrim(str(nI))  	,  Iif(SB1->B1_IMPORT == "N", "Nacional", "Importado")      )
		OLE_SetDocumentVar(oWord,"cRms1"+Alltrim(str(nI))  	  ,  Spc(SB1->B1_REGMS )      )
		
		OLE_SetDocumentVar(oWord,"nQuant1"+Alltrim(str(nI)) ,TRANSFORM(CNB->CNB_QUANT ,X3PICTURE("CNB_QUANT"  )))
		OLE_SetDocumentVar(oWord,"nValUni1"+Alltrim(str(nI)),TRANSFORM(CNB->CNB_VLUNIT,X3PICTURE("CNB_VLUNIT")))
		OLE_SetDocumentVar(oWord,"nTotal1"+Alltrim(str(nI)) ,TRANSFORM(CNB->CNB_VLTOT,X3PICTURE("CNB_VLTOT"  ))) 
		nTotalItens += CNB->CNB_VLTOT
		/*
		aAdd( aVars , { "CNB_PRODUT"	, CNB->CNB_PRODUT }) 
		aAdd( aVars , { "CNB_DSECRI"	, CNB->CNB_DSECRI }) 
		aAdd( aVars , { "CNB_UM"		, CNB->CNB_UM }) 
		aAdd( aVars , { "CNB_QUANT"		, CNB->CNB_QUANT })  //(Para venda)
		aAdd( aVars , { "CNB_QTDMED	"	, CNB->CNB_QTDMED }) //(Locação) Unificar campos CN9
		aAdd( aVars , { "CNB_VLUNIT"	, CNB->CNB_VLUNIT }) 
		aAdd( aVars , { "CNB_VLTOT"		, CNB->CNB_VLTOT }) 
		*/
		//alert(CN9->CN9_NUMERO+CN9->CN9_REVISA + cLn + CNB->CNB_CONTRA+CNB->CNB_REVISA + cLn + cLn)
		CNB->(dbSkip())
	EndDo
	OLE_SetDocumentVar(oWord,'nItens_Proposta',alltrim(Str(nI))) //Nome do indicado da tabela no WORD
	OLE_ExecuteMacro(oWord,  "Itens_Cnb_Medilar") // Nome da macro usada para atualizar os itens	
	
	
	cTotPags := "TOTAL: R$ " + AllTrim(TRANSFORM(nTotContrat, X3Picture( "CND_VLTOT" )))
	
	cToteDesc := "R$ " + Alltrim(TRANSFORM( nTotalItens, X3Picture("CND_VLTOT") )) + " (" + AllTrim( Extenso(nTotalItens) ) + ")"
	
	aAdd( aVars , { "CNB"		, cCnb }) 
	aAdd( aVars , { "CNB_PAGS"	, cPags }) 
	aAdd( aVars , { "TotePag"	, cToteDesc+", com a condição: "+ AllTrim(CN9->CN9_CONDPG) }) 
	aAdd( aVars , { "CNB_TOT"	, cTotPags }) 
	aAdd( aVars , { "TOTAL_E_DESC"	, cToteDesc }) 
	
EndIf

//alert(cValToChar(nI))
//U_ShowArray(aTemp)


	
	
	//OLE_SetDocumentVar(oWord,'nItens_Contrato',alltrim(Str(nI))) //Nome do indicado da tabela no WORD
	//OLE_ExecuteMacro(oWord,  "Itens_Contrato") // Nome da macro usada para atualizar os itens	
	
	dbclosearea()
	
Return

/////////////////////////////////////////////
// preenche com espaços os campos vazios spc()
Static Function Spc(cString)
Local cRet

If Vazio(cString)
	cRet	:= "_______________"
Else
	cRet	:= AllTrim(cString)
EndIf

Return cRet



Static Function zDtExtenso(dDataAtual)
    Local cRetorno := ""
	
	cRetorno += cValToChar(Day(dDataAtual))
	cRetorno += " de "
	cRetorno += MesExtenso(dDataAtual)
	cRetorno += " de "
	cRetorno += cValToChar(Year(dDataAtual))
	
Return cRetorno




/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Perguntas no SX1
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues     Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel  GSC Valid                                                Var01      Def01         DefSPA1   DefEng1 Cnt01             Var02  Def02               DefSpa2  DefEng2      Cnt02  Var03 Def03      DefSpa3    DefEng3  Cnt03  Var04  Def04     DefSpa4    DefEng4  Cnt04  Var05  Def05       DefSpa5  DefEng5   Cnt05  XF3   GrgSxg ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//aAdd(aRegs,{cPerg,'01' ,'Arquivo Modelo     ?',''                ,''             ,'mv_ch1','C'  ,50     ,0      ,0     ,'G','fOpen_Word()                ','mv_par01','               '  ,''         ,''     ,'                ',''   ,'               ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'   ',''})
aAdd(aRegs,{cPerg,'01' ,'Contrato           ?',''                ,''             ,'mv_ch1','C'  ,15     ,0      ,0     ,'G','                            ','mv_par01',''           ,''         ,''     ,'                ',''   ,'        ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'MCN9',''})
aAdd(aRegs,{cPerg,'02' ,'Revisão           ?',''                ,''             ,'mv_ch2','C'  ,3     ,0      ,0     ,'G','                            ','mv_par02',''           ,''         ,''     ,'                ',''   ,'        ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'',''})
aAdd(aRegs,{cPerg,'03' ,'Numero de Copias   ?',''                ,''             ,'mv_ch3','C'  ,01     ,0      ,0     ,'G','                            ','mv_par03','               '  ,''         ,''     ,'                ',''   ,'               ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'   ',''})
aAdd(aRegs,{cPerg,'04' ,'Impressao          ?',''                ,''             ,'mv_ch4','N'  ,01     ,0      ,0     ,'C','                            ','mv_par04','Impressora'           ,''         ,''     ,'                ',''   ,'Arquivo        ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'   ',''})
//aAdd(aRegs,{cPerg,'05' ,'Vigentes           ?',''                ,''             ,'mv_ch5','N'  ,01     ,0      ,0     ,'C','                            ','mv_par05','Vigentes'           ,''         ,''     ,'                ',''   ,'Vigentes e N V',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'   ',''})
//aAdd(aRegs,{cPerg,'04' ,'Contrato           ?',''                ,''             ,'mv_ch4','C'  ,15     ,0      ,0     ,'G','                            ','mv_par01',''           ,''         ,''     ,'                ',''   ,'        ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'CN9',''})
//aAdd(aRegs,{cPerg,'05' ,'Revisão            ?',''                ,''             ,'mv_ch5','C'  ,3      ,0      ,0     ,'G','                            ','mv_par05',''           ,''         ,''     ,'                ',''   ,'        ',''      ,''      ,''    ,''   ,'       ' ,''        ,''      ,''    ,''    ,'       ',''        ,''      ,''    ,''    ,''         ,''        ,''       ,''    ,'   ',''})


	DbSelectArea ("SX1")
	DbSetOrder (1)
	For i := 1 to Len (aRegs)
		If ! DbSeek (cPerg + aRegs [i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
			If j <= Len (aRegs [i]) .and. left (fieldname (j), 6) != "X1_CNT" .and. fieldname (j) != "X1_PRESEL"
				FieldPut(j, aRegs [i, j])
			Endif
		Next
		MsUnlock()
	Next
	
	// Deleta perguntas excedentes (se existirem no SX1)
	DbSeek (cPerg + soma1 (aRegs [len (aRegs), 2]), .T.)
	do while ! eof () .and. x1_grupo == cPerg
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
		dbskip ()
	enddo
	DbSelectArea (cAlias)
	
Return


