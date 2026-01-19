#Include "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF810  ºAutor  ³ Fernando Mazzarolo º Data ³  09/24/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ BROWSE DO SF2, CHAMADO A TELA DE nf saida EXPortacao     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS/FABRICA - INFORMACOES PARA IMPRESSAO NFE DECENDIAL     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF810()

	Private cCadastro := OemToAnsi('Complemento de NF Saida Exportacao')
	Private aRotina	:= {{ OemToAnsi('Pesquisar') ,'axPesqui'	,0,1},;
						{ OemToAnsi("Visualizar"),'axVisual' 	,0,2},;    
						{ OemToAnsi("NF Exportacao")  ,'U_IPSF810A'	,0,6},;
						{ OemToAnsi("Data NF Conhec."),'U_IPSF810B'	,0,6} }
						
	SF2->( DbSetOrder( 1 ) )
	                            
	mBrowse( 6,1,22,75,'SF2')
	
	RetIndex('SF2')
	
Return NIL
    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF810A ºAutor  ³ Fernando Mazzarolo º Data ³  09/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incluir Dados do Frete no cabeçalho da NFs				  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF810A()

	Private cLocEmb     := SF2->F2_LOCEMB
	Private cUfEmb	    := SF2->F2_UFEMB
	PRIVATE oDLG1
	

	DEFINE MSDIALOG oDLG1 TITLE "Dados Complementar para NF Saida " + SF2->F2_DOC+"-"+SF2->F2_SERIE FROM 0,0 TO 300,600 PIXEL

	@ 010,010 Say  "UF Embarque: " Pixel
	@ 010,100 MsGet cUfEmb Size 030,08 Of oDLG1 F3 "12" Pixel
	
	@ 040,010 Say "Local Embarque:" PIXEL
	@ 040,100 MSget cLocEmb Size 080,8 Of oDLG1 Pixel PICTURE "@!"
	
	@ 120,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION FCONFIRMA()
	@ 120,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION oDLG1:End()
	ACTIVATE DIALOG oDLG1 CENTERED
	 
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FCONFIRMA()

	DbSelectArea("SF2")
	Reclock("SF2",.F.) 
	SF2->F2_LOCEMB	:= cLocEmb    
	SF2->F2_UFEMB	:= cUfEmb	   
	MsUnlock()
	
	oDLG1:End()
	
	MSGALERT("Informações gravadas.")
	
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF810B ºAutor  ³ Fernando Mazzarolo º Data ³  09/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incluir Dados do NF COnhecimento Cliente      			  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF810B()

	Local dDataEnt := CtoD("")
	
	DEFINE MSDIALOG oDLG2 TITLE "Dados Complementar para NF Saida " + SF2->F2_DOC+"-"+SF2->F2_SERIE FROM 0,0 TO 300,600 PIXEL

	@ 010,010 Say  "Data Conhecimento/Entrega: " Pixel
	@ 010,100 MsGet dDataEnt Size 030,08 Of oDLG2 Pixel
	
	@ 120,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION FCONF( dDataEnt )
	@ 120,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION oDLG2:End()
	ACTIVATE DIALOG oDLG2 CENTERED
	 
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FCONF( _dData )

	cQuery := " SELECT R_E_C_N_O_  " + CRLF
	cQuery += " FROM " + RetSqlName("SC6")  + CRLF
	cQuery += " WHERE	C6_FILIAL  = '" + xFilial("SC6") + "' "  + CRLF
	cQuery += "     AND C6_NOTA    = '" + SF2->F2_DOC + "' "   + CRLF
	cQuery += "     AND C6_SERIE   = '" + SF2->F2_SERIE + "' " + CRLF
	cQuery += "     AND D_E_L_E_T_ = ' ' "  + CRLF
	MEMOWRITE( "\CPROVA\IPSF650.SQL" ,cQuery ) // Grava query na pasta cprova
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "ITENSPV", .F., .T.) // executa query
	dbGoTop()
	While !Eof()
	
		DbSelectArea("SC6")
		DbGoTo( ITENSPV->R_E_C_N_O_ )
		RecLock("SC6",.f.)
		SC6->C6_IPDTCON := _dData
		MsUnLock()
		
		DbSelectArea("ITENSPV")
		DbSkip()
	EndDo
	DbSelectArea("ITENSPV")
	DbCloseArea()
	DbSelectArea("SF2")
	oDLG2:End()
	
	MSGALERT("Informações gravadas.")
	
Return
