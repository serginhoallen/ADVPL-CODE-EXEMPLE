#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPFS740   บAutor  ณ Fernando Mazzarolo บ Data ณ  16/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Certificado Destinacao Final                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
'ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF740()

	//VARIAVEIS DO LAYOUT
	LOCAL nLININI 	:= 100
	LOCAL nCOLINI 	:= 100
	LOCAL nLINFIM 	:= 3300
	LOCAL nCOLFIM 	:= 2200
	
	Private oFont8n  	:= TFont():New("Arial"		,9,08,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont8		:= TFont():New("Arial"		,9,08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont9n  	:= TFont():New("Arial"		,9,09,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont9		:= TFont():New("Arial"		,9,09,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont10n 	:= TFont():New("Arial"		,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont10  	:= TFont():New("Arial"		,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont11n 	:= TFont():New("Arial"		,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont11  	:= TFont():New("Arial"		,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont12n 	:= TFont():New("Arial"		,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont12  	:= TFont():New("Arial"		,9,12,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont14n 	:= TFont():New("Arial"		,9,14,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont14  	:= TFont():New("Arial"		,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
	PRIVATE nLIN 		:= 100	
	PRIVATE nPAG		:= 1
	PRIVATE cBITMAP 	:= "IPSLOGO.bmp"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Define Variaveis                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Titulo     := "Certificado de Destinacao Final"
	
	cString    := "ZF6"
	NomeProg   := "IPSF740"
	wnrel      := "IPSF740"
	
	cPerg      	:= PADR("IPSF740",10)
	
	ValidPerg()
	                                                    
	If !Pergunte(cPERG,.T.)
		Return
	EndIf
	
	DbSelectArea("SA2")
	DbSetOrder(1)
	DbSeek( xFilial('SA2') + MV_Par01 + Mv_par02 ) 
		
	aList := {}
	nCount := 0
	nQtdTot := 0
	cQuery := "SELECT ZF6_CERTIF, ZF6_DATA, ZF6_QTDE  "
	cQuery += "FROM " + RetSqlName("ZF6") + " ZF6 "
	cQuery += "WHERE ZF6_FILIAL       = '" + xFilial("ZF6") + "' "
	cQuery += " AND  ZF6_CODFOR      >= '" +   MV_PAR01     + "' "
	cQuery += " AND  ZF6_CODFOR      <= '" +   MV_PAR01     + "' "
	cQuery += " AND  ZF6_DATA        >= '" + DtoS(MV_PAR03) + "' "
	cQuery += " AND  ZF6_DATA        <= '" + DtoS(MV_PAR04) + "' "
	cQuery += " AND  ZF6_CNPJ        >= '" + SA2->A2_CGC    + "' "
	cQuery += " AND  ZF6_CNPJ        <= '" + SA2->A2_CGC    + "' "
	cQuery += " AND  ZF6_STATUS       = 'S' " 
	cQuery += " AND  ZF6.D_E_L_E_T_   = ' ' "
	cQuery += " ORDER BY ZF6_DATA "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	TcSetField("TRB01", "ZF6_DATA", "D")
	DbSelectArea("TRB01")
	Count To nCount
	DbGotop()
	ProcRegua(nCount)
	While !Eof()
	    
		INcProc()
		aAdd( aList,{ TRB01->ZF6_CERTIF, TRB01->ZF6_DATA,TRB01->ZF6_QTDE  } )

		nQtdTot += TRB01->ZF6_QTDE     		
		DbSkip()
	EndDo
	TRB01->( DbCloseArea() )	
	
	
	oPrint:=TMSPrinter():New( "Certificado" )
	oPrint:SetPortrait()	//SetLandscape()
		

    nLin := 100
	nPAG := nPAG+1    

	//DIMENSOES DA CABEC BOX                                        
	nLinFim := 200
	oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0190 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA
	nLIN += 50
	oPrint:SAY	(nLIN,0550, NomeProg , oFONT8n )
	oPrint:SAY	(nLIN,0900, "INDฺSTRIA PETROQUอMICA DO SUL LTDA.", oFONT12n )
	nLIN += 30
	oPrint:SAY	(nLIN,0550, DTOC(dDATABASE)   , oFONT8 )
	nLIN += 30	
	oPrint:SAY	(nLIN,0550, TIME(), oFONT8n )
	oPrint:SAY	(nLIN,0900, "Av. Arno Feijo, 2777 - Distrito Industrial - Alvorada - RS", oFONT8N )
	nLIN += 50	
	oPrint:SAY	(nLIN,0900, "Cep: 94836-260 - Fone:(51) 3201 6050 - www.ips.ind.br"      , oFONT8N )
	
	
	//nLIN :=nLIN+50
	//oPrint:BOX	(nLIN,0100,nLIN+(650*4),2200)
	  
	cSeqImp := Soma1( GetMv("IP_CERTFIN") )
	DbSelectArea("SX6")
	RecLock('SX6',.f.)
	SX6->X6_CONTEUD := cSeqImp		
	MsUnlock()
	
	
	nLIN :=nLIN+150
	oPrint:SAY	(nLIN,600 , "CERTIFICADO DE DESTINAวรO FINAL",oFONT14N)
	oPrint:SAY	(nLIN,1600, "NR.: "+ cSeqImp,oFONT14N)
	
	nLIN :=nLIN+100
	oPrint:SAY	(nLIN,0250, "UNIDADE GERADORA:" ,oFONT12n)
	nLIN :=nLIN+100          
	                            
	
	oPrint:SAY	(nLIN,0300, "Empresa: " + SA2->A2_Nome	, oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0300, "Endere็o: " + Trim(SA2->A2_End), oFONT10)
	oPrint:SAY	(nLIN,1450, "CEP: " + Transform(SA2->A2_CEP,"@R 99999-999"), oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0300, "Bairro: " + Trim(SA2->A2_Bairro), oFONT10)
	oPrint:SAY	(nLIN,1200, "Municipio/UF: " + Trim(SA2->A2_Mun)+"/"+Trim(SA2->A2_Est) , oFONT10)
	nLIN :=nLIN+50                                                                    
	oPrint:SAY	(nLIN,0300, "CNPJ: " + Transform(SA2->A2_CGC,"@R 99.999.999/9999-99"), oFONT10)
   
	nLIN :=nLIN+100
	oPrint:SAY	(nLIN,0250, "UNIDADE DE DESTINAวรO:" ,oFONT12n)
	nLIN :=nLIN+100          
	                            
	oPrint:SAY	(nLIN,0300, "Empresa: INDUSTRIA PETOQUIMICA DO SUL LTDA", oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0300, "Endere็o: AV. ARNO DA SILVA FEIJำ, 2777"   , oFONT10)
	oPrint:SAY	(nLIN,1450, "CEP: 94836-260"                            , oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0300, "Bairro: DISTRITO INDUSTRIAL"               , oFONT10)
	oPrint:SAY	(nLIN,1200, "Municipio/UF: ALVORADA/RS"                 , oFONT10)
	nLIN :=nLIN+50                                                                    
	oPrint:SAY	(nLIN,0300, "CNPJ: 92.678.432/0001-74"                  , oFONT10)
	oPrint:SAY	(nLIN,1450, "LO FEPAM: " + Trim( MV_PAR05 )             , oFONT10)	
   
	nLIN :=nLIN+100
	oPrint:SAY	(nLIN,0250, "RESอDUO:" ,oFONT12n)
	nLIN :=nLIN+100          
	                            
	oPrint:SAY	(nLIN,0300, "Descri็ใo: ำleo lubrificante usado e contaminado", oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0300, "Destino Final: Rerrefino"   , oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0300, "Perํodo: " + DtoC( MV_Par03 ) + " at้ " + DtoC( MV_Par04 ) , oFONT10)
	nLIN :=nLIN+50                                                                    
	oPrint:SAY	(nLIN,0300, "Volume Total: " + Transform( nQtdTot , "@E 999,999,999") + " Litros." , oFONT10)
    nLIN :=nLIN+50                                   
	oPrint:SAY	(nLIN,0300, "Rela็ใo de Coletas: "                , oFONT10)	

	lPri := .t.              
	lPar :=  ( Len( aList ) >= 2 )
	
	For nI := 1 to Len( aList )
       
		If lPri 
			nLIN :=nLIN+100                           
			oPrint:SAY	(nLIN,0250, "CERTIFICADO" , oFONT10)
			oPrint:SAY	(nLIN,0550, "DATA"        , oFONT10)
			oPrint:SAY	(nLIN,0875, "QTDE"        , oFONT10)
		
			If lPar
				oPrint:SAY	(nLIN,1250, "CERTIFICADO" , oFONT10)
				oPrint:SAY	(nLIN,1550, "DATA"        , oFONT10)
				oPrint:SAY	(nLIN,1875, "QTDE"        , oFONT10)
			EndiF	
			lPri := .f.
	    EndIf                                                            
	    
	    //DADOS 
		
		
		lRegPar := ( ( nI/ 2 ) ==  ( Int( nI / 2 ) ) )
		If !lRegPar
			nLIN := nLIN+50                                                  
		EndIf	
		
		nCol1 := If( !lRegPar , 250 , 1250 )
		nCol2 := If( !lRegPar , 550 , 1550 )
		nCol3 := If( !lRegPar , 850 , 1850 )		
		
		oPrint:SAY	(nLIN,nCol1, aList[nI,1]								 , oFONT10)
		oPrint:SAY	(nLIN,nCol2, DtoC(aList[nI,2] )	 					 , oFONT10)
		oPrint:SAY	(nLIN,nCol3, Transform( aList[nI,3] ,"@E 99,999,999" ), oFONT10)   
	    

	Next
	
	
	nLIN :=nLIN+200                           
	oPrint:SAY	(nLIN,0250, "Este certificado atesta o recebimento do resํduo nele relacionado, para fins de destina็ใo final,"	, oFONT10)
	nLIN :=nLIN+50          
	oPrint:SAY	(nLIN,0250, " nos termos do acordo entre as partes e legisla็ใo vigente."	, oFONT10)

	nLIN :=nLIN+150          
	oPrint:SAY	(nLIN,300, "Alvorada, "+STRZERO(Day(dDataBase),2)+" de "+MesExtenso(dDataBase)+" de "+StrZero(Year(dDataBase),4)+ "." ,oFONT12 )

	//nLin := nLIN+70
	//oPrint:SAY	(nLIN,600, "_________________________________________",oFONT12 )
	nLin := nLIN+100		
	oPrint:SAY	(nLIN,300, "Ind๚stria Petroquํmica do Sul Ltda.",oFONT12 )		
                 

	nLin := nLIN+200		
	oPrint:SAY	(nLIN,200, "___________________________________________________________________________________________________________________",oFONT12 )
	nLin := nLIN+ 50		
	oPrint:SAY	(nLIN,210 , "TOTVS SA. ",oFONT12 )		
	oPrint:SAY	(nLIN,1900, "Hora Termino: " + TIME() ,oFONT12 )		
	nLin := nLIN+ 10		
	oPrint:SAY	(nLIN,200, "___________________________________________________________________________________________________________________",oFONT12 )


	oPRINT:ENDPAGE()

	nLIN := 100



	oPRINT:PREVIEW()
	


Return
              


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..            Ordem    Perguntas             Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Fornecedor.........?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"FOR", "       "  ,"          " ,"        " ,"       " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Loja ..............?", "mv_ch2", "C",  2 , 0 ,"MV_PAR02","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Data ...........?", "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "04", "Ate a Data.........?", "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "LO FEPAM: ........ ?", "mv_ch5", "C",  15, 0 ,"MV_PAR05","G" ,"   ", "       "  ," "          ,"   		 " ,"   	   " ," ", " " ,""   ,""   })  	
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )

		If !DbSeek(cPerg + aPerg[nn,1] )

			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
 		            X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()

		End

	Next
	
Return
