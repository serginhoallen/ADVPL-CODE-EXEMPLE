#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

/*
Jean Rehermann | SOLUTIO IT - 11/07/2016 - Importação do arquivo de dependentes do plano de saúde
No rodapé do fonte está o layout do arquivo que está sendo importado
*/

User Function IPS070()

	Local   _aSays	   := {}
	Local   _aButtons  := {}
	Local   _cCadastro := OemtoAnsi("Importação do arquivo de dependentes do plano de saúde")
	Local   _cPerg := 'IPS070'

	// Ajuste das perguntas no SX1
	AjustaSX1( _cPerg )
	Pergunte( _cPerg, .F. )
	
	AADD( _aSays,OemToAnsi("Esta rotina tem por finalidade efetuar a importação do arquivo texto com as ") )
	AADD( _aSays,OemToAnsi("informações de titulares e dependentes do plano de saúde, para o arquivo RHO") )
	
	AADD( _aButtons, { 5, .T., { || Pergunte( _cPerg, .T. ) } } )
	AADD( _aButtons, { 1, .T., { |o| Processa( { || ImpTxt(), FechaBatch() }, "Importação de arquivo texto", "Lendo arquivo..." ) } } )
	AADD( _aButtons, { 2, .T., { |o| FechaBatch() } } )
	
	FormBatch( _cCadastro, _aSays, _aButtons )

Return

// Recebe e processa os dados do arquivo
Static Function ImpTxt()

	Local _nX     := 0
	Local _nRec   := 0
	Local _aDados := {}
	Local _cMat   := ""
	Local _cCo•d   := ""
	Local _lLock  := .T.
	Local _lLoop  := .F.
	Local lTemSRC := .F.
	Local lPriSRC := .T.
	
	_aDados := LeArq( mv_par01 )
	
	ProcRegua( Len( _aDados ) )
	
	For _nX := 1 To Len( _aDados )
	
		If _cMat <> _aDados[ _nX, 02 ] // Sempre que mudar a matrícula reinicializo a variável
			lPriSRC := .T.
		EndIf

		_cMat := _aDados[ _nX, 02 ]
		
		Incproc("Processando matrícula "+ _cMat )
		
		If Empty( _cMat )
			MsgAlert("Matrícula não informada no arquivo, registro será ignorado!")
			Loop
		EndIf
		
		// Jean Rehermann - SOlutio IT - 08/06/2017 - Alterada a forma de pesquisa pelo funcionário
		_lAchouMat := .T.
		
		dbSelectArea("SRA")
		dbSetOrder(1)
		If !dbSeek( xFilial("SRA") + _cMat ) // Busca pela matrícula
			_lAchouMat := .F.
		EndIf

		If !_lAchouMat .And. !Empty( _aDados[ _nX, 15 ] ) // Busca pelo CPF
			dbSetOrder(5)
			If dbSeek( xFilial("SRA") + _aDados[ _nX, 15 ] )
				_cMat      := SRA->RA_MAT
				_lAchouMat := .T.
			EndIf
		EndIf

		If !_lAchouMat .And. !Empty( _aDados[ _nX, 14 ] ) // Busca pelo Nome
			dbSetOrder(3)
			If dbSeek( xFilial("SRA") + _aDados[ _nX, 14 ] )
				_cMat      := SRA->RA_MAT
				_lAchouMat := .T.
			EndIf
		EndIf
		
		// Se buscando pelo código, pelo cpf e pelo nome ainda assim não encontrou, pulo o registro
		If !_lAchouMat
			MsgAlert("Matrícula "+ _cMat +" não encontrada no SRA, registro será ignorado!")
			Loop
		EndIf
		
		If !( SRA->RA_SITFOLH $ mv_par03 ) // Verifico a situação do funcionário
			Loop
		EndIf
		
		// Jean Rehermann - Solutio IT - 16/11/2016 - Quando não vai à consulta, cobra valor fixo, deve ir direto para folha
		If _aDados[ _nX, 10 ] == mv_par05 // Valor cobrado por falta à consulta marcada
			
			aArea := GetArea()
			
			dbSelectArea("SRC")
			dbSetOrder(1)
			lTemSRC := dbSeek( xFilial("SRC") + _cMat + mv_par06 ) // FILIAL + MATRICULA + VERBA
			
			If lTemSRC // Existe no SRC
				If lPriSRC // Primeiro registro neste arquivo para esta matrícula
					RecLock( "SRC", .F. )
						dbDelete() // Apago o SRC para recriar
					MsUnLock()
					lPriSRC := .F. // Passou pelo primeiro, apaguei o SCR, se houver outro na mesma matrícula, não será o primeiro
					lTemSRC := .F. // Mudo o flag, pois excluí o registro
				EndIf
			EndIf
			
			RecLock( "SRC", !lTemSRC )
			
				If lTemSRC
					RC_VALOR  += _aDados[ _nX, 10 ]
				Else
					RC_FILIAL := xFilial("SRC")
					RC_MAT    := _cMat
					RC_PD     := mv_par06
					RC_TIPO1  := "V"
					RC_HORAS  := 0
					RC_DATA   := CtoD("//")
					RC_CC     := SRA->RA_CC
					RC_TIPO2  := "C"
					RC_VALOR  := _aDados[ _nX, 10 ]
				EndIf
				
			MsUnLock()

			RestArea( aArea )
			Loop
		EndIf
		
		dbSelectArea("RHK")
		dbSetOrder(1)
		If !dbSeek( xFilial("RHK") + _cMat )
			MsgAlert("Matrícula "+ _cMat +" não encontrada no RHK, registro será ignorado!")
			Loop
		EndIf
	
		If _aDados[ _nX, 04 ] == "2"
			dbSelectArea("RHL")
			dbSetOrder(1)
			If !dbSeek( xFilial("RHL") + _cMat )
				MsgAlert("Matrícula "+ _cMat +" não encontrada no RHL, registro será ignorado!")
				Loop
			EndIf
		EndIf
	
		_aDados[ _nX, 05 ] := Iif( _aDados[ _nX, 04 ] == "1", RHK->RHK_TPFORN, RHL->RHL_TPFORN ) // RHO_TPFORN
		_aDados[ _nX, 06 ] := Iif( _aDados[ _nX, 04 ] == "1", RHK->RHK_CODFOR, RHL->RHL_CODFOR ) // RHO_CODFOR
		_aDados[ _nX, 08 ] := "1" //Iif( _aDados[ _nX, 04 ] == "1", RHK->RHK_TPPLAN, RHL->RHL_TPPLAN ) // RHO_TPLAN
		
		// Jean Rehermann - SOLUTIO IT - 16/11/2016 - Solicitado pelo Valdir, Felipe pediu para chumbar verba
		_aDados[ _nX, 09 ] := "461" //Iif( _aDados[ _nX, 04 ] == "1", RHK->RHK_PD    , RHK->RHK_PDDAGR ) // RHO_PD
		
		_lLock := .T.
		
		dbSelectArea("RHO")
		dbSetOrder(1)
		If dbSeek( xFilial("RHO") + _cMat )
			
			_lLoop := .F.
			
			While !RHO->( EoF() ) .And. RHO->RHO_MAT == _cMat
				If RHO->RHO_ORIGEM == _aDados[ _nX, 04 ] .And. RHO->RHO_CODIGO == _aDados[ _nX, 07 ] // Registro já existente
					If mv_par02 == 2 // Se não sobrepõe o registro
						_lLoop := .T. // Não posso dar o loop aqui pois considera que é para o While e não para o For
					Else
						_lLock := .F.               // Sobrepõe o registro gravando novos dados nos campos (Lock = .F.)
						_nRec  := RHO->( Recno() )  // Armazeno o RECNO para um posicionamento seguro
					EndIf

					Exit // Quando encontro o registro saio do While

				EndIf
				RHO->( dbSkip() )
			End
			
			If _lLoop
				Loop // Este loop é para o FOR do array com os dados
			EndIf
		
		EndIf
		
		GravaRHO( _aDados[ _nX ], _lLock, _nRec ) // Grava os dados no RHO

	Next
        
	MsgAlert("Processamento concluído!")

Return

// Efetua a gravação dos dados no arquivo RHO
Static Function GravaRHO( aInfo, lLock, nRec )

	dbSelectArea("RHO")
	
	If !lLock // Se vou utilizar um registro já existente faço o posicionamento
		dbGoTo( nRec )
	EndIf

	RecLock( "RHO", lLock )
	
		RHO->RHO_FILIAL := aInfo[ 01 ]
		RHO->RHO_MAT    := aInfo[ 02 ]
		RHO->RHO_DTOCOR := aInfo[ 03 ]
		RHO->RHO_ORIGEM := aInfo[ 04 ]
		RHO->RHO_TPFORN := aInfo[ 05 ]
		RHO->RHO_CODFOR := aInfo[ 06 ]
		RHO->RHO_CODIGO := aInfo[ 07 ]
		RHO->RHO_TPLAN  := aInfo[ 08 ]
		RHO->RHO_PD     := aInfo[ 09 ]
		RHO->RHO_VLRFUN += aInfo[ 10 ]
		RHO->RHO_VLREMP += aInfo[ 11 ]
		RHO->RHO_COMPPG := aInfo[ 12 ]
		RHO->RHO_OBSERV := " "
	
	RHO->( MsUnLock() )

Return

// Faz a abertura e leitura do arquivo
Static Function LeArq( cArq )

	Local cLinha  := ""
	Local cTemp   := ""
	Local nHandle := 0
	Local aDados  := {} // Conterá as linhas já separadas pelos campos
	Local aTemp   := {}
	Local aItem   := Array(15) // Campos do RHO
	                  
	nHandle := Ft_Fuse( cArq ) // Abre o arquivo
	
	If nHandle == -1 // Valida a abertura do arquivo
		Aviso( "Atenção", "Ocorreu um erro ao tentar abrir o arquivo "+ cArq +"!", { "Ok" } )
	Endif

	Ft_FGoTop() // Posiciona no início do arquivo

	While !Ft_FEof()

		cLinha := Ft_FReadLn() // Faz a leitura da linha
		aTemp  := aClone( aItem )
		FT_FSKIP() // Pula para o início da próxima linha

		// Faz o tratamento da linha
		aTemp[ 01 ] := xFilial("RHO")  // RHO_FILIAL
		aTemp[ 03 ] := dDataBase       // RHO_DTOCOR
		aTemp[ 11 ] := 0               // RHO_VLRFUN
		aTemp[ 12 ] := mv_par04        // RHO_COMPPG
		aTemp[ 13 ] := cLinha          // RHO_OBSERV (estou retornando a linha, caso eu precise, mas não irei gravar no campo que ficará em branco)
		
		cTemp := SubStr( cLinha, 124, 2 ) // 0 = Titular (no arquivo)
		aTemp[ 04 ] := Iif( Val( cTemp ) > 0, "2", "1" ) // RHO_ORIGEM = 1 - Titular / 2 - Dependente
		
		cTemp := AllTrim( SubStr( cLinha, 195, 15 ) ) // Código do Funcionário e Dependente
		aTemp[ 02 ] := StrZero( Val( Iif( aTemp[ 04 ] == "1", cTemp, SubStr( cTemp, 1, Len( cTemp ) - 2 ) ) ), 6 ) // RHO_MAT
		aTemp[ 07 ] := Iif( aTemp[ 04 ] == "1", "01", Right( cTemp, 2 ) ) // RHO_CODIGO

		cTemp := SubStr( cLinha, 221, 11 ) // Valor
		aTemp[ 10 ] := Val( cTemp ) // RHO_VLREMP
		
		aTemp[ 14 ] := SubStr( cLinha, 143, 35 ) // Nome
		aTemp[ 15 ] := SubStr( cLinha, 232, 11 ) // CPF

		aAdd( aDados, aTemp )
		
		aTemp := Nil

	End

	FT_FUse() // Fecha o arquivo
	
	aSort( aDados, , , { |x,y| x[2] < y[2] } ) // Faço a ordenação pela matrícula

Return( aDados )

