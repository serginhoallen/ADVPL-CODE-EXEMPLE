#INCLUDE "Protheus.ch"
#INCLUDE "TBICONN.CH"


User Function MyM410a()

Local aCabec := {}
Local aItens := {}
Local aLinha := {}
Local nX     := 0
Local nY     := 0
Local cDoc   := ""
Local lOk    := .T.
 
PRIVATE lMsErroAuto := .F.
//****************************************************************
//* Abertura do ambiente
//****************************************************************
ConOut(Repl("-",80))
ConOut(PadC("Teste de Inclusao de 1 pedido de venda  com 2 itens cada",80))
//PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "FAT" TABLES "SC5","SC6","SA1","SA2","SB1","SB2","SF4"

//****************************************************************
//* Verificacao do ambiente para teste 
//****************************************************************
dbSelectArea("SB1")
dbSetOrder(1)
If !SB1->(MsSeek(xFilial("SB1")+"67289286"))
    lOk := .F.
    ConOut("Cadastrar produto: 67289286")
EndIf
dbSelectArea("SF4")
dbSetOrder(1)
If !SF4->(MsSeek(xFilial("SF4")+"506"))
    lOk := .F.
    ConOut("Cadastrar TES: 506")
EndIf
dbSelectArea("SE4")
dbSetOrder(1)
If !SE4->(MsSeek(xFilial("SE4")+"001"))
    lOk := .F.
    ConOut("Cadastrar condicao de pagamento: 001")
EndIf

dbSelectArea("SA1")
dbSetOrder(1)
If !SA1->(MsSeek(xFilial("SA1")+"011423"))
    lOk := .F.
    ConOut("Cadastrar cliente: 011423")
EndIf

If lOk
	ConOut("Inicio: "+Time())
    For nY := 1 To 100
		aCabec := {}
	    aItens := {}
	   
	   
	   _cQuery := "SELECT MAX(C5_NUM) PEDIDO "
		_cQuery += " FROM " + RetSqlName('SC5')
		_cQuery += " WHERE D_E_L_E_T_ = '' "
		_cQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "         // indenizacao na nota fiscal
		_cQuery := ChangeQuery(_cQuery)
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CONTSC5',.f.,.f.)
		_cNumSC5 := ""
		If !eof()
		   _cNumSC5 := Soma1(CONTSC5->PEDIDO,6)
		EndIf
		CONTSC5->(DbCloseArea())
		

	    cDoc := _cNumSC5
	   
	    aadd(aCabec,{"C5_NUM"   ,cDoc,Nil})
	    aadd(aCabec,{"C5_TIPO","N",Nil})
	    aadd(aCabec,{"C5_CLIENTE","011423",Nil})
	    aadd(aCabec,{"C5_LOJACLI","01",Nil})
	    aadd(aCabec,{"C5_LOJAENT","01",Nil})
	    aadd(aCabec,{"C5_CONDPAG","001",Nil})
	    aadd(aCabec,{"C5_TABELA","278",Nil})
	    aadd(aCabec,{"C5_VEND1","008",Nil})
	    aadd(aCabec,{"C5_TRANSP","000001",Nil})
	    aadd(aCabec,{"C5_MENNOTA","Base de Cálculo Reduzida Conforme Decreto Nº 9.764 de 30/12/1999. Essa Fatura nao quita debitos anteriores. Apos o vencimento, pagavel somente nas agencias do Banco do Brasil. Apos vencimento, juros e multas serao cobrados na proxima fatura. -CORTTEX",Nil})
	    If cPaisLoc == "PTG"
	        aadd(aCabec,{"C5_DECLEXP","TESTE",Nil})
	    Endif
	    For nX := 1 To 1
	        aLinha := {}
	       aadd(aLinha,{"C6_ITEM",StrZero(nX,2),Nil})
	        aadd(aLinha,{"C6_PRODUTO","67289286",Nil})
	        aadd(aLinha,{"C6_QTDVEN",1,Nil})
	        aadd(aLinha,{"C6_QTDLIB",1,Nil})
	        aadd(aLinha,{"C6_PRCVEN",75.08,Nil})
	        aadd(aLinha,{"C6_PRUNIT",75.08,Nil})
	        aadd(aLinha,{"C6_VALOR",75.08,Nil})
	        aadd(aLinha,{"C6_TES","506",Nil})
	        aadd(aItens,aLinha)
	    Next nX 
	    ConOut(PadC("Teste de Inclusão",80))
	    ConOut("Inicio: "+Time())
	    MATA410(aCabec,aItens,3)
	    ConOut("Fim  : "+Time())
	    ConOut(Repl("-",80))  
		If lMsErroAuto
	 		Conout("Erro na Inclusão ")
	 		Mostraerro()
	 	Else
	 		Conout("Incluido com sucesso")
		Endif
		
	 Next nY
	 ConOut("Fim  : "+Time())
Endif


Return
