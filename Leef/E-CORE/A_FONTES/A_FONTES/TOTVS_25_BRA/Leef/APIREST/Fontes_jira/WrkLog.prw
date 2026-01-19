
#INCLUDE "TOTVS.CH"
#Include "Protheus.ch"
#Include 'TBICONN.ch'
#include "rwmake.ch"
#INCLUDE "RESTFUL.CH"



User Function IWrkLg(targetDir)
   Private cRetorno := ''
   Default targetDir := GetFilee()
   Processa( { |lEnd| U_ImpWL(targetDir,@lEnd) } , "Aguarde...","Processando Arquivo ..." + CRLF + targetDir , .T. )
    if !(empty(cRetorno))
        Sav2File(cRetorno)
    endif
Return



static Function GetFilee()
	Local targetDir
	targetDir:= cGetFile( '*.*|*.*' , 'All Files (*.*)', 0, 'C:\temp\', .F.,/*nOR( GETF_LOCALHARD, GETF_RETDIRECTORY )*/ GETF_LOCALHARD ,.T., .T. )
Return(targetDir)

static Function Sav2File(cArqTxt)
	Local targetDir
	Local cArqSav := "Retorno_export_wrklog_jira_"+fwtimestamp(1)+".TXT"
	targetDir:= cGetFile( '*.txt|'+cArqSav , 'Text (Txt)', 0, 'C:\temp\', .F.,/*nOR( GETF_LOCALHARD, GETF_RETDIRECTORY )*/ GETF_LOCALHARD ,.T., .T. )
	if !(cArqSav$targetDir)
		if right(alltrim(targetDir),1)='\'
			targetDir:=alltrim(targetDir)+cArqSav
		else
			targetDir:=alltrim(targetDir)+'\'+cArqSav
		endif
	endif
	if !(MEMOWRIT(targetDir,cArqTxt))
		MSgAlter("Não foi possivel executar a gravação do arquivo -> "+targetDir )  // "Não foi possivel executar a gravação do arquivo"
	endif
Return()


User Function ImpWL(cArqTxt,lEnd)
	local aWrkLog  := {}
    local kk := 0
	// Abre o arquivo

		local nHandle := FT_FUse(cArqTxt)
	// Se houver erro de abertura abandona processamento
	if nHandle = -1
		alert("problemas na abertura do Arquivo "+cArqTxt)
		return
	endif
	aWrkLog:={}
	// Posiciona na primeria linha
	FT_FGoTop()
	// Retorna o número de linhas do arquivo
	nLast := FT_FLastRec()
	cabec:={}
	While !FT_FEOF()
		cLine  := FT_FReadLn()
		// Retorna a linha corrente
		nRecno := FT_FRecno()
//		MsgAlert( "Linha: " + cLine + " - Recno: " + StrZero(nRecno,3) )
		aPrdLido:=StrTokArr( cLine, ";" )
      	if len(cabec)=0
            aadd(cabec,aPrdLido) 
        else    
		    aadd(aWrkLog,aPrdLido)
        endif    
		// 	nPos:=aScan(aPrd, {|x| AllTrim(x)==aPrdLido[1]})
		FT_FSKIP()
	End
	ProcRegua(Len(aWrkLog))

	// Fecha o Arquivo
	FT_FUSE()
	For kk:=1 to len(aWrkLog)
		If lEnd
			Alert("Processamento cancelado!")
			Exit
		Endif	
		c_json:=strtran(aWrkLog[kk,9], "'", '"')
		cGrupoEmp:=aWrkLog[kk,1] + ',0101'
		IncProc("Empresa:"+cGrupoEmp+ " Registro(" + str(kk,6) + ")" )
		EnvRest(cGrupoEmp,c_json,@cRetorno)
	Next kk
return

static function EnvRest(_cGrpEmp,cJson,cRetorno)
	local oRestClient   := fwRest():New("http://localhost:8080/rest")
    local cRetJson      :=""
    Local aHeader := {}
	AAdd(aHeader, "Content-Type: application/json; charset=UTF-8")
	AAdd(aHeader, "Accept: application/json")
	AAdd(aHeader, "User-Agent: Chrome/65.0 (compatible; Protheus " + GetBuild() + ")")
	AAdd(aHeader, "tenantId: "+_cGrpEmp)
	oRestClient:setPath("/ecom010")
	memowrite("c:\temp\jsonIC.txt", cJson)
	oRestClient:SetPostParams( cJson )
	If oRestClient:PUT( aHeader, cJson )
		cError := ""
		nStatus := HTTPGetStatus(@cError)
		if nStatus == 200 // FALHA
			R1:= oRestClient:getResult()
			if Empty(R1)
				cRetJson := "Erro Desconhecido"
			else
				cRetJson := strtran(r1, '\r\n', chr(13)+chr(10))
			endif
		endif
	Else
		e1:=oRestClient:getLastError()
		e2:=oRestClient:getResult()
		cRetJson := e1 + CRLF + IF(e2==nil, "", E2)
	EndIf
	if empty(cRetJson) .OR. "_OK_"$cRetJson
		//ALERT("INTEGRADO COM SUCESSO")
	else
		cRetorno += cRetJson + CRLF
	endif
	FreeObj(oRestClient)
return NIL






