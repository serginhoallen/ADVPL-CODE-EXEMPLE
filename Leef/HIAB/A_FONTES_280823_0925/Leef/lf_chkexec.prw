#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"

User Function ChkExec()
    Local aArea       := GetArea()
    Local lRet        := .T.
    Local cLog        := ""
    Local _CRLF        := Chr(13)+Chr(10)
    Local x := 1
    SF4->(DbSetOrder(1))
    SF4->(DbGotop())
    SF4->(DbSeek(xfilial("SF4")+space(3) ))
    if !(SF4->(EOF()))
        cLog := "---------====== LOG LEEF - SF4 - TES EM BRANCO ======----------"+_CRLF
        cLog += "Data:    "+dToC(dDataBase)+_CRLF
        cLog += "Hora:    "+Time()+_CRLF
        cLog += "Registro na SF4 :"+str((SF4->(Recno())))+_CRLF
        cLog += "Usuario: "+RetCodUsr()+" ("+UsrRetName(RetCodUsr())+")"+_CRLF
        cLog += "---------======       LISTA DE PROGRAMAS       ======----------"+_CRLF

        For x := 1 to iif(Len(ProcName())>15,15,Len(ProcName()))
            cLog += procname(x)+_CRLF
        Next
        cLog += "---------======         FIM DO LOG             ======----------"+_CRLF
        MemoWrite("\system\LFsf4_log_"+dToS(dDataBase)+"_"+StrTran(Time(), ':', '-')+".log", cLog)
        aRet := u_EnvMail('assis@leef.com.br;leonardo@leef.com.br',"TES EM BRANCO SF4",cLog, '',  '',{})
        MemoWrite("\system\LFenv_log_"+dToS(dDataBase)+"_"+StrTran(Time(), ':', '-')+".log", aRet[2])
    EndIf
    if nModulo = 10
//	   if upper(UsrRetName(RetCodUsr())) == "ADMIN"
//	        alert(" GRAVANDO LOG")
//          xLogRet:=LfEMail("assis@leef.com.br","TES EM BRANCO SF4","TESTE DE ENVIO")
//     		aRet := u_EnvMail('assis@leef.com.br',"TES EM BRANCO SF4","TESTE DE ENVIO", '',  '',{})
//          MemoWrite("\system\LFenv_mail_log_"+dToS(dDataBase)+"_"+StrTran(Time(), ':', '-')+".log", aRet[2])
//	   endif
    endif
    RestArea(aArea)
Return lRet


/*
**** -| Função para converter DTC em DBF  |- *******
 Use :  u_SX_2DBF("SX6","SX6BKP")
*/

User Function SX_2DBF(_cAliaOri,_cNewFile)
Local _cArea := Get
Local  aStruSX  := &_cAliaOri->(dbStruct())
Local  aSX := {}
Local cDbfNew := _cNewFile
Local nX := 0
// Criando DBF 
aArea := GetArea()
if Len(aStruSX) > 0 
alert("Tentando criar "+cDirDocs + "\" + cDbfNew+".dbf")
	dbCreate( cDirDocs + "\cprova\" + cDbfNew+".dbf", aStruSx,"DBFCDX" ) 
	dbUseArea( .T.,"DBFCDXADS", cDirDocs + "\system\sx06020.dtc", "TRB", .F., .F. ) 
	// dbUseArea( .T.,"DBFCDXADS", cDirDocs + "\cprova\" + cDbfNew+".dbf", cDbfNew, .F., .F. )
else
    Alert("Estrutura da SX Zerada, deu BUG ! ")
endif 
// DBCREATE( 'C:\temp\'+cDbfNew+'.dbf', aStruSX ,"DBFCDX")
// USE 'C:\temp\'+cDbfNew+'.dbf' Alias &cDbfNew VIA 'DBFCDX' NEW
DbSelectArea(cDbfNew)
DbClorearea()
RestArea(aArea)
 
/*
DbSelectArea(_cAliaOri)
&_cAliaOri->(DbGotop())
Do while !(&_cAliaOri->(eof()))
		aSX := {}
		For nX := 1 To Len(aStruSX)
			aadd(aSX,FieldGet(FieldPos(aStruSX[nX][1])))
		Next nX
		DbSelectArea(cDbfNew)
		RecLock(cDbfNew,.T.)
		For nX := 1 To Len(aStruSX)
			FieldPut(nX,aSX[nX])
	    Next nX
	    MsUnlock()
		DbSelectArea(_cAliaOri)
	    &_cAliaOri->(DbSkip())
Enddo
*/				     
Return

