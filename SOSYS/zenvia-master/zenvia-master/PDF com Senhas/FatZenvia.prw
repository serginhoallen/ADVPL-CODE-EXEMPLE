#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.CH"
#include 'topconn.ch'
#INCLUDE "jpeg.ch" 
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "COLORS.CH" 
#INCLUDE "TBICONN.CH"       
#DEFINE CRLF Chr(13)+Chr(10)

//**********************************************************************************
// ZENVIA LTDA                                                                     *
// ------------------------------------------------------------------------------- *
// Referencia: FATZENVIA.PRW                                                       *
// Parâmetros: Nenhum                                                              *
// Tipo......: (X) Programa  ( ) Gatilho  (  ) Ponto de Entrada                    *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 27/11/2020                                                          *
// Objetivo..: Programa que gera Impressão da Fatura Zenvia                        *
//**********************************************************************************

User Function FATZENVIA(kPorOnde, kNota, kPrefixo)    

    //cDoc, cSerie, lWs)
    //SetPrvt("L_USS,L_NFOri,CLIN,NFIS,PESOB")

	Private cPerg      := "FZENVIA"
	Private cCadastro  := OemToAnsi( 'Impressão da Fatura Zenvia' )
	Private aSays      := {}
	Private aButtons   := {}
	Private nOpca      := 0
	Private cForValid  := ''
	Private lInterface := .T.
	Private nQuant     := 0
	Private nI         := 0
	Private nJ         := 0
	Private cNota      := "" 
   Private cFatura    := "" // Recebe o nome da fatura para retornar
   Private cNomePrd   := "SMS" // Recebe o de/para do produto para a descrição na nota
	
	DEFAULT cTituloDe  := ""
	DEFAULT cTituloAte := ""
	DEFAULT cPrefixo   := ""
	DEFAULT lWs        := .F.


   mv_par01 := kNota
   mv_par02 := kNota
   mv_par03 := kPrefixo


   If mv_par03 <> "SVA"
      MsgAlert("Permitido imprimir Fatura somente para Séries SVA. Verifique!","ATENÇÃO!")
      cFatura := ""
      Return(cFatura)
   Endif   

   If kPorOnde
      ImpFaturaZ(kPorOnde,mv_par01,mv_par02,mv_par03,1) // Gera Pdf sem senha 
      mv_par01 := kNota
      mv_par02 := kNota
      mv_par03 := kPrefixo
      cFatura := ImpFaturaZ(kPorOnde,mv_par01,mv_par02,mv_par03,2) // Gera pdf com senha
   Else 
      mv_par01 := kNota
      mv_par02 := kNota
      mv_par03 := kPrefixo
      ImpFaturaZ(kPorOnde,mv_par01,mv_par02,mv_par03,3) // Gera Pdf sem senha 
   EndIf 
Return (cFatura)

