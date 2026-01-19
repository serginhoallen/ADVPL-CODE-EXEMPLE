#Include "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF610  ºAutor  ³ Fernando Mazzarolo º Data ³  09/24/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ BROWSE DO SF1, CHAMADO A TELA DE EXPEDICAO PERSONALIZADA   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS/FABRICA - INFORMACOES PARA IMPRESSAO NFE DECENDIAL     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF610()

	Private cCadastro := OemToAnsi('Complemento de NFE')
	Private aRotina	:= {{ OemToAnsi('Pesquisar') ,'axPesqui'	,0,1},;
						{ OemToAnsi("Visualizar"),'axVisual' 	,0,2},;    
						{ OemToAnsi("Informar")  ,'U_IPSF610A'	,0,6} }
						
	SF1->( DbSetOrder( 1 ) )
	                            
	mBrowse( 6,1,22,75,'SF1')
	
	RetIndex('SF1')
	
Return NIL
    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF610A ºAutor  ³ Fernando Mazzarolo º Data ³  09/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incluir Dados do Frete no cabeçalho da NFE				  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF610A()

	Private cCODTRA     := SF1->F1_TRANSP
	Private cPLACA1	    := SF1->F1_PLACA
	Private cCertif	    := SF1->F1_CERTIF
	PRIVATE oDLG1
	

	DEFINE MSDIALOG oDLG1 TITLE "Dados Complementar para NF Entrada " + SF1->F1_DOC+"-"+SF1->F1_SERIE FROM 0,0 TO 300,600 PIXEL
	@ 010,010 Say  "Transportadora? " Pixel
	@ 010,100 MsGet cCODTRA Size 080,08 Of oDLG1 F3 "SA4" Pixel
	@ 020,010 Say  Posicione("SA4",1,xFilial('SA4')+cCODTRA,"A4_NOME") Pixel
	
	@ 040,010 Say "Placa do veículo:" PIXEL
	@ 040,100 MSget cPLACA1 Size 050,8 Of oDLG1 F3 "DA3" Pixel
	
	@ 060,010 Say "Certificados: " PIXEL
	@ 060,050  MSget cCertif    Size 245,8 PIXEL PICTURE "@!"
	
	@ 120,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION FCONFIRMA()
	@ 120,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION oDLG1:End()
	ACTIVATE DIALOG oDLG1 CENTERED
	 
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FCONFIRMA()
    cCertif:=alltrim(cCertif)
	if empty(cCertif)
	   if !MsgNoYes( "Deixar os Certificados em Branco ?", "Certificados")
	      RETURN
	   ENDIF
	   cCertif:="***"
	ENDIF   	  

	DbSelectArea("SF1")
	Reclock("SF1",.F.) 
	SF1->F1_TRANSP  := cCODTRA
	SF1->F1_PLACA   := cPLACA1           
	SF1->F1_CERTIF  := cCertif
	MsUnlock()
	
	oDLG1:End()
	
	MSGALERT("Informações gravadas.")
	
Return
