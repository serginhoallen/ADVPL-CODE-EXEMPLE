#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

/*
Jean Rehermann - 10/04/2008
IPS063 - Funcao para importacao dos acumulados.
Esta primeira parte e apenas a interface (formbatch)
*/

User Function IPS063()

	Local _cCadastro := OemToAnsi("Importaçao de Acumulados Mensais da Folha")
	Local _aSays :={}, _aButtons:={}
	Local _nOpca := 0
	Private _cVrbNot  := ""	 // Verbas que não foram encontradas, cria TXT para conferencia
	
	PutSx1(	PADR("IPS063",10),"01","Arquivo de acumulados ?","","","mv_ch1","C",99,0,0,"G","",;
			"DIR","","","mv_par01","","","","","","","","","","","","","","","","",;
			{"Selecione o arquivo com os dados dos ","acumulados da folha."},{ },{ })

	PutSx1(	PADR("IPS063",10),"02","Arquivo de calculos ?","","","mv_ch2","C",99,0,0,"G","",;
			"DIR","","","mv_par02","","","","","","","","","","","","","","","","",;
			{"Selecione o arquivo com os dados dos ","calculos (periodos, datas)."},{ },{ })

	PutSx1(	PADR("IPS063",10),"03","Arquivo de verbas ?","","","mv_ch3","C",99,0,0,"G","",;
			"DIR","","","mv_par03","","","","","","","","","","","","","","","","",;
			{"Selecione o arquivo com o de/para das"," verbas."},{ },{ })

	Pergunte(PADR("IPS063",10), .F. )
	
	AADD( _aSays, OemToAnsi( "  O objetivo deste programa e o de efetuar a importacao de dados do" ) )
	AADD( _aSays, OemToAnsi( "arquivo de lancamentos acumulados da folha do sistema antigo para a" ) )
	AADD( _aSays, OemToAnsi( "base de dados do Protheus." ) )
	
	AADD( _aButtons, { 5, .T., { || Pergunte("IPS063",.T. ) } } )
	AADD( _aButtons, { 1, .T., { || _nOpca := 1, FechaBatch() } } )
	AADD( _aButtons, { 2, .T., { || FechaBatch() }} )
	
	FormBatch( _cCadastro, _aSays, _aButtons )
	
	If( _nOpca == 1 )
   		Processa( { || IPS063b() } )
	EndIf
	
Return( .T. )


/*
Jean Rehermann - 10/04/2008
IPS063b - Inicio do processo de importacao, regua de processamento
*/

Static Function IPS063b()

	Local _cPds, _cMat, _cPer, _nAux
	Local _cIndTemp1, _cIndTemp2, _nRegs
	Local _lFiles  := .F.
	Local _aVerbas := {}
	Local _cVrbNot := ""
	Local _cEOL    := "CHR(13)+CHR(10)"
    _cEOL := Trim( _cEOL )
    _cEOL := &_cEOL

	
	If( !File( mv_par01 ) )
		MsgAlert("Arquivo "+ Alltrim( mv_par01 ) +" nao encontrado!", "Atencao!")
	ElseIf( !File( mv_par02 ) )
		MsgAlert("Arquivo "+ Alltrim( mv_par02 ) +" nao encontrado!", "Atencao!")
	ElseIf( !File( mv_par03 ) )
		MsgAlert("Arquivo "+ Alltrim( mv_par03 ) +" nao encontrado!", "Atencao!")
	Else
		_lFiles := .T.
	EndIf

	If( _lFiles )
		If( Select("TRBPS1") <> 0 )
			TRBPS1->( dbCloseArea() )
		EndIf
		
		If( Select("TRBPS2") <> 0 )
			TRBPS2->( dbCloseArea() )
		EndIf

		dbUseArea( .T.,"DBFCDXADS", mv_par01,"TRBPS1",.T.,.F.)
		_cIndTemp1 := CriaTrab( Nil, .F. )
		IndRegua( "TRBPS1", _cIndTemp1, "STR(CODCAL, 3, 0)",,,"Indexando acumulados, aguarde..." )
		TRBPS1->( DbGoTop() )
		
		dbUseArea( .T.,"DBFCDXADS", mv_par02,"TRBPS2",.T.,.F.)
		_cIndTemp2 := CriaTrab( Nil, .F. )
		IndRegua( "TRBPS2", _cIndTemp2, "STR(CODCAL, 3, 0)",,,"Indexando sequencia de calculo, aguarde..." )
		_nRegs := TRBPS2->( RecCount() )
		TRBPS2->( DbGoTop() )

		_aVerbas := GeraVerba()

		ProcRegua( _nRegs )
		
		While !TRBPS2->( EoF() )
			
			_cPer := SubStr( DtoS( TRBPS2->PERREF ), 1, 4 ) + SubStr( DtoS( TRBPS2->PERREF ), 5, 2 )

			dbSelectArea("TRBPS1")
			If( dbSeek( STR( TRBPS2->CODCAL, 3, 0 ) ) )
			
				While !TRBPS1->( EoF() ) .AND. TRBPS1->CODCAL == TRBPS2->CODCAL
					
					_cMat := StrZero( TRBPS1->NUMCAD, 6 )
					_nAux := aScan( _aVerbas, { |x| AllTrim( x[1] ) == StrZero( TRBPS1->CODEVE, 3 ) } ) // Procura a verba
					_cPds := Iif( _nAux > 0, _aVerbas[ _nAux, 2 ], Space(3) ) // Traz o conteudo relacionado
					
					If( Empty( _cPds ) )
						_cVrbNot += StrZero( TRBPS1->CODEVE, 3 ) + _cEOL
					EndIf
					
					dbSelectArea("SRD")
					dbSetOrder(1)
					If( !dbSeek( xFilial("SRD") + _cMat + _cPer + _cPds  ) .AND. !Empty( _cPds ) )
	
						RecLock( "SRD", .T. )
						SRD->RD_FILIAL := xFilial("SRD")
						SRD->RD_DATPGT := TRBPS2->DATPAG
						SRD->RD_DATARQ := _cPer
						SRD->RD_STATUS := "A"
						SRD->RD_TIPO2  := "I"
						SRD->RD_MES    := SubStr( DtoS( TRBPS2->DATPAG ), 5, 2 )
						SRD->RD_TIPO1  := Posicione( "SRV", 1, xFilial("SRV") + _cPds, "RV_TIPO" )
						SRD->RD_INSS   := Posicione( "SRV", 1, xFilial("SRV") + _cPds, "RV_INSS" )
						SRD->RD_IR     := Posicione( "SRV", 1, xFilial("SRV") + _cPds, "RV_IR" )
						SRD->RD_FGTS   := Posicione( "SRV", 1, xFilial("SRV") + _cPds, "RV_FGTS" )
						SRD->RD_MAT    := _cMat
						SRD->RD_PD     := _cPds
						SRD->RD_HORAS  := TRBPS1->REFEVE
						SRD->RD_VALOR  := TRBPS1->VALEVE
						MsUnLock()
						
					EndIf
					
					TRBPS1->( dbSkip() )
				End
			
			EndIf
			
			Incproc("Processando periodo "+ DTOC( TRBPS2->PERREF ) )
			TRBPS2->( dbSkip() )
			
		End
		
		If( !Empty( _cVrbNot ) )
			MemoWrite( "0_SemVrb.TXT", _cVrbNot )
		EndIf

		TRBPS1->( dbCloseArea() )
		TRBPS2->( dbCloseArea() )

	EndIf

Return( _lFiles )


/*
	Função GERAVERBA
	Carregas as verbas do sistema antigo e substitui pelas verbas do Protheus
*/

Static Function GeraVerba()

	Local _aVerbas := {}
	Local _nHdlv := AbreArq( mv_par03 ) 	// Abre o arquivo texto 'de / para' das verbas.
	Local _cBuffer  := _cStrLido  := ""     // Texto extraído / Texto final.
	Local _nBtLidos := _nRetorna := 0       // Contador / Valor para retorno de cursor.
	Local _nTamLin  := 8 					// Tamanho para efetuar a leitura.
	Local _cEOL     := "CHR(13)+CHR(10)"    // Variável para armazenar a quebra de linha.
	
	If _nHdlv == -1 // Não foi fpossível abrir o arquivo.
		MsgAlert("O arquivo "+ AllTrim( mv_par03 ) +" nao pode ser aberto.","Atencao!")
	Else
		_nTamFile := fSeek( _nHdlv, 0, FS_END )   // Recupero a última posição do arquivo.
		fSeek( _nHdlv, 0, 0 )                     // Retorno o ponteiro para o início do arquivo.
	
	    _cEOL := Trim( _cEOL )                    // Preparo a quebra de linha.
	    _cEOL := &_cEOL
	
		While( _nBtLidos < _nTamFile )            // Enquanto a qtd. de caract. lidos for menor que o total de caract.
	
			_cBuffer := Space( _nTamLin )         // Estancio a string com o tamanho da leitura.
			fRead( _nHdlv, @_cBuffer, _nTamLin )  // Faço a leitura no arquivo.
	
			_nQuebra  := At( _cEOL, _cBuffer )               // Recupero a posição da primeira quebra de linha.
			_nRetorna := ( _nQuebra - Len( _cBuffer ) ) + 1  // Recupero o numero de caracteres que o cursor deve voltar.
			_cStrLido := SubStr( _cBuffer, 1, _nQuebra - 1 ) // Extraio do conteúdo lido, todo o texto até a quebra.
	 		
			aAdd( _aVerbas, { Left( _cStrLido, 3 ), Right( _cStrLido, 3 ) } ) // Coloco a linha lida no array.
			
			FSEEK( _nHdlv, _nRetorna, FS_RELATIVE )           // Retorno o cursor.
			_nBtLidos += ( Len( _cStrLido ) + 2 )            // Acumulo o contador.
	
		EndDo
		fClose( _nHdlv ) // Fecha o arquivo texto.
	EndIf

Return( _aVerbas )


/*
	Função ABREARQ - Abre o arquivo texto informado no parâmetro.
*/
Static Function AbreArq( _carquivo )
Return( _nHdl := fOpen( AllTrim( _carquivo ), 1 ) )
