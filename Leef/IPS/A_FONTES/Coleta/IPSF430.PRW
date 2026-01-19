#Include "RwMake.ch"
#Include "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ        
ฑฑบPrograma  ณ IPSF430  บ Autor ณ Fernando Mazzarolo บ Data ณ  24/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao da NF Decendial dos Transportadores                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento Fabrica/Sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF430()
   
	Private aSays     := {}
	Private aButtons  := {}
	Private cCadastro := "Geracao da NF Decendial dos Transportadores"
	Private nOpca     := 0
	Private cPerg	   := PADR("IPSF43",10)
	
	ValidPerg()

	If !Pergunte(cPerg,.T.)
		Return
	EndIf

	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo gerar uma interface grafica, ') )
	aAdd(aSays,OemToAnsi(' mostrando a Geracao da NF Decendial dos Transportadores.') )
	
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )               
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
		RptStatus({|| IPSF430A() }, 'Consultando...', "Aguarde.." )
	Endif                                                                                                                    
	
	
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF430A บ Autor ณ Fernando Mazzarolo บ Data ณ  11/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina Principal da  Gera็ใo                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function IPSF430A()


    Local cFilialZF6 := ""
	Local cCodigo    := "" 
	Local cLoja      := ""
	Local cCertif    := ""
	Local cCertifIni := ""
	Local cCertifAtu := ""
	LOCAL nI, nJ
	Local cTitulo    := "Geracao da NF Decendial dos Transportadores"
	Local cQuery     := ""
	Local cNF		  := ""
	Local nTotSub1   := nTotSub2 :=  0
	Local nTotGer1   := nTotGer2 :=  0             
	Local nTotPlc1   := nTotPlc2 :=  0
	Local nPos		  := 0
	Local nPos2		  := 0			
    Local nNF		  := 0      
    Local nOpcA		  := 0
    Local aDados     := {}
    Local aDadosAux  := {}
    Local aCertif    := {}
    Local aLista     := {}
    Local aButtons   := { { "PROJETPMS", {||SDTroca( 1, aLista, Len( aLista ) )}, "Marcar" } }

    Private oEnchoice
	Private oOk      := Loadbitmap(GetResources(), 'LBOK')
    Private oNo      := Loadbitmap(GetResources(), 'LBNO')

	DbSelectArea("ZF6") 
	cFilialZF6 := xFilial("ZF6")	
	
	DbSelectArea("ZF5") 
	DbSetOrder(1)

   SetRegua( RecCount() ) 

	cQuery := "SELECT ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,ZF5_CODPRO,ZF5_COLETA,ZF5_QBRUTA,ZF5_VALCER,R_E_C_N_O_ ZF5_RECNO "
	cQuery += "  FROM " + RetSQLName("ZF5") 
	cQuery += " WHERE ZF5_FILIAL   = '" + xFilial("ZF5")      + "'"
	cQuery += "   AND ZF5_CODTRA  >= '" + Mv_Par01            + "'"
	cQuery += "   AND ZF5_CODTRA  <= '" + Mv_Par02            + "'"
	cQuery += "   AND ZF5_PLVEIC  >= '" + Mv_Par03            + "'"
	cQuery += "   AND ZF5_PLVEIC  <= '" + Mv_Par04            + "'"
	cQuery += "   AND ZF5_DTSAID  >= '" + DtoS( Mv_Par05 )    + "'"
	cQuery += "   AND ZF5_DTSAID  <= '" + DtoS( Mv_Par06 )    + "'" 
	cQuery += "   AND ZF5_NFDECE   = '" + Space(12)           + "'"
	cQuery += "   AND ZF5_STATUS   = 'S' " 
	cQuery += "   AND D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY ZF5_FILIAL,ZF5_CODTRA,ZF5_PLVEIC,ZF5_CODPRO "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW1",.F.,.T.)
	DbGoTop()
	lPri      := .t.
	cChaveZF5 := "*************"
	aCertif   := {}
	Do While !Eof()         
 		lCont   := .t.
	    cCertif := ""
		If !(lPri) .And.  (cChaveZF5 <> TW1->ZF5_CODTRA + TW1->ZF5_PLVEIC + TW1->ZF5_CODPRO) .And. (len(aCertif) > 0)          
			//Ordenar o array de Certificados pela ordem Crescente
			aSort( aCertif,,, { |x,y| x < y } ) 
			cCertif := ""
			cAtu    := ""
			cProx   := ""
			cIni    := aCertif[1]
			cFim    := aCertif[1]
		   	For nPos2 := 1 To Len( aCertif )
				cAtu := aCertif[ nPos2 ]
				cProx := soma1( cAtu )
				If nPos2 < Len( aCertif )
				   If cProx == aCertif[ nPos2 + 1 ]
				      cFim := cProx
				   Else 
				       If cFim > cIni
					      cCertif += cIni + " a " + cFim + ","
				   	   Else
					   	  cCertif += cAtu + "," 
				   	   EndIf
	                   cIni    := aCertif[ nPos2 + 1 ]
				       cFim    := aCertif[ nPos2 + 1 ]	
				   EndIf
				Else
				   If cFim > cIni
				      cCertif += cIni + " a " + cFim + ","
				   Else
					  cCertif += cAtu + ","				      
				   EndIf
				   
				EndIf
			Next
			If Right( cCertif, 1 ) == ","
			   cCertif:= Substr( cCertif, 1, Len( cCertif ) - 1 )
			EndIf
			If nPos > 0
				aDados[nPos,6] += cCertif         
			EndIf
			aCertif := {}
      	EndIf
		lPri :=.f.	
		cChaveZF5 := TW1->ZF5_CODTRA + TW1->ZF5_PLVEIC + TW1->ZF5_CODPRO       
		cQuery  := "SELECT ZF6_FILIAL,ZF6_CERTIF,ZF6_COLETA,ZF6_TES,ZF6_NF "
		cQuery  += "  FROM " + RetSQLName("ZF6") 
		cQuery  += " WHERE ZF6_FILIAL   = '" + cFilialZF6       + "'"
		cQuery  += "   AND ZF6_COLETA   = '" + TW1->ZF5_COLETA  + "'"
		cQuery  += "   AND ZF6_STATUS   = 'S' " 
		cQuery  += "   AND D_E_L_E_T_ <> '*' " 
		cQuery  += " ORDER BY ZF6_FILIAL,ZF6_CERTIF "
		cQuery  := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW2",.F.,.T.)                       
		DbGoTop()
		do While !Eof()         
	    	AADD( aCertif, TW2->ZF6_CERTIF )
	    	If ( ( TW2->ZF6_TES $ "101/400" ) .Or. ( !Empty(TW2->ZF6_NF) )  ) //TES DE NF DO PRODUTOR OU DOACAO ou possui nf
	        	lCont := .f.
	    	EndIf
        	DbSkip()
		EndDo                
		TW2->( DbCloseArea() )
		DbSelectArea("TW1")
		If lCont   
			aAdd( aDadosAux, { TW1->ZF5_COLETA, TW1->ZF5_RECNO , TW1->ZF5_CODTRA , TW1->ZF5_PLVEIC , TW1->ZF5_CODPRO } )
			nPos  := aScan( aDados,{|x| X[1] == TW1->ZF5_CODTRA .And. X[2] == TW1->ZF5_PLVEIC .And. X[3] == TW1->ZF5_CODPRO  })		
		    If nPos <= 0
		       //                      1             2                   3			  4   5   6
		       aAdd( aDados,{ TW1->ZF5_CODTRA , TW1->ZF5_PLVEIC , TW1->ZF5_CODPRO , 0 , 0 , "" } ) 
  		       nPos := Len( aDados)
		    EndIf
	      	aDados[nPos,4] += TW1->ZF5_QBRUTA
	    	aDados[nPos,5] += TW1->ZF5_VALCER
		EndIf
		DbSkip()
	EndDo		
	TW1->( DbCloseArea() )
	If Len( aDados) > 0
		cTransp := aDados[1,1]
		cPlaca  := aDados[1,2]
	EndIf     
//  Assis 020821 - 1412
	//Ordenar o array de Certificados pela ordem Crescente
	if len(aCertif)>0
		aSort( aCertif,,, { |x,y| x < y } ) 
		cCertif := ""
		cAtu    := ""
		cProx   := ""
		cIni    := aCertif[1]
		cFim    := aCertif[1]
		For nPos2 := 1 To Len( aCertif )
			cAtu := aCertif[ nPos2 ]
			cProx := soma1( cAtu )
			If nPos2 < Len( aCertif )
			   If cProx == aCertif[ nPos2 + 1 ]
					cFim := cProx
			   Else 
					If cFim > cIni
						cCertif += cIni + " a " + cFim + ","
				   	Else
						cCertif += cAtu + "," 
				   	EndIf
	                cIni    := aCertif[ nPos2 + 1 ]
				    cFim    := aCertif[ nPos2 + 1 ]	
				EndIf
			Else
				If cFim > cIni
					cCertif += cIni + " a " + cFim + ","
				Else
					cCertif += cAtu + ","				      
				EndIf
			EndIf
		Next
		If Right( cCertif, 1 ) == ","
		   cCertif:= Substr( cCertif, 1, Len( cCertif ) - 1 )
		EndIf
		If nPos > 0
			aDados[nPos,6] += cCertif         
		EndIf
    endif