// Processamento da Função                                                                     
Static Function ImpFaturaZ(lWs, cTituloDe, cTituloAte, cPrefixo,nSenha)

	Local cSQL := ""
   Local cSenha := ""

   Private aFatura    := {}
    
   Private cBitMap    := "ZENVIA.JPG"
	Private cBitMapPoa := "poa.jpg" 
	Private oFont10lc  := TFont():New("Lucida Console",9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
 //Private oFont8     := TFont():New("Courier New"   ,9, 08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont8     := TFont():New("Arial"         ,9, 08,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont8n    := TFont():New("Arial" 	      ,9, 08,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont9     := TFont():New("Arial"         ,9, 09,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont9n    := TFont():New("Arial"         ,9, 09,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont10    := TFont():New("Arial"         ,9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont10n   := TFont():New("Arial"         ,9, 10,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont12	 := TFont():New("Arial"         ,9, 12,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont12n   := TFont():New("Arial"         ,9, 12,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont14    := TFont():New("Arial"         ,9, 14,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont14n   := TFont():New("Arial"         ,9, 14,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont16    := TFont():New("Arial"         ,9, 16,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont16n   := TFont():New("Arial"         ,9, 16,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont18    := TFont():New("Arial"         ,9, 18,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont18n   := TFont():New("Arial"         ,9, 18,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont20n   := TFont():New("Arial"         ,9, 20,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont24    := TFont():New("Arial"         ,9, 24,.F.,.T.,5,.T.,5,.T.,.F.)
	Private oFont40    := TFont():New("Arial"         ,9, 40,.T.,.T.,5,.T.,5,.T.,.F.)
	Private oFont1A    := TFont():New("Arial"         ,9, 08,.T.,.F.,5,.T.,5,.T.,.F.)

	Private oFont99    := TFont():New("Courier New"   ,9, 09,.T.,.F.,5,.T.,5,.T.,.F.)
	Private oFont99n   := TFont():New("Courier New"   ,9, 09,.T.,.T.,5,.T.,5,.T.,.F.)

   // Elabora o nome do arquivo a ser utilizado
	If nSenha == 1
      cFilename 	 := "fatura_" + cPrefixo + "_" + cTituloDe + "_" + cTituloAte + "_portal"
   Else 
      cFilename 	 := "fatura_" + cPrefixo + "_" + cTituloDe + "_" + cTituloAte
   EndIf 

	If lWs
  	   cLocal  := "\workflow\wsfatura\faturas\"			
	   MAKEDIR('\workflow')
	   MAKEDIR('\workflow\wsfatura')
	   MAKEDIR('\workflow\wsfatura\faturas')
	
	   IF FILE('\workflow\wsfatura\faturas\'+StrTran( cFilename, ".rel", "" )+".pdf")
		  If FERASE('\workflow\wsfatura\faturas\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
			 conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Else
		     conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Endif
	   EndIf
	Else 
	   cLocal  := "c:\faturas\"
	   If !ExistDir( "c:\faturas" )
		
	      nRet := MakeDir( "c:\faturas" )
			   
	      If nRet != 0
	         Return(.T.)
	      Endif				
	   Endif    
		
	   IF FILE('c:\faturas\'+StrTran( cFilename, ".rel", "" )+".pdf")
		  If FERASE('c:\faturas\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
			 conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Else
		     conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Endif
	   EndIf
	EndIf

	If lWs
	   lPreview := .F. 
   Else
	   lPreview := .T.    
   EndIf
		
	lAdjustToLegacy := .T.   //.F.
	lDisableSetup   := .T.
	//oPrint := FWMSPrinter():New(cFilename, IMP_PDF, lAdjustToLegacy,cLocal , lDisableSetup, , , , ,.F. , ,lPreview, )
	oPrint := FWMSPrinter():New(cFilename, IMP_PDF, lAdjustToLegacy,cLocal , lDisableSetup, , , ,.T.,.F. , , lPreview, )	
   
   oPrint:SetResolution(72) //Tamanho estipulado para a Danfe
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(0,0,0,0)     
	oPrint:cPathPDF := cLocal // Caso seja utilizada impressão em IMP_PDF 
	cDiretorio := oPrint:cPathPDF
	
    // Pesquisa os titulos conforme parâmetros recebido na função para serem impressos
    If Select("T_SE1") > 0
       T_SE1->( dbCloseArea() )
    EndIf

    cSql := ""    
    cSql := "SELECT SF2.F2_FILIAL ,"
    cSql += "       SF2.F2_DOC    ,"
    cSql += "       SF2.F2_SERIE  ,"
    cSql += "       SF2.F2_EMISSAO,"
    cSql += "       SF2.F2_CLIENTE,"
    cSql += "       SF2.F2_LOJA   ,"
    cSql += "       SF2.F2_VALBRUT,"
    cSql += "      (SELECT TOP(1) D2_PEDIDO "
    cSql += "         FROM " + RetSqlName("SD2")
    cSql += "        WHERE D2_FILIAL  = SF2.F2_FILIAL" 
    cSql += "          AND D2_DOC     = SF2.F2_DOC" 
    cSql += "          AND D2_SERIE   = SF2.F2_SERIE"
    cSql += "          AND D2_CLIENTE = SF2.F2_CLIENTE" 
    cSql += "          AND D2_LOJA    = SF2.F2_LOJA" 
    cSql += "          AND D_E_L_E_T_ = ' ') AS D2_PEDIDO,"
    cSql += "       SC5.C5_NUM    ,"
    cSql += "       SC5.C5_NATUREZ,"
    cSql += "       SC5.C5_AMARRA, "
    cSql += "       SC5.C5_INVOICE,"
    cSql += "       COALESCE(CAST(CAST(SC5.C5_OBSNFSE AS VARBINARY(8000)) AS VARCHAR(8000)),' ') AS C5_OBSNFSE,"
    cSql += "       SB1.B1_PPIS   ,"
    cSql += "       SB1.B1_PCOFINS,"
    cSql += "       SE1.E1_FILORIG,"
    cSql += "       SE1.E1_PREFIXO,"
    cSql += "       SE1.E1_NUM    ,"
    cSql += "       SE1.E1_CLIENTE,"
    cSql += "       SE1.E1_ZENCTRO,"
    cSql += "       SE1.E1_LOJA   ,"
    cSql += "       SA1.A1_NOME   ,"
    cSql += "       SA1.A1_END    ,"
    cSql += "       SA1.A1_NR_END ,"
    cSql += "       SA1.A1_BAIRRO ,"
    cSql += "       SA1.A1_COMPLEM,"
    cSql += "       SA1.A1_EST    ,"
    cSql += "       SA1.A1_CEP    ,"
    cSql += "       SA1.A1_MUN    ,"
    cSql += "       SA1.A1_DDD    ,"
    cSql += "       SA1.A1_TEL    ,"
    cSql += "       SA1.A1_CGC    ,"
    cSql += "       SA1.A1_EMAIL  ,"
    cSql += "       SE1.E1_VALOR  ,"
    cSql += "       SE1.E1_SALDO  ,"
    cSql += "       SE1.E1_EMISSAO,"
    cSql += "       SE1.E1_VENCTO ,"
    cSql += "       SE1.E1_BAIXA  ,"
    cSql += "       SE1.E1_NATUREZ,"
    cSql += "       SE1.E1_PEDIDO ,"
    cSql += "       SE1.E1_PARCELA,"
    cSql += "       SE1.E1_PORTADO,"
    cSql += "       SE1.E1_TIPO   ,"
    cSql += "       SE1.E1_ZENFMRC,"
    cSql += "       SZ1.Z1_BANCO   "
    cSql += "  FROM " + RetSqlName("SF2") + " SF2 "
    cSql += "           LEFT JOIN " + RetSqlName("SZ1") + " SZ1 ON SF2.F2_ZENCTRO = SZ1.Z1_CODIGO "
    cSql += "                               AND SF2.F2_CLIENTE = SZ1.Z1_CLIENTE" 
    cSql += "           LEFT JOIN " + RetSqlName("SE1") + " SE1 ON SF2.F2_FILIAL  = SE1.E1_FILORIG" 
    cSql += "                               AND SF2.F2_DOC     = SE1.E1_NUM    "
    cSql += "                               AND SF2.F2_SERIE   = SE1.E1_PREFIXO"
    cSql += "                               AND SF2.F2_CLIENTE = SE1.E1_CLIENTE"
    cSql += "                               AND SF2.F2_LOJA    = SE1.E1_LOJA   "
    cSql += "                               AND SE1.D_E_L_E_T_ = ' '           "
    cSql += "           LEFT JOIN " + RetSqlName("SA1") + " SA1 ON SA1.A1_COD  = SF2.F2_CLIENTE "
    cSql += "                               AND SA1.A1_LOJA = SF2.F2_LOJA    "
    cSql += "                               AND SA1.D_E_L_E_T_ = ' '" 
    cSql += "           LEFT JOIN " + RetSqlName("SC5") + " SC5 ON SC5.C5_FILIAL = SF2.F2_FILIAL" 
    cSql += "                               AND SC5.C5_NUM = (SELECT TOP(1) D2_PEDIDO "
    cSql += "                                                   FROM " + RetSqlName("SD2")
    cSql += "                                                  WHERE D2_FILIAL  = SF2.F2_FILIAL "
    cSql += "                                                    AND D2_DOC     = SF2.F2_DOC "
    cSql += "                                                    AND D2_SERIE   = SF2.F2_SERIE"
    cSql += "                                                    AND D2_CLIENTE = SF2.F2_CLIENTE" 
    cSql += "                                                    AND D2_LOJA    = SF2.F2_LOJA "
    cSql += "                                                    AND D_E_L_E_T_ = ' ')"
    cSql += "           LEFT JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_COD =   (SELECT TOP(1) D2_COD"
    cSql += "                                                                        FROM " + RetSqlName("SD2")
    cSql += "                                                                       WHERE D2_FILIAL  = SF2.F2_FILIAL "
    cSql += "                                                                         AND D2_DOC     = SF2.F2_DOC "
    cSql += "                                                                         AND D2_SERIE   = SF2.F2_SERIE"
    cSql += "                                                                         AND D2_CLIENTE = SF2.F2_CLIENTE "
    cSql += "                                                                         AND D2_LOJA    = SF2.F2_LOJA "
    cSql += "                                                                         AND D_E_L_E_T_ = ' ')"
    cSql += "                                                    AND SB1.D_E_L_E_T_ = ' ' "
    cSql += " WHERE SF2.F2_FILIAL   = '"  + Alltrim(xFilial("SF2")) + "'"
    cSql += "   AND SF2.F2_SERIE    = '"  + Alltrim(cPrefixo)       + "'"
    cSql += "   AND SF2.F2_DOC BETWEEN '" + Alltrim(cTituloDe) + "' AND '" + Alltrim(cTituloAte) + "'"
    cSql += "   AND SF2.D_E_L_E_T_  = ''"
    
    cSql := ChangeQuery( cSql )
    DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE1", .T., .T. )

    If T_SE1->( EOF() )
       If lWs
         ConOut("Titulo nao encontrado. Pode ter sido deletado da SE1.")
       Else 
          MsgAlert("Não existem dados a serem visualizados para esses parâmetros, ou título sem portador. Verifique!", "ATENÇÃO!")
      EndIf
      Return("")
    Endif

    aFatura := {}

    T_SE1->( DbGoTop() )
	
   cSenha := LEFT(T_SE1->A1_CGC, 6)

	//While T_SE1->(!EOF()) // imprime somente a nota posicionada

      If Empty(Alltrim(T_SE1->E1_NUM))

         // Pesquisa a descrição da Natureza
         DbSelectArea("SED")
         DbSetOrder(1)
         If DbSeek( xFilial("SED") + T_SE1->C5_NATUREZ)
            _NomeNatureza := SED->ED_DESCRIC
         Else  
            _NomeNatureza := ""
         Endif 

         aAdd(aFatura, { T_SE1->F2_FILIAL  ,; // 01 - Filial
                         T_SE1->F2_SERIE   ,; // 02 - Prefixo
                         T_SE1->F2_DOC     ,; // 03 - Numero do Título
                         T_SE1->F2_CLIENTE ,; // 04 - Cliente
                         T_SE1->F2_LOJA    ,; // 05 - Loja do Cliente
                         T_SE1->A1_NOME    ,; // 06 - Nome do Cliente
                         T_SE1->A1_END     ,; // 07 - Endereço do Cliente
                         T_SE1->A1_NR_END  ,; // 08 - Número do endereço do Cliente
                         T_SE1->A1_BAIRRO  ,; // 09 - Bairro do cliente
                         T_SE1->A1_COMPLEM ,; // 10 - Complemento do endereço do Cliente
                         T_SE1->A1_EST     ,; // 11 - Estado Município
                         T_SE1->A1_CEP     ,; // 12 - Cep
                         T_SE1->A1_MUN     ,; // 13 - Nome do Município
                         T_SE1->A1_DDD     ,; // 14 - DDD
                         T_SE1->A1_TEL     ,; // 15 - Telefone
                         T_SE1->A1_CGC     ,; // 16 - CNPJ/CPF
                         T_SE1->A1_EMAIL   ,; // 17 - Email do Cliente
                         T_SE1->F2_VALBRUT ,; // 18 - Valor do Título
                         T_SE1->F2_VALBRUT ,; // 19 - Saldo do Título
                         T_SE1->F2_EMISSAO ,; // 20 - Data Emissão do Título
                         ""                ,; // 21 - Vencimento do Título
                         ""                ,; // 22 - Data da Baixa
                         T_SE1->C5_NATUREZ ,; // 23 - Código da Natureza do Contas a Receber
                         _NomeNatureza     ,; // 24 - Descrição da Natureza do Contas a Receber 
                         T_SE1->C5_NUM     ,; // 25 - Nº do Pedido de Venda
                         ""                ,; // 26 - Nº da Parcela
                         T_SE1->Z1_BANCO   ,; // 27 - Nº do Portador 
                         ""                ,; // 28 - Tipo dp Título
                         T_SE1->C5_OBSNFSE ,; // 29 - Mensagem de Observação
                         T_SE1->B1_PPIS    ,; // 30 - % do PIS
                         T_SE1->B1_PCOFINS ,; // 31 - % do COFINS
                         T_SE1->E1_ZENFMRC ,; // 32 - Forma de pagamento do cliente
                         T_SE1->C5_AMARRA  ,; // 33 - Amarração do pedido
                         T_SE1->C5_INVOICE }) // 34 - Invoice Chargify 

      Else

         // Pesquisa a descrição da Natureza
         DbSelectArea("SED")
         DbSetOrder(1)
         If DbSeek( xFilial("SED") + T_SE1->E1_NATUREZ)
            _NomeNatureza := SED->ED_DESCRIC
         Else  
            _NomeNatureza := ""
         Endif 

         aAdd(aFatura, { T_SE1->E1_FILORIG ,; // 01 - Filial
                         T_SE1->E1_PREFIXO ,; // 02 - Prefixo
                         T_SE1->E1_NUM     ,; // 03 - Numero do Título
                         T_SE1->E1_CLIENTE ,; // 04 - Cliente
                         T_SE1->E1_LOJA    ,; // 05 - Loja do Cliente
                         T_SE1->A1_NOME    ,; // 06 - Nome do Cliente
                         T_SE1->A1_END     ,; // 07 - Endereço do Cliente
                         T_SE1->A1_NR_END  ,; // 08 - Número do endereço do Cliente
                         T_SE1->A1_BAIRRO  ,; // 09 - Bairro do cliente
                         T_SE1->A1_COMPLEM ,; // 10 - Complemento do endereço do Cliente
                         T_SE1->A1_EST     ,; // 11 - Estado Município
                         T_SE1->A1_CEP     ,; // 12 - Cep
                         T_SE1->A1_MUN     ,; // 13 - Nome do Município
                         T_SE1->A1_DDD     ,; // 14 - DDD
                         T_SE1->A1_TEL     ,; // 15 - Telefone
                         T_SE1->A1_CGC     ,; // 16 - CNPJ/CPF
                         T_SE1->A1_EMAIL   ,; // 17 - Email do Cliente
                         T_SE1->E1_VALOR   ,; // 18 - Valor do Título
                         T_SE1->E1_SALDO   ,; // 19 - Saldo do Título
                         T_SE1->E1_EMISSAO ,; // 20 - Data Emissão do Título
                         T_SE1->E1_VENCTO  ,; // 21 - Vencimento do Título
                         T_SE1->E1_BAIXA   ,; // 22 - Data da Baixa
                         T_SE1->E1_NATUREZ ,; // 23 - Código da Natureza do Contas a Receber
                         _NomeNatureza     ,; // 24 - Descrição da Natureza do Contas a Receber 
                         T_SE1->E1_PEDIDO  ,; // 25 - Nº do Pedido de Venda
                         T_SE1->E1_PARCELA ,; // 26 - Nº da Parcela
                         T_SE1->Z1_BANCO   ,; // 27 - Nº do Portador 
                         T_SE1->E1_TIPO    ,; // 28 - Tipo dp Título
                         T_SE1->C5_OBSNFSE ,; // 29 - Mensagem de Observação
                         T_SE1->B1_PPIS    ,; // 30 - % do PIS
                         T_SE1->B1_PCOFINS ,; // 31 - % do COFINS
                         T_SE1->E1_ZENFMRC ,; // 32 - Forma de pagamento do cliente
                         T_SE1->C5_AMARRA  ,; // 33 - Amarração do pedido
                         T_SE1->C5_INVOICE }) // 34 - Invoice Chargify 

      Endif

      T_SE1->( DbSkip() )
       
   //Enddo   

   // Se existem dados pesquisado, envia para a função que imprime as faturas
   If Len(aFatura) <> 0
      FATImpFATU()   
   Endif

    If lws
       lPreview := .T.
	Endif   

	If lPreview
    	oPrint:Preview()
	EndIf                      
	
   If nSenha == 1
	   cCmdExec := "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe " + 'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename + ".rel PDF_WITH_PASSWORD " 
	   ShellExecute( "Open", "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe",  'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename +".rel PDF_WITH_PASSWORD " ,"D:\01", 1 )
	ElseIf nSenha == 2
	   cCmdExec := "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe " + 'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename + ".rel PDF_WITH_PASSWORD " + cSenha 
	   ShellExecute( "Open", "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe",  'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename +".rel PDF_WITH_PASSWORD " + cSenha ,"D:\01", 1 )                    
	EndIf

	FreeObj(oPrint)
	oPrint := Nil
	
	If lWs
	   Return cFilename 
	EndIf 

Return (cFilename)

Static Function FATImpFATU()

   MsgRun("Aguarde! Gerando Impressão das Faturas ...", "Impressão de Faturas",{|| xFATImpFATU() })

Return

Static Function xFATImpFATU()

	 //Local nDespesas	:= 0
	 //Local nValorSer := 0 
	 //Local nPercTFed := 0
	 //Local nPercTMun := 0  	
	 Local aArea       := GetArea()
	 Local nI          := 0
	 Local nLin        := 0
    Local nContar     := 0
    Local aMemo       := {}
    Local nColuna     := 100
    Local nAteDez     := 0
    Local nLaco       := 0
    Local nDescSer01  := ""
    Local nDescSer02  := ""
    Local nDescSer03  := ""
    Local nDescSer04  := ""
    Local nDescSer05  := ""                        
    Local nDescSer06  := ""
    Local nDescSer07  := ""
    Local nDescSer08  := ""
    Local nDescSer09  := ""
    Local nDescSer10  := ""                        
    Local nDescSer11  := ""                        
    Local nDescSer12  := ""                        
    Local nDescSer13  := ""                        
    Local nDescSer14  := ""                        
    Local nDescSer15  := ""
    Local nDescSer16  := ""                        
    Local nDescSer17  := ""                        
    Local nDescSer18  := ""                        
    Local nDescSer19  := ""                        
    Local nDescSer20  := ""                        

    For nContar = 1 to Len(aFatura)

   	  // Desconsidera títulos que ainda não foram associados a um portador (CBanco)
        //If Empty(Alltrim(aFatura[nContar,27]))
        //   Loop
        //Endif   
       
        oPrint:StartPage()   // Inicia uma nova página

        // Mascara geral 0050,0180,3600,2300) // Quadro Grande
	    // oPrint:Box  (nLin + 0050,0130,nLin + 2970,2280) // Quadro Grande nfs
        oPrint:Box  (nLin + 0050,090,nLin + 2970,2310) // Quadro Grande nfs
		
	    //oPrint:Box  (nLin + 0100,0200,nLin + 0300,2300) // Dados da NFSE
   	    oFontTitulo := TFont():New("Arial"         ,9, 20,.T.,.T.,5,.T.,5,.T.,.F.)

	    // Imprime os dados da Empresa Zenvia
	    oPrint:Say (nLin + 0100,0100, Alltrim(SM0->M0_NOMECOM),oFont14n)
	    oPrint:Say (nLin + 0140,0100, "CNPJ: " + Transform(SM0->M0_CGC, '@R 99.999.999/9999-99')  + "   " + ;
                                     "Insc. Municipal: " + Alltrim(SM0->M0_INSCM), oFont12)
	    oPrint:Say (nLin + 0180,0100, Alltrim(SM0->M0_ENDENT)  + " - " + Alltrim(SM0->M0_COMPCOB), oFont12)
	    oPrint:Say (nLin + 0220,0100, Alltrim(SM0->M0_BAIRCOB) + ", "  + ;
                                     Alltrim(SM0->M0_CIDCOB)  + ", "  + ;
                                     Alltrim(SM0->M0_ESTCOB)  + ", "  + ;
                                     Transform(SM0->M0_CEPENT, '@R 99999-999'), oFont12)
	    oPrint:Say (nLin + 0260,0100, "Telefone: " + Transform(Alltrim(SM0->M0_TEL), '@R (99)9999-9999') + "     " + ;
                                     "E-mail: "   + "atendimento@zenvia.com" ,oFont12)

        // Imprime linha vertical para separar os dados da Zenvia dos dados do Nº da Fatura
        oPrint:Box (nLin + 0050, 1350, nLin + 0287, 1350)    

        // Imprime a inscrição FATURA
        oPrint:Say (nLin + 0100, 1510, "FATURA", oFont14n)
        oPrint:Say (nLin + 0190, 1480, PADR(Alltrim(aFatura[nContar,03]),10), oFont16n)

        // Imprime a linha horizontal para separa o quadro da Série da Fatura
        oPrint:Box (nLin + 0220, 1350, nLin + 0220, 1800)    

        // Imprime o Prefixo do Título
        oPrint:Say (nLin + 0265, 1540, PADR(Alltrim(aFatura[nContar,02]),10), oFont16n)

       // Imprime linha vertical para separar os dados da Fatura da Logomarca da Zenvia
       oPrint:Box (nLin + 0050, 1800, nLin + 0287, 1800)    

	   // Imprime a Logomarca da Zenvia
       oPrint:SayBitmap(nLin + 0100,1890, GetSrvProfString("Startpath","") + "LOGO_ZENVIA.PNG" ,300,150)

       // Imprime a linha horizontal separando o cabeçalho
	   oPrint:Box (nLin + 290, 090, nLin + 290, 2310)

       // Imprime dados do Tomador do(s) Serviço(s)
       oPrint:Say (nLin + 330, 100, "Tomador do(s) Serviço(s)", oFont14n)

       // Imprime os dados cadastrais do Tomador do(s) Serviço(s)
       If Len(Alltrim(aFatura[nContar,16])) == 14 
          oPrint:Say (nLin + 400, 0100, "CNPJ/CPF: " + Transform(aFatura[nContar,16], "@R 99.999.999/9999-99"), oFont12)
       Else
          oPrint:Say (nLin + 400, 0100, "CNPJ/CPF: " + Transform(aFatura[nContar,16], "@R 999.999.999-99"), oFont12)
       Endif             
       
       oPrint:Say (nLin + 440, 0100, "DESTINATÁRIO: " + Alltrim(aFatura[nContar,06]), oFont12)
       
       _Endereco := Alltrim(aFatura[nContar,07])                                                       + ;
                    IIF(Empty(Alltrim(aFatura[nContar,08])), "", ", "  + Alltrim(aFatura[nContar,08])) + ;
                    IIF(Empty(Alltrim(aFatura[nContar,10])), "", " - " + Alltrim(aFatura[nContar,10]))
       
       oPrint:Say (nLin + 480, 0100, "ENDEREÇO: " + _Endereco, oFont12)
       oPrint:Say (nLin + 520, 0100, "CEP: " + Transform(aFatura[nContar,12], "@R 99.999-999"), oFont12)
       oPrint:Say (nLin + 560, 0100, "Telefone: " + IIF(Empty(Alltrim(aFatura[nContar,14])), "", "(" + Alltrim(aFatura[nContar,14]) + ")") + ;    
                                                " " + Alltrim(aFatura[nContar,15]), oFont12)

       oPrint:Say (nLin + 440, 1350, "BAIRRO: "    + Alltrim(aFatura[nContar,09]), oFont12)
       oPrint:Say (nLin + 480, 1350, "MUNICÍPIO: " + Alltrim(aFatura[nContar,13]), oFont12)
       oPrint:Say (nLin + 520, 1350, "ESTADO: "    + Alltrim(aFatura[nContar,11]), oFont12)
       oPrint:Say (nLin + 560, 1350, "E-MAIL: "    + Alltrim(aFatura[nContar,17]), oFont12)

       // Imprime a linha horizontal que separa o quadro do tomador do(s) Serviço(s)
       oPrint:Box (nLin + 600, 090, nLin + 600, 2310)

       // Imprime quadro Local, Natureza, CFOP ...
       oPrint:Box (nLin + 600, 0300, nLin + 722, 0300)
       oPrint:Box (nLin + 600, 1200, nLin + 722, 1200)
       oPrint:Box (nLin + 600, 1500, nLin + 722, 1500)
       oPrint:Box (nLin + 600, 1870, nLin + 722, 1870)

       // Imprime o títulos da linha
       oPrint:Say (nLin + 640, 0160, "LOCAL"                , oFont12)
       oPrint:Say (nLin + 640, 0335, "NATUREZA DA PRESTAÇÃO", oFont12)
       oPrint:Say (nLin + 640, 1280, "CÓDIGO"               , oFont12)
       oPrint:Say (nLin + 640, 1600, "DATA EMISSÃO"         , oFont12)
       oPrint:Say (nLin + 640, 1950, "VENCIMENTO"           , oFont12)

       // Pesquisa dados do pedido de venda para impressão
       If Select("T_SC6") > 0
          T_SC6->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT C6_TES    ,"
       cSql += "       C6_CF     ,"
       cSql += "       C6_PRODUTO,"
       cSql += "       C6_DESCRI ,"
       cSql += "       SUM(C6_QTDVEN) AS C6_QTDVEN,"
       cSql += "       SUM(C6_PRCVEN) AS C6_PRCVEN,"
       cSql += "       SUM(C6_VALOR) AS C6_VALOR   "
       cSql += "  FROM " + RetSqlName("SC6")
       cSql += " WHERE C6_FILIAL  = '" + Alltrim(aFatura[nContar,01]) + "'"
       cSql += "   AND C6_NUM     = '" + Alltrim(aFatura[nContar,25]) + "'"
       cSql += "   AND D_E_L_E_T_ = ''"
       cSql += " GROUP BY C6_TES,  C6_CF, C6_PRODUTO, C6_DESCRI"

       cSql := ChangeQuery( cSql )
       DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SC6", .T., .T. )

       _Emissao    := Substr(aFatura[nContar,20],07,02) + "/" + Substr(aFatura[nContar,20],05,02) +"/" + Substr(aFatura[nContar,20],01,04)  
       
       If Empty(Alltrim(aFatura[nContar,21]))
          _Vencimento := ""
       Else   
          _Vencimento := Substr(aFatura[nContar,21],07,02) + "/" + Substr(aFatura[nContar,21],05,02) +"/" + Substr(aFatura[nContar,21],01,04)
       Endif

       // Imprime o conteúdo na linha do LOCAL ...
       oPrint:Say (nLin + 700, 0180, aFatura[nContar,11]         , oFont12n)
       oPrint:Say (nLin + 700, 0335, Alltrim(aFatura[nContar,24]), oFont12n)    
       oPrint:Say (nLin + 700, 1295, T_SC6->C6_CF                , oFont12n)        
       oPrint:Say (nLin + 700, 1640, _Emissao                    , oFont12n)        
       oPrint:Say (nLin + 700, 1990, _Vencimento                 , oFont12n)        

       // Pesquisa dados da nota fiscal
       If Select("T_SF2") > 0
          T_SF2->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT F2_BASEISS,"
       cSql += "       F2_VALPIS ,"
       cSql += "       F2_VALCOFI,"
       cSql += "       F2_DESCONT,"
       cSql += "       F2_VALBRUT,"
       cSql += "      (F2_VALBRUT + F2_DESCONT) AS TOTAL_BRUTO,"
       cSql += "       F2_BASIMP5,"
       cSql += "       F2_BASIMP6,"
       cSql += "       F2_VALIMP5,"
       cSql += "       F2_VALIMP6 "
       cSql += "  FROM " + RetSqlName("SF2") 
       cSql += " WHERE F2_FILIAL  = '" + Alltrim(aFatura[nContar,01]) + "'"
       cSql += "   AND F2_DOC     = '" + Alltrim(aFatura[nContar,03]) + "'"
       cSql += "   AND F2_SERIE   = '" + Alltrim(aFatura[nContar,02]) + "'"
       cSql += "   AND D_E_L_E_T_ = ''"

       cSql := ChangeQuery( cSql )
       DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SF2", .T., .T. )
      
       // Imprime linha horizontal separando o cabeçalho do LOCAL .. dos dados
       oPrint:Box (nLin + 665, 090, nLin + 665, 2310)    
       oPrint:Box (nLin + 722, 090, nLin + 722, 2310)    

       oPrint:Say (nLin + 752, 0100, "Não incidência ICMS (Art. 2° da Lei Complementar 87/96 e Art. 1° do RICMS/SP)", oFont99)
       oPrint:Say (nLin + 782, 0100, "Não incidência ISS (Art. 1° da Lei Complementar 116/03 combinado com a Lista Anexa e Art. 1° do RISS/SP - Aprovado pelo Decreto Municipal nº 53.151/2012", oFont99)
       oPrint:Say (nLin + 812, 0100, "Não sujeito às retenções federais (Art. 30 da Lei Complementar 10.833/03 e Art. 714 do RIR 2018)", oFont99)

       nValAproximado := Round((T_SF2->F2_VALBRUT * 9.25) / 100,2)
       oPrint:Say (nLin + 842, 0100, "VALOR APROXIMADO DO(S) IMPOSTO(S): " + ;
                                     Alltrim(Transform(nValAproximado,"@E 999,999,999.99")) + ;
                                     "(9,25%) FEDERAL", oFont99)

       oPrint:Say (nLin + 872, 0100, "SERVIÇOS DE VALOR ADICIONADO", oFont99n)

       // Imprime a linha separadora das Observações legais dos totais da Fatura
       oPrint:Box (nLin + 900, 090, nLin + 900, 2310)    
       
       // Imprime as linhas verticais do quadro de Totais da Fatura 
       oPrint:Box (nLin + 900 ,  620, nLin + 1180,  620)    
       oPrint:Box (nLin + 900 , 1870, nLin + 1240, 1870)    
       oPrint:Box (nLin + 1060,  980, nLin + 1180, 980)
       oPrint:Box (nLin + 1060, 1360, nLin + 1240, 1360)

       // Imprime o cabeçalho dos produtos dos serviços
       oPrint:Say (nLin + 950, 0300, "Quantidade"                    , oFont12)
       oPrint:Say (nLin + 950, 1000, "Discriminação do(s) Serviço(s)", oFont12)
       oPrint:Say (nLin + 950, 1950, "Valor Total"                   , oFont12)

       // Imprime a linha logo abaixo da descrição Quantidade ...
       oPrint:Box (nLin + 980, 090, nLin + 980, 2310)

       // Imprime os valores dos serviços
       oPrint:Say (nLin + 1030, 0260, Transform(T_SC6->C6_QTDVEN, "@E 9999999"), oFont12n)
       oPrint:Say (nLin + 1030, 0650, T_SC6->C6_DESCRI, oFont12n)
       oPrint:Say (nLin + 1030, 1920, "R$ " + Transform(T_SF2->F2_VALBRUT, "@E 999,999,999.99"), oFont12n)

       // Imprime linha logo abaixo da quantidade ...
       oPrint:Box (nLin + 1060, 090, nLin + 1060, 2310)

       // Imprime linha horizonta de separação do quadro de produtos de serviços prestados e totais da fatura
//       oPrint:Box (nLin + 1460, 090, nLin + 1460, 2310)
       // 1210

       // Imprime o cabeçalho dos totais da fatira
       oPrint:Say (nLin + 1095, 0150, "BASE DE CÁLCULO PIS/COFINS"                                 , oFont12)
       oPrint:Say (nLin + 1095, 0750, "PIS "    + Transform(aFatura[nContar,30], "@E 999.99") + "%", oFont12)
       oPrint:Say (nLin + 1095, 1080, "COFINS " + Transform(aFatura[nContar,31], "@E 999.99") + "%", oFont12)
       oPrint:Say (nLin + 1095, 1410, "Valor dos Serviços:"                                        , oFont12)
       oPrint:Say (nLin + 1095, 1920, "R$ " + Transform(T_SF2->TOTAL_BRUTO, "@E 999,999,999.99")   , oFont12)

       // Imprime linha logo abaixo da Base de Cálculo ...
       oPrint:Box (nLin + 1120, 090, nLin + 1120, 2310)

       // Imprime valores da fatura
       oPrint:Say (nLin + 1155, 0300, Transform(T_SF2->F2_BASIMP5, "@E 999,999,999.99"), oFont12)
       oPrint:Say (nLin + 1155, 0750, Transform(T_SF2->F2_VALIMP6, "@E 999,999,999.99"), oFont12)
       oPrint:Say (nLin + 1155, 1080, Transform(T_SF2->F2_VALIMP5, "@E 999,999,999.99"), oFont12)
       oPrint:Say (nLin + 1155, 1410, "Descontos Incondicionais:" , oFont12)
       oPrint:Say (nLin + 1155, 1920, "R$ " + Transform(T_SF2->F2_DESCONT, "@E 999,999,999.99"), oFont12)

       // Imprime linha logo abaixo dos valores da Base de Cálculo ...
       oPrint:Box (nLin + 1180, 090, nLin + 1180, 2310)
       
       // Imprime o valor total da fatura
       oPrint:Say (nLin + 1215, 1410, "Valor Total da Fatura:"    , oFont12n)
       oPrint:Say (nLin + 1215, 1920, "R$ " + Transform(T_SF2->F2_VALBRUT, "@E 999,999,999.99"), oFont12)

       // Imprime linha abaixo do valor total finalizando o quadro de Valores da Fatura
       oPrint:Box (nLin + 1240, 090, nLin + 1240, 2310)

      // Imprime dados dos Serviços do campo de Observaçõs para NF do pedido de venda

   	// Quebra as linhas das observações do quadro de discriminação em um array
		If !Empty(Alltrim(aFatura[nContar,29]))
			aMemo := StrTokArr(aFatura[nContar,29], Chr(10))
		EndIf

      nColuna := 100
      nAteDez := 0
      nLaco   := 0

      nDescSer01 := ""
      nDescSer02 := ""
      nDescSer03 := ""
      nDescSer04 := ""
      nDescSer05 := ""                        
      nDescSer06 := ""
      nDescSer07 := ""
      nDescSer08 := ""
      nDescSer09 := ""
      nDescSer10 := ""                        
      nDescSer11 := ""                        
      nDescSer12 := ""                        
      nDescSer13 := ""                        
      nDescSer14 := ""                        
      nDescSer15 := ""
      nDescSer16 := ""                        
      nDescSer17 := ""                        
      nDescSer18 := ""                        
      nDescSer19 := ""                        
      nDescSer20 := ""                        

      // Imprime informações do par dessa SVA
		IIF( Select('T_RSP')  !=0, T_RSP->(DbCLoseArea()  ), ) // Verifica se pode desbloquear a conta
		cSQL := "SELECT E1_PREFIXO,E1_NUM,E1_NFELETR,E1_VALOR FROM "+RetSqlName("SC5") + " C5 INNER JOIN "
		cSQL += RetSqlName("SE1")+" E1 ON C5.C5_NUM = E1.E1_PEDIDO AND C5.C5_NOTA = E1.E1_NUM AND C5.C5_SERIE = E1.E1_PREFIXO "
      
      If Empty(aFatura[nContar,34]) // Busca o par SVA para CRM 
		   cSQL += "WHERE C5.C5_AMARRA = '" + aFatura[nContar,33] + "' AND (C5.C5_SERIE = 'RSP' OR C5.C5_SERIE = 'SU1') "
		Else 
         cSQL += "WHERE C5.C5_INVOICE = '" + aFatura[nContar,34] + "' AND (C5.C5_SERIE = 'RSP' OR C5.C5_SERIE = 'SU1') "
      EndIf 
         
      cSQL += "AND C5.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' '"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), "T_RSP", .T., .T. )

		If !Empty(T_RSP->E1_NFELETR) .AND. T_RSP->E1_PREFIXO == 'RSP' // Nota normal
			oPrint:Say (nLin + 1270, 0100, 'Complemento da Fatura SVA = NFS Nº' + AllTrim(T_RSP->E1_NFELETR) + ' - No Valor de R$' + Alltrim(Transform(T_RSP->E1_VALOR,"@E 999,999,999.99")), oFont99)
		ElseIf T_RSP->E1_PREFIXO == 'SU1' // Substituição
         oPrint:Say (nLin + 1270, 0100, 'Complemento da Fatura SVA = NFS Nº' + AllTrim(T_RSP->E1_NUM) + ' - No Valor de R$' + Alltrim(Transform(T_RSP->E1_VALOR,"@E 999,999,999.99")), oFont99)
      EndIf 

      T_RSP->(dbCloseArea())

      For nLaco = 1 to Len(aMemo)

          __String := Strtran(amemo[nLaco], CHR(13), "")  

          If Len(Alltrim(__String)) <= 165

             nAteDez += 1

             If nAteDez > 20
                Exit
             Endif

             J := Strzero(nAteDez,2)

             nDescSer&j := __String

          Else

             // Carrega a primeira parte da String
             nAteDez += 1

             If nAteDez > 20
                Exit
             Endif

             J := Strzero(nAteDez,2)

             __TotalLetras := Len(Alltrim(__String))

             nDescSer&j := Substr(__String,001,165)

             // Carrega a Segunda parte da String
             nAteDez += 1

             If nAteDez > 20
                Exit
             Endif

             J := Strzero(nAteDez,2)
             
             nDescSer&j := Substr(__String,166, __TotalLetras - 165)
           
           Endif
      
      Next nLaco                

      // Pesquisa os produtos (Quantidade e preço unitário a serem impressos)
      If Select("T_SD2") > 0
         T_SD2->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT SD2.D2_FILIAL,"
      cSql += "       SD2.D2_COD   ,"
      cSql += "       SB1.B1_DESC  ,"
      cSql += "       SD2.D2_QUANT ,"
      cSql += "       SD2.D2_PRCVEN "
      cSql += "  FROM " + RetSqlName("SD2") + " SD2, "
      cSql += "       " + RetSqlName("SB1") + " SB1  "
      cSql += " WHERE SD2.D2_FILIAL  = '" + Alltrim(aFatura[nContar,01]) + "'"
      cSql += "   AND SD2.D2_DOC     = '" + Alltrim(aFatura[nContar,03]) + "'"
      cSql += "   AND SD2.D2_SERIE   = '" + Alltrim(aFatura[nContar,02]) + "'"
      cSql += "   AND SD2.D2_CLIENTE = '" + Alltrim(aFatura[nContar,04]) + "'"
      cSql += "   AND SD2.D2_LOJA    = '" + Alltrim(aFatura[nContar,05]) + "'"
      cSql += "   AND SD2.D_E_L_E_T_ = ''"
      cSql += "   AND SB1.B1_COD     = SD2.D2_COD"
      cSql += "   AND SB1.D_E_L_E_T_ = ''"     

      cSql := ChangeQuery( cSql )
      DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SD2", .T., .T. )
 
      T_SD2->( DbGoTop() )

      WHILE !T_SD2->( EOF() )

         // Localiza a linha vazia
         If Empty(aFatura[nContar,34])
            For nI = 1 to 18
                j := Strzero(nI,2)
                If Empty(Alltrim(nDescSer&j))
                   nDescSer&j := 'Qtd: ' + AllTrim(Str(T_SD2->D2_QUANT)) + " - " + cNomePrd + "  Vlr Unit. " + Alltrim(Str(T_SD2->D2_PRCVEN))
                   Exit
                Endif
            Next nI    
         EndIf 

          T_SD2->( DbSkip() )

      ENDDO

      oPrint:Say (nLin + 1300, 0100, nDescSer01, oFont99)
      oPrint:Say (nLin + 1330, 0100, nDescSer02, oFont99)
      oPrint:Say (nLin + 1360, 0100, nDescSer03, oFont99)
      oPrint:Say (nLin + 1390, 0100, nDescSer04, oFont99)
      oPrint:Say (nLin + 1420, 0100, nDescSer05, oFont99)
      oPrint:Say (nLin + 1450, 0100, nDescSer06, oFont99)
      oPrint:Say (nLin + 1480, 0100, nDescSer07, oFont99)
      oPrint:Say (nLin + 1510, 0100, nDescSer08, oFont99)
      oPrint:Say (nLin + 1540, 0100, nDescSer09, oFont99)
      oPrint:Say (nLin + 1570, 0100, nDescSer10, oFont99)
      oPrint:Say (nLin + 1600, 0100, nDescSer11, oFont99)
      oPrint:Say (nLin + 1630, 0100, nDescSer12, oFont99)
      oPrint:Say (nLin + 1660, 0100, nDescSer13, oFont99)
      oPrint:Say (nLin + 1690, 0100, nDescSer14, oFont99)
      oPrint:Say (nLin + 1720, 0100, nDescSer15, oFont99)
      oPrint:Say (nLin + 1750, 0100, nDescSer16, oFont99)
      oPrint:Say (nLin + 1780, 0100, nDescSer17, oFont99)
      oPrint:Say (nLin + 1810, 0100, nDescSer18, oFont99)

      // Imprime linha abaixo da descrição dos serviços antes do boleto bancário
      oPrint:Box (nLin + 1840, 090, nLin + 1840, 2310)

      // Incluído teste para verificar se é necessário que seja impresso o boleto na Fatura.
      // Se o E1_PREFIXO = BOL e E1_TIPO = BOL, não deve ser impresso o boleto na fatura
      If Alltrim(aFatura[nContar,02]) == 'SVA' .AND. Alltrim(aFatura[nContar,32]) == '1' // Forma de pagamento Boleto

         // Envia para o programa que imprime o Boleto bancário
         DO Case
            // Banco Itaú
            Case aFatura[nContar,27] == "341"
                 U_BOL_ITAU_ZENVIA(oPrint,aFatura[nContar,03], aFatura[nContar,02], aFatura[nContar,26], (nLin + 1950))  // 1800
            // Banco Santander
            Case aFatura[nContar,27] == "033" .OR. aFatura[nContar,27] == "655"
                 U_BOL_SANT_ZENVIA(oPrint,aFatura[nContar,03], aFatura[nContar,02], aFatura[nContar,26], (nLin + 1950))
            // Banco Caixa federal
            Case aFatura[nContar,27] == "104"
                 U_BOL_CAIXA_ZENVIA(oPrint,aFatura[nContar,03], aFatura[nContar,02], aFatura[nContar,26], (nLin + 1950))
            // Banco do Brasil
            Case aFatura[nContar,27] == "001"
                 U_BOL_BRASIL_ZENVIA(oPrint,aFatura[nContar,03], aFatura[nContar,02], aFatura[nContar,26], (nLin + 1950))
         EndCase
      Endif

      // Visualiza a Nota Fiscal		
      oPRINT:ENDPAGE()

   Next nContar

   RestArea(aArea)

Return Nil
