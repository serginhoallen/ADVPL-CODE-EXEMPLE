#INCLUDE "Protheus.ch"
#INClUDE "topconn.ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "Fileio.ch"
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: GerBorCP.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight							##
// Data......: 03/04/2020                                                           ##
// Objetivo..: Cria uma tela para marcar as faturas do Contas a Pagar				##
// 			   que vão gerar um bordero e um arquivo de remessa	para				##
//			   enviar ao Itau.														##
//			   Ordem: TELACNTP > ArqCntPag											##
//																					##
// ###################################################################################
User Function TelaCntP()

	Local oGet1        := Nil	    // Objeto do Get1				
	Local dGet1        := Date()		// Data inicial
	Local oGet2        := Nil	    // Objeto do Get2
	Local dGet2        := Date()		// Data Final

	Private cDataIni   := ""			// Recebe a data inicial digitada
	Private cDataFin   := ""  		// Recebe a data final digitada
	Private aCampos    := {}			// Capos da tabela virtual
	Private aCpoBro    := {}			// Campos exibidos
	Private aFaturas   := {}			// Faturas marcadas
	Private cArqTrb	   := ""			// Arquivo de trabalho da tabela virtual
	Private cQuery     := ""			// Busca SQL
	Private lInverte				// Inverte a marcacao
	Private cMark 	   := GetMark()  // Marcacao

    //Private cFilLogada := Substr(cNumEmp,03,06)

	Static oDlg	:= Nil				// Objeto da tela de datas
	
	DEFINE MSDIALOG oDlg TITLE "Criar Borderô - Contas a Pagar" FROM 000, 000  TO 150, 225 COLORS 0, 16777215 PIXEL 			// Cria a tela e subtitulo 	
  	@ 010, 002 SAY   oMsg  PROMPT "Selecione o Período do Vencimento Real Desejado" SIZE 150, 020 OF oDlg COLORS 0, 16777215 PIXEL // Cria subtítulo
    @ 025, 005 MSGET oGet1 VAR dGet1 SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL												// Recebe a data inicial
    @ 025, 057 MSGET oGet2 VAR dGet2 SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL 											// Recebe a data Final
    @ 050, 030 BUTTON oButton1 PROMPT "Buscar" SIZE 050, 015 OF oDlg ACTION (lOk := .T. , oDlg:End()) PIXEL 					// Botão de pesquisa
    ACTIVATE MSDIALOG oDlg CENTERED 																							// Chama o objeto ativando a tela
  
    cDataIni := DTOS(dGet1) // Converte a data
	cDataFin := DTOS(dGet2) // Converte a data

	If (Select("T_TST") <> 0) // Esvazia o Alias utilizado para a busca.
		dbSelectArea("T_TST")
		T_TST->(dbCloseArea())
	Endif
	
	AAdd(aCampos,{"OK"     ,"C",002,0}) // Este campo será usado para marcar/desmarcar
	AAdd(aCampos,{"PREFIXO","C",003,0}) // Cria os campos da Rotina Contas a Pagar 
	AAdd(aCampos,{"TIPO"   ,"C",003,0})
	AAdd(aCampos,{"NUM"	   ,"C",009,0})
	AAdd(aCampos,{"PARCELA","C",002,0})
	AAdd(aCampos,{"FORNECE","C",006,0})
	AAdd(aCampos,{"NOMFOR" ,"C",020,0})
	AAdd(aCampos,{"EMISSAO","D",008,0})
	AAdd(aCampos,{"VENCTO" ,"D",008,0})
	AAdd(aCampos,{"VENCREA","D",008,0})
	AAdd(aCampos,{"VALOR"  ,"N",016,2})
	AAdd(aCampos,{"NATUREZ","C",010,0})
	AAdd(aCampos,{"PORTADO","C",003,0})
	AAdd(aCampos,{"LOJA"   ,"C",002,0})
	AAdd(aCampos,{"IRRF"   ,"N",014,2})
	AAdd(aCampos,{"BAIXA"  ,"D",008,0})
	AAdd(aCampos,{"HIST"   ,"C",040,0})
	AAdd(aCampos,{"SALDO"  ,"N",016,2})
	AAdd(aCampos,{"VALJUR" ,"N",014,2})
	AAdd(aCampos,{"PORCJUR","N",005,2})
	AAdd(aCampos,{"MOEDA"  ,"N",002,0})
	AAdd(aCampos,{"NUMBOR" ,"C",006,0})
	AAdd(aCampos,{"CODRET" ,"C",004,0})
	AAdd(aCampos,{"MODSPB" ,"C",001,0})
	AAdd(aCampos,{"TEMDOCS","C",001,0})
	AAdd(aCampos,{"ITEMCTB","C",009,0})
	AAdd(aCampos,{"CONTAD" ,"C",020,0})
	AAdd(aCampos,{"IDCNAB" ,"C",010,0})
	AAdd(aCampos,{"PREVMOD","C",002,0})
	
	If (Select("TST") <> 0) // Esvazia o Alias utilizado para a busca.
		dbSelectArea("TST")
		TST->(dbCloseArea())
	Endif
	cArqTrb   := CriaTrab(aCampos,.T.)
	dbUseArea(.T.,,cArqTrb,"TST") // Cria a "tabela" TST para colocar os dados da Query
	
	cQuery := "SELECT E2_PREFIXO, E2_TIPO  , E2_NUM    , E2_PARCELA, E2_FORNECE, E2_NOMFOR ,"
	cQuery += "       E2_EMISSAO, E2_VENCTO, E2_VENCREA, E2_VALOR  , E2_NATUREZ, E2_PORTADO,"
	cQuery += "       E2_LOJA   , E2_IRRF  , E2_BAIXA  , E2_HIST   , E2_SALDO  , E2_VALJUR ,"
	cQuery += "       E2_PORCJUR, E2_MOEDA , E2_NUMBOR , E2_CODRET , E2_MODSPB , E2_TEMDOCS,"
	cQuery += "       E2_ITEMCTB, E2_CONTAD, E2_IDCNAB , E2_FILIAL , E2_FILORIG"
	cQuery += "  FROM " + RetSqlName("SE2") 
	//cQuery += " WHERE E2_FILORIG  = '" + Alltrim(cFilLogada) + "'"
	cQuery += "   WHERE D_E_L_E_T_ <>'*' "
	cQuery += "   AND E2_NUMBOR   = ''"
	cQuery += "   AND E2_SALDO    > 0 "
	cQuery += "   AND E2_VENCREA BETWEEN '" + cDataIni + "'"
	cQuery += "   AND '" + cDataFin + "'"
    cQuery += "   AND E2_FILIAL   = '" + xFilial("SE2") +"'"

	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_TST", .T., .T. ) // Busca os dados desejados da tela
	
	T_TST->(DbGotop())

	WHILE T_TST->(!Eof())  // Popular tabela temporaria
		RecLock("TST",.t.) // "Grava" dados na tabela temporária
			TST->OK    	 := "  "
			TST->PREFIXO := ALLTRIM(T_TST->E2_PREFIXO)
			TST->TIPO 	 := ALLTRIM(T_TST->E2_TIPO)
			TST->NUM 	 := ALLTRIM(T_TST->E2_NUM)
			TST->PARCELA := ALLTRIM(T_TST->E2_PARCELA)
			TST->FORNECE := ALLTRIM(T_TST->E2_FORNECE)
			TST->NOMFOR  := ALLTRIM(T_TST->E2_NOMFOR)
			TST->EMISSAO := STOD(ALLTRIM(T_TST->E2_EMISSAO))
			TST->VENCTO  := STOD(ALLTRIM(T_TST->E2_VENCTO))
			TST->VENCREA := STOD(ALLTRIM(T_TST->E2_VENCREA))
			TST->VALOR 	 := (T_TST->E2_VALOR)
			TST->NATUREZ := ALLTRIM(T_TST->E2_NATUREZ)
			TST->PORTADO := ALLTRIM(T_TST->E2_PORTADO)
			TST->LOJA 	 := ALLTRIM(T_TST->E2_LOJA)
			TST->IRRF 	 := (T_TST->E2_IRRF)
			TST->BAIXA 	 := STOD(ALLTRIM(T_TST->E2_BAIXA))
			TST->HIST	 := ALLTRIM(T_TST->E2_HIST)
			TST->SALDO 	 := (T_TST->E2_SALDO)
			TST->VALJUR  := (T_TST->E2_VALJUR)
			TST->PORCJUR := (T_TST->E2_PORCJUR)
			TST->MOEDA   := (T_TST->E2_MOEDA)
			TST->NUMBOR  := ALLTRIM(T_TST->E2_NUMBOR)
			TST->CODRET  := ALLTRIM(T_TST->E2_CODRET)
			TST->MODSPB  := ALLTRIM(T_TST->E2_MODSPB)
			TST->TEMDOCS := ALLTRIM(T_TST->E2_TEMDOCS)
			TST->ITEMCTB := ALLTRIM(T_TST->E2_ITEMCTB)
			TST->CONTAD  := ALLTRIM(T_TST->E2_CONTAD)
			TST->IDCNAB  := ALLTRIM(T_TST->E2_IDCNAB)
			TST->PREVMOD := ALLTRIM(PIX_Previamodelo())
		MsUnLock()
		T_TST->( dbSkip() )
	ENDDO
	
	DEFINE MSDIALOG oDlg TITLE "Marque as Faturas para Gerar o Borderô" From 0,0 To 560,900 PIXEL // Cria a tela
	
	aCpoBro	:= {{ "OK"      ,, "Mark"        ,"@!"},; // Cria as colunas da tela
				{ "NUM"     ,, "No. Titulo"  ,"@!"},; // Campo da tabela virtual/Nome do campo na tela/SX3
				{ "NOMFOR"  ,, "Nome Fornc." ,"@!"},; // Ordem das colunas por linha
				{ "VENCREA" ,, "Venc. Real"  ,""  },;
				{ "VALOR"   ,, "Valor"       ,"@E 9,999,999,999,999.99"},;
				{ "SALDO"   ,, "Saldo"       ,"@E 9,999,999,999,999.99"},;
				{ "PREVMOD" ,, "Prev. Modelo","@!"},;
				{ "PREFIXO" ,, "Prefixo"     ,"@!"},; 
				{ "TIPO"    ,, "Tipo"        ,"@!"},;				
				{ "PARCELA" ,, "Parcela"     ,"@!"},;
				{ "FORNECE" ,, "Cod. Fornec" ,"@!"},;				
				{ "EMISSAO" ,, "Emissao"     ,""  },;
				{ "VENCTO"  ,, "Vencimento"  ,""  },;				
				{ "NATUREZ" ,, "Natureza"    ,"@!"},;
				{ "PORTADO" ,, "Portador"    ,"@!"},;
				{ "LOJA"    ,, "Loja"        ,"@!"},;
				{ "IRRF"    ,, "IRRF"        ,"@E 99,999,999,999.99"},;
				{ "BAIXA"   ,, "Baixa"       ,""  },;
				{ "HIST"    ,, "Historico"   ,"@!"},;
				{ "VALJUR"  ,, "Val. Jur."   ,"@E 99,999,999,999.99"},;
				{ "PORCJUR" ,, "Por. Jur."   ,"@E 99.99"},;
				{ "MOEDA"   ,, "Moeda"       ,"@!"},;
				{ "NUMBOR"  ,, "Bordero"     ,"@!"},;
				{ "CODRET"  ,, "Cod. Retorno","9999"},;
				{ "MODSPB"  ,, "Mod. Pagto"  ,"@!"},;
				{ "TEMDOCS" ,, "Possui Doc." ,"@!"},;
				{ "ITEMCTB"	,, "Item Conabil","@!"},;
				{ "CONTAD"	,, "Cta Contabil","@!"},;
				{ "IDCNAB"	,, "ID CNAB"	 ,"@!"}}

	oMark := MsSelect():New("TST","OK","",aCpoBro,@lInverte,@cMark,{35,1,280,450},,,,,) // Cria a MsSelect
	oMark:bMark := {| | Disp()} 

	TST->(DbGotop())
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| Marcados(),oDlg:End()},{|| Sair()}) // Exibe a Dialog
Return

Static Function Marcados()

	DbSelectArea("TST")
	TST->(DbGotop())	
    
	aFaturas := {} 	// Limpa o Array
	While TST->(!EoF()) // Busca os titulos marcados
		If TST->OK == cMark
			AAdd(aFaturas,{AllTrim(TST->PREFIXO),; // 01
			               AllTrim(TST->NUM)    ,; // 02
						   AllTrim(TST->PARCELA),; // 03
						   AllTrim(TST->TIPO)   ,; // 04
						   AllTrim(TST->NUMBOR) ,; // 05
						   AllTrim(TST->IDCNAB) ,; // 06
						   ""                   ,; // 07
						   ALLTRIM(TST->LOJA)   ,; // 08
						   ALLTRIM(TST->FORNECE)}) // 09
		EndIf
		TST->(dbskip())
	EndDo

	If len(aFaturas) > 0 // valida se foi marcado alguma fatura
		GerBorCP() // Gera o bordero
		T_TST->(dbCloseArea())
		TST->(dbCloseArea())
	Else
		MsgInfo("Sem Faturas Marcadas.")
		ConOut ("== Sem Faturas Marcadas ==")
	EndIf
	
Return 

Static Function Disp() // Marca a linha do título a gerar o bordero

	RecLock("TST",.F.)
	Do Case
		Case Marked("OK")
			TST->OK := cMark
	EndCase
	MSUNLOCK()
	oMark:oBrowse:Refresh()
Return()

// Passa a informacao para gerar uma previa do modelo do bordero
Static Function Previamodelo() 

	Local cSQuery     := ''
	Local cCodBarr    := ''
	Local cBcoFornece := ''
	Local cModelo     := ''

    If Select("T_FAT") > 0
       T_FAT->( dbCloseArea() )
    EndIf
			
    cSQuery := "SELECT * "
    cSQuery += "  FROM " + RetSqlName("SE2") + " E2 "
    cSQuery += " INNER JOIN " + RetSqlName("SA2") + " A2 ON E2.E2_FORNECE = A2.A2_COD "
    cSQuery += " WHERE E2.E2_PREFIXO = '" + Alltrim(T_TST->E2_PREFIXO) + "'"
    cSQuery += "   AND E2.E2_NUM     = '" + Alltrim(T_TST->E2_NUM)     + "'"
    cSQuery += "   AND E2.E2_PARCELA = '" + Alltrim(T_TST->E2_PARCELA) + "'"
    cSQuery += "   AND E2.E2_TIPO    = '" + Alltrim(T_TST->E2_TIPO)    + "'"
    cSQuery += "   AND E2.E2_FORNECE = '" + Alltrim(T_TST->E2_FORNECE) + "'"
    cSQuery += "   AND E2.E2_LOJA    = '" + Alltrim(T_TST->E2_LOJA)    + "'"
    cSQuery += "   AND E2.D_E_L_E_T_<>'*'"
    cSQuery += "   AND A2.D_E_L_E_T_<>'*'"

    cSql := ChangeQuery( csQuery )
    dbUseArea( .T., "TOPCONN", TcGenQry(,,csQuery), "T_FAT", .T., .T. )

  	cCodBarr    := AllTrim(T_FAT->E2_CODBAR) // Recebe o codigo de barras
	cBcoFornece := AllTrim(T_FAT->A2_BANCO)  // Código do Banco do Fornecedor

    // Condicoes para colocar o EA_MODELO correto
    If !Empty(T_FAT->E2_CODBAR) 
			     
 	   // Boleto Itau
	   If (SubStr(cCodBarr,00,03)) == "341"
	  	  cModelo := "30"
				
 	   // Boletos Concessionaria
	   ElseIf (SubStr(cCodBarr,00,02)) == "84" 	
	 	  cModelo := "13"
	   Else // Boleto de outros Bancos
		  cModelo := "31"
	   EndIf
    Else
	   // Transferencia para Itau
	   If cBcoFornece == "341"						
	 	  cModelo := "01"
                
	   // Transferencia para outro Bancos					
	   ElseIf cBcoFornece <> "341"	    			
	 	  cModelo := "41"
	   EndIf
    EndIf

Return (cModelo)

// Passa a informacao para gerar uma previa do modelo do bordero
Static Function PIX_Previamodelo() 

	Local cSQuery     := ''
	Local cCodBarr    := ''
	Local cBcoFornece := ''
	Local cModelo     := ''

	IIF( Select('T_CMP')  !=0, T_CMP->(DbCLoseArea()  ), ) 		// Busca a fatura marcada
	
	cSQuery := "SELECT * "
	cSQuery += "  FROM " + RetSqlName("SE2") + " E2 "
	cSQuery += "  INNER JOIN " + RetSqlName("SA2") + " A2 ON E2.E2_FORNECE = A2.A2_COD "
	cSQuery += " WHERE E2.E2_PREFIXO  = '" + ALLTRIM(T_TST->E2_PREFIXO) + "'"
	cSQuery += "   AND E2.E2_NUM      = '" + ALLTRIM(T_TST->E2_NUM)     + "'"
	cSQuery += "   AND E2.E2_PARCELA  = '" + ALLTRIM(T_TST->E2_PARCELA) + "'" 
	cSQuery += "   AND E2.E2_TIPO     = '" + ALLTRIM(T_TST->E2_TIPO)    + "'"
	cSQuery += "   AND E2.E2_FORNECE  = '" + ALLTRIM(T_TST->E2_FORNECE) + "'"
	cSQuery += "   AND E2.E2_LOJA     = '" + ALLTRIM(T_TST->E2_LOJA)    + "'"
	cSQuery += "   AND E2.D_E_L_E_T_ <> '*'"
	cSQuery += "   AND A2.D_E_L_E_T_ <>'*'"
	
	// SELECT * FROM SE2010 E2 INNER JOIN SA2010 A2 ON E2.E2_FORNECE = A2.A2_COD WHERE E2.E2_PREFIXO = '' AND   E2.E2_NUM = '' AND E2.E2_PARCELA = ''  AND E2.E2_TIPO = '' AND E2.E2_FORNECE = ''  AND E2.E2_LOJA = '' AND E2.D_E_L_E_T_<>'*' AND A2.D_E_L_E_T_<>'*'
	dbUseArea( .T., "TOPCONN", TcGenQry(,,CSQuery), "T_CMP", .T., .T. )

	cCodBarr    := AllTrim(T_CMP->E2_CODBAR) // Recebe o codigo de barras
	cBcoFornece := AllTrim(T_CMP->A2_BANCO)

	If !Empty(T_CMP->E2_CODBAR) // Condicoes para colocar o EA_MODELO correto
		If (SubStr(cCodBarr,00,03)) == "341" 		// Boleto Itau
			cModelo := "30"
		ElseIf (SubStr(cCodBarr,00,02)) == "84" 	// Boletos Concessionaria
			cModelo := "13"
		Else 										// Boleto de outros Bancos
			cModelo := "31"
		EndIf
	Else
		If cBcoFornece == "341"						// Transferencia para Itau
			cModelo := "01"
		ElseIf cBcoFornece <> "341"	    			// Transferencia para outro Bancos
			cModelo := "41"
		EndIf
	EndIf

    // -------------------------------------------------- //
	// Modelos                                            //
	// 01 = Crédito em Conta Corrente                     //
	// 13 = Pagamento a Concessionárias                   // 
	// 30 = Liquidação de Títulos em Cobrança Banco Itaú  //
	// 31 = Pagamento Títulos em outros Bancos            //
	// 41 = TED outro Titular                             //
	// 45 = PIX Transferencias                            //
	// 47 = PIX QRCode                                    //
	// -------------------------------------------------- //
	// Quando o Modelo for = a 41, programa varificará se //
	// será utilizado PIX ou será como TED Normal         //
	// -------------------------------------------------- //
    If cModelo == "41" .OR. cModelo == "01"

       // Prepara campo filial
	   Do Case
	      Case Alltrim(xFilial("SE2")) == "01" 
	           ccFilial := "01  " 
	      Case Alltrim(xFilial("SE2")) == "06" 
	           ccFilial := "06    " 
	   EndCase		

       // Elabora a chave de pesquisa PIX
       //          1         2         3
       // 1234567890123456789012345678901234567
       // 07    |   |990      |  |NF |007057|01                                                               			
	   __ChavePesquisa := ccFilial          + "|" + ; // 01 - Filial
	                      T_TST->E2_PREFIXO + "|" + ; // 02 - Prefixo
				          T_TST->E2_NUM     + "|" + ; // 03 - Nº Documento
					      T_TST->E2_PARCELA + "|" + ; // 04 - Parcela
                          T_TST->E2_TIPO    + "|" + ; // 05 - Tipo
			              T_TST->E2_FORNECE + "|" + ; // 06 - Fornecedor
			              T_TST->E2_LOJA              // 07 - Loja fornecedor

       // Verifica se o título vai ser pago por PIX - QRCODE
       If Select("T_FK7") > 0
          T_FK7->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT FK7.FK7_FILIAL,"
       cSql += "       FK7.FK7_MSFIL ,"
       cSql += "       FK7.FK7_IDDOC ,"
       cSql += "       FK7.FK7_ALIAS ,"
       cSql += "       FK7.FK7_CHAVE ,"
       cSql += "       ISNULL(CAST(CAST(FKF.FKF_PAGPIX AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS FKF_PAGPIX,"
       cSql += "       FKF.FKF_RECPIX,"
       cSql += "       SE2.E2_CODBAR ,"
       cSql += "       SA2.A2_BANCO   "
       cSql += "  FROM " + RetSqlName("FK7") + " FK7, "
       cSql += "       " + RetSqlName("FKF") + " FKF, "
	   cSql += "       " + RetSqlName("SE2") + " SE2, "
	   cSql += "       " + RetSqlName("SA2") + " SA2  "
       cSql += " WHERE FK7.FK7_MSFIL  = '" + Alltrim(xFilial("SE2"))      + "'"
       cSql += "   AND FK7.FK7_CHAVE  = '" + Alltrim(__ChavePesquisa) + "'"
       cSql += "   AND FK7.D_E_L_E_T_ = ''"
       cSql += "   AND FKF.FKF_FILIAL = FK7.FK7_MSFIL"
       cSql += "   AND FKF.FKF_IDDOC  = FK7.FK7_IDDOC"
       cSql += "   AND FKF.D_E_L_E_T_ = ''"
       cSql += "   AND SE2.E2_FILIAL  = '" + Alltrim(xFilial("SE2"))        + "'"
       cSql += "   AND SE2.E2_PREFIXO = '" + Alltrim(T_TST->E2_PREFIXO) + "'"
       cSql += "   AND SE2.E2_NUM     = '" + Alltrim(T_TST->E2_NUM)     + "'"
       cSql += "   AND SE2.E2_PARCELA = '" + Alltrim(T_TST->E2_PARCELA) + "'"
       cSql += "   AND SE2.E2_TIPO    = '" + Alltrim(T_TST->E2_TIPO)    + "'"
	   cSql += "   AND SE2.E2_FORNECE = '" + Alltrim(T_TST->E2_FORNECE) + "'"
       cSql += "   AND SE2.E2_LOJA    = '" + Alltrim(T_TST->E2_LOJA)    + "'"
       cSql += "   AND SE2.D_E_L_E_T_ = ''"
       cSql += "   AND SA2.A2_COD     = SE2.E2_FORNECE"
       cSql += "   AND SA2.A2_LOJA    = SE2.E2_LOJA   "
       cSql += "   AND SA2.D_E_L_E_T_ = ''"  

       cSql := ChangeQuery( cSql )
       dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_FK7", .T., .T. )

       If !T_FK7->( EOF() )
       
	      If !Empty(Alltrim(T_FK7->FKF_PAGPIX)) .AND. ;
		     Alltrim(T_FK7->FKF_PAGPIX) <> "PARA LER O QR CODE DESTE TITULO, ACIONAR O BOTÃO 'LER QR CODE PIX' ACIMA."
	         cModelo := "47"
		  Else
		  
             // Pesquisa se o Fornecedor possui informação de Chave PIX em seu cadastro (F72)
             If Select("T_F72") > 0
                T_F72->( dbCloseArea() )
             EndIf

             cSql := ""
             cSql := "SELECT F72_FILIAL,"
             cSql += "       F72_COD   ,"
             cSql += "       F72_LOJA  ,"
             cSql += "       F72_TPCHV ,"
             cSql += "       F72_CHVPIX,"
             cSql += "       F72_ACTIVE,"
             cSql += "       F72_NOME   "
             cSql += "  FROM " + RetSqlname("F72")
             cSql += " WHERE F72_COD    = '" + Alltrim(T_TST->E2_FORNECE) + "'"
             cSql += "   AND F72_LOJA   = '" + Alltrim(T_TST->E2_LOJA)    + "'"
             cSql += "   AND D_E_L_E_T_ = ''"

             cSql := ChangeQuery( cSql )
             dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_F72", .T., .T. )

             If !T_F72->( EOF() )
		        cModelo := "45"
		     Endif
		  
		  Endif

	   Else

          // Pesquisa se o Fornecedor possui informação de Chave PIX em seu cadastro (F72)
          If Select("T_F72") > 0
             T_F72->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT F72_FILIAL,"
          cSql += "       F72_COD   ,"
          cSql += "       F72_LOJA  ,"
          cSql += "       F72_TPCHV ,"
          cSql += "       F72_CHVPIX,"
          cSql += "       F72_ACTIVE,"
          cSql += "       F72_NOME   "
          cSql += "  FROM " + RetSqlname("F72")
          cSql += " WHERE F72_COD    = '" + Alltrim(T_TST->E2_FORNECE) + "'"
          cSql += "   AND F72_LOJA   = '" + Alltrim(T_TST->E2_LOJA)    + "'"
          cSql += "   AND D_E_L_E_T_ = ''"

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_F72", .T., .T. )

          If !T_F72->( EOF() )
		     If !Empty(Alltrim(T_F72->F72_CHVPIX))
		        cModelo := "45"
			 Endif
		  Endif

		Endif  	 

    Endif

