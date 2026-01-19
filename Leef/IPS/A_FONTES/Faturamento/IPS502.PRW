#INCLUDE "IPS502.CH"
#Include "protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS502  ³ Autor ³ Reiner Trennepohl     ³ Data ³ 27.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estatistica de Venda por Ordem de Vendedor                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±              
±±³Sintaxe   ³ IPS502(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Verificar Indexacao com vendedor                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ BRUNO        ³18/11/98³XXXXXX³Tratamento dos impostos para localizaco-³±±
±±³              ³        ³      ³es no exterior.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Viviani      ³19/11/98³18137 ³Acerto do MV_PAR09 e MV_PAR08 que esta- ³±±
±±³              ³        ³      ³vam invertidos em cDupli e cEstoq       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Viviani      ³25/11/98³Melhor³Acrescimo do xMoeda p/ conversao.       ³±±
±±³ Edson        ³30/03/99³xxxxxx³Passar tamanho na SetPrint.             ³±±
±±³ Marcello     ³26/08/00³oooooo³Impressao de casas decimais de acordo   ³±±
±±³              ³        ³      ³com a moeda selecionada.                ³±±
±±³ Assis/Leef   ³12/12/19³oooooo³Inicializaçãode Variaieis local         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function IPS502()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local CbTxt  := ""
Local titulo := OemToAnsi(STR0001)	//"Faturamento por Vendedor"
Local cDesc1 := OemToAnsi(STR0002)	//"Este relatorio emite a relacao de faturamento. Podera ser"
Local cDesc2 := OemToAnsi(STR0003)	//"emitido por ordem de Cliente ou por Valor (Ranking).     "
Local CbCont,cabec1,cabec2,wnrel
Local tamanho:="M"
Local limite :=132
Local cString:="SF2"
Local lContinua := .T.
Local cMoeda,nMoeda
Local nVez := 0
Local nQtd := 0
Local nVol := 0
Local nFat := 0 
Local nTotQtd := 0
Local nTotVol := 0
Local nTotFat := 0
Local nI      := 0 



PRIVATE aReturn := { STR0005, 1,STR0006, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:="IPS502"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   :=PADR("IPS502",10)
PRIVATE li      := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("IPS502",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01         // A partir da data                         ³
//³ mv_par02         // Ate a data                               ³
//³ mv_par03         // Do Vendedor                              ³
//³ mv_par04         // Ao Vendedor                              ³
//³ mv_par05         // Moeda                                    ³
//³ mv_par06         // Inclui Devolu‡„o                         ³
//³ mv_par07         // TES Qto Faturamento                      ³
//³ mv_par08         // TES Qto Estoque                          ³
//³ mv_par09         // Converte a moeda da devolucao            ³
//³ mv_par10         // Converte a moeda da devolucao            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel  := "IPS502"            //Nome Default do relatorio em Disco
wnrel  := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,"",.F.,"",,Tamanho)

If nLastKey==27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| IPS502Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS502Imp³ Autor ³ Reiner Trennepohl    ³ Data ³ 22.012.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPS502			                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IPS502Imp(lEnd,WnRel,cString)

Local titulo    := OemToAnsi(STR0001)		//"Faturamento por Vendedor"
Local lContinua := .T.
Local CbCont,cabec1,cabec2
Local tamanho :="M"
Local aCampos := {}
Local aTam	  := {}
Local nTG1:=0,nTG2:=0,nTG3:=0,cVend,cProd,cEst
Local nMoeda, cMoeda:=""
Local cEstoq := If( (MV_PAR08 == 1),"S",If( (MV_PAR08 == 2),"N","SN" ) )
Local cDupli := If( (MV_PAR07 == 1),"S",If( (MV_PAR07 == 2),"N","SN" ) )
Local lQuebraV  := GetMV("IP_QUEBRAV")
Local lQuebraE := GetMV("IP_QUEBRAE")
Local nI := 0
Private aTamVal:= { 16, 2 }


Private nDecs:=msdecimais(mv_par05)

nTipo:=IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       :=80
m_pag    :=1
nMoeda := mv_par05
cMoeda := GetMv("MV_MOEDA"+LTrim(STR(nMoeda)))
titulo := OemToAnsi("FATURAMENTO POR VENDEDOR - ")+cMoeda
Cabec1 := "CODIGO    VENDEDOR                                                QUANTIDADE      VOLUME                TOTAL"
Cabec2 := "   PRODUTO        DESCRICAO                                  UF     FATURADA    ITEM   TOTAL         FATURADO"
//         999999999999999   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XX   99.999.999   9.999  99.999   999.999.999,99       9999
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                   10        20        30        40        50        60        70        80        90        100       110       120       130

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array para gerar arquivo de trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("F2_VEND1")
AADD(aCampos,{ "TB_VEND"   ,"C",aTam[1],aTam[2] } )
aTam:=TamSX3("D2_COD")
AADD(aCampos,{ "TB_COD"   ,"C",aTam[1],aTam[2] } )
aTam:=TamSX3("F2_EST")
AADD(aCampos,{ "TB_EST"   ,"C",aTam[1],aTam[2] } )
aTam:=TamSX3("F2_EMISSAO")
AADD(aCampos,{ "TB_EMISSAO","D",aTam[1],aTam[2] } )
aTam:=TamSX3("D2_QUANT")
AADD(aCampos,{ "TB_QUANT ","N",aTam[1],aTam[2] } )
aTam:=TamSX3("B1_VOLUME")
AADD(aCampos,{ "TB_VOLUMEI","N",aTam[1],aTam[2] } )
aTam:=TamSX3("B1_VOLUME")
AADD(aCampos,{ "TB_VOLUMET","N",aTam[1],aTam[2] } )
aTam:=TamSX3("F2_VALFAT")
AADD(aCampos,{ "TB_VALFAT","N",aTam[1],aTam[2] } )
aTam:=TamSX3("F2_DOC")
AADD(aCampos,{ "TB_DOC    ","C",aTam[1],aTam[2] } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomArq 	:= CriaTrab(aCampos,.T.)
dbUseArea( .T.,, cNomArq,"TRB", .T. , .F. )
cNomArq1 := Subs(cNomArq,1,7)+"A"
IndRegua("TRB",cNomArq1,"TB_VEND+TB_COD+TB_EST",,,STR0011)		//"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cNomArq1+OrdBagExt())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para gerar arquivo de Trabalho             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab(cEstoq,cDupli)
        
If MV_PAR10 = 1 // ANALITICO
	
	dbSelectArea("TRB")
	SetRegua(LastRec())
	dbSetOrder(1)
	dbGoTop()
	While !EOF() .And. lContinua
		
		IF lEnd
			@Prow()+1,001 PSAY "CANCELADO PELO OPERADOR"
			lContinua := .F.
			Exit
		Endif
		IncRegua()
		If li > 55
			cabec(titulo+" / ANALÍTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIF
		cVend := TB_VEND
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ‚ venda sem vendedor                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF !Empty( cVend )
			dbSelectArea("SA3")
			dbSeek(xFilial()+cVend)
			
			@li,00 PSAY A3_COD + " " +A3_NOME
		ELSE
			@li,00 PSAY "******" + " " + STR0013	//"Venda Sem Vendedor"
		ENDIF
		li +=2
		
		dbSelectArea("TRB")
		nTV1 := 0   // Qtd Vend
		nTV2 := 0   // Vol Vend
		nTV3 := 0   // Fat Vend   
		
		Do While !EOF() .And. lContinua .And. TB_VEND == cVend
			cProd:= TB_COD
			nTP1 := 0   // Qtd Prod
			nTP2 := 0   // Vol Prod
			nTP3 := 0   // Fat Prod
			nCnt := 0               
			
			Do While !EOF() .And. lContinua .And. TB_COD == cProd .And. TB_VEND == cVend
				
				IF lEnd
					@PROW()+1,001 Psay STR0010	//"CANCELADO PELO OPERADOR"
					lContinua := .F.
					Exit
				Endif
				
				IF li > 55
					cabec(titulo+" / ANALÍTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)
					li+=2
				EndIF
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+cProd)
				
			
			   		dbSelectArea("TRB")
					@li,03 PSAY TB_COD
					@li,18 PSAY Substr(SB1->B1_DESC,1,40)
					@li,61 PSAY TB_EST
					@li,66 PSAY TB_QUANT   PicTure "@E 99,999,999"
					@li,79 PSAY TB_VOLUMEI PicTure "@E 9,999"
					@li,86 PSAY TB_VOLUMET PicTure "@E 99,999"
					@li,95 PSAY TB_VALFAT  PicTure "@E 999,999,999.99"		
				
				li++
				
				nTV1 := nTV1 + TB_QUANT
				nTV2 := nTV2 + TB_VOLUMET
				nTV3 := nTV3 + TB_VALFAT
				
				nTP1 := nTP1 + TB_QUANT
				nTP2 := nTP2 + TB_VOLUMET
				nTP3 := nTP3 + TB_VALFAT
				
				nTG1 := nTG1 + TB_QUANT
				nTG2 := nTG2 + TB_VOLUMET
				nTG3 := nTG3 + TB_VALFAT
				nCnt+=1
				dbSkip()
			EndDo
			
			IF li > 55
				cabec(titulo+" / ANALÍTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)
			EndIF
			If nCnt > 1
				ImpTotPROD(cProd,nTP1,nTP2,nTP3)
			Endif
			
			nTP1 := 0   // Qtd Prod
			nTP2 := 0   // Vol Prod
			nTP3 := 0   // Fat Prod
		EndDo
		li ++
		IF li > 55
			cabec(titulo+" / ANALÍTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIF
		If nTV1 > 0
			ImpTotVend(cVend,nTV1,nTV2,nTV3)
		EndIf
		nTV1 := 0   // Qtd Vend
		nTV2 := 0   // Vol Vend
		nTV3 := 0   // Fat Vend
	EndDo
                 
Else // SINTETICO

	aDados := {}
	
	dbSelectArea("TRB")
	SetRegua(LastRec())
	dbSetOrder(1)
	dbGoTop()
	
	While !EOF() .And. lContinua

		IF lEnd
  			Exit
		Endif
		
		IncRegua()
		
		cVend := TB_VEND
		cNomVend := ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ‚ venda sem vendedor                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF !Empty( cVend )
			dbSelectArea("SA3")
			dbSeek(xFilial()+cVend)
			
		//	@li,00 PSAY A3_COD + " " +A3_NOME  
			cNomVend := SA3->A3_NOME
			
		ELSE
		//	@li,00 PSAY "******" + " " + STR0013	//"Venda Sem Vendedor"
			cNomVend := STR0013	
		ENDIF
		
		dbSelectArea("TRB")
		
		nTV1 := 0   // Qtd Vend
		nTV2 := 0   // Vol Vend
		nTV3 := 0   // Fat Vend
		
		Do While !EOF() .And. lContinua .And. TB_VEND == cVend	
			cProd:= TB_COD
			nTP1 := 0   // Qtd Prod
			nTP2 := 0   // Vol Prod
			nTP3 := 0   // Fat Prod
			nCnt := 0
			
			Do While !EOF() .And. lContinua .And. TB_COD == cProd .And. TB_VEND == cVend
	
				IF lEnd
	   				Exit
				Endif
				
				// PEGA A DESCRICAO DO PRODUTO			
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+cProd)
	                                          
	            // PEGA A CATEGORIA DO PRODUTO
	   			dbSelectArea("ACV")
				dbSetOrder(5)
				dbSeek(xFilial("ACV")+cProd)  
				
				// PEGA A DESCRICAO DA CATEGORIA 
				dbSelectArea("ACU")
				dbSetOrder(1)
				dbSeek(xFilial("ACU")+ACV->ACV_CATEGO) 
				
				cDescCat := ACU->ACU_DESC                                 
				
				
				
				DbSelectArea("TRB")
		
				If lQuebraE = .T.
					nPos := aScan(aDados,{|x| x[1]== ACV->ACV_CATEGO .AND. x[3]== TRB->TB_EST .AND. x[8]== cVend})    
			    Else     
			   		nPos := aScan(aDados,{|x| x[1]== ACV->ACV_CATEGO .AND. x[8]== cVend})    
			    EndIf
			   
				// AGLUTINA VENDAS/FATURAMENTOS NO ARRAY	                                   
				If npos <= 0		
					aAdd(aDados,{ ACV->ACV_CATEGO,cDescCat,TB_EST,TB_QUANT,TB_VOLUMEI,TB_VOLUMET,TB_VALFAT,cVend,cNomVend})	
        		Else
        			adados[npos,4] += TB_QUANT 
        		 	adados[npos,5] += TB_VOLUMEI 
        		  	adados[npos,6] += TB_VOLUMET 
        		    adados[npos,7] += TB_VALFAT
        		EndiF                         
        		                     
				dbSkip()
			EndDo 
		EndDo
	EndDo

	// ORDENA O ARRAY POR CATEGORIA  
	If lQuebraE = .T.
    	aSort(aDados,,,{|X,Y| X[8]+X[1]+X[3] < Y[8] + Y[1] + Y[3]}) 
	Else
		aSort(aDados,,,{|X,Y| X[8]+X[1] < Y[8] + Y[1]})
	EndIf
    		
	cVendRept := ""  
	
	nVez = 0
	nQtd = 0
 	nVol = 0
	nFat = 0 
	nTotQtd = 0
	nTotVol = 0
	nTotFat = 0 
	   
	For nI := 1 to len(aDados) 
	    
		IF li > 55
			cabec(titulo+" / SINTÉTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIF 
         
        If aDados[nI,8] != cVendRept               
   			
   			// IMPRIMI O CODIGO DO VENDEDOR E O VENDEDOR + CABECALHO
   			If nVez = 0
   				@li,00 PSAY	aDados[nI,8]+" - "+aDados[nI,9]
   				li+=2
   			Else                                     
   				li++
   			
   				// IMPRIMI OS TOTAIS DO VENDEDOR
	   			@li,  0 Psay "TOTAL VENDEDOR ---> "	+ cVendRept
				@li, 65 PSAY nQtd PicTure "@E 999,999,999"
				@li, 85 PSAY nVol PicTure "@E 999,999"
				@li, 95 PSAY nFat PicTure "@E 999,999,999.99" 
				
				nQtd := 0
				nVol := 0
				nFat := 0 
   			   
   			   	// C/ QUEBRA P/ VENDEDOR OU S/ QUEBRA P/ VENDEDOR     
   				If lQuebraV = .T.
   					cabec(titulo+" / SINTÉTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)   
   				Else 	   		
   			    	li+=2	 
   					If li > 55
   				   		cabec(titulo+" / SINTÉTICO",cabec1,cabec2,nomeprog,tamanho,nTipo) 
   					EndIf
   				EndIf  
   				
   				@li,00 PSAY	aDados[nI,8]+" - "+aDados[nI,9]
   				li+=2                                     
            EndIf                                                                                       
       
		EndIf         

		@li,03 PSAY aDados[nI,1] //+"-"+aDados[nI,8]
		@li,18 PSAY aDados[nI,2] //+"-"+aDados[nI,9]
		@li,62 PSAY aDados[nI,3]
		@li,66 PSAY aDados[nI,4] PicTure "@E 99,999,999"
		@li,79 PSAY aDados[nI,5] PicTure "@E 9,999"
		@li,86 PSAY aDados[nI,6] PicTure "@E 99,999"
		@li,95 PSAY aDados[nI,7] PicTure "@E 999,999,999.99"		
	
   		li++
		
		nQtd += aDados[nI,4]
		nVol += aDados[nI,6]
		nFat += aDados[nI,7]
		
		nTotQtd += aDados[nI,4]
		nTotVol += aDados[nI,6]
		nTotFat += aDados[nI,7]
		
		nCnt += 1
		nVez += 1                                                                                               
	    
	    // CONTROLA A TROCA DE IMPRESSAO DOS VENDEDORES                                                
		cVendRept := aDados[nI,8]
		    
		
  		// IMPRIMI OS TOTAIS DO VENDEDOR
		If nI = len(aDados)
				li++
   			
	   			@li,  0 Psay "TOTAL VENDEDOR ---> "	+ cVendRept
				@li, 65 PSAY nQtd PicTure "@E 999,999,999"
				@li, 85 PSAY nVol PicTure "@E 999,999"
				@li, 95 PSAY nFat PicTure "@E 999,999,999.99" 
		EndIf
	        
	Next nI 
    
    li ++

EndIf

// --------------------------------------------------------------------------------------------------

//If nTG1 > 0
	IF li > 55
		cabec(titulo+" / SINTÉTICO",cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIF 
	
	li+=2
	@li,  0 PSAY "T O T A L  G E R A L : "
	@li, 65 PSAY nTotQtd PicTure "@E 999,999,999"
	@li, 78 PSAY nTotVol PicTure "@E 999,999"
	@li, 95 PSAY nTotFat PicTure "@E 999,999,999.99"
	roda(cbcont,cbtxt)
	
//EndIF

dbSelectArea( "TRB" )
dbCloseArea()
fErase(cNomArq+GetDBExtension())
fErase(cNomArq1+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF2")
dbClearFilter()
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GeraTrab  ³ Autor ³ Reiner Trennepohl    ³ Data ³ 22.012.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera arquivo de Trabalho para emissao de Estat.de Fatur.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GeraTrab()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTrab(cEstoq,cDupli)
Local nContador,nTOTAL
Local nVendedor:= Fa440CntVen()
Local cVendedor:= ""
Local aVend    := {}
Local cVend    := ""
Local aImpostos:= {}
Local nImpos	:=0.00
Local lContinua:= .F.
Local nMoedNF	 :=	1
Local nTaxa		:=	0
Local cNameSD1  :=	""
Local cNameSF1  :=	""
Local cNameSD2  :=	""
Local cNameSF2  :=	""
Local cNameSF4  :=	""
Local cFilterQry:=	""
Local cAddField	:=	""
Local cQuery	:=	""
Local cQryAd    :=  ""
Local cName     :=  ""
Local aCampos	:=	{}
Local nCampo	:=	0
Local cCampo	:=	""
Local cAliasSD2	:=	""
Local cAliasSD1	:=	""
Local cSD2Old	:=	""
Local cSD1Old	:=	""
Local aStru		:=	{}
Local nStru		:=	0
Local nPos		:=	0
Local nValor	:=	0
Local nY        := 	0
Local aFilUsrSF1:= {}
Local lFiltro   := .T.
Local lMR580FIL := ExistBlock("MR580FIL")
Local nX := 0

If lMR580FIL
	aFilUsrSF1 := ExecBlock("MR580FIL",.F.,.F.,aReturn[7])
EndIf
Private cCampImp

dbSelectArea("SB1")
dbSetOrder(1)

dbSelectArea("SD2")
dbSetOrder(5)
dbSelectArea("SD1")
dbSetOrder(6)

cAliasSD2:=	CriaTrab(,.F.)

cNameSD2 := RetSqlName("SD2")
cNameSF2 := RetSqlName("SF2")
cNameSF4 := RetSqlName("SF4")

cAddField	:=	""

If SF2->(FieldPos("F2_TXMOEDA")) > 0
	cAddField += ", F2_TXMOEDA"
EndIf

If SF2->(FieldPos("F2_MOEDA")) > 0
	cAddField += ", F2_MOEDA"
EndIf

For nCampo := 0 To 35
	cCampo := "F2_VEND"+Soma1(AllTrim(Str(nCampo)),1)
	If SF2->(FieldPos(cCampo)) > 0
		cFilterQry += "(" + cCampo + " between '" + mv_par03 + "' and '" + mv_par04 + "') or "
		cAddField += ", " + cCampo
	EndIf
Next nCampo

cQuery := "SELECT  SD2.*, F2_EST, F2_EMISSAO, F2_TIPO, F2_DOC, F2_FRETE, F2_SEGURO, F2_DESPESA, F2_FRETAUT, F2_ICMSRET" + cAddField

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta Rotina adiciona a cQuery os campos selecionados pelo usuario  |
//³no filtro do usuario.                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru := SF2->(dbStruct())
If !Empty(aReturn[7])
	For nX := 1 To SF2->(FCount())
		cName := SF2->(FieldName(nX))
		If AllTrim( cName ) $ aReturn[7]
			If aStru[nX,2] <> "M"
				If !cName $ cQuery .And. !cName $ cQryAd
					cQryAd += ","+cName
				Endif
			EndIf
		EndIf
	Next nX
Endif
cQuery += cQryAd

cQuery += " FROM " + cNameSD2 + " SD2, " + cNameSF4 + " SF4, " + cNameSF2 + " SF2 "
cQuery += " where D2_FILIAL  = '" + xFilial("SD2") + "'"
cQuery += " and D2_EMISSAO between '" + DTOS(mv_par01) + "' and '" + DTOS(mv_par02) + "'"
cQuery += " and D2_TIPO NOT IN ('D', 'B')"
cQuery += " and F2_FILIAL  = '" + xFilial("SF2") + "'"
cQuery += " and (" + Left(cFilterQry,Len(cFilterQry)-4) + ")"
cQuery += " and D2_DOC     = F2_DOC"
cQuery += " and D2_SERIE   = F2_SERIE"
cQuery += " and D2_CLIENTE = F2_CLIENTE"
cQuery += " and D2_LOJA    = F2_LOJA"
cQuery += " and NOT ("+IsRemito(3,'SD2.D2_TIPODOC')+ ")"
cQuery += " and F4_FILIAL  = '" + xFilial("SF4") + "'"
cQuery += " and F4_CODIGO  = D2_TES"
cQuery += " and SD2.D_E_L_E_T_ = ' '"
cQuery += " and SF2.D_E_L_E_T_ = ' '"
cQuery += " and SF4.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY " + SQLORDER (SD2->(INDEXKEY()))

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD2,.T.,.T.)

aStru := SD2->(dbStruct())
For nStru := 1 To Len(aStru)
	If aStru[nStru,2] <> "C"
		TcSetField(cAliasSD2,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
	EndIf
Next nStru

aStru	:= SF2->(dbStruct())
aCampos	:= {"F2_EMISSAO","F2_FRETE","F2_SEGURO","F2_DESPESA","F2_FRETAUT","F2_ICMSRET"}
For nCampo := 1 To Len(aCampos)
	nPos := aScan(aStru,{|x|AllTrim(x[1])==aCampos[nCampo]})
	If aStru[nPos,2] <> "C"
		TcSetField(cAliasSD2,aStru[nPos,1],aStru[nPos,2],aStru[nPos,3],aStru[nPos,4])
	EndIf
Next nCampo

SetRegua(SD2->(LastRec())+SD1->(LastRec()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa Faturamento                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !Eof()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa Filtro do Usuario para Query                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aReturn[7]).And.!&(aReturn[7])
		dbSelectArea(cAliasSD2)
		dbSkip()
		Loop
	Endif
	
	IncRegua()
	nTOTAL  :=0
	nTaxa	:=	IIf((cAliasSD2)->(FieldPos("F2_TXMOEDA"))>0,(cAliasSD2)->F2_TXMOEDA,0)
	nMoedNF	:=	IIf((cAliasSD2)->(FieldPos("F2_MOEDA"))>0,(cAliasSD2)->F2_MOEDA,0)
	cEst    := (cAliasSD2)->F2_EST
	cProd   := (cAliasSD2)->D2_COD
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+cProd)
	
	dbSelectArea(cAliasSD2)
	If AvalTes((cAliasSD2)->D2_TES,cEstoq,cDupli)
		nTotal	+=	xMoeda(((cAliasSD2)->D2_TOTAL+(cAliasSD2)->D2_VALIPI+(cAliasSD2)->D2_ICMSRET),nMoedNF,mv_par05,(cAliasSD2)->D2_EMISSAO,nDecs+1,nTaxa)
		If ( nTotal <> 0 )
			cVendedor := "1"
			For nContador := 1 To nVendedor
				
				dbSelectArea("TRB")
				dbSetOrder(1)
				cVend := (cAliasSD2)->(FieldGet(FieldPos("F2_VEND"+cVendedor)))
				cVendedor := Soma1(cVendedor,1)
				If cVend >= mv_par03 .And. cVend <= mv_par04
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se vendedor em branco, considera apenas 1 vez        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(cVend) .and. nContador > 1
						Loop
					Endif
					If (dbSeek( cVend+cProd+cEst ))
						RecLock("TRB",.F.)
					Else
						RecLock("TRB",.T.)
					EndIF
					Replace TB_VEND    With cVend
					Replace TB_EST     With cEst
					Replace TB_COD     With cProd
					Replace TB_EMISSAO With (cAliasSD2)->F2_EMISSAO
					Replace TB_VOLUMEI With SB1->B1_VOLUME
					Replace TB_VOLUMET With TB_VOLUMET + (SB1->B1_VOLUME*(cAliasSD2)->D2_QUANT)
					Replace TB_QUANT   With TB_QUANT+(cAliasSD2)->D2_QUANT
					Replace TB_VALFAT  With TB_VALFAT+IIF((cAliasSD2)->F2_TIPO == "P",0,nTotal)
					Replace TB_DOC	   With (cAliasSD2)->F2_DOC
					MsUnlock()
				Endif
			Next nContador
		EndIf
	EndIf
	
	dbSelectArea(cAliasSD2)
	dbSkip()
EndDo
//maia dbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa Devolucao                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( MV_PAR06 == 1 )
	
	cAliasSD1:=	CriaTrab(,.F.)
	
	cNameSD1 := RetSqlName("SD1")
	cNameSF1 := RetSqlName("SF1")
	
	cAddField	:=	""
	cQryAd      :=  ""
	
	For nCampo := 0 To 35
		cCampo := "F2_VEND"+Soma1(AllTrim(Str(nCampo)),1)
		If SF2->(FieldPos(cCampo)) > 0
			cFilterQry += "(" + cCampo + " between '" + mv_par03 + "' and '" + mv_par04 + "') or "
			cAddField	+= ", " + cCampo
		EndIf
	Next nCampo
	
	cQuery := "select SD1.*, F1_EST, F1_EMISSAO, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_FRETE, F1_DESPESA, F1_SEGURO, F1_ICMSRET, F1_DTDIGIT, F2_EMISSAO" + cAddField
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Esta Rotina adiciona a cQuery os campos retornados na string de filtro do  |
	//³ponto de entrada MR580FIL.                                                 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMR580FIL
		aStru := SF1->(dbStruct())
		If !Empty(aFilUsrSF1[1])
			For nX := 1 To SF1->(FCount())
				cName := SF1->(FieldName(nX))
				If AllTrim( cName ) $ aFilUsrSF1[1]
					If aStru[nX,2] <> "M"
						If !cName $ cQuery .And. !cName $ cQryAd
							cQryAd += ","+cName
						Endif
					EndIf
				EndIf
			Next nX
		Endif
		cQuery += cQryAd
	EndIf
	
	cQuery += " from " + cNameSD1 + " SD1, " + cNameSF4 + " SF4, " + cNameSF2 + " SF2, " + cNameSF1 + " SF1 "
	cQuery += " where D1_FILIAL  = '" + xFilial("SD1") + "'"
	cQuery += " and D1_DTDIGIT between '" + DTOS(mv_par01) + "' and '" + DTOS(mv_par02) + "'"
	cQuery += " and D1_TIPO = 'D'"
	cQuery += " and NOT ("+IsRemito(3,'SD1.D1_TIPODOC')+ ")"
	cQuery += " and F4_FILIAL  = '" + xFilial("SF4") + "'"
	cQuery += " and F4_CODIGO  = D1_TES"
	cQuery += " and F2_FILIAL  = '" + xFilial("SF2") + "'"
	cQuery += " and F2_DOC     = D1_NFORI   "
	cQuery += " and F2_SERIE   = D1_SERIORI "
	cQuery += " and F2_CLIENTE = D1_FORNECE "
	cQuery += " and F2_LOJA    = D1_LOJA "
	cQuery += " and F1_FILIAL  = '" + xFilial("SF1") + "'"
	cQuery += " and F1_DOC     = D1_DOC     "
	cQuery += " and F1_SERIE   = D1_SERIE"
	cQuery += " and F1_FORNECE = D1_FORNECE"
	cQuery += " and F1_LOJA    = D1_LOJA"
	cQuery += " and SD1.D_E_L_E_T_ = ' '"
	cQuery += " and SF4.D_E_L_E_T_ = ' '"
	cQuery += " and SF2.D_E_L_E_T_ = ' '"
	cQuery += " and SF1.D_E_L_E_T_ = ' '"
	cQuery += " and (" + Left(cFilterQry,Len(cFilterQry)-4) + ")"
	cQuery += " ORDER BY " + SQLORDER (SD1->(INDEXKEY()))
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
	
	aStru := SD1->(dbStruct())
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasSD1,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru
	
	aStru := SF2->(dbStruct())
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasSD1,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru
	
	aStru	:= SF1->(dbStruct())
	aCampos	:= {"F1_EMISSAO","F1_FRETE","F1_DESPESA","F1_SEGURO","F1_ICMSRET","F1_DTDIGIT"}
	For nCampo := 1 To Len(aCampos)
		nPos := aScan(aStru,{|x|AllTrim(x[1])==aCampos[nCampo]})
		If aStru[nPos,2] <> "C"
			TcSetField(cAliasSD1,aStru[nPos,1],aStru[nPos,2],aStru[nPos,3],aStru[nPos,4])
		EndIf
	Next nCampo
	
	While !Eof()
		IncRegua()
		nTOTAL :=0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa o ponto de entrada com o filtro do usuario para devolucoes.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMR580FIL
			lFiltro := .T.
			dbSelectArea("SF1")
			dbSetOrder(1)
			MsSeek(xFilial("SF1")+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA)
			If !Empty(aFilUsrSF1[1]).And.!&(aFilUsrSF1[1])
				dbSelectArea(cAliasSD1)
				lFiltro := .F.
			Endif
		EndIf
		
		cEst  := (cAliasSD1)->F1_EST
		cProd := (cAliasSD1)->D1_COD
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+cProd)
		
		dbSelectArea(cAliasSD1)
		If lFiltro
			If AvalTes((cAliasSD1)->D1_TES,cEstoq,cDupli)
				
				If MV_PAR09 == 1 .Or. Empty((cAliasSD1)->F2_EMISSAO)
					DtMoedaDev  := (cAliasSD1)->F1_DTDIGIT
				Else
					DtMoedaDev  := (cAliasSD1)->F2_EMISSAO
				EndIf
				nTOTAL  := xMoeda((((cAliasSD1)->D1_TOTAL +(cAliasSD1)->D1_VALIPI +(cAliasSD1)->D1_ICMSRET)- (cAliasSD1)->D1_VALDESC),1,mv_par05,DtMoedaDev,nDecs+1)
				cVendedor := "1"
				For nContador := 1 TO nVendedor
					dbSelectArea("TRB")
					dbSetOrder(1)
					cVend := (cAliasSD1)->(FieldGet((cAliasSD1)->(FieldPos("F2_VEND"+cVendedor))))
					cVendedor := Soma1(cVendedor,1)
					If cVend >= MV_PAR03 .And. cVend <= MV_PAR04
						If Empty(cVend) .and. nContador > 1
							Loop
						EndIf
						
						If nTOTAL > 0
							If (dbSeek( cVend+cProd+cEst ))
								RecLock("TRB",.F.)
							Else
								RecLock("TRB",.T.)
							EndIf
							Replace TB_VEND    With cVend
							Replace TB_EST     With cEst
							Replace TB_COD     With cProd
							Replace TB_EMISSAO With (cAliasSD1)->F1_EMISSAO
							Replace TB_VOLUMEI With SB1->B1_VOLUME
							Replace TB_VOLUMET With TB_VOLUMET - (SB1->B1_VOLUME*(cAliasSD2)->D2_QUANT)
							Replace TB_QUANT   With TB_QUANT - (cAliasSD2)->D2_QUANT
							Replace TB_VALFAT  With TB_VALFAT - nTOTAL
							Replace TB_DOC	   With (cAliasSD1)->F1_DOC
							MsUnlock()
						EndIf
					Endif
				Next nContador
			EndIf
		EndIf
		
		dbSelectArea(cAliasSD1)
		dbSkip()
	EndDo
	dbCloseArea()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IMPTOTVEND³ Autor ³ Reiner Trennepohl      ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao totalizacao do vendedor                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPS500(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION IMPTOTVEND(cVend,nQtd,nVol,nFat)
@li,   0 Psay "TOTAL VENDEDOR ---> "	+ cVend		//"TOTAL VENDEDOR ---> "
@li, 65 PSAY nQtd PicTure "@E 999,999,999"
@li, 85 PSAY nVol PicTure "@E 999,999"
@li, 95 PSAY nFat PicTure "@E 999,999,999.99"
li:=80
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IMPTOTPROD³ Autor ³ Reiner Trennepohl      ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total do produto                                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION IMPTOTPROD(cProd,nQtd,nVol,nFat)

@li,  0 Psay "TOTAL PRODUTO  ---> "  + cProd		//"TOTAL PRODUTO  ---> "
@li, 65 PSAY nQtd PicTure "@E 999,999,999"
@li, 85 PSAY nVol PicTure "@E 999,999"
@li, 95 PSAY nFat PicTure "@E 999,999,999.99"
li+=2
dbSelectArea("TRB")
Return .T.

