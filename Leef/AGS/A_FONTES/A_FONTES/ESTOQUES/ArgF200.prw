#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³ArgF200   ºAutor  ³Microsiga           º Data ³  02/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Rotina para leitura TXT contendo desmontagem produto        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ArgF200()

Local aPerg 	:= {}

Private cPerg   := Padr("ArgF200",10)

//..  Grupo    Ordem    Perguntas            	Variavel  	Tipo 	Tam Dec  Variavel   GSC  F3  	   Def01 			Def02 			Def03			Def04		   Def05	 Valid 	Picture
aAdd( aPerg , { "01", "Arquivo ?"	  , "mv_ch1",	"C",	80, 0,	"MV_PAR01"	,"G",""	,""				,""				,""				,""				,""		,""		,""} )
aAdd( aPerg , { "02", "Para Armazem?" , "mv_ch2",	"C",	2 , 0,	"MV_PAR02"	,"G",""	,""				,""				,""				,""				,""		,""		,""} )

dbSelectArea("SX1")
dbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !dbSeek(cPerg + aPerg[nn,01] )
		
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
		X1_Picture With aPerg[nn,16]
		MsUnlock()
	End
Next nn

Pergunte( cPerg, .t. )

OkExec()

Return()


*****************************************************************************
*****************************************************************************
*****************************************************************************
Static Function OkExec()
Processa({|| RunCont() },"Processando")
Return


*****************************************************************************
*****************************************************************************
*****************************************************************************
Static Function RunCont()

Local aArea     := GetArea()
Local aAreaSB1  := SB1->(GetArea())
Local aAreaSD3  := SD3->(GetArea())

Local cCadastro := OemToAnsi( 'Importacao Desmontagem Produto' )
Local nPosProd	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_COD"})
Local nPosLocal	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_LOCAL"})
Local nPosQuant	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_QUANT"})
Local nPosRatei	:= AScan(aHeader,{|x| AllTrim(x[2]) == "D3_RATEIO"})
Local cLinha

If !File( mv_par01 )
	MsgStop( 'O arquivo de nome ' + AllTrim( mv_par01 ) + ' a ser importado nao foi localizado!', cCadastro )
	Return
Endif

nHdl := fOpen( mv_par01, 0 )		// abre o arquivo

If nHdl == -1
	MsgStop( 'O arquivo de nome ' + AllTrim( mv_par01 ) + ' nao pode ser aberto! Verifique os parametros.', cCadastro )
	Return
EndIf

nTamBloco 	:= 3								// numero de delimitadores + caracteres de fim de linha...
cBuffer  	:= Space( nTamBloco )				// define o tamanho do buffer (cada bloco)

nTamFile 	:= fSeek( nHdl, 0, 2 )				// verifica o numero de bytes do arquivo
fSeek( nHdl, 0, 0 )								// retorna ao início do arquivo

ProcRegua( nTamFile / nTamBloco )			// calcula o numero de blocos

nBytesProc := 0

// le a primeira linha do arquivo
LeLinha( nHdl, @cLinha, @cBuffer )

// carrega linha do arquivo em um array
aLinha := ListAsArray( StrTran(cLinha,'"',''), ';' )

//005021;1.00;20.00;
//005022;2.00;20.00;
//005066;3.00;30.00;
//005067;4.00;30.00;

nRatTotal := 0
aCols     := {}
nMaiorRat := 0
nPosMaior := 0

While !Empty( cLinha )
	
	cProd   := PadR( aLinha[ 1 ], Len( SB1->B1_COD ) ) //Alltrim(aLinha[ 1 ])
	nQuant  := Val( StrTran( aLinha[ 2 ], ',', '.' ) )
	cRateio := StrTran( aLinha[ 3 ], '%', '' )
	nRateio := Val( StrTran( cRateio, ',', '.' ) )
	
	dbSelectArea('SB1')
	dbSetOrder(1)
	If !dbSeek(xFilial('SB1')+cProd,.f.)
		Alert('Código do Produto não encontrado: ' + cProd)
		
		// le a proxima linha do arquivo
		LeLinha( nHdl, @cLinha, @cBuffer )
		// carrega linha do arquivo em um array
		aLinha := ListAsArray( StrTran(cLinha,'"',''), ';' )
		Loop
		
	EndIf
	
	If nRateio <= 0
		nRateio := 0.01
		
		//Alert('Deve ser informado rateio para o produto: ' + cProd)
		
		// le a proxima linha do arquivo
		//LeLinha( nHdl, @cLinha, @cBuffer )
		// carrega linha do arquivo em um array
		//aLinha := ListAsArray( StrTran(cLinha,'"',''), ';' )
		//Loop
		
	EndIf

	If nQuant <= 0
		Alert('Deve ser informado quantidade para o produto: ' + cProd)
		
		// le a proxima linha do arquivo
		LeLinha( nHdl, @cLinha, @cBuffer )
		// carrega linha do arquivo em um array
		aLinha := ListAsArray( StrTran(cLinha,'"',''), ';' )
		Loop
		
	EndIf

	// Se a primeira linha esta em branco remove a mesma do acols
	//If Empty(aCols[1,nPosCod])
	//	ADEL(aCols,1)
	//	ASIZE(aCols,Len(aCols)-1)
	//EndIf
	
	
	// Adiciona item no acols
	AADD(aCols,Array(Len(aHeader)+1))
    
    n:= Len(aCols)
    
	// Preenche conteúdo do acols...
	For nx := 1 to Len( aHeader )
		
		If !( Alltrim( aHeader[ nx, 2 ] ) $ 'D3_ALI_WT/D3_REC_WT' )
			
			aCols[ Len( aCols ) ][ nx ]	:= CriaVar( Alltrim( aHeader[ nx, 2 ] ), .f. )
		EndIf
		
	Next nx


	// Preenche conteudo do acols
	/*
	For nx:=1 to Len(aHeader)
		cCampo:=Alltrim(aHeader[nx,2])
		If IsHeadRec(cCampo)
			aCols[Len(aCols)][nx] := 0
		ElseIf IsHeadAlias(cCampo)
			aCols[Len(aCols)][nx] := "SD3"
		Else
			aCols[Len(aCols)][nx] := CriaVar(cCampo,.F.)
		EndIf
	Next nx
	*/
	
	aCOLS[Len(aCols)][Len(aHeader)+1] := .F.
    
	// Preenche campos especificos
	GDFieldPut("D3_COD",cProd,Len(aCols))
	//GDFieldPut("D3_LOCAL",SB1->B1_LOCPAD,Len(aCols))
	GDFieldPut("D3_LOCAL",MV_PAR02,Len(aCols))
	//GDFieldPut("D3_DESCRI",SB1->B1_DESC,Len(aCols))
	//GDFieldPut("D3_UM",SB1->B1_UM,Len(aCols))
	//GDFieldPut("D3_SEGUM",SB1->B1_SEGUM,Len(aCols))
	GDFieldPut("D3_QUANT",nQuant,Len(aCols))
	GDFieldPut("D3_RATEIO",nRateio,Len(aCols))
	
	If nRateio > nMaiorRat
		nPosMaior := Len(aCols)
		nMaiorRat := nRateio
	EndIf
	
	
	// Executa gatilhos e validacoes
	/*
	If ExistTrigger("D3_COD")
		RunTrigger(2,Len(aCols),,"D3_COD")
	EndIf
	If ExistTrigger("D3_QUANT")
		RunTrigger(2,Len(aCols),,"D3_QUANT")
	EndIf
	If ExistTrigger("D3_LOCAL")
		RunTrigger(2,Len(aCols),,"D3_LOCAL")
	EndIf
    */
    nRatTotal += nRateio
    
	// le a primeira linha do arquivo
	LeLinha( nHdl, @cLinha, @cBuffer )
	// carrega linha do arquivo em um array
	aLinha := ListAsArray( StrTran(cLinha,'"',''), ';' )

End

If nRatTotal < 100
	Alert('O total de rateio é menor que 100% O sistema irá lançar a diferença ao confirmar a rotina')
EndIf
nDif := 0
If nRatTotal > 100
   nDif := nRatTotal - 100
   aCols[nPosMaior][nPosRatei] := aCols[nPosMaior][nPosRatei] - nDif
EndIf

FClose(nHdl)

RestArea(aAreaSD3)
RestArea(aAreaSB1)
RestArea(aArea)
Return()




*****************************************************************************
*****************************************************************************
*****************************************************************************
Static Function LeLinha( nHdl, cLinha, cBuffer)

Local nPosCR := 0, nBtLidos := 1, nMove, nQtdInc, nJ

cLinha := ""

// le os blocos ate encontrar o fim de linha (CR)
While nPosCR == 0 .and. nBtLidos > 0
	
	nBtLidos := fRead( nHdl, @cBuffer, nTamBloco )
	nPosCR   := AT( Chr( 13 ), cBuffer )
	If nPosCR > 0
		cLinha += Substr( cBuffer, 1, nPosCR - 1 )
	Else
		cLinha += cBuffer
	EndIf
End

// posiciona no inicio da proxima linha
If nPosCR > 0
	
	nMove := ( Len( cBuffer ) - nPosCR - 1 ) * -1
	fSeek( nHdl, nMove, 1 )
EndIf

// Incremento a regua conforme quantidade de bytes lidos
nBytesProc += Len( cLinha ) + 2
nQtdInc := Int( nBytesProc / nTamBloco )

If nQtdInc > 0
	
	For nJ := 1 To nQtdInc
		IncProc()
	Next
	nBytesProc := nBytesProc % nTamBloco
Endif

Return nBtLidos > 0

*****************************************************************************
*****************************************************************************
*****************************************************************************
Static Function ListAsArray( cList, cDelimiter, nTamArr )

Local nPos            // Position of _cDelimiter in _cList
Local aList:={}
While ( nPos := AT( cDelimiter, cList ) ) <> 0
	
	aAdd( aList, SubStr( cList, 1, nPos - 1 ) )
	cList := SubStr( cList, nPos + 1 )
End
aAdd( aList, cList )                         // Add final element

Return aList


