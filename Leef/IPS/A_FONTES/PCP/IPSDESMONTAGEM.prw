#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TesGaia   ³ Autor ³ Ricardo Mansano       ³ Data ³24/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabr.Tradicional ³Contato ³ mansano@microsiga.com.br       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function TesGaia2()

	Private oDlg				// Dialog Principal
	
	Private cGet1	 := Space(15)
	private cGet2	 := 0.00 //Space(25)
	Private cArmazem :=""
	Private oGet1
	Private oGet2
	Private oGet3
	Private oGet4
	
	Private dGet3	 := DDATABASE
	Private oGetDados1

    Private aCols := {}
    
	Private aHeader := { { 'Produto'        	, 'ZFB_CODSEC' , ''                 ,  15, 0, '.T.'			, '' , 'C', 'ZFB' },; 
						 { 'Descricao' 			, 'B1_DESC'    , '@!'               ,  40, 0, '.F.'			, '' , 'C', 'ZFB' },; 			  		 
		  				 { 'Percentual' 	 	, 'ZFB_PERC'   , '@E 99.99'         ,   5, 2, '.F.'			, '' , 'N', 'ZFB' },; 
						 { 'Quantidade'		  	, 'ZFB_QTD'    , '@E 999,999,999.99',  12, 2, '.F.'			, '' , 'N', 'ZFB' },; 
						 { 'Local/Tanque'   	, 'ZFB_TANQUE' , '' 				,   2, 0, '.F.'     	, '' , 'C', 'ZFB' },; 					 
						 { 'Centro Custo'   	, 'ZFB_CC'     , ''                 ,  15, 2, '.F.'			, '' , 'C', 'ZFB' }}  


	
	DEFINE MSDIALOG oDlg TITLE "IPS/PCP - Desmontagem Automática" FROM C(178),C(181) TO C(548),C(896) PIXEL

	// Cria as Groups do Sistema
    @ C(019),C(126) TO C(045),C(325) LABEL "" PIXEL OF oDlg
	// BOX PARA COLETA
	@ C(022),C(059) MsGet oGet1 Var cGet1 F3 "SB1" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(022),C(025) Say "Produto" Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg 

	@ C(023),C(129) Say "Descrição:" Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(023),C(157) Say POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_DESC") Size C(163),C(008) COLOR CLR_BLACK PIXEL OF oDlg 

	@ C(035),C(129) Say "Armazém:" Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(035),C(157) Say POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_LOCPAD") Size C(163),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	cArmazem := POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_LOCPAD")
	
	
	@ C(036),C(059) MsGet oGet2 Var cGet2 Size C(060),C(009) COLOR CLR_BLACK Picture "@E 99,999,999.99" PIXEL OF oDlg
	@ C(036),C(024) Say "Quantidade" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg


	@ C(049),C(025) Say "Data" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(049),C(059) MsGet oGet3 Var dGet3 Size C(060),C(009) COLOR CLR_BLACK Picture "@D"  PIXEL OF oDlg

	oMulti := IW_MultiLine( C(070),C(010),C(130),C(360),.T.,.T., ) //{|| Valid1(0,0,0,7,0,8,1)} )


	@ C(157),C(084) Button " Gravar " Size C(037),C(012) PIXEL OF oDlg ACTION(FGRAVAOP())
	@ C(157),C(191) Button "  Sair  " Size C(037),C(012) PIXEL OF oDlg Action ( oDlg:End() )

	// Cria ExecBlocks dos Componentes Padroes do Sistema

	oGet1:bValid     := {|| VALIDAPROD() }
    oGet2:bValid     := {|| FVALIDAQTD() }


	ACTIVATE MSDIALOG oDlg CENTERED

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³fGetDados1()³ Autor ³ Ricardo Mansano           ³ Data ³24/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ O Objeto oGetDados1 foi criado como Private no inicio do Fonte   ³±±
±±³           ³ desta forma voce podera trata-lo em qualquer parte do            ³±±
±±³           ³ seu programa:                                                    ³±±
±±³           ³                                                                  ³±±
±±³           ³ Para acessar o aCols desta MsNewGetDados: oGetDados1:aCols[nX,nY]³±±
±±³           ³ Para acessar o aHeader: oGetDados1:aHeader[nX,nY]                ³±±
±±³           ³ Para acessar o "n"    : oGetDados1:nAT                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function validaprod()
                                                         
	aCols := {}

	BEGINSQL ALIAS "TRB1"
	SELECT ZFB_CODPRI,ZFB_CODSEC,ZFB_QTD,ZFB_PERC,ZFB_TANQUE,ZFB_CC FROM %table:ZFB% ZFB
	WHERE
	ZFB_FILIAL=%xfilial:ZFB% AND
	ZFB_CODPRI=%exp:cGet1% AND
	ZFB.D_E_L_E_T_ <>'*'      
	ENDSQL
	
	TCSetField("TRB1",'ZFB_QTD','N',13,2)
	TCSetField("TRB1",'ZFB_PERC','N',13,2)
	
	DBSELECTAREA("TRB1")
	DBGOTOP()
	WHILE !EOF()
	
		DESCRICAO := POSICIONE("SB1",1,XFILIAL("SB1")+TRB1->ZFB_CODSEC,"B1_DESC")
		
		aadd(aCols,{TRB1->ZFB_CODSEC,DESCRICAO,TRB1->ZFB_PERC,TRB1->ZFB_QTD,TRB1->ZFB_TANQUE,TRB1->ZFB_CC,.f.})
	
		DBSKIP()
	ENDDO           
	TRB1->( DBCLOSEAREA() )

	oMulti :nMax:= Len( aCols) 
	oMulti:Refresh()             
	oDlg:Refresh()
	
	
