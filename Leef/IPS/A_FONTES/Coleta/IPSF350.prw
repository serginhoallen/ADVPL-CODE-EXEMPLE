#include 'protheus.ch'
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF350  บAutor  ณ Fernando Mazzarolo บ Data ณ  02/28/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de Remessas Digitadas de Coletores               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica Sotware Sigasul / IPS                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF350()

Local lPrint    := .t.
Private cPerg       := PADR("IPSF35",10) 

ValidPerg()

If !Pergunte(cPerg, .t.)
	Return
Endif

nHeight09  := 09
nHeight10  := 10
nHeight12  := 12
nHeight15  := 15
nHeight18  := 18
lBold	   := .T.
lUnderLine := .T.

oFont0  := TFont():New( "Courier New",,nHeight09,,lBold,,,,,!lUnderLine )
oFont1  := TFont():New( "Courier New",,nHeight09,,!lBold,,,,,!lUnderLine )
oFont2  := TFont():New( "Courier New",,nheight10,,lBold,,,,,!lUnderLine )
oFont3  := TFont():New( "Courier New",,nHeight10,,!lBold,,,,,!lUnderLine )
oFont4  := TFont():New( "Courier New",,nheight12,,lBold,,,,,!lUnderLine )
oFont5  := TFont():New( "Courier New",,nheight12,,!lBold,,,,,!lUnderLine )
oFont6  := TFont():New( "Courier New",,nheight15,,lBold,,,,,!lUnderLine )
oFont7  := TFont():New( "Courier New",,nheight15,,!lBold,,,,,!lUnderLine )

oPrn := TMSPrinter():New()
oPrn:SetPortrait()

Processa( {|| FormImp() },'Impressao do Formulario.', "Aguarde....." )

oFont0:End()
oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()
oFont6:End()
oFont7:End()
oPrn:End()

Return


//------------Impressao ------------------//
Static Function FormImp()

	Private nLin := 50
	
	cDtIni     := Mv_Par01+Mv_Par02+"01"
	cDtFim     := Mv_Par01+Mv_Par02+"31"
	
	cBitMap 	:= "logoanp.bmp"
	cAmarelo  	:= "amarelo.bmp" 
	CCCNPJ   	:= "92.678.432/00001-01"
	CCINSCRICAO := "165/00117526"
	CCDATA   	:= DTOC(dDataBAse)
	
	CabecTit()
    
    nLin := nLin + 100
	oPrn:Box(nLin,030,nLin,2150)       
	nLin := nLin + 50
	oPrn:Say  (nLin,0090 ,"Mes / Ano : " + Mv_Par02 + " / " + MV_Par01 	,oFont5)
	nLin := nLin + 50	
	oPrn:Box(nLin,030,nLin,2150)
	nLin := nLin + 50	
	oPrn:Say  (nLin,0090 ,"Coletor: INDUSTRIA PETROQUIMICA DO SUL LTDA"	,oFont5)
	nLin := nLin + 100	
         

	oPrn:Say  (nLin,0090 ,"UF"	                ,oFont5)
	oPrn:Say  (nLin,0200 ,"Produtor/Importador"	,oFont5)
	oPrn:Say  (nLin,1800 ,"Volume Coletado(L)"	,oFont5)
	nLin := nLin + 30	

	cQuery := "SELECT ZF0_UF,ZF0_CODCLI,SUM( ZF0_QTDVEN ) ZF0_QTDVEN " 
	cQuery += " FROM " + RetSqlName("ZF0") + " ZF0, " 
	cQuery +=            RetSqlName("ZF9") + " ZF9  "
	cQuery += "WHERE  ZF0_CODSEL  =  ZF9_CODSEL 			 AND "
	cQuery +=       " ZF9_DTATE  >= '" + cDtIni         + "' AND "
	cQuery +=       " ZF9_DTATE  <= '" + cDtFim         + "' AND "
	cQuery +=		" ZF9.D_E_L_E_T_ <> '*'  				 AND "
	cQuery +=		" ZF0.D_E_L_E_T_ <> '*'  				     "
	cQuery += " GROUP BY ZF0_UF, ZF0_CODCLI "    
	cQuery += " ORDER BY ZF0_UF, ZF0_CODCLI "    
	cQuery := ChangeQuery(cQuery)
	MemoWrite("IPSF350.SQL",cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	While !Eof()
		
		If nLin > 2700
			oPrn:EndPage()
			nLin := 200 
			CabecTit()
		Endif
		
		nLin += 50
                                  
		cNomeCli := Posicione("SA1",1, xFilial("SA1") + TMP1->ZF0_CODCLI , "A1_NOME") 	
		
		oPrn:Say  (nLin,0090 ,TMP1->ZF0_UF 								    ,oFont5)
		oPrn:Say  (nLin,0200 ,cNomeCli								    	,oFont5)
		oPrn:Say  (nLin,1800 ,Transform(TMP1->ZF0_QTDVEN, "@E 999,999,999")	,oFont5)
	
		DbSelectArea("TMP1")
		Dbskip()
	EndDo
	TMP1->( DbCloseArea() )
	    
	// Agora ve o Total Recolhido de Oleo pela IPS     
	nTotMes := 0
	cQuery := "SELECT SUM(ZF6_QTDE) ZF6_QTDE " 
	cQuery += " FROM "  + RetSqlName("ZF5")  	+ " ZF5, " 
	cQuery +=             RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF5_FILIAL       = '" + xFilial("ZF5")		+ "' AND "
	cQuery +=       " ZF5_DTSAID      >= '" + cDtIni	       		+ "' AND "
	cQuery +=       " ZF5_DTSAID      <= '" + cDtFim	      		+ "' AND "
	cQuery +=       " ZF5_STATUS       = 'S'  							 AND "
	cQuery +=		" ZF5.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZF6_FILIAL       = '" + xFilial("ZF6")		+ "' AND "
	cQuery +=       " ZF6_COLETA       = ZF5_COLETA  					 AND "
	cQuery +=       " ZF6_STATUS       = 'S'   	                         AND "
	cQuery +=       " ZF6_QTDE         > 0                               AND "
	cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP2', .F., .T.)
	If !Eof()
		nTotMes := TMP2->ZF6_QTDE
	EndIf
	TMP2->( DbCloseArea() )
			                                                                            
	nLin := nLin + 85
	oPrn:Say  (nLin,0090 ,"Rerrefinador: INDUSTRIA PETROQUIMICA DO SUL LTDA "   ,oFont5)
	oPrn:Say  (nLin,1400 ,"Volume(L): " + Transform(nTotMes, "@E 999,999,999")	,oFont5)
	
	oPrn:EndPage()
	oPrn:Preview()
	
Return



Static Function CabecTit()

	oPrn:StartPage()	// INICIO DE PAGINA
	
	oPrn:SayBitmap(105,060,cBITMAP,300,210 )
	oPrn:SayBitmap(0177,1080,cAmarelo,1068,060 )
	oPrn:Box(163,001080,0420,2150) //,0090)
	
	oPrn:Say      (0180,1100 ,"REMESSA DIGITADAS DE COLETORES"	            ,oFont5)
	oPrn:Say      (0220,1100 ,"Industria Petroquimica do Sul Ltda."			,oFont5)
	oPrn:Say      (0260,1100 ,"Cnpj:"    + CCCNPJ							,oFont5)
	oPrn:Say      (0300,1100 ,"Local: Alvorada - RS    " 					,oFont5)
	oPrn:Say      (0300,1800 ,"Data: "	+ CCDATA							,oFont5)
	oPrn:Say      (0340,1100 ,"Registro ANP N. 3 " 			          		,oFont5)
	
	oPrn:Say  	  (0180,0400 ,"Fone  : 51 3201.6050"			   			,oFont4)
	oPrn:Say  	  (0220,0400 ,"Email : ips@ips.ind.br "						,oFont4)
	
	nLin := 480
	
Return













/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Ano Competencia ......?", "mv_ch1", "C",  4 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Mes Competencia ......?", "mv_ch2", "C",  2 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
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
