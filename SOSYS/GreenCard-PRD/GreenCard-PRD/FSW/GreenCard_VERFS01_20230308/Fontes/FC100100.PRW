#Include "Totvs.ch"

#Define  __CAMPO    1
#Define  __CONTEUDO 2

/*/{Protheus.doc} FC100100

Relatório de Log de processamento

@author Reinaldo Dias
@since 11/09/2019 
@version 1.0
/*/
User Function FC100100(cFuncao)
Local oReport

oReport := ReportDef(cFuncao)
oReport:PrintDialog()

Return


/*/{Protheus.doc} ReportDef
Função para montar o layout do relatório.
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param cFuncao
/*/
Static Function ReportDef(cFuncao)
Local oReport
Local oSection
Local aOrdem  := {}
Local cTitulo := "Impressão de Log de Validação da Importação"
Local cDescri := "Este relatório tem a finalidade de imprimir o log da validação da importação dos dados."
Local cReport := "FC100100"

oReport := TReport():New( cReport, cTitulo, /*cPerg*/, { |oReport| Imprime(oReport,cFuncao) }, cDescri )
 
oReport:SetLandscape()       // Define a orientacao de pagina do relatorio como paisagem.
oReport:DisableOrientation() // Desabilita a seleção da orientação (Retrato/Paisagem)
oReport:HideParamPage()      // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)  // Define se os totalizadores serão impressos em linha ou coluna
oReport:SetLineHeight(30)    // Define a altura da linha.
oReport:nFontBody := 09      // Define o tamanho da fonte.
oReport:lBold := .F.

                      //New(oParent,cTitle      ,uTable   ,aOrder,lLoadCells,lLoadOrder,uTotalText,lTotalInLine,lHeaderPage,lHeaderBreak,lPageBreak,lLineBreak,nLeftMargin,lLineStyle,nColSpace,lAutoSize,cCharSeparator,nLinesBefore,nCols,nClrBack,nClrFore,nPercentage)
oSection := TRSection():New(oReport,"Campos SXU",{ "SXU" },aOrdem)
oSection:SetLeftMargin(2)

       //New(oParent ,cName    ,cAlias,cTitle,cPicture       ,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection,"XU_DATE","SXU" ,"Data","@E 99/99/9999",15   ,      ,      ,      ,.F.)
TRCell():New(oSection,"XU_TIME","SXU" ,"Hora","@E 99:99:99"  ,15   ,      ,      ,      ,.F.)
TRCell():New(oSection,"XU_LOG" ,"SXU" ,"Log" ,"@!"           ,250  ,      ,      ,      ,.T.)

Return( oReport )


/*/{Protheus.doc} Imprime
Função para impressão do relatório
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param oReport,cFuncao
/*/
Static Function Imprime(oReport,cFuncao)
Local oSection := oReport:Section(1)
Local cSeek    := cFilAnt+AvKey(cFuncao,"XU_FUNNAME")

DBSelectArea("SXU")
DBSeek(cSeek)

oReport:SetMeter( RecCount() )

While SXU->(!EoF()) .And. cSeek == SXU->(XU_FILIAL+XU_FUNNAME)
	
	oReport:IncMeter()
	
	If oReport:Cancel()
		Exit
	EndIf

	If SXU->XU_USERID <> RetCodUsr()
		SXU->(dbSkip())
		Loop
	Endif
	
	oSection:Init()
		
	oSection:Cell("XU_DATE")	:SetBlock({ || DTOC(SXU->XU_DATE)})
	oSection:Cell("XU_TIME")	:SetBlock({ || SXU->XU_TIME      })
	oSection:Cell("XU_LOG") 	:SetBlock({ || SXU->XU_LOG       })
	
	oSection:PrintLine()
	
	oReport:SkipLine()
    oReport:FatLine( )
	oReport:SkipLine()
	
	SXU->(dbSkip())
	
EndDo

oSection:Finish()

Return


/*/{Protheus.doc} NoAcento
Função para tirar os acentos e caracteres especiais
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param cString
/*/
User Function NoAcento(cString)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõÃÕ"
Local cCecid := "çÇ"
Local cMaior := "&lt;"
Local cMenor := "&gt;"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0          
			cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next

If cMaior$ cString 
	cString := strTran( cString, cMaior, "" ) 
EndIf
If cMenor$ cString 
	cString := strTran( cString, cMenor, "" )
EndIf

cString := StrTran( cString, CRLF, " " )

Return cString


/*/{Protheus.doc} LoguMov
Função para gravar o log gerado pelo MsExecAuto no diretório \LOG_IMPORT
@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param aErros,cAliasArq,nLinha
/*/
User Function LoguMov(aErros,cAliasArq,nLinha,cCodUsr)
Local nRet 
Local cLogFile
Local nHandle
Local cRetExec
Default cCodUsr := ""

IF !ExistDir("\LOG_IMPORT")
	nRet := MakeDir("\LOG_IMPORT")
	If nRet != 0
		cRetExec := "Nao foi possivel criar o diretorio de log. Erro: " + cValToChar( FError() ) 
		FWLogMsg("ERROR", "LAST", "U_LoguMov", "CARGA", /*cStep*/, /*cMsgId*/, cRetExec,/*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	EndIf 
Endif

If !Empty(cCodUsr)
	cLogFile := "LOG_IMPORT\"+cCodUsr+"_"+cAliasArq+"_"+DTOS(dDataBase)+"_"+StrZero(nLinha,10)+".LOG"
Else
	cLogFile := "LOG_IMPORT\"+cAliasArq+"_"+DTOS(dDataBase)+"_"+StrZero(nLinha,10)+".LOG"
Endif	

If (nHandle := MSFCreate(cLogFile,0)) <> -1
	//Grava as informações de log no arquivo especificado
	aEval(aErros,{|x|FWrite(nHandle,UPPER(x) + CRLF)})
	FClose(nHandle)
EndIf

Return


/*/{Protheus.doc} GrvLogSXU

Função para chamar o relatório de Log.

@author Reinaldo Dias
@since 14/09/2019
@version undefined
@param oCenterPanel,cPrograma
/*/
User Function GrvLogSXU(cPrograma,cCodUsr,cLog)
DBSelectArea("SXU")
RecLock("SXU",.T.)
SXU->XU_FILIAL  := cFilAnt
SXU->XU_FUNNAME := cPrograma
SXU->XU_USERID  := cCodUsr
SXU->XU_DATE    := MsDate()
SXU->XU_TIME    := Time()
SXU->XU_LOG     := cLog
MsUnLock()
Return


/*/{Protheus.doc} ValCampo
Função para validar se o campo existe no arquivo de importação.
@author Reinaldo Dias
@since 18/09/2019
@version undefined
@param cCampo,aCampos,oProcess,lError
/*/
User Function ValCampo(cCampo,aCampos,oProcess,lError) 
Local nRet

cCampo := AvKey(cCampo,"X3_CAMPO")

IF (nRet := Ascan(aCampos,{|x| x[1] == cCampo })) == 0
	oProcess:SaveLog(Left("ERRO: Linha "+Trans((cTableAlias)->LINHA,"@E 9,999,999")+" - "+;
	                 "O campo "+cCampo+" não encontrado no arquivo de importação.",250))
	lError := .T.
Endif
                      
Return(nRet)
