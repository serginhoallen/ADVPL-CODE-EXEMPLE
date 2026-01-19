#include 'protheus.ch'
#include 'topconn.ch'
#include "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'Fileio.ch'

User Function EXPSXX(aTabela)    // Exempo da Array , somente o Alias {"SM0","SX3","SX2"} // Alimentar os Aliases das tabela no array aTabela
	Local kk:= 0
	Default aTabela :={"SX1"} 
	for kk:=1 to len(aTabela )
		xTabela:= aTabela[kk]
		Dbselectarea(xTabela)
		MsAguarde({||GeraExcel(xTabela)},"Aguarde","Gerando dados para a Planilha",.F.)
	Next
Return

Static Function GeraExcel(xTabela)
	Local aHeader := {}
	Local nCampAtu := 0
	DbSelectArea(xTabela)
	aSX2 := DBSTRUCT()
	For nCampAtu := 1 To FCount()
		cTipoCmp:=aSX2[nCampAtu,2]
		nSizeCmp:=aSX2[nCampAtu,3]
		nDecCmp:=aSX2[nCampAtu,4]
		if cTipoCmp = "C" .or. cTipoCmp = "L" .or. cTipoCmp = "M"
			xMask:="@!"
		elseif cTipoCmp = "N"
			xMask:=repl('9',nSizeCmp)+iif(nDecCmp>0,"."+repl('9',nDecCmp),'')
		elseif cTipoCmp = "D"
			xMask:="@E 99/99/9999"
		endif
		cCampo:=FieldName(nCampAtu)
		aadd(aHeader, {FieldName(nCampAtu),cCampo ,xMask,nSizeCmp,nDecCmp,"","",cTipoCmp,"TEMP1","R"})
	Next
	Processa({||GeraCSV(xTabela,,aHeader)},"Aguarde","Gerando Planilha",.F.)
Return

/******************************************************/
Static Function geraCSV(_cAlias,_cFiltro,aHeader)
/******************************************************/	
	local cDirDocs  := MsDocPath()
	Local cArquivo 	:= _cAlias+'_'+cEmpAnt+'_'+cFilAnt+'_'+FWTimeStamp(1)
	Local cPath		:= "C:\temp\"
	Local nHandle
	Local cSepX     :=  ";"
	Local cCrLf 	:= Chr(13) + Chr(10)
	Local nX
	Local _ni

	_cFiltro := iif(_cFiltro==NIL, "",_cFiltro)

	if !empty(_cFiltro)
		(_cAlias)->(dbsetfilter({|| &(_cFiltro)} , _cFiltro))
	endif

	nHandle := MsfCreate(cDirDocs+""+cArquivo+".CSV",0)

	If nHandle > 0

		// Grava o cabecalho do arquivo
		aEval(aHeader, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aHeader), cSepX , "") ) } )
		fWrite(nHandle, cCrLf ) // Pula linha
		ProcRegua((_cAlias)->(LASTREC()))
		(_cAlias)->(dbgotop())
		while (_cAlias)->(!eof())
			IncProc()
			for _ni := 1 to len(aHeader)
				_uValor := ""
				if aHeader[_ni,8] == "D" // Trata campos data
					_uValor := dtoc(&(_cAlias + "->" + aHeader[_ni,2]))
				elseif aHeader[_ni,8] == "N" // Trata campos numericos
					_uValor := transform(&(_cAlias + "->" + aHeader[_ni,2]),aHeader[_ni,3])
				elseif aHeader[_ni,8] == "N" // Trata campos numericos
					_uValor := transform(&(_cAlias + "->" + aHeader[_ni,2]),aHeader[_ni,3])
				elseif aHeader[_ni,8] == "C" .or. aHeader[_ni,8] == "M" // Trata campos caracter
					_uValor :=iif(cSepx=";",'"','') + alltrim(&(_cAlias + "->" + aHeader[_ni,2])) + iif(cSepx=";",'"','')
				endif
				if _ni <= len(aHeader)
					fWrite(nHandle, _uValor + cSepX)
				endif

			next _ni
			fWrite(nHandle, cCrLf )
			(_cAlias)->(dbskip())
		enddo
		fClose(nHandle)
		CpyS2T( cDirDocs+""+cArquivo+".CSV" , cPath, .T. )
		Alert( "Arquivo salvo em "+cPath+cArquivo+".CSV")
		//If ! ApOleClient( 'MsExcel' )
		//MsgAlert( 'MsExcel nao instalado')
		//Return
		//EndIf
//		oExcelApp := MsExcel():New()
//		oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
//		oExcelApp:SetVisible(.T.)
	Else
		MsgAlert("Falha na criação do arquivo")
	Endif

	(_cAlias)->(dbclearfil())

Return

Function U_GOSERGIO()
	Local cArqPath := "\cprova\MAILCOB1.csv"
	Local aSA1mail:={}
	Local lErr		:= .T.
	Local oFile 	:= Nil
	Local aTmpArr 	:= {}
	Local nTenta  	:= 0

	oFile := FwFileReader():New(cArqPath)
	While lErr
		if nTenta > 20
			exit
		endif
		lErr := (!(oFile:Open(FO_READ)))
		nTenta ++
		sleep(500)
	enddo
	if lErr
		FWAlertWarning("Fud....", "Leef - GOSERGIO()")
	else
		Do While oFile:Hasline()
			cLine := oFile:GetLine()
			aTmpArr:=StrToKarr( cLine , ";" )
			aadd(aSA1mail,aTmpArr)
		End Do
	endif
	oFile:close()
	FreeObj(oFile)
	oFile := Nil
	For nkk:=1 to len(aSA1mail)
	    SA1->(Dbsetorder(1))
		if (SA1->(DbSeek(xfilial("SA1")+aSA1mail[nKK,1]+aSA1mail[nKK,2])))
		    Reclock("SA1",.F.)
		    SA1->A1_MAILCOB := aSA1mail[nKK,3]
		    Msunlock()
		endif   
	Next 
Return
