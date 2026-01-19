#include 'rwmake.ch'   
/*
 * Programa : RPEDCOMPRA
 * Autor    : Marlovani Batista
 * Início   : 09/11/2013
 * Descrição: Impressão de Pedido de Compra específico ARGOS
 */
User Function RPEDCOMPRA()
Private cString, Titulo, cDesc1, cDesc2, cDesc3, cQtde ,vUnit, vTotal, cPedido ,Tamanho, aReturn, NomeProg, nLastKey, cQtdeV1, cQtdeV2, ;
		WnRel, lContinua, nTot_Jur, lConf, cVendedor, cComprador, vQtdeParc, vEntrada, cContaPedido, cPedido, cLinha, cQtdeVO,;
		cPed01, cPed02, cPed03, cPed04, cPed05, cPed06, cPed07, cPed08, cPed09, cPed10, cQtdeM, cQtdeF, vTotalM, vTotalF, ;
        cQtde01, cQtde02, cQtde03, cQtde04, cQtde05, cQtde06, cQtde07, cQtde08, cQtde09, cQtde10, cQtdeO, vTotalO, vBase, ;
        cGrupo01, cGrupo02, cGrupo03, cGrupo04, cGrupo05, cGrupo06, cGrupo07, cGrupo08, cGrupo09, cGrupo10, vDolar, vArrobas, ;
		vTotal01, vTotal02, vTotal03, vTotal04, vTotal05, vTotal06, vTotal07, vTotal08, vTotal09, vTotal10, vTComis, nComis, vTotFat, vTotPg,;
		vTotalP, cCliente, vQtdeP, cNome, cQtdeA, vTotalA, cQtdeB, vTotalB, cQtdeOR, vTotalOR, vTCanal, vQCanal, nCanal,cClasP,;
		vDesc01, vDesc02, vDesc03, vDesc04, vDesc05, vDesc06, vDesc07, vDesc08, vDesc09, vDesc10, vDesc, vLin, vCol, cRacaP, cSexoP, ;
		cQtdeaV1, cQtdeaV2, cQtdeaVo, qLinhas, cPag, cPerg := 'RPEDCOMPRA'


dbSelectArea( 'SX1' )
dbSetOrder( 1 )


If !dbSeek( cPerg )
	RecLock( 'SX1', .T. )
	SX1->X1_GRUPO   := cPerg
	SX1->X1_PERGUNT := 'Do Pedido:'
	SX1->X1_ORDEM   := '01'
	SX1->X1_TIPO    := 'C'
	SX1->X1_TAMANHO := 6
	SX1->X1_VARIAVL := 'mv_ch1'
	SX1->X1_GSC     := 'G'
	SX1->X1_VAR01   := 'MV_PAR01'
	SX1->X1_F3 		:= "SC7"
	MsUnLock()


	RecLock( 'SX1', .T. )
	SX1->X1_GRUPO   := cPerg
	SX1->X1_PERGUNT := 'Até Pedido:'
	SX1->X1_ORDEM   := '02'
	SX1->X1_TIPO    := 'C'
	SX1->X1_TAMANHO := 6
	SX1->X1_VARIAVL := 'mv_ch2'
	SX1->X1_GSC     := 'G'
	SX1->X1_VAR01   := 'MV_PAR02'
	SX1->X1_F3 		:= "SC7"
	MsUnLock()


	RecLock( 'SX1', .T. )
	SX1->X1_GRUPO   := cPerg
	SX1->X1_PERGUNT := 'A partir da Data:'
	SX1->X1_ORDEM   := '03'
	SX1->X1_TIPO    := 'D'
	SX1->X1_TAMANHO := 8//6
	SX1->X1_VARIAVL := 'mv_ch3'
	SX1->X1_GSC     := 'G'
	SX1->X1_VAR01   := 'MV_PAR03'
	MsUnLock()
	
	RecLock( 'SX1', .T. )
	SX1->X1_GRUPO   := cPerg
	SX1->X1_PERGUNT := 'Ate a Data:'
	SX1->X1_ORDEM   := '04'
	SX1->X1_TIPO    := 'D'
	SX1->X1_TAMANHO := 8//6
	SX1->X1_VARIAVL := 'mv_ch4'
	SX1->X1_GSC     := 'G'
	SX1->X1_VAR01   := 'MV_PAR04'
	MsUnLock()
	
	RecLock( 'SX1', .T. )
	SX1->X1_GRUPO   := cPerg
	SX1->X1_PERGUNT := 'Formato Impressao:'
	SX1->X1_ORDEM   := '05'
	SX1->X1_TIPO    := 'N'
	SX1->X1_TAMANHO := 1
	SX1->X1_VARIAVL := 'mv_ch05'
	SX1->X1_GSC     := 'C'
	SX1->X1_VAR01   := 'MV_PAR05'
	SX1->X1_DEF01   := 'Analitico'
	SX1->X1_DEF02   := 'Sintético'
	MsUnlock()

	RecLock( 'SX1', .T. )
	SX1->X1_GRUPO   := cPerg
	SX1->X1_PERGUNT := 'Exporta Excel?'
	SX1->X1_ORDEM   := '06'
	SX1->X1_TIPO    := 'N'
	SX1->X1_TAMANHO := 1//6
	SX1->X1_VARIAVL := 'mv_ch6'
	SX1->X1_GSC     := 'C'
	SX1->X1_VAR01   := 'MV_PAR06'
	SX1->X1_DEF01   := 'Sim'
	SX1->X1_DEF02   := 'Nao'
	MsUnLock()



//	RecLock( 'SX1', .T. )
//	SX1->X1_GRUPO   := cPerg
//	SX1->X1_PERGUNT := 'Pesquisa por Contato:'
//	SX1->X1_ORDEM   := '07'
//	SX1->X1_TIPO    := 'C'
//	SX1->X1_TAMANHO := 15
//	SX1->X1_VARIAVL := 'mv_ch7'
//	SX1->X1_VAR01   := 'MV_PAR07'
//	SX1->X1_GSC     := 'G'
////	SX1->X1_F3 		:= "US4"
//	MsUnLock()


EndIf

@ 096,042 to 323,505 Dialog oDlg Title 'Impressão de Pedidos de Compra ARGOS.'


@ 008,010 to 084,222
@ 018,020 Say 'Emissao de Pedido de Compras' Size 175, 15
@ 030,020 Say 'ARGOS GUINDASTES INDUSTRIA E COMERCIO S/A'     Size 175, 15
@ 042,020 Say 'Informações de Compras'       Size 175, 15
@ 052,020 Say ''       Size 175, 15

@ 095,130 bmpButton Type 5 Action ( Pergunte( cPerg, .t. ) )
@ 095,160 bmpButton Type 1 Action ( Pergunte( cPerg, .f. ), RptStatus( {|| Boleto() } ), Close( oDlg ) )
@ 095,190 bmpButton Type 2 Action Close( oDlg )

Activate Dialog oDlg Centered

Return

********************************************************************************
Static Function Boleto()
 ********************************************************************************
Local aAreaSC7 := SC7->(GetArea())
lContinua := .T.
oFont1 :=     TFont():New("Arial"      		,09,08,,.F.,,,,,.F.)	// Titulos dos Campos
//oFont2 :=     TFont():New("Arial"      		,09,10,,.F.,,,,,.F.)	// Conteudo dos Campos
oFont2 :=     TFont():New("Arial"      		,09,10,,.T.,,,,,.F.)	// Conteudo dos Campos
oFont3Bold := TFont():New("Arial Black"		,09,16,,.T.,,,,,.F.)	// Nome do Banco
oFont3Red  := TFont():New("Arial"       	,09,20,,.T.,,,,,.F.)	// Nome do Banco
oFont4 := 	  TFont():New("Arial"      		,09,12,,.F.,,,,,.F.)	// Dados do Recibo de Entrega
//oFont5 := 	  TFont():New("Arial"      		,09,18,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
oFont5 := 	  TFont():New("Arial"      		,09,12,,.F.,,,,,.F.)	// Codigo de Compensação do Banco
oFont5S := 	  TFont():New("Arial"      		,09,10,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
//oFont5P := 	  TFont():New("Arial"      		,09,12,,.F.,,,,,.F.)	// Codigo de Compensação do Banco
oFont55T  := 	  TFont():New("Arial"   	,09,16,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
oFont55  := 	  TFont():New("Arial"   	,09,12,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
oFont55P := 	  TFont():New("Arial"   	,09,10,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
oFont55b := 	  TFont():New("Arial"     	,09,12,,.F.,,,,,.F.)	// Codigo de Compensação do Banco
//oFont6 := 	  TFont():New("Arial"      	    ,09,14,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
oFont6 := 	  TFont():New("Arial"      	    ,09,08,,.T.,,,,,.F.)	// Codigo de Compensação do Banco
oFont7 := 	  TFont():New("Arial"           ,09,10,,.T.,,,,,.F.)	// Conteudo dos Campos em Negrito
oFont8 := 	  TFont():New("Arial"           ,09,09,,.F.,,,,,.F.)	// Dados do Cliente
oFont9 := 	  TFont():New("Times New Roman" ,09,14,,.T.,,,,,.F.)	// Linha Digitavel
//oFont10 := 	  TFont():New("Courier New"     ,09,08,,.T.,,,,,.F.)	// Linha Digitavel
//oFont10 := 	  TFont():New("Times New Roman"     ,09,12,,.F.,,,,,.F.)	// Linha Digitavel
oFont5P := 	  TFont():New("Courier New"     ,09,10,,.T.,,,,,.F.)	

//oFont3Red  :=  ReadOnly Color CLR_HRED

//ReadOnly Color IF( cPeloMae == 'P', CLR_GRAY, IF( cPeloMae == 'V',CLR_HRED, CLR_GRAY))

oPrn:=TMSPrinter():New()
oPrn:SetLandscape()  //  Função para gerar um único arquivo com mais de uma página.

oprn:setup()

aSTRU := {}   // Arquivo de Trabalho TRB Pedidos de Compra
AADD( aSTRU, { "FILIAL"    , "C", 2, 0 })
AADD( aSTRU, { "PEDIDO"    , "C", 6 , 0 })
AADD( aSTRU, { "EMISSAO"   , "D", 8 , 0 })
AADD( aSTRU, { "ENTREGA"   , "D", 8 , 0 })
AADD( aSTRU, { "PRODUTO"   , "C", 30 , 0 })
AADD( aSTRU, { "DESCRI"    , "C", 30 , 0 })
AADD( aSTRU, { "FORNECE"   , "C", 9 , 0 })
AADD( aSTRU, { "LOJA"      , "C", 4 , 0 })
AADD( aSTRU, { "COND"      , "C", 3 , 0 })
AADD( aSTRU, { "USER"      , "C", 6 , 0 })
AADD( aSTRU, { "CONTATOA"  , "C", 20 , 0 })
AADD( aSTRU, { "CONTATOF"  , "C", 15 , 0 })
AADD( aSTRU, { "UM"        , "C", 2 , 0 })
AADD( aSTRU, { "TRANSP"    , "C", 6 , 0 })
AADD( aSTRU, { "OBS"       , "C", 90 , 0 })
AADD( aSTRU, { "OBSITEM"   , "C", 30 , 0 })
AADD( aSTRU, { "ITEM"      , "C", 4 , 0 })
AADD( aSTRU, { "QTDE"      , "N", 17, 3 })
AADD( aSTRU, { "QUJE"      , "N", 17, 3 })
AADD( aSTRU, { "PRECO"     , "N", 17, 6 })
AADD( aSTRU, { "TOTAL"     , "N", 17, 2 })
AADD( aSTRU, { "PERIPI"    , "N",  5, 2 })
AADD( aSTRU, { "VALIPI"    , "N", 17, 2 })
AADD( aSTRU, { "VLFRETE"   , "N",  17, 2 })
AADD( aSTRU, { "TPFRETE"   , "C",  1, 0 })
AADD( aSTRU, { "ICMSRET"   , "N", 17, 2 })

cARQ := CRIATRAB(aSTRU,.T.)
cArq1 := CriaTrab( nil, .f. )
DBUSEAREA(.T.,,cARQ,"TRB",.F.)
DBCREATEINDEX(cARQ ,"PEDIDO+ITEM+PRODUTO",{ || PEDIDO+ITEM_PRODUTO })
//DBCREATEINDEX(cARQ1 ,"DTOS(ENTREGA)+DTOS(EMISSAO)+PEDIDO",{ || DTOS(ENTREGA)+DTOS(EMISSAO)+PEDIDO })
//DBCREATEINDEX(cARQ1 ,"DTOS(ENTREGA)+DTOS(EMISSAO)+STR(QTDEPV,6)",{ || DTOS(ENTREGA)+DTOS(EMISSAO)+STR(QTDEPV,6) })
//DBCREATEINDEX(cARQ1 ,"DTOS(ENTREGA)+STR(QTDEPV,6)",{ || DTOS(ENTREGA)+STR(QTDEPV,6) })

dbClearind()
dbSetIndex( cArq )
//dbSetIndex( cArq1 )


aSTRU := {}   // Arquivo de Trabalho TRB2 Pedidos
AADD( aSTRU, { "ENTREGA"   , "D", 8 , 0 })
AADD( aSTRU, { "QTDIAS"  , "N", 10, 2 })
AADD( aSTRU, { "QTDIAN"  , "N", 10, 2 })
AADD( aSTRU, { "QTDPAS"  , "N", 10, 2 })
AADD( aSTRU, { "QTDPAN"  , "N", 10, 2 })
AADD( aSTRU, { "QTDEPV"  , "N", 10, 2 })
AADD( aSTRU, { "QTDEMV"  , "N", 10, 2 })
AADD( aSTRU, { "QPEDPV"  , "N", 10, 2 })
AADD( aSTRU, { "QPEDMV"  , "N", 10, 2 })

cARQ2 := CRIATRAB(aSTRU,.T.)
DBUSEAREA(.T.,,cARQ2,"TRB2",.F.)
DBCREATEINDEX(cARQ2 ,"DTOS(ENTREGA)",{ || DTOS(ENTREGA) })

dbClearind()
dbSetIndex(cArq2)

vTotFat := 0		
vTotPg := 0

dbSelectArea( 'SC7' )
dbSetOrder( 1 )
dbSelectArea( 'SA2' )
dbSetOrder( 1 )
             
dbSelectArea( 'SA2' )
dbSetOrder( 1 )


nAlertS := 0
nAlertN := 0

vTotal := 0
vTotalM := 0
vTotalF := 0
vTotalA := 0
vTotalB := 0
vTotalO := 0
vTotalOR := 0
vQtdeP := 0
cPedido := 0
cPedidoT := ' '
vTotalP := 0
cCliente := 0
cNome := '  '
vTCanal := 0
vQCanal := 0
nCanal  := ' '
cLinha  := 0
vTComis := 0
nComis  := ' '
vBase := 0
qLinhas := 0     

//dDataEntreg :=  MV_PAR01


//dDataEntreg :=  DataValida(MV_PAR01)                              

DbSelectArea("SC7") 
DbSetOrder(1)
//If dbSeek(xFilial("SC7") +MV_PAR01, .T.)
 dbSeek(xFilial("SC7") +MV_PAR01, .T.)
 While !eof() .and. SC7->C7_NUM >= MV_PAR01 .and. SC7->C7_NUM <= MV_PAR02 


   IF  SC7->C7_EMISSAO <  MV_PAR03  .OR. SC7->C7_EMISSAO > MV_PAR04 
       DbSelectArea("SC7") 
   	   dbSkip()
	   Loop
   Endif 

   IF TRB->( !DBSEEK(SC7->C7_NUM + SC7->C7_ITEM+SC7->C7_PRODUTO, .F.))
       TRB->(DBAPPEND())
       TRB->PEDIDO    := SC7->C7_NUM
       TRB->ITEM      := SC7->C7_ITEM
       TRB->PRODUTO   := SC7->C7_PRODUTO
   ENDIF                    
       TRB->DESCRI   := SC7->C7_DESCRI
       TRB->FORNECE  := SC7->C7_FORNECE
       TRB->LOJA     := SC7->C7_LOJA
       TRB->COND     := SC7->C7_COND
       TRB->TPFRETE  := SC7->C7_TPFRETE
       TRB->VLFRETE  := SC7->C7_FRETE
       TRB->EMISSAO  := SC7->C7_EMISSAO
	   TRB->ENTREGA  := SC7->C7_DATPRF 
	   TRB->QTDE     := SC7->C7_QUANT
	   TRB->QUJE     := SC7->C7_QUJE
	   TRB->PRECO    := SC7->C7_PRECO
	   TRB->TOTAL    := SC7->C7_TOTAL
	   TRB->PERIPI   := SC7->C7_IPI
	   TRB->ICMSRET  := SC7->C7_ICMSRET
	   TRB->VALIPI   := SC7->C7_VALIPI
	   TRB->USER     := SC7->C7_USER
	   TRB->CONTATOF := SC7->C7_CONTATO
	   TRB->UM       := SC7->C7_UM

       DbSelectArea("SY1") 
	   DbSetOrder(3)
	   dbSeek(xFilial("SY1")+TRB->USER, .F.)

	   TRB->CONTATOA := UPPER(SY1->Y1_NOME)

       IF SC7->C7_ITEM = '0001'
	       TRB->OBS      :=  SC7->C7_OBS
       ENDIF
       TRB->OBSITEM      := SC7->C7_OBSITEM
       
       TRB->TRANSP       := SC7->C7_TRANSP



      oprn:startpage()

		If lABORTPRINT
			@ PRow()+1, 001 PSay '** CANCELADO PELO OPERADOR **'
			Exit
		EndIf
	
                                                                                   
		dbSelectArea( 'SC7' )
		DbSetOrder(1)
		dbSkip()

 EndDo

//EndIF

    
//INDEX ON Descend(TRB->TOTAL) TO &cARQ

aDados := {}
	
cPED := " "     
nQPED := 0
nQPEDF := 0
nQPEDAA := 0
nQPEDAAP := 0

nQPEDA := 0
nQPEDAP := 0

nQITEM := 0
nQITEMA := 0
nQITEMAP := 0

nNITEM := 0
nNITEMA := 0
nNITEMAP := 0

nPME := 0
nPMEP := 0

nPMEF := 0
nPMEFP := 0


/*
IF MV_PAR03 == 2
    DbSelectArea("TRB")
	INDEX ON DTOS(TRB->ENTREGA) TO &cARQ1
	DbGoTop()                                                                 
		while !EOF()

		    IF TRB2->( !DBSEEK(DTOS(TRB->ENTREGA), .F.))
 		       TRB2->(DBAPPEND())
				TRB2->ENTREGA := TRB->ENTREGA
		    ENDIF                    
				TRB2->QTDIAS          := TRB2->QTDIAS   + IIF (TRB->QTDEPV   >   TRB->QTDEMV, 1,0)
				TRB2->QTDPAS         := TRB2->QTDPAS + IIF (TRB->QPEDPV   >  TRB->QPEDMV .and. TRB->PEDIDO <> cPED, 1,0)
				TRB2->QTDIAN          := TRB2->QTDIAN   + IIF (TRB->QTDEPV <=  TRB->QTDEMV, 1,0)
				TRB2->QTDPAN         := TRB2->QTDPAN + IIF (TRB->QPEDPV <=  TRB->QPEDMV .and. TRB->PEDIDO <> cPED, 1,0)
				TRB2->QTDEMV         := TRB->QTDEMV
				TRB2->QTDEPV         := IIF (TRB->QTDEPV > TRB2->QTDEPV, TRB->QTDEPV, TRB2->QTDEPV)
				TRB2->QPEDMV        := TRB->QPEDMV
				TRB2->QPEDPV         := IIF (TRB->QPEDPV > TRB2->QPEDPV, TRB->QPEDPV, TRB2->QPEDPV)



		 	IF cPED <> TRB->PEDIDO
	     	   nQPED := nQPED + 1
	     	EndIF   
		 	IF cPED <> TRB->PEDIDO  .AND.  !Empty(TRB->DATFAT)
	     	   nQPEDF := nQPEDF + 1
	     	EndIF   


		    IF TRB->QTDEPV > TRB->QTDEMV  .and.  cPED <> TRB->PEDIDO .or. TRB->QPEDPV > TRB->QPEDMV .and. cPED <> TRB->PEDIDO
	     	   nQPEDA := nQPEDA + 1
	     	EndIF   

//		    IF TRB->QTDEPV > TRB->QTDEMV  .and.  cPED <> TRB->PEDIDO .AND. TRB->NOTA = " "  .or. TRB->QPEDPV > TRB->QPEDMV .and. cPED <> TRB->PEDIDO  .AND. TRB->NOTA = " "
		    IF TRB->QTDEPV > TRB->QTDEMV  .and.  cPED <> TRB->PEDIDO .AND. TRB->ENTRCLI < TRB->DATFAT  .or. TRB->QPEDPV > TRB->QPEDMV .and. cPED <> TRB->PEDIDO  .AND. TRB->ENTRCLI < TRB->DATFAT
	     	   nQPEDAA := nQPEDAA + 1
	     	EndIF   


		    IF TRB->QTDEPV > TRB->QTDEMV  .or. TRB->QPEDPV > TRB->QPEDMV 
	     	   nQITEMA := nQITEMA + TRB->QTDE // 1
	     	EndIF   
	     	 nQITEM := nQITEM + TRB->QTDE // 1

		    IF TRB->QTDEPV > TRB->QTDEMV  .or. TRB->QPEDPV > TRB->QPEDMV 
	     	   nNITEMA := nNITEMA +  1
	     	EndIF   
	     	 nNITEM := nNITEM +  1


//             nPME    :=  nPME  + TRB->ENTREGA - TRB->EMISSAO
             nPME    :=  nPME  + TRB->ENTRCLI - TRB->EMISSAO
	         IF !Empty(TRB->DATFAT) 
		         nPMEF  :=  nPMEF  + TRB->DATFAT - TRB->EMISSAO
	         EndIF

	 
			 cPED := TRB->PEDIDO 


			  DbSelectArea("TRB")
			  dbSkip()

    	EndDo

EndIF
*/

IF MV_PAR05 == 1
	DbSelectArea("TRB")
//	INDEX ON DTOS(TRB->ENTREGA)+STR(TRB->QTDEPV,6) TO &cARQ1
	INDEX ON DTOS(TRB->ENTREGA)+TRB->PEDIDO+TRB->ITEM+TRB->PRODUTO TO &cARQ1
	DbGoTop()                                                                 
Else
	DbSelectArea("TRB2")
	INDEX ON DTOS(TRB2->ENTREGA) TO &cARQ2
	DbGoTop()                                                                 
EndIF

DbGoTop()                                                                 

cLinha := 0350
qLinhas := 0
cPag := 0


nValIPI  := 0  
nTOTAL   := 0  
nICMSRET := 0  
cPula := 0
cPula2 := 0

//cPED := " "     
//nQPED := 0
//nQPEDA := 0
//nQPEDAP := 0

IF MV_PAR05 == 1     // Analitico
	While !EOF()
	    IF  qLinhas == 0
			cPag := cPag + 1
//	        oprn:=TMSPrinter():New()  
            oprn:EndPage()
	        oprn:StartPage()
			cLinha := 0350                 
			oSend( oPrn, "SayBitmap", 044, 0100, "LGArgos.bmp", 450, 100 )//objeto,constante,linha,coluna,caminho,	
			oprn:say(0050,0850,'PEDIDO DE COMPRA:',oFont55T,100)
    		oprn:say(0050,1600, TRB->PEDIDO,oFont3Red,100)
			oprn:say(0044,2150,'Pagina:'+Transform(cPag, '@E 9999' ),oFont5,100)
			oprn:say(0200,0850,'CONTATO:'+'     '+TRB->CONTATOA,oFont55,100)
			oprn:say(0300,0100,'EMPRESA..:',oFont55,100) // SM0->M0_NOMECOM
//			oprn:say(0300,0500,"ARGOS GUINDASTES INDUSTRIA E COMERCIO S/A (2)",oFont55b,100) // SM0->M0_NOMECOM
			oprn:say(0300,0500,SM0->M0_NOMECOM,oFont55b,100) // SM0->M0_NOMECOM
			oprn:say(0365,0100,'CNPJ...........:',oFont55,100) // SM0->M0_CGC
//			oprn:say(0365,0500,"05.104.046/0001-74",oFont55b,100) // SM0->M0_CGC
			oprn:say(0365,0500,Transform(SM0->M0_CGC,PesqPict("SA2","A2_CGC")),oFont55b,100) // SM0->M0_CGC
			oprn:say(0365,1300,'INSCR. ESTADUAL:',oFont55,100) 
//			oprn:say(0360,1800,"114/0071472",oFont55b,100) 
			oprn:say(0360,1800,Transform( SM0->M0_INSC, '@R 999/9999999' ),oFont55b,100) 
			oprn:say(0420,0100,'ENDEREÇO:',oFont55,100) 
//			oprn:say(0420,0500,"ROD RS 30, 1450",oFont55b,100) 
			oprn:say(0420,0500,SM0->M0_ENDENT,oFont55b,100) 
			oprn:say(0480,0100,'CIDADE.......:',oFont55,100) 
//			oprn:say(0480,0500,"SANTO ANTONIO DA PATRULHA  -  RS",oFont55b,100) 
			oprn:say(0480,0500,UPPER(ALLTRIM(SM0->M0_CIDENT)) + ' - '+ UPPER(SM0->M0_ESTENT),oFont55b,100) 
			oprn:say(0540,0100,'CEP.............:',oFont55,100) 
//			oprn:say(0540,0500,"95500-000",oFont55b,100) 
			oprn:say(0540,0500,Trans(SM0->M0_CEPENT,PesqPict("SA2","A2_CEP")),oFont55b,100) 
			oprn:say(0540,1000,'FONE:',oFont55,100) 
//			oprn:say(0540,1200," (051)36627700",oFont55b,100) 
			oprn:say(0540,1200,SM0->M0_TEL,oFont55b,100) 
			oprn:say(0540,1800,'FAX:',oFont55,100) 
			oprn:say(0540,2000,SM0->M0_FAX,oFont55b,100) 
			oprn:say(0600,0100,'EMAIL COMPRADOR.:',oFont55,100) 
			oprn:say(0600,0700,'n.rocha@argosguindastes.com.br',oFont55b,100) 			
			oprn:say(0660,0100,'DATA DE EMISSAO.:',oFont55,100) 
			oprn:say(0660,0600,dtoc(TRB->EMISSAO),oFont55B,100) 
            oprn:say(0720,0100,Repl("_",0100),oFont5,100)
			
			SA2->(dbSetOrder(1))
			SA2->(dbSeek(xFilial("SA2") + TRB->FORNECE + TRB->LOJA))
			oprn:say(0800,0100,'FORNECEDOR:',oFont55,100) 
			oprn:say(0800,0500,SA2->A2_NOME,oFont55B,100) 
			oprn:say(0860,0100,'CNPJ................:',oFont55,100) 
			oprn:say(0860,0500,Transform(SA2->A2_CGC,PesqPict("SA2","A2_CGC")),oFont55B,100)       
			oprn:say(0860,1390,'CEP:',oFont55,100) 
			oprn:say(0860,1500,Transform(SA2->A2_CGC,PesqPict("SA2","A2_CEP")),oFont55B,100) 

			oprn:say(0860,1850,'UF:',oFont55,100) 
			oprn:say(0860,1990,SA2->A2_EST,oFont55B,100) 


			oprn:say(0920,0100,'ENDEREÇO.....:',oFont55,100) 
			oprn:say(0920,0500,SA2->A2_END,oFont55B,100) 
			

			oprn:say(0980,0100,'CIDADE............:',oFont55,100) 
			oprn:say(0980,0500,SA2->A2_MUN,oFont55B,100) 

			oprn:say(1040,0100,'FONE:',oFont55,100) 
			oprn:say(1040,0500,"("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_TEL,1,15),oFont55B,100) 

			oprn:say(1040,1390,'FAX:',oFont55,100) 
			oprn:say(1040,1550,"("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_FAX,1,15),oFont55B,100) 

			oprn:say(1100,0100,'EMAIL CONTATO:',oFont55,100) 
			oprn:say(1100,0700,SA2->A2_EMAIL,oFont55B,100) 
            
            oprn:say(1150,0100,Repl("_",0100),oFont5,100)

			oprn:say(1210,0100,'COND.PAGTO.:',oFont55,100) 
			oprn:say(1210,0500,TRB->COND,oFont55B,100) 
			dbSelectArea("SE4")
            dbSetOrder(1)
            dbSeek(xFilial("SE4")+TRB->COND)

//			oprn:say(1210,0600,SubStr(SE4->E4_COND,1,40),oFont55B,100) 
			oprn:say(1210,0700,SubStr(SE4->E4_DESCRI,1,34),oFont55B,100) 

			oprn:say(1210,1250,'FRETE:',oFont55,100) 

			oprn:say(1210,1450,if(TRB->TPFRETE=='C','CIF','Fob'),oFont55B,100) 
//			oprn:say(1550,1750,TRB->VLFRETE,oFont55B,100) 
			oprn:say(1210,1800,'% DESC.:',oFont55,100) 
			oprn:say(1270,0100,'TRANSPORTADORA:',oFont55,100) 
			oprn:say(1270,0440,TRB->TRANSP,oFont55b,100) 
            IF TRB->TRANSP <> ' ' 
				dbSelectArea("SA4")
	            dbSetOrder(1)
	            dbSeek(xFilial("SA4")+TRB->TRANSP)
				oprn:say(1270,0560,SA4->A4_NOME,oFont55b,100) 
            EndIF


			oprn:say(1330,0100,'OBS DO PEDIDO:',oFont55,100) 
			oprn:say(1330,0380,TRB->OBS,oFont55b,100) 


//            oprn:say(1380,0100,Repl("_",0100),oFont5,100)

         	cPedido  := TRB->PEDIDO

            oprn:Box(1430,0090,1430+110,2375,) // Box                      

			oprn:say(1430,0100,'Lin. Cód.Item Empr.    Descrição                                                         Quantidade  UM            Vlr. Unit.       % IPI        Vlr Total   Dt.Entrega',oFont5S,100) 
			oprn:say(1490,0100,'       Cód.Item Forn.                                                                           Qtde Atendida        Qtde Cancelada                       ',oFont5S,100) 
//            oprn:say(1520,0100,Repl("_",0100),oFont5,100)

            nLinha := 1580 //1650
            qItens := 0
            nVALIPI := 0
			While cPedido == TRB->PEDIDO
//			    qItens := qItens + 1
                If qItens >= 18
		            oprn:EndPage()
			        oprn:StartPage()
					oSend( oPrn, "SayBitmap", 044, 0100, "LGArgos.bmp", 450, 100 )//objeto,constante,linha,coluna,caminho,	
					oprn:say(0050,0850,'PEDIDO DE COMPRA:',oFont55T,100)
    				oprn:say(0050,1600, TRB->PEDIDO,oFont3Red,100)
					cPag := cPag + 1
					oprn:say(0044,2150,'Pagina:'+Transform(cPag, '@E 9999' ),oFont5,100)
					oprn:say(0200,0850,'CONTATO:'+'     '+TRB->CONTATO,oFont55,100)
					cLinha := 0350
					nLinha := 0350                 
					qItens := 0 
                EndIF                                                   
                IF TRB->ITEM < '1000'
	                IF SUBSTR(TRB->ITEM,1,1) == '0' .AND.  SUBSTR(TRB->ITEM,2,1) == '0' .AND. SUBSTR(TRB->ITEM,4,1) == '0' //'0090'
	                   cITEM := SUBSTR(TRB->ITEM,3,1) + SUBSTR(TRB->ITEM,4,1) 
	                ELSEIF SUBSTR(TRB->ITEM,1,1) == '0' .AND.  SUBSTR(TRB->ITEM,3,1) == '0' .AND. SUBSTR(TRB->ITEM,4,1) == '0'    //'0900'
	                   cITEM := SUBSTR(TRB->ITEM,2,1) + SUBSTR(TRB->ITEM,3,1) + SUBSTR(TRB->ITEM,4,1) 
	                ELSEIF SUBSTR(TRB->ITEM,1,1) == '0' .AND.  SUBSTR(TRB->ITEM,4,1) == '0'  //0990
	                   cITEM := SUBSTR(TRB->ITEM,2,1) + SUBSTR(TRB->ITEM,3,1) + SUBSTR(TRB->ITEM,4,1) 
	                ELSE
	                   cITEM :=  ALLTRIM(STRTRAN(TRB->ITEM,"0"," "))
	                ENDIF
                ELSE
	                   cITEM :=  TRB->ITEM
	            ENDIF       
				If mv_par06 == 1
                 	AAdd(aDados, {TRB->EMISSAO,TRB->PEDIDO,TRB->PRODUTO,TRB->DESCRI,TRB->UM,TRB->ITEM,TRB->ENTREGA,TRB->QTDE,TRB->PRECO,TRB->TOTAL,TRB->FORNECE,TRB->LOJA,TRB->COND,TRB->CONTATOA,TRB->CONTATOF}) //adiciona aos dados 
                    aCabec := {"Dt.Pedido Compra","Pedido de Compra","Produto","Descrição","UM","Item","Dt.Entrega","Qtde","Preço","Total","Fornecedor","Loja","Condição Pgto","Contato Argos","Contato Fornecedor"} //Criação de um cabeçalho 
				EndIF
                   
	            oprn:Box(nLinha,0090,nLinha+80,2375,) // Box                      

				oprn:say(nLinha,0100,cITEM,oFont5P,100) 
				oprn:say(nLinha,0190,TRB->PRODUTO,oFont5P,100) 
				SB1->(dbSetOrder(1))
				SB1->(dbSeek( xFilial("SB1") + TRB->PRODUTO ))
//				oprn:say(nLinha,0450,SB1->B1_DESC,oFont5P,100) 
				oprn:say(nLinha,0420,SB1->B1_DESC,oFont5P,100) 
    			SA5->(dbSetOrder(1))
	    		If SA5->(dbSeek(xFilial("SA5")+TRB->FORNECE+TRB->LOJA+TRB->PRODUTO)) //.And. !Empty(SA5->A5_CODPRF)
//		    		cDescPro := cDescPro + " ("+Alltrim(SA5->A5_CODPRF)+")"
		    	EndIf
				oprn:say(nLinha,1130,Transform(TRB->QTDE,PesqPict("SC7","C7_QUANT")),oFont5P,100) 
				oprn:say(nLinha,1440,TRB->UM,oFont5P,100)                     
				oprn:say(nLinha,1480,Transform(TRB->PRECO,PesqPict("SC7","C7_PRECO")),oFont5P,100)
			    oprn:say(nLinha,1800,Transform(TRB->PERIPI, '@E 99' ),oFont5P,100)
				oprn:say(nLinha,1830,Transform(TRB->TOTAL,PesqPict("SC7","C7_TOTAL")),oFont5P,100)
				oprn:say(nLinha,2150,dtoc(TRB->ENTREGA),oFont5P,100)
                nValIPIP := (TRB->TOTAL * (TRB->PERIPI /100))
                nLinha  := nLinha + 40
				oprn:say(nLinha,0190,Alltrim(SA5->A5_CODPRF),oFont5P,100) 
				If !Empty(TRB->OBSITEM)
					oprn:say(nLinha,0500,Alltrim(TRB->OBSITEM),oFont5P,100) 
                EndIF
				oprn:say(nLinha,1130,Transform(TRB->QUJE,PesqPict("SC7","C7_QUANT")),oFont5P,100) 
//	            oprn:say(nLinha,0100,Repl("_",0100),oFont5,100)

                cPedido  := TRB->PEDIDO
                cContato := TRB->CONTATOA
                nValIPI  := nValIPI + nValIPIP    
                nTOTAL   := nTOTAL  + TRB->TOTAL
                nICMSRET := nICMSRET  + TRB->ICMSRET

                nLinha := nLinha + 40

			    qItens := qItens + 1 
			    If qItens >= 15
			       cPula := 1
			    EndIf 
			    If qItens < 15 .and. qItens >= 7
			       cPula2 := 1
			    Else
			       cPula2 := 2
			    EndIf 

				dbSelectArea("TRB")
				dbSkip()
			
			EndDo
             If cPula == 0
	            oprn:Box(nLinha,0090,nLinha+210,2375,) // Box                      
				oprn:say(nLinha,1850,'Total IPI:',oFont5P,100) 
				oprn:say(nLinha,2080,Transform(nVALIPI, '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha+50,1780,'Total Líquido:',oFont5P,100) 
				oprn:say(nLinha+50,2080,Transform((nTOTAL-nVALIPI), '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha+100,1880,'ICMS ST:',oFont5P,100) 
				oprn:say(nLinha+100,2080,Transform((nICMSRET), '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha+150,1815,'Total Geral:',oFont5P,100) 
				oprn:say(nLinha+150,2080,Transform(nTOTAL, '@E 99,999,999.99' ),oFont5P,100) 
             EndIF
            If qItens >= 18  .or. cPula == 1 .or. cPula2 == 1
	            oprn:EndPage()
		        oprn:StartPage()
				oSend( oPrn, "SayBitmap", 044, 0100, "LGArgos.bmp", 450, 100 )//objeto,constante,linha,coluna,caminho,	
				oprn:say(0050,0850,'PEDIDO DE COMPRA:',oFont55T,100)
   				oprn:say(0050,1600, cPEDIDO,oFont3Red,100)
				cPag := cPag + 1
				oprn:say(0044,2150,'Pagina:'+Transform(cPag, '@E 9999' ),oFont5,100)
				oprn:say(0200,0850,'CONTATO:'+'     '+cContato,oFont55,100)
				cLinha := 0350
				nLinha := 0350                 
             EndIF                                                   
             If cPula == 1
//	            oprn:Box(nLinha,0090,nLinha+210,2375,) // Box                      
// 				oprn:say(nLinha,1850,'Total IPI:'+Transform(nVALIPI, '@E 99,999,999.99' ),oFont5P,100) 
//				oprn:say(nLinha+50,1770,'Total Líquido:'+Transform((nTOTAL-nVALIPI), '@E 99,999,999.99' ),oFont5P,100) 
//				oprn:say(nLinha+100,1880,'ICMS ST:'+Transform((nICMSRET), '@E 99,999,999.99' ),oFont5P,100) 
//				oprn:say(nLinha+150,1810,'Total Geral:'+Transform(nTOTAL, '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha,1850,'Total IPI:',oFont5P,100) 
				oprn:say(nLinha,2080,Transform(nVALIPI, '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha+50,1780,'Total Líquido:',oFont5P,100) 
				oprn:say(nLinha+50,2080,Transform((nTOTAL-nVALIPI), '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha+100,1880,'ICMS ST:' ,oFont5P,100) 
				oprn:say(nLinha+100,2080,Transform((nICMSRET), '@E 99,999,999.99' ),oFont5P,100) 
				oprn:say(nLinha+150,1815,'Total Geral:',oFont5P,100) 
				oprn:say(nLinha+150,2080,Transform(nTOTAL, '@E 99,999,999.99' ),oFont5P,100) 


             EndIF
            nValIPI  := 0  
            nTOTAL   := 0  
            nICMSRET := 0  
            If  cPula == 1  .or. cPula2 == 2
	            nLinha := nLinha + 210
            Else
	            nLinha := nLinha - 80
            
            EndIF

            cPula    := 0

            
            oprn:say(nLinha,0100,Repl("_",0100),oFont5,100)
            nLinha := nLinha + 90
            oprn:Box(nLinha,0090,nLinha+50,2375,) // Box                      
			oprn:say(nLinha,0100,'CLÁUSULAS DE PEDIDO DE COMPRA',oFont55B,100) 
            nLinha := nLinha + 70
			oprn:say(nLinha,0100,'- A NOTA FISCAL CORRESPONDENTE DEVERÁ CONTER, OBRIGATORIAMENTE, O NÚMERO DO PEDIDO DE COMPRA.',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'- O PREÇO CONSTANTE NO PEDIDO, FICARÁ ASSUGURADO ATÉ A DATA DA ENTREGA DA MERCADORIA.',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'- HAVERÁ PROCESSO DE INSPEÇÃO DE QUALIDADE DAS MERCADORIAS RECEBIDAS. NÃO ESTANDO APROVADAS AS MESMAS',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'SERÃO DEVOLVIDAS, DEVENDO HAVER IMEDIATA SUBSTITUIÇÃO.',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'- QUALQUER AVARIA DECORRENTE DE TRANSPORTE DAS MERCADORIAS, E/OU QUALQUER DIFERENÇA DE ESPECIFICAÇÃO DO',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'MATERIAL ADQUIRIDO SERÃO DE RESPONSABILIDADE DO VENDEDOR.',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'- A VENDEDORA É PLENAMENTE RESPONSÁVEL PELA GARANTIA DO PRODUTO PELO PRAZO DE 90 DIAS, CONFORME DISPOSIÇÃO',oFont8,100) 
            nLinha := nLinha + 50
			oprn:say(nLinha,0100,'DO CÓDIGO DO CONSUMIDOR.',oFont8,100) 
            nLinha := nLinha + 280
            oprn:say(nLinha,0100,Repl("_",0040),oFont5,100)
            oprn:say(nLinha,1300,Repl("_",0040),oFont5,100)
            nLinha := nLinha + 70
			oprn:say(nLinha,0140,'FORNECEDOR / REPRESENTANTE / VENDEDOR',oFont8,100) 
			oprn:say(nLinha,1635, cCONTATO,oFont8,100) 
	        nLinha := nLinha + 50
			oprn:say(nLinha,1600,'ARGOS GUINDASTES',oFont8,100) 
		EndIF
	 	IF cPED <> TRB->PEDIDO
     	   nQPED := nQPED + 1
     	EndIF   

	 
		 cPED    := TRB->PEDIDO            
		 cPedido := TRB->PEDIDO
         qLinha  := 0 // Seta novo pedido
         	 
	    vTotFat := vTotFat //+ TRB->FATURADO
	    vTotPg  := vTotpg //+ TRB->PAGO
	    
	//	oprn:say(cLinha,0000,Repl("_",0135),oFont6,100)


//		oprn:say(cLinha,0000,Repl("_",0100),oFont5,100)
//	    cLinha := cLinha + 050
	//    cLinha := cLinha + 100
       //Excel aqui
 ////// 	AAdd(aDados, {TRB->EMISSAO,TRB->PEDIDO,TRB->PRODUTO,TRB->ITEM,TRB->ENTREGA,TRB->QTDE,TRB->QTDEMV,TRB->QTDEPV,TRB->QPEDMV,TRB->QPEDPV,TRB->USUAR,TRB->HORA}) //adiciona aos dados 
//////    aCabec := {"Data","Pedido","Produto","Item","Dt.Entrega","Qtde","Max.Item Dia","Total Item Dia","Max.Pedido Dia","Total Pedido Dia","Usuario","Hora"} //Criação de um cabeçalho 

//	  DbSelectArea("TRB")
//	  dbSkip()
	//  IF qLinhas ==  30
	    IF qLinhas ==  58
  //	       oprn:preview()
  //	       oprn:endpage()
		   cLinha := 0350                 
		   qLinhas := 0
	    Else
		    qLinhas := qLinhas + 1
	    EndIF   

	EndDo

	If  qLinhas == 0


	EndIF

	cLinha := cLinha + 0000
	///oprn:say(cLinha,0000,Repl("_",0100),oFont5,100)

//  	AAdd(aDados, {TRB->EMISSAO,TRB->PEDIDO,TRB->ITEM,TRB->ENTREGA,TRB->QTDE,TRB->QTDEPV,TRB->QTDEMV,TRB->QTDEPV,TRB->QPEDMV,TRB->QPEDPV}) //adiciona aos dados 
//    aCabec := {"Data","Pedido","Produto","Item","Dt.Entrega","Qtde","Max.Item Dia","Total Item Dia","Max.Pedido Dia","Total.Pedido Dia"} //Criação de um cabeçalho 

	DbSelectArea("TRB")
	DbCloseAreas()

	DbSelectArea("TRB2")
	DbCloseAreas()

EndIF
qLinhas := 0 //teste

IF MV_PAR05 == 2
//	while !EOF()
	    IF  qLinhas == 0
			oSend( oPrn, "SayBitmap", 044, 0100, "LGArgos.bmp", 450, 100 )//objeto,constante,linha,coluna,caminho,	
			oprn:say(0050,0850,'PEDIDO DE COMPRA:',oFont55T,100)
			oprn:say(0050,1600, TRB->PEDIDO,oFont3Red,100)
			cPag := cPag + 1
			oprn:say(0044,2150,'Pagina:'+Transform(cPag, '@E 9999' ),oFont5,100)
			oprn:say(0200,0850,'CONTATO:'+'     '+TRB->CONTATO,oFont55,100)
			cLinha := 0350
			nLinha := 0350                 
			oprn:say(0350,0850,'PEDIDO DE COMPRA - Sintético ainda não contemplado !!!',oFont55T,100)
	    EndIF



//	  DbSelectArea("TRB2")
//	  dbSkip()
	    IF qLinhas ==  58
	       oprn:preview()
	       oprn:endpage()
		   cLinha := 0350                 
		   qLinhas := 0
	    Else
		    qLinhas := qLinhas + 1
	    EndIF   

//	EndDo

	If  qLinhas == 0
	EndIF



	DbSelectArea("TRB2")
	DbCloseAreas()

	DbSelectArea("TRB")
	DbCloseAreas()

EndIF


//oprn:say(cLinha,01000,'Qtde Pedidos c/ Alerta e c/ Atraso:',oFont10,100)
          
//oprn:say(cLinha,01710,Transform( nQPedAAP , '@E 999.99' )+'%',oFont10,100)


//oprn:say(cLinha,0000,Repl("_",0100),oFont5,100)

	
Set Filter To
//Para Obter um preview da impressão, desabilite a linha abaixo
oprn:PREVIEW()

//oPrn:Print()

oprn:end()

Ms_Flush()

/*If aReturn[ 5 ] == 1
	Set Printer To
	Commit
	OurSpool( WnRel )
EndIf
Ms_Flush()
*/
If mv_par06 == 1//  .and.  nQPed > 0
	DlgToExcel({ {"ARRAY", "Pedidos de Compras - Argos Guindastes - Pedido Inicial: " + MV_PAR01 + " Pedido Final: "+ MV_PAR02+ " Data Inicial: " +dtoc(MV_PAR03) + " Data Final: "+ dtoc(MV_PAR04), aCabec, aDados} }) // utiiliza a função
EndIF      

RestArea(aAreaOld) 

Return

