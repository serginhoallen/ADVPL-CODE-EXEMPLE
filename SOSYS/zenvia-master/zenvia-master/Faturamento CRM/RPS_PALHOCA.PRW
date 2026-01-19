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
// Referencia: RPS_PALHOCA.PRW                                                     *
// Parâmetros: Nenhum                                                              *
// Tipo......: (X) Programa  ( ) Gatilho  (  ) Ponto de Entrada                    *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 03/12/2020                                                          *
// Objetivo..: Programa que imprime o RPS da unidade de Palhoça (SC) Zenvia.       *
// Parâmetros: kDocDe    - Documento inicial a ser pesquisado                      *
//             kDocAte   - Documento final a ser pesquisado                        *
//             kSerie    - Série do documento a ser pesquisado                     *
//**********************************************************************************

User Function RPS_PALHOCA(cDoc, cSerie, lWs)

	Private cPerg     := 'IMPNFSE'
	Private cCadastro := OemToAnsi( 'Impressão da Nota Fiscal de Serviço - Palhoça/SC' )
	Private aSays     := {}
	Private aButtons  := {}
	Private nOpca     := 0
	Private cForValid := ''
	Private lInterface:= .T.
	Private nQuant :=0
	Private nI     :=0
	Private nJ     :=0
	Private cNota:= "" 
	
	DEFAULT cDoc:=""
	DEFAULT cSerie:=""
	DEFAULT lWs:=.F.
	
	If FunName()=="FISA022"
		cDoc:=""
		cSerie:=""
		lWs:=.F.
	EndIf
	
	PutSx1( "FZENVIA","01","TITULO INICIAL"		,"","","mv_ch1","C",09,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","")
	PutSx1( "IMPNFSE","02","TITULO FINAL"		,"","","mv_ch2","C",09,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","")
	PutSx1( "IMPNFSE","03","PREFIXO"	     	,"","","mv_ch3","C",03,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","")
 	
	Pergunte( cPerg, .F. )
	
	aAdd( aSays, OemToAnsi( 'Este programa tem como objetivo imprimir a' ) )
	aAdd( aSays, OemToAnsi( 'Nota Fiscal de Serviço Eletrônica - RPS - Palhoça/SC' ) )
	
	aAdd( aButtons, { 5, .t., {|| Pergunte( cPerg, .t. ) } } )
	aAdd( aButtons, { 1, .t., {|o| nOpca := 1, If( gpconfOK(), FechaBatch(), nOpca:=0 ) } } )
	aAdd( aButtons, { 2, .t., {|o| FechaBatch() } } )
	
	If empty(cDoc) .AND. empty(cSerie)
		FormBatch( cCadastro, aSays, aButtons )
	Else
		mv_par01:=cDoc
		mv_par02:=cDoc
		mv_par03:=cSerie
	EndIf
	
    // Só permite emitir RPS para as Séries SU1 e RPS
	If AllTrim(mv_par03) == "SU1" .OR. AllTrim(mv_par03) == "RPS" .OR. AllTrim(mv_par03) == "RSP"
	Else
	   MsgAlert("Somente permitido emitir para as Séries SUB e RPS", "Atenção!")
       cNota := ""
	   Return cNota
	Endif   

	If !lWs
		nOpca:=1
	EndIf
	
	If nOpca == 1
		Processa( { |lEnd| ProcC110(lWs,mv_par01,mv_par02,mv_par03) }, cCadastro )
		//ProcC110(.T.,mv_par01,mv_par02,mv_par03)
	EndIf

    If lWs
		cNota := ProcC110(lWs,mv_par01,mv_par02,mv_par03)
		Return cNota 
	EndIf
	
Return

// Processamento da Função                                                                     
Static Function ProcC110(lWs, cDemDE, cDemATE, cPrefixo, cDoc, cSerie)

	Local cSQL := ""
	
	// Imprime o RPS da Unidade de São Paulo   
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
	Private oFont12	   := TFont():New("Arial"         ,9, 12,.T.,.F.,5,.T.,5,.T.,.F.)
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
	
	cFilename 	 := "nota_" + cPrefixo + "_" + cDemDE + "_" + Alltrim(xFilial("SF2"))
	
	If lWs
  	   cLocal := "\workflow\wsfatura\notas\"			
	   MAKEDIR('\workflow')
	   MAKEDIR('\workflow\wsfatura')
	   MAKEDIR('\workflow\wsfatura\notas')
	
	   IF FILE('\workflow\wsfatura\notas\'+StrTran( cFilename, ".rel", "" )+".pdf")
		  If FERASE('\workflow\wsfatura\notas\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
			 conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Else
		     conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Endif
	   EndIf
	Else 
	   cLocal  := "c:\notas\"
	   If !ExistDir( "c:\notas" )
		
	      nRet := MakeDir( "c:\notas" )
			   
	      If nRet != 0
	         Return(.T.)
	      Endif				
	   Endif    
		
	   IF FILE('c:\notas\'+StrTran( cFilename, ".rel", "" )+".pdf")
		  If FERASE('c:\notas\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
			 conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Else
		     conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
		  Endif
	   EndIf
	EndIf
	
	lPreview  := .F.
	
	If !lWs
	   lPreview := .T. 
	EndIf
		
	lAdjustToLegacy := .T.   //.F.
	lDisableSetup   := .T.
	oPrint := FWMSPrinter():New(cFilename, IMP_PDF, lAdjustToLegacy,cLocal , lDisableSetup, , , ,.T.,.F. , ,lPreview, )
	oPrint:SetResolution(72) //Tamanho estipulado para a Danfe
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(0,0,0,0)     
	oPrint:cPathPDF := cLocal // Caso seja utilizada impressão em IMP_PDF 
	cDiretorio := oPrint:cPathPDF
	
	//EndIf
	
	cSQL := " SELECT F2_SERIE,"
	cSQL += " 	     F2_DOC,"
	cSQL += " 	     F2_CLIENTE,"
	cSQL += " 	     F2_LOJA, "
	cSQL += " 	     F2_TOTFED, "
	cSQL += " 	     F2_TOTMUN "
	cSQL += " FROM " + RetSQLName("SF2") 
	cSQL += " WHERE F2_FILIAL = '" + Alltrim(xFilial("SF2")) + "' "
	cSQL += "   AND F2_SERIE  = '" + Alltrim(cPrefixo)       + "' "
	cSQL += "   AND F2_DOC  BETWEEN '" + cDemDE + "' AND '" + cDEMATE + "' " 
	cSQL += "   AND D_E_L_E_T_<>'*' "

    //cSQL := ChangeQuery(cSQL)
 	dbUseArea(.T., "TOPCONN",TCGENQRY(,,cSQL), "TMP01", .F.,.T.)
	
	While TMP01->(!EOF()) 
		cNota := SFImpNFSE('SF2'            ,;
		                   TMP01->F2_SERIE  ,;
		                   TMP01->F2_DOC    ,;
		                   TMP01->F2_CLIENTE,;
		                   TMP01->F2_LOJA   ,;
		                   TMP01->F2_TOTFED ,;
		                   TMP01->F2_TOTMUN)
		TMP01->(dbSkip())
	EndDo
	
	TMP01->(dbCloseArea())
	
	//If lPreview
    oPrint:Preview()
	//EndIf                      
	
	FreeObj(oPrint)
	oPrint := Nil
	
	If lWs
	   Return cFilename 
	EndIf 

Return       

Static Function SFImpNFSE(cOri, cPrefix, cNum, cCliente, cLoja, nTribFed, nTribMun)

	Local nPercTFed := 0
	Local nPercTMun := 0  	
	Local aArea     := GetArea()
	//Local nDespesas	:= 0
	//Local nValorSer := 0 
	//local i         := 0

    Private _oDlg

	// Posiciona no registro da nota fiscal
    dbSelectArea(cOri)                   
	dbSetOrder(2)
	dbSeek(xFilial(cOri) + cCliente + cLoja + cNum + cPrefix)
	
	//If AllTrim(SF2->F2_SERIE) == 'RPS' .OR. AllTrim(SF2->F2_SERIE) == 'SUB'
    If Alltrim(SF2->F2_SERIE) $ ("SUB|RPS|RSP")
		oPrint:StartPage()   // Inicia uma nova página
		nLin  := 0
		nLin2 := 0
		nLin3 := 0

		// Mascara geral 0050,0180,3600,2300) // Quadro Grande
		//oPrint:Box  (nLin + 0050,0090,nLin + 2970,2310) // Quadro Grande nfs
		oPrint:Box  (nLin + 0050,0090,nLin + 0557,2310)

		//oPrint:Box  (nLin + 0100,0200,nLin + 0300,2300) // Dados da NFSE
		oFontTitulo := TFont():New("Arial"         ,9, 20,.T.,.T.,5,.T.,5,.T.,.F.)
		
		// Imprime a Logo da TotalVoice
        oPrint:SayBitmap(0200,0130, GetSrvProfString("Startpath","") + "TOTALVOICE.PNG" ,330,160)
		
        // Pesquisa o número de Autenticidade do RPS para geração do QRCode
        If Select("T_SPED") > 0
           T_SPED->( dbCloseArea() )
        EndIf

        cSql := ""
        cSql := "SELECT ID_ENT   ," 
        cSql += "       NFSE_ID  ,"
        cSql += "       NFSE_PROT "
//      cSql += "  FROM TSS_HML..SPED051" 
        cSql += "  FROM " + Upper(Alltrim(GETMV("ZV_ATSS"))) + "..SPED051" 
        cSql += " WHERE NFSE_ID = '" + "RPS" + Alltrim(SF2->F2_DOC) + "'"
        cSql += "   AND D_E_L_E_T_ = ''"
        cSql += "   AND ID_ENT = (SELECT ID_ENT
//      cSql += "                   FROM TSS_HML..SPED000" 
        cSql += "  FROM " + Upper(Alltrim(GETMV("ZV_ATSS"))) + "..SPED000" 
        cSql += "                  WHERE PARAMETRO    = 'MV_CNPJAUT'"
        cSql += "                    AND CONTEUDO     = '" + ALLTRIM(SM0->M0_CGC) + "'"
        cSql += "                    AND R_E_C_D_E_L_ = ''"

        cSql := ChangeQuery(cSql)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SPED",.T.,.T.)

        If T_SPED->( EOF() )
           _Autenticidade := ""
		Else   
           _Autenticidade := ALLTRIM(T_SPED->NFSE_PROT)
		Endif   

       // Imprime dados do prestador de Serviço
        __Nome_Fantasia := Alltrim(SM0->M0_NOMECOM) 
		__Nome_Empresa  := Alltrim(SM0->M0_NOMECOM)
        __CNPJ          := Transform(SM0->M0_CGC, '@R 99.999.999/9999-99')
		__Endereco      := Alltrim(SM0->M0_ENDENT) + IIF(Empty(Alltrim(SM0->M0_COMPCOB)), "", " - " + Alltrim(SM0->M0_COMPCOB))
        __Bairro        := "CEP: " + Transform(SM0->M0_CEPENT, '@R 99999-999') + " - Bairro: " + Alltrim(SM0->M0_BAIRCOB) 
        __Municipio     := "Município: " + Alltrim(SM0->M0_CIDCOB) + " - " + Alltrim(SM0->M0_ESTCOB)
        __Telefone      := "Telefone: " + Transform(Alltrim(SM0->M0_TEL), '@R (99)9999-9999')
        __Email         := "Email financeiro@totalvoice.com.br"
		__InscMunicipal := "Insc. Municipal: "+ Alltrim(SM0->M0_INSCM) + "    Insc. Estadual: " + Alltrim(SM0->M0_INSC)

		oPrint:Say (nLin + 00105,0520, __Nome_Fantasia, oFont16n)
		oPrint:Say (nLin + 00155,0520, __Nome_Empresa , oFont14)
		oPrint:Say (nLin + 00205,0520, __CNPJ         , oFont14n)
		oPrint:Say (nLin + 00255,0520, __Endereco     , oFont14)
		oPrint:Say (nLin + 00305,0520, __Bairro       , oFont14)
		oPrint:Say (nLin + 00355,0520, __Municipio    , oFont14)
		oPrint:Say (nLin + 00405,0520, __Telefone     , oFont14)
		oPrint:Say (nLin + 00455,0520, __Email        , oFont14)
		oPrint:Say (nLin + 00505,0520, __InscMunicipal, oFont14n)

        // Linha horizontal de separação do cabeçalho
		//oPrint:Box  (nLin + 0555,0090,nLin + 0555,2310) 

        // Imprime a primeira e segunda linha vertical para impressão no nº do Documento
		oPrint:Box  (nLin + 0050,1447,nLin + 0560,1447) 
        oPrint:Box  (nLin + 0305,1450,nLin + 0305,1900) 
		oPrint:Box  (nLin + 0050,1900,nLin + 0560,1900) 

        // Imprime o númro da nota fisca
        oPrint:Say (nLin + 00155,1550, "Número da NFS-e"   , oFont14)        
        oPrint:Say (nLin + 00205,1600, Alltrim(SF2->F2_DOC), oFont16n)        

        // Imprime a situação da Nota Fiscal
        oPrint:Say (nLin + 00405,1600, "Situação"          , oFont14)        
        oPrint:Say (nLin + 00455,1600, "Emitido"           , oFont16n)        

        // Cria o objeto para QRCode
        oPrint:QrCode(nLin + 00425, 1960,"http://sync.nfs-e.net/datacenter/imprime/?" + _Autenticidade, 070)
        
        // Imprime o quadro de Dados de identificação do Tomador do Serviço
		oPrint:Box  (nLin + 0585,0090,nLin + 1490, 2310)  &&1500,2310)

        // Imprime o Título Nota Fiscal Eletrônica de Serviço - NFS-e
        oPrint:Say  (nLin + 0650,0700, "Nota Fiscal de Serviço Eletrônica - NFS-e", oFont18n)        
   
        // Imprime a linha ahorizontal que separa o título do Tomado do Serviço
        oPrint:Box (nLin + 0685,0090, nLin + 0685, 2310)

        // Imprime o Brasão do município de Palhoça/SC
        oPrint:SayBitmap(nLin + 0750,0130, GetSrvProfString("Startpath","") + "BRASAOPALHOCA.PNG" ,220,200)

        // Imprime Dados do Estado de Santa Catarina
        oPrint:Say (nLin + 0800, 0410, "Estado de Santa Catarina"       , oFont14n)
        oPrint:Say (nLin + 0850, 0410, "Prefeitura Municipal de Palhoça", oFont14n)
        oPrint:Say (nLin + 0900, 0410, "Secretaria da Fazenda"          , oFont14n)        

        // Imprime a linha vertical que separa dos dados de Autenticidade/Data/Hora
		oPrint:Box  (nLin + 0685,1447,nLin + 1000,1447) 
        
        // Imprime linha horizontal que separa Autenticidade de Data e hora
        oPrint:Box (nLin + 0850, 1447, nLin + 0850, 2310)

        // Imprime o nº da Autencidade do documento
        oPrint:Say (nLin + 750, 1750, "Autenticidade", oFont14) 
        oPrint:Say (nLin + 800, 1720, _Autenticidade , oFont14n)

        // Imprime Data de Emissão
        oPrint:Say (nLin + 0900, 1550, "Data de Emissão"    , oFont14)
        oPrint:Say (nLin + 0950, 1620, DTOC(SF2->F2_EMISSAO), oFont14n)

        // Imprime linha vertical que separa a Data de Emissão da Hora de emissão
        oPrint:Box (nLin + 0850, 1900, nLin + 1000, 1900)

        // Imprime Hora de Emissão
        oPrint:Say (nLin + 0900, 2000, "Hora Emissão", oFont14)        
        oPrint:Say (nLin + 0950, 2070, SF2->F2_HORA  , oFont14n)

        // Imprime linha horizontal separando os dados do Município do Tomador do Serviço
        oPrint:Box (nLin + 1000, 0090, nLin + 1000, 2310)        

        // Imprime o Título Tomado do Serviço
        oPrint:Say  (nLin + 1065,0900, "TOMADOR DO SERVIÇO", oFont16)        

        // Imprime linha horizontal separando o Título Tomados dos Serviços dos dados cadastrais do Tomado dos Serviços
        oPrint:Box (nLin + 1100, 0090, nLin + 1100, 2310)        

        // Pesquisa os dados do tomador do serviço
		SA1->( dbSetOrder( 1 ) )    
		SA1->( dbSeek( xFilial('SA1') + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )
		cNom 		:= SA1->A1_NOME
		cCod 		:= SA1->A1_COD
		cEnd 		:= Alltrim(SA1->A1_END)
        cComp       := Alltrim(SA1->A1_COMPLEM)
        cBairro     := Alltrim(SA1->A1_BAIRRO)
        cCEP        := Transform(SA1->A1_CEP, "@R 99999-999")
		cMun 		:= Alltrim(SA1->A1_MUN) + ' - ' + Alltrim(SA1->A1_EST)
		cCGC 		:= SA1->A1_CGC
		cEmail      := IIF(Empty(Alltrim(SA1->A1_EMAIL)), "-----", Alltrim(SA1->A1_EMAIL))
		cInM 		:= SA1->A1_INSCRM
		cEst 		:= SA1->A1_EST 
		cPedido   	:= space(6)		
		L_Uss     	:= .F.
		cDesSub 	:= ""
		cDesItem 	:= "" 
		cPedAtu 	:= ""
		aIteSer     := {}
		xPED_CLI 	:= {} // Numero de Pedido  
		cDoc		:= ""
		cTes		:= ""
		nDescont	:= 0

        // Imprime o Título Nome Fantasia e o Nome Fantasia do Tomador do Serviço
        oPrint:Say (nLin + 1125, 0100, "Nome Fantasia", oFont10)
        oPrint:Say (nLIn + 1170, 0100, Alltrim(cNom), oFont14)

        // Imprime linha horizontal separando o nome Fantasia do Tomador do Serviço
        oPrint:Box (nLin + 1200, 0090, nLin + 1200, 2310)        

        // Imprime linha vertical para separa os dados da coluna CPF/CNPJ
        oPrint:Box (nLin + 1200, 1570, nLin + 1490, 1570)        

        // Imprime o Título Razão Social e o Nome do Tomador do Serviço
        oPrint:Say (nLin + 1225, 0100, "Razão social", oFont10)
        oPrint:Say (nLin + 1230, 1620, "CPF/CNPJ"    , oFont10)

        oPrint:Say (nLIn + 1267, 0100, Alltrim(cNom), oFont14)
        oPrint:Say (nLIn + 1267, 1620, Alltrim(cCGC), oFont14)

        // Imprime linha horizontal separando a Razão Social do Tomador do Serviço
        oPrint:Box (nLin + 1300, 0090, nLin + 1300, 2310)        

        // Imprime o Título Endereço do Tomador do Serviço
        oPrint:Say (nLin + 1325, 0100, "Endereço"    , oFont10)
        oPrint:Say (nLin + 1325, 1620, "Complemento" , oFont10)
        oPrint:Say (nLIn + 1370, 0100, Alltrim(cEnd) , oFont14)
        oPrint:Say (nLIn + 1370, 1620, Alltrim(cComp), oFont14)

        // Imprime linha horizontal separando o Endereço do Tomador do Serviço
        oPrint:Box (nLin + 1400, 0090, nLin + 1400, 2310)        

        // Imprime linha vertical para separa o CEP do Tomador do Serviço
        oPrint:Box (nLin + 1400, 0950, nLin + 1490, 0950)        

        // Imprime o Título Bairro/CEP/Cidade/Estdo do Tomador do Serviço
        oPrint:Say (nLin + 1425, 0100, "Bairro"         , oFont10)
        oPrint:Say (nLin + 1425, 1000, "CEP"            , oFont10)
        oPrint:Say (nLin + 1425, 1620, "Cidade - Estado", oFont10)
        oPrint:Say (nLIn + 1465, 0100, Alltrim(cBairro), oFont14)
        oPrint:Say (nLIn + 1465, 1000, Alltrim(cCEP)   , oFont14)
        oPrint:Say (nLIn + 1465, 1620, Alltrim(cMun)   , oFont14)

        // ----------------------------------------------------- //
        // Imprime o quandro da Descrição dos Serviços Prestados //
		// ----------------------------------------------------- //
		oPrint:Box (nLin + 1510,0090,nLin + 2100,2310)

        // Imprime o Título Descrição dos serviços Prestados
        oPrint:Say  (nLin + 1555,0750, "DESCRIÇÃO DOS SERVIÇOS PRESTADOS", oFont16)        

        // Imprime linha horizontal abaixo do Título Descrição dos serviços Prestados
		oPrint:Box  (nLin + 1575,0090,nLin + 1575, 2310)   // 1875,2310)

        // Select pesquisa do contas a eceber
		cQuery := ""
		cQuery := " SELECT TOP 5 LTrim(rTrim(E1_NUM)) AS E1_NUM, E1_VENCREA   "
		cQuery += "       ,E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO, E1_PARCELA "
		cQuery += "       ,E1_IRRF,E1_PIS,E1_COFINS,E1_CSLL,E1_TIPO "
		cQuery += "  FROM SE1010  "
		cQuery += " WHERE D_E_L_E_T_ != '*' "
		cQuery += "   AND E1_PREFIXO  = '" + SF2->F2_SERIE + "' "
		cQuery += "   AND E1_NUM      = '" + SF2->F2_DOC   + "' "
	  //cQuery += "   AND E1_TIPO     = 'NF' "
	  //cQuery += "   AND E1_SALDO    > 0 "
		
		cQuery += " ORDER BY E1_PARCELA "
		TCQuery cQuery ALIAS "TMPSE1" NEW

		TCSetField("TMPSE1","E1_SALDO"	,"N",14,2) 
		TCSetField("TMPSE1","E1_VENCREA","D",8,0) 
        
        nAux    := 1                              
        nValPis := 0
        nValCof := 0
        nValCss := 0
        nValIrr := 0 
        
		While !TMPSE1->(EOF()) 

		    If Alltrim(TMPSE1->E1_TIPO) == 'RPS'
		        nValPis += TMPSE1->E1_PIS
		        nValCof += TMPSE1->E1_COFINS
		        nValCss += TMPSE1->E1_CSLL
		        nValIrr += TMPSE1->E1_IRRF
			EndIf

			TMPSE1->(DbSkip())

		EndDo	
		
		TMPSE1->(DbCloseArea())

		cISSST	   := Posicione("SF4",1,xFIlial("SF4")+cTes,"F4_ISSST")
		cDescISSST := ""
		
		If !empty(cISSST)
			If Alltrim(cISSST)=="1"
				cDescISSST:= "Tributação no município"
			EndIf
		 	If Alltrim(cISSST)=="2"
				cDescISSST:= "Tributação fora do município"
			EndIf
			If Alltrim(cISSST)=="3"
				cDescISSST:= "Isento"
			EndIf
			If Alltrim(cISSST)=="4"
				cDescISSST:= "Imune"
			EndIf
			If Alltrim(cISSST)=="5"
				cDescISSST:= "Exigibilidade Susp. Judicial"
			EndIf
			If Alltrim(cISSST)=="6"
				cDescISSST:= "Exigibilidade Sup. Proc. Adm."
			EndIf
		EndIf     

		// Posiciona os itens da nota fiscal
		DbSelectArea("SD2") 
		DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
			
		   cPedido    := SD2->D2_PEDIDO
		   cDoc   	  := SD2->D2_DOC 
           cQuant     := SD2->D2_QUANT
           cUnidade   := SD2->D2_UM
		   cValorTot  := SD2->D2_TOTAL
		   cTes   	  := SD2->D2_TES
		   cCodIss	  := SD2->D2_CODISS
		   cDescIss   := Posicione("SX5",1,xFilial("SX5") + "60" + cCodIss,"X5_DESCRI")
	       cCodSer 	  := ""
	       cCodSerMun := ""
	       cDescSer   := ""
		   cPedAtu    := SD2->D2_PEDIDO

		   // Posiciona os itens do pedido de venda
		   dbSelectArea("SC6")
		   dbSetOrder(1)
		   dbSeek( xFilial("SC6")+ SD2->D2_PEDIDO + SD2->D2_ITEMPV)
		   aAdd(xPED_CLI ,SC6->C6_PEDCLI)
			
   		   vDesc := ""
		
	       // Posiciona Complemento de Produtos
		   dbSelectArea("SB5")
		   dbSetOrder(1)
		   If dbSeek( xFilial("SB5")+ Alltrim(SC6->C6_PRODUTO), .F.)
			  vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
		   Else
			  vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
		   EndIf
			
		   Desc := if(empty(MemoLine(vDesc,70,2,1,.T.)), vDesc, MemoLine(vDesc,70,1,1,.T.))

		   dbSelectArea("SB1")
		   dbSetOrder(1)
		   If dbSeek( xFilial("SB1")+ Alltrim(SC6->C6_PRODUTO), .F.)
			  cTribMun:=SB1->B1_TRIBMUN
			  cDescTrib:=Posicione("CCQ",1,xFilial("CCQ")+cTribMun,"CCQ_DESC")
			  If !Empty(SB1->B1_ALIQISS)
			 	 nAliqIss := SB1->B1_ALIQISS
			  Else
			 	 nAliqIss := GETMV("MV_ALIQISS")
			  EndIf
		   Else
			  nAliqIss := GETMV("MV_ALIQISS")
		   EndIf

           // Posiciona o cadastro do TES
		   dbSelectArea("SF4")
		   dbSetOrder(1)
		   dbSeek( xFilial("SF4") + SD2->D2_TES, .F.)

           // Situação Tributária
		   If Empty(Alltrim(SD2->D2_CLASFIS))
		      If !Empty(SF4->F4_SITTRIB)
			     cSitTrib := aFISFill(Num2Chr(Val(Substr(SB1->B1_ORIGEM,1,1) + SF4->F4_SITTRIB),3,0),3)
			  Else
			     If len(alltrim(SB1->B1_ORIGEM)) ==2
				    cSitTrib := SB1->B1_ORIGEM + "0"
			     Else	
			        cSitTrib :=	aFISFill(Num2Chr(Val(Substr(SB1->B1_ORIGEM,1,1) + Substr(SB1->B1_CLASFIS,1,1) + "0"),3,0),3)
			     EndIf
			   EndIf	
		    Else
		       cSitTrib	:=	aFISFill(Num2Chr(Val((SD2->D2_CLASFIS)),3,0),3)
		    EndIf

		   //nAuxLin += 50
		   
		   dbSelectArea('SD2')
		   dbSetOrder(7)
		   DbSkip()     
		EndDo
		
		nValISS   := 0         
		nValIR    := 0       
		nValInss  := SF2->F2_VALINSS
		nValBru   := SF2->F2_VALBRUT		
		nDescont  := SF2->F2_DESCONT
		nPercTFed := (nTribFed*100)/nValBru
		nPercTMun := (nTribMun*100)/nValBru 		
		nValRet   := SFRetencao() //busca retencoes
		nAlqIRRF  := Posicione("SD2",3,xFIlial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,"Str(SD2->D2_ALQIRRF,5,2)")		
		nAuxValor := SF2->F2_VALBRUT-SF2->F2_VALIRRF-nValRet-nValISS
		nValRet	  := SF2->F2_VALIRRF+nValRet+nValISS  
		
		If nDescont>0
		   nValBru   := SF2->F2_VALBRUT+SF2->F2_DESCONT
		End

		If nAuxValor < 0 
		   nAuxValor := 0
		Endif

    	dbSelectArea("SA2")
		dbSeek(XFILIAL("SA2") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
        cMunRet := SA1->A1_COD_MUN

        // Imprime o cabelaço da Descrição dos Serviços Prestados
        oPrint:Say (nLin + 1625,0120, "Serviço"      , oFont12)
		oPrint:Box (nLin + 1575,0250,nLin + 1725,0250)
        oPrint:Say (nlin + 1695,0120, cCodIss, oFont12) // Código do Serviço

        oPrint:Say (nLin + 1625,0280, "Quant."        , oFont12)
		oPrint:Box (nLin + 1575,0420,nLin + 1725,0420)
        oPrint:Say (nlin + 1695,0280, Transform(cQuant, "@E 99999.00"), oFont12)

        oPrint:Say (nLin + 1625,0450, "Und."         , oFont12)
		oPrint:Box (nLin + 1575,0550,nLin + 1725,0550)
        oPrint:Say (nlin + 1695,0450, cUnidade, oFont12)

        oPrint:Say (nLin + 1625,0610, "Vlr.Unid."    , oFont12)
		oPrint:Box (nLin + 1575,0800,nLin + 1725,0800)
        oPrint:Say (nlin + 1695,0580, Transform(cValorTot, "@E 999,999,999.99"), oFont12)

        oPrint:Say (nLin + 1625,0850, "Local Prest." , oFont12)
		oPrint:Box (nLin + 1575,1050,nLin + 1725,1050)
        oPrint:Say (nlin + 1695,0880, "8233", oFont12)

        oPrint:Say (nLin + 1625,1100, "Alíquota"     , oFont12)
		oPrint:Box (nLin + 1575,1250,nLin + 1725,1250)
        oPrint:Say (nlin + 1695,1100, Transform(nAliqIss, "@E 999.99"), oFont12)

        oPrint:Say (nLin + 1625,1305, "Sit.Trib."    , oFont12)
		oPrint:Box (nLin + 1575,1450,nLin + 1725,1450)
        oPrint:Say (nlin + 1695,1305, "TI", oFont12)

        oPrint:Say (nLin + 1625,1550, "Vlr.Trib."    , oFont12)
		oPrint:Box (nLin + 1575,1750,nLin + 1725,1750)
        oPrint:Say (nlin + 1695,1500, Transform(cValorTot, "@E 999,999,999.99"), oFont12)

        oPrint:Say (nLin + 1625,1800, "Dedução"      , oFont12)
		oPrint:Box (nLin + 1575,2020,nLin + 1725,2020)
        oPrint:Say (nlin + 1695,1800, Transform((nDescont + nValRet), "@E 999,999,999.99"), oFont12)

        oPrint:Say (nLin + 1625,2070, "Vlr. ISSRF"   , oFont12)                                                                
        oPrint:Say (nlin + 1695,2070, Transform(nValISS, "@E 999,999,999.99"), oFont12)

        // Imprime linha horizontal abaixo do Cabeçalho da Descrição dos Serviçso Prestados
		oPrint:Box  (nLin + 1650,0090,nLin + 1650,2310)
		oPrint:Box  (nLin + 1725,0090,nLin + 1725,2310)

        // Imprime a Descrição do Serviço Prestado
        oPrint:Say (nLin + 1775, 0100, "Descrição do Serviço: Licenciamento de software Não Customizável Serviço não sujeito a retenção do IRPJ, PIS, COFINS, CSLL por não", oFont14)
        oPrint:Say (nLin + 1820, 0100, "estar relacionado no art. 714 do decreto 9580 18 regulamento do imposto de renda."                                                 , oFont14)

        // Imprime linha abaixo da Descrição do Serviço Prestado
		oPrint:Box  (nLin + 1860,0090,nLin + 1860,2310)		

        // Imprime o primeiro cabeçalho dos totalizadores do RPS
        oPrint:Say (nLin + 1900,0175, "Base de Cálculo", oFont12)		
		oPrint:Box (nLin + 1860,0500,nLin + 2100,0500)
        oPrint:Say (nlin + 1960,0175, PADC(Transform(SF2->F2_BASEISS, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 1900,0610, "Valor ISSQN"    , oFont12)		
		oPrint:Box (nLin + 1860,0900,nLin + 2100,0900)
        oPrint:Say (nlin + 1960,0610, PADC(Transform(SF2->F2_VALISS, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 1900,1000, "Valor ISSRF"    , oFont12)		
		oPrint:Box (nLin + 1860,1265,nLin + 2100,1265)
        oPrint:Say (nlin + 1960,1000, PADC(Transform(0, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 1900,1365, "Desconto"       , oFont12)		
		oPrint:Box (nLin + 1860,1580,nLin + 2100,1580)
        oPrint:Say (nlin + 1960,1365, PADC(Transform(nValRet, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 1900,1680, "Valor Total"    , oFont12)		
		oPrint:Box (nLin + 1860,1920,nLin + 2100,1920)
        oPrint:Say (nlin + 1960,1680, PADC(Transform(nValBru, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 1900,1998, "Valor Líquido"  , oFont12)		
        oPrint:Say (nlin + 1960,1998, PADC(Transform(nAuxValor, "@E 999,999,999.99"),30), oFont12)

        // Imprime linha horizontal abaixo dos valores do cabeçalho dos primeiro totais do RPS
		oPrint:Box (nLin + 1990,0090,nLin + 1990,2310)

        // Imprime o segundo cabeçalho dos totalizadores do RPS
        oPrint:Say (nLin + 2023,0175, PADC("IR",20), oFont12)		
        oPrint:Say (nlin + 2080,0175, PADC(Transform(nValIRR, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 2023,0610, PADC("INSS",20), oFont12)		
        oPrint:Say (nlin + 2080,0610, PADC(Transform(nValINSS, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 2023,1000, PADC("CSLL",20), oFont12)		
        oPrint:Say (nlin + 2080,1000, PADC(Transform(nValCSS, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 2023,1365, "COFINS", oFont12)		
        oPrint:Say (nlin + 2080,1365, PADC(Transform(nValCOF, "@E 999,999,999.99"),30), oFont12)

        oPrint:Say (nLin + 2023,1680, PADC("PIS",20), oFont12)		
        oPrint:Say (nlin + 2080,1680, PADC(Transform(nValPIS, "@E 999,999,999.99"),30), oFont12)

        // Imprime o quadro abaixo do quadro de valores totais do RPS
		oPrint:Box (nLin + 2120,0090,nLin + 2925,2310)

        // Imprime Descrição dos Subitens da lista de Serviços em acordo com a Lei Complementar 116/03
        oPrint:Say (nLin + 2170,0100, "Descrição dos Subitens da lista de Serviços em acordo com a Lei Complementar 116/03", oFont12)

        // Imprime o código do serviço e sua descrição
        oPrint:Say (nLin + 2210,0100, Alltrim(cCodIss) + " - " + Alltrim(cDescIss), oFont12)

        // Imprime linha horizontal que separa código e descrição de serviço com a legenda do Local da prestação
		oPrint:Box (nLin + 2250,0090,nLin + 2250,2310)

        // Imprime a legenda do local da prestação do serviço
        oPrint:Say (nLin + 2300,0100, "Legenda do local da prestação do serviço", oFont12)
        oPrint:Say (nLin + 2340,0100, "8233 - PALHOÇA - SC", oFont12)

       // Imprime linha horizontal que separa legenda do local de prestaão do serviço das zinformações gerais
		oPrint:Box (nLin + 2380,0090,nLin + 2380,2310)

		// Imprime Outras Informações
        oPrint:Say (nLin + 2420,0100, "Outras Informações:", oFont12)		
        oPrint:Say (nLin + 2460,0100, "TI - Tributada Integralmente", oFont12)		
        oPrint:Say (nLin + 2500,0100, "(105) Serviço Tributado no município do prestador", oFont12)		
        oPrint:Say (nLin + 2540,0100, "Autorização para emissão de Nota Fiscal de Serviço Eletrônica: 202/2015 de 22/04/2015.", oFont12)				
        oPrint:Say (nLin + 2580,0100, "A data de vencimento do ISS quando o mesmo for devido no município do Prestador: 20/11/2020", oFont12)						
        oPrint:Say (nLin + 2620,0100, "A veracidade das informações declaradas na NFE-S podem ser consultadas no site: www.nfs-e.net", oFont12)								
        oPrint:Say (nLin + 2660,0100, "Valor aproximado dos tributos: Federais R$ " + Transform(nTribFed, "@E 999,999.99") + "(" + Transform(nPerctfed, "@E 999.99") + "%), Estaduais R$ 0,00 (0,00%), Municipais R$ " + Transform(nTribMun, "@E 999,999.99") + "(" + Transform(nPerctMun, "@E 999.99") + "%),", oFont12)										
        oPrint:Say (nLin + 2700,0100, "com base na Lei 12.741/2012 e no Decreto 8.264/2014 - Fonte IBPT.", oFont12)										

        // Imprime frase informando que é um documento seguro
		oPrint:Say (nLin + 2970,0100, "Documento seguro, emitido com gravação automática no servidor de banco de dados do Município.", oFont12)

		oPRINT:ENDPAGE()
	
        RestArea(aArea)

        Return Nil                                                         






        // Imprime Nota Fiscal Eletrônica ...	   
		oPrint:Say (nLin + 00225,0700,"NOTA FISCAL ELETRÔNICA DE SERVIÇO - NFS-e",oFont14n)

        // Linha vertical ao lado direto do formulário (Preenchimento de Nr Nota, Data, Hora e Código de Verificação)
		oPrint:Box  (nLin + 050,1850,nLin + 0310,1850) 
		
		// Imprime o Número da Nota Fiscal
		oPrint:Say(nLin + 090,1870,"Número da Nota",oFont12)   
		oPrint:Say(nLin + 130,1870,Alltrim(SF2->F2_DOC),oFont14n)   

        // Imprime traço horizontal abaixo do número da nota fiscal
		oPrint:Box(nLin + 150,1850,nLin + 150, 2280)

		// Imprime Data e Hora
		oPrint:Say(nLin + 180,1870,"Data e Hora de Emissão",oFont12)   
		oPrint:Say(nLin + 220,1870,DTOC(SF2->F2_EMISSAO) + " " + SF2->F2_HORA,oFont14n)   

        // Imprime o traço horizontal abaixo do número da Data e Hora
		oPrint:Box(nLin + 0230,1850,nLin + 0230, 2280)

        // Imprime o código de verificação da nota fiscal
		oPrint:Say(nLin + 260,1870,"Código de Verificação",oFont12)   
		oPrint:Say(nLin + 300,1870,SF2->F2_CODNFE,oFont14n)   

        // Imprime traço horizontal de divição do cabeçalho
        oPrint:Box(nLin + 310,130,nLin + 310, 2280)

        // Imprime o ID da Nota Fical Eletrônica
		oPrint:Say(nLin + 295,150,SF2->F2_IDNF,oFont9)   
        
        // Imprime os dados do Prestador de Serviço
		oPrint:Say (nLin + 350,0990,"PRESTADOR DE SERVIÇO",oFont14n)

        // Impressão dos dados cadastrais do prestador de serviço
		oPrint:Say (nLin + 400,0150, "CPF/CNPJ:", oFont12)
		oPrint:Say (nLin + 400,0320, Transform(SM0->M0_CGC, '@R 99.999.999/9999-99') ,oFont12n)
		oPrint:Say (nLin + 400,1200, "Inscrição Municipal:", oFont12)
		oPrint:Say (nLin + 400,1460, Alltrim(SM0->M0_INSCM),oFont12n)
	   	oPrint:Say (nLin + 440,0150, "Nome/Razão Social:", oFont12)
	   	oPrint:Say (nLin + 440,0435, Alltrim(SM0->M0_NOMECOM),oFont12n)
		oPrint:Say (nLin + 480,0150, "Endereço:", oFont12)
		oPrint:Say (nLin + 480,0300, Alltrim(SM0->M0_ENDENT)  + ", " + ;
		                             Alltrim(SM0->M0_COMPCOB) + ", " + ;
		                             Alltrim(SM0->M0_BAIRCOB) + ;
		                             ", CEP:" + Transform(SM0->M0_CEPENT, '@R 99999-999') ,oFont12n)
		oPrint:Say (nLin + 520,0150, "Município:", oFont12)
		oPrint:Say (nLin + 520,0300, Alltrim(SM0->M0_CIDCOB) + " - " + Alltrim(SM0->M0_ESTCOB) ,oFont12n)
		oPrint:Say (nLin + 560,0150, "Telefone:", oFont12)
		oPrint:Say (nLin + 560,0300, Transform(Alltrim(SM0->M0_TEL), '@R (99)9999-9999') ,oFont12n)  
		oPrint:Say (nLin + 560,1200, "E-mail:", oFont12)
		oPrint:Say (nLin + 560,1340, "atendimento@zenvia.com" ,oFont12n)

        // Imprime traço horizontal que separa o prestador de serviço do tomador de serviço
        oPrint:Box(nLin + 580,130,nLin + 580, 2280)

        // Imprime os dados do Tomador de Serviços
		oPrint:Say (nLin + 630,0991,"TOMADOR DE SERVIÇOS",oFont14n)

        // Pesquisa os dados do tomador do serviço
		SA1->( dbSetOrder( 1 ) )    
		SA1->( dbSeek( xFilial('SA1') + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )
		cNom 		:= SA1->A1_NOME
		cCod 		:= SA1->A1_COD
		cEnd 		:= Alltrim(SA1->A1_END)     + ", "  + ;
		               Alltrim(SA1->A1_COMPLEM) + " - " + ;
		               Alltrim(SA1->A1_BAIRRO) + " CEP : " + Transform(SA1->A1_CEP, "@R 99999-999")
		cMun 		:= Alltrim(SA1->A1_MUN) + '/' + Alltrim(SA1->A1_EST)
		cCGC 		:= SA1->A1_CGC
		cEmail      := IIF(Empty(Alltrim(SA1->A1_EMAIL)), "-----", Alltrim(SA1->A1_EMAIL))
		cInM 		:= SA1->A1_INSCRM
		cEst 		:= SA1->A1_EST 
		cPedido   	:= space(6)		
		L_Uss     	:= .F.
		cDesSub 	:= ""
		cDesItem 	:= "" 
		cPedAtu 	:= ""
		aIteSer     := {}
		xPED_CLI 	:= {} // Numero de Pedido  
		cDoc		:= ""
		cTes		:= ""
		nDescont	:= 0

        // Imprime dados cadastrais do tomador do serviço
	   	oPrint:Say (nLin + 0670,0150, "Nome/Razão Social:", oFont12)
	   	oPrint:Say (nLin + 0670,0435, Alltrim(cNom), oFont12n)

		oPrint:Say (nLin + 710,0150, "CPF/CNPJ:", oFont12)
		oPrint:Say (nLin + 710,0320, Transform(SM0->M0_CGC, '@R 99.999.999/9999-99') ,oFont12n)
		oPrint:Say (nLin + 710,1200, "Inscrição Municipal:", oFont12)
		oPrint:Say (nLin + 710,1460, Alltrim(SM0->M0_INSCM),oFont12n)
		oPrint:Say (nLin + 750,0150, "Endereço:", oFont12)
		oPrint:Say (nLin + 750,0300, cEnd, oFont12n)

		oPrint:Say (nLin + 790,0150, "Município:", oFont12)
		oPrint:Say (nLin + 790,0300, Alltrim(cMun), oFont12n)
		oPrint:Say (nLin + 830,0150, "E-mail:", oFont12)
		oPrint:Say (nLin + 830,0300, Alltrim(cEmail), oFont12n)
	
        // Imprime o traço horizontal que separa dados do Tomador e Intermediário do Serviço
        oPrint:Box(nLin + 860,0130,nLin + 860, 2280)
         
        // Imprime dados do Intermediário de Serviços
		oPrint:Say (nLin + 910,0988,"INTERMEDIÁRIO DE SERVIÇOS",oFont14n)

        // Imprime o CNPJ e o Nome do Intermediário de Serviços
		oPrint:Say (nLin + 960,0150, "CPF/CNPJ: -----            Nome/Razão Social: -----", oFont12) 
  
        // Imprime o traço horizontal que separa dados do Intermediário de Serviços e Descrição dos Serviços
        oPrint:Box (nLin + 990,0130,nLin + 990, 2280)

        // Pesquisa dados dos do serviço para impressão
		DbSelectArea("SD2") 
		DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
		   cPedido    := SD2->D2_PEDIDO
		   cDoc   	  := SD2->D2_DOC 
		   cTes   	  := SD2->D2_TES
		   cCodIss	  := SD2->D2_CODISS
		   cDescIss   := Posicione("SX5",1,xFilial("SX5") + "60" + cCodIss,"X5_DESCRI")
	       cCodSer 	  := ""
	       cCodSerMun := ""
	       cDescSer   := ""
		   cPedAtu    := SD2->D2_PEDIDO
				
		   dbSelectArea('SD2')
		   dbSetOrder(7)
		   DbSkip()     
			
		EndDo
		
		aIteSer := {}

		cOsn 	:= "" // SubStr(SE1->E1_OSN,1,9)
		cNumDem := "" // SE1->E1_NUM
		cDI		:= "" // SE1->E1_DI
		cLIRE	:= "" // SE1->E1_LIRE
		cCONHEC	:= "" // SE1->E1_CONHEC
		cMERCEL	:= "" // SE1->E1_MERCEL
		cIMPCEL	:= "" // SE1->E1_IMPCEL
		cVEICEL	:= "" // SE1->E1_VEICEL
		cEXPCEL	:= "" // SE1->E1_EXPCEL
		cREFCLI	:= "" // SE1->E1_REFCLI                                 
		cMENDEMO:= "" // SE1->E1_MENDEMO                                 		
		vMens5A	:= ""
		cIncrMun:= ""
		cCep    := ""
		cTel    := ""
		xEndEnt	:= ""
		xREC_CLI:= ""
		cRetIss := ""
		cMunRet := ""
		xMenNot1:= ""
		xMenNot2:= ""
		xMenNot3:= ""
		aMemo:= {}  
		cTribMun:= ""
		cDescTrib:= ""
		
		If !Empty(cPedido)		

			dbSelectArea("SC5")
			dbSeek(XFILIAL("SC5") + cPedido,.F.)

			// Quebra as linhas das observações do quadro de discriminação em um array
			If !VAZIO(SC5->C5_OBSNFSE)
				aMemo := StrTokArr(SC5->C5_OBSNFSE, Chr(10))
			EndIf

			If SC5->C5_TIPO $ "DB"
				dbSelectArea("SA2")
				dbSeek(XFILIAL("SA2") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
				
				cIncrMun 	:= SA2->A2_INSCRM
				cCep    	:= SA2->A2_CEP
				cTel    	:= "("+Alltrim(SA2->A2_DDD)+") "+SA2->A2_TEL
				xREC_CLI 	:= ""
			Else
				dbSelectArea("SA1")
				dbSeek(XFILIAL("SA1") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
				
				cIncrMun 	:= SA1->A1_INSCRM
				cCep    	:= SA1->A1_CEP
				cTel    	:= "("+Alltrim(SA1->A1_DDD)+") "+SA1->A1_TEL
				cEmail    	:= SA1->A1_EMAIL
				xREC_CLI 	:= AllTrim(SA1->A1_ENDENT) + "  " +AllTrim(SA1->A1_BAIRROE) + "  " +Transform(SA1->A1_CEPE,"@R 99999-999") /*+ "   " +AllTrim(SA1->A1_MUNENT)+ "  "+ If(SA1->A1_ESTENT<>"EX",SA1->A1_ESTENT,If(Empty(SA1->A1_PAIS2),"",AllTrim(SA1->A1_PAIS2)))*/          // Endereco de Entrega

				cRetIss 	:= SF2->F2_RECISS 				

				If cRetIss == "1"
					If !Upper(SA1->A1_EST) == "EX"
						cMunRet := SA1->A1_COD_MUN
					Else
						cMunRet := "99999"
					EndIf
				EndIf
			EndIf
			
			cMunRet  := SA1->A1_COD_MUN			
			xMenNot1 := Substring(SC5->C5_MENNOTA,1,42)

			xEndEnt	:= ""
			
			DbSelectArea("SM4")
			DbSetOrder(1)
			If DbSeek(xfilial("SM4")+SC5->C5_MENPAD)
				If !Empty(SM4->M4_FORMULA)            
					vMens5A := ALLTRIM(SM4->M4_FORMULA)
				EndIf
			EndIf
		EndIf

        // Imprime dados dos Serviços da Nota Fiscal
		oPrint:Say (nLin + 1040,0989,"DESCRIÇÃO DOS SERVIÇOS",oFont14n)
        
        nLin := nLin + 1040 + 50
         
        nAuxlin := 1200 
         
		For nx:=1 to len(aMemo)

			// Verificando se tem algo em branco na posição, se tiver ele segue, caso não contenha nada ele pula.
			// Foi necessário usar essa função pois empty não estava funcionando
			If AT(" ", aMemo[nx])==0
				Loop
			EndIf			
			
			//oPrint:Say (nLin + 1090,0180,substr(aMemo[nx],1,118),oFont12)//'EXIG. SUSPENSA POR DEC. JUD. - PROC. N 0069705-04.2015.8.21.0001'
			oPrint:Say (nLin,0180,substr(aMemo[nx],1,118),oFont12)//'EXIG. SUSPENSA POR DEC. JUD. - PROC. N 0069705-04.2015.8.21.0001'			
			
			If len(aMemo[nx])>118
				nLin    := nLin + 40
				nAuxLin := nAuxLin - 40
				//oPrint:Say (nLin + 1090,0180,substr(aMemo[nx],119,100),oFont12)
				oPrint:Say (nLin,0180,substr(aMemo[nx],119,100),oFont12)
			EndIf 
			
			nLin    := nLin + 40
		    nAuxLin := nAuxLin - 40
		
		Next

        // Reinicia o contador de linha para impressão dos dados de totalizadores da NF-s
        nLin := nLin + nAuxLin  //     1210
        
        // Imprime linha horizontal para separar os dados da descriminação dos serviços do totaliadores da NFe
  	    oPrint:Box  (nLin,0130,nLin,2280)
  	    
        // Select pesquisa do contas a eceber
		cQuery := ""
		cQuery := " SELECT TOP 5 LTrim(rTrim(E1_NUM)) AS E1_NUM, E1_VENCREA   "
		cQuery += "       ,E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO, E1_PARCELA "
		cQuery += "       ,E1_IRRF,E1_PIS,E1_COFINS,E1_CSLL,E1_TIPO "
		cQuery += "  FROM SE1010  "
		cQuery += " WHERE D_E_L_E_T_ != '*' "
		cQuery += "   AND E1_PREFIXO  = '" + SF2->F2_SERIE + "' "
		cQuery += "   AND E1_NUM      = '" + SF2->F2_DOC   + "' "
	  //cQuery += "   AND E1_TIPO     = 'NF' "
	  //cQuery += "   AND E1_SALDO    > 0 "
		
		cQuery += " ORDER BY E1_PARCELA "
		TCQuery cQuery ALIAS "TMPSE1" NEW

		TCSetField("TMPSE1","E1_SALDO"	,"N",14,2) 
		TCSetField("TMPSE1","E1_VENCREA","D",8,0) 
        
        nAux    := 1                              
        nValPis := 0
        nValCof := 0
        nValCss := 0
        nValIrr := 0 
        
//      oPrint:Say (nLin + 1390,0180,"Vencimento:" ,oFont10n)
//      
//		While !TMPSE1->(EOF()) 
//		    If Alltrim(TMPSE1->E1_TIPO)=='NF'
//		        nValPis += TMPSE1->E1_PIS
//		        nValCof += TMPSE1->E1_COFINS
//		        nValCss += TMPSE1->E1_CSLL
//		        nValIrr += TMPSE1->E1_IRRF
//		    	    
//			    If nAux == 1
//					oPrint:Say (nLin + 1430,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
//				ElseIf nAux == 2
//					oPrint:Say (nLin + 1470,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
//				ElseIf nAux == 3
//					oPrint:Say (nLin + 1510,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
//				ElseIf nAux == 4
//					oPrint:Say (nLin + 1550,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
//				EndIf
//			
//				nAux++
//			EndIf
//			TMPSE1->(DbSkip())
//		EndDo	
		
		TMPSE1->(DbCloseArea())
		//oPrint:Box  (0100,0200,3250 ,2300) // Quadro Grande nfs
		 
//		If nLin + 1740 > 2090                                       
//			oPRINT:ENDPAGE()
//			oPrint:StartPage()   // Inicia uma nova página
//			nLin := -1350
//		EndIf

		cISSST	   := Posicione("SF4",1,xFIlial("SF4")+cTes,"F4_ISSST")
		cDescISSST := ""
		
		If !empty(cISSST)
			If Alltrim(cISSST)=="1"
				cDescISSST:= "Tributação no município"
			EndIf
		 	If Alltrim(cISSST)=="2"
				cDescISSST:= "Tributação fora do município"
			EndIf
			If Alltrim(cISSST)=="3"
				cDescISSST:= "Isento"
			EndIf
			If Alltrim(cISSST)=="4"
				cDescISSST:= "Imune"
			EndIf
			If Alltrim(cISSST)=="5"
				cDescISSST:= "Exigibilidade Susp. Judicial"
			EndIf
			If Alltrim(cISSST)=="6"
				cDescISSST:= "Exigibilidade Sup. Proc. Adm."
			EndIf
		EndIf     
        
		nAuxLin := 1330
		
		// Posiciona os itens da nota fiscal
		DbSelectArea("SD2") 
		DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
			
		    // Posiciona os itens do pedido de venda
			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSeek( xFilial("SC6")+ SD2->D2_PEDIDO + SD2->D2_ITEMPV)
			aAdd(xPED_CLI ,SC6->C6_PEDCLI)
			
			vDesc := ""
		
		    // Posiciona Complemento de Produtos
			dbSelectArea("SB5")
			dbSetOrder(1)
			If dbSeek( xFilial("SB5")+ Alltrim(SC6->C6_PRODUTO), .F.)
				vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
			Else
				vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
			EndIf
			
			Desc := if(empty(MemoLine(vDesc,70,2,1,.T.)), vDesc, MemoLine(vDesc,70,1,1,.T.))

			dbSelectArea("SB1")
			dbSetOrder(1)
			If dbSeek( xFilial("SB1")+ Alltrim(SC6->C6_PRODUTO), .F.)
				cTribMun:=SB1->B1_TRIBMUN
				cDescTrib:=Posicione("CCQ",1,xFilial("CCQ")+cTribMun,"CCQ_DESC")
				If !Empty(SB1->B1_ALIQISS)
					nAliqIss := SB1->B1_ALIQISS
				Else
					nAliqIss := GETMV("MV_ALIQISS")
				EndIf
			Else
				nAliqIss := GETMV("MV_ALIQISS")
			EndIf
		
			nAuxLin += 50
			dbSelectArea('SD2')
			dbSetOrder(7)
			DbSkip()     
		EndDo
		
		nValISS   := 0         
		nValIR    := 0       
		nValInss  := SF2->F2_VALINSS
		nValBru   := SF2->F2_VALBRUT		
		nDescont  := SF2->F2_DESCONT
		nPercTFed := (nTribFed*100)/nValBru
		nPercTMun := (nTribMun*100)/nValBru 		
		nValRet   := SFRetencao() //busca retencoes
		nAlqIRRF  := Posicione("SD2",3,xFIlial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,"Str(SD2->D2_ALQIRRF,5,2)")		
		nAuxValor := SF2->F2_VALBRUT-SF2->F2_VALIRRF-nValRet-nValISS
		nValRet	  := SF2->F2_VALIRRF+nValRet+nValISS  
		
		If nDescont>0
		   nValBru   := SF2->F2_VALBRUT+SF2->F2_DESCONT
		End

		If nAuxValor < 0 
		   nAuxValor := 0
		Endif

  	    // Imprime o Titulo VALOR TOTAL DO SERVIÇO R$ 9999999999,99
		oPrint:Say (nLin + 050,0900,"VALOR TOTAL DO SERVIÇO = R$ " + Alltrim(Transform(nValBru,"@E 999,999,999.99")),oFont14n)
		
        // Imprime linha horizontal para separar o Valor Total de Serviços
  	    oPrint:Box (nLin + 80,0130,nLin + 80,2280)

        // Imprime as linhas verticais separatórias dos valores dos impostos
        oPrint:Box (nLin + 80,0600, nLin + 173, 0600)
        oPrint:Box (nLin + 80,1000, nLin + 173, 1000)
        oPrint:Box (nLin + 80,1400, nLin + 173, 1400)
        oPrint:Box (nLin + 80,1800, nLin + 173, 1800)
                
        // Imprime o valor do INSS
		oPrint:Say (nLin + 110,0300, "INSS (R$)",oFont12)
		oPrint:Say (nLin + 150,0350, Transform(nValInss, "@E 999,999,999.99"), oFont12n)
		
        // Imprime o valor do IRRF
		oPrint:Say (nLin + 110,0700, "IRRF (R$)",oFont12)
		oPrint:Say (nLin + 150,0750, Transform(SF2->F2_VALIRRF, "@E 999,999,999.99"), oFont12n)
		
		// Imprime o Valor do CSLL
		oPrint:Say (nLin + 110,1150,"CSLL (R$)",oFont12)
		oPrint:Say (nLin + 150,1140, Transform(SF2->F2_VALCSLL, "@E 999,999,999.99"), oFont12n)		
		
		// Imprime o Valor do COFINS
		oPrint:Say (nLin + 110,1500,"COFINS (R$)",oFont12)
		oPrint:Say (nLin + 150,1550, Transform(SF2->F2_VALCOFI, "@E 999,999,999.99"), oFont12n)		

        // Imprime o valor do PIS/PASEP
		oPrint:Say (nLin + 110,1900,"PIS/PASEP (R$)",oFont12)
		oPrint:Say (nLin + 150,2030, Transform(SF2->F2_VALPIS, "@E 999,999,999.99"), oFont12n)		

        // Imprime a linha horizontal que separa os valores de Impostos do Código do Serviço
        oPrint:Box (nLin + 173,0130,nLin + 173, 2280)  	   
        
        // Imprime o Código e a Descrição do Serviço
		oPrint:Say (nLin + 223,0180, "Código do Serviço",oFont12)
		oPrint:Say (nLin + 263,0180, cCodIss + " - " + Alltrim(cDescIss), oFont12n)

        // Imprime linha horizontal que separa o código e descrição do serviço com o quanto de valores do documento
        oPrint:Box (nLin + 286,0130,nLin + 286, 2280)  	   

        // Imprime as linhas verticais separatórias do quadro de valores da Nota Fiscal eletrônica
        oPrint:Box (nLin + 286,0600, nLin + 377, 0600)
        oPrint:Box (nLin + 286,1000, nLin + 377, 1000)
        oPrint:Box (nLin + 286,1400, nLin + 377, 1400)
        oPrint:Box (nLin + 286,1800, nLin + 377, 1800)

        // Imprime Valor Total das Deduções
        oPrint:Say (nLin + 326,0180, "Valor Total das Deduções (R$)"                    , oFont12)
		oPrint:Say (nLin + 363,0350, Transform((nDescont + nValRet),"@E 999,999,999.99"), oFont12n)
        
        // Imprime Base de Cálculo do ISS
        oPrint:Say (nLin + 326,0650, "Base de Cálculo (R$)"                , oFont12)
		oPrint:Say (nLin + 363,0750, Transform(nValBru,"@E 999,999,999.99"), oFont12n)
        
        oPrint:Say (nLin + 326,1150, "Alíquota (%)"                  , oFont12)
        oPrint:Say (nLin + 363,1210, Transform(nAliqIss, "@E 999.99"), oFont12n)
        
        // Imprime o Valor do ISS
        oPrint:Say (nLin + 326,1500, "Valor do ISS (R$)"                   , oFont12)
        oPrint:Say (nLin + 363,1550, Transform(nValIss,"@E 999,999,999.99"), oFont12n)

        // Imprime Valor de Créditos 
        oPrint:Say (nLin + 326,1950, "Crédito (R$)", oFont12)
        oPrint:Say (nLin + 363,2030, "0,00"        , oFont12n)
        
        // Imprime linha horizontal que separa o quadro de valores do quadro abaixo dos valores nda NF-e
        oPrint:Box (nLin + 377,0130,nLin + 377, 2280)  	   
                        
        // Imprime as linhas verticais para separa os campos do quadro do Município da Prestação do Serviço ...        
        oPrint:Box (nLin + 377,1000, nLin + 468, 1000)
        oPrint:Box (nLin + 377,1600, nLin + 468, 1600)

        // Imprime Município da Prestação do Serviço
        oPrint:Say (nLin + 420,0180, "Município da Prestação do Serviço", oFont12)
        oPrint:Say (nLin + 460,0480, "-----", oFont12n)
		
        // Imprime o Número da Inscrição da Obra
        oPrint:Say (nLin + 420,1160, "Número Inscrição da Obra", oFont12)
        oPrint:Say (nLin + 460,1410, "-----", oFont12n)

        // Imprime o valor aproximado dos Tributos na Nota Fiscal
        oPrint:Say (nLin + 420,1700, "Valor Aproximado dos Tributos/Fonte", oFont12)
        oPrint:Say (nLin + 460,1950, Alltrim(Transform((nTribFed + nTribMun) ,"@E 999,999,999.99")), oFont12n)

        // Imprime linha horizontal que separa o quadro do Município da Prestação de Serviço das Observações Gerais
        oPrint:Box (nLin + 470,0130,nLin + 470, 2280)  	   

        // Imprime o quadro Outras Informações
		oPrint:Say (nLin + 510,0991,"OUTRAS INFORMAÇÕES",oFont14n)

        // Imprime outras informações
        oPrint:Say (nLin + 550,0180, "(1) Esta NFS-e foi emitida com respaldo na Lei nº 14.097/2005;", oFont10)
        oPrint:Say (nLin + 585,0180, "(2) Documento emitido por ME ou EPP optante pelo Simples Nacional;", oFont10) 

        // Visualiza a Nota Fiscal		
		oPRINT:ENDPAGE()
        Return(.T.)
		
		
		
        // ------------------------------------------------------ //
        // CÓDIGO FICARÁ AQUI POR HORA ATÉ O FINAL DA HOMOLOGAÇÃO //
        // ------------------------------------------------------ //  
		
		
		oPrint:Box  (nLin + 1450,0130,nLin + 1580,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		oPrint:Say (nLin + 1490,0180,'Código de Tributação do município',oFont14n)
		oPrint:Say (nLin + 1540,0180,Alltrim(cTribMun)+" / "+Alltrim(cDescTrib),oFont14)

		oPrint:Box  (nLin + 1580,0130,nLin + 1700,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		oPrint:Say (nLin + 1620,0180,'Subitem Lista de Serviços LC 116/03/ Descrição',oFont14n)
		oPrint:Say (nLin + 1670,0180,Alltrim(cCodIss)+" / "+Alltrim(cDescIss),oFont14)

		oPrint:Box  (nLin + 1700,0130,nLin + 1830,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		If cRetIss == "0" .And. !Empty(cMunRet)   // Conforme conversa com Guilherme em 24/08/2016, ficou definido que
												//  sempre que cliente RECOLHE ISS tributação se dará dentro do municipio.
			cNomeMun := ""
			If CC2->(DbSeek(xFilial("CC2")+SA1->A1_EST+cMunRet))                        
				cNomeMun := CC2->CC2_MUN
			EndIf  
			
			cMunRet := UfIBGEUni(SA1->A1_EST)+cMunRet
			oPrint:Say (nLin + 1740,0180,'Cod/Município da incidência do ISSQN',oFont14n)
			oPrint:Say (nLin + 1790,0180,Alltrim(cMunRet)+' / '+Alltrim(cNomeMun),oFont14)
			
			oPrint:Say (nLin + 1740,1475,'Natureza da Operação:',oFont14n)
			oPrint:Say (nLin + 1790,1475,cDescISSST,oFont14)
		Else
			oPrint:Say (nLin + 1740,0180,'Cod/Município da incidência do ISSQN',oFont14n)
			oPrint:Say (nLin + 1790,0180,'4314902 / Porto Alegre',oFont14)
			oPrint:Say (nLin + 1740,1475,'Natureza da Operação:',oFont14n)
			oPrint:Say (nLin + 1790,1475,cDescISSST,oFont14)
		EndIf 
		
		If Len(xPED_CLI) == 0
			aAdd(xPED_CLI ,"      ")        
		EndIf

		nValISS   := 0         
		nValIR    := 0       
		nValInss  := SF2->F2_VALINSS
		nValBru   := SF2->F2_VALBRUT		
		nDescont  := SF2->F2_DESCONT
		nPercTFed := (nTribFed*100)/nValBru
		nPercTMun := (nTribMun*100)/nValBru 		
		nValRet   := SFRetencao() //busca retencoes
		nAlqIRRF  := Posicione("SD2",3,xFIlial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,"Str(SD2->D2_ALQIRRF,5,2)")		
		nAuxValor := SF2->F2_VALBRUT-SF2->F2_VALIRRF-nValRet-nValISS
		nValRet	  := SF2->F2_VALIRRF+nValRet+nValISS  
		If nDescont>0
			nValBru   := SF2->F2_VALBRUT+SF2->F2_DESCONT
		End
		If nAuxValor < 0 
			nAuxValor := 0
		Endif
		   
		
        oPrint:Box (nLin + 1830,0130,nLin + 2281,2280) // Quadro de valores
        
        //PRIMEIRA FILA
		oPrint:Say (nLin + 1900,0180,'Valor dos Serviços: ',oFont14n)
		oPrint:Say (nLin + 1900,0700,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 1920,0180,nLin + 1920,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 1970,0180,'(-)Descontos: ',oFont14)
		oPrint:Say (nLin + 1970,0700,'R$ '+Transform(nDescont,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 1990,0180,nLin + 1990,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2040,0180,'(-)Retenções Federais: ',oFont14)
		oPrint:Say (nLin + 2040,0700,'R$ '+Transform(nValRet,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2060,0180,nLin + 2060,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2110,0180,'(-)ISS Retido na Fonte: ',oFont14)
		oPrint:Say (nLin + 2110,0700,'R$ '+Transform(nValISS,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2130,0180,nLin + 2130,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2180,0180,'Valor Líquido: ',oFont14n)
		oPrint:Say (nLin + 2180,0700,'R$ '+Transform(nAuxValor,"@E 999,999,999.99"),oFont14n)
		
		//SEGUNDA FILA
		oPrint:Say (nLin + 1900,1350,'Valor dos Serviços: ',oFont14n)
		oPrint:Say (nLin + 1900,1900,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 1920,1350,nLin + 1920,2230) //LINHA PARA SEPARAR

		oPrint:Say (nLin + 1970,1350,'(-)Deduções: ',oFont14)
		oPrint:Say (nLin + 1970,1900,'R$ '+Transform(0,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 1990,1350,nLin + 1990,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2040,1350,'(-)Desconto Incondicinado: ',oFont14)
		oPrint:Say (nLin + 2040,1900,'R$ '+Transform(nDescont,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2060,1350,nLin + 2060,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2110,1350,'(=)Base de Cálculo: ',oFont14n)
		oPrint:Say (nLin + 2110,1900,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 2130,1350,nLin + 2130,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2180,1350,'(x)Alíquota:',oFont14)
		oPrint:Line(nLin + 2200,1350,nLin + 2200,2230) //LINHA PARA SEPARAR 
		
		oPrint:Say (nLin + 2250,1350,'(=)Valor do ISS:',oFont14n)

		cTxtRet := Iif(nValPis>0,'Pis('+AllTrim(Transform(nValPis, "@E 999,999,999.99"))+") ",'')+Iif(nValCof>0,'Cofins('+AllTrim(Transform(nValCof, "@E 999,999,999.99"))+") ",'')+Iif(nValCss>0,'Csll('+AllTrim(Transform(nValCss, "@E 999,999,999.99"))+") ",'')

		cAuxMen := ""
		cAuxMen += Alltrim(SC5->C5_MENNOTA) +'-'+ Alltrim(cMENDEMO)+" "+AllTrim(vMens5A)
			        


		If !Empty(cPedAtu)
			cAuxMen +=  " "+"Ped./Repr.: " + AllTrim(cPedAtu) + "/" + AllTrim(SF2->F2_VEND3)
		EndIf   

		If !Empty(xPed_Cli[1])
			cAuxMen +=  " "+"Ped.Cliente:" + AllTrim(xPed_Cli[1])
		End

		cAuxMen2 := ""
		IF SF2->F2_TIPO<>"B"
			cAuxMen2 +=  " "+"Local de Entrega:"
			
			If !Empty(xEndEnt)
				cAuxMen2 +=  " "+AllTrim(xEndEnt)
			Else
				cAuxMen2 +=  " "+AllTrim(xREC_CLI)
			Endif
		ENDIF

		cAuxMen3 := ""
		If !Empty(xMenNot1) //.or. !Empty(xMenNot2) .or. !Empty(xMenNot3)
			cAuxMen3 += "-"+ AllTrim(xMenNot1) /*+ "-" + AllTrim(xMenNot2)+ "-" + AllTrim(xMenNot3)*/
		EndIf   

		oPrint:Box  (nLin + 2280,0130,nLin + 2400,2280) // Quadro Retencoes
		oPrint:Say (nLin + 2320,0180,'Retenções Federais',oFont14n)
		
		oPrint:Say (nLin + 2380,0180,'PIS(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,0280,Transform(nValPis,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,0480,'COFINS(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,0700,Transform(nValCof,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,0880,'CSLL(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,1040,Transform(nValCss,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,1280,'IR(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,1430,Transform(nValIrr,"@E 999,999,999.99"),oFont12)
		
		oPrint:Box  (nLin + 2400,0130,nLin + 2560,2280) // Quadro Observacao 
		oPrint:Say (nLin + 2440,0180,'Outras informações:',oFont14n)
		oPrint:Say (nLin + 2490,0180,'Valor aproximado do(s) Tributo(s): R$ '+Alltrim(Transform(nTribFed,"@E 999,999,999.99"))+' ('+Alltrim(Transform(nPercTFed,"@E 999.99"))+'%) Federal e R$ '+Alltrim(Transform(nTribMun,"@E 999,999,999.99"))+' ('+Alltrim(Transform(nPercTMun,"@E 999.99"))+'%) Municipal.',oFont14) 
		oPrint:Say (nLin + 2540,0180,'RPS: '+cDoc,oFont14)
	
		oPrint:Box  (nLin + 2560,0130,nLin + 2770,2280) // Quadro Protocolo
		oPrint:SayBitmap (nLin + 2570,0210,cBitMapPoa,0193,0180)
	   	oPrint:Say (nLin + 2600,0650,Alltrim('Prefeitura de Porto Alegre - Secretaria da Fazenda'),oFont12n)
		oPrint:Say (nLin + 2650,0650,'Rua Siqueira Campos, 1330 - 4 andar - Bairro Centro Histórico - Cep: 90.010.907 - Porto Alegre RS' ,oFont12)
		oPrint:Say (nLin + 2700,0650,'Tel: 156 (opção 4) ou (51) 3289-0140 (chamadas de outras cidades)' ,oFont12)
		oPrint:Say (nLin + 2750,0650,'E-mail: nfse@smf.prefpoa.com.br' ,oFont12)

		oFontnOTA := TFont():New("Arial"         ,9, 18,.T.,.T.,5,.T.,5,.T.,.F.)
		cAno := substr(Dtos(SF2->F2_EMISSAO),1,4)//substr(Dtoc(SF2->F2_EMISSAO),7,4)		
		oPrint:Say (nLin + 0165,0210,"Nº:"+cAno+"/"+AllTrim(cValToChar(Val(substr(SF2->F2_NFELETR,5,11)))),oFont20n)
		
		oPrint:Say(nLin + 0180,0600,"| Emitida em:",oFont12n)   
		oPrint:Say(nLin + 0230,0600,"| "+Dtoc(SF2->F2_EMISSAO),oFont12n)   

		oPrint:Say(nLin + 0180,1100,"| Competência: ",oFont12n)   
		oPrint:Say(nLin + 0230,1100,"| "+Dtoc(SF2->F2_EMISSAO),oFont12n)   
        
		oPrint:Say(nLin + 0180,1600,"| Código de Verificação: ",oFont12n)   
		oPrint:Say(nLin + 0230,1600,"| "+IIF(EMPTY(SF2->F2_CODNFE),'NÃO AUTORIZADA',SF2->F2_CODNFE),oFont12n)

		oPrint:Box  (nLin + 0260,0130,nLin + 0300,2280) // SEPARADOR CABECALHO E DADOS DA EMPRESA
		oPrint:Box  (nLin + 0260,0130,nLin + 0580,2280) // DADOS EMPRESA

		oPrint:SayBitmap (nLin + 0265,0230,cBitMap,0400,0320)
	   	oPrint:Say (nLin + 0320,0730,Alltrim(SM0->M0_NOMECOM),oFont14n)
		oPrint:Say (nLin + 0380,0730,'CNPJ: '                 + Transform(SM0->M0_CGC, '@R 99.999.999/9999-99') ,oFont14n)
		oPrint:Say (nLin + 0380,1700,'Inscrição Municipal: '  + Alltrim(SM0->M0_INSCM),oFont14n)
		oPrint:Say (nLin + 0445,0730, Alltrim(SM0->M0_ENDENT) + ", "  + Alltrim(SM0->M0_COMPCOB) + ", " + Alltrim(SM0->M0_BAIRCOB)+", CEP:"+Transform(SM0->M0_CEPENT, '@R 99999-999') ,oFont14)
		oPrint:Say (nLin + 0500,0730,Alltrim(SM0->M0_CIDCOB)  + " - " + Alltrim(SM0->M0_ESTCOB) ,oFont14)
		
		oPrint:Say (nLin + 0560,0730,'Telefone: ' + Transform(Alltrim(SM0->M0_TEL), '@R (99)9999-9999') ,oFont14)  
		oPrint:Say (nLin + 0560,1400,'E-mail: atendimento@zenvia.com' ,oFont14)

		SA1->( dbSetOrder( 1 ) )    
		SA1->( dbSeek( xFilial('SA1')+SF2->F2_CLIENTE+SF2->F2_LOJA, .f. ) )
		cNom 		:= SA1->A1_NOME
		cCod 		:= SA1->A1_COD
		cEnd 		:= Alltrim(SA1->A1_END)
		cMun 		:= SA1->A1_MUN+', '+ Alltrim(SA1->A1_BAIRRO)
		cCGC 		:= SA1->A1_CGC
		cInM 		:= SA1->A1_INSCRM
		cEst 		:= SA1->A1_EST 
		cPedido   	:= space(6)		
		L_Uss     	:= .F.
		cDesSub 	:= ""
		cDesItem 	:= "" 
		cPedAtu 	:= ""
		aIteSer     := {}
		xPED_CLI 	:={}                                                     // Numero de Pedido  
		cDoc		:=""
		cTes		:=""
		nDescont	:=0
		
		DbSelectArea("SD2") ; DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
			cPedido   := SD2->D2_PEDIDO
			cDoc   	  := SD2->D2_DOC 
			cTes   	  := SD2->D2_TES
			cCodIss	  := SD2->D2_CODISS
			cDescIss  := Posicione("SX5",1,xFilial("SX5")+"60"+cCodIss,"X5_DESCRI")
	        cCodSer 	:= ""
	        cCodSerMun 	:= ""
	        cDescSer 	:= ""
			cPedAtu := SD2->D2_PEDIDO
				
			dbSelectArea('SD2')
			dbSetOrder(7)
			DbSkip()     
			
		EndDo
		aIteSer := {}

		cOsn 	:= ""//SubStr(SE1->E1_OSN,1,9)
		cNumDem := ""//SE1->E1_NUM
		cDI		:= ""//SE1->E1_DI
		cLIRE	:= ""//SE1->E1_LIRE
		cCONHEC	:= ""//SE1->E1_CONHEC
		cMERCEL	:= ""//SE1->E1_MERCEL
		cIMPCEL	:= ""//SE1->E1_IMPCEL
		cVEICEL	:= ""//SE1->E1_VEICEL
		cEXPCEL	:= ""//SE1->E1_EXPCEL
		cREFCLI	:= ""//SE1->E1_REFCLI                                 
		cMENDEMO:= ""//SE1->E1_MENDEMO                                 		
		vMens5A	:= ""
		cIncrMun:= ""
		cCep    := ""
		cTel    := ""
		xEndEnt	:= ""
		xREC_CLI:= ""
		cRetIss := ""
		cMunRet := ""
		xMenNot1:= ""
		xMenNot2:= ""
		xMenNot3:= ""
		aMemo:= {}  
		cTribMun:= ""
		cDescTrib:= ""
		

		If !Empty(cPedido)		
			dbSelectArea("SC5")
			dbSeek(XFILIAL("SC5") + cPedido,.F.)

			// Quebra as linhas das observações do quadro de discriminação em um array
			If !VAZIO(SC5->C5_OBSNFSE)
				aMemo := StrTokArr(SC5->C5_OBSNFSE, Chr(10))
			EndIf

			If SC5->C5_TIPO $ "DB"
				dbSelectArea("SA2")
				dbSeek(XFILIAL("SA2") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
				
				cIncrMun 	:= SA2->A2_INSCRM
				cCep    	:= SA2->A2_CEP
				cTel    	:= "("+Alltrim(SA2->A2_DDD)+") "+SA2->A2_TEL
				xREC_CLI 	:= ""
			Else
				dbSelectArea("SA1")
				dbSeek(XFILIAL("SA1") + Sf2->F2_CLIENTE + Sf2->F2_Loja)
				
				cIncrMun 	:= SA1->A1_INSCRM
				cCep    	:= SA1->A1_CEP
				cTel    	:= "("+Alltrim(SA1->A1_DDD)+") "+SA1->A1_TEL
				cEmail    	:= SA1->A1_EMAIL
				xREC_CLI 	:= AllTrim(SA1->A1_ENDENT) + "  " +AllTrim(SA1->A1_BAIRROE) + "  " +Transform(SA1->A1_CEPE,"@R 99999-999") /*+ "   " +AllTrim(SA1->A1_MUNENT)+ "  "+ If(SA1->A1_ESTENT<>"EX",SA1->A1_ESTENT,If(Empty(SA1->A1_PAIS2),"",AllTrim(SA1->A1_PAIS2)))*/          // Endereco de Entrega

				cRetIss 	:= SF2->F2_RECISS 				

				If cRetIss == "1"
					If !Upper(SA1->A1_EST) == "EX"
						cMunRet := SA1->A1_COD_MUN
					Else
						cMunRet := "99999"
					EndIf
				EndIf
			EndIf
			
			xMenNot1:= Substring(SC5->C5_MENNOTA,1,42)

			xEndEnt	:= ""
			
			DbSelectArea("SM4")
			DbSetOrder(1)
			If DbSeek(xfilial("SM4")+SC5->C5_MENPAD)
				If !Empty(SM4->M4_FORMULA)            
					vMens5A := ALLTRIM(SM4->M4_FORMULA)
				EndIf
			EndIf
		EndIf

		oPrint:Box  (nLin + 0580,0130,nLin + 0610,2280) // SEPARADOR
		oPrint:Box  (nLin + 0609,0130,nLin + 0940,2280) //DADOS DO TOMADOR DE SERVIÇO
		
		oPrint:Say (nLin + 0640,0180,'Tomador do(s) Serviço(s)',oFont14n)
		oPrint:Line(nLin + 0660,0180,nLin + 0660,2230) //LINHA PARA SEPARAR O TOMADOR
	
		oPrint:Say (nLin + 0720,0180,'CNPJ: '+Transform(cCGC, '@R 99.999.999/9999-99') ,oFont14n)
		oPrint:Say (nLin + 0770,0180,Alltrim(cNom)+"("+Alltrim(cCod)+")",oFont14n)
		oPrint:Say (nLin + 0720,1300,'Inscrição Municipal: '+cInM,oFont14n)
		oPrint:Say (nLin + 0825,0180, Alltrim(cEnd)+", CEP: " +  Transform(cCep, '@R 99999-999'),oFont14)
		oPrint:Say (nLin + 0870,0180,MiddleTrim(cMun)+' - '+Alltrim(cEst)  ,oFont14)
		
		oPrint:Say (nLin + 0920,0180,'Telefone: ' + Alltrim(cTel) ,oFont14)  
		oPrint:Say (nLin + 0920,1150,'E-mail: ' + Alltrim(cEmail),oFont14)

		oPrint:Say (nLin + 0980,0180,'Discriminação do(s) Serviço(s)',oFont14n) 
		oPrint:Line(nLin + 1000,0180,nLin + 1000,2230) //LINHA PARA SEPARAR A DISCRIMINACAO		



		For nx:=1 to len(aMemo)
				//estou verificando se tem algo em branco na posicao, se tiver ele segue, caso nao contenha nada ele pula.
				//foi necessario usar essa funcao pois empty nao estava funcionando
				If AT(" ", aMemo[nx])==0
					Loop
				EndIf			
				oPrint:Say (nLin + 1050,0180,substr(aMemo[nx],1,118),oFont12)//'EXIG. SUSPENSA POR DEC. JUD. - PROC. N 0069705-04.2015.8.21.0001'
				if len(aMemo[nx])>118
					nLin:=nLin+40
					oPrint:Say (nLin + 1050,0180,substr(aMemo[nx],119,100),oFont12)
				EndIf 
				nLin:=nLin+40
		Next
		 
		cQuery := " SELECT TOP 5 LTrim(rTrim(E1_NUM)) AS E1_NUM, E1_VENCREA   "
		cQuery += " ,E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO, E1_PARCELA "
		cQuery += " ,E1_IRRF,E1_PIS,E1_COFINS,E1_CSLL,E1_TIPO "
		cQuery += " FROM SE1010  "
		cQuery += " WHERE D_E_L_E_T_ != '*' "
		cQuery += " AND E1_PREFIXO  = '"+SF2->F2_SERIE+"' "
		cQuery += " AND E1_NUM  = '"+SF2->F2_DOC+"' "
	  //	cQuery += " AND E1_TIPO  = 'NF' "
	//	cQuery += " AND E1_SALDO > 0 "
		cQuery += " ORDER BY E1_PARCELA "
		TCQuery cQuery ALIAS "TMPSE1" NEW

		TCSetField("TMPSE1","E1_SALDO"	,"N",14,2) 
		TCSetField("TMPSE1","E1_VENCREA","D",8,0) 
        nAux := 1                              
        nValPis := 0
        nValCof := 0
        nValCss := 0
        nValIrr := 0 
        oPrint:Say (nLin + 1390,0180,"Vencimento:" ,oFont10n)
        
		While !TMPSE1->(EOF()) 
		    If Alltrim(TMPSE1->E1_TIPO)=='NF'
		        nValPis += TMPSE1->E1_PIS
		        nValCof += TMPSE1->E1_COFINS
		        nValCss += TMPSE1->E1_CSLL
		        nValIrr += TMPSE1->E1_IRRF
		    	    
			    If nAux == 1
					oPrint:Say (nLin + 1430,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				ElseIf nAux == 2
					oPrint:Say (nLin + 1470,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				ElseIf nAux == 3
					oPrint:Say (nLin + 1510,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				ElseIf nAux == 4
					oPrint:Say (nLin + 1550,0180,TMPSE1->E1_PARCELA +" - "+ DTOC(TMPSE1->E1_VENCREA) +" - R$ "+Transform(TMPSE1->E1_SALDO,"@E 999,999,999.99") ,oFont10n)
				EndIf
			
				nAux++
			EndIf
			TMPSE1->(DbSkip())
		EndDo	
		TMPSE1->(DbCloseArea())
		//oPrint:Box  (0100,0200,3250 ,2300) // Quadro Grande nfs
		 
		If nLin+1740>2090                                       
			oPRINT:ENDPAGE()
			oPrint:StartPage()   // Inicia uma nova página
			nLin := -1350
		EndIf

		cISSST	  := Posicione("SF4",1,xFIlial("SF4")+cTes,"F4_ISSST")
		cDescISSST:= ""
		If !empty(cISSST)
			If Alltrim(cISSST)=="1"
				cDescISSST:= "Tributação no município"
			EndIf
		 	If Alltrim(cISSST)=="2"
				cDescISSST:= "Tributação fora do município"
			EndIf
			If Alltrim(cISSST)=="3"
				cDescISSST:= "Isento"
			EndIf
			If Alltrim(cISSST)=="4"
				cDescISSST:= "Imune"
			EndIf
			If Alltrim(cISSST)=="5"
				cDescISSST:= "Exigibilidade Susp. Judicial"
			EndIf
			If Alltrim(cISSST)=="6"
				cDescISSST:= "Exigibilidade Sup. Proc. Adm."
			EndIf
		EndIf     
        
		
		nAuxLin := 1330
		DbSelectArea("SD2") ; DbSetOrder(7)
		DbSeek( xFilial("SD2") + space(10) + cPrefix + cNum , .T.)
		Do While !Eof() .And. D2_FILIAL + Space(10) + D2_SERIE + D2_DOC <= xFilial("SD2") + Space(10) + cPrefix + cNum
			
			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSeek( xFilial("SC6")+ SD2->D2_PEDIDO + SD2->D2_ITEMPV)
			aAdd(xPED_CLI ,SC6->C6_PEDCLI)
			
			vDesc := ""
			dbSelectArea("SB5")
			dbSetOrder(1)
			If dbSeek( xFilial("SB5")+ Alltrim(SC6->C6_PRODUTO), .F.)
				vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
			Else
				vDesc := Alltrim(SC6->C6_PRODUTO) + ' ' + AllTrim( SC6->C6_DESCRI )
			EndIf
			Desc := if(empty(MemoLine(vDesc,70,2,1,.T.)), vDesc, MemoLine(vDesc,70,1,1,.T.))

			dbSelectArea("SB1")
			dbSetOrder(1)
			If dbSeek( xFilial("SB1")+ Alltrim(SC6->C6_PRODUTO), .F.)
				cTribMun:=SB1->B1_TRIBMUN
				cDescTrib:=Posicione("CCQ",1,xFilial("CCQ")+cTribMun,"CCQ_DESC")
				If !Empty(SB1->B1_ALIQISS)
					nAliqIss := SB1->B1_ALIQISS
				Else
					nAliqIss := GETMV("MV_ALIQISS")
				EndIf
			Else
					nAliqIss := GETMV("MV_ALIQISS")
			EndIf
		
			nAuxLin += 50
			dbSelectArea('SD2')
			dbSetOrder(7)
			DbSkip()     
		EndDo
		
		oPrint:Box  (nLin + 1450,0130,nLin + 1580,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		oPrint:Say (nLin + 1490,0180,'Código de Tributação do município',oFont14n)
		oPrint:Say (nLin + 1540,0180,Alltrim(cTribMun)+" / "+Alltrim(cDescTrib),oFont14)

		oPrint:Box  (nLin + 1580,0130,nLin + 1700,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		oPrint:Say (nLin + 1620,0180,'Subitem Lista de Serviços LC 116/03/ Descrição',oFont14n)
		oPrint:Say (nLin + 1670,0180,Alltrim(cCodIss)+" / "+Alltrim(cDescIss),oFont14)

		oPrint:Box  (nLin + 1700,0130,nLin + 1830,2280) //cODIGO DE tRIBUTACAO DO MUNICIPIO
		If cRetIss == "0" .And. !Empty(cMunRet)   // Conforme conversa com Guilherme em 24/08/2016, ficou definido que
												//  sempre que cliente RECOLHE ISS tributação se dará dentro do municipio.
			cNomeMun := ""
			If CC2->(DbSeek(xFilial("CC2")+SA1->A1_EST+cMunRet))                        
				cNomeMun := CC2->CC2_MUN
			EndIf  
			
			cMunRet := UfIBGEUni(SA1->A1_EST)+cMunRet
			oPrint:Say (nLin + 1740,0180,'Cod/Município da incidência do ISSQN',oFont14n)
			oPrint:Say (nLin + 1790,0180,Alltrim(cMunRet)+' / '+Alltrim(cNomeMun),oFont14)
			
			oPrint:Say (nLin + 1740,1475,'Natureza da Operação:',oFont14n)
			oPrint:Say (nLin + 1790,1475,cDescISSST,oFont14)
		Else
			oPrint:Say (nLin + 1740,0180,'Cod/Município da incidência do ISSQN',oFont14n)
			oPrint:Say (nLin + 1790,0180,'4314902 / Porto Alegre',oFont14)
			oPrint:Say (nLin + 1740,1475,'Natureza da Operação:',oFont14n)
			oPrint:Say (nLin + 1790,1475,cDescISSST,oFont14)
		EndIf 
		
		If Len(xPED_CLI) == 0
			aAdd(xPED_CLI ,"      ")        
		EndIf

		nValISS   := 0         
		nValIR    := 0       
		nValInss  := SF2->F2_VALINSS
		nValBru   := SF2->F2_VALBRUT		
		nDescont  := SF2->F2_DESCONT
		nPercTFed := (nTribFed*100)/nValBru
		nPercTMun := (nTribMun*100)/nValBru 		
		nValRet   := SFRetencao() //busca retencoes
		nAlqIRRF  := Posicione("SD2",3,xFIlial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,"Str(SD2->D2_ALQIRRF,5,2)")		
		nAuxValor := SF2->F2_VALBRUT-SF2->F2_VALIRRF-nValRet-nValISS
		nValRet	  := SF2->F2_VALIRRF+nValRet+nValISS  
		If nDescont>0
			nValBru   := SF2->F2_VALBRUT+SF2->F2_DESCONT
		End
		If nAuxValor < 0 
			nAuxValor := 0
		Endif
		   
		
        oPrint:Box (nLin + 1830,0130,nLin + 2281,2280) // Quadro de valores
        
        //PRIMEIRA FILA
		oPrint:Say (nLin + 1900,0180,'Valor dos Serviços: ',oFont14n)
		oPrint:Say (nLin + 1900,0700,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 1920,0180,nLin + 1920,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 1970,0180,'(-)Descontos: ',oFont14)
		oPrint:Say (nLin + 1970,0700,'R$ '+Transform(nDescont,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 1990,0180,nLin + 1990,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2040,0180,'(-)Retenções Federais: ',oFont14)
		oPrint:Say (nLin + 2040,0700,'R$ '+Transform(nValRet,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2060,0180,nLin + 2060,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2110,0180,'(-)ISS Retido na Fonte: ',oFont14)
		oPrint:Say (nLin + 2110,0700,'R$ '+Transform(nValISS,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2130,0180,nLin + 2130,1025) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2180,0180,'Valor Líquido: ',oFont14n)
		oPrint:Say (nLin + 2180,0700,'R$ '+Transform(nAuxValor,"@E 999,999,999.99"),oFont14n)
		
		//SEGUNDA FILA
		oPrint:Say (nLin + 1900,1350,'Valor dos Serviços: ',oFont14n)
		oPrint:Say (nLin + 1900,1900,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 1920,1350,nLin + 1920,2230) //LINHA PARA SEPARAR

		oPrint:Say (nLin + 1970,1350,'(-)Deduções: ',oFont14)
		oPrint:Say (nLin + 1970,1900,'R$ '+Transform(0,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 1990,1350,nLin + 1990,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2040,1350,'(-)Desconto Incondicinado: ',oFont14)
		oPrint:Say (nLin + 2040,1900,'R$ '+Transform(nDescont,"@E 999,999,999.99"),oFont14)
		oPrint:Line(nLin + 2060,1350,nLin + 2060,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2110,1350,'(=)Base de Cálculo: ',oFont14n)
		oPrint:Say (nLin + 2110,1900,'R$ '+Transform(nValBru,"@E 999,999,999.99"),oFont14n)
		oPrint:Line(nLin + 2130,1350,nLin + 2130,2230) //LINHA PARA SEPARAR
		
		oPrint:Say (nLin + 2180,1350,'(x)Alíquota:',oFont14)
		oPrint:Line(nLin + 2200,1350,nLin + 2200,2230) //LINHA PARA SEPARAR 
		
		oPrint:Say (nLin + 2250,1350,'(=)Valor do ISS:',oFont14n)

		cTxtRet := Iif(nValPis>0,'Pis('+AllTrim(Transform(nValPis, "@E 999,999,999.99"))+") ",'')+Iif(nValCof>0,'Cofins('+AllTrim(Transform(nValCof, "@E 999,999,999.99"))+") ",'')+Iif(nValCss>0,'Csll('+AllTrim(Transform(nValCss, "@E 999,999,999.99"))+") ",'')

		cAuxMen := ""
		cAuxMen += Alltrim(SC5->C5_MENNOTA) +'-'+ Alltrim(cMENDEMO)+" "+AllTrim(vMens5A)
			        


		If !Empty(cPedAtu)
			cAuxMen +=  " "+"Ped./Repr.: " + AllTrim(cPedAtu) + "/" + AllTrim(SF2->F2_VEND3)
		EndIf   

		If !Empty(xPed_Cli[1])
			cAuxMen +=  " "+"Ped.Cliente:" + AllTrim(xPed_Cli[1])
		End

		cAuxMen2 := ""
		IF SF2->F2_TIPO<>"B"
			cAuxMen2 +=  " "+"Local de Entrega:"
			
			If !Empty(xEndEnt)
				cAuxMen2 +=  " "+AllTrim(xEndEnt)
			Else
				cAuxMen2 +=  " "+AllTrim(xREC_CLI)
			Endif
		ENDIF

		cAuxMen3 := ""
		If !Empty(xMenNot1) //.or. !Empty(xMenNot2) .or. !Empty(xMenNot3)
			cAuxMen3 += "-"+ AllTrim(xMenNot1) /*+ "-" + AllTrim(xMenNot2)+ "-" + AllTrim(xMenNot3)*/
		EndIf   

		oPrint:Box  (nLin + 2280,0130,nLin + 2400,2280) // Quadro Retencoes
		oPrint:Say (nLin + 2320,0180,'Retenções Federais',oFont14n)
		
		oPrint:Say (nLin + 2380,0180,'PIS(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,0280,Transform(nValPis,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,0480,'COFINS(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,0700,Transform(nValCof,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,0880,'CSLL(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,1040,Transform(nValCss,"@E 999,999,999.99"),oFont12)
		
		oPrint:Say (nLin + 2380,1280,'IR(R$):   ',oFont12n)
		oPrint:Say (nLin + 2380,1430,Transform(nValIrr,"@E 999,999,999.99"),oFont12)
		
		oPrint:Box  (nLin + 2400,0130,nLin + 2560,2280) // Quadro Observacao 
		oPrint:Say (nLin + 2440,0180,'Outras informações:',oFont14n)
		oPrint:Say (nLin + 2490,0180,'Valor aproximado do(s) Tributo(s): R$ '+Alltrim(Transform(nTribFed,"@E 999,999,999.99"))+' ('+Alltrim(Transform(nPercTFed,"@E 999.99"))+'%) Federal e R$ '+Alltrim(Transform(nTribMun,"@E 999,999,999.99"))+' ('+Alltrim(Transform(nPercTMun,"@E 999.99"))+'%) Municipal.',oFont14) 
		oPrint:Say (nLin + 2540,0180,'RPS: '+cDoc,oFont14)
	
		oPrint:Box  (nLin + 2560,0130,nLin + 2770,2280) // Quadro Protocolo
		oPrint:SayBitmap (nLin + 2570,0210,cBitMapPoa,0193,0180)
	   	oPrint:Say (nLin + 2600,0650,Alltrim('Prefeitura de Porto Alegre - Secretaria da Fazenda'),oFont12n)
		oPrint:Say (nLin + 2650,0650,'Rua Siqueira Campos, 1330 - 4 andar - Bairro Centro Histórico - Cep: 90.010.907 - Porto Alegre RS' ,oFont12)
		oPrint:Say (nLin + 2700,0650,'Tel: 156 (opção 4) ou (51) 3289-0140 (chamadas de outras cidades)' ,oFont12)
		oPrint:Say (nLin + 2750,0650,'E-mail: nfse@smf.prefpoa.com.br' ,oFont12)

		oPRINT:ENDPAGE()
	
	EndIf
RestArea(aArea)
Return Nil                                                         

Static Function SFRetencao()

	Local aArea    := GetArea()
	Local aAreaSE1 := SE1->(GetArea())
	Local nVal     := 0
	
	dbSelectArea("SE1")
	dbSetOrder(1)
	dbSeek( xFilial("SE1") + SF2->F2_PREFIXO + SF2->F2_DOC )
	
While SF2->F2_PREFIXO + SF2->F2_DOC == E1_PREFIXO + E1_NUM .AND. !EOF() .AND. /*EMPTY(E1_BAIXA) .And.*/ !L_USS
	
	If SE1->E1_TIPO $ 'CF-/PI-/CS-/'
		
		nVal += SE1->E1_VALOR
		
		dbSelectArea('SE1')
		dbSkip()
		Loop
		
	EndIf
	
	If SE1->E1_TIPO $ 'IR-/'
		
		nValIR += SE1->E1_VALOR
		
		dbSelectArea('SE1')
		dbSkip()
		Loop
		
	EndIf
	
	If SE1->E1_TIPO $ 'IS-/'
		
		nValISS += SE1->E1_VALOR
		
		dbSelectArea('SE1')
		dbSkip()
		Loop
		
	EndIf
	
	If SE1->E1_TIPO $ 'NF /'
		//Se for a impressao do boleto
		//If SA1->A1_FORMCOB $ '1'
		//	aAdd (aCCB, { SE1->(Recno()) } )//Guardo o recno, depois vou nele e imprimo o boleto
		//EndIf                    	
		
		//Se for a impressao da duplicata
		//If SA1->A1_FORMCOB $ '2'
		//	aAdd (aDuplic, { SE1->(Recno()) } )//Guardo o recno, depois vou nele e imprimo o boleto
		//EndIf
	EndIf
	
	dbSelectArea('SE1')
	dbSkip()
	
	
End

RestArea(aAreaSE1)
RestArea(aArea)
Return(nVal)

Static Function UfIBGEUni (cUf)
Local nX         := 0
Local cRetorno   := ""
Local aUF        := {}

aadd(aUF,{"RO","11"})
aadd(aUF,{"AC","12"})
aadd(aUF,{"AM","13"})
aadd(aUF,{"RR","14"})
aadd(aUF,{"PA","15"})
aadd(aUF,{"AP","16"})
aadd(aUF,{"TO","17"})
aadd(aUF,{"MA","21"})
aadd(aUF,{"PI","22"})
aadd(aUF,{"CE","23"})
aadd(aUF,{"RN","24"})
aadd(aUF,{"PB","25"})
aadd(aUF,{"PE","26"})
aadd(aUF,{"AL","27"})
aadd(aUF,{"SE","28"})
aadd(aUF,{"BA","29"})
aadd(aUF,{"MG","31"})
aadd(aUF,{"ES","32"})
aadd(aUF,{"RJ","33"})
aadd(aUF,{"SP","35"})
aadd(aUF,{"PR","41"})
aadd(aUF,{"SC","42"})
aadd(aUF,{"RS","43"})
aadd(aUF,{"MS","50"})
aadd(aUF,{"MT","51"})
aadd(aUF,{"GO","52"})
aadd(aUF,{"DF","53"})
aadd(aUF,{"EX","99"})

If !Empty(cUF)
	nX := aScan(aUF,{|x| x[1] == cUF})
	If nX == 0
		nX := aScan(aUF,{|x| x[2] == cUF})
		If nX <> 0
			cRetorno := aUF[nX][1]
		EndIf
	Else
		cRetorno := aUF[nX][2]
	EndIf
Else
	cRetorno :=  ""
EndIf

RETURN cRetorno

Static Function MiddleTrim(cText)
    Local cClean := ""
    Local cLast := " "
    Local nLen := Len(cText)
    Local i
    Local cChar
    For i := 1 To nLen
        cChar := Substr(cText, i, 1)
        If cChar != " "
            cClean += cChar
        ElseIf cLast != " "
            cClean += " "
        EndIf
        cLast := cChar
    Next
    If Substr(cClean, Len(cClean), 1) == " "
        cClean := Substr(cClean, 1, Len(cClean) - 1)
    EndIf
Return cClean
