#Include "Totvs.ch"     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออออออออหอออออัออออออออออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma ณ IMPEX_SE1      บAutorณ Fernando Amorim       		 บ Data ณ 05/03/2012 บฑฑ
ฑฑฬอออออออออุอออออออออออออออออสอออออฯออออออออออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.    ณ Rotina para importacao de Titulos a Receber via execauto               บฑฑ
ฑฑบ         ณ                                                                        บฑฑ
ฑฑฬอออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParam    ณ ExpA1 = Array contendo subarrays para rotinas de execauto		         บฑฑ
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
User Function IMPEXSE1()     

Local aTitRec  	:= {}
Local lEnd 			:= .F.   

Private nAcertos := 0
Private aRecno   := {}

aTitRec := U_ImpArq("SE1")

If Len(aTitRec) > 0
	MsAguarde({|lEnd| Importa(@lEnd,aTitRec) },"Importa็ใo da SE1","Importando tabela de Titulos เ Receber ",.T.)
Endif  

SE1AMB->(DBCLOSEAREA())

MsgInfo( "--------------------------------------------------------------------" 	+ CHR(13)+CHR(10) +;
"     Total de Acertos " + STRZERO( nAcertos, 4 ) 											+ CHR(13)+CHR(10) +;
"     Total de Erros   " + STRZERO( Len(aTitRec)-nAcertos, 4 ) 						+ CHR(13)+CHR(10) +;
"     Total Geral      " + STRZERO( Len(aTitRec), 4 ) 									+ CHR(13)+CHR(10) +;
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
Static Function Importa(lEnd,aTitRec)

Local aRotAuto		:= {}
Local nAuto			:= 3
Local nx				:= 0
Local nY := 0
Local cDirFileLog := GetSrvProfString( "StartPath", "" )
Local cTempPath   := GetTempPath()
Local cFileLog    := "IMPEX_SE1_" + Dtos(dDataBase) + ".LOG"   
Local nHandle     := Nil
Local cFileMsAuto	:= "" 
Local nPosSd		:= 0  
Local nPosVL		:= 0  
Local nPosTp		:= 0
Local nPosCli		:= 0
Local nPosLj		:= 0  
Local nPosNat		:= 0
Local nPosFil		:= 0
Local nPosNUM		:= 0
Local nPosPFX		:= 0
Local nPosPAR     := 0 
Local nPosBCO		:= 0
Local nPosAGE		:= 0
Local nPosCONT 	:= 0
local lLog 			:= .F. 
Local cLogFile		:= "IMPSE1.LOG" // Log preventivo 
Local nLog			
Local lBco	   	:= .F. 
local cCliente    := ""
Local cLoja			:= ""
LOCAL cFilAmb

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

For nx := 1 to Len( aTitRec )

	IF aRecno[nX][1] == "S" // jแ subiu, pula
	   LOOP
	ENDIF   

	aRotAuto 	:= aClone( aTitRec[ nx ] ) 
	
	nPosFil		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_FILIAL"}) 
	nPosPFX		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_PREFIXO"}) 
 	nPosNUM		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_NUM"}) 
	nPosPAR		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_PARCELA"}) 
	nPosTp		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_TIPO"}) 
	nPosNAT		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_NATUREZ"}) 
 	nPosCli		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_CLIENTE"}) 
   nPosLoj		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_LOJA"}) 
 	nPosEmi		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_EMISSAO"}) 
 	nPosVcto		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_VENCTO"}) 
 	nPosVcrea	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_VENCREA"}) 
	nPosVl		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_VALOR"}) 
	nPosHist 	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_HIST"}) 
	nPosVlCruz	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_VLCRUZ"}) 
	nPosVliq 	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_VALLIQ"}) 
	nPosCcd  	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_CCD"}) 
	nPosItemd	:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_ITEMD"}) 
	nPosSd		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_SALDO"}) 
	nPosDataSul := AScan(aRotAuto,{|x| AllTrim(x[1]) = "E1_DATASUL"}) 
	
	nPosBCO		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "AUTBANCO"})                                                
	nPosAGE		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "AUTAGENCIA"})  
	nPosCONT		:= AScan(aRotAuto,{|x| AllTrim(x[1]) = "AUTCONTA"})   
	
   cFilAmb     := Left(aRotAuto[nPosFil][2],2) + "   "
	cCliente 	:= Posicione( "SA1", 3, cFilAmb +Left( RTRIM(aRotAuto[nPosCli][2]), 8 )+Left( RTRIM(aRotAuto[nPosLoj][2]), 4 ), "A1_COD" )
	cLoja	 		:= Posicione( "SA1", 3, cFilAmb +Left( RTRIM(aRotAuto[nPosCli][2]), 8 )+Left( RTRIM(aRotAuto[nPosLoj][2]), 4 ), "A1_LOJA" )

	aRotAuto[nPosCli][2] := Left( RTRIM(aRotAuto[nPosCli][2]), 8 )
	aRotAuto[nPosLoj][2] := Left( RTRIM(aRotAuto[nPosLoj][2]), 4 )
	
   cMsg := ""

   For nY := 1 TO Len( aRotAuto )
      
		IF nY == nPosFil .AND. Len( RTRIM( aRotAuto[nPosFil][2] ) ) <> 5
			cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Filial Incorreto - " + aRotAuto[nPosFil][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosPfx .AND. Len( RTRIM( aRotAuto[nPosPfx][2] ) ) > 3
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Prefixo Incorreto - " + aRotAuto[nPosPfx][1] + CHR(13) + CHR(10 )
    	ENDIF

	 	IF 	nY == nPosNum .AND. Len( RTRIM( aRotAuto[nPosNum][2] ) ) > 9
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Num. Pedido Incorreto - " + aRotAuto[nPosNum][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosPar .AND. Len( RTRIM( aRotAuto[nPosPar][2] ) ) > 2
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Num. Parcela Incorreto - " + aRotAuto[nPosPar][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosTp .AND. Len( RTRIM( aRotAuto[nPosTp][2] ) ) > 3
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Tipo Incorreto - " + aRotAuto[nPosTp][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosNat .AND. Len( RTRIM( aRotAuto[nPosNat][2] ) ) > 10
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Natureza Incorreto - " + aRotAuto[nPosNat][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosCcd .AND. Len( RTRIM( aRotAuto[nPosCCd][2] ) ) > 9
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Centro de Custo - " + aRotAuto[nPosCcd][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosItemD .AND. Len( RTRIM( aRotAuto[nPosItemd][2] ) ) > 9
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo Item Contabil Incorreto - " + aRotAuto[nPosItemd][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosDatasul .AND. Len( RTRIM( aRotAuto[nPosDataSul][2] ) ) > 30
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tamanho do campo DataSul Incorreto - " + aRotAuto[nPosDataSul][1] + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPostP .AND. !SX5->(DbSeek( cFilAmb + "05" + aRotAuto[nPosTP][2]))
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Tipo Inexistente - " + aRotAuto[nPosTp][2] + " na Filial " + cFilAmb+ CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosNat .AND. !SED->(DbSeek( "     " + aRotAuto[nPosNAT][2]))
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Natureza Inexistente - " + aRotAuto[nPosNat][2] + " na Filial " + cFilAmb+ CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosCli .AND. !SA1->(DbSetOrder(1), DbSeek( cFilAmb + RTRIM( aRotAuto[nPosCli][2] ) + aRotAuto[nPosLoj][2] ) )
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Codigo Cliente/Loja Inexistente  - " + aRotAuto[nPosCli][2] + aRotAuto[nPosLoj][2] + " na Filial " + cFilAmb + CHR(13) + CHR(10 ) + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosLoj .AND. !SA1->(DbSetOrder(3), DbSeek( cFilAmb + Left( RTRIM( aRotAuto[nPosCli][2] ), 8 ) + LEFT( aRotAuto[nPosLoj][2],4 ) ) )
				cMsg += "Registro "+ STRZERO( nX, 4 ) + " -  CNPJ Inexistente  - " + aRotAuto[nPosCli][2] + aRotAuto[nPosLoj][2] + " na Filial " + cFilAmb + CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosCcd .AND. !CTT->(DbSeek( RTRIM(aRotAuto[nPosFil][2]) + aRotAuto[nPosCcd][2]))
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Centro de Custo Inexistente - " + aRotAuto[nPosCcd][2] + " na Filial " + cFilAmb+ CHR(13) + CHR(10 )
		ENDIF

	 	IF 	nY == nPosItemD .AND. !CTD->(DbSeek( RTRIM(aRotAuto[nPosFil][2]) + aRotAuto[nPosItemD][2]))
				cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Item Contabil Inexistente - " + aRotAuto[nPosItemd][2] + " na Filial " + cFilAmb+ CHR(13) + CHR(10 )
		ENDIF

		IF	Empty( aRotAuto[ny][2] ) .AND. nY <> nPosvLiq
     		cMsg += "Registro "+ STRZERO( nx, 4 ) + " -  Campo Vazio - " + aRotAuto[ny][1] + CHR(13) + CHR(10 )
		ENDIF

   Next nY

	DBSELECTAREA("SE1")
	SE1->(DbSetOrder(2))
	cChave := LEFT(aRotAuto[nPosFil][2],5)+cCliente+cLoja+Left(aRotAuto[nPosPFX][2],3)+Left(aRotAuto[nPosNUM][2],9)+left(aRotAuto[nPosPAR][2],2)+left(aRotAuto[nPosTp][2],3)
	If !SE1->(DbSeek(cChave))
	    lBco		:= .F.
	    SA1->(DbSetOrder(1))
	    SA6->(DbSetOrder(1))
	    SED->(DbSetOrder(1)) 
	    
	    IF nPosBCO > 0  .and. nPosAGE > 0 .And. nPosCONT > 0 
	       If SA6->(DbSeek(cFilAmb+aRotAuto[nPosBCO][2]+aRotAuto[nPosAGE][2]+aRotAuto[nPosCONT][2]))
	       		lBco		:= .T.
	       Endif 
	    Else
	    	lBco		:= .T.	
	    Endif

       l1 := SX5->(DbSeek( cFilAmb + "05" + aRotAuto[nPosTP][2]))
       l2 := SED->(DbSeek( "     " + aRotAuto[nPosNAT][2]))
       l3 := SA1->(DbSeek( cFilAmb + cCliente + cLoja))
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
			//ณ Executar ExecAuto de titulos a receber                                            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			If .t. //aRotAuto[nPosSd][2] == aRotAuto[nPosVl][2] 
			
				cFilOld := cFilAnt
				cFilAnt := Left(aRotAuto[nPosFil][2],5)					
   	   	MSExecAuto( {|x,y| FINA040(x,y)}, aRotAuto, nAuto )
		   	cFilAnt := cFilOld   
				if aRotAuto[nPosSd][2] <> aRotAuto[nPosVl][2] .AND. !lMsErroAuto .AND. ! SE1->(EOF())
					reclock("SE1",.F.)
               repl SE1->E1_SALDO WITH aRotAuto[nPosSd][2]
					msunlock()
				endif
			Else
						    
				cFilOld := cFilAnt
				cFilAnt := Left(aRotAuto[nPosFil][2],5)					
   	   	MSExecAuto( {|x,y| FINA040(x,y)}, aRotAuto, nAuto )
		   	cFilAnt := cFilOld   
   	   	If !lMsErroAuto               	
   	   		SE1->(DbSetOrder(2))
					SE1->(DbSeek(cChave ))
//					SE1->(DbSeek(aRotAuto[nPosFil][2] + cCliente + cLoja + aRotAuto[nPosPFX][2] + aRotAuto[nPosNUM][2] + aRotAuto[nPosPAR][2] + aRotAuto[nPosTp][2]))
					cFilOld := cFilAnt
					cFilAnt := Left(aRotAuto[nPosFil][2],5)					
	  	   		MSExecAuto( {|x,y| FINA070(x,y)}, aRotAuto, nAuto )
			   	cFilAnt := cFilOld   
   	   		If lMsErroAuto
   	   			SE1->(DbSetOrder(2))
						SE1->(DbSeek(cChave))
//			   		SE1->(DbSeek(aRotAuto[nPosFil][2] + cCliente + cLoja + aRotAuto[nPosPFX][2] + aRotAuto[nPosNUM][2] + aRotAuto[nPosPAR][2] + aRotAuto[nPosTp][2]))
						cFilOld := cFilAnt
						cFilAnt := Left(aRotAuto[nPosFil][2],5)					
   	   			MSExecAuto( {|x,y| FINA040(x,y)}, aRotAuto, 5 )
				   	cFilAnt := cFilOld   
   	   		Endif
	  	   	Endif
		   	
		 	Endif
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Faz tratamento para erros na inclusao do Registro                        ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SE1AMB->(DBGOTO(aRecno[NX][2]))
		   RECLOCK("SE1AMB", .F.)
			
			IF lMsErroAuto
				
				DisarmTransaction()
				cFileMsAuto := NomeAutoLog()
				
				If !Empty( cFileMsAuto ) .and. File( CurDir() + cFileMsAuto )
					
					fWrite( nHandle, Replicate( Chr( 13 ) + Chr( 10 ), 2 ) + ;
					Replicate( "=", 120) + ;
					Replicate( Chr( 13 ) + Chr( 10 ), 2 ) + ;
					"Erro linha " + Alltrim( StrZERO( nx,4 ) ) + ;
					Replicate( Chr( 13 ) + Chr( 10 ), 2 ) + ;
					MemoRead( NomeAutoLog() ) )
					fErase( CurDir() + cFileMsAuto )
					
				Endif
			   SE1AMB->E1_STAT:= "N"
			   SE1AMB->E1_OBS:= IF( Empty( cMsg ), "MSEXECAUTO", cMsg )
				lMSHelpAuto := .F.
			ELSE
				nAcertos += 1
			   SE1AMB->E1_STAT:= "S"
				SE1AMB->E1_OBS := StrTran( "Importado DataSul " + DTOC(Date() ) + " - " + Time(), CHR(13)+CHR(10),"" )
			Endif
			MSUNLOCK()
		Else    

         IF Empty( cMsg )
				cMsg := "Erro linha " + Alltrim( StrZERO( nx,4 ) )+ " : CNPJ Inexistente"
   	   ENDIF

			SE1AMB->(DBGOTO(aRecno[NX][2]))
		   RECLOCK("SE1AMB", .F.)
		   SE1AMB->E1_STAT:= "N"
			SE1AMB->E1_OBS := StrTran( cMsg, CHR(13)+CHR(10),"" )
			U_xAddLog( nLog, cMsg + Chr( 13 ) + Chr( 10 ) )
			
		Endif
	
	ELSE

		cMsg := "Erro linha " + Alltrim( StrZERO( nx,4 ) )+ " : Titulo ja Existente - Chave " + cChave
		SE1AMB->(DBGOTO(aRecno[NX][2]))
	   RECLOCK("SE1AMB", .F.)
	   SE1AMB->E1_STAT:= "N"
		SE1AMB->E1_OBS := StrTran( cMsg, CHR(13)+CHR(10),"" )
     	U_xAddLog( nLog, cMsg )
	
	EndIf
				
Next

U_xAddLog( nLog, "--------------------------------------------------------------------")
U_xAddLog( nLog, "     Total de Acertos   " + STRZERO( nAcertos, 4 ) )
U_xAddLog( nLog, "     Total de Erros     " + STRZERO( Len(aTitRec)-nAcertos, 4 ) )
U_xAddLog( nLog, "     Total Geral        " + STRZERO( Len(aTitRec), 4 ) )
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


User Function ImpArq( cArq)

LOCAL aRec := {}
LOCAL nI

USE Se1AMB NEW SHARED VIA "DBFCDX"

Do While ! Eof()
   
	Aadd( aRecno, { LEFT( SE1AMB->E1_STAT, 1 ), SE1AMB->( RECNO() ) } )

	Aadd( aRec, {} )

	FOR nI := 1 TO Fcount()
                                                            
		 xValue := FieldGet( nI )

//		 IF SE1amb->E1_CCD ="000000" .AND. ( Alltrim( FieldName(nI) ) $ "E1_CCD E1_ITEMD" )
//          LOOP
//       ENDIF   		    

       Aadd( aRec[Recno()], { FieldName(nI), xValue, NIL } )
                                                   
   NEXT nI
   
//	IF EMPTY(SE1AMB->E1_STAT)

//	   RECLOCK("SE1AMB", .F.)
//	   SE1AMB->E1_STAT:= "N"
//		MSUNLOCK()

//	ENDIF
	
   DbSkip()
                                                                       
Enddo   

RETURN aRec

USER FUNCTION xAddLog( nHandle, cMsg )

LOCAL cBuffer

FSeek(nHandle,-1,2)

cBuffer := cMsg + CHR(13) + CHR(10)

FWRITE(nHandle, cBuffer)

                                  
RETURN