Return                 


Static Function FVALIDAQTD      

	Local nPosPerc := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_PERC" } )
	Local nPosQtd  := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_QTD"  } )

	For nA := 1 To Len(aCols)
	
	    aCols[nA,nPosQtd] := ( ( aCols[nA,nPosPerc] * cGet2 ) / 100 )
	    
	Next            
	
	oMulti:Refresh()    
    oDlg:Refresh()
    
Return .T.

/*
User Function FVALQTD
//pega o fGetDados1 e ajusta percentuais e valores...

    oGetDados1:Refresh()
    CCAMPO:=READVAR()
//primeiro varre o acol, para ver se a soma de
//percentuais = 100

//////////////////PARA PERCENTUAL

IF "ZFB_PERC"$READVAR()  //NwFieldPos(oGetDados1,"ZFB_PERC")=3
nPerc:=0  

For nacol:=1 to Len(acol)


IF oGETDADOS1:NAT == NACOL   //M->ZFB_PERC<>aCol[nacol][3] 
    //nPerc:=nPerc+M->ZFB_PERC
    nvalor:=(cGet2*M->ZFB_PERC)/100
ELSE
    //nPerc:=nPerc+aCol[nacol][3]
    nvalor:=(cGet2*NwFieldGet(oGetDados1,"ZFB_PERC",nacol))/100 //aCol[nacol][3])/100
ENDIF    

    NwFieldPut(oGetDados1,"ZFB_QTD",nacol,nvalor)

next   


ENDIF


/////////PARA QUANTIDADE


IF "ZFB_QTD"$READVAR()    //NwFieldPos(oGetDados1,"ZFB_QTD")=4
nPerc:=0


For nacol:=1 to Len(acol)
IF oGETDADOS1:NAT == NACOL   //M->ZFB_PERC<>aCol[nacol][3] 
    //nPerc:=nPerc+M->ZFB_PERC
    nValor:=(M->ZFB_QTD*100)/cGet2   //(cGet2*M->ZFB_QTD)/100
ELSE
    //nPerc:=nPerc+aCol[nacol][3]
    nvalor:=(NwFieldGet(oGetDados1,"ZFB_QTD",nacol)*100)/cGet2   //(cGet2*NwFieldGet(oGetDados1,"ZFB_QTD",nacol))/100 //aCol[nacol][3])/100
ENDIF    

    NwFieldPut(oGetDados1,"ZFB_PERC",nacol,nvalor)

next   

ENDIF


    oGetDados1:Refresh()


Return .T.    
*/



STATIC FUNCTION FGRAVAOP()                           

IF MSGYESNO("CONFIRMA GRAVAÇÃO DOS DADOS?")

	/*.....	
	
	CTANQUE:=''
	
	FOR  NACOL	:=1 TO LEN(ACOL)
	     NTOTQTD:=NTOTQTD+NwFieldGet(oGetDados1,"ZFB_QTD",nacol)
	     NTOTPER:=NTOTPER+NwFieldGet(oGetDados1,"ZFB_PERC",nacol)
	    
	    CTANQUE	:=NwFieldGet(oGetDados1,"ZFB_TANQUE",nacol)
	    
	    IF ALLTRIM(CTANQUE)=='' .or. CTANQUE==NIL 
	       
	       MsgStop("Na linha "+ALLTRIM(str(Nacol))+" Local/Tanque "+chr(13)+;
	               "Esta em branco!!!")
	               RETURN .T.
	    ENDIF
	    
	    
	NEXT
	
	IF NTOTQTD<cGet2   
	   	MsgStop("ATENCAO! Tot. Qtd. Informada: "+ALLTRIM(STR(NTOTQTD))+CHR(13)+;
	   	        " e menor que total informado: "+ALLTRIM(STR(cGET2)) )  
	   	RETURN .T.        
	EndIf
	
	IF NTOTPER<100   
	   	MsgStop("ATENCAO! Tot. Perc. Informado: "+ALLTRIM(STR(NTOTPER))+CHR(13)+;
	   	        " e menor que 100%" )  
	   	RETURN .T.        
	EndIf
	
	/*
	TESTE=.T.
	IF TESTE==.T.
	     RETURN .T.
	ENDIF
	*/
	
	///////////////INICIO PROCESSO DE GRAVACAO///////////////////////
	/////////////GRAVA OP DOS VINCULADOS/DESMONTAGEM
	//////////////
	
	Processa( {|| GRAVANDO() } )
	
ENDIF

RETURN .T.

STATIC FUNCTION GRAVANDO() 

	Local nPosProd := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_CODSEC"  } )
	Local nPosLoc  := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_TANQUE"  } )
	Local nPosCC   := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_CC"      } )	
	Local nPosPerc := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_PERC" } )
	Local nPosQtd  := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZFB_QTD"  } )
	
	ProcRegua(Len(aCols))
	
	IncProc("Processando Desmontagem! Aguarde")
	
	Begin Transaction
	   
	  	cQuery := "Select Max(D3_DOC) NMAX From " + RetSqlName("SD3") + " SD3 "
		cQuery += " Where D3_DOC like 'D%' " 
		cQuery := ChangeQuery(cQuery)	
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TBSD3",.F.,.T.) 
		cVerNum 	 := alltrim(TBSD3->NMAX)
		If cVerNum <> ""
		     cNumeroDoc := Soma1(cVerNum)
		Else
		  	 cNumeroDoc := "D00001"
		EndIf	          
		                    
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+cGet1 )
		
		cD3Conta    	:= SB1->B1_CONTA
		cD3Grupo		:= SB1->B1_GRUPO
		cD3Tipo         := SB1->B1_TIPO
		cD3Um			:= SB1->B1_UM
		cD3Local		:= SB1->B1_LOCPAD
		                         
		cD3Doc          := cNumeroDoc
		
		dbSelectArea("SB2")
		dbSeek(xFilial("SB2")+cGet1+cD3Local)

		nD3Custo1  := SB2->B2_CM1
		
		cD3NumSeq  := ProxNum()
		
		DbSelectArea("SD3")
		Reclock("SD3",.t.)
		// Grava a baixa do produto Picado
		D3_FILIAL	:= xfilial("SD3")
		D3_TM		:= "999"
		D3_COD		:= cget1
		D3_UM		:= cD3Um
		D3_QUANT	:= cget2
		D3_CF		:= "RE7"
		D3_CONTA	:= cD3Conta
		D3_LOCAL	:= cD3Local
		D3_DOC		:= cD3Doc
		D3_EMISSAO	:= dDataBase
		D3_GRUPO	:= cD3Grupo
		D3_CUSTO1	:= nD3Custo1 * cget2
		D3_NUMSEQ	:= cD3NumSeq
		D3_TIPO		:= cD3Tipo
		D3_USUARIO	:= Cusuario
		D3_CHAVE	:= "E0"
		D3_RATEIO	:= 0
		MSUnlock()
		
		If SB2->( !dbSeek( xFilial( 'SB2' ) + SD3->D3_COD + SD3->D3_LOCAL, .f. ) )
			
			SB2->( RecLock( 'SB2', .t. ) )
			SB2->B2_FILIAL := xFilial( 'SB2' )
			SB2->B2_COD    := SD3->D3_COD
			SB2->B2_LOCAL  := SD3->D3_LOCAL
		Else
			SB2->( RecLock( 'SB2', .f. ) )
		EndIf
		SB2->B2_QATU  -= SD3->D3_QUANT
		SB2->B2_VATU1 -= SD3->D3_CUSTO1
		SB2->B2_CM1   := SB2->B2_VATU1 / SB2->B2_QATU
		SB2->( MsUnlock() )


		//grava a entrada dos dados	
	
		For nVinc := 1 To Len(aCols)
	
	        IncProc("Processando DOC : " + cD3Doc ) 

		  	dbSelectArea("SB1")
			DbSetOrder(1)
			dbSeek(xFilial("SB1") + aCols[nVinc,nPosProd] )
			
			cD3Conta    	:= SB1->B1_CONTA
			cD3Grupo		:= SB1->B1_GRUPO
			cD3Tipo         := SB1->B1_TIPO
			cD3Um			:= SB1->B1_UM
			cD3Local		:= SB1->B1_LOCPAD
		
			dbSelectArea("SB2")
			DbSetOrder(1)
			dbSeek(xFilial("SB2")+ aCols[nVinc,nPosProd] + aCols[nVinc,nPosLoc] )
			nD3Custo1	:= SB2->B2_CM1
	
	
 
         // Grava a entrada do produto 
			DbSelectArea("SD3")
			Reclock("SD3",.t.)
			D3_FILIAL	:= xfilial("SD3")
			D3_TM		:= "499"
			D3_COD		:= aCols[nVinc,nPosProd]
			D3_UM		:= cD3Um
			D3_QUANT	:= aCols[nVinc,nPosQtd]
			D3_CF		:= "DE7"
			D3_CONTA	:= cD3Conta
			D3_LOCAL	:= aCols[nVinc,nPosLoc]
			D3_DOC		:= cD3Doc
			D3_EMISSAO	:= dDataBase
			D3_GRUPO	:= cD3Grupo
			D3_CUSTO1	:= nD3Custo1 * aCols[nVinc,nPosQtd]
			D3_NUMSEQ	:= cD3NumSeq
			D3_TIPO		:= cD3Tipo
			D3_USUARIO	:= Cusuario
			D3_CHAVE	:= "E9"
			D3_RATEIO	:= aCols[nVinc,nPosPerc]
			D3_CC   	:= aCols[nVinc,nPosCC] //centro de custo
			MSUnlock()
			
			If SB2->( !dbSeek( xFilial( 'SB2' ) + SD3->D3_COD + SD3->D3_LOCAL, .f. ) )
				
				SB2->( RecLock( 'SB2', .t. ) )
				SB2->B2_FILIAL := xFilial( 'SB2' )
				SB2->B2_COD    := SD3->D3_COD
				SB2->B2_LOCAL  := SD3->D3_LOCAL
			Else
				SB2->( RecLock( 'SB2', .f. ) )
			EndIf
			SB2->B2_QATU  += SD3->D3_QUANT
			SB2->B2_VATU1 += SD3->D3_CUSTO1
			SB2->B2_CM1   := SB2->B2_VATU1 / SB2->B2_QATU
			SB2->( MsUnlock() )
			
		Next
	

End Transaction

   
MsgStop("Desmontagem executada com sucesso!")

 /////////////////////FIM DO PROCESSO DE GRAVACAO///////////////// 
/////VAMOS LIMPAR AS TELAS
////////////////////////////////////////////////////////////////
cGET1:=SPACE(15)
cGET2:=0.00
dGET3:=DDATABASE
dGET4:=DDATABASE
aCols:={}           
    
oMulti:refresh()
oDlg:Refresh() 


/////////////////////////////////////////////////////////////////

RETURN .T.



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
		nTam *= 0.8
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
		nTam *= 1
	Else	// Resolucao 1024x768 e acima
		nTam *= 1.28
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para tema "Flat"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90
		EndIf
	EndIf
Return Int(nTam)
