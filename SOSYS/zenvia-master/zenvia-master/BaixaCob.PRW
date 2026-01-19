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
// Objetivo..: Baixa os títulos com base em planilha de 7 colunas                         ##
//             PREFIXO / TIPO / E1_NUM / PARCELA / Data Baixa  / Mot Baixa / Val Baixa	  ##
// #########################################################################################

User Function BaixaCob()

    Private oTelaIni
 
	Private cArquivo1 := ""
	Private cArquivo2 := ""
	Private cArquivo3 := ""
	Private cCaminho1 := "" 
	Private oFile1 	  := Nil
	Private oDest 	  := Nil
	Private oConfirm  := Nil
 
	//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'ATF'

	@ 200,001 TO 430,300 DIALOG oTelaIni TITLE 'Baixas Perdas Excel'
	@ 002,002 TO 040,150 OF oTelaIni Pixel

	@ 005,008 Say "Arquivo de Importacao"  OF oTelaIni Pixel

	@ 014,008 MSGET  oFile1 VAR cArquivo1 WHEN .F. SIZE 100,09  OF oTelaIni Pixel

	@ 014,114 BUTTON "Abrir"    SIZE 30,11  ACTION (fSelecFile(@cArquivo1,@cCaminho1))             OF oTelaIni Pixel
	@ 095,085 BUTTON "Cancelar" SIZE 30,12  ACTION (oTelaIni:End()) Message "Cancelar Importacao"  OF oTelaIni Pixel
	@ 095,118 BUTTON oConfirm PROMPT "Confirmar" 	SIZE 30,12 	ACTION ( IIF(fValida(),oTelaIni:End(),) ) Message "Confirmar Importacao"  OF oTelaIni Pixel

	Activate Dialog oTelaIni Centered 

Return

Static Function fSelecFile(cArquivo,cCaminho)

	Local cTipoArq := "Arquivo (*.CSV)        | *.CSV | " // Tipo do Arquivo
	Local nI       := 0                                   // Contador

    cCaminho		:= cGetFile(cTipoArq,"Escolha o caminho do Arquivo")
	
	For nI:=Len(cCaminho) TO 1 Step -1
		If SubStr(cCaminho,nI,1) == "\"
			cArquivo :=	SubsTr(cCaminho,nI+1,Len(cCaminho))
			Exit
		EndIf
	Next nI
Return

Static Function fValida()
	
    Local lRet := .T.	

	If Empty(cArquivo1) 
		If Empty(cArquivo1)
			Aviso("Escolha o arquivo de Importacao","Clique no botao Abrir e selecione um arquivo.",{"OK"})
			Return .F.
		EndIf
	Else
		//Processa({|| fExcImport()})
        MsgRun("Aguarde! Baixando Títulos do Arquivo ...", "Atenção!",{|| fExcImport() })
	EndIf
Return lRet

Static Function fExcImport
	
	Local cLinha   := "" 
	Local cMotBx   := ""
	Local cHist    := ""
	Local cTitulo  := ""
	Local cParcela := ""
	Local cPrefixo := ""
	Local cTipo	   := ""
	Local cMsgLog  := ""
	Local cLoja    := ""
	Local cCliente := ""
	Local cCampo   := ""
	Local aBaixa   := {}
	Local nRegua   := 0
	Local nValBaix := 0
	Local nHandle := FCreate("C:\temp" + "\log_importacao_xml_" + FWTimeStamp() + ".txt")
	Local _nHa	   := Nil
	Local dBaixa   := ddatabase
	Local dCredito := ddatabase
	
	If (_nHa := FT_FUse(AllTrim(Alltrim(cCaminho1))))== -1 // ABRE O ARQUIVO TEXTO E SOBE PARA BUFFER
		help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
	
	nRegua := FT_FLASTREC()
	Procregua(nRegua)
	FT_FGOTOP()
	nPerReg  := 0
	nInc     := 100 / nRegua
	nCnt	 := 0		

 	IF !MsgYesNo("Deseja realmente baixar o arquivo?")	
		Return	
	EndIf

	cMsgLog := "BAIXACOB - INICIO" + CRLF
	FWrite(nHandle, cMsgLog)

	While !FT_FEOF()
		
		cMsgLog := Repl("=",50) + CRLF
		FWrite(nHandle, cMsgLog)

		nPerReg += nInc
		Incproc("Carregando Arquivo... "+Str(nPerReg,6,2)+"%")
		cLinha 	:= FT_FREADLN()
		nCnt++       

		aTmp 	:= {}
		aTmp 	:= separa(cLinha,';',.T.) 
		
		If !( Len(aTmp)>0 )
			FT_FSKIP()
			Loop
		EndIf
		
		If nCnt == 1 // Se a linha for a Linha 1 (Cabeçalho) pula para a proxima
			FT_FSKIP()
			Loop
		EndIf

		cCliente := AllTrim(StrZero(Val(aTmp[07]),6))
		cBusca := PadR(cCliente,TAMSX3("E1_CLIENTE")[1])

		cLoja := '01'
		cBusca += PadR(cLoja,TAMSX3("E1_LOJA")[1])
	
		cPrefixo := PadR(AllTrim(aTmp[04]),TAMSX3("E1_PREFIXO")[1])
		cBusca += PadR(cPrefixo,TAMSX3("E1_PREFIXO")[1])
		
		If AllTrim(cFilAnt) == '0601'
			cTitulo := AllTrim(aTmp[03])
			cBusca += PadR(cTitulo,TAMSX3("E1_NUM") [1])
		ElseIf AllTrim(aTmp[04]) == 'RPS' .OR. AllTrim(aTmp[04]) == 'SUB' .OR. AllTrim(aTmp[04]) == 'RSP' .OR. AllTrim(aTmp[04]) == 'SVA'
			cTitulo := PadR(StrZero(Val(AllTrim(aTmp[03])),9),TAMSX3("E1_NUM") [1])
			cBusca += PadR(cTitulo,TAMSX3("E1_NUM") [1])
		Else 
			cTitulo := PadR(AllTrim(aTmp[03]),TAMSX3("E1_NUM") [1])
			cBusca += PadR(cTitulo,TAMSX3("E1_NUM") [1])
		EndIf 
			
		cParcela := AllTrim(StrZero(Val(AllTrim(aTmp[05])),2))
		cBusca += PadR(cParcela,TAMSX3("E1_PARCELA") [1])

		cTipo := PadR(AllTrim(aTmp[01]),TAMSX3("E1_TIPO")   [1])
		cBusca += PadR(cTipo,TAMSX3("E1_TIPO")   [1])
		
		conout("[BaixaPer BUSCA REALIZADA " + cBusca + "]")
		cMsgLog := "BUSCANDO: " + cCliente + ' / ' + cLoja + ' / ' + cPrefixo + ' / ' + cTitulo + ' / ' + cParcela + ' / ' + cTipo + CRLF
		FWrite(nHandle, cMsgLog)

		dbselectarea("SE1")
		dbsetorder(2)
		If dbseek(xFilial("SE1") + cBusca ) // Cliente+Loja+Prefixo+Titulo+Parcela+Tipo
			conout("[BaixaPer TITULO " + cTitulo + " LOCALIZADO PARA BAIXAR]")
			cMsgLog := cTitulo + " encontrado" + CRLF
			FWrite(nHandle, cMsgLog)

			if SE1->E1_SALDO > 0
				dBaixa   := CtoD(aTmp[26])
				dCredito := CtoD(aTmp[26])
                cMotBx   := IIF(Empty(AllTrim(aTmp[18])),'RDE',AllTrim(aTmp[18])) // Validar CMP e NOR presentes no excel
				cHist    := AllTrim(aTmp[27]) // 'COBRANCA DED'

				If AllTrim(UPPER(aTmp[15])) == 'NACIONAL'
					nValBaix := AllTrim(StrTran(AllTrim(aTmp[22]),'R$',''))
					nValBaix := Val(StrTran(StrTran(nValBaix,'.',''),',','.'))
					If SE1->E1_ACRESC <> 0
						nValBaix := nValBaix  // +SE1->E1_ACRESC
					EndIf 
				Else 
					cCampo := 'M2_MOEDA' + AllTrim(Str(SE1->E1_MOEDA))
					dbselectarea("SM2")
					dbsetorder(1)
					//If dbseek(DtoS(Date()) )
					If dbseek(DtoS( SE1->E1_EMISSAO) )
						If SM2->&cCampo <> 0
							nValBaix := SE1->E1_SALDO*SM2->&cCampo
						Else 
							cMsgLog := "Moeda não foi atualizada para a data e não pôde ser feita a conversão." + CRLF
							FWrite(nHandle, cMsgLog)
							nValBaix := 0
						EndIf 
					EndIf 
				EndIf 

				If AllTrim(SE1->E1_NUMBOR) <> '' // Tira de borderô para poder fazer a baixa
					RecLock("SE1",.F.)
						SE1->E1_NUMBOR := ''
						SE1->E1_DATABOR := CtoD('  /  /    ')
						SE1->E1_IDCNAB := ''
						SE1->E1_SITUACA := '0'
					MsUnLock()
				EndIf 

				cMsgLog := "Data baixa: " + DtoC(dBaixa) + " Mot: " + cMotBx + " VALOR: " + cValToChar(nValBaix) + CRLF
				FWrite(nHandle, cMsgLog)

				aBaixa :=  {{"E1_PREFIXO"	,cPrefixo ,Nil},;
				           	{"E1_NUM"		,cTitulo  ,Nil},;
				           	{"E1_PARCELA"	,cParcela ,Nil},;
				           	{"E1_TIPO"		,cTipo	  ,Nil},;
				           	{"E1_CLIENTE"   ,cCliente ,Nil},;
                            {"E1_LOJA"      ,cLoja    ,Nil},;
							{"AUTMOTBX"		,cMotBx	  ,Nil},; 
				           	{"AUTDTBAIXA"	,dBaixa	  ,Nil},;
				           	{"AUTDTCREDITO"	,dCredito ,Nil},;
				           	{"AUTHIST"		,cHist    ,Nil},;
							{"AUTJUROS"     ,0		  ,Nil},;
				           	{"AUTVALREC"	,nValBaix ,Nil}}

			    lMsErroAuto := .F.
			    MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)  

			    If lMsErroAuto
			    	cMsgLog := "TITULO: " + cTitulo + " COM ERRO" + CRLF
					FWrite(nHandle, cMsgLog)
			    Else
			    	cMsgLog := "TITULO: " + cTitulo + " BAIXADO COM SUCESSO" + CRLF
					FWrite(nHandle, cMsgLog)

					RecLock("SE1",.F.)
						SE1->E1_HIST := cHist//'COBRANCA DED'
					MsUnLock()
			    EndIf
		    else
			    cMsgLog := "TITULO: " + cTitulo + " SALDO ZERO" + CRLF
				FWrite(nHandle, cMsgLog)
		    EndIf 
	    Else
			cMsgLog := cTitulo + " NAO encontrado" + CRLF
			FWrite(nHandle, cMsgLog)
		EndIf 	    
        SE1->(dbCloseArea()) 
		FT_FSKIP()          

		cMsgLog := Repl("=",50) + CRLF
		FWrite(nHandle, cMsgLog)
	EndDo
	FT_FUSE()
	cMsgLog := "FIM" + CRLF
	FWrite(nHandle, cMsgLog)
	FClose(nHandle)
	//RESET ENVIRONMENT
 
Return

// Layout do arquivo CSV aguardado para realizar a 
// importação dos dados - BaixaCob.prw                           
// ----------------------------------------------- 
//  A = Tipo                
//  B = Nota Fiscal         
//  C = Nº do Títulos       
//  D = Prefixo             
//  E = Parcela             
//  F = Data de Emissão     
//  G = Código do Cliente   
//  H = Nome do Cliente     
//  I = Nº Contrato CRM     
//  J = Produto             
//  K = Moeda               
//  L = Time               
//  M = Executivo          
//  N = Histórico          
//  O = Tipo de Cliente    
//  P = CPF/cCnpj          
//  Q = Status             
//  R = Motivo da Baixa    
//  S = Vencimento Real    
//  T = AGING              
//  U = Dias Vencimento    
//  V = Saldo em Reais     
//  W = Qtd dias em Atraso 
//  X = Legislação         
//  Y = Ação               
//  Z = Data Baixa Protheus
// AA = Histórico Protheus 
// AB = Natureza           



