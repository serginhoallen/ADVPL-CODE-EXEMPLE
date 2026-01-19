#Include "RWMake.ch"
#Include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include "Fileio.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB919FAT
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Geração de arquivo de retorno de nota automático. 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 04/04/2016                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//  Programador  | Data   | Motivo da Alteracao                         
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------

User Function FB919FAT()
	Local aDados	:= {}
	Local cQuery	:= ""
	Local cQryUp	:= ""
	
	Local nHdl 		
	
	Local cEnter	:= CHR(13) + CHR(10)
	Local lSched	:= .F.
	
	
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		//ConOut("##Iniciando geração de arquivo de retorno de Notas automático - FB919FAT")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FAT' TABLES 'SF2,SD2,SC5,SE1,SA1,SZH'
		
		lSched := .T.
	EndIf
	
	// Controle de Semáforo
	nHdl := U__Sem919FAT("Geracao_arquivo_retorno_Nota_Fidelize")
	If nHdl == 0
		//ConOut("ARQUIVO DE RETORNO NOTA FIDELIZE - JA ESTA EM USO.") 
		RESET ENVIRONMENT
		Return
	EndIf
	
	cQuery := " SELECT DISTINCT SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_CLIENTE, SF2.F2_LOJA, SC5.C5_NUM, SC5.C5_MPEDFID, SC5.C5_MSIGLAF,C5_MFIDELI,C5_MTUDOF" + cEnter 
	cQuery += " FROM " + RetSQLName("SF2") + " SF2 " + cEnter 
	
	cQuery += " INNER JOIN SD2010 SD2  " + cEnter 
	cQuery += "    ON SF2.F2_FILIAL + SF2.F2_DOC + SF2.F2_SERIE = SD2.D2_FILIAL + SD2.D2_DOC + SD2.D2_SERIE " + cEnter   
	cQuery += "   AND SD2.D2_FILIAL = '" + xFilial("SD2") + "' " + cEnter
	
	cQuery += " INNER JOIN SC5010 SC5 " + cEnter 
	cQuery += "    ON SC5.C5_NUM = SD2.D2_PEDIDO " + cEnter 	
	cQuery += "   AND SC5.C5_FILIAL = '" + xFilial("SC5") + "' " + cEnter 
		
	cQuery += " WHERE SF2.D_E_L_E_T_ <> '*' " + cEnter 
	cQuery += "   AND SD2.D_E_L_E_T_ <> '*' " + cEnter 
	cQuery += "   AND SC5.D_E_L_E_T_ <> '*' " + cEnter 
	cQuery += "   AND SF2.F2_FILIAL = '" + xFilial("SF2") + "' " + cEnter
	
	// Filtro de NFs autorizadas, geradas por pedido Fidelize e não processadas
	cQuery += "   AND SF2.F2_FIMP	 = 'S' " + cEnter 
	cQuery += "   AND SF2.F2_MFPROC	 = 'N' " + cEnter 
	
	cQuery += "   AND (SC5.C5_MFIDELI = 'S' OR SC5.C5_MTUDOF='S')" + cEnter 
	
	////ConOut(cQuery)
	//MemoWrite("C:\Temp\FB919FAT_Select.txt", cQuery)
	
	////ConOut("Vai executar query")
	
	aDados := U_Qry2Array(cQuery)
	
	////ConOut("Resultado Query: " + cValToChar( Len(aDados)))
	 
	dbSelectArea("SF2")
	SF2->(dbSetOrder(1))
	
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	
	dbSelectArea("SZH")
	SZH->(dbSetOrder(2))
	
	If !Empty(aDados)
		
		For i := 1 to Len(aDados) 
			
			//ConOut("Posiciona SF2")
			If SF2->(MsSeek(xFilial("SF2") + aDados[i][1] + aDados[i][2]))
				
				//ConOut("**Gera Arquivo")
				
				if upper(aDados[i,8]) == 'S'
					U_FB910FAT(.T.,1)
				elseif upper(aDados[i,9]) == 'S'
					U_FB910FAT(.T.,2)
				endif

				fGeraSZH(aDados[i])
				
				cQryUp += " UPDATE " + RetSQLName("SF2") + cEnter
				cQryUp += "   SET F2_MFPROC	= 'S' " + cEnter
				
				cQryUp += " WHERE D_E_L_E_T_ <> '*' " + cEnter 
				cQryUp += "   AND F2_FILIAL = '" + xFilial("SF2") + "' " + cEnter
				cQryUp += "   AND F2_DOC   =  '" +  aDados[i][1]  + "' " + cEnter
				cQryUp += "   AND F2_SERIE =  '" +  aDados[i][2]  + "' " + cEnter
				
				//ConOut(cQryUp)
				
				//MemoWrite("C:\Temp\FB919FAT_Update.txt", cQuery)
				
				TCSQLExec(cQryUp)
				
				//ConOut("**Gerou Registro no Log Arquivo")
				
			EndIf
			
		Next i
		
	EndIf
	
	If nHdl > 0
		//ConOut("LIBEROU")
		U__Sem919FAT(nHdl)
		nHdl := 0
	Endif
	
