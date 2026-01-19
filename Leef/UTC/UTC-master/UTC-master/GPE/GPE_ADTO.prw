#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#include "topconn.ch"
#Include "Ctba500.Ch"
User Function _RH_ADTO()
    /*
	RpcSetEnv("01",'0103',,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automáticas .....
	//cPerg:= padr("GERSEG",len(SX1->X1_GRUPO)," ")
	cPerg        :=  padr("RH_ADTO",len(SX1->X1_GRUPO)," ")
	ValidPerg()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS // Monta a tela do Windows

	@ 0,0 TO 135,360 DIALOG oDlg TITLE " Atencao! 25/05/20" // Define janela
	@ 01,02 TO 45,178 // Define box
	// Exibe msg na janela
	@ 10,10 Say " Este programa ira gerar os Valores referentes Contabilizacao      "
	@ 20,10 Say " dos Valores referente ao Adiantamento Quinzenal                   "
	@ 30,10 Say "                                                                   "

	// Define botoes...
	//@ 50,090 BMPBUTTON TYPE 5 ACTION Pergunte("RH_ADTO") // Este botao executa as perguntas
	@ 50,120 BMPBUTTON TYPE 1 ACTION Continua() // Este botao executa a funcao Continua()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     @ 50,120 BMPBUTTON TYPE 1 ACTION Execute(Continua) // Este botao executa a funcao Continua()
	@ 50,150 BMPBUTTON TYPE 2 ACTION oDlg:End() //Close(oDlg)       // Este botao fecha a janela e termina

	ACTIVATE DIALOG oDlg CENTERED // Ativa a janela
	#ENDIF
    */
    alert("direto !")
    lfrunproc()
    
Return


Static Function Continua()

	#IFDEF WINDOWS
	oDlg:End() //Close(oDlg)
	Processa( {|| RunProc() } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     Processa( {|| Execute(RunProc) } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()
	#ENDIF

Return

Static Function lfRunProc
	Private nHdl

	cArq   := "C:\temp\adto.txt"
	nHdl   := fCreate(cArq)

	cQuery := "SELECT RD_FILIAL,RD_PD,SUM(RD_VALOR) AS VALOR FROM " + RetSqlName('SRD')
	cQuery += " WHERE D_E_L_E_T_ <> '*'"
	cQuery += " AND RD_DATARQ = '" + substr(dtos(ddatabase),1,6) + "'"
	cQuery += " AND RD_ROTEIR = 'ADI'"
	cQuery += " AND RD_FILIAL = " + xFilial("SRD")
	cQuery += " AND RD_PD IN ('025','411')"
	cQuery += " GROUP BY RD_FILIAL,RD_PD"
	cQuery += " ORDER BY RD_FILIAL,RD_PD"

	TCQUERY cQuery NEW ALIAS "_TRB4"
	Memowrite("C:\Temp\Continua.txt", cQuery)
	_trb4 -> (dbgoTop ())

	Do while !eof()

		_CTB()

		DbSelectArea("_TRB4")
		DbSkip()
	EndDo


	_Trb4 -> (dbclosearea ())

	fClose(nHdl)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os parametros do CON260 do SX1                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPerg2 := PADR("CON260",LEN(SX1->X1_GRUPO)," ")
	u_Gr_SX1(cPerg2,"01",1)
	u_Gr_SX1(cPerg2,"02",1)
	u_Gr_SX1(cPerg2,"03",alltrim(cArq))
	u_Gr_SX1(cPerg2,"04","8897")
	u_Gr_SX1(cPerg2,"05",2)
	u_Gr_SX1(cPerg2,"06",497)


	//---------------//CHAMA CONTABILIZACAO TXT
	CTBA500()
	//------------------------------------------

Return

Static Function _Ctb()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera Linhas do TXT                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha
	_Debito   :="                     "
	_Codigo   := "204"
	_Tipo     := "X"
	Alert("02")
	If _trb4->rd_pd == "025"
		_Credito:= "205050505005"
	Else
		_Credito:= "205052505035"
	Endif

	If _trb4->rd_pd == "025"
		_Debito := "105101005015"
	Else
		_Debito := "205050505005"
	Endif

	_Histor   := "VLR VERBA "+_trb4->rd_pd+"-"+POSICIONE("SRV",1,XFILIAL("SRV")+_trb4->rd_pd,"RV_DESC")+" "+SUBSTR(dtos(DDATABASE),5,2)+"/"+SUBSTR(dtos(DDATABASE),1,4)

	_Valor    := StrZero((_trb4->valor*100),17,0)
	_CcDeb    := Space(09)
	_CcCred   := Space(09)
	_Resto    := Space(390)
	cLin := _Codigo+_Tipo+_Credito+_Debito+_Histor+_Valor+_CcDeb+_CcCred+_Resto+_Fim
	
	alert(len(cLin))
	

	fWrite(nHdl,cLin,Len(cLin))

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
	Local I
	Local J

	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Matricula de       ?","                    ","                    ","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return

user function Gr_SX1 (_sGrupo, _sPerg, _xValor)
	local _aAreaAnt  := U_ML_SRArea ()
	local _sUserName := ""
	local _sMemoProf := ""
	local _nTamanho  := 0
	local _nLinha    := 0
	local _aLinhas   := {}
	local _lContinua := .T.

	// Na versao Protheus10 o tamanho das perguntas aumentou.
	_sGrupo = padr (_sGrupo, len (sx1 -> x1_grupo), " ")

	if _lContinua
		if ! sx1 -> (dbseek (_sGrupo + _sPerg, .F.))
			//			msgalert("Programa " + procname () + ": grupo/pergunta '" + _sGrupo + "/" + _sPerg + "' nao encontrado no arquivo SX1." + _PCham ())
			_lContinua = .F.
		endif
	endif

	if _lContinua
		// Atualizarei sempre no SX1. Depois vou ver se tem profile de usuario.
		do case
			case sx1 -> x1_gsc == "C"
			reclock ("SX1", .F.)
			sx1 -> x1_presel = val (cvaltochar (_xValor))
			sx1 -> x1_cnt01  = ""
			sx1 -> (msunlock ())
			case sx1 -> x1_gsc == "G"
			if valtype (_xValor) != sx1 -> x1_tipo
				//					msgalert("Programa " + procname () + ": incompatibilidade de tipos: o parametro '" + _sPerg + "' do grupo de perguntas '" + _sGrupo + "' eh do tipo '" + sx1 -> x1_tipo + "', mas o valor recebido eh do tipo '" + valtype (_xValor) + "' (conteudo: " + cvaltochar (_xValor) + ")." + _PCham ())
				_lContinua = .F.
			else
				reclock ("SX1", .F.)
				sx1 -> x1_presel = 0
				if sx1 -> x1_tipo == "D"
					sx1 -> x1_cnt01 = "'" + dtoc (_xValor) + "'"
				elseif sx1 -> x1_tipo == "N"
					sx1 -> x1_cnt01 = str (_xValor, sx1 -> x1_tamanho, sx1 -> x1_decimal)
				elseif sx1 -> x1_tipo == "C"
					sx1 -> x1_cnt01 = _xValor
				endif
				sx1 -> (msunlock ())
			endif
			otherwise
			//				msgalert("Programa " + procname () + ": tratamento para X1_GSC = '" + sx1 -> x1_gsc + "' ainda nao implementado." + _PCham ())
			_lContinua = .F.
		endcase
	endif

	if _lContinua

		// Antes da versao 8.11 nao havia profile de usuario (para o P10 ainda nao testei).
		//if "MP8.11" $ cVersao .and. type ("__cUserId") == "C" .and. ! empty (__cUserId)
		if type ("__cUserId") == "C" .and. ! empty (__cUserId)
			psworder (1)  // Ordena arquivo de senhas por ID do usuario
			PswSeek(__cUserID)  // Pesquisa usuario corrente
			_sUserName := PswRet(1) [1, 2]

			// Encontra e atualiza profile deste usuario para a rotina / pergunta atual.
			// Enquanto o usuario nao alterar nenhuma pergunta, ficarah usando do SX1 e
			// seu profile nao serah criado.
			If FindProfDef (_sUserName, _sGrupo, "PERGUNTE", "MV_PAR")

				// Carrega memo com o profile do usuario (o profile fica gravado
				// em um campo memo)
				_sMemoProf := RetProfDef (_sUserName, _sGrupo, "PERGUNTE", "MV_PAR")

				// Monta array com as linhas do memo (tem uma pergunta por linha)
				_aLinhas = {}
				for _nLinha = 1 to MLCount (_sMemoProf)
					aadd (_aLinhas, alltrim (MemoLine (_sMemoProf,, _nLinha)) + chr (13) + chr (10))
				next

				// Monta uma linha com o novo conteudo do parametro atual.
				// Pos 1 = tipo (numerico/data/caracter...)
				// Pos 2 = '#'
				// Pos 3 = GSC
				// Pos 4 = '#'
				// Pos 5 em diante = conteudo.
				_sLinha = sx1 -> x1_tipo + "#" + sx1 -> x1_gsc + "#" + iif (sx1 -> x1_gsc == "C", cValToChar (sx1 -> x1_presel), sx1 -> x1_cnt01) + chr (13) + chr (10)

				// Se foi passada uma pergunta que nao consta no profile, deve tratar-se
				// de uma pergunta nova, pois jah encontrei-a no SX1. Entao vou criar uma
				// linha para ela na array. Senao, basta regravar na array.
				if val(_sPerg) > len (_aLinhas)
					aadd (_aLinhas, _sLinha)
				else
					// Grava a linha de volta na array de linhas
					_aLinhas [val (_sPerg)] = _sLinha
				endif

				// Remonta memo para gravar no profile
				_sMemoProf = ""
				for _nLinha = 1 to len (_aLinhas)
					_sMemoProf += _aLinhas [_nLinha]
				next

				// Grava o memo no profile
				WriteProfDef(_sUserName, _sGrupo, "PERGUNTE", "MV_PAR", ;  // Chave antiga
				_sUserName, _sGrupo, "PERGUNTE", "MV_PAR", ;  // Chave nova
				_sMemoProf)  // Novo conteudo do memo.
			endif
		endif
	endif

	U_ML_SRArea (_aAreaAnt)
return .T.

