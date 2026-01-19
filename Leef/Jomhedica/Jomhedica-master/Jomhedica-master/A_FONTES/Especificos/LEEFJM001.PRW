#INCLUDE "PROTHEUS.CH"
#INCLUDE 'TOPCONN.CH'

/*/{Protheus.doc} LEEFJM001
//Rotina para  Limpa empenhos e reservas das tabelas SB2 e SB8
@author Daniel Assis    
@since 21/10/20
@version 1.0
@type function

/*/


User Function LEB28()
	Local cSql := ""
    Local c01B2Qemp := {"SELECT B2_COD,B2_QEMP,R_E_C_N_O_ AS B2RECNO        FROM SB2010 WHERE B2_QEMP <> '0'"   ,{"B2_COD","B2_QEMP","B2RECNO"}}
    Local c01B2Rese := {"SELECT B2_COD,B2_RESERVA,R_E_C_N_O_ AS B2RECNO     FROM SB2010 WHERE B2_RESERVA <> '0'",{"B2_COD","B2_RESERVA","B2RECNO"}}
    Local c01B8Empe := {"SELECT B8_PRODUTO,B8_EMPENHO,R_E_C_N_O_ AS B8RECNO FROM SB8010 WHERE B8_EMPENHO <> '0'",{"B8_PRODUTO","B8_EMPENHO","B8RECNO"}}
    Local c06B2Qemp := {"SELECT B2_COD,B2_QEMP,R_E_C_N_O_ AS B2RECNO        FROM SB2060 WHERE B2_QEMP <> '0'"   ,{"B2_COD","B2_QEMP","B2RECNO"}}
    Local c06B2Rese := {"SELECT B2_COD,B2_RESERVA,R_E_C_N_O_ AS B2RECNO     FROM SB2060 WHERE B2_RESERVA <> '0'",{"B2_COD","B2_RESERVA","B2RECNO"}}
    Local c06B8Empe := {"SELECT B8_PRODUTO,B8_EMPENHO,R_E_C_N_O_ AS B8RECNO FROM SB8060 WHERE B8_EMPENHO <> '0'",{"B8_PRODUTO","B8_EMPENHO","B8RECNO"}}
    Local acLEB28    :={c01B2Qemp,c01B2Rese,c01B8Empe,c06B2Qemp,c06B2Rese,c06B8Empe}
    Local u01B2Qemp := "UPDATE SB2010 SET B2_QEMP = '0' WHERE B2_QEMP <> '0'"
    Local u01B2Rese := "UPDATE SB2010 SET B2_RESERVA = '0' WHERE B2_RESERVA <> '0'"
    Local u01B8Empe := "UPDATE SB8010 SET B8_EMPENHO = '0' WHERE B8_EMPENHO <> '0'"
    Local u06B2Qemp := "UPDATE SB2060 SET B2_QEMP = '0' WHERE B2_QEMP <> '0'"
    Local u06B2Rese := "UPDATE SB2060 SET B2_RESERVA = '0' WHERE B2_RESERVA <> '0'"
    Local u06B8Empe := "UPDATE SB8060 SET B8_EMPENHO = '0' WHERE B8_EMPENHO <> '0'"
    Local auLEB28   :={u01B2Qemp,u01B2Rese,u01B8Empe,u06B2Qemp,u06B2Rese,u06B8Empe}
    Local kk        :=0
    Local nx        := 0
    Local _cAlias	:= GetNextAlias()
    For kk:=1 to Len(acLEB28)
        cSql:=acLEB28[kk,1] 
        acCampos:=acLEB28[kk,2] 
        TCQUERY cSql NEW ALIAS (_cAlias)
        DbSelectArea(_cAlias)
        DbGoTop()
        If !((_cAlias)->(Eof()))
            //  Gravar conteudo em TXT
            nCampos:=len(acCampos)
            cNomTxt:=acCampos[2]
            cConteudo:=""
            // Alert("VALTYPE(nCampos) =  " + VALTYPE(nCampos)+ CRLF +     "VALTYPE(cNomTXT) =  " + VALTYPE(cNomTXT)+ CRLF    )
            For nx:=1 to nCampos
                cConteudo+= acCampos[nx] + ';'
            next nx
            cConteudo := left(cConteudo,len(cConteudo)-1) + CRLF
            While (_cAlias)->(!Eof())
                tcConteudo := ''
                For nx:=1 to nCampos
                    cNCampTMP:= acCampos[nx]
                    cCCampTMP:= &("(_cAlias)->"+cNCampTMP)
                    // Alert(cNCampTMP +"  com  " + CVALTOCHAR(cCCampTMP))
                    TcConteudo := TcConteudo + CVALTOCHAR(cCCampTMP) + ";"
                next nx
                tcConteudo := left(TcConteudo,len(TcConteudo)-1) 
                cConteudo := cConteudo + TcConteudo + CRLF
        	    (_cAlias)->(dBskip())
            EndDo
            MEMOWRITE("C:\temp\LEEFJM001_"+FWTimeStamp(1)+".TXT",cConteudo)
            // Executar o UPDATE
            cSql:=auLEB28[kk] 
    	    nStat := TCSQLExec(cSql)
	        if (nStat < 0)
		        Alert("LEEFJM001 - Erro na Alteração via Banco : TCSQLError() " + TCSQLError() )
		        DisarmTransaction()
		        Break
    	    Endif
        endif
        (_cAlias)->(DbCloseArea())
    Next kk
Return Nil
