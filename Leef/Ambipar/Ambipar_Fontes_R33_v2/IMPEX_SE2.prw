#Include "Totvs.ch"     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออออออออหอออออัออออออออออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma ณ IMPEX_SE2      บAutorณ Fernando Amorim       		 บ Data ณ 07/03/2012 บฑฑ
ฑฑฬอออออออออุอออออออออออออออออสอออออฯออออออออออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.    ณ Rotina para importacao de Titulos a pagar via execauto               บฑฑ
ฑฑบ         ณ                                                                        บฑฑ
ฑฑฬอออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParam    ณ ExpA1 = Array contendo subarrays para rotinas de execauto              บฑฑ
ฑฑฬอออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso      ณ Ferreira Guedes                                                         บฑฑ
ฑฑฬอออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ                 ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                 บฑฑ
ฑฑฬอออออออออออออออัอออออออออัออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ  Programador  ณ  Data   ณ Motivo da Alteracao                                    บฑฑ
ฑฑฬอออออออออออออออุอออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ               ณ         ณ                                                        บฑฑ
ฑฑศอออออออออออออออฯอออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function IMPEXSE2()     

Local aTitPag  		:= {}
Local lEnd 			:= .F.

Private nAcertos := 0
Private aRecno   := {}
aTitPag := ImpArq("SE2") 

If Len(aTitPag) > 0
	MsAguarde({|lEnd| Importa(@lEnd,aTitPag) },"Importa็ใo da SE2","Importando tabela de Titulos เ Pagar ",.T.)
Endif  

SE2AMB->(DBCLOSEAREA())

MsgInfo( "--------------------------------------------------------------------" 	+ CHR(13)+CHR(10) +;
"     Total de Acertos " + STRZERO( nAcertos, 4 ) 											+ CHR(13)+CHR(10) +;
"     Total de Erros   " + STRZERO( Len(aTitPag)-nAcertos, 4 ) 						+ CHR(13)+CHR(10) +;
"     Total Geral      " + STRZERO( Len(aTitPag), 4 ) 									+ CHR(13)+CHR(10) +;
"--------------------------------------------------------------------" 				+ CHR(13)+CHR(10)  )

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImporta	บAutor  ณFernando Amorim     บ Data ณ  05/03/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Importa(lEnd,aTitpag)

Local aRotAuto		:= {}
Local nAuto			:= 3
Local nx			:= 0
Local nY := 0
Local cDirFileLog   := GetSrvProfString( "StartPath", "" )
Local cTempPath     := GetTempPath()
Local cFileLog      := "IMPEX_SE2_" + Dtos(dDataBase) + ".LOG"
Local nHandle       := Nil
Local cFileMsAuto	:= "" 
Local nPosSd		:= 0  
Local nPosVL		:= 0  
Local nPosVLCruz	:= 0  
Local nPosTp		:= 0
Local nPosFOR		:= 0
Local nPosLj		:= 0  
Local nPosNat		:= 0
Local nPosFil		:= 0
Local nPosNUM		:= 0
Local nPosPFX		:= 0
Local nPosPAR       := 0 
Local nPosBCO		:= 0
Local nPosAGE		:= 0
Local nPosCONT 		:= 0  
local lLog 			:= .F. 
Local cLogFile		:= "IMPSE2.LOG"

Local nLog			
Local lBco	   	:= .F.
local cFornece     := ""
Local cLoja			:= ""
Local cParc 		:= "A"    
Local cChave 		:= ""
Local cCNpj			:= "" 

cDirFileLog := cDirFileLog + If(Right(cDirFileLog, 1) == "\", "", "\" )

If Right(cTempPath, 1) == "\"
	cTempPath := Left(cTempPath, Len(cTempPath) - 1)
Endif

nHandle := Fcreate(cDirFileLog + cFileLog, 0)

If nHandle < 0
	Alert("Erro na criacao do arquivo de Log!" + cDirFileLog + cFileLog)
	Return .T.
Endif

nLog    := Fcreate(cDirFileLog + cLogFile, 0)
If nLog < 0
	Alert("Erro na criacao do arquivo de Log!" + cDirFileLog + cLogFile)
	Return .T.
Endif


For nx := 1 to Len( aTitPag )

	IF aRecno[nX][1] == "S" // jแ subiu, pula
	   LOOP
	ENDIF   

	aRotAuto 	:= aClone( aTitPag[ nx ] ) 

	nPosFil		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_FILIAL"}) 
	nPosPFX		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_PREFIXO"}) 
 	nPosNUM		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_NUM"}) 
	nPosPAR		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_PARCELA"}) 
	nPosTp		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_TIPO"}) 
	nPosNAT		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_NATUREZ"}) 
 	nPosFOR		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_FORNECE"}) 
   nPosLoj		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_LOJA"}) 
 	nPosEmi		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_EMISSAO"}) 
 	nPosVcto		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_VENCTO"}) 
 	nPosVcrea	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_VENCREA"}) 
	nPosVl		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_VALOR"}) 
	nPosVliq		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_VALLIQ"}) 
	nPosSd		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_SALDO"}) 
  	nPosVlCruz	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_VLCRUZ"}) 
	nPosHist 	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_HIST"}) 
	nPosTitPai 	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_TITPAI"}) 
	nPosCcc  	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_CCC"}) 
	nPosItemc	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_ITEMC"}) 
	nPosDataSul := AScan(aRotAuto,{|x| AllTrim(x[1]) = "E2_DATASUL"}) 
	
	nPosBCO		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "AUTBANCO"}) 
	nPosAGE		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "AUTAGENCIA"})  
	nPosCONT		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "AUTCONTA"})
	
   cFilAmb     := Left(aRotAuto[nPosFil][2],2) + "   "
	cFornece 	:= Posicione( "SA2", 3, cFilAmb +Left( RTRIM(aRotAuto[nPosFor][2]), 8 )+Left( RTRIM(aRotAuto[nPosLoj][2]), 4 ), "A2_COD" )
 	cLoja	 		:= Posicione( "SA2", 3, cFilAmb +Left( RTRIM(aRotAuto[nPosFor][2]), 8 )+Left( RTRIM(aRotAuto[nPosLoj][2]), 4 ), "A2_LOJA" )

	aRotAuto[nPosFor][2] := Left( RTRIM(aRotAuto[nPosFor][2]), 8 )
	aRotAuto[nPosLoj][2] := Left( RTRIM(aRotAuto[nPosLoj][2]), 4 )
	
   cMsg := ""

   For nY := 1 TO Len( aRotAuto )
      
		IF nY == nPosFil .AND. Len( RTRIM( aRotAuto[nPosFil][2] ) ) <> 5
			cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Filial Incorreto - " + aRotAuto[nPosFil][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosPfx .AND. Len( RTRIM( aRotAuto[nPosPfx][2] ) ) > 3
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Prefixo Incorreto - " + aRotAuto[nPosPfx][1] + CHR(13) + CHR(10 )
    	ENDIF

	 	IF 	nY == nPosNum .AND. Len( RTRIM( aRotAuto[nPosNum][2] ) ) > 9
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Num. Pedido Incorreto - " + aRotAuto[nPosNum][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosPar .AND. Len( RTRIM( aRotAuto[nPosPar][2] ) ) > 2
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Num. Parcela Incorreto - " + aRotAuto[nPosPar][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosTp .AND. Len( RTRIM( aRotAuto[nPosTp][2] ) ) > 3
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Tipo Incorreto - " + aRotAuto[nPosTp][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosNat .AND. Len( RTRIM( aRotAuto[nPosNat][2] ) ) > 10
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Natureza Incorreto - " + aRotAuto[nPosNat][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosCcc .AND. Len( RTRIM( aRotAuto[nPosCCC][2] ) ) > 9
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Centro de Custo - " + aRotAuto[nPosCcc][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosItemC .AND. Len( RTRIM( aRotAuto[nPosItemc][2] ) ) > 9
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo Item Contabil Incorreto - " + aRotAuto[nPosItemc][1] + CHR(13) + CHR(10 )
		ENDIF
	 	IF 	nY == nPosDatasul .AND. Len( RTRIM( aRotAuto[nPosDataSul][2] ) ) > 30
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tamanho do campo DataSul Incorreto - " + aRotAuto[nPosDataSul][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPostP .AND. !SX5->(DbSeek( cFilAmb + "05" + aRotAuto[nPosTP][2]))
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Tipo Inexistente - " + aRotAuto[nPosTp][2] + " na Filial " + cFilAmb + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosNat .AND. !SED->(DbSeek( "     " + aRotAuto[nPosNAT][2]))
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Natureza Inexistente - " + aRotAuto[nPosNat][2] + " na Filial " + "     " + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosFor .AND. !SA2->(DbSetOrder(1), DbSeek( cFilAmb + Left( RTRIM( aRotAuto[nPosFor][2] ), 8 ) + aRotAuto[nPosLoj][2] ) )
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Codigo Fornecedor/Loja Inexistente  - " + aRotAuto[nPosFor][2] + aRotAuto[nPosLoj][2] + " na Filial " + cFilAmb + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosLoj .AND. !SA2->(DbSetOrder(3), DbSeek( cFilAmb + Left( RTRIM( aRotAuto[nPosFor][2] ), 8 ) + LEFT( aRotAuto[nPosLoj][2],4 ) ) )
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  CNPJ Inexistente  - " + aRotAuto[nPosFor][2] + aRotAuto[nPosLoj][2] + " na Filial " + cFilAmb + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosCcc .AND. ! EMPTY( aRotAuto[nPosCcc][2] ) .AND. !CTT->(DbSeek( RTRIM(aRotAuto[nPosFil][2]) + aRotAuto[nPosCcc][2]))
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Centro de Custo Inexistente - " + aRotAuto[nPosCcc][2] + " na Filial " + RTRIM(aRotAuto[nPosFil][2]) + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosItemC .AND. ! EMPTY( aRotAuto[nPosItemC][2] ) .AND. !CTD->(DbSeek( RTRIM(aRotAuto[nPosFil][2]) + aRotAuto[nPosItemC][2]))
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Item Contabil Inexistente - " + aRotAuto[nPosItemC][2] + " na Filial " + RTRIM(aRotAuto[nPosFil][2])+ CHR(13) + CHR(10 )
		ENDIF

		IF	Empty( aRotAuto[ny][2] ) .AND. nY<> nPosTitPai .AND. nY <> nPosvLiq .AND. nY <> nPosCcc .AND. nY <> nPosItemc
     		cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  Campo Vazio - " + aRotAuto[ny][1] + CHR(13) + CHR(10 )
		ENDIF

   Next nY

	SE2->(DbSetOrder(6)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	cChave := LEFT(aRotAuto[nPosFil][2],5)+cFornece+cLoja+Left(aRotAuto[nPosPFX][2],3)+Left(aRotAuto[nPosNUM][2],9)+left(aRotAuto[nPosPAR][2],2)+left(aRotAuto[nPosTp][2],3)
	If !SE2->(DbSeek(cChave)) //	If !SE2->(DbSeek(xFilial("SE2")+ cFornece + cLoja + aRotAuto[nPosPFX][2] + aRotAuto[nPosNUM][2] + aRotAuto[nPosPAR][2]+ aRotAuto[nPosTp][2]))
	    lBco		:= .F.
	    SA2->(DbSetOrder(1))
	    SA6->(DbSetOrder(1))
	    SED->(DbSetOrder(1)) 
	    
	    IF nPosBCO > 0  .and. nPosAGE > 0 .And. nPosCONT > 0  .AND. aRotAuto[nPosBCO][2] <> "000" 
	       If SA6->(DbSeek(xFilial("SA6")+aRotAuto[nPosBCO][2]+PADR(aRotAuto[nPosAGE][2],5)+aRotAuto[nPosCONT][2]))
	       		lBco		:= .T.
	       Endif 
	    Else
	    	lBco		:= .T.	
	    Endif 
	    
       l1 := SX5->(DbSeek( cFilAmb + "05" + aRotAuto[nPosTP][2]))
       l2 := SED->(DbSeek( "     " + aRotAuto[nPosNAT][2]))
       l3 := SA2->(DbSeek( cFilAmb + cFornece + cLoja))
       l4 := lBco
       l5 := Empty( cMsg )
       l6 := l1 .AND. l2 .AND. l3 .AND. l4 .AND. l5

		If l6
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Seta variaveis para controle de erros de execauto                        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lMSHelpAuto := .F.                                                                        
			lMsErroAuto	:= .F.
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Executar ExecAuto de titulos a pagar                                            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If  .T. //aRotAuto[nPosSd][2] == aRotAuto[nPosVl][2] 
				cFilOld := cFilAnt
				cFilAnt := Left(aRotAuto[nPosFil][2],5)					
   	   	MSExecAuto( {|x,y| FINA050(x,y)}, aRotAuto, nAuto )
		   	cFilAnt := cFilOld   
				if aRotAuto[nPosSd][2] <> aRotAuto[nPosVl][2] .AND. !lMsErroAuto .AND. ! SE2->(EOF())
					reclock("SE2",.F.)
               repl SE2->E2_SALDO WITH aRotAuto[nPosSd][2]
					msunlock()
				endif
			Else
						    
		   		MSExecAuto( {|x,y| FINA050(x,y)}, aRotAuto, nAuto )
		   	   	If !lMsErroAuto 
		   	   	
		   	   		MSExecAuto( {|x,y| FINA080(x,y)}, aRotAuto, nAuto )
		   	   		If lMsErroAuto
		   	   	   		conout ("linha"+	Alltrim( Str( nx ) ) )
		   	   		   //	RecLock( "SE2", .F. )
					   //	SE2->( dbDelete() )
					   //	SE2->( msUnlock() )
		   	   		Endif
		   	   	Endif
		   	
		 	Endif
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Faz tratamento para erros na inclusao do Registro                        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SE2AMB->(DBGOTO(aRecno[NX][2]))
		   RECLOCK("SE2AMB", .F.)

			IF lMsErroAuto
						
				DisarmTransaction()
				cFileMsAuto := NomeAutoLog()
				
				If !Empty( cFileMsAuto ) .and. File( CurDir() + cFileMsAuto )
					
					fWrite( nHandle, Replicate( Chr( 13 ) + Chr( 10 ), 2 ) + ;
					Replicate( "=", 120) + ;
					Replicate( Chr( 13 ) + Chr( 10 ), 2 ) + ;
					"Erro linha " + Alltrim( StrZERO( aTitPag[nx][1][4],4 ) ) + ;
					Replicate( Chr( 13 ) + Chr( 10 ), 2 ) + ;
					MemoRead( NomeAutoLog() ) )
					fErase( CurDir() + cFileMsAuto )
					
				Endif
			   SE2AMB->E2_STAT:= "N"
			   SE2AMB->E2_OBS:= IF( Empty( cMsg ), "MSEXECAUTO", cMsg )
				lMSHelpAuto := .F.
			
			ELSE
				nAcertos += 1
			   SE2AMB->E2_STAT:= "S"
				SE1AMB->E1_OBS := StrTran( "Importado DataSul " + DTOC(Date() ) + " - " + Time(), CHR(13)+CHR(10),"" )
			Endif
			MSUNLOCK()
		Else    
            IF Empty( cMsg )
				cMsg := "Erro linha " + Alltrim( StrZERO( nx,4 ) )+ " : CNPJ Inexistente"
		Endif

		SE2AMB->(DBGOTO(aRecno[NX][2]))
	   RECLOCK("SE2AMB", .F.)
	   SE2AMB->E2_STAT:= "N"
		SE2AMB->E2_OBS := StrTran( cMsg, CHR(13)+CHR(10),"" )
		U_xAddLog( nLog, cMsg + Chr( 13 ) + Chr( 10 ) )

	EndIf
				
	ELSE
		cMsg := "Erro linha " + Alltrim( StrZERO( aTitPag[nx][1][4],4 ) )+ " : Titulo ja Existente - Chave " + cChave
		SE2AMB->(DBGOTO(aRecno[NX][2]))
	   RECLOCK("SE2AMB", .F.)
	   SE2AMB->E2_STAT:= "N"
		SE2AMB->E2_OBS := StrTran( cMsg, CHR(13)+CHR(10),"" )
     	U_xAddLog( nLog, cMsg )
	EndIf
Next nX

U_xAddLog( nLog, "--------------------------------------------------------------------")
U_xAddLog( nLog, "     Total de Acertos   " + STRZERO( nAcertos, 4 ) )
U_xAddLog( nLog, "     Total de Erros " + STRZERO( Len(aTitPag)-nAcertos, 4 ) )
U_xAddLog( nLog, "     Total Geral      " + STRZERO( Len(aTitPag), 4 ) )
U_xAddLog( nLog, "--------------------------------------------------------------------")

fClose( nHandle )
If !Empty( cFileMsAuto )
	CpyS2T( cDirFileLog + cFileLog, cTempPath, .T. )   			
	WinExec( "Notepad.exe " + cTempPath + "\" + cFileLog )
Endif

Fclose( nLog )
WinExec( "Notepad.exe " + cTempPath + "\" +cLogFile )
//U_xKillLog( cLog )

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImporta	บAutor  ณFernando Amorim     บ Data ณ  05/03/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function ImpArq( cArq )

LOCAL aRec := {}
LOCAL nI

USE Se2AMB NEW SHARED
nFcount := FCOUNT()

Do While ! Eof()
   
	Aadd( aRecno, { LEFT( SE1AMB->E1_STAT, 1 ), SE1AMB->( RECNO() ) } )

	Aadd( aRec, {} )

	FOR nI := 1 TO nFcount

		 xValue := FieldGet( nI )

//       Aadd( aRec[Len(aRec)], { FieldName(nI), xValue, NIL, SE2AMB->(RECNO()) } )
       Aadd( aRec[Recno()], { FieldName(nI), xValue, NIL } )
                                                   
   NEXT nI
   
//	IF EMPTY(SE2AMB->E2_STAT)

//	   RECLOCK("SE2AMB", .F.)
//	   SE2AMB->E2_STAT:= "N"
//		MSUNLOCK()

//	ENDIF
	
   DbSkip()
                                                                       
Enddo   

RETURN aRec

STATIC FUNCTION xAddLog( nHandle, cMsg )

LOCAL cBuffer

FSeek(nHandle,-1,2)

cBuffer := cMsg + CHR(13) + CHR(10)

FWRITE(nHandle, cBuffer)

                                  
RETURN