Return

// Gera Log Fidelize
Static Function fGeraSZH(aDados)
	
	Local cCGC		:= Posicione( "SA1", 1, XFILIAL( "SA1" ) + aDados[3] + aDados[4] , "A1_CGC")
	Local nAtendi	:= Posicione( "SZH", 2, XFILIAL( "SZH" ) + "02" + aDados[6] , "ZH_ATENDIM")
	
	//aDados:
	//1- doc  2- serie  3-cli  4-loja  5-SC5  6-ped fid  7- sigla
	//ConOut("** Travou Registro")
	
	RecLock("SZH", .T.)
	
	SZH->ZH_FILIAL 	:= xFilial("SZH")
	SZH->ZH_STATUS 	:= "05"
	SZH->ZH_DATA   	:= MsDate()
	SZH->ZH_HORA	:= Time()
	SZH->ZH_CGC		:= AllTrim(cCGC)
	
	SZH->ZH_ATEndIM	:= nAtendi
	SZH->ZH_PEDIDO	:= aDados[5]
	SZH->ZH_NOTA	:= aDados[1]
	SZH->ZH_SERIE	:= aDados[2]
	
	SZH->ZH_PROCESS := "S"
	SZH->ZH_PEDFIDL := aDados[6]
	SZH->ZH_SIGLAIN	:= aDados[7]
	SZH->ZH_OBS 	:= ""
	
	
	SZH->(MsUnLock())
 
Return

// Controle de Semáforo	
User Function _Sem919FAT(_xParam)
	  
      local _nHdl      := 0
      local _sArq      := ""
      local _sDados    := ""
      local _nTamDado  := 25
      local _lTenta    := .T.
      local _sProcesso := ""
	  
	  ////ConOut("Função: Sem919FAT 01")
	  
   // Se o parametro informado for do tipo caracter, entEndo que seja a descricao/codigo
   // do processo a ser bloqueado. Usarei esse codigo na criacao do arquivo de bloqueio.
   // Se o parametro informado for do tipo numero, entendo que seja o 'handle' do
   // arquivo de lock criado na chamada anterior e que deverah, portanto, ser desbloqueado.
      If ValType (_xParam) == "C"
            _sProcesso = _xParam
            _sArq := "\semaforo\" + ProcName () + "_" + AllTrim (_xParam) + ".lck"
      ElseIf ValType (_xParam) == "N"
            FClose (_xParam)
            Return 0
      Else
            //MsgAlert ("Programa " + procname () + " recebeu parametro incorreto da funcao " + procname (1))
            Return 0
      EndIf
		
   	  // Cria o arquivo, caso ainda nao exista.
      If !File (_sArq)
            _nHdl = FCreate (_sArq)
            If _nHdl == -1
                  alert ("Erro na criacao do arquivo de semaforo " + _sArq)
                  return 0
            Else
                  FClose (_nHdl)
            EndIf
      EndIf
	  
      // Tenta abrir o arquivo para gravacao
      _lTenta = .T.
      Do While _lTenta
            
           	////ConOut("Função: Sem919FAT LOOP")
            
            _nHdl = FOpen (_sArq, FO_WRITE + FO_DENYWRITE)
            
            If _nHdl == -1
            
                  //ConOut("Nao consegui abrir para gravacao")
                  Return 0
                  //_nHdl = FOpen (_sArq, FO_READ + FO_SHARED)
                  //If _nHdl == -1
                  //      //CONOUT ("Processo '" + _sProcesso + "' bloqueado. Nao foi possivel abrir o arquivo de bloqueio para saber qual o usuario que esta' bloqueando. Nome do arquivo: " + _sArq)
                  //      return 0

                  //Else
                  //      FClose (_nHdl)
                  //      Return _nHdl
                  //EndIf
            Else

                  _sDados := PadR (Left ("Geração Ordem de Serviço",     _nTamDado), _nTamDado, " ")
                  _sDados += PadR (Left (getcomputername (),             _nTamDado), _nTamDado, " ")
                  _sDados += PadR (Left (DToC (Date ()) + "-" + Time (), _nTamDado), _nTamDado, " ")
                  _sDados += PadR (Left (ProcName(1),                    _nTamDado), _nTamDado, " ")
                  
                  fwrite (_nHdl, _sDados)
                  
                  Return _nHdl
                  
            EndIf
      Enddo
      
	  ////ConOut("Função: Sem919FAT FIM")
      
Return 0