// Assis fim 

	aLista := {}
	For nI := 1 To Len( aDados )
	 	If !Empty(MV_PAR07)
	 		cCodFor  := MV_PAR07
	    Else
	    	cCodFor  := Posicione("SA4",1,xFilial("SA4") + aDados[nI,1] , "A4_FORNECE" )
	    EndIf
	    cNomeTra := AllTrim(Left( Posicione("SA4",1,xFilial("SA4") + aDados[nI,1] , "A4_NOME" ),30 )) 
	    cNomeFor := AllTrim(Left( Posicione("SA2",1,xFilial("SA2") + cCodFor , "A2_NOME" ),30 )) 
		cTransp  := aDados[nI,1]
		cPlaca   := aDados[nI,2]
		IncRegua() 
		nVlrUnit := Round( aDados[nI,5] / aDados[nI,4] ,7)
		//               1        2       3         4          5              6           7           8             9			 10			11
		aAdd( aLista, { .t. , cCodFor , cNomeFor, cPlaca, aDados[nI,3] , aDados[nI,4], nVlrUnit, aDados[nI,5] ,  aDados[nI,1],cNomeTra ,aDados[nI,6] } )
	Next                                                                                      
	
	If Len( aLista ) <= 0

		MsgBox( "Nใo existes registros com o filtro informado", "Informa็ใo", "INFO" )
		Return

	EndIf

    Define MsDialog oDlg Title cTitulo From 000,00 To 580,800 Of oMainWnd Pixel

    /*
	@012,000  LISTBOX oList FIELDS HEADER '  ','Fornecedor','Nome Fornecedor','Placa', 'Produto' , 'Quantidade' , 'Vlr Unitario' , 'Vlr Total', 'Transp','Nome Transp', 'Certificados' ;
			 	 COLSIZES 				  04  , 30         ,100              ,30     ,35         ,35            ,35              ,35          ,  30     ,100          ,350 ;	
	 			 SIZE 399,280  PIXEL OF oDlg ON dblClick(aLista := SDTroca(oList:nAt,aLista),oList:Refresh() )
	*/

// Ajuste devido ao deslocamento da grid mostrada na tela. Mauro - Solutio. 25/01/2018.
@035,005  LISTBOX oList FIELDS HEADER '  ','Fornecedor','Nome Fornecedor','Placa', 'Produto' , 'Quantidade' , 'Vlr Unitario' , 'Vlr Total', 'Transp','Nome Transp', 'Certificados' ;
	COLSIZES 				  04  , 30         ,100              ,30     ,35         ,35            ,35              ,35          ,  30     ,100          ,350 ;
	SIZE 399,250  PIXEL OF oDlg ON dblClick(aLista := SDTroca(oList:nAt,aLista),oList:Refresh() )

If Len( aLista ) > 0 // Existe Algum Municipios para ser apontados para alguma regiao

	oList:SetArray(aLista)
	oList:bLine:={|| { If(aLista[oList:nAt,01],oOk,oNo), 							    aLista[oList:nAt,02], ;
		aLista[oList:nAt,03], 				  							    aLista[oList:nAt,04], ;
		aLista[oList:nAt,05],			 	  						       Transform( aLista[oList:nAt,06], '@E 9,999,999.99' ), ;
		Transform( aLista[oList:nAt,07], '@E 9,999.9999999' ), Transform( aLista[oList:nAt,08], '@E 99,999,999.99' ), ;
		aLista[oList:nAt,09], 	aLista[oList:nAt,10]   , aLista[oList:nAt,11] } }

	oList:Refresh()

EndIf

Activate MsDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{||oDlg:End()},,aButtons)  Centered

If nOpcA == 1 	//Se Clicar no botao OK

	lCont := .F.

	For nI := 1 To Len( aLista )
		If !Empty( aLista[ nI,1 ] )
			lCont := .T.
			Exit
		EndIf
	Next

	If lCont .And. MsgYesNo("Deseja Gerar as NF's para o(s) registro(s) selecionado(s) ?")

		// Busca os Parametros
		cSerNF := GetMv( "MV_SERDECE" ) // "2"
		cTES   := GetMv( "MV_TESDECE" ) // "112"
		cCF    := GetMv( "MV_CFDECEN" ) // "1101"
		cEspec := GetMv( "MV_ESPDECE" ) // "SPED"
		cCc    := GetMv( "MV_CCDECEN" ) // "99"

		DbSelectArea("SD1")
		cSerNF := Left( AllTrim(cSerNf) + Space(Len(SD1->D1_Serie) ) , Len(SD1->D1_Serie) )

		cNFGeradas := "" //Serie: " + cSerNF + " , NF: "
		For nI := 1 To Len( aLista )

			// Processa somente os registros marcados na tela
			If !Empty( aLista[ nI,1 ] )

				Begin Transaction

					*************************************************************************************************
					*****AGORA VAMOS GRAVAR O DOCUMENTO FISCAL
					*************************************************************************************************

					aAutoCab   := {}
					aAutoItens := {}
					aItem      := {}
					cNF        := ""


					//  Busca a Tabela 01 do SX5
					cRecSX5 := ""
					cQuery := "SELECT X5_DESCRI, R_E_C_N_O_ RECSX5 "
					cQuery += "  FROM " + RetSQLName("SX5")
					cQuery += " WHERE X5_FILIAL = '" + xFilial("SX5") + "'"
					cQuery += "   AND X5_TABELA = '01' "
					cQuery += "   AND X5_CHAVE  = '" + cSerNF + "'"
					cQuery := ChangeQuery(cQuery)
					DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TW3",.F.,.T.)
					If !EOF()

						cNF     :=  AllTrim( TW3->X5_DESCRI ) //Soma1( AllTrim( TW3->X5_DESCRI ) )
						cRecSX5 := TW3->RECSX5

					EndIf
					TW3->( DbCloseArea() )

					cLjFor  := Posicione("SA2",1,xfilial("SA2")+aLista[ nI,2 ],"A2_LOJA")
					cEstFor := Posicione("SA2",1,xfilial("SA2")+aLista[ nI,2 ],"A2_EST")

					cCF    := GetMv( "MV_CFDECEN" ) // "1101"
					IF cEstFor <> "RS"
						IF cEstFor == "EX"
							cCF := "3"+SubStr(cCf,2)
						Else
							cCF := "2"+SubStr(cCf,2)
						EndIF
					EndIf

					aAutoCab := {    { "F1_TIPO"	   , "N"       		, Nil }, ;
						{ "F1_FORMUL" 	   , "S"           	, Nil }, ;
						{ "F1_DOC"		   , cNF            , Nil }, ;
						{ "F1_SERIE"	   , cSerNF     	, Nil }, ;
						{ "F1_EMISSAO"	   , dDataBase     	    , Nil }, ;
						{ "F1_FORNECE"	   , aLista[ nI,2 ]	    , Nil }, ;
						{ "F1_LOJA"	   , cljFor    		    , Nil }, ;
						{ "F1_ESPECIE"	   , cEspec        	    , Nil }, ;
						{ "F1_COND"	   , "000"     		    , Nil }, ;
						{ "F1_TRANSP"	   , aLista[ nI,9 ] 	, Nil }, ;
						{ "F1_PLACA"	   , aLista[ nI,4 ] 	, Nil }, ;
						{ "F1_CERTIF"	   , aLista[ nI,11 ]	, Nil } }

					//FORวO A GRAVACAO DO CAMPO CLASSIFICAO FISCAL, POIS NA ROTINA EXEC AUTO NAO CAG
					cClasFis := Posicione( "SB1",1, xfilial("SB1") + aLista[ nI,5 ] , "B1_ORIGEM" )
					cClasFis += Posicione( "SF4",1, xfilial("SF4") + cTes           , "F4_SITTRIB")

					aItem := {  {'D1_ITEM'   , "0001"       	  , Nil }, ;
						{ 'D1_DOC'    , cNf         	  , Nil }, ;
						{ 'D1_SERIE'  , cSerNF      	  , Nil }, ;
						{ 'D1_FORNECE', aLista[ nI,2 ]  , Nil }, ;
						{ 'D1_LOJA'   , cljFor          , Nil }, ;
						{ 'D1_COD'    , aLista[ nI,5 ]  , Nil }, ;
						{ 'D1_QUANT'  , aLista[ nI,6 ]  , Nil }, ;
						{ 'D1_VUNIT'  , aLista[ nI,7 ]  , Nil }, ;
						{ 'D1_TOTAL'  , aLista[ nI,8 ]  , Nil }, ;
						{ 'D1_TES'    , cTES       	  , Nil }, ;
						{ 'D1_CF'     , cCF	      	  , Nil }, ;
						{ 'D1_CC'     , cCC	      	  , Nil }, ;
						{ 'D1_CLASFIS', cClasFis    	  , Nil }}


					aAdd( aAutoItens, aItem )

					If Len( aAutoItens ) > 0  
						lMsErroAuto := .f.
						MSExecAuto( {|w,x,y,z| Mata103( w, x, y, z ) }, aAutoCab, aAutoItens, 3, NIL )
						If lMsErroAuto
							MostraErro()
						Else
							cCertif:=alltrim(aLista[ nI,11 ])
							if empty(cCertif)
								alert("Nota sem Certificados")
								cCertif:="###"
							ENDIF
							DbSelectArea("SF1")
							Reclock("SF1",.F.)
							SF1->F1_TRANSP  := aLista[ nI,9 ]
							SF1->F1_PLACA   := aLista[ nI,4 ]
							SF1->F1_CERTIF  := cCertif
							MsUnlock()
							For nJ := 1 To Len( aDadosAux )
								// aAdd( aDadosAux, { TW1->ZF5_COLETA, TW1->ZF5_RECNO , TW1->ZF5_CODTRA , TW1->ZF5_PLVEIC , TW1->ZF5_CODPRO } )
								If aDadosAux[ nJ, 3 ] == aLista[ nI,9 ] .And. aDadosAux[ nJ, 4 ] == aLista[ nI,4 ] .And. aDadosAux[ nJ, 5 ] == aLista[ nI,5 ]
									// Atualizar o ZF5 com a Nota Decendial nova
									DbSelectArea("ZF5")
									DbGoto( aDadosAux[ nJ, 2 ] )// Posiciona pelo recno

									RECLOCK("ZF5",.F.)
									ZF5->ZF5_NFDECE := cSerNF + cNF
									MSUNLOCK()

								EndIf

							Next

							If Empty( cNFGeradas )
								cNFGeradas := "Serie: " + cSerNF + " , NF: "
							EndIf
							cNFGeradas += cNF + ","


							// Atualiza o proprio SX5
							DbSelectArea("SX5")
							DbGoto( cREcSX5 )

							RECLOCK("SX5",.F.)
							SX5->X5_DESCRI := Soma1(cNF )
							MSUNLOCK()

						EndIf

					EndIf

				End Transaction

			EndIf

		Next

		If !Empty( cNFGeradas ) //mostra para os usuarios as NFE geradas
			cNFGeradas := SubStr( cNFGeradas, 1, Len(cNFGeradas)-1 ) 	//tira a ultima virgula
			MsgAlert( cNFGeradas )
		EndIf

	EndIf // Se confirmou a gera็ใo das NFE's

EndIf //Se Clicar no botao OK

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  SDTroca บ Autor ณ Jorge Alberto Silva   บ Data ณ  27/07/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca / Desmarca os campos da tela                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function SDTroca( nIt, aVetor, nFim )

	If !Empty( aVetor )

	    If nFim = NIL
	       aVetor[ nIt , 1 ] := !aVetor[ nIt , 1 ]
		Else

	       For nIt := 1 To nFim 
	          aVetor[ nIt , 1 ] := !aVetor[ nIt , 1 ]
	       Next

	   EndIf
	   
	EndIf
    
Return( aVetor )    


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
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Do Transportador .....?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA4", "       "  ,"          " ,"        " ,"       " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Transportador ..?", "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA4", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Da Placa .............?", "mv_ch3", "C",  7 , 0 ,"MV_PAR03","G" ,"DA3", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Ate a Placa ..........?", "mv_ch4", "C",  7 , 0 ,"MV_PAR04","G" ,"DA3", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Da Data ..............?", "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
    aAdd( aPerg , { "06", "Ate a Data ...........?", "mv_ch6", "D",  8 , 0 ,"MV_PAR06","G" ,"   ", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
    aAdd( aPerg , { "07", "Fornecedor ...........?", "mv_ch7", "C",  6 , 0 ,"MV_PAR07","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	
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