// Grava as perguntas no SX1
Static Function AjustaSX1( _cPerg )

	Local _aArea := GetArea()

	//cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,cVar01,cDef01,cDefSpB1,cDefEng1,cCnt01, cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3, cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp
	PutSx1( _cPerg, "01", "Arquivo a importar ? ", " ", " ", "mv_ch1", "C", 99, 0, 0, "G", "naovazio()"                             , "DIR", "", "", "mv_par01", ""   , "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "02", "Sobrepor ?           ", " ", " ", "mv_ch2", "N", 01, 0, 2, "C", ""                                       , "   ", "", "", "mv_par02", "Sim", "", "", "", "Não", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "03", "Situacoes ?          ", " ", " ", "mv_ch3", "C", 05, 0, 0, "G", "fsituacao().And.naovazio()"             , "   ", "", "", "mv_par03", ""   , "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "04", "Competência ?        ", " ", " ", "mv_ch4", "C", 06, 0, 0, "G", "naovazio()"                             , "   ", "", "", "mv_par04", ""   , "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "05", "Valor Falta Consulta?", " ", " ", "mv_ch5", "N", 08, 2, 0, "G", "naovazio()"                             , "   ", "", "", "mv_par05", ""   , "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "06", "Verba Falta Consulta?", " ", " ", "mv_ch6", "C", 03, 0, 0, "G", "naovazio().And.EXISTCPO('SRV',mv_par06)", "SRV", "", "", "mv_par06", ""   , "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	
	RestArea( _aArea )

Return
/*
DESCRICAO DOS CAMPOS DO ARQUIVO TEXTO 
--------------------------------------

POSICAO    DESCRICAO
---------  --------------------------------------------------
001 A 006  CODIGO DA EMPRESA NO CENTRO CLINICO 
007 A 054  RAZAO SOCIAL DA EMPRESA
055 A 084  NOME DE PROPAGANDA DA EMPRESA
085 A 087  CODIGO DO PLANO DE ASSISTENCIA MEDICA
088 A 117  NOME DO PLANO DE ASSISTENCIA MEDICA
118 A 123  CODIGO DO TITULAR
124 A 125  CODIGO SEQUENCIAL DO DEPENDENTE NA FAMILIA - QUANDO FOR TITULAR, ESTE CAMPO SERA 0 (ZERO)
126 A 127  CODIGO DO PARENTESCO DO USUARIO - QUANDO FOR TITULAR, ESTE CAMPO SERA 0 (ZERO)
128 A 142  NOME DO PARENTESCO DO USUARIO
143 A 177  NOME DO USUARIO DO PLANO
178 A 178  SEXO DO USUARIO -> M - Masc. e F - Fem.
179 A 186  DATA DE NASCIMENTO FORMATO AAAAMMDD
187 A 194  DATA DE INICIO NO PLANO FORMATO AAAAMMDD
195 A 209  CODIGO DO USUARIO NA SUA EMPRESA (Matrícula)
210 A 220  VALOR COBRADO DA IMPLANTACAO DO USUARIO
221 A 231  VALOR COBRADO DO USUARIO NO MES EM REFERENCIA
232 A 242  NUMERO DO CPF DO USUARIO

RHK - Planos de saúde ativos (RHK_FILIAL+RHK_MAT+RHK_TPFORN+RHK_CODFOR)
RHL - Dependentes ativos (RHL_FILIAL+RHL_MAT+RHL_TPFORN+RHL_CODFOR+RHL_CODIGO)

01=RHO_FILIAL = xFilial
02=RHO_MAT    = MAtrícula
03=RHO_DTOCOR = Database
04=RHO_ORIGEM = "1" - Titular / "2" - Dependente
05=RHO_TPFORN = RHK_TPFORN (titular) ou RHL_TPFORN (dependente)
06=RHO_CODFOR = RHK_CODFOR (titular) ou RHL_CODFOR (dependente)
07=RHO_CODIGO = Vazio (titular) ou RHL_CODIGO (dependente)
08=RHO_TPLAN  = RHK_TPPLAN (titular) ou RHL_TPPLAN (dependente)
09=RHO_PD     = RHK->RHK_PD (titular) ou RHK->RHK_PDDAGR (dependente)
10=RHO_VLRFUN = 0
11=RHO_VLREMP = Coluna com valor do arquivo texto
12=RHO_COMPPG = Competência de pagamento via pergunta SX1
13=RHO_OBSERV = Texto de 120 caracteres
*/