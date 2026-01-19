#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "RWMake.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB902FAT
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Schedule- Gera Notas para bilhetagens 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 13/05/2016
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONStrUCAO INICIAL                  
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//  Programador  | Data   | Motivo da Alteracao                         
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------

// fb901fat será o controle do Schedule

User Function FB902FAT(lSchedule)
	Local cArq			:= "C:\Temp\FB902FAT_" + SToD(MsDate()) + ".log"
	Local cQuery		:= ""
	Local cQryUpd		:= ""
	Local nHdl 			:= 0
	
	Local cEnter		:= CHR(13) + CHR(10)
	
	Private _aErro		:= {}
	Private _aCampos	:= {}
	Default lSchedule 	:= .F.
	
	// Controle de Semáforo
	nHdl := U__Sem902FAT("Geracao_Nota_Bilhetagem_Intermunicipal")
	If nHdl == 0
		ConOut("FB902FAT-JÁ EM USO-GERAÇÃO DE NOTAS BILHETAGEM INTERMUNICIPAL.") 
		Return
	EndIf
	
	cQuery += " SELECT * " + cEnter
	cQuery += " FROM " + RetSQLName("SZ7") + " SZ7 " + cEnter
	cQuery += " WHERE SZ7.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND ( SZ7.Z7_PROCESS = 'N' OR SZ7.Z7_PROCESS = 'E' ) " + cEnter
	
	TcQuery cQuery NEW Alias "TRB"
	
	MemoWrite("C:\Temp\FB902FAT_SELECT", cQuery)
	
	TRB->(dbGoTop())
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	
	// Ajusta datas da tabela temporária
	If SX3->(dbSeek("SZ7"))
		While(SX3->(!EoF()) .And. SX3->X3_ARQUIVO == "SZ7") 
			
			If SX3->X3_TIPO == "D"
				TcSetField("TRB",SX3->X3_CAMPO,"D",8,0)
			End
			SX3->(dbSkip())
			
		EndDo
	EndIf
	
	TRB->(dbGoTop())
	
	dbSelectArea("SF2")
	SF2->(dbSetOrder(1))
	
	While ! TRB->(EoF())
		lErro := U_fGeraSF2(TRB->R_E_C_N_O_)
		
		TRB->(dbSkip())
	EndDo
	
	If Len(_aErro) > 0
		fArqErro(cArq)
		
		If lSchedule
			ConOut("#FB902FAT - HOUVE ERRO NA IMPORTACAO")
		Else
			Alert("Aconteceram erros nas importações, verificar arquivo: " + cArq)
		EndIf
	EndIf
Return

User Function fGeraSF2(nZ7RecNo, lManual)
	Local aCabec := {}
	Local aLinha := {}
	Local aItens := {}
	Local aErro  := {}
	Local cTES 	 := "590"
	Local cNumNF := ""
	Local i 	 := 0
	Local nRecno := 0
		
	Private cSerie 	:= "RMD"
	Private lMsHelpAuto := .F.
	Private lMsErroAuto := .F.	
	Default lManual 	:= .F.	
	
	dbSelectArea("SF2")
	SF2->(dbSetOrder(1)) // F2_DOC + F2_SERIE	
	
	dbSelectArea("SZ7")
	SZ7->(dbSetOrder(1))
		
	//dbSelectArea("SZ0")
	//SZ0->(dbSetOrder(1))
	
	//nRecno := TRB->R_E_C_N_O_
	//SZ7->(dbGoTo(nRecno))
	SZ7->(dbGoTo(nZ7RecNo))
	
	If SZ7->Z7_PROCESS == "S"
		MsgALert("Nora já gerada para este registro.")
		Return
	EndIf
	
	If lManual
		If ! MsgYesNo("Gerar nota para este registro?")
			Return
		EndIf
	EndIf	
				
	cNumNF := SZ7->Z7_FIN // NxtSX5Nota(cSerie , Nil, '2')
	
	// Valores fixos
	aAdd(aCabec,{"F2_TIPO"    , "N"})
	aAdd(aCabec,{"F2_DOC"     , cNumNF })
	aAdd(aCabec,{"F2_SERIE"   , "RMD"})
	aAdd(aCabec,{"F2_CLIENTE" , "00000001"})
	aAdd(aCabec,{"F2_TIPOCLI" , "F"})
	aAdd(aCabec,{"F2_LOJA"    , "000"})
	aAdd(aCabec,{"F2_COND"    , "001"})
	aAdd(aCabec,{"F2_DUPL"    , cNumNF})
	aAdd(aCabec,{"F2_DESCONT" , 0 })
	aAdd(aCabec,{"F2_FRETE"   , 0 })
	aAdd(aCabec,{"F2_DESPESA" , 0 })
	aAdd(aCabec,{"F2_SEGURO"  , 0 })
	aAdd(aCabec,{"F2_ESPECIE" , "RMD" })
	aAdd(aCabec,{"F2_PREFIXO" , "RMD" })
	
	aAdd(aLinha,{"D2_ITEM"    , "01",Nil})
	aAdd(aLinha,{"D2_COD"     , "0180000001026",Nil}) 
	aAdd(aLinha,{"D2_UM"      , "UN",Nil})
	aAdd(aLinha,{"D2_TES"     , cTES,Nil})
	aAdd(aLinha,{"D2_CF"      , "5557",Nil})
	
	// Valores que dependem dos registros na SZ7
	aAdd(aCabec,{"F2_VALBRUT" , SZ7->Z7_TOTAL})
	aAdd(aCabec,{"F2_VALMERC" , SZ7->Z7_TOTAL})
	aAdd(aCabec,{"F2_EMISSAO" , SZ7->Z7_DATABAS })
	
	aAdd(aLinha,{"D2_QUANT"   , SZ7->Z7_QUANT ,Nil})
	aAdd(aLinha,{"D2_PRCVEN"  , SZ7->Z7_TOTAL/SZ7->Z7_QUANT ,Nil})
	aAdd(aLinha,{"D2_TOTAL"   , SZ7->Z7_TOTAL ,Nil})
	
	aAdd(aItens,aLinha)
	
	lMsErroAuto := .F.
	lMsHelpAuto := .F.
	
	MSExecAuto({|x,y,z| mata920(x,y,z)},aCabec,aItens,3) //Inclusao
	
	If lMsErroAuto
		
		MostraErro("C:\Temp", "FB902FAT_ERRO.log")
		_aErro := {} //u_LeLogErro( 1, "C:\Temp\FB902FAT_ERRO.log", _aCampos)
		
		For i := 1 To Len(_aErro)
			aAdd(_aErro, aErro[i])
		Next i
		
		aAdd(_aErro, "------------------------------------------------------------------------------------------------------------") 
		
		RecLock("SZ7", .F.)
			SZ7->Z7_PROCESS := "E"
		MsUnlock()
	Else
		RecLock("SZ7", .F.)
			SZ7->Z7_PROCESS := "S"
			SZ7->Z7_NOTA := cNumNF
			SZ7->Z7_SERNOTA := "RMD"
		MsUnlock()
		If lManual
			MsgInfo("A nota "+ Alltrim(cNumNF) +" - RMD foi gerada com sucesso!")
		EndIf
	EndIf

