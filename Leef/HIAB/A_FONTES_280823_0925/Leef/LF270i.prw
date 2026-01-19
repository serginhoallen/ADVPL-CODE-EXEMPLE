#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: ARGF180      || Autor: Luciano Corrêa        || Data: 31/08/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Importacao de Inventário                                     ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function Leef270i()

Local old_par01	:= mv_par01
Local old_par02	:= mv_par02
Local old_par03	:= mv_par03
Local old_par04	:= mv_par04
Local nOpcA		:= 0

Local cPerg		:= 'ARGF180'
Local aDados	:= {{ "Arquivo a importar:"		, "", "", "mv_ch1", "C", 40, 0, 0, "G", "fOpen_Files()"	, "mv_par01", ""					, "", "", "", "", ""				, "", "", "", "", ""		, "", "", "", "", ""		, "", "", "", "", "", "", "", "", ""	, "" }, ;
					{ "Documento:"				, "", "", "mv_ch2", "C",  9, 0, 0, "G", ""				, "mv_par02", ""					, "", "", "", "", ""				, "", "", "", "", ""		, "", "", "", "", ""		, "", "", "", "", "", "", "", "", ""	, "" }, ;
					{ "Data Inventário:"		, "", "", "mv_ch3", "D",  8, 0, 0, "G", ""				, "mv_par03", ""					, "", "", "", "", ""				, "", "", "", "", ""		, "", "", "", "", ""		, "", "", "", "", "", "", "", "", ""	, "" }, ;
					{ "Armazem:"				, "", "", "mv_ch4", "C",  2, 0, 0, "G", ""				, "mv_par04", ""					, "", "", "", "", ""				, "", "", "", "", ""		, "", "", "", "", ""		, "", "", "", "", "", "", "", "", ""	, "" }}


Private cCadastro	:= 'Importação de Inventário'
Private cArqTxt, cDoc, dData

//AjustaSx1( cPerg, aDados )




Private cCadastro	:= 'Importação de Inventário'
Private cArqTxt, cDoc, dData


//alert ("1 ---   MVPAR_11 = " + valtype(MV_PAR11) + ", MVPAR_12 = " + valtype(MV_PAR12)+ " cPERG com tam "+str(len(cperg))+ " = "+cperg)

Pergunte(cPerg,.F.)

Pergunte( cPerg, .f. )
//						'2) Descricao',;
//						'4) Contagem',;

FormBatch( cCadastro, {'Esta rotina tem por objetivo importar a Digitação do Inventário a partir ',;
						'de um arquivo CSV (texto delimitado por ";") com o seguinte layout:',;
						'1) Código do Produto',;
						'2) Armazém', ;
						'3) Quantidade na 1a. UM (sem separador de milhar)',;
						'Ex.: 123456;01;150.00' }, ;
					{{ 5, .T., {|o| Pergunte( cPerg, .t. ) }}, ;
					{ 1, .T., {|o| nOpcA:=1, o:oWnd:End() }}, ;
					{ 2, .T., {|o| o:oWnd:End() }}} )

    If ( nOpcA == 1 )
	
	cArqTxt		:= mv_par01
	cDoc		:= mv_par02
	cArm     	:= mv_par04
	dData		:= mv_par03
	
        If !File( cArqTxt )
		
		MsgStop( 'O arquivo a ser importado nao foi localizado!', cCadastro )
		Return
        EndIf
	
        If Empty( cDoc ) .or. Empty( dData )
		
		MsgStop( 'Informe o documento e a data do inventário!', cCadastro )
		Return
        EndIf
	
	Processa( {|| AF180Imp() }, cCadastro, 'Importando Digitação do Inventário...' )
	
    EndIf

mv_par01	:= old_par01
mv_par02	:= old_par02
mv_par03	:= old_par03
mv_par04	:= old_par04

Return

/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: AF180Imp     || Autor: Luciano Corrêa        || Data: 31/08/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Processa Importação do Inventário                            ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
Static Function AF180Imp()

Local cCod
Local nTamCod	:= TamSX3( 'B7_COD' )[ 1 ]

Local nHdl
Local cLine, aLine
Local lImp

Local aRotAuto	:= {}
Local nRegImp	:= 0
Local nErros	:= 0

Private aLog		:= {}
Private lMsHelpAuto	:= .t.
Private lMsErroAuto := .f.

//           012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
//           0         1         2         3         4         5         6         7         8         9         0         1         2         3
//           999999999999999    XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxx    XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxxxxxxxXXXXXXX
aAdd( aLog, 'Produto            Descrição                                   Ocorrencia                                                           ' )
aAdd( aLog, Replicate( '*', 132 ) )

// Abre o arquivo
nHdl	:= FT_fUse( cArqTxt )

    If nHdl == -1
	
        If !IsBlind()
		
		MsgStop( 'O arquivo de nome ' + AllTrim( cArqTxt ) + ' não pode ser aberto! Verifique os parâmetros.', cCadastro )
        EndIf
	
	Return
    EndIf

// Posiciona na primeria linha
FT_fGoTop()

ProcRegua( FT_fLastRec() )	// Retorna o número de linhas do arquivo

    While !FT_fEOF()
	
	IncProc()
	
	cLine  := FT_fReadLn() // Retorna a linha corrente
	
	// carrega linha do arquivo em um array
	aLine	:= ListAsArray( cLine, ';' )
	
        If Len( aLine ) < 2
		
		Exit
        EndIf
	cQtd:= aLine[ 2 ]
        if len(aLine)>=3
	 	cArm     	:= aLine[ 2 ]
		cQtd        := aLine[ 3 ]
        endif

	cCod		:= PadR( aLine[ 1 ], nTamCod )
	lImp		:= .t.
	
	SB1->( dbSetOrder( 1 ) )
	
        If lImp .and. SB1->( !dbSeek( xFilial( 'SB1' ) + cCod, .f. ) )
		
		aAdd( aLog, cCod + Space( 4 ) + Space(40) + Space( 4 ) + 'PRODUTO NÃO CADASTRADO' )
		nErros	++
		lImp	:= .f.
        EndIf
	SB9->( dbSetOrder( 1 ) )
	
        If lImp .and. SB9->( !dbSeek( xFilial( 'SB9' ) + cCod + cArm, .f. ) )
		
		aAdd( aLog, cCod + space(4) + Space(40) + Space( 4 ) + 'PRODUTO+ARMAZEM( '+cArm+' ) NAO INICIALIZADO (B9)' )
		nErros	++
		lImp	:= .f.
        EndIf
	
        If lImp
		
		aRotAuto	:= {}
		/*
		if zConta(cQtd,'.') > 1  .and. ","$cQtd
			cQtd:= StrTran( cQtd , '.', '' ) 
		endif	
		if zConta(cQtd,'.') = 1  .and. !(","$cQtd)
			cQtd:= StrTran( cQtd , '.', '' ) 
		endif
		if  ","$cQtd .and. !'.'$cQtd
	    	nValor:=Val( StrTran( cQtd , ',', '.' ) ) 
		elseif !","$cQtd  .and. !'.'$cQtd
	    	nValor:=(Val(cQtd) / 100)
		elseif ","$cQtd  .and. '.'$cQtd
			cQtd:= StrTran( cQtd , '.', '' ) 
	    	nValor:=Val( StrTran( cQtd , ',', '.' ) )
		endif
		*/
		//cQtd:= StrTran( cQtd , '.', '' ) 
	   	nValor:=Val( StrTran( cQtd , ',', '.' ) )
 		aAdd( aRotAuto, { 'B7_DOC'		, cDoc											, Nil } )
		aAdd( aRotAuto, { 'B7_DATA'		, dData											, Nil } )
		aAdd( aRotAuto, { 'B7_COD'		, cCod											, Nil } )
		aAdd( aRotAuto, { 'B7_LOCAL'	, cArm									        , Nil } )
		aAdd( aRotAuto, { 'B7_QUANT'	, nValor							 		    , Nil } )
        //	If Len( aLine ) > 3
    	//		aAdd( aRotAuto, { 'B7_CONTAGE'	, strzero(val(aLine[ 4 ]),3)								, Nil } )
	    //	EndIf

		
		lMsErroAuto := .f.
		
		MsExecAuto( { |x,y| MatA270( x, y ) }, aRotAuto, .f., 3 )
		
            If lMsErroAuto
			
			cFile	:= 'log_inventario_' + DtoS( Date() ) + '_' + StrTran( Time(), ':' ) + 'h_' + AllTrim( cCod ) + AllTrim( cArm ) + '.txt'
			
			MostraErro( '\spool\', cFile )
			
			aAdd( aLog, cCod + Space( 4 ) + PadR( SB1->B1_DESC, 40 ) + Space( 4 ) + 'ERRO NA ROTINA AUTOMÁTICA - LOG DISPONÍVEL EM ' + '\spool\' + cFile )
			nErros ++
            Else
			nRegImp ++
            EndIf
		
        EndIf
	
	// Pula para próxima linha
	FT_fSkip()
	
    End

// Fecha o Arquivo
FT_fUse()

// renomeia o arquivo
fRename( cArqTxt, SubStr( cArqTxt, 1, At( '.', cArqTxt) ) + 'ok' )

aAdd( aLog, '' )
aAdd( aLog, 'Registros Importados: ' + Transform( nRegImp, '@E 999,999,999' ) )
aAdd( aLog, 'Erros Detectados....: ' + Transform( nErros, '@E 999,999,999' ) )

AF180Print()

Return

/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: AF180Print   || Autor: Luciano Corrêa        || Data: 31/08/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Imprime log de Importacao                                    ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
Static Function AF180Print()


Private cString		:= 'SX3'
Private cTitulo		:= cCadastro + ' - Log de Importação'
Private cDesc1		:= OemToAnsi( 'Este programa vai imprimir as ocorrências da importação.' )
Private cDesc2		:= OemToAnsi( '' )
Private cDesc3		:= OemToAnsi( '' )
Private cCabec1		:= ''
Private cCabec2		:= ''
Private aReturn		:= { 'Zebrado', 1,'Administracao', 1, 2, 1, '',1 }
Private cNomeProg	:= FunName()
Private cTamanho	:= 'G'
Private nLastKey	:= 0
Private m_pag		:= 1
Private wnrel		:= SetPrint( cString, cNomeProg,, cTitulo, cDesc1, cDesc2, cDesc3, .f., '', .t., cTamanho,, .f. )

    If nLastKey == 27
	Set Filter to
	Return
    EndIf

SetDefault( aReturn, cString )

    If nLastKey == 27
	Set Filter to
	Return
    EndIf

RptStatus({|| AF180RPrint() } )

Return


********************************************************************************
Static Function AF180RPrint()


Local nTamLog	:= Len( aLog )
Local nPos

SetRegua( nTamLog )

    For nPos := 1 to Len( aLog )
	
	IncRegua()
	
        If pRow() > 58 .or. m_pag == 1
		
		Cabec( cTitulo, cCabec1, cCabec2, cNomeProg, cTamanho )
        EndIf
	
	@ pRow()+1,000 pSay aLog[ nPos ]
	
    Next nPos

Roda( 0, '', 'M' )

    If aReturn[5] == 1
	
	Set Printer to
	Commit
	OurSpool( wnrel )
    EndIf

Ms_Flush()

Return


*****************************************************************************
Static Function fOpen_Files()


Local lAchou		:= .f.
Local cTipo			:= 'Arquivos Texto (*.CSV)  |*.CSV | '
Local cNewPathArq	:= cGetFile( cTipo , 'Selecione o arquivo *.CSV' )

    If Empty( cNewPathArq )
	
	Return
    EndIf

&( ReadVar() )	:= cNewPathArq

Return( .t. )


********************************************************************************
Static Function ListAsArray( cList, cDelimiter, nTamArr )

Local nPos            // Position of _cDelimiter in _cList
Local aList:={}

// Loop while there are more items to extract
    While ( nPos := AT( cDelimiter, cList ) ) <> 0
	
	// Add the item to _aList and remove it from _cList
	aAdd( aList, SubStr( cList, 1, nPos - 1 ) )
	cList := SubStr( cList, nPos + 1 )
    End
aAdd( aList, cList )                         // Add final element

Return( aList )
/*
User Function zConta(cPalavra, cCaracter, lMaiusculo)
    Local aArea       := GetArea()
    Local nTotal      := 0
    Local nAtual      := 0

    Default cPalavra   :=""
    Default cCaracter  := ""
    default lMaiusculo := .T. 
    //Se transforma tudo em maiusculo
    If lMaiusculo
        cPalavra  := Upper(cPalavra)
        cCaracter := Upper(cCaracter)
    EndIf
     
    //Percorre todas as letras da palavra
    For nAtual := 1 To Len(cPalavra)
        //Se a posição atual for igual ao caracter procurado, incrementa o valor
        If SubStr(cPalavra, nAtual, 1) == cCaracter
            nTotal++
        EndIf
    Next
     
    RestArea(aArea)
Return nTotal
*/
