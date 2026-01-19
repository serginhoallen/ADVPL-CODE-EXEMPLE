#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#DEFINE  ENTER CHR(13)+CHR(10) 

// #########################################################################################
// Sosys Business Insight                                                                 ##
// -------------------------------------------------------------------------------------- ##
// Fonte: BaixaCob.PRW                                                                    ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                     		      ##
// Data......: 24/11/2020                                                                 ##
// Objetivo..: Baixa os títulos com base em planilha da Total Voice                       ##
//             PREFIXO / TIPO / E1_NUM / PARCELA / Data Baixa  / Mot Baixa / Val Baixa	  ##
// #########################################################################################

USER FUNCTION BaixaTV()

	Local oTelaIni
 
	Private cArquivo1   :=	""
	Private cArquivo2   :=	""
	Private cArquivo3   :=	""
    Private nTarifa     :=  3.67
	Private oFile1 	    := 	Nil
  	Private oFile2 	    := 	Nil
	Private oDest 	    := 	Nil
	Private oConfirm    := 	Nil
	Private cCaminho1   := "" 
	Private cDest       := "SCT"
	Private cVen1	    := Space(15)
	Private cVen2       := Space(15)
 
    Private oVerde    := LoadBitmap(GetResources(),'br_verde')
    Private oVermelho := LoadBitmap(GetResources(),'br_vermelho')
    Private oAzul     := LoadBitmap(GetResources(),'br_azul')
    Private oAmarelo  := LoadBitmap(GetResources(),'br_amarelo')
    Private oPreto    := LoadBitmap(GetResources(),'br_preto')
    Private oLaranja  := LoadBitmap(GetResources(),'br_laranja')
    Private oCinza    := LoadBitmap(GetResources(),'br_cinza')
    Private oBranco   := LoadBitmap(GetResources(),'br_branco')
    Private oPink     := LoadBitmap(GetResources(),'br_pink')
    Private oCancel   := LoadBitmap(GetResources(),'br_cancel')
    Private oEncerra  := LoadBitmap(GetResources(),'br_marrom')

	@ 200,001 TO 430,300 DIALOG oTelaIni TITLE 'Atualização de titulos'

	@ 002,002 TO 040,150 OF oTelaIni Pixel

	@ 005,008 Say "Arquivo de Importação"  OF oTelaIni Pixel
	@ 051,008 Say "Tarifa Cartão"          OF oTelaIni Pixel

	@ 014,008 MSGET  oFile1 VAR cArquivo1 WHEN .F. SIZE 100,09  OF oTelaIni Pixel

	@ 060,008 MSGET  oFile2 VAR nTarifa  SIZE 060,09  OF oTelaIni Pixel

	@ 014,114 BUTTON "Abrir"    SIZE 30,11  ACTION (fSelecFile(@cArquivo1,@cCaminho1))             OF oTelaIni Pixel
	@ 095,085 BUTTON "Cancelar" SIZE 30,12  ACTION (oTelaIni:End()) Message "Cancelar Importação"  OF oTelaIni Pixel
	@ 095,118 BUTTON oConfirm PROMPT "Confirmar" 	SIZE 30,12 	ACTION ( IIF(fValida(),oTelaIni:End(),) ) Message "Confirmar Importação"  OF oTelaIni Pixel

	Activate Dialog oTelaIni Centered        

Return

// Função que abre janela para permitir usuário selecionar o arquivo a ser utilizado
Static Function fSelecFile(cArquivo,cCaminho)

	Local cTipoArq	:= "Arquivo (*.CSV)        | *.CSV | "
	Local nI := 0

	cCaminho		:= cGetFile(cTipoArq,"Escolha o caminho do Arquivo")
	
	For nI:=Len(cCaminho) TO 1 Step -1
		If SubStr(cCaminho,nI,1) == "\"
			cArquivo :=	SubsTr(cCaminho,nI+1,Len(cCaminho))
			Exit
		EndIf
	Next nI

Return

// Função que verifica se o arquivo a ser importador foi selecionado
Static Function fValida()

	Local lRet := .T.	

    /*If nTarifa == 0
	   Aviso("Tarifa de Cartão","Tarifa de Cartão não informada. Verifique!",{"OK"})
	   Return .F.
	Endif */  

	If Empty(cArquivo1) 
		If Empty(cArquivo1)
			Aviso("Escolha o arquivo de Importação","Clique no botão Abrir e selecione um arquivo.",{"OK"})
			Return .F.
		EndIf
	Else
		// Processa({|| fExcImport()})
        MsgRun("Aguarde! Baixando Títulos do Arquivo ...", "Atenção!",{|| fExcImport() })		
	EndIf

Return lRet