Return (cModelo)

Static Function GerBorCP() 	 // Gera o Bordero
		
    Local nJ,nK,nL    := 0 			 // Quantidade de Faturas Selecionadas
    Local cCodBarr    := ""			 // Recebe Cod de Barras para comparar
    Local cModelo     := ""			 // Modelo de pagamento nos borderos
    Local cSQuery  	  := ""			 // Busca SQL
	Local cBcoFornece := ""			 // Recebe o banco caso aglutinado a fatura
	Local aBordero    := {}			 // Contem os borderos do mesmo tipo

	ConOut ("== Gera Bordero Contas a Pagar - Inicio ==")

	For nJ := 1 to len(aFaturas)

		If Empty (aFaturas[nJ][5])

			IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), ) 		// Busca a fatura marcada

			cSQuery := "SELECT * "
			cSQuery += "  FROM " + RetSqlName("SE2") + " E2 "
			cSQuery += " INNER JOIN " + RetSqlName("SA2") + " A2 ON E2.E2_FORNECE = A2.A2_COD "
			cSQuery += " WHERE E2.E2_PREFIXO = '" + aFaturas[nJ][1] + "'"
			cSQuery += "   AND E2.E2_NUM     = '" + aFaturas[nJ][2] + "'"
			cSQuery += "   AND E2.E2_PARCELA = '" + aFaturas[nJ][3] + "'"
			cSQuery += "   AND E2.E2_TIPO    = '" + aFaturas[nJ][4] + "'"
			cSQuery += "   AND E2.E2_FORNECE = '" + aFaturas[nJ][9] + "'"
			cSQuery += "   AND E2.E2_LOJA    = '" + aFaturas[nJ][8] + "'"
			cSQuery += "   AND E2.D_E_L_E_T_<> '*'"
			cSQuery += "   AND A2.D_E_L_E_T_<> '*'"
			
			dbUseArea( .T., "TOPCONN", TcGenQry(,,CSQuery), "T_FAT", .T., .T. )

			cCodBarr := AllTrim(T_FAT->E2_CODBAR) // Recebe o codigo de barras
			cBcoFornece := AllTrim(T_FAT->A2_BANCO)

			If !Empty(T_FAT->E2_CODBAR) // Condicoes para colocar o EA_MODELO correto
				If (SubStr(cCodBarr,00,03)) == "341" 		// Boleto Itau
					cModelo := "30"
				ElseIf (SubStr(cCodBarr,00,02)) == "84" 	// Boletos Concessionaria
					cModelo := "13"
				Else 										// Boleto de outros Bancos
					cModelo := "31"
				EndIf
			Else
				If cBcoFornece == "341"						// Transferencia para Itau
					cModelo := "01"
				ElseIf cBcoFornece <> "341"	    			// Transferencia para outro Bancos
					cModelo := "41"
				EndIf
			EndIf

            // LINHAS ABAIXO NÃO PODEM SER APAGADAS.
			// ESTÃO TEMPORARIAMENTE COMENTADAS PARA QANDO ENTRAR O PIX
			// --------------------------------------------------------

            

            // -------------------------------------------------- //
	        // Modelos                                            //
	        // 01 = Crédito em Conta Corrente                     //
	        // 13 = Pagamento a Concessionárias                   // 
	        // 30 = Liquidação de Títulos em Cobrança Banco Itaú  //
	        // 31 = Pagamento Títulos em outros Bancos            //
	        // 41 = TED outro Titular                             //
	        // 45 = PIX Transferencias                            //
	        // 47 = PIX QRCode                                    //
	        // -------------------------------------------------- //
	        // Quando o Modelo for = a 41, programa varificará se //
	        // será utilizado PIX ou será como TED Normal         //
	        // -------------------------------------------------- //
			If cModelo == "41" .OR. cModelo == "01"
               // Prepara campo filial
	           Do Case
	              Case Alltrim(xFilial("SE2")) == "01" 
	                   ccFilial := "01    " 
	              Case Alltrim(xFilial("SE2")) == "06" 
	                   ccFilial := "06    " 
	           EndCase		

               // Elabora a chave de pesquisa PIX
               //          1         2         3
               // 1234567890123456789012345678901234567
               // 07    |   |990      |  |NF |007057|01                                                               			
	           c__Prefixo    := Alltrim(aFaturas[nJ][1]) + Space(03 - Len(Alltrim(aFaturas[nJ][1]))) // 02 - Prefixo
			   c__Numero     := Alltrim(aFaturas[nJ][2]) + Space(09 - Len(Alltrim(aFaturas[nJ][2]))) // 03 - Nº Documento
		 	   c__Parcela    := Alltrim(aFaturas[nJ][3]) + Space(02 - Len(Alltrim(aFaturas[nJ][3]))) // 04 - Parcela
               c__Tipo       := Alltrim(aFaturas[nJ][4]) + Space(03 - Len(Alltrim(aFaturas[nJ][4]))) // 05 - Tipo
			   c__Fornecedor := Alltrim(aFaturas[nJ][9]) + Space(06 - Len(Alltrim(aFaturas[nJ][9]))) // 06 - Fornecedor
			   c__Loja       := Alltrim(aFaturas[nJ][8]) + Space(02 - Len(Alltrim(aFaturas[nJ][8]))) // 07 - Loja fornecedor

	           __ChavePesquisa := ccFilial      + "|" + ; // 01 - Filial
	                              c__Prefixo    + "|" + ; // 02 - Prefixo
			 	                  c__Numero     + "|" + ; // 03 - Nº Documento
		 			              c__Parcela    + "|" + ; // 04 - Parcela
                                  c__Tipo       + "|" + ; // 05 - Tipo
			                      c__Fornecedor + "|" + ; // 06 - Fornecedor
			                      c__Loja                 // 07 - Loja fornecedor

               // Verifica se o título vai ser pago por PIX - QRCODE
               If Select("T_FK7") > 0
                  T_FK7->( dbCloseArea() )
               EndIf

               cSql := ""
               cSql := "SELECT FK7.FK7_FILIAL,"
               cSql += "       FK7.FK7_MSFIL ,"
               cSql += "       FK7.FK7_IDDOC ,"
               cSql += "       FK7.FK7_ALIAS ,"
               cSql += "       FK7.FK7_CHAVE ,"
               cSql += "       ISNULL(CAST(CAST(FKF.FKF_PAGPIX AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS FKF_PAGPIX,"
               cSql += "       FKF.FKF_RECPIX,"
               cSql += "       SE2.E2_CODBAR ,"
               cSql += "       SA2.A2_BANCO   "
               cSql += "  FROM " + RetSqlName("FK7") + " FK7, "
               cSql += "       " + RetSqlName("FKF") + " FKF, "
	           cSql += "       " + RetSqlName("SE2") + " SE2, "
	           cSql += "       " + RetSqlName("SA2") + " SA2  "
               cSql += " WHERE FK7.FK7_MSFIL  = '" + Alltrim(xFilial("SE2"))      + "'"
               cSql += "   AND FK7.FK7_CHAVE  = '" + Alltrim(__ChavePesquisa) + "'"
               cSql += "   AND FK7.D_E_L_E_T_ = ''"
               cSql += "   AND FKF.FKF_FILIAL = FK7.FK7_MSFIL"
               cSql += "   AND FKF.FKF_IDDOC  = FK7.FK7_IDDOC"
               cSql += "   AND FKF.D_E_L_E_T_ = ''"
               cSql += "   AND SE2.E2_FILIAL  = '" + Alltrim(xFilial("SE2")) + "'"
               cSql += "   AND SE2.E2_PREFIXO = '" + aFaturas[nJ][1]     + "'"
               cSql += "   AND SE2.E2_NUM     = '" + aFaturas[nJ][2]     + "'"
               cSql += "   AND SE2.E2_PARCELA = '" + aFaturas[nJ][3]     + "'"
               cSql += "   AND SE2.E2_TIPO    = '" + aFaturas[nJ][4]     + "'"
	           cSql += "   AND SE2.E2_FORNECE = '" + aFaturas[nJ][9]     + "'"
               cSql += "   AND SE2.E2_LOJA    = '" + aFaturas[nJ][8]     + "'"
               cSql += "   AND SE2.D_E_L_E_T_ = ''"
               cSql += "   AND SA2.A2_COD     = SE2.E2_FORNECE"
               cSql += "   AND SA2.A2_LOJA    = SE2.E2_LOJA   "
               cSql += "   AND SA2.D_E_L_E_T_ = ''"  

               cSql := ChangeQuery( cSql )
               dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_FK7", .T., .T. )

               If !T_FK7->( EOF() )
       
   	              If !Empty(Alltrim(T_FK7->FKF_PAGPIX))
	                 cModelo := "47"
		          Else
		  
                     // Pesquisa se o Fornecedor possui informação de Chave PIX em seu cadastro (F72)
                     If Select("T_F72") > 0
                        T_F72->( dbCloseArea() )
                     EndIf

                     cSql := ""
                     cSql := "SELECT F72_FILIAL,"
                     cSql += "       F72_COD   ,"
                     cSql += "       F72_LOJA  ,"
                     cSql += "       F72_TPCHV ,"
                     cSql += "       F72_CHVPIX,"
                     cSql += "       F72_ACTIVE,"
                     cSql += "       F72_NOME   "
                     cSql += "  FROM " + RetSqlname("F72")
                     cSql += " WHERE F72_COD    = '" + Alltrim(aFaturas[nJ][9]) + "'"
                     cSql += "   AND F72_LOJA   = '" + Alltrim(aFaturas[nJ][8]) + "'"
                     cSql += "   AND D_E_L_E_T_ = ''"

                     cSql := ChangeQuery( cSql )
                     dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_F72", .T., .T. )

                     If !T_F72->( EOF() )
		                cModelo := "45"
		             Endif
		  
		          Endif

	           Else

                  // Pesquisa se o Fornecedor possui informação de Chave PIX em seu cadastro (F72)
                  If Select("T_F72") > 0
                     T_F72->( dbCloseArea() )
                  EndIf

                  cSql := ""
                  cSql := "SELECT F72_FILIAL,"
                  cSql += "       F72_COD   ,"
                  cSql += "       F72_LOJA  ,"
                  cSql += "       F72_TPCHV ,"
                  cSql += "       F72_CHVPIX,"
                  cSql += "       F72_ACTIVE,"
                  cSql += "       F72_NOME   "
                  cSql += "  FROM " + RetSqlname("F72")
                  cSql += " WHERE F72_COD    = '" + Alltrim(aFaturas[nJ][9]) + "'"
                  cSql += "   AND F72_LOJA   = '" + Alltrim(aFaturas[nJ][8]) + "'"
                  cSql += "   AND D_E_L_E_T_ = ''"

                  cSql := ChangeQuery( cSql )
                  dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_F72", .T., .T. )

                  If !T_F72->( EOF() )
		             If !Empty(Alltrim(T_F72->F72_CHVPIX))
		                cModelo := "45"
			         Endif
		          Endif

		       Endif  	 
			EndIf 
            // Atualiza o Array aFaturas com o código do modelo a ser utilizado no título
			aFaturas[nJ][7] := cModelo

		Else
			Alert ("Borderô já foi criado para a Fatura: " + aFaturas[nJ][2] + " Parcela: " + aFaturas[nJ][3] + " Tipo: " + aFaturas[nJ][4] + ". Verifique.")
		EndIf

	Next nJ
	
	For nL := 1 to 7 // Pelas possibilidades de modelos

		aBordero := {} // Reinicia o array para o novo modelo

        // Busca o modelo em todas faturas
		For nK := 1 to len(aFaturas) 

            // Separa as faturas por modelo e envia para criar um bordero por modelo			
			If nL == 1 
			    // Modelo 01 - Crédito em Conta Corrente
				If aFaturas[nK][7] == "01"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			ElseIf nL == 2
				// Modelo 13 - Pagamento a Concessionárias
				If aFaturas[nK][7] == "13"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			ElseIf nL == 3
				// Modelo 30 - Liquidação de Títulos em Cobrança Itaú
				If aFaturas[nK][7] == "30"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			ElseIf nL == 4
				// Modelo 31 - Pagamento de Títulos Em Outros Bancos
				If aFaturas[nK][7] == "31"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			ElseIf nL == 5
				// Modelo 41 - TED - Outros Bancos
				If aFaturas[nK][7] == "41"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			ElseIf nL == 6
				// 45 - PIX Transferências
				If aFaturas[nK][7] == "45"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			ElseIf nL == 7
				// Modelo 47 - PIX QRCode
				If aFaturas[nK][7] == "47"
					AADD(aBordero,{aFaturas[nK][1],aFaturas[nK][2],aFaturas[nK][3],aFaturas[nK][4],aFaturas[nK][5],aFaturas[nK][6],aFaturas[nK][7],aFaturas[nK][8],aFaturas[nK][9]})
				EndIf
			EndIf

		Next nK

		If len(aBordero) > 0
			SaveSEA(aBordero)
		EndIf
	Next nL
Return

Static Function SaveSEA(aBordero) // Cria o bordero
	
	Local cNumBor := ""   		 // Bordero a ser gerado
    Local cPort   := "341"		 // Portado
    Local cAgen   := "0579"		 // Agencia
    Local cConta  := "00829" 	 // Conta
    Local bGerado := .F.	     // Gerou bordero?
	Local nI	  := 0
    Local cMenLog := "Nº Borderô   Título      Prefixo   Parcela  Fornecedor/Loja   Status   Status"

    // Seta dados Bancários conforme Filial logada
    Do Case  
	   // Dados Bancários Itau Zenvia
	   Case Alltrim(xFilial("SE2")) == "01" 
            cPort   := "341"	 // Portado
            cAgen   := "0579"	 // Agencia
            cConta  := "00829" 	 // Conta
	   // Dados Bancários Itau TotalVoice
	   Case Alltrim(xFilial("SE2")) == "06"
            cPort   := "341"	 // Portado
            cAgen   := "7444"	 // Agencia
            cConta  := "16856" 	 // Conta
    EndCase

    cMenLog := ""
	cMenLog := "----------   ---------   -------   -------   ---------------   ----------------------------------------------------------------------" + Chr(13) + chr(10) 
    cMenLog += "Nº Borderô   Título      Prefixo   Parcela   Fornecedor/Loja   Status" + Chr(13) + Chr(10) 
    cMenLog += "----------   ---------   -------   -------   ---------------   ----------------------------------------------------------------------" + Chr(13) + chr(10) 

	ConOut ("==  Banco Itau: Banco: " + cPort + " Agencia: " + cAgen + " Conta: " + cConta + "  ==")

	cNumBor := Soma1(GetMV("MV_NUMBORP"),6) 						   // Proximo bordero do contas a pagar
	cNumBor := Replicate("0",6-Len(Alltrim(cNumBor)))+Alltrim(cNumBor) // Coloca os zeros pelo tamanho do campo
//	While !MayIUseCode("SE1"+xFilial("SE1")+cNumBor)  				   // Verifica se esta na memoria, sendo usado 
	While !MayIUseCode("SE1" + xFilial("SE2") + cNumBor) 	               // Verifica se esta na memoria, sendo usado 		
		cNumBor := Soma1(cNumBor) 									   // Busca o proximo numero disponivel
	EndDo

	For nI := 1 to len(aBordero)

		If Empty(aBordero[nI][5])
			
			IIF( Select('T_BOR')  !=0, T_BOR->(DbCLoseArea()  ), ) 		// Busca a fatura marcada
			cSQuery := "SELECT R_E_C_N_O_ RECNO,"
			cSQuery += "       E2_NUM          ," 
			cSQuery += "       E2_PARCELA      ,"
			cSQuery += "       E2_PREFIXO      ,"
			cSQuery += "       E2_TIPO         ,"
			cSQuery += "       E2_FILORIG      ,"
			cSQuery += "       E2_PORTADO      ,"
			cSQuery += "       E2_CODBAR       ,"
			cSQuery += "       E2_FORBCO       ,"
			cSQuery += "       E2_FORNECE      ,"
			cSQuery += "       E2_LOJA         ,"
			cSQuery += "       E2_NUMBOR        "
			cSQuery += "  FROM " + RetSqlName("SE2") + " SE2 " 
			cSQuery += " WHERE LTRIM(E2_NUMBOR) = '' "   		 			// Numero de Bordero Vazio
			cSQuery += "   AND E2_FILIAL  = '" + Alltrim(xFilial("SE2")) + "'"  // Filial
			cSQuery += "   AND E2_SALDO   > 0 "  		  		 			// Saldo em Aberto
			cSQuery += "   AND E2_MOEDA   = '1'"							// Real
			cSQuery += "   AND E2_PREFIXO = '" + aBordero[nI][1] + "' "	    // Prefixo
			cSQuery += "   AND E2_NUM     = '" + aBordero[nI][2] + "' "	    // Numero da Fatura
			cSQuery += "   AND E2_PARCELA = '" + aBordero[nI][3] + "' "	    // Parcela
			cSQuery += "   AND E2_TIPO    = '" + aBordero[nI][4] + "' "	    // Tipo
			cSQuery += "   AND E2_FORNECE = '" + aBordero[nI][9] + "' "     // Fornecedor
			cSQuery += "   AND E2_LOJA    = '" + aBordero[nI][8] + "' "     // Loja
			cSQuery += "   AND E2_VENCREA BETWEEN '" + cDataIni + "' AND '" + cDataFin + "' " 
			cSQuery += "   AND D_E_L_E_T_ <> '*' "

			dbUseArea( .T., "TOPCONN", TcGenQry(,,CSQuery), "T_BOR", .T., .T. )

			Conout("===  Bordero "+cNumBor+" gerado para o titulo: "+aBordero[nI][2]+" Parcela:"+aBordero[nI][3]+" Prefixo:"+aBordero[nI][1]+" Tipo:"+aBordero[nI][4]+"  ===")

            // Verifica se o título já está registrado na tabela ZZ2 (Log de Borderôs)
            If Select("T_ZZ2") > 0
               T_ZZ2->( dbCloseArea() )
            EndIf

            cSql := ""
            cSql := "SELECT ZZ2_FILIAL,"
            cSql += "       ZZ2_BORD  ,"
	        cSql += "       ZZ2_TITU  ,"
	        cSql += "       ZZ2_PREF  ,"
	        cSql += "       ZZ2_PARC  ,"
	        cSql += "       ZZ2_FORN  ,"
	        cSql += "       ZZ2_LOJA  ,"
	        cSql += "       ZZ2_ARQU   "
            cSql += "  FROM " + RetSqlName("ZZ2")
			cSql += " WHERE ZZ2_FILIAL = '" + Alltrim(xFilial("ZZ2"))        + "'" 
			cSql += "   AND ZZ2_BORD   = '" + Alltrim(cNumBor)           + "'"
			cSql += "   AND ZZ2_TITU   = '" + Alltrim(T_BOR->E2_NUM)     + "'"
			cSql += "   AND ZZ2_PREF   = '" + Alltrim(T_BOR->E2_PREFIXO) + "'"
			cSql += "   AND ZZ2_PARC   = '" + Alltrim(T_BOR->E2_PARCELA) + "'"
            cSql += "   AND ZZ2_FORN   = '" + Alltrim(T_BOR->E2_FORNECE) + "'"
			cSql += "   AND ZZ2_LOJA   = '" + Alltrim(T_BOR->E2_LOJA)    + "'"
			cSql += "   AND D_E_L_E_T_ = ''"

            cSql := ChangeQuery(cSql)
            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_ZZ2",.T.,.T.)

            If !T_ZZ2->( EOF() )
               cMenLog += "******"        + "       "  + ;
                          T_ZZ2->ZZ2_TITU + "   "      + ;
                          T_ZZ2->ZZ2_PREF + "       "  + ;
                          T_ZZ2->ZZ2_PARC + "        " + ;
                          T_ZZ2->ZZ2_FORN + "." + T_ZZ2->ZZ2_LOJA + "         " + ;
                          "Título já contido no Borderô Nº " + Alltrim(T_ZZ2->ZZ2_BORD) + ;
		                  ". Não considerado" + Chr(13) + chr(10)
               Loop
			Else
               // Gera o log para o Título do borderô na tabela ZZ2 (Log de Borderô)
               // Alguns campos dessa tabela são preechidos no programa ArqCntPag.Prw
	   		   RecLock("ZZ2",.T.)
               ZZ2->ZZ2_FILIAL := xFilial("ZZ2")
               ZZ2->ZZ2_DATA   := dDataBase
               ZZ2->ZZ2_HORA   := Time()
               ZZ2->ZZ2_USUA   := cUserName
               ZZ2->ZZ2_BORD   := cNumBor
               ZZ2->ZZ2_TITU   := T_BOR->E2_NUM
               ZZ2->ZZ2_PREF   := T_BOR->E2_PREFIXO
               ZZ2->ZZ2_PARC   := T_BOR->E2_PARCELA
               ZZ2->ZZ2_FORN   := T_BOR->E2_FORNECE
               ZZ2->ZZ2_LOJA   := T_BOR->E2_LOJA
               ZZ2->ZZ2_ARQU   := ""
			   MsUnlock()
			   FKCOMMIT()

               cMenLog += cNumBor           + "       "  + ;
                          T_BOR->E2_NUM     + "   "      + ;
                          T_BOR->E2_PREFIXO + "       "  + ;
                          T_BOR->E2_PARCELA + "        " + ;
                          T_BOR->E2_FORNECE + "." + T_BOR->E2_LOJA + "         " + ;
                          "Gravado em Log com Sucesso." + Chr(13) + chr(10)

			Endif   
			
			// Grava o titulo na SEA
			RecLock("SEA",.T.)
			SEA->EA_FILIAL  := AllTrim(xFilial("SE2"))
			SEA->EA_PREFIXO := T_BOR->E2_PREFIXO
			SEA->EA_NUM 	:= T_BOR->E2_NUM
			SEA->EA_PARCELA := T_BOR->E2_PARCELA
			SEA->EA_PORTADO := cPort
			SEA->EA_AGEDEP  := cAgen
			SEA->EA_NUMBOR  := cNumBor
			SEA->EA_DATABOR := dDataBase
			SEA->EA_TIPO	:= T_BOR->E2_TIPO
			SEA->EA_CART	:= "P"
			SEA->EA_FORNECE := T_BOR->E2_FORNECE
			SEA->EA_LOJA	:= T_BOR->E2_LOJA   
			SEA->EA_NUMCON  := cConta
			SEA->EA_MODELO  := aBordero[nI][7]
			SEA->EA_TIPOPAG := "20"
			SEA->EA_FILORIG := T_BOR->E2_FILORIG       	        
			MsUnlock()
			FKCOMMIT()

            // Altera a SE2
			dbSelectArea("SE2") 
			dbGoto(T_BOR->RECNO)
			RecLock("SE2",.F.)
			SE2->E2_PORTADO := cPort
			SE2->E2_NUMBOR  := cNumBor
			SE2->E2_DTBORDE := dDataBase
			SE2->E2_MOVIMEN := dDataBase
			MsUnlock()
			FKCOMMIT()
			T_BOR->(dbCloseArea())
			bGerado := .T.
		else
			Alert ("Borderô já foi criado para a Fatura: " + aFaturas[nI][2] + " Parcela: " + aFaturas[nI][3] + " Tipo: " + aFaturas[nI][4] + ". Verifique.")
		EndIf
	Next nI
	
	If bGerado	    
		PutMv("MV_NUMBORP",cNumBor) // ATUALIZA NO PARAMETRO O NUMERO DE BORDERO UTILIZADO     
		ConOut("== Gerando arquivo para o bordero: " + cNumBor)	                     
	EndIf
    ConOut ("===  Gera Bordero - Fim  ===")

    // Envia para a tela de visualizaçõ da geração do borderô.
    LogVisualBord(cMenLog)

Return

Static Function Sair()
	oDlg:End()
Return

// Função que abre janela no final da geração de borderôs para visualização do log de geração de borderôs.
Static Function LogVisualBord(cMenLog)

   Local cMensagem := cMenLog
   Local oMemo1
   Local dPerIni   := ""
   Local dPerFim   := ""

   oFont01 := TFont():New( "Courier New",,16,,.f.,,,,.f.,.f. )

   Static oDlgLog  := Nil

   dPerIni := Substr(cDataIni,07,02) + "/" + Substr(cDataIni,05,02) + "/" + Subst(cDataIni,01,04)
   dPerFim := Substr(cDataFin,07,02) + "/" + Substr(cDataFin,05,02) + "/" + Subst(cDataFin,01,04)

   DEFINE MSDIALOG oDlgLog TITLE "Log de Geração de Borderô" FROM C(178),C(181) TO C(625),C(951) PIXEL

   @ C(002),C(005) Say "Log da geração do borderô referente ao período de " + dPerIni + " a " + dPerFim Size C(186),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog

   @ C(013),C(005) GET oMemo1 Var cMensagem MEMO Size C(375),C(187) Font oFont01 PIXEL OF oDlgLog

   @ C(204),C(343) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgLog ACTION( oDlglog:End() )

   ACTIVATE MSDIALOG oDlgLog CENTERED 

Return(.T.)
