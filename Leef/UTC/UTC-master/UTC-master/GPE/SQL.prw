#INCLUDE "Protheus.ch"
#INCLUDE "rwmake.CH"

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//	Programa: 	SQL
//	Autor	: 	Alexandre Dalpiaz
//	Data	: 	17/12/2015
//	Função	: 	Executa SQL
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function SQL()
///////////////////
Local _aArea := GetArea()
aSIZE := MsAdvSize()
_cSQL := space(200)
_cQuery := ''


//WAITRUN("net share PROTHEUS_DATA=\PLI /GRANT:PROX,FULL")

@ aSIZE[7],0 TO aSIZE[6],aSIZE[5] Dialog _oDLG1 Title "SQL"
@ 005,005 Say 'Caminho/Arquivo SQL'
@ 005,080 MsGet _oSQL Var _cSQL 	Size 200,10 Pixel Of _oDLG1
TButton():New(005,300,"Abrir" ,_oDLG1,{|| Processa({|| AbreHTML() })},40,14,,,,.T.)
@ 020,005 Get _oHTM1 	Var _cQuery MEMO Size 390,350 Pixel Of _oDLG1

TButton():New(005,400,"Tabela"  		 ,_oDLG1,{|| Processa({|| SQL1() },"Gerando Tabela...") },40,14,,,,.T.)
TButton():New(040,400,"Executar"  		 ,_oDLG1,{|| Processa({|| SQL2() },"Executando Query...") },40,14,,,,.T.)
TButton():New(075,400,"Sair"  			 ,_oDLG1,{|| _oDLG1:End() },40,14,,,,.T.)

Activate Dialog _oDLG1 Centered
RestArea(_aArea)

Return()

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function SQL2()
///////////////////////
Local _lRet := .t.
Local _nRet := TcSqlExec(_cQuery)

If _nRet == 0
	If !IsInCallStack('SQL1')
		MsgBox('Comando executado com êxito','Processado','INFO')
	EndIf
Else
	MsgBox(TcSqlError(),'Atenção','Alert')
	_lRet := .f.
EndIf

Return(_lRet)

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function SQL1()
///////////////////////
Local _nI
_xQuery := _cQuery
_nPosic := at('ORDER BY',upper(_xQuery))
If _nPosic > 0
	_cQuery := left(_cQuery,_nPosic-1)
EndIf
If !SQL2()
    Return()
EndIf
_cQuery := _xQuery

_xQuery := "SELECT COUNT(*) QUANT"
_xQuery += CRLF + "FROM (" + _cQuery + ") A"

dbUseArea( .T., "TOPCONN", TCGenQry(,,_xQuery), "SQL1", .F., .T. )       
_nQuant := SQL1->QUANT
DbCloseArea()

dbUseArea( .T., "TOPCONN", TCGenQry(,,_cQuery), "SQL1", .F., .T. )
_cTab := CriaTrab(,.f.)
Copy to &_cTab
DbCloseArea()
dbUseArea(.T.,__LocalDriver,_cTab,"SQL1")
_aButtons   := {}
_aCampos := DbStruct()
_aCpoBrowse := {}
DbSelectArea('SX3')
DbSetOrder(1)
For _nI := 1 to len(_aCampos)
	If DbSeek(_aCampos[_nI,1])
		aAdd(_aCpoBrowse,{SX3->X3_CAMPO  ,,SX3->X3_TITULO}) //, alltrim(SX3->X3_PICTURE)})
	Else
		aAdd(_aCpoBrowse,{_aCampos[_nI,1]  ,,_aCampos[_nI,1]})
	EndIf
Next
//aAdd(_aCpoBrowse,{''  ,,''})
DbSelectArea('SQL1')
aAdd( _aButtons, { 'Excel', { || SQLExcel() }, "Gera Excel", "Gera Excel" } )

DbSelectArea("SQL1")
DbGoTop()

DEFINE MSDIALOG oDLG FROM aSIZE[7],0 TO aSIZE[6],aSIZE[5] TITLE 'Resultado' PIXEL STYLE DS_MODALFRAME OF oMAINWND
@ 050,050 SAY 'Registros processados: '
@ 050,200 get _nQuant picture '@E 999,999,999' when .f.
oMark := MsSelect():NEW("SQL1"," ","",_aCpoBrowse,.F.,,{100,oDLG:nLEFT,oDLG:nBOTTOM,oDLG:nRIGHT})
oMark:oBrowse:lhasMark := .T.
oMark:oBrowse:lCanAllmark := .T.
oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oDLG:lEscClose := .F.

ACTIVATE MSDIALOG oDLG ON INIT EnchoiceBar(oDLG,{|| nOPCA := 1,oDlg:END()},{|| nOPCA := 2,oDLG:END()},,_aButtons)

DbCloseArea()
Return()

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function AbreHTML()
//////////////////////////
_cBuffer := ''
If !emtpy(_cSQL) .and. File(_cSQL)
	_nHandle := FT_FUSE(_cSQL)
	// Posiciona no início do arquivo
	FT_FGOTOP()
	Do While !FT_FEOF()
		
		_cBuffer += FT_FReadLn() + CRLF
		FT_FSKIP()
		
	EndDo
	
	FT_FUSE()
	FClose(_nHandle)
	
	_cQuery := _cBuffer
	_oQuery:Refresh()
Else
	MsgBox('Arquivo não localizado','ATENÇÃO!!!','ALERT')
EndIf
_oQuery:Refresh()

Return                                     
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function SQLExcel()
//////////////////////////
Local _nI
Local _aPed := {{}}

For _nI := 1 to len(_aCpoBrowse)
	aAdd(_aPed[1],_aCpoBrowse[_nI,3])
Next
                       
DbGoTop()
Do While !eof()                      
	_xPed := {}
	For _nI := 1 to fCount()
		aAdd(_xPed,FieldGet(_nI))
	Next

	aAdd(_aPed,aClone(_xPed))

	DbSkip()
EndDo

DlgToExcel({ {"ARRAY",'Consulta Excel',{},_aPed} })

Return                                     
                                                     
                                           
User Function DelFile()
Local _nI
_cCaminho := ''    

_carquivos := ''

_aDir := Directory(_cCaminho + _carquivos)

For _nI := 1 to len(_aDir)
    a := fErase(_cCaminho + _aDir[_nI,1])
Next

Return()