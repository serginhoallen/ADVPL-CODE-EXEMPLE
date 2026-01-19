#include 'protheus.ch'
#include 'topconn.ch'
#include "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'Fileio.ch'
#DEFINE cVARSWAP "'%VAR_ALIAS%'"
#DEFINE cVARCOMP '%VAR_ALIAS%'

/*
Exemplo de Uso 
*/
Function U_EXPKBNA
	Local aTabela:={{"YA0",FwSX2Util():GetX2Name( "YA0")} ,{"YA1",FwSX2Util():GetX2Name( "YA1" )},{"YA3",FwSX2Util():GetX2Name( "YA3" )},{"YA4",FwSX2Util():GetX2Name( "YA4" )},{"YA5",FwSX2Util():GetX2Name( "YA5" )},{"YA7",FwSX2Util():GetX2Name( "YA7" )},{"YA8",FwSX2Util():GetX2Name( "YA8" )},{"YA9",FwSX2Util():GetX2Name( "YA9" )}}
	U_EXPSXX(aTabela)
return

User Function EXPSXX(aTabela)    // Exempo da Array , somente o Alias {"SM0","SX3","SX2"}
	Local kk:= 0
	Private aSXTAB  := U_LfSXTbs()
	Private aTabSx	:= {}
	Private aTabNoSx:= {}
	Private oSay := Nil
	Private aTabErp := {}
	Private cHORAEXP := FWTimeStamp(1)
	Private aStrSZ 	  := U_Tab4SX()
	Private xMsg01 := "Exporting Table + (dictionary(SX2,SX3),indexes(SIX),default query(SXB))"
	Private xMsg02 := "Staring..."
	Private aZIPLFBK := {}
	Default aTabela		:={'',''}
	aStSTMP := aStrSZ
	aStSTMP:=U_LFLBMrk(aSXTAB,{'Check','SX-Table','Description'},'LeefBK - SX Tables',{2})
	aStrSZ:=LfAdSXDS(aStSTMP)
	cLstSX:=''
	aeval(aStSTMP,{|X| cLstSX += X + ',' })
	cLstSX := left(cLstSX,len(cLstSX)-1)
	Private cHORAEXP := FWTimeStamp(1)	
	cHORAEXP := left(cHORAEXP,len(cHORAEXP)-2)
	cHORAEXP := right(cHORAEXP,len(cHORAEXP)-2)
	FwMsgRun(NIL, {|oSay| aTabErp:=LfERPtbs(oSay)},"Lendo tabelas na SX2","Montando Array para o Grid")
	aTabela:=U_LFLBMrk(aTabErp,{'Check','Tabela','Descrição'},'LeefBK - Tabelas do ERP',{2},.T.,.T.,aTabela)
	for kk:=1 to len(aTabela)
		xTabela:= aTabela[kk]
		xMsg02 := "Exportando tabela ("+xTabela+") + ("+cLstSX+")"
		xMsg01 := "Iniciando..."
		FwMsgRun(NIL, {|oSay| GeraExcel(xTabela,oSay)},xMsg01,xMsg02)
//		MsAguarde({||GeraExcel(xTabela)},"Aguarde","Gerando dados para a Planilha",.F.)
	Next
	if len(aZIPLFBK)>0
		cLstArq:=''
		nCont := 0
		cTmpAlia:=''
		aeval(aTabNoSx,{|X| cTmpAlia:= X[1] , cLstArq += "Tabela: "+X[1]+" " , iif(((nPos:=(Ascan(aTabSx,{|T| T[1] == cTmpAlia })))>0),cLstArq += aTabSx[nPos,2],'') , cLstArq += " - "+X[2]+ CRLF })
		if len(cRetArqZip:=LeefBK(aZIPLFBK)) > 0
			cMsg:="Gerado om sucesso o arquivo ("+cRetArqZip+") "+CRLF+"Contém os arquivos:"+CRLF+cLstArq
			FWAlertSuccess(cMsg, "LeefBK")
			if FWAlertYesNo("Dejesa Salvar em outra Pasta ?", "LeefBK")
				bError := ErrorBlock( {|| lRet := .F., LFBKErr(  ) } )
				Begin Transaction
					cSavArq:=''
					cPasta:=alltrim(LeefBkSv())
					if right(cPasta,1) <> '\'
						cPasta+='\'
					endif
					if (nPos:=RAT('\',cRetArqZip)) >0
						cSavArq:=cPasta+right(cRetArqZip,(len(cRetArqZip)-nPos))
					else
						cSavArq:=cPasta+cRetArqZip
					endif
					if !(lRetCpy:=__CopyFile( cRetArqZip, cSavArq ))
						FWAlertError( "Erro ao Salvar LeefBK:"+CRLF+"Origem: "+cRetArqZip+CRLF+"Destino: "+cSavArq)
					else
						FWAlertSuccess( "LeefBK salvo com sucesso !"+CRLF+"Origem: "+cRetArqZip+CRLF+"Destino: "+cSavArq,"LeefBK")
					endif
				End Transaction
				ErrorBlock(bError)
			endif
		else
			FWAlertError( "Erro ao Gerar o LeefBK, arquivo ("+cRetArqZip+")" )
		endif

	endif
Return


static function LfAdSXDS(__aAMark)
	Local nIndex := 1
	Local aTmpSX := U_Tab4SX()
	Local aRetSX := {}
	For nIndex := 1 To Len( __aAMark )
		if ((nPos:=(Ascan(aTmpSX,{|X| X[1] == __aAMark[nIndex]}))) > 0)
			aadd(aRetSX,aTmpSX[nPos])
		else
			aadd(aRetSX,{__aAMark[nIndex],''})
		endif
	Next
Return(aRetSX)



//Processa( {|lEnd| ApiJira(dDataIni,dDataFim,@lEnd) }, cCadastro, 'Processando Consumo de de API-Worklog...' )
//procregua(lenJson)				
//incproc("Leitura de  "+dtoc(dDataIni)+ " até "+dtoc(dDataFim)+iif(!(Empty(cAccID))," Account "+ cAccID ,"")+ " WorkLog: "+cWorkLogId)
static Function LFBKErr()
	FWAlertInfo("Deu ruim")
	If InTransact()
		DisarmTransaction()
	EndIf
	Break
Return

Static Function GeraExcel(xTabela,oSay)
	Local aHeader := {}
	local nTT
	if (!(left(xTabela,2) == 'SX') .and. (!(xTabela=="SIX")))
		For nTT:=1 to  len(aStrSZ)
			aHeader := {}
			cTabSx	:=aStrSZ[nTT,1]
			cCmpSx	:=aStrSZ[nTT,2]
			cCmpSx  :=iif(cVARCOMP$cCmpSx,strtran(cCmpSx ,cVARCOMP,xTabela),cCmpSx)
			cCmpSx  := alltrim(cCmpSx)
			ctxt:="Exportando SX->"+cTabSx+" of Table("+xTabela+")"
			ctxt:="Gerando Backup da Tabela ("+xTabela+")... "
			oSay:SetText(ctxt)
			ProcessMessages()
			PEGASX(cTabSx,@aHeader,xTabela,cCmpSx,oSay)
		Next
		nPos:=Ascan(aTabSx,{|X| X[1] == xTabela})
		if nPos>0
			aTabSx[nPos,2]:= aTabSx[nPos,2] +')'
		endif
	endif
	if (LFStrongOT(xTabela))
		Dbselectarea(xTabela)
		aHeader := {}
		PEGHEAD(xTabela,@aHeader)
		ctxt:="Gerando Backup da Tabela ("+xTabela+")... "
		oSay:SetText(ctxt)
		GeraCSV(xTabela,,aHeader)
//		Processa({||GeraCSV(xTabela,,aHeader)},"Aguarde","Gerando Planilha",.F.)
	else
		MsgAlert("[NAO CONSEGUIU ABRIR TABELA " + xTabela + "]")
	endif
Return


Static Function LFStrongOT(xTabela)
	Local   lTabOpen:=.F.
	Local cAlias := xTabela
	Local cArqTab := ''
	Local aLocalAr:=getarea()
	DbSelectarea(xTabela)
	If !(lTabOpen:=ChkFile(xTabela, .F.))
		cAlias := xTabela
		cArqTab := RetSqlName(xTabela)
		CheckFile(cAlias, cArqTab)
		If !(ChkFile(xTabela, .F.))
			Sleep(1000)
		endif
		if ChkFile(xTabela, .T.)
			lTabOpen:=.T.
		endif
	endif
	restarea(aLocalAr)
Return(lTabOpen)

static Function LfLastRcn(cTabLEEF)
	Local aAreaSv:= getarea()
	Local nOrderLF	:= 0
	Local nRecnoLF	:= 0
	Local nLastRcn	:= 0
	Local lTabOpen	:= .F.
	if (lTabOpen:=LFStrongOT(cTabLEEF))
		nOrderLF	:= (cTabLEEF)->( indexOrd() )
		nRecnoLF	:= (cTabLEEF)->( recno() )
		(cTabLEEF)->(Dbsetorder(0))
		(cTabLEEF)->(dbgobottom())
		nLastRcn:=(cTabLEEF)->(recno())
		(cTabLEEF)->( dbSetOrder( nOrderLF ) )
		(cTabLEEF)->( dbGoTo( nRecnoLF ) )
	endif
	restarea(aAreaSv)
Return(nLastRcn)


static function PEGASX(cTabSx,aHeader,xTabela,cCmpSx,osay)
	local cCampo 	:= ''
	local xMask 	:= ''
	Local cTipoCmp	:= ''
	Local nSizeCmp	:= 0
	Local nDecCmp	:= 0
	local cDirDocs  := MsDocPath()+'\'
	Local nHandle
	Local cSepX     :=  ";"
	Local cCrLf 	:= Chr(13) + Chr(10)
	Local nX
	Local _ni
	Local nRegTmp := 0
	local cRegAtu :=  ''
	local cRegTmp := ''
	Local nCampAtu := 0
	Local _cFiltro := ''
	Local lSXTOTAL := Empty(alltrim(cCmpSx))
	Local cARKCSV  := cDirDocs+iif(Empty(cCmpSx),'',xTabela)+cTabSx+cEmpAnt+cFilAnt+cHORAEXP+'.CSV'
	Default aHeader := {}
	_cFiltro := cCmpSx
	if !(File(cARKCSV))
		DbSelectArea(cTabSx)
		(cTabSx)->(DbSetorder(1))
		(cTabSx)->(DbGotop())
		aTabHd := (cTabSx)->(DBSTRUCT())
		For nCampAtu := 1 To FCount()
			cCampo:=(cTabSx)->(FieldName(nCampAtu))
			cTipoCmp:=aTabHd[nCampAtu,2]
			nSizeCmp:=aTabHd[nCampAtu,3]
			nDecCmp:=aTabHd[nCampAtu,4]
			xMask:=''
			if cTipoCmp = "C" .or. cTipoCmp = "L" .or. cTipoCmp = "M"
				xMask:="@!"
			elseif cTipoCmp = "N"
				xMask:=repl('9',nSizeCmp)+iif(nDecCmp>0,"."+repl('9',nDecCmp),'')
			elseif cTipoCmp = "D"
				xMask:="@E 99/99/9999"
			endif
			aadd(aHeader, {cCampo,cCampo ,xMask,nSizeCmp,nDecCmp,'','',cTipoCmp,'TEMP1','R'})
		Next
		if len(aHeader) >0
			nHandle := MsfCreate(cARKCSV,0)
			If nHandle > 0
				// Grava o cabecalho do arquivo
				aEval(aHeader, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aHeader), cSepX , "") ) } )
				fWrite(nHandle, cCrLf ) // Pula linha
				nRegTmp:=0
				ctxt:="Generation DATA from Table("+cTabSx+" From  "+xTabela+") calculating..."
				oSay:SetText(ctxt)
				ProcessMessages()
				if !(lSXTOTAL)
					(cTabSx)->(dbsetfilter({|| &(_cFiltro)} , _cFiltro))
				else
					// Realiza o backup do order e recno da SF1 e SD1
					nRegTmp:=LfLastRcn(cTabSx)
				endif
				cRegTmp:=alltrim(cvaltochar(nRegTmp))
				cRegAtu:='0'
				ctxt:="Gerando Backup da Tabela ("+xTabela+") Recnos ("+cRegAtu+"/"+cRegTmp+")"
				oSay:SetText(ctxt)
				ProcessMessages()
				nRegCnt:=0
				(cTabSx)->(dbgotop())
				while (cTabSx)->(!eof())
					nRegCnt++
					cRegAtu:=alltrim(cvaltochar(nRegCnt))
					ctxt:="Generation DATA from Table("+iif(lSXTOTAL,cTabSx+' Completo',xTabela)+") Registros ("+cRegAtu+"/"+cRegTmp+")"
					oSay:SetText(ctxt)
					if Mod(nRegCnt,5) == 0
						ProcessMessages()
					endif
					for _ni := 1 to len(aHeader)
						_uValor := ""
						if aHeader[_ni,8] == "D" // Trata campos data
							_uValor := dtoc(&(cTabSx + "->" + aHeader[_ni,2]))
						elseif aHeader[_ni,8] == "N" // Trata campos numericos
							_uValor := transform(&(cTabSx + "->" + aHeader[_ni,2]),aHeader[_ni,3])
						elseif aHeader[_ni,8] == "N" // Trata campos numericos
							_uValor := transform(&(cTabSx + "->" + aHeader[_ni,2]),aHeader[_ni,3])
						elseif aHeader[_ni,8] == "L"
							_uValor :=iif(cSepx=";",'"','') +  iif(!(Empty(&(cTabSx + "->" + aHeader[_ni,2]))),iif(&(cTabSx + "->" + aHeader[_ni,2]),'.T.','.F.'),'') + iif(cSepx=";",'"','')
						elseif aHeader[_ni,8] == "C" .or. aHeader[_ni,8] == "M" // Trata campos caracter
							_uValor :=iif(cSepx=";",'"','') + alltrim(&(cTabSx + "->" + aHeader[_ni,2])) + iif(cSepx=";",'"','')
						endif
						if _ni <= len(aHeader)
							fWrite(nHandle, _uValor + cSepX)
						endif
					next _ni
					fWrite(nHandle, cCrLf )
					(cTabSx)->(dbskip())
				enddo
				(cTabSx)->(dbclearfil())
				fClose(nHandle)
				aadd(aZIPLFBK,cARKCSV)
				if lSXTOTAL
					aadd(aTabSx,{cTabSx," "})
				else
					nPos:=Ascan(aTabSx,{|X| X[1] == xTabela})
					if nPos>0
						aTabSx[nPos,2]:= aTabSx[nPos,2] +','+cTabSx
					else
						aadd(aTabSx,{xTabela,"("+cTabSx})
					endif
				endif
				//CpyS2T( cDirDocs+""+cArquivo+".CSV" , cPath, .T. )
			endif
		endif
	endif
return

static function PEGHEAD(cTab,aHeader)
	local cCampo 	:= ''
	local xMask 	:= ''
	Local cTipoCmp	:= ''
	Local nSizeCmp	:= 0
	Local nDecCmp	:= 0
	Local nCampAtu :=0
	DbSelectArea(cTab)
	aTabHd := DBSTRUCT()
	For nCampAtu := 1 To FCount()
		cTipoCmp:=aTabHd[nCampAtu,2]
		nSizeCmp:=aTabHd[nCampAtu,3]
		nDecCmp:=aTabHd[nCampAtu,4]
		xMask:=''
		if cTipoCmp = "C" .or. cTipoCmp = "L" .or. cTipoCmp = "M"
			xMask:="@!"
		elseif cTipoCmp = "N"
			xMask:=repl('9',nSizeCmp)+iif(nDecCmp>0,"."+repl('9',nDecCmp),'')
		elseif cTipoCmp = "D"
			xMask:="@E 99/99/9999"
		endif
		cCampo:=FieldName(nCampAtu)
		aadd(aHeader, {FieldName(nCampAtu),cCampo ,xMask,nSizeCmp,nDecCmp,'','',cTipoCmp,'TEMP1','R'})
	Next
return


/******************************************************/
Static Function geraCSV(_cAlias,_cFiltro,aHeader)
/******************************************************/	
	local cDirDocs  := MsDocPath()+'\'
	Local cARKDADO 	:= cDirDocs+_cAlias+'DAT'+cEmpAnt+cFilAnt+cHORAEXP+".CSV"
	Local nHandle
	Local cSepX     :=  ";"
	Local cCrLf 	:= Chr(13) + Chr(10)
	Local nX
	Local _ni
	deFAult _cFiltro := Nil
	if !(File(cARKDADO))
		_cFiltro := iif(_cFiltro==NIL, "",_cFiltro)

		if !empty(_cFiltro)
			(_cAlias)->(dbsetfilter({|| &(_cFiltro)} , _cFiltro))
		endif

		nHandle := MsfCreate(cARKDADO,0)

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
					elseif aHeader[_ni,8] == "L"
						_uValor :=iif(cSepx=";",'"','') +  iif(!(Empty(&(_cAlias + "->" + aHeader[_ni,2]))),iif(&(_cAlias + "->" + aHeader[_ni,2]),'.T.','.F.'),'') + iif(cSepx=";",'"','')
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
			aadd(aZIPLFBK,cARKDADO)
			aadd(aTabNoSx,{_cAlias,FwSX2Util():GetX2Name( _cAlias )})
			//CpyS2T( cDirDocs+""+cArquivo+".CSV" , cPath, .T. )
			//Alert( "Arquivo salvo em "+cPath+cArquivo+".CSV")
		Else
			MsgAlert("Falha na criação do arquivo: " + CRLF +cARKDADO)
		Endif
		(_cAlias)->(dbclearfil())
	Endif
Return



User Function LfSXTbs()
	Local aSxPrths:={}
	aadd(aSxPrths,{'SIX' 				,'Indices'})
	aadd(aSxPrths,{'SX1' 				,'Perguntas'})
	aadd(aSxPrths,{'SX2' 				,'Tabelas'})
	aadd(aSxPrths,{'SX3' 				,'Campos'})
	aadd(aSxPrths,{'SX4' 				,'Configuracao de Agenda de Relatorios e Processos'})
	aadd(aSxPrths,{'SX6' 				,'Parametros'})
	aadd(aSxPrths,{'SX7' 				,'Gatilhos'})
	aadd(aSxPrths,{'SX9' 				,'Relacionamentos entre Tabelas'})
	aadd(aSxPrths,{'SXA' 				,'Pastas / Abas'})
	aadd(aSxPrths,{'SXB' 				,'Consulta Padrao'})
	aadd(aSxPrths,{'SXD' 				,'Cadastro de Relatorios e Processos para Agendamento'})
	aadd(aSxPrths,{'SXG' 				,'Grupo de Campos'})
	aadd(aSxPrths,{'SXH' 				,'Eventos EventViewer'})
	aadd(aSxPrths,{'SXI' 				,'Inscricoes EventViewer'})
	aadd(aSxPrths,{'SXK' 				,'Controle de Perguntas por usuario'})
	aadd(aSxPrths,{'SXO' 				,'Cadastro de Logs por Campo'})
	aadd(aSxPrths,{'SXP' 				,'Historico de Logs cadastrados no SXO'})
	aadd(aSxPrths,{'SXQ' 				,'Cadastro de filtros inteligentes da mbrowse'})
	aadd(aSxPrths,{'SXR' 				,'Cadastro de relacionamento entre programa x filtro'})
	aadd(aSxPrths,{'SXS' 				,'Cadastro de programas'})
	aadd(aSxPrths,{'SXT' 				,'Tabela de usuarios x filtros'})
	aadd(aSxPrths,{'SXU' 				,'Log de processamento'})
	aadd(aSxPrths,{'SXV' 				,'Mashup'})
return(aSxPrths)

USer Function Tab4SX
	Local aRetSX := {}
	aadd(aRetSX,{'SX2',"(X2_CHAVE ="+cVARSWAP+")"})
	aadd(aRetSX,{'SX3',"(X3_ARQUIVO="+cVARSWAP+")"})
	aadd(aRetSX,{'SIX',"(INDICE="+cVARSWAP+")"})
	aadd(aRetSX,{'SXA',"(XA_ALIAS="+cVARSWAP+")"})
	aadd(aRetSX,{'SXB',"(LEFT(XB_ALIAS,3)="+cVARSWAP+")"})
	aadd(aRetSX,{'SX7',"((LEFT(X7_CAMPO,4)=left("+cVARSWAP+",3)+'_' .or. LEFT(X7_CAMPO,3)=substr("+cVARSWAP+",3,2)+'_') .or. (LEFT(X7_CDOMIN,4)=left("+cVARSWAP+",3)+'_' .or. LEFT(X7_CDOMIN,3)=substr("+cVARSWAP+",3,2)+'_'))"})
	aadd(aRetSX,{'SX9',"(X9_DOM="+cVARSWAP+" .or. X9_CDOM="+cVARSWAP+")"})
	aadd(aRetSX,{'SXG'," "})
Return(aRetSX)

static Function leefzip(acFilesTZ,cFileZip)
	local aFiles := {}
	Local lRet := .T.
	if Valtype(acFilesTZ)  == 'C'
		aadd(aFiles,acFilesTZ)
	elseif Valtype(acFilesTZ)  == 'A'
		aFiles :=acFilesTZ
	else
		lRet := .F.
	endif
	if lRet
		nret := FZip(cFileZip,afiles,'\CPROVA\')
		if nret!=0
			conout("Não foi possível criar o arquivo zip")
			lRet := .F.
		else
			conout("Arquivo zip criado com sucesso")
		endif
	endif
Return(lRet)

static Function LeefBK(acFilesTZ)
	Local cNomZip		:= '\CPROVA\'+ "LeefBK"+cHORAEXP+".zip"
	Local aFiles		:= {}
	Local cArqZip		:= ''
	Local nI := 0
	if Valtype(acFilesTZ)  == 'C'
		aadd(aFiles,acFilesTZ)
	elseif Valtype(acFilesTZ)  == 'A'
		aFiles :=acFilesTZ
	else
		FwAlertWarning("[LeefBK - Tipo do parametros recebido inválido !]")
	endif
	if len(aFiles) >0
		if !(leefzip(aFiles,cNomZip))
			MsgAlert("[LeefBk - Falha ao compactar arquivos !]")
		else
			cArqZip := cNomZip
		endif
		for nI:=1 to len(aFiles)
			cArqLoc:=aFiles[nI]
			fErase(cArqLoc)
		next
	ENDIF
return(cArqZip)
//Bibliotecas
	#Include "TOTVS.ch"

/*/{Protheus.doc} User Function zExe077
Exemplo de telas para selecionar arquivos
@type Function
@author Atilio
@since 08/12/2022
@see https://tdn.totvs.com/display/tec/cGetFile e https://tdn.totvs.com/display/tec/tFileDialog
@obs 
    Função cGetFile
    Parâmetros
        + cMascara     , Caractere      , Máscara de arquivos
        + cTitulo      , Caractere      , Título da janela
        + nMascPadrao  , Numérico       , Indica o número da máscara
        + cDirInicial  , Caractere      , Pasta inicial
        + lSalvar      , Lógico         , Se .T. será usado um botão Salvar se não será usado o botão Abrir
        + nOpcoes      , Numérico       , Opções da janela ( GETF_MULTISELECT ; GETF_NOCHANGEDIR ; GETF_LOCALFLOPPY ; GETF_LOCALHARD ; GETF_NETWORKDRIVE ; GETF_SHAREWARE ; GETF_RETDIRECTORY ; GETF_HIDDENDIR ; GETF_SYSDIR ; )
        + lArvore      , Lógico         , Se .T. irá exibir pasta da Protheus Data senão só da máquina local
        + lKeepCase    , Lógico         , Se .T. mantém o nome original senão retorna o nome tudo minúsculo
    Retorno
        + cRet         , Caractere      , Retorna o nome do arquivo selecionado
 
 
    Função TFileDialog
    Parâmetros
        + cMascara     , Caractere      , Máscara de arquivos
        + cTitulo      , Caractere      , Título da janela
        + nParam3      , Numérico       , Compatibilidade (não utilizado)
        + cDirInicial  , Caractere      , Pasta inicial
        + lSalvar      , Lógico         , Se .T. será usado um botão Salvar se não será usado o botão Abrir
        + nOpcoes      , Numérico       , Opções da janela (se não passar nada será apenas um arquivo; se usar GETF_MULTISELECT será múltiplos arquivos; se usar GETF_RETDIRECTORY será usado pastas)
    Retorno
        + cRet         , Caractere      , Retorna o nome do(s) arquivo(s) selecionado(s) ou da pasta selecionada conforme nOpcoes
 
    **** Apoie nosso projeto, se inscreva em https://www.youtube.com/TerminalDeInformacao ****
/*/

Static Function LeefBkSv()
	Local aArea     := FWGetArea()
	Local cDirIni   := GetTempPath()
	Local cTipArq   := ""
	Local cTitulo   := ""
	Local lSalvar   := .F.
	Local cPasta    := ""
	cTipArq := ""
	cTitulo := "Seleção de Pasta para Salvar arquivo"
	cPasta := tFileDialog(;
		cTipArq,;                  // Filtragem de tipos de arquivos que serão selecionados
	cTitulo,;                  // Título da Janela para seleção dos arquivos
	,;                         // Compatibilidade
	cDirIni,;                  // Diretório inicial da busca de arquivos
	lSalvar,;                  // Se for .T., será uma Save Dialog, senão será Open Dialog
	GETF_RETDIRECTORY;         // Se não passar parâmetro, irá pegar apenas 1 arquivo; Se for informado GETF_MULTISELECT será possível pegar mais de 1 arquivo; Se for informado GETF_RETDIRECTORY será possível selecionar o diretório
	)
	If ! Empty(cPasta)
		//FWAlertInfo("Pasta Selecionada: " + cPasta, "Teste 3 - TFileDialog")
	EndIf
	FWRestArea(aArea)
Return(cPasta)


User Function LFLBMrk(aAMark,aAHead,cTitBox,aColRet,lValTam,lTabPre,aTabPre)
	Local nX := 0
	Local oOk := LoadBitmap(GetResources(), "LBOK")
	Local oNo := LoadBitmap(GetResources(), "LBNO")
	Local oQual
	Local _aDados := {}
	Local lCont := .F.
	Local nTT := 0
	Local cVar := ""
	Local lRunDblClick := .T.
	Local aVarAhead  := {"",OemToAnsi("Campo1"),OemToAnsi("Campo2"),OemToAnsi("Campo3"),OemToAnsi("Campo4")}
	Local  oDlg := NIL
	Local bLine := {||}
	Default cTitBox :="Box de Consulta"
	Default aAMark := {{.F.,'','','',''}}
	Default  aAHead := aVarAhead
	default lValTam := .T.
	Default aColret:={2}
	Default lTabPre	:=.T.
	Default aTabPre := aStrSZ
	Private _cJust := ""
	Private lIsMrkCol := .F.
   Private CVARBMM    := space(20)
   Private cResponse := Space(250)

	If Len(aAMark) > 0
		if Valtype(aArrTst:=aAMark[1]) == 'A'
			lIsMrkCol:=(Valtype(aArrTst[1]) == 'L')
		endif
		if !(lIsMrkCol)
			aCpDat:=aAMark
			aAMark:=LfAdMrCl(aCpDat)
		endif
		if lTabPre
			aAMark:=MarkSXs(aAMark,aTabPre)
		endif
		aCmpBlin:={}
		for nTT:=2  to len(aAMark[1])
			aadd(aCmpBlin,'aAMark[oQual:nAt, '+alltrim(cvaltochar(int(nTT)))+']')
		NExt
		cbLine:='{ IIF(aAMark[oQual:nAt, 1], oOk, oNo),'
		aeval(aCmpBlin,{|X| cbLine += X+", "})
		cbLine:= left(cbLine,len(cbLine)-2) + ' }'
		bLine:= {|| &cbLine }
		DEFINE MSDIALOG oDlg TITLE From 5,0 To 31,103 OF oMainWnd
		
		@ 2.0,.7 LISTBOX oQual VAR cVar Fields HEADER '' SIZE 350,170 ON DBLCLICK(aAMark := Troca(oQual:nAt, aAMark,lValTam), oQual:Refresh()) NOSCROLL
		oQual:aHeaders:=aAHead
		oQual:SetArray(aAMark)
		oQual:bLine := bLine
		oQual:bHeaderClick := {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, aEval(aAMark, {|e| e[1] := !e[1]}),LFHeadOrd(@oQual, @aAMark, nCol)), lRunDblClick := !lRunDblClick, oQual:Refresh()}
		oButton := tButton():New( 10,366,'Confirmar',oDlg,{|| lCont := .T. ,oDlg:End() },35,11,,,,.T.)
		oButton := tButton():New( 50,366,'Cancelar' ,oDlg,{|| lCont := .F. ,oDlg:End() },35,11,,,,.T.)
		oSay4   := TSay():New( 03,01,{||"Buscar "},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,013)
   		oGet2   := TGet():New( 02,70,{|u| If(PCount()>0,cVarBMM:=u,cVarBMM)}       ,oDlg     ,064  ,008  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBMM"             ,             ,             ,             , .F.               ,                  )
		oGet2:bGetKey    := {|self, cText, nKey| fKeyPress(self, cText, nKey,@oQual,@aAMark,3)}
   		oGet2   := TGet():New( 02,70,{|u| If(PCount()>0,cVarBMM:=u,cVarBMM)}       ,oDlg     ,064  ,008  ,'@!',  /*bValid*/,CLR_BLACK              , CLR_WHITE             ,          ,             ,             ,.T.           ,""           ,             ,          ,.F.          ,.F.          ,{|| },.F.              ,.F.               ,""     ,"cVarBMM"             ,             ,             ,             , .F.               ,                  )
	    //oTMultiget1 := tMultiget():new( 2, 100, {| u | if( pCount() > 0, cResponse := u, cResponse ) },oDlg,250,150,(TFont():New("Courier New",0,-11, .T. , .T. )),.F.,,,,.T.,,.F.,,.F.,.F.,.T.,,,.F.,, )

		ACTIVATE MSDIALOG oDlg
	Endif
	_aDados := {}
	if lCont
		For nX:=1 to len(aAMark)
			aRegLst:=aAMark[nX]
			If aRegLst[1]
				// aLinRet:={}
				// For nlk:=1 to len(aColRet)
				// 	aadd(aLinRet,aRegLst[aColRet[nlk]])
				// next
				aaDD(_aDados,aRegLst[2]) // aRegLst[2]
			Endif
		Next
	endif
	DeleteObject(oOk)
	DeleteObject(oNo)
Return(_aDados)

Static Function fKeyPress(oObjeto, cTextoComp, nKey,o4Refres,aArrayT,nColPos)
   Local cTexDigit := Alltrim(cTextoComp)
   Local nTamDigit := Len(cTexDigit)
   /// ColPos()
   // o4Refres:ColPos()
   if nTamDigit > 0
      nPos := ASCAN(aArrayT, {|x| left(alltrim(x[nColPos]),nTamDigit) == cTexDigit} )
      if nPos >0
         o4Refres:GoPosition(nPos)
         o4Refres:Refresh()
      endif
   endif
Return

static function LFHeadOrd(oList, aArray, nColClick,lLeg)
   Static nColAnt
   DEFAULT lLeg := .F.
   if nColAnt == nil
      nColAnt := 0
   endif
   if  lLeg
      if nColClick == 0
         return
      endif
   endif
   if oLis:ColPos() >1
//   if nColAnt <> nColClick
      Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] }) //Ordena o array
      oList:Refresh()
      nColAnt := nColClick
   endif
Return


static function LfAdMrCl(__aAMark)
	Local nIndex := 1
	For nIndex := 1 To Len( __aAMark )
		ASize( __aAMark[ nIndex ], Len( __aAMark[ nIndex ] ) + 1 )
		AIns( __aAMark[ nIndex ], 1 )
		__aAMark[ nIndex, 1 ] := .F.
	Next
Return(__aAMark)

static Function MarkSXs(__aAMark,aTAbCnf)
	Local nIndex := 1
	For nIndex := 1 To Len( __aAMark )
		if (nPos:=Ascan(aTAbCnf,{|X| X[1] == __aAMark[nIndex,2]})) > 0
			__aAMark[ nIndex, 1 ] := .T.
		endif
	Next
Return(__aAMark)
Static Function Troca(nIt, aArray,lValTam )
	//MarkAll(aArray)
	aArray[nIt, 1]:= !aArray[nIt, 1]
	if lValTam
		if !(VeridTam(aArray[nIt, 2]))
			aArray[nIt, 1]:= !aArray[nIt, 1]
		endif
	endif
Return(aArray)

static function VeridTam(cTabEsc)
	Local aAreTMP := getarea()
	Local nPos:=Ascan(aStrSZ,{|X| X[1] == cTabEsc})
	Local lRet := .T.
	Local lNoFiltro:=.T.
	if nPos >0
		lNoFiltro:= Empty(aStrSZ[nPos,2])
	endif
	if lNoFiltro
		cRegTmp:=alltrim(cvaltochar((LfLastRcn(cTabEsc))))
		if val(cRegTmp) > 1000
			lRet := .F.
			if FWAlertYesNo("Tabela "+cTabEsc+" com muitos Registros("+cRegTmp+"), Dejesa continuar?", "LeefBK")
				lRet := .T.
			endif
		endif
	endif
	restarea(aAreTmp)
return(lRet)


Static Function MarkAll(aArray)
	Local nY := 0
	For nY := 1 to len(aArray)
		aArray[nY, 1] := .F.
	Next
Return(aArray)


Static Function LfERPtbs(oSay)
	Local aAREA2X := getarea()
	Local aTabErp := {}
	Local nCntRg	:= 0
	Default oSay := Nil
	SX2->(dbSetOrder(1))
	SX2->(dbGoTop())
	While !(SX2->(EOF()))
		nCntRg++
		if Mod(nCntRg,5) == 0
			ctxt:="Montando Array("+Alltrim(cValtochar(len(aTabErp)))+") para o Grid...  "+SX2->X2_CHAVE+' - '+alltrim( SX2->X2_NOME)
			oSay:SetText(ctxt)
			ProcessMessages()
		endif
		aadd(aTabErp,{SX2->X2_CHAVE,SX2->X2_NOME})
		SX2->(dbskip())
	Enddo
	Restarea(aAREA2X)
return(aTabErp)





Static Function Mrk7Prop( oModel As Object, nOpcao As Numeric, oStruct As Object )
	//Bloqueia alteracoes em todos os campos
	//da grid com excecao do campo de selecao
	Do Case
	Case nOpcao == 1	//Model
		oStruct:SetProperty("*",	MODEL_FIELD_OBRIGAT, 	.F.)
		oStruct:SetProperty("*", 	MODEL_FIELD_WHEN, 		{|| .F. })
		oStruct:SetProperty("OK",	MODEL_FIELD_WHEN, 		{|| .T. })
	Case nOpcao == 2	//View
		oStruct:SetProperty("*", 	MVC_VIEW_CANCHANGE, .F.)
		oStruct:SetProperty("OK", 	MVC_VIEW_CANCHANGE, .T.)
	EndCase
Return

Static Function MrkAddCol( nOpcao As Numeric, oStruct As Object, bValid As Codeblock, cTitMrkFld)
	Local bBlock As Codeblock
	Default bValid 	:= NIL
	Default nFolder := 0
	Default cTitMrkFld := "Selecionar"
	bBlock := {||}
	Do Case
	Case nOpcao == 1	//Model
		oStruct:AddField(		cTitMrkFld						,;	//[01]  C   Titulo do campo		//"Conciliar"
		cTitMrkFld						,;	//[02]  C   ToolTip do campo	//"Conciliar"
		"OK"						,;	//[03]  C   Id do Field
		"L"							,;	//[04]  C   Tipo do campo
		1							,;	//[05]  N   Tamanho do campo - Usar: TamSX3("XXX_CAMPO")[1] quando necessario
		0							,;	//[06]  N   Decimal do campo - Usar: TamSX3("XXX_CAMPO")[2] quando necessario
		bValid						,;	//[07]  B   Code-block de validação do campo
		NIL							,;	//[08]  B   Code-block de validação When do campo
		NIL							,;	//[09]  A   Lista de valores permitido do campo - Combo. Ex.: "S=Sim;N=Nao"
		.F.							,;	//[10]  L   Indica se o campo tem preenchimento obrigatório
		NIL							,;	//[11]  B   Code-block de inicializacao do campo
		.F.							,;	//[12]  L   Indica se trata-se de um campo chave
		.F.							,;	//[13]  L   Indica se o campo pode receber valor em uma operação de update.
		.F.							)	//[14]  L   Indica se o campo é virtual

	Case nOpcao == 2	//View
		oStruct:AddField(	"OK"							,;	// [01]  C   Nome do Campo
		"01"							,;	// [02]  C   Ordem
		cTitMrkFld							,;	// [03]  C   Titulo do campo		//"Conciliar"
		cTitMrkFld							,;	// [04]  C   Descricao do campo		//"Conciliar"
		NIL								,;	// [05]  A   Array com Help
		"Check"							,;	// [06]  C   Tipo do campo
		NIL								,;	// [07]  C   Picture
		NIL								,;	// [08]  B   Bloco de Picture Var
		NIL								,;	// [09]  C   Consulta F3
		NIL								,;	// [10]  L   Indica se o campo é alteravel
		NIL								,;	// [11]  C   Pasta do campo
		NIL								,;	// [12]  C   Agrupamento do campo
		NIL								,;	// [13]  A   Lista de valores permitido do campo (Combo)
		NIL								,;	// [14]  N   Tamanho maximo da maior opção do combo
		NIL								,;	// [15]  C   Inicializador de Browse
		NIL								,;	// [16]  L   Indica se o campo é virtual
		NIL								,;	// [17]  C   Picture Variavel
		NIL								)	// [18]  L   Indica pulo de linha após o campo

	EndCase

Return