Return lMsErroAuto

Static Function fArqErro(cArq)
	Local cErro		:= ""
	Local cEnter	:= CHR(13) + CHR(10)
	Local nI 		:= 0
	
	For nI := 1 To Len(_aErro)
		cErro := AllTrim(_aErro[nI]) + cEnter
	Next nI
	
	MemoWrite(cArq, cErro)
	
Return

// Controle de Semáforo	
User Function _Sem902FAT(_xParam)
	local _nHdl      := 0
	local _sArq      := ""
	local _sDados    := ""
	local _nTamDado  := 25
	local _lTenta    := .T.
	local _sProcesso := ""
	  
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
                Alert ("Erro na criacao do arquivo de semaforo " + _sArq)
                return 0
            Else
                FClose (_nHdl)
            EndIf
      EndIf
	  
      // Tenta abrir o arquivo para gravacao
      _lTenta = .T.
      Do While _lTenta
            
            _nHdl = FOpen (_sArq, FO_WRITE + FO_DENYWRITE)
            
            If _nHdl == -1
                CONOUT("Nao consegui abrir para gravacao")
                Return 0
            Else
                _sDados := PadR (Left ("Geração Ordem de Serviço",     _nTamDado), _nTamDado, " ")
                _sDados += PadR (Left (getcomputername (),             _nTamDado), _nTamDado, " ")
                _sDados += PadR (Left (DToC (Date ()) + "-" + Time (), _nTamDado), _nTamDado, " ")
                _sDados += PadR (Left (ProcName(1),                    _nTamDado), _nTamDado, " ")
                  
                FWrite (_nHdl, _sDados)
                 
                Return _nHdl
                  
            EndIf
      EndDo      
Return 0

// Mudar para fonte de controle FB901FAT 
User Function LeLogErro(nTipo, cArq, aCampos)
	Local _nI	:= 0
	Local nCont := 0
	Local aErro := {}
	
/*   nTipo, retorno =  
1 = 3 primeiras linhas + invalidos + chaves
2 = todo o arquivo
3 = somente linhas com erros
*/

	FT_FUSE(cArq)
	FT_FGOTOP()

	While !FT_FEOF()
		cLinha := Alltrim(FT_FReadLn())
		nCont++
		
		If nTipo == 1
		
			If nCont <= 3
				aAdd(aErro, cLinha)
			Else
  
				If "Invalido" $ cLinha .OR. "Erro" $ cLinha
					aAdd(aErro, cLinha)
				Else 
					For _nI := 1 to Len(aCampos)
						If aCampos[_nI] $ cLinha
							aAdd(aErro, cLinha)
						EndIf
					Next _nI
				EndIf
			EndIf
			
		ElseIf nTipo == 2
		
			aAdd(aErro, cLinha)
			
		ElseIf nTipo == 3
			If "Invalido" $ cLinha .OR. "Erro" $ cLinha
					aAdd(aErro, cLinha)
			EndIf
		EndIf
		FT_FSKIP()  
	EndDo

	FT_FUse()

Return aErro