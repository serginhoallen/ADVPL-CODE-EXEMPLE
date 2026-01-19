#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "MsObject.ch" 
#Include "TcBrowse.ch"
#Include "RwMake.ch"

#Define POS_MARK		1
#Define POS_PREFIXO		2
#Define POS_NUMERO		3
#Define POS_PARCELA		4
#Define POS_TIPO		5
#Define POS_EMISSAO		6
#Define POS_CLIENTE		7
#Define POS_LOJA		8
#Define POS_NOMECLI		9
#Define POS_VENCTO		10
#Define POS_EMAIL		11
#Define POS_VALOR		12
#Define POS_BANCO		13
#Define POS_AGENCIA		14
#Define POS_CONTA		15
#Define POS_NOSSONUM	16
#Define POS_DVNN		17
#Define POS_NUMBOR		18
#Define POS_SALDO		19
#Define TOTAL_POS		29

//--------------Moisés - 02/07/2021-------------------
#Define POS_TPPGCTR		20
#Define POS_TPDOC		21
#Define POS_PDFOK		22  // Gerou PDF
#Define POS_ENVOK		23  // Enviou PDF
#Define POS_BOLNOME		24
#Define POS_NFSNOME		25
#Define POS_DATA		26
#Define POS_HORA		27
#Define POS_ID			28
#Define POS_NFSOK		29	// Envio NFSE
#Define CRLF 			CHR(13)+CHR(10)

/**
 * Rotina		:	ImprimeBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	24/10/2010
 * Descricao	:	Impressao dos Boletos Bancarios
 */
//@obs		Atualização 2023.08.01. Eurai Rapelli - ##117350 - Problemas impressao de Boelto                                      

User Function ImprimeBol()		                             
	
	Private oSayQtd	 	:= nil
	Private oSayTot		:= nil
	Private oFun		:= AdvplFun():New()
	Private oBol 		:= BoletosProtheus():New()
		
	Private cPrefDe		:= ""
	Private cPrefAte	:= ""		
	Private cTitDe		:= ""
	Private cTitAte		:= ""		
	Private cParcDe		:= ""
	Private cParcAte	:= ""
	Private cTipoDe		:= ""
	Private cTipoAte	:= ""
	Private cCliDe		:= ""
	Private cCliAte		:= ""
	Private cLojaDe		:= ""
	Private cLojaAte	:= ""    	
	Private cBordDe		:= ""
	Private cBordAte	:= ""    	
	Private cBanco		:= Space(Len(ZB1->ZB1_BANCO))
	Private cAgencia	:= Space(Len(ZB1->ZB1_AGENCI))
	Private cConta		:= Space(Len(ZB1->ZB1_CONTA))
	Private cSubConta	:= Space(Len(ZB1->ZB1_SUBCON))
	Private cCadastro	:= "Gerador de Boletos - Impressão" 	      
	Private cLoad 		:= "imprimebol_prb"	                                		
	//--------------------// Moisés - Jul/2021--------------------------
	Private aPastaLog	:= Space(200)		
	Private cEmailcop  	:= SPACE(100)//GetMV("GB_MAILOC",,SPACE(100))
			
	Private aParamBox	:= {}
	Private aRet		:= {}  
	
	Private nQtdTit		:= 0
	Private nTotal		:= 0
	
	Private lCanSave	:= .T.
	Private lUserSave 	:= .T.
	Private lCentered 	:= .T. 
	
	Private dDataDe		:= CtoD("")	
	Private dDataAte	:= CtoD("")
	Private dVencDe		:= CtoD("")	
	Private dVencAte	:= CtoD("")
	
	Private bVldParams	:= {|| VldParams() }    

	If !oBol:chkLicenca()
		Return	
	EndIf	
	
	// Verifica se existe Amarracao de Configuracao de Boletos para a Filial
	If ZB5->(dbSeek(xFilial("ZB5")))        
		cBanco		:= ZB5->ZB5_BANCO
		cAgencia	:= ZB5->ZB5_AGENCI
		cConta		:= ZB5->ZB5_CONTA
		cSubConta	:= ZB5->ZB5_SUBCON  
		MV_PAR01	:= cBanco
		MV_PAR02	:= cAgencia
		MV_PAR03	:= cConta	
		MV_PAR04	:= cSubConta
	EndIf
	
	// Apaga o arquivo temporario da parambox
	FErase("\profile\99_nosave_.prb")
		
	// Montagem dos Parametros
	aAdd(aParamBox, {1,"Banco",cBanco,"","","ZB1BOL","",30,.T.})	
	aAdd(aParamBox, {1,"Agencia",cAgencia,"","","","",40,.T.})
	aAdd(aParamBox, {1,"Conta",cConta,"","","","",50,.T.})
	aAdd(aParamBox, {1,"Sub Conta",cSubConta,"","","","",30,.T.})
	aAdd(aParamBox, {1,"Emissão De",dDataBase,"","","","",60,.T.})
	aAdd(aParamBox, {1,"Emissão Ate",dDataBase,"","","","",60,.T.})
	aAdd(aParamBox, {1,"Prefixo De",Space(Len(SE1->E1_PREFIXO)),"","","","",30,.F.})
	aAdd(aParamBox, {1,"Prefixo Ate",Replicate("z", Len(SE1->E1_PREFIXO)),"","","","",30,.F.})
	aAdd(aParamBox, {1,"Titulo De",Space(Len(SE1->E1_NUM)),"","","","",50,.F.})
	aAdd(aParamBox, {1,"Titulo Ate",Replicate("z", Len(SE1->E1_NUM)),"","","","",50,.F.})
	aAdd(aParamBox, {1,"Parcela De",Space(Len(SE1->E1_PARCELA)),"","","","",15,.F.})
	aAdd(aParamBox, {1,"Parcela Ate",Replicate("z", Len(SE1->E1_PARCELA)),"","","","",15,.F.})
	aAdd(aParamBox, {1,"Tipo De",Space(Len(SE1->E1_TIPO)),"","","","",30,.F.})
	aAdd(aParamBox, {1,"Tipo Ate",Replicate("z", Len(SE1->E1_TIPO)),"","","","",30,.F.})
	aAdd(aParamBox, {1,"Cliente De",Space(Len(SE1->E1_CLIENTE)),"","","SA1","",45,.F.})
	aAdd(aParamBox, {1,"Cliente Ate",Replicate("z", Len(SE1->E1_CLIENTE)),"","","SA1","",45,.F.})
	aAdd(aParamBox, {1,"Loja De",Space(Len(SE1->E1_LOJA)),"","","","",20,.F.})
	aAdd(aParamBox, {1,"Loja Ate",Replicate("z", Len(SE1->E1_LOJA)),"","","","",20,.F.})
	aAdd(aParamBox, {1,"Bordero De",Space(Len(SE1->E1_NUMBOR)),"","","","",50,.F.})
	aAdd(aParamBox, {1,"Bordero Ate",Replicate("z", Len(SE1->E1_NUMBOR)),"","","","",50,.F.})
	aAdd(aParamBox, {1,"Vencimento De",CtoD(""),"","","","",60,.F.})
	aAdd(aParamBox, {1,"Vencimento Ate",CtoD(""),"","","","",60,.F.})
//---------------------// Moisés - Jul/2021-----------------------------
	aAdd(aParamBox, {1,"Pasta Arq. Log",aPastaLog,"","","","",200,.F.})
	aAdd(aParamBox, {1,"E-mail p/ Cópia",cEmailcop,"","","","",100,.F.})
	
	// Leitura dos Parametros	
	while ParamBox(aParamBox, "Parâmetros", @aRet, bVldParams, , lCentered, , , , cLoad, lCanSave, lUserSave)	
		
		cBanco		:= MV_PAR01
		cAgencia	:= MV_PAR02
		cConta		:= MV_PAR03
		cSubConta	:= MV_PAR04
		dDataDe		:= MV_PAR05
		dDataAte	:= MV_PAR06
		cPrefDe		:= MV_PAR07
		cPrefAte	:= MV_PAR08
		cTitDe		:= MV_PAR09
		cTitAte		:= MV_PAR10
		cParcDe		:= MV_PAR11
		cParcAte	:= MV_PAR12
		cTipoDe		:= MV_PAR13
		cTipoAte	:= MV_PAR14
		cCliDe		:= MV_PAR15
		cCliAte		:= MV_PAR16
		cLojaDe		:= MV_PAR17
		cLojaAte	:= MV_PAR18		 
		cBordDe		:= MV_PAR19
		cBordAte	:= MV_PAR20
		dVencDe		:= MV_PAR21
		dVencAte	:= MV_PAR22		
//-------------------------// Moisés - Jul/2021--------------------------------------		
		aPastaLog	:= iif(right(alltrim(MV_PAR23),1)=="\",alltrim(MV_PAR23),alltrim(MV_PAR23)+"\")
		cEmailcop	:= alltrim(MV_PAR24)
		
		// Define a Configuracao do Objeto de Boletos
		oBol := BoletosProtheus():New()
		oBol:setConfiguracao(cBanco, cAgencia, cConta, cSubConta)		
		
		// Exibe Browse para Selecao e Impressao dos Titulos		
		BrowseTitulos()
							 	
	endDo
		
Return

/**
 * Funcao		:	VldParams
 * Autor		:	Victor Hugo
 * Data			:	24/10/10
 * Descricao	:	Validacao dos Parametros
 */                                         
Static Function VldParams()
	
	Local lOk 		:= .T.
	                            
	Local cProblema	:= ""
	Local cSolucao	:= ""
	Local cBanco    := MV_PAR01
	Local cAgencia	:= MV_PAR02
	Local cConta	:= MV_PAR03
	Local cSubConta	:= MV_PAR04		
	
	Begin Sequence
		
			ZB1->(dbSetOrder(1))		
			If !ZB1->(dbSeek(xFilial("ZB1")+cBanco+cAgencia+cConta+cSubConta))
				lOk 	  := .F.                    
				cProblema := "Configuração de Boletos não encontrada"
				cSolucao  := "Informe uma Configuração que exista no Cadastro"
				Break			
			EndIf
			
	End Sequence
	
	If !Empty(cProblema)
		oFun:ShowHelp(cCadastro, cProblema, cSolucao)
	EndIf
		
Return lOk 

/**
 * Funcao		:	BrowseTitulos
 * Autor		:	Victor Hugo
 * Data			:	24/10/10
 * Descricao	:	Exibe Browse para Selecao e Impressao dos Titulos
 */                                         
Static Function BrowseTitulos()
	
	Local oDlg
	Local oBrowse
	Local oOk  		:= LoadBitmap(GetResources(), "LBOK")
	Local oNo   	:= LoadBitmap(GetResources(), "LBNO")
	
	Local aTitulos	:= {}
	
	Local bGeraPdf	:= {||}
	Local bEmail	:= {||}
		
	// Coleta os Titulos Parametrizados	
	MsgRun("Selecionando Títulos ...", "Aguarde", {|| aTitulos := GetTitulos()})				
	
	// Define Bloco para Geração dos Boletos em PDF
	bGeraPdf := {|| geraBoletos(aTitulos)}
	
	// Define Bloco para Envio dos Boletos por E-mail
	bEmail := {|| MsgRun("Enviando e-mail(s) ...", "Aguarde", {|| geraBoletos(aTitulos, .T.)}) }
	
	// Criacao do Dialogo
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 001,001 TO 400,700 PIXEL OF oMainWnd				
		
		@ 015,005 BROWSE oBrowse SIZE 340,160 PIXEL OF oDlg
		
		oBrowse:SetArray(aTitulos)
		oBrowse:cToolTip := "Duplo Click para Selecionar os Títulos"                             				
		If Len(aTitulos) > 0
			oBrowse:blDblClick:= {|| aTitulos[oBrowse:nAt,POS_MARK] := !aTitulos[oBrowse:nAt,POS_MARK], atuSel(aTitulos), oBrowse:Refresh(), oDlg:Refresh()}                                                                                          
		EndIf	
		
		ADD COLUMN TO oBrowse HEADER "" BITMAP DATA {|| If(aTitulos[oBrowse:nAt,POS_MARK], oOk, oNo) } ALIGN LEFT SIZE 12 PIXELS				
		ADD COLUMN TO oBrowse HEADER "Prefixo" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_PREFIXO] } ALIGN LEFT  SIZE 22  PIXELS
		ADD COLUMN TO oBrowse HEADER "Numero" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_NUMERO] }  ALIGN LEFT  SIZE 42  PIXELS
		ADD COLUMN TO oBrowse HEADER "Parc."	OEM DATA {|| aTitulos[oBrowse:nAt,POS_PARCELA] } ALIGN LEFT  SIZE 15  PIXELS
		ADD COLUMN TO oBrowse HEADER "Tipo"	 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_TIPO] } 	 ALIGN LEFT  SIZE 20  PIXELS
		ADD COLUMN TO oBrowse HEADER "Emissao" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_EMISSAO] } ALIGN LEFT  SIZE 45  PIXELS
		ADD COLUMN TO oBrowse HEADER "Cliente" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_CLIENTE] } ALIGN LEFT  SIZE 35  PIXELS								
		ADD COLUMN TO oBrowse HEADER "Loja" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_LOJA] } 	 ALIGN LEFT  SIZE 15  PIXELS
		ADD COLUMN TO oBrowse HEADER "Nome" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_NOMECLI] } ALIGN LEFT  SIZE 80  PIXELS
		ADD COLUMN TO oBrowse HEADER "E-mail" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_EMAIL] }   ALIGN LEFT  SIZE 60  PIXELS								
		ADD COLUMN TO oBrowse HEADER "Valor" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_VALOR] } 	 ALIGN RIGHT SIZE 60  PIXELS
		ADD COLUMN TO oBrowse HEADER "Vencimento" OEM DATA {|| aTitulos[oBrowse:nAt,POS_VENCTO] } ALIGN LEFT  SIZE 45  PIXELS								
		ADD COLUMN TO oBrowse HEADER "Banco" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_BANCO] } 	 ALIGN LEFT  SIZE 30  PIXELS
		ADD COLUMN TO oBrowse HEADER "Agencia" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_AGENCIA] } ALIGN LEFT  SIZE 30  PIXELS
		ADD COLUMN TO oBrowse HEADER "Conta" 	OEM DATA {|| aTitulos[oBrowse:nAt,POS_CONTA] }   ALIGN LEFT  SIZE 40  PIXELS
		ADD COLUMN TO oBrowse HEADER "Nosso Num." OEM DATA {|| aTitulos[oBrowse:nAt,POS_NOSSONUM] } ALIGN LEFT  SIZE 60  PIXELS
		ADD COLUMN TO oBrowse HEADER "Dv N. Num." OEM DATA {|| aTitulos[oBrowse:nAt,POS_DVNN] } ALIGN LEFT  SIZE 15  PIXELS
		ADD COLUMN TO oBrowse HEADER "Bordero" 	  OEM DATA {|| aTitulos[oBrowse:nAt,POS_NUMBOR] } ALIGN LEFT  SIZE 60  PIXELS
		
		@ 182,006 BUTTON "Marca Todos" SIZE 35,12 ACTION {|| MarcaTodos(@oBrowse, @aTitulos) } PIXEL OF oDlg
		
		@ 185,060 SAY "Titulo(s) selecionado(s): " SIZE 60,09 PIXEL OF oDlg
		@ 185,125 SAY oSayQtd VAR nQtdTit SIZE 30,09 PIXEL OF oDlg
		@ 185,160 SAY "Saldo Total: " SIZE 50,09 PIXEL OF oDlg
		@ 185,185 SAY oSayTot VAR nTotal PICTURE PesqPict("SE1", "E1_SALDO") SIZE 60,09 PIXEL OF oDlg
		
		@ 182,245 BUTTON "E-mail" SIZE 30,12 ACTION {|| oDlg:End(), Eval(bEmail) } PIXEL OF oDlg				                  	                                                                                  
    	@ 182,280 BUTTON "Gerar PDF" SIZE 30,12 ACTION {|| oDlg:End(), Eval(bGeraPDF) } PIXEL OF oDlg
    	@ 182,315 BUTTON "Cancelar" SIZE 30,12 ACTION {|| oDlg:End() } PIXEL OF oDlg    	
		
	ACTIVATE MSDIALOG oDlg CENTERED
	
Return

/**
 * Funcao		:	MarcaTodos
 * Autor		:	Victor Hugo
 * Data			:	24/10/10
 * Descricao	:	Marca/Desmarca todos os Itens do Browse
 */
Static Function MarcaTodos(oBrowse, aTitulos)
	
	Local nI 		:= 0
	Local nMarks	:= 0
	
	For nI := 1 to Len(aTitulos)
		If aTitulos[nI,POS_MARK]
			nMarks++			
		EndIf
	Next nI
	
	For nI := 1 to Len(aTitulos)
		aTitulos[nI,POS_MARK] := (nMarks < Len(aTitulos))	
	Next nI	                                           
	
	atuSel(aTitulos)
	
	oBrowse:Refresh()
	
Return

/**
 * Funcao		:	GetTitulos
 * Autor		:	Victor Hugo
 * Data			:	24/10/10
 * Descricao	:	Retorna Array com os Titulos Parametrizados
 */                                         
Static Function GetTitulos()
	
	Local cAlias 	:= ""
	Local cQuery	:= ""
	Local cPrefixo	:= ""
	Local cNumero	:= ""
	Local cParcela	:= ""
	Local cTipo		:= ""
	Local cEmail	:= ""
	Local aTitulos	:= {}

	//---------------------------// Moisés - Jul/2021
	Local cTppgctr	:= 	""
	Local cTpdoc 	:= 	""
	Local cFlcod	:=	xFilial("SE1")
		
	cQuery += " SELECT DISTINCT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_EMISSAO, E1_CLIENTE, E1_LOJA, E1_VENCTO, E1_VALOR, " + CRLF
	cQuery += "		   E1_PORTADO, E1_AGEDEP, E1_CONTA, E1_NUMBCO, E1_ZZDVNN, E1_NUMBOR, E1_SALDO, A1_NOME, A1_EMAIL, "	+ CRLF
	cQuery += "		   CN9_ZZFPAG, C5_ZZFPAG, E1_PEDIDO, E1_ORIGEM "													+ CRLF	// Moisés Gomes	
	cQuery += " FROM "+RetSqlName("SE1")+" SE1 "+ CRLF
	cQuery += " 	INNER JOIN "+RetSqlName("SA1")+" SA1 ON A1_FILIAL = '"+xFilial("SA1")+"' AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA AND SA1.D_E_L_E_T_ = ' ' "  + CRLF
	cQuery += " 	LEFT JOIN "+RetSqlName("CN9")+" CN9 ON CN9_FILIAL+CN9_CLIENT+CN9_LOJACL = E1_FILIAL+E1_CLIENTE+E1_LOJA  AND CN9.D_E_L_E_T_ = ' ' AND CN9_DTFIM >= '"+DtoS(Date()) +"'  " +CRLF
	cQuery += "		LEFT JOIN "+RetSqlName("SC5")+" SC5 ON C5_FILIAL+C5_NUM+C5_CLIENTE+C5_LOJACLI = E1_FILIAL+E1_PEDIDO+E1_CLIENTE+E1_LOJA  AND SC5.D_E_L_E_T_ = ' ' " + CRLF

	cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"' AND "+ CRLF
	cQuery += "		  E1_PREFIXO BETWEEN '"+cPrefDe+"' AND '"+cPrefAte+"' AND " + CRLF
	cQuery += "		  E1_NUM BETWEEN '"+cTitDe+"' AND '"+cTitAte+"' AND "+ CRLF
	cQuery += "		  E1_PARCELA BETWEEN '"+cParcDe+"' AND '"+cParcAte+"' AND " + CRLF
	cQuery += "		  E1_TIPO BETWEEN '"+cTipoDe+"' AND '"+cTipoAte+"' AND "+ CRLF
	cQuery += "		  E1_EMISSAO BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' AND " + CRLF
	if !Empty(dVencDe) .and. !Empty(dVencAte)
		cQuery += "	  E1_VENCTO BETWEEN '"+DtoS(dVencDe)+"' AND '"+DtoS(dVencAte)+"' AND " + CRLF
	endIf	
	cQuery += "		  E1_CLIENTE BETWEEN '"+cCliDe+"' AND '"+cCliAte+"' AND "	+ CRLF
	cQuery += "		  E1_LOJA BETWEEN '"+cLojaDe+"' AND '"+cLojaAte+"' AND "+ CRLF
	cQuery += "		  E1_NUMBOR BETWEEN '"+cBordDe+"' AND '"+cBordAte+"' AND " + CRLF
	cQuery += "		  ((E1_PORTADO = ' ' AND E1_AGEDEP = ' ' AND E1_CONTA = ' ' ) OR " + CRLF
	cQuery += "		   (E1_PORTADO = '"+cBanco+"' AND E1_AGEDEP = '"+cAgencia+"' AND E1_CONTA = '"+cConta+"' )) AND SE1.D_E_L_E_T_ = ' ' " + CRLF
	// cQuery += " ORDER BY E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_EMISSAO, E1_CLIENTE, E1_LOJA "	+ CRLF
	cQuery += " ORDER BY E1_NUM, E1_PREFIXO, E1_PARCELA, E1_TIPO, E1_EMISSAO, E1_CLIENTE, E1_LOJA "	+ CRLF
//------------------------------------Fim inclusao // Moisés - Jul/2021	
	cAlias := oFun:ProcQuery(cQuery)
	//Salvar o Filtro Utilizado - // Moisés - Jul/2021
	MEMOWRITE("\Boletos_Querys\Filtro_boleto_fl_"+REPLACE(cUserName,".","")+"_"+cFlcod+"_"+DTOS(dDatabase)+"_"+substr(time(),1,2)+substr(time(),4,2)+".sql",cQuery)

	While !(cAlias)->(Eof())
		
		cPrefixo := (cAlias)->E1_PREFIXO		
		cNumero  := (cAlias)->E1_NUM
		cParcela := (cAlias)->E1_PARCELA
		cTipo 	 := (cAlias)->E1_TIPO	
		cEmail	 := oBol:getEmail(cPrefixo, cNumero, cParcela, cTipo)	
//----------------------------------// Moisés - Jul/2021--------------------------------------			
		IF !EMPTY((cAlias)->CN9_ZZFPAG)
		
			cTpdoc 	 := IF(!EMPTY((cAlias)->CN9_ZZFPAG),POSICIONE('SX5',1,XFILIAL('SX5')+'24'+(cAlias)->CN9_ZZFPAG,'X5DESCRI()'),(cAlias)->CN9_ZZFPAG)  			// 20 	// Moisés Tipo Pagto Contrato	
			cTppgctr := (cAlias)->CN9_ZZFPAG 	// Moisés Tipo Pagto Contrato
		
		ELSEIF !EMPTY((cAlias)->C5_ZZFPAG)				
			
			cTpdoc 	 := IF(!EMPTY((cAlias)->C5_ZZFPAG),POSICIONE('SX5',1,XFILIAL('SX5')+'24'+(cAlias)->C5_ZZFPAG,'X5DESCRI()'),(cAlias)->C5_ZZFPAG)  			// 20 	// Moisés Tipo Pagto Contrato	
			cTppgctr := (cAlias)->C5_ZZFPAG 	// Moisés Tipo Pagto Contrato

		ENDIF
//--------------------Fim inclusão // Moisés - Jul/2021----------------------
				
		If !oBol:VldImpressao(cPrefixo, cNumero, cParcela, cTipo) 
			(cAlias)->(dbSkip())
			Loop
		EndIf
						
		aAdd(aTitulos, Array(TOTAL_POS))
		
		aTail(aTitulos)[POS_MARK] 		:= .T.
		aTail(aTitulos)[POS_PREFIXO] 	:= (cAlias)->E1_PREFIXO
		aTail(aTitulos)[POS_NUMERO] 	:= (cAlias)->E1_NUM
		aTail(aTitulos)[POS_PARCELA] 	:= (cAlias)->E1_PARCELA
		aTail(aTitulos)[POS_TIPO] 		:= (cAlias)->E1_TIPO
		aTail(aTitulos)[POS_EMISSAO] 	:= DtoC(StoD((cAlias)->E1_EMISSAO))
		aTail(aTitulos)[POS_VENCTO] 	:= DtoC(StoD((cAlias)->E1_VENCTO))
		aTail(aTitulos)[POS_CLIENTE] 	:= (cAlias)->E1_CLIENTE
		aTail(aTitulos)[POS_LOJA] 		:= (cAlias)->E1_LOJA
		aTail(aTitulos)[POS_NOMECLI]	:= AllTrim((cAlias)->A1_NOME)
		aTail(aTitulos)[POS_EMAIL]		:= cEmail
		aTail(aTitulos)[POS_VALOR] 		:= Transform((cAlias)->E1_VALOR, PesqPict("SE1","E1_VALOR")) 
		aTail(aTitulos)[POS_BANCO]		:= (cAlias)->E1_PORTADO
		aTail(aTitulos)[POS_AGENCIA]	:= (cAlias)->E1_AGEDEP
		aTail(aTitulos)[POS_CONTA]		:= (cAlias)->E1_CONTA
		aTail(aTitulos)[POS_NOSSONUM]	:= (cAlias)->E1_NUMBCO
		aTail(aTitulos)[POS_DVNN]		:= (cAlias)->E1_ZZDVNN
		aTail(aTitulos)[POS_NUMBOR]		:= (cAlias)->E1_NUMBOR
		aTail(aTitulos)[POS_SALDO]		:= (cAlias)->E1_SALDO
		//---------------------------------------------// Moisés - Jul/2021-----------------------------------		
		aTail(aTitulos)[POS_TPPGCTR]	:= cTppgctr																// 20	// Doc Contrato
		aTail(aTitulos)[POS_TPDOC]		:= cTpdoc																// 21	// Moisés Tipo Doc 
		aTail(aTitulos)[POS_PDFOK]		:= "NAO"	//22														// 22	// Moisés PDF Gerado 22
		aTail(aTitulos)[POS_NFSOK]		:= "NAO"	//29														// 29	// Moisés NFS Gerado
		aTail(aTitulos)[POS_ENVOK]		:= "NAO"	//23														// 23	// Moisés Anexos Enviados ?
		aTail(aTitulos)[POS_BOLNOME]	:= space(200)															// 24	// Moisés Nome do arquivo PDF Gerado
		aTail(aTitulos)[POS_NFSNOME]	:= space(200)															// 25	// Moisés Nome do arquivo NFS Gerado		
		aTail(aTitulos)[POS_DATA]		:= ddatabase															// 26									// 24	// Moisés Data		
		aTail(aTitulos)[POS_HORA]		:= time()																// 27									// 25	// Moisés Hora						
		aTail(aTitulos)[POS_ID]			:= 	AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim((cAlias)->E1_PREFIXO)	+;	// 28	// ID (Prefixo+Num+par+tipo)
											AllTrim((cAlias)->E1_NUM)+AllTrim((cAlias)->E1_PARCELA)			+;
											AllTrim((cAlias)->E1_TIPO)
//-----------------------------------------Fim INclusão // Moisés - Jul/2021----------------------
						
		(cAlias)->(dbSkip())	               
	EndDo
	
	(cAlias)->(dbCloseArea())
	
	atuSel(aTitulos)
					
Return aTitulos

/**
 * Geração dos Boletos
 */                                         
static function geraBoletos(aTitulos, lEmail)
	
	local nI 		:= 0
	local cDir		:= ""
	local aPdfs		:= {}                                  
	local aBoletos  := {}
	Local lImpNFSE  := GetMV("GB_IMPNFSE",,.F.)  // EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
	Local cFilNFSE  := GetMV("GB_FILNFSE",,"")	// EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
	Local cFilGPS   := GetMV("GB_FILGPS",,"")	// EOB - Logithink - 05/10/2020 - tratamento para impressão de GPS (INSS)
	Local cFilDrfIR := GetMV("GB_FDRFIR",,"")	// EOB - Logithink - 05/10/2020 - tratamento para impressão da Darf - IR
	Local cFilDrfPCC := GetMV("GB_FDRFPCC",,"")	  // EOB - Logithink - 05/10/2020 - tratamento para impressão da Darf - PCC
	Local cMsgConf  := "boleto(s)"
	Default lEail  := .F.
	
	Private	aLogbol	:= {}	// Moisés - Jul/2021----------------------
	
	// EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
	If lImpNFSE .AND. ALLTRIM(cFilAnt) $ cFilNFSE
		cMsgConf += "/NFS-e"
	EndIf
	// EOB - Logithink - 05/10/2020 - tratamento para impressão de GPS (INSS)
	If ALLTRIM(cFilAnt) $ cFilGPS
		cMsgConf += "/GPS"
	EndIf
	// EOB - Logithink - 05/10/2020 - tratamento para impressão de Darf IR
	If ALLTRIM(cFilAnt) $ cFilDrfIR
		cMsgConf += "/Darf-IR"
	EndIf
	// EOB - Logithink - 05/10/2020 - tratamento para impressão de Darf PCC
	If ALLTRIM(cFilAnt) $ cFilDrfPCC
		cMsgConf += "/Darf-PCC"
	EndIf

	If lEmail .and. !MsgBox("Confirma envio de e-mail do(s) " + cMsgConf + " ref. aos título(s) selecionados(s)?", "Atenção", "YESNO")
		return
	endIf 
	
	aLogbol	:=	aTitulos	// Moisés - Jul/2021----------------------												   
	
	for nI := 1 to Len(aTitulos)		
		if aTitulos[nI,POS_MARK]			
			aAdd(aBoletos, {aTitulos[nI,POS_PREFIXO],;
							aTitulos[nI,POS_NUMERO]	,;							
							aTitulos[nI,POS_PARCELA],;
							aTitulos[nI,POS_TIPO] })					
		endIf			
	next nI
	
	if (Len(aBoletos) == 0)
		oFun:ShowHelp(cCadastro, "Nenhum Título selecionado", "Selecione ao menos um Título para Impressão")
		return
	endIf	
		
	oBol:setTitulos(aBoletos)
	
	if lEmail
		oBol:enviaEmail()
		u_PLANLOG(aLogbol)		// Moisés - Jul/2021----------------------																
	else
		cDir := oBol:getDirPdf()
		if !Empty(cDir)
			aPdfs := oBol:geraPdf(cDir)
			if (Len(aPdfs) > 0)
				MsgBox("Arquivos PDF gerados com sucesso em "+AllTrim(cDir), "Aviso", "INFO") 
			else
				oFun:ShowHelp(cCadastro, "Nenhum PDF foi gerado", "Contate o administrador do sistema")
			endIf
		endIf	
	endIf		
		
Return


/**
 * Atualiza a Quantidade e o Saldo de Titulos selecionados
 */
static function atuSel(aTitulos)
	
	local nI := 0
	
	nQtdTit := 0
	nTotal  := 0
	
	For nI := 1 to Len(aTitulos)
		if aTitulos[nI,POS_MARK]
			nQtdTit++
			nTotal += aTitulos[nI,POS_SALDO]
		endIf
	Next nI	
	
	if (Type("oSayQtd") == "O")
		oSayQtd:refresh()
	endIf
	
	if (Type("oSayTot") == "O")	
		oSayTot:refresh()
	endIf	
	
return