// Função que realiza a leitura do arquivo selecionado e realiza os registros de baixas
Static Function fExcImport

	Local nRegua,nW	:= 0
	Local _nHa		:= Nil
	Local cLinha	:= "" 
	Local cRet		:= ""
	Local aErro		:= {}
  //Local lCanc		:= .F.
    Local aTaxas    := {}
	Local aIssqn    := {}
    Local aCartao   := {}
    Local aRecebido := {}
    Local nContar   := 0
    Local lJaExiste := .F.
    Local nLinhaB   := 0

    Local aConsulta := {}

	nColMes 		:= 4
	cVend 			:= "" 
	cDoc 			:= "" 
	cAtt			:= ""    
	cLoja			:= ""
	cBanco			:= ""
	cAgencia		:= ""
	cConta			:= ""
	dBaixa			:= ddatabase
	dCredito		:= ddatabase
	aBaixa			:= {}
    nLinhaB         := 0
    aConsulta       := {}

	//ABRE O ARQUIVO TEXTO E SOBE PARA BUFFER
	If (_nHa := FT_FUse(AllTrim(Alltrim(cCaminho1))))== -1
		help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
	
	nRegua := FT_FLASTREC()
	Procregua(nRegua)
	FT_FGOTOP()
	nPerReg  := 0
	nInc     := 100 / nRegua
	nCnt	 := 0		

 	IF !MsgYesNo("Deseja realmente dar um update ? ")	
		Return	
	EndIf

	While !FT_FEOF()

		nPerReg += nInc
		Incproc("Carregando Arquivo... "+Str(nPerReg,6,2)+"%")
		cLinha 	:= FT_FREADLN()
		nCnt++

		/*If nCnt==51
			return
		EndIf*/        

		aTmp 	:= {}
		aTmp 	:= separa(cLinha,';',.T.) //Coluna 1: DE	Coluna 2: PARA
		
		If !( Len(aTmp)>0 )
			FT_FSKIP()
			Loop
		EndIf
		
		//Se a linha for a Linha 1 (cabeçalho) pula para a proxima
		If nCnt == 1
			FT_FSKIP()
			Loop
		EndIf

        // Se array com elementos tods em branco, lê próximo registro
		If Alltrim(aTmp[01]) + Alltrim(aTmp[02]) + Alltrim(aTmp[03]) + Alltrim(aTmp[04]) + Alltrim(aTmp[05]) + ;
           Alltrim(aTmp[06]) + Alltrim(aTmp[07]) + Alltrim(aTmp[08]) + Alltrim(aTmp[09]) + Alltrim(aTmp[10]) + ;
           Alltrim(aTmp[11]) + Alltrim(aTmp[12]) + Alltrim(aTmp[13]) == ""
		   nLinhaB += 1
		   If nLinhaB >=15
		      Exit
		   Else
		      FT_FSKIP()
		      Loop
		   Endif
		EndIf

		//Valida valores
		/*
		if VALTYPE(aTmp[12]) <> "N"
			aTmp[12] := val(aTmp[12])
		EndIf
		if VALTYPE(aTmp[13]) <> "N"
			aTmp[13] := val(aTmp[13])
		EndIf
		*/

        // Abre registro do título no array aConsulta para elaborar o resumo das Baixas no final do processo
		aAdd( aConsulta, { aTmp[1]                                                 ,; // 01 - Data da Baixa do Título
		                   PadR(substr(Alltrim(aTmp[12]),6,6),TAMSX3("E1_NUM")[1]) ,; // 02 - Nº do Título
		                   PadR("RSC",TAMSX3("E1_PREFIXO")[1])                     ,; // 03 - Prefixo do Título
		                   PadR("01",TAMSX3("E1_PARCELA")[1])                      ,; // 04 - Nº da Parcela do Título
		                   aTmp[7]                                                 ,; // 05 - Data do Crédito (Disponível)
		                   AllTrim(StrTran(AllTrim(aTmp[10]),'R$',''))             ,; // 07 - Valor Recebido
		                   AllTrim(StrTran(AllTrim(aTmp[15]),'R$',''))             ,; // 07 - Valor Taxa Boleto
		                   AllTrim(StrTran(AllTrim(aTmp[16]),'R$',''))             ,; // 08 - Valor Retenção Issqn
		                   AllTrim(StrTran(AllTrim(aTmp[17]),'R$',''))             ,; // 09 - Valor Taxa Cartão
                           ""                                                      }) // 10 - Status da Baixa do Título

        // ----------------------------------------------------------------------------------------
        // Habilitar as duas linhas abaixo quando for somente para carregar o array aConsulta acima
		// FT_FSKIP()
        // Loop
        // ----------------------------------------------------------------------------------------

        // Prepara chave de pesquisa do Título
		cBusca := PadR("RSC",TAMSX3("E1_PREFIXO")[1])
		cBusca += PadR(substr(Alltrim(aTmp[12]),6,6),TAMSX3("E1_NUM")[1])
		cBusca += PadR("01",TAMSX3("E1_PARCELA")[1])
		
		conout("[SO_BAIXATIT BUSCA REALIZADA " + cBusca + "]")

		dbselectarea("SE1")
		dbsetorder(1)
		If dbseek(xFilial("SE1") + cBusca ) //PREENCHER COM AS COLUNAS DO ARQUIVO, exemplo: aTmp[1]

			conout("[SO_BAIXATIT TITULO " + substr(Alltrim(aTmp[12]),6,6) + " LOCALIZADO PARA BAIXAR]")

			/*
			if alltrim(SE1->E1_NUMBOR) <> ""
				conout("[SO_BAIXATIT NUM BOR REMOVIDO DO TITULO " + aTmp[2] + "]")
				Reclock("SE1", .F.)
					SE1->E1_NUMBOR	:= ""
					SE1->E1_DATABOR := CTOD("")
					SE1->E1_SITUACA	:= "0"
					SE1->E1_IDCNAB  := ""
				MsUnlock()
			EndIf
			*/
			
			//VALIDA SE TITULO ESTA ABERTO
			If SE1->E1_SALDO > 0
			
				If Alltrim(aTmp[8]) == "Cartão de crédito"
					
					cBanco   := "P02"
					cAgencia := "P0002"
					If Substr(cFilAnt,01,02) == "06"
						cConta   := "P00000002 "
					Else 
						cConta   := "P000000002"
					Endif
					
					
					// Esse teste foi retirado em 05/01/2021 após reunião realizada nessa data com Fernanda e Laura
					// Esse aqui vai sair fora
					// If dBaixa < SE1->E1_EMISSAO
				    //    dBaixa   := SE1->E1_EMISSAO
					//	  dCredito := SE1->E1_EMISSAO
					// EndIf
			
				Else
			
					cBanco   := "341"
					cAgencia := "7444 "
					cConta   := "16856     "
							
					
					// Esse teste foi retirado em 05/01/2021 após reunião realizada nessa data com Fernanda e Laura
					// esse vai sair fora
					// If dBaixa < SE1->E1_EMISSAO
					// 	  dBaixa:=SE1->E1_EMISSAO
					// EndIf		
			
				EndIf

				iF  '0104' $ cFilAnt 
					IF Upper(Alltrim(aTmp[08])) == "BOLETO"
						cBanco   := "341"
						cAgencia := "0579 "
						cConta   := "00829     "
					else 
		
                        cBanco   := PadR("P02"      ,TAMSX3("E5_BANCO")[1]) 
                        cAgencia := PadR("P0002"    ,TAMSX3("E5_AGENCIA")[1])
                        cConta   := PadR( "P000000002",TAMSX3("E5_CONTA")[1])
					endif
				
				eNDIF

				dBaixa   := CTOD(aTmp[1]) // Coluna A
				dCredito := CTOD(aTmp[7]) // Coluna G
                // Verifica se o calendário contábil está aberto
                If Select("T_CTG") > 0
                   T_CTG->( dbCloseArea() )
                EndIf

                cSql := ""
				cSql := "SELECT CTG_FILIAL,"
                cSql += "       CTG_CALEND,"
                cSql += "       CTG_EXERC ,"
                cSql += "       CTG_PERIOD,"
                cSql += "       CTG_DTINI ,"
                cSql += "       CTG_DTFIM ,"
                cSql += "       CTG_STATUS "
                cSql += "  FROM " + RetSqlName("CTG")
                cSql += " WHERE CTG_EXERC  = '" + Strzero(Year(dBaixa),4)  + "'"
                cSql += "   AND CTG_PERIOD = '" + Strzero(Month(dBaixa),2) + "'"
                cSql += "   AND D_E_L_E_T_ = ''"				

                cSql := ChangeQuery(cSql)
                dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_CTG",.T.,.T.)

                If T_CTG->( EOF() )
				Else
                   If T_CTG->CTG_STATUS$("2#4")
 				      // Indica baixa não realizada devido Calendário Contábil Fechado ou Bloqueado
			          Do Case
					     Case T_CTG->CTG_STATUS == "2"
					          __Status := "Fechado"
					     Case T_CTG->CTG_STATUS == "4"
					          __Status := "Bloqueado"
                      EndCase

					  aConsulta[Len(aConsulta),10] := "9 - Calendário Contábil " + Alltrim(__Status) 

                      SE1->(dbCloseArea())         
      		          FT_FSKIP()          
					  Loop
				   Endif	   
				Endif   

				/*If !Empty(SE1->E1_BAIXA)
					Reclock("SE1", .F.)
						SE1->E1_BAIXA	:= ""
					MsUnlock()
				EndIf
				*/
				ddatabase := dBaixa // Altera a data base para contabilização online

				// Carrega array aBaixa para executar o Execauto
				aBaixa :=  {{"E1_PREFIXO"	, PadR("RSC",TAMSX3("E1_PREFIXO")[1])	                 , Nil},;
				           	{"E1_NUM"		, PadR(substr(Alltrim(aTmp[12]),6,6),TAMSX3("E1_NUM")[1]), Nil},;
				           	{"E1_PARCELA"	, PadR("01",TAMSX3("E1_PARCELA")[1])	                 , Nil},;
				           	{"E1_TIPO"		, PadR("NF",TAMSX3("E1_TIPO")[1])	                     , Nil},;
				           	{"AUTMOTBX"		, "NOR"	                                                 , Nil},;
					        {"AUTBANCO"		, cBanco	                                             , Nil},;
					        {"AUTAGENCIA"	, cAgencia	                                             , Nil},;
					        {"AUTCONTA"		, cConta	                                             , Nil},;
				           	{"AUTDTBAIXA"	, dBaixa	                                             , Nil},;
				           	{"AUTDTCREDITO"	, IIF('0104' $ cFilAnt ,dBaixa, dCredito)                , Nil},;
				           	{"AUTHIST"		, ""	                                                 , Nil},;
				           	{"AUTJUROS"		, 0	                                                     , Nil},;
				           	{"AUTVALREC"	, SE1->E1_SALDO	                                         , Nil}}

			    //
				//{"CBANCO" 	,"341" 		 ,Nil},;
		        //{"CAGENCIA" 	,"7444 " 	 ,Nil},;
		        //{"CCONTA" 	,"16856     ",Nil},;
	
			    lMsErroAuto := .F.
			    MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)  
					
			    If lMsErroAuto

				   conout(MostraErro())

				   aErro := GetAutoGRLog()

				   For nW := 1 To Len(aErro)
			           cRet += aErro[nW] +CRLF
			       Next nW

				   conout("Erro MsExecAuto FINA070 " + cRet + substr(Alltrim(aTmp[12]),6,6) + "TITULO COM ERRO")

                   // Atualiza o array de reumo das baixas
			       aConsulta[Len(aConsulta),10] := "9 - Erro na rotina de inclusão da baixa do título. Não Baixado."

			    Else

				   dbselectarea("SE5")
				   dbsetorder(2)
				   If DbSeek( xFilial("SE5") + 'VL' + SE1->E1_PREFIXO + SE1->E1_NUM )
				   	 	Reclock("SE5", .F.)
				   	 		SE5->E5_DTDIGIT := dBaixa
				   	 	MsUnlock()
				   EndIf 

				   conout("Titulo " + substr(Alltrim(aTmp[12]),6,6) + " baixado com sucesso ")

                   // Atualiza o array de reumo das baixas
			       aConsulta[Len(aConsulta),10] := "0 - Título baixado com sucesso."
			       aConsulta[Len(aConsulta),10] := "0 - Título baixado com sucesso."

                   // Carrega o array aRecebido com os valores a serem gerados movimentações bancárias
                   If Upper(Alltrim(aTmp[08])) == "BOLETO"

   		              lJaExiste := .F.
		
		              For nContar = 1 to Len(aRecebido)
                          If aRecebido[nContar,01] == CTOD(aTmp[07])
     					     nValRecebido := AllTrim(StrTran(AllTrim(aTmp[10]),'R$',''))
					         nValRecebido := Val(StrTran(StrTran(nValRecebido,'.',''),',','.'))
					         aRecebido[nContar,02] := aRecebido[nContar,02] + nValRecebido
                             lJaExiste := .T.
			                 Exit
			              EndIf   
                      Next nContar

		              If lJaExiste == .F.
  					     nValRecebido := AllTrim(StrTran(AllTrim(aTmp[10]),'R$',''))
					     nValRecebido := Val(StrTran(StrTran(nValRecebido,'.',''),',','.'))
		                 aAdd( aRecebido, { CTOD(aTmp[07]), nValRecebido})
		              Endif

				  Endif

                   // Carrega o array aTaxas com os valores a serem gerados movimentações bancárias
		           lJaExiste := .F.
		
		           For nContar = 1 to Len(aTaxas)
                       If aTaxas[nContar,01] == CTOD(aTmp[07])
     					  nValTaxa := AllTrim(StrTran(AllTrim(aTmp[15]),'R$',''))
					      nValTaxa := Val(StrTran(StrTran(nValTaxa,'.',''),',','.'))
					      aTaxas[nContar,02] := aTaxas[nContar,02] + nValTaxa
                          lJaExiste := .T.
			              Exit
			           EndIf   
                   Next nContar

		           If lJaExiste == .F.
  					  nValTaxa := AllTrim(StrTran(AllTrim(aTmp[15]),'R$',''))
					  nValTaxa := Val(StrTran(StrTran(nValTaxa,'.',''),',','.'))
		              aAdd( aTaxas, { IIF('0104' $ cFilAnt,dBaixa,CTOD(aTmp[07])), nValTaxa})
		           Endif

                   // Carrega o array aIssqn  com os valores de retenção a serem gerados movimentações bancárias
		           lJaExiste := .F.
		
		           For nContar = 1 to Len(aIssqn)
                       If aIssqn[nContar,01] == CTOD(aTmp[07])
   					      nValIssqn := AllTrim(StrTran(AllTrim(aTmp[16]),'R$',''))
					      nValIssqn := Val(StrTran(StrTran(nValIssqn,'.',''),',','.'))
                          aIssqn[nContar,02] := aIssqn[nContar,02] + nValIssqn
                          lJaExiste := .T.
			              Exit
			           EndIf   
                   Next nContar

		           If lJaExiste == .F.
  					  nValIssqn := AllTrim(StrTran(AllTrim(aTmp[16]),'R$',''))
					  nValIssqn := Val(StrTran(StrTran(nValIssqn,'.',''),',','.'))
		              aAdd( aIssqn, { IIF('0104' $ cFilAnt,dBaixa,CTOD(aTmp[07])), nValIssqn})
		           Endif

                   // Carrega o array aCartao com os valores de taxas cartão a serem gerados movimentações bancárias
		           lJaExiste := .F.
		
		           For nContar = 1 to Len(aCartao)
                       If aCartao[nContar,01] == CTOD(aTmp[07])
     					  nValCartao := AllTrim(StrTran(AllTrim(aTmp[17]),'R$',''))
	  				      nValCartao := Val(StrTran(StrTran(nValCartao,'.',''),',','.'))
                          aCartao[nContar,02] := aCartao[nContar,02] + nValCartao
                          lJaExiste := .T.
			              Exit
			           EndIf   
                   Next nContar

		           If lJaExiste == .F.
  					  nValCartao := AllTrim(StrTran(AllTrim(aTmp[17]),'R$',''))
					  nValCartao := Val(StrTran(StrTran(nValCartao,'.',''),',','.'))
		              aAdd( aCartao, { IIF('0104' $ cFilAnt,dBaixa,CTOD(aTmp[07])), nValCartao})
		           Endif

			    EndIf
		    Else
			    conout("SO_BAIXATIT TITULO " + substr(Alltrim(aTmp[12]),6,6) + " JA BAIXADO")
                
				// Atualiza o array de reumo das baixas
	   		    aConsulta[Len(aConsulta),10] := "X - Título já baixado no Protheus."

		    EndIf 
		Else
			conout("[SO_BAIXATIT TITULO " + substr(Alltrim(aTmp[12]),6,6) + "  Nao encontrado, valide a planilha]")

            // Atualiza o array de reumo das baixas
			aConsulta[Len(aConsulta),10] := "9 - Título não localizado no Contas a Receber. Não Baixado."

		EndIf 
			    
        SE1->(dbCloseArea())         

		FT_FSKIP()          
	
	EndDo

    // ------------------------------------------------------------------------------------------------------
	// A ROTINA ABAIXO COMENTADA FOI COMENTADA TEMPORIAMENTE POR SOLICITAÃO DO CLIENTE (LAURA) EM 12/01/2021.
	// ESSA ROTINA SERÁ UTILIZADA POSTERIORMENTE ASSIM QUE O CLIENTE DER O SINAL PARA ISSO.
    // N Ã O  D E L E T A R 
	// ------------------------------------------------------------------------------------------------------
	// Verifica se necessita gerar movimentação bancária para o valor recebido
    /*
	If Len(aRecebido) > 0

	   For nContar = 1 to Len(aRecebido)

           If aRecebido[nContar,02] == 0
		      Loop
		   Endif	  

           // Carrega array para execauto para a tabela SE5
           aFINA100 := {    {"E5_FILIAL"  , Substr(cFilAnt,01,02)                , Nil},;
			                {"E5_DATA"    , aRecebido[nContar,01]                , Nil},;
	                        {"E5_MOEDA"   , "M1"                                 , Nil},;
                            {"E5_VALOR"   , aRecebido[nContar,02]                , Nil},;
                            {"E5_NATUREZ" , PadR("1205" ,TAMSX3("E5_NATUREZ")[1]), Nil},;
                            {"E5_BANCO"   , PadR("341"  ,TAMSX3("E5_BANCO")[1])  , Nil},;
                            {"E5_AGENCIA" , PadR("7444" ,TAMSX3("E5_AGENCIA")[1]), Nil},;
                            {"E5_CONTA"   , PadR("16856",TAMSX3("E5_CONTA")[1])  , Nil},;
                            {"E5_HISTOR"  , "PJBANK BOLETO"                      , Nil}}
   
           MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,4)
   
           If lMsErroAuto
		      conout(MostraErro())
			  aErro := GetAutoGRLog()
			  For nW := 1 To Len(aErro)
			      cRet += aErro[nW] + CRLF
			  Next nW
			  conout("Erro MsExecAuto FINA100 " + cRet + " MOVIMENTACAO BANCARIA VALOR RECEBIDO NO DIA " + DTOC(aRecebido[nContar,01]))
           Else
              conout("Movimentacao Bancaria Valor Recebido incluido com sucesso para o dia " + DTOC(aRecebido[nContar,01]))
           EndIf      

	   Next nContar
	
	Endif   
    */

// ----------------------------------------------------------------------------------------------------------
//    // Laço utilizado para corrigir data de liquidação e data de crédito na tabela de Movimentação Bancária
//    // Corrige as datas na movimentação bancária
//    For nContar = 1 to Len(aConsulta) 
//    
//        If Select("T_SE5") > 0
//           T_SE5->( dbCloseArea() )
//        EndIf
//    
//	    cSql := ""
//	    cSql := "SELECT E5_FILIAL ,"
//        cSql += "       E5_DATA   ,"
//        cSql += "       E5_DTDISPO,"
//        cSql += "       E5_NUMERO ,"
//        cSql += "       E5_PREFIXO,"
//        cSql += "       E5_PARCELA,"
//        cSql += "       R_E_C_N_O_ AS REGSE5"
//        cSql += "  FROM " + RetSqlName("SE5")
//        cSql += " WHERE E5_FILIAL  = '" + Substr(cFilAnt,01,02) + "'"
//        cSql += "   AND E5_NUMERO  = '" + Alltrim(aConsulta[nContar,02]) + "'"
//        cSql += "   AND E5_PREFIXO = '" + Alltrim(aConsulta[nContar,03]) + "'"
//        cSql += "   AND E5_PARCELA = '" + Alltrim(aConsulta[nContar,04]) + "'"
//        cSql += "   AND D_E_L_E_T_ = ''"
//    
//        cSql := ChangeQuery(cSql)
//        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE5",.T.,.T.)
//    
//        If !T_SE5->( EOF() )
//     	   dbSelectArea("SE5")
//           dbSetOrder(1)
// 	       dbGoTo( T_SE5->REGSE5 )
//		   Reclock("SE5")
//		   SE5->E5_DATA    := CTOD(aConsulta[nContar,01]) 
//		   SE5->E5_DTDISPO := CTOD(aConsulta[nContar,05])
//		   SE5->( MsUnlock() )
//		Endif   
//    
//        // Acerta a ata da baixa no título na tabela SE1 
//        If Select("T_SE1") > 0
//           T_SE1->( dbCloseArea() )
//        EndIf
//
//        cSql := ""
//        cSql := "SELECT E1_FILIAL ,"
//        cSql += "       E1_FILORIG,"
//        cSql += "       E1_NUM    ,"
//        cSql += "       E1_PREFIXO,"
//        cSql += "       E1_PARCELA,"
//        cSql += "       E1_BAIXA  ,"
//        cSql += "       R_E_C_N_O_ AS REGSE1"
//        cSql += "  FROM " + RetSqlName("SE1")
//        cSql += " WHERE E1_FILIAL  = '" + Substr(cFilAnt,01,02) + "'"
//        cSql += "   AND E1_NUM     = '" + Alltrim(aConsulta[nContar,02]) + "'"
//        cSql += "   AND E1_PREFIXO = '" + Alltrim(aConsulta[nContar,03]) + "'"
//        cSql += "   AND E1_PARCELA = '" + Alltrim(aConsulta[nContar,04]) + "'"
//        cSql += "   AND D_E_L_E_T_ = ''"
//
//        cSql := ChangeQuery(cSql)
//        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE1",.T.,.T.)
//
//        If !T_SE1->( EOF() )
//     	   dbSelectArea("SE1")
//         dbSetOrder(1)
//	       dbGoTo( T_SE1->REGSE1 )
//		   Reclock("SE1")
//		   SE1->E1_BAIXA := CTOD(aConsulta[nContar,01]) 
//		   SE5->( MsUnlock() )
//		Endif   
//
//	Next nContar	
//
//	FT_FUSE()
//
//    Return(.T.)
// --------------------------------------------------

    // Verifica se necessita gerar movimentação bancária para Taxas e retenções
    If Len(aTaxas) > 0

	   For nContar = 1 to Len(aTaxas)

           If aTaxas[nContar,02] == 0
		      Loop
		   Endif	  

			ddatabase := aTaxas[nContar,01] // Altera a data base para contabilização online
			cBanco   := "341"
			cAgencia := "0579 "
			cConta   := "00829     "

           // Carrega array para execauto para a tabela SE5
           aFINA100 := {    {"E5_FILIAL"  , Substr(cFilAnt,01,02)                , Nil},;
			                {"E5_DATA"    , aTaxas[nContar,01]                   , Nil},;
                            {"E5_MOEDA"   , "M1"                                 , Nil},;
                            {"E5_VALOR"   , aTaxas[nContar,02]                   , Nil},;
                            {"E5_NATUREZ" , PadR("4207" ,TAMSX3("E5_NATUREZ")[1]), Nil},;
                            {"E5_BANCO"   , IIF('0104' $ cFilAnt, cBanco,PadR("341"  ,TAMSX3("E5_BANCO")[1]))  , Nil},;
                            {"E5_AGENCIA" , IIF('0104' $ cFilAnt, cAgencia,PadR("7444" ,TAMSX3("E5_AGENCIA")[1])), Nil},;
                            {"E5_CONTA"   , IIF('0104' $ cFilAnt, cConta, PadR("16856",TAMSX3("E5_CONTA")[1]))  , Nil},;
                            {"E5_HISTOR"  , "TARIFA DE BOLETO"                   , Nil},;
                            {"E5_ORIGEM"  , "FINA100"                            , Nil},;
                            {"E5_CCUSTO"  , "14002"                              , Nil},;
                            {"E5_ITEMCTB" , "14062949069076"                     , Nil}}														   

           MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,3)
   
           If lMsErroAuto
		      conout(MostraErro())
			  aErro := GetAutoGRLog()
			  For nW := 1 To Len(aErro)
			      cRet += aErro[nW] + CRLF
			  Next nW
			  conout("Erro MsExecAuto FINA100 " + cRet + " MOVIMENTACAO BANCARIA TAXA COM ERRO NO DIA " + DTOC(aTaxas[nContar,01]))
           Else
              conout("Movimentacao Bancaria Taxa Boletos incluido com sucesso para o dia " + DTOC(aTaxas[nContar,01]))
			  SE5->( RecLock("SE5", .F. ) ) 	// Altera a data de digitação
				SE5->E5_DTDIGIT := SE5->E5_DATA
			  SE5->( MsUnlock() )
           EndIf      

	   Next nContar
	
	Endif   

    // Verifica se necessita gerar movimentação bancária para Retenções
    If Len(aIssqn) > 0

	   For nContar = 1 to Len(aIssqn)
   
           If aIssqn[nContar,02] == 0
		      Loop
		   Endif	  

			cBanco   := "341"
			cAgencia := "0579 "
			cConta   := "00829     "
			ddatabase := aIssqn[nContar,01] // Altera a data base para contabilização online

           // Carrega array para execauto para a tabela SE5
           aFINA100 := {    {"E5_FILIAL"  , Substr(cFilAnt,01,02)                , Nil},;
			                {"E5_DATA"    ,  aIssqn[nContar,01]                   , Nil},;
                            {"E5_MOEDA"   , "M1"                                 , Nil},;
                            {"E5_VALOR"   , aIssqn[nContar,02]                   , Nil},;
                            {"E5_NATUREZ" , PadR("3305" ,TAMSX3("E5_NATUREZ")[1]), Nil},;
                            {"E5_BANCO"   , IIF('0104' $ cFilAnt, cBanco,PadR("341"  ,TAMSX3("E5_BANCO")[1]))  , Nil},;
                            {"E5_AGENCIA" , IIF('0104' $ cFilAnt, cAgencia,PadR("7444" ,TAMSX3("E5_AGENCIA")[1])), Nil},;
                            {"E5_CONTA"   , IIF('0104' $ cFilAnt, cConta, PadR("16856",TAMSX3("E5_CONTA")[1]))  , Nil},;
							{"E5_HISTOR"  , "DESCONTO DE RETENCAO ISSQN"         , Nil},;
                            {"E5_ORIGEM"  , "FINA100"                            , Nil},;
                            {"E5_CCUSTO"  , "14002"                              , Nil},;
                            {"E5_ITEMCTB" , "14062949069076"                     , Nil}}														   

           MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,3)
   
           If lMsErroAuto
		      conout(MostraErro())
			  aErro := GetAutoGRLog()
			  For nW := 1 To Len(aErro)
			      cRet += aErro[nW] + CRLF
			  Next nW
			  conout("Erro MsExecAuto FINA100 " + cRet + " MOVIMENTACAO BANCARIA RETENCOES COM ERRO NO DIA " + DTOC(aIssqn[nContar,01]))
           Else
              conout("Movimentacao Bancaria Retencoes incluido com sucesso para o dia " + DTOC(aIssqn[nContar,01]))
			  SE5->( RecLock("SE5", .F. ) ) 	// Altera a data de digitação
				SE5->E5_DTDIGIT := SE5->E5_DATA 
			  SE5->( MsUnlock() )
           EndIf      

	   Next nContar

    Endif

    // Verifica se necessita gerar movimentação bancária para Taxa Cartões
    If Len(aCartao) > 0

	   For nContar = 1 to Len(aCartao)

           If aCartao[nContar,02] == 0
		      Loop
		   Endif	  

			ddatabase := aCartao[nContar,01] // Altera a data base para contabilização online

           // Carrega array para execauto para a tabela SE5
		   aFINA100 := {    {"E5_FILIAL"  , Substr(cFilAnt,01,02)                    , Nil},;
			                {"E5_DATA"    ,  aCartao[nContar,01]                      , Nil},;
                            {"E5_MOEDA"   , "M1"                                     , Nil},;
                            {"E5_VALOR"   , aCartao[nContar,02]                      , Nil},;
                            {"E5_NATUREZ" , PadR("4214"     ,TAMSX3("E5_NATUREZ")[1]), Nil},;
                            {"E5_BANCO"   , PadR("P02"      ,TAMSX3("E5_BANCO")[1])  , Nil},;
                            {"E5_AGENCIA" , PadR("P0002"    ,TAMSX3("E5_AGENCIA")[1]), Nil},;
                            {"E5_CONTA"   , IIF('0104' $ cFilAnt,  PadR( "P000000002",TAMSX3("E5_CONTA")[1]),("P00000002",TAMSX3("E5_CONTA")[1]))  , Nil},;
							{"E5_HISTOR"  , "TAXA PAGAR.ME"                          , Nil},;
                            {"E5_ORIGEM"  , "FINA100"                                , Nil},;
                            {"E5_CCUSTO"  , "14002"                                  , Nil},;
 	                        {"E5_ITEMCTB" , "14062949069076"                         , Nil}}														   

           MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,3)
   
           If lMsErroAuto
		      conout(MostraErro())
			  aErro := GetAutoGRLog()
			  For nW := 1 To Len(aErro)
			      cRet += aErro[nW] + CRLF
			  Next nW
			  conout("Erro MsExecAuto FINA100 " + cRet + " MOVIMENTACAO BANCARIA TAXA CARTAO COM ERRO NO DIA " + IIF('0104' $ cFilAnt, DTOC(dBaixa),DTOC(aCartao[nContar,01])))
           Else
              conout("Movimentacao Bancaria Taxa Cartoes incluido com sucesso para o dia " + IIF('0104' $ cFilAnt, DTOC(dBaixa),DTOC(aCartao[nContar,01])))
			  SE5->( RecLock("SE5", .F. ) ) 	// Altera a data de digitação
				SE5->E5_DTDIGIT := SE5->E5_DATA
			  SE5->( MsUnlock() )
              // Verifica se já existe o lançamengto de tarefa (3,67) para a data/cartão
              If Select("T_SE5") > 0
                 T_SE5->( dbCloseArea() )
              EndIf

              cSql := ""
              cSql := "SELECT E5_FILIAL ,"
              cSql += "       E5_DATA   ,"
              cSql += "       E5_DTDISPO,"
              cSql += "       E5_NATUREZ,"
              cSql += "       E5_BANCO  ,"
              cSql += "       E5_AGENCIA,"
              cSql += "       E5_VALOR   "
              cSql += "  FROM " + RetSqlName("SE5")
              cSql += " WHERE E5_FILIAL  = '" + Alltrim(Substr(cFilAnt,01,02)) + "'"
              cSql += "   AND E5_DATA    = '" + IIF('0104' $ cFilAnt, DTOS(dBaixa),DTOS(aCartao[nContar,01]))   + "'"
              cSql += "   AND E5_VALOR   = 3.67
              cSql += "   AND E5_BANCO   = 'P02'"
              cSql += "   AND E5_AGENCIA = 'P0002'"
              cSql += "   AND E5_CONTA   = '"+ IIF('0104' $ cFilAnt, "P000000002","P00000002") + "'"
              cSql += "   AND E5_HISTOR  = 'TAXA PAGAR.ME'"
              cSql += "   AND D_E_L_E_T_ = ''"

              cSql := ChangeQuery(cSql)
              dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SE5",.T.,.T.)

              If T_SE5->( EOF() )

				ddatabase := IIF('0104' $ cFilAnt, dBaixa,aCartao[nContar,01]) // Altera a data base para contabilização online

                 // Carrega array para execauto para a tabela SE5
	   	         aFINA100 := {    {"E5_FILIAL"  , Substr(cFilAnt,01,02)                    , Nil},;
			                      {"E5_DATA"    , aCartao[nContar,01]                     , Nil},;
                                  {"E5_MOEDA"   , "M1"                                     , Nil},;
                                  {"E5_VALOR"   , nTarifa                                  , Nil},;
                                  {"E5_NATUREZ" , PadR("4214"     ,TAMSX3("E5_NATUREZ")[1]), Nil},;
                                  {"E5_BANCO"   , PadR("P02"      ,TAMSX3("E5_BANCO")[1])  , Nil},;
                                  {"E5_AGENCIA" , PadR("P0002"    ,TAMSX3("E5_AGENCIA")[1]), Nil},;
                                  {"E5_CONTA"   , IIF('0104' $ cFilAnt,  PadR( "P000000002",TAMSX3("E5_CONTA")[1]),PadR("P00000002",TAMSX3("E5_CONTA")[1]))  , Nil},;
							      {"E5_HISTOR"  , "TAXA PAGAR.ME"                          , Nil},;
                                  {"E5_ORIGEM"  , "FINA100"                                , Nil},;
                                  {"E5_CCUSTO"  , "14002"                                  , Nil},;
                                  {"E5_ITEMCTB" , "14062949069076"                         , Nil}}														   

                 MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,3)
   
                 If lMsErroAuto
		            conout(MostraErro())
			        aErro := GetAutoGRLog()
			        For nW := 1 To Len(aErro)
			            cRet += aErro[nW] + CRLF
			        Next nW
			        conout("Erro MsExecAuto FINA100 " + cRet + " MOVIMENTACAO BANCARIA TAXA CARTAO COM ERRO NO DIA " + DTOC(aCartao[nContar,01]))
                 Else
                    conout("Movimentacao Bancaria, Tarefia 3.67 de Cartões incluida com sucesso para o dia " + DTOC(aCartao[nContar,01]))
				 	SE5->( RecLock("SE5", .F. ) ) 	// Altera a data de digitação
						SE5->E5_DTDIGIT := SE5->E5_DATA
					SE5->( MsUnlock() )
				 Endif 	
              Endif

           EndIf      

	   Next nContar

	Endif   

    //   rECUPERAR ESSES E ALTERAR FINA100
	//   + ITEM CONTÁEBIL
	//   SOLICITAR E5_ITEMCTB
	//   E5_CENTRO DE CUSTO

    // Envia para a função que abre o resumo das baixas
    MostraResumoBaixa(cArquivo1, aConsulta)

	FT_FUSE()

Return

// Função que abre janela com o resumo da importação do tírulos realizada.
Static Function MostraResumoBaixa(kArquivo, aConsulta)

   Local lChumba       := .F.
   Local cNomeArquivo  := kArquivo
   Local oGet1
   Local nContar      := 0
   Local lDataExiste  := .F.
   Local nLancado     := 0
   Local aDatasLanc	  := {}
   Local cComboBx1
   
   Private aBrowse    := {}
   Private oBrowse

   Private nTotRegistros := 0
   Private nTotRecebido  := 0
   Private nTotBoletos   := 0
   Private nTotRetencao  := 0
   Private nTotCartao    := 0

   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oGet6

   Private oDlgLog

   aAdd( aDatasLanc, "Todas as Datas" )

   For nContar = 1 to Len(aConsulta)
       
       // Trata a legenda
	   Do Case
	      Case Substr(aConsulta[nContar,10],01,01) == "0"
	           _Legenda := "2"
	      Case Substr(aConsulta[nContar,10],01,01) == "X"
	           _Legenda := "5"
	      Case Substr(aConsulta[nContar,10],01,01) == "9"
	           _Legenda := "8"
          Otherwise  
		       _Legenda := "1"
       EndCase

       // Carrega o array aBrowse
	   aAdd( aBrowse, { _Legenda              ,;
	                    aConsulta[nContar,01] ,;
	                    aConsulta[nContar,02] ,;	   
	                    aConsulta[nContar,03] ,;	   
	                    aConsulta[nContar,04] ,;	   
	                    aConsulta[nContar,05] ,;	   
	                    aConsulta[nContar,06] ,;	   
	                    aConsulta[nContar,07] ,;	   
	                    aConsulta[nContar,08] ,;	   
	                    aConsulta[nContar,09] ,;	   
	                    aConsulta[nContar,10] })
       
       nTotRegistros := nTotRegistros + 1
       nTotRecebido  := nTotRecebido  + Val(aConsulta[nContar,06])
       nTotBoletos   := nTotBoletos    + Val(aConsulta[nContar,07])
       nTotRetencao  := nTotRetencao  + Val(aConsulta[nContar,08])
       nTotCartao    := nTotCartao    + Val(aConsulta[nContar,09])

	   // Verifica se a data lida já está registrada no array aDatasLanc
       lDataExiste := .F.
	   
	   For nLancado = 1 to Len(aDatasLanc)
           If aDatasLanc[nLancado] == aConsulta[nContar,05]
		      lDataExiste := .T.
			  Exit
		   Endif
	   Next nLancado	   	  

       If lDataExiste == .F.
	      aAdd( aDatasLanc, aConsulta[nContar,05])
	   Endif	  

   Next nContar 

   If Len(aBrowse) == 0
      aAdd( aBrowse, {"1", "", "", "", "", "", 0, 0, 0, 0, ""})
   Endif

   DEFINE MSDIALOG oDlgLog TITLE "Resumo Baixa de Títulos Total Voice" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(002),C(005) Say "Arquivo de Títulos Importado" Size C(073),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(002),C(382) Say "Data a ser pesquisa"          Size C(053),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(005) Say "Total Registros da Data"      Size C(064),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(077) Say "Total Recebido"               Size C(050),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(149) Say "Total Taxa Boletos"           Size C(051),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(220) Say "Total Retenções"              Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(292) Say "Total Taxa Cartões"           Size C(051),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog

   @ C(012),C(382) ComboBox cComboBx1 Items aDatasLanc Size C(092),C(010) PIXEL OF oDlgLog On Change PESQDATACON(aConsulta, cComboBx1)

   @ C(012),C(005) MsGet oGet1 Var cNomeArquivo Size C(359),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba

   @ C(203),C(006) MsGet oGet2 Var Transform(nTotRegistros, "@E 999999")         Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(077) MsGet oGet3 Var Transform(nTotRecebido , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(149) MsGet oGet4 Var Transform(nTotBoletos  , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(220) MsGet oGet5 Var Transform(nTotRetencao , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(292) MsGet oGet6 Var Transform(nTotCartao   , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba

   @ C(203),C(421) Button "Ger. Excel" Size C(037),C(012) PIXEL OF oDlgLog ACTION( GeraSaidaExcel() )   
   @ C(203),C(461) Button "Voltar"     Size C(037),C(012) PIXEL OF oDlgLog ACTION( oDlgLog:End() )

   oBrowse := TCBrowse():New( 035 , 005, 633, 209,,{'Leg'                ,; // 01 - Legenda
	                                                'Data Liquidação.'   ,; // 02 - Data de Liquidação do Título
                                                    'Nº Título'          ,; // 03 - Nº do Título
                                                    'Prefixo'            ,; // 04 - Prefixo
                                                    'Parcela'            ,; // 05 - Parcela
                                                    'Data Crédito'       ,; // 06 - Data de Crédito
                                                    'Valor Recebido'     ,; // 07 - Valor Recebido
                                                    'Taxa Boleto'        ,; // 08 - Valor Taxa Boleto
                                                    'Retenção'           ,; // 09 - Valor Retenção
                                                    'Taxa Cartão'        ,; // 10 - valor Taxa Cartão
                                                    'Status da Baixa'   },; // 11 - Status da Baixa
													{20,50,50,50},oDlgLog,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, ) // 40
   
   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 
    
   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ If(Alltrim(aBrowse[oBrowse:nAt,01]) == "1", oBranco  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "2", oVerde   ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "3", oPink    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "4", oAmarelo ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "5", oAzul    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "6", oLaranja ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "7", oPreto   ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "8", oVermelho,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "X", oCancel  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "9", oEncerra, "")))))))))),;                         
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;
                         aBrowse[oBrowse:nAt,08],;
                         aBrowse[oBrowse:nAt,09],;
                         aBrowse[oBrowse:nAt,10],;
                         aBrowse[oBrowse:nAt,11]}}

   ACTIVATE MSDIALOG oDlgLog CENTERED 

Return(.T.)

// Função que carrega o browse aBrowse com dados da data selecionada no comnobox
Static Function PESQDATACON(aConsulta, cComboBx1)

   Local nContar := 0

   aBrowse := {}

   nTotRegistros := 0
   nTotRecebido  := 0
   nTotBoletos   := 0
   nTotRetencao  := 0
   nTotCartao    := 0

   For nContar = 1 to Len(aConsulta)

       If Upper(Alltrim(cComboBx1)) == "TODAS AS DATAS"
       Else
	      If Alltrim(aConsulta[nContar,05]) <> Alltrim(cComboBx1)
             Loop
		  Endif
	   Endif	  

       // Trata a legenda
	   Do Case
	      Case Substr(aConsulta[nContar,10],01,01) == "0"
	           _Legenda := "2"
	      Case Substr(aConsulta[nContar,10],01,01) == "X"
	           _Legenda := "5"
	      Case Substr(aConsulta[nContar,10],01,01) == "9"
	           _Legenda := "8"
          Otherwise  
		       _Legenda := "1"
       EndCase

       // Carrega o array aBrowse
       aAdd( aBrowse, { _Legenda              ,;
                        aConsulta[nContar,01] ,;
                        aConsulta[nContar,02] ,;	   
                        aConsulta[nContar,03] ,;	   
                        aConsulta[nContar,04] ,;	   
                        aConsulta[nContar,05] ,;	   
                        aConsulta[nContar,06] ,;	   
                        aConsulta[nContar,07] ,;	   
                        aConsulta[nContar,08] ,;	   
                        aConsulta[nContar,09] ,;	   
                        aConsulta[nContar,10] })

       nTotRegistros := nTotRegistros + 1
       nTotRecebido  := nTotRecebido  + Val(aConsulta[nContar,06])
       nTotBoletos   := nTotBoletos    + Val(aConsulta[nContar,07])
       nTotRetencao  := nTotRetencao  + Val(aConsulta[nContar,08])
       nTotCartao    := nTotCartao    + Val(aConsulta[nContar,09])

   Next nContar	   

   If len(aBrowse) == 0
      aAdd( aBrowse, {"1", "", "", "", "", "", 0, 0, 0, 0, ""})
   Endif	  

   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 
    
   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ If(Alltrim(aBrowse[oBrowse:nAt,01]) == "1", oBranco  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "2", oVerde   ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "3", oPink    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "4", oAmarelo ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "5", oAzul    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "6", oLaranja ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "7", oPreto   ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "8", oVermelho,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "X", oCancel  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "9", oEncerra, "")))))))))),;                         
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;
                         aBrowse[oBrowse:nAt,08],;
                         aBrowse[oBrowse:nAt,09],;
                         aBrowse[oBrowse:nAt,10],;
                         aBrowse[oBrowse:nAt,11]}}

   oBrowse:Refresh()

Return(.t.)   

// Função que gera a saída do array aBrowse em Excel
Static Function GeraSaidaExcel()

   Local aCabExcel   :={}
   Local aItensExcel :={}

   AADD(aCabExcel, {"Data liquidação"  , "C", 010, 00 })
   AADD(aCabExcel, {"Nº Título"        , "C", 009, 00 })
   AADD(aCabExcel, {"Prefixo"          , "C", 003, 00 })
   AADD(aCabExcel, {"Parcela"          , "C", 002, 00 })
   AADD(aCabExcel, {"Data Crédito"     , "C", 010, 00 })
   AADD(aCabExcel, {"Valor Recebido"   , "N", 010, 02 })
   AADD(aCabExcel, {"Taxa Boleto"      , "N", 005, 00 })
   AADD(aCabExcel, {"Retenção"         , "N", 010, 02 })
   AADD(aCabExcel, {"Taxa cartão"      , "N", 005, 00 })
   AADD(aCabExcel, {"Status da Baixa"  , "C", 150, 02 })

   MsgRun("Aguarde! Preparando Dados ..."     , "Selecionando os Registros", {|| kkSaidaExcel(aCabExcel, @aItensExcel)})
   MsgRun("Aguarde! Gerando Arquivo Excel ...", "Exportando os Registros para o Excel", {||DlgToExcel({{"GETDADOS","BAIXAS DE TÍTULOS REFERENTE AO ARQUIVO: " + Alltrim(cArquivo1), aCabExcel,aItensExcel}})})

Return(.T.)

// ##############################################
// Função que gera o arquivo CSV para gravação ##
// ##############################################
Static Function kkSaidaExcel(aHeader, aCols)

   Local nContar := 0
   
   For nContar = 1 to Len(aBrowse)

       aAdd( aCols, {aBrowse[nContar,02] ,;
                     aBrowse[nContar,03] ,;       
                     aBrowse[nContar,04] ,;       
                     aBrowse[nContar,05] ,;       
                     aBrowse[nContar,06] ,;       
                     aBrowse[nContar,07] ,;       
                     aBrowse[nContar,08] ,;       
                     aBrowse[nContar,09] ,;       
                     aBrowse[nContar,10] ,;       
                     aBrowse[nContar,11] ,;       
                     ""                  })                                                                                                                                                                                                                                                                                                                                                                                                                                           
   Next nContar

Return(.T.)
