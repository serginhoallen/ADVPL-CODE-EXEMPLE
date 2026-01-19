#include "protheus.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCHECKTOP_AP5บAutor  ณMicrosiga           บ Data ณ  07/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ     MARGINI EDITION                                          บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

User Function checktop()
Private _lEnd := .F.
Processa({|_lEnd| checkproc()},"Acertando a Top_Field no Banco de Dados")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCHECKTOP_AP5บAutor  ณMicrosiga           บ Data ณ  07/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                              บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function checkproc()
Local _cEmpAnt,_cFilOri
Local _cBanco		:= Alltrim(Upper(TCGetDb()))
Private _aCamposSX3	:= {}
Private _cUsertable	:=""
Private _cMsgStopa	:= "N"
Private _cOwnertable

msgalert("Esta rotina tem o objetivo de ajustar a TOP_FIELD baseando-se no arquivo SX3 atual.Esta rotina gera uma tabela de resultado CHECKTOP no banco de dados para conferencia.Esta rotina funciona somente para banco de dados.")

If MsgYesNo("Avisa sobre correcao S/N",OemToAnsi('ATENCAO'))
	_cMsgStopa:="S"
EndIf

If !MsgYesNo("Inicia a execu็ใo S/N ? ",OemToAnsi('ATENCAO'))
	Return
EndIf

dbSelectArea("SM0")
dbGotop()
_cEmpAnt := "@@"
_cFilOri := SM0->M0_CODIGO
While !Eof()
	// efetua a validacao para todas as empresas.
	If SM0->M0_CODIGO == _cEmpAnt
		dbSkip()
		LOOP
	EndIf
	_cEmpAnt		:= SM0->M0_CODIGO
	If ALLTRIM(Upper(_cBanco)) <> "POSTGRES"		// Postgres nao trata dbowner
		_cUsertable	:= CheckUser()
		If Empty(_cUsertable)
			CheckLOG()
			msgstop('Para dar continuidade neste processo; voce precisa reiniciar o servico do TOPCONNECT,; logo apos carregue este programa novamente.')
			Return
		EndIf
	EndIf

	// Verifica a Existencia das tabelas de configuracao no startpath
	If !File("\"+curdir()+"\SX3"+SM0->M0_CODIGO+"0"+GetdbExtension())
	    dbSelectArea("SM0")
		SM0->( dbSkip() )
		Loop
	EndIF
		
	SX2->( dbCloseArea() )		// Re-abertura do SX2 de cada empresa para normatizar geral.
	dbUseArea(.T.,__LocalDriver,"SX2"+SM0->M0_CODIGO+"0","SX2")
	IndRegua("SX2","SX2TRB","X2_CHAVE",,,"REINDEXANDO SX2"+SM0->M0_CODIGO+"0")
	SX2->( dbClearFilter() )
	SX2->( dbGotop() )
	ProcRegua( SX2->( LastRec() ) )
	While !SX2->( Eof() )
		IncProc("Analisando Tabela "+AllTrim(SX2->X2_CHAVE)+". Empresa "+SM0->M0_CODIGO)
		// Caso a tabela nao contenha o numero da empresa (Ex. 010), nao entra na rotina de atualizacao
		If !(SX2->X2_CHAVE $ ("HM0","SR5","SYN","SYO"))	// Lista de exclusao da rotina, estas tabelas nao serao normalizadas
			nRecnoAt := SX2->(Recno())
			U_CheckTabela(SX2->X2_CHAVE,SX2->X2_ARQUIVO,_cBanco, nRecnoAt)
		EndIf
		SX2->( dbSkip() )
	End
	dbSelectArea("SM0")
	dbSkip()
End
msgstop("Processo concluido. ; Reinicialize o Servico do TopConnect; As modIficacoes foram registradas na tabela CHECKTOP.")
Return(.T.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerIfica a existencia e a possiblidade de abertura da tabela no banco ณ
//ณCaso a tabela exista no banco, serao criados os registros na TOP_FIELDณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
User Function CheckTabela(_cAlias,_cArquivo,_cBanco, nRecnoAt)
Local _aStru,_ni,_cQuery, _nPos, _nPos1,_nPos2,_nPos3, _nPos4, _lErro, _lCria, _nCount
//_cArquivo := Upper(RetSqlName(Alltrim(_cArquivo)))
_cArquivo := Upper(Alltrim(_cArquivo))
If "."$ _cArquivo
	_cArquivo := Subs(_cArquivo,1,AT(".",_cArquivo)-1)
EndIf
//If !TCCanOpen(RetSQLName(_cArquivo))
If !TCCanOpen(_cArquivo)
	Return nil
EndIf

// Verificar na checktop se existe log de hoje para esta tabela ....
If !CheckLOG(_cArquivo,_cBanco)
	Return nil
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega Estrutura do dicionario de dados da tabela corrente ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_aCamposSX3 := {}
DbSelectArea("SX3")
DbSeek(_cAlias)
While !Eof() .And. X3_ARQUIVO == _cAlias
   If X3_CONTEXT != "V" .and. X3_TIPO $ "N|D|L|M"
	  AADD(_aCamposSX3,{X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL})
   EndIf
   DbSelectArea("SX3")
   DbSkip()
EndDo
                                      
// Carrega Estrutura do dicionario de dados da tabela corrente em funcao da TOP_FIELD
// Este array tera somente os campos do Tipo Data, Numerico e Logico.
_lErro	:= .F. // Determina se a Estrutura esta com problemas
_lCria	:= .T. // Nใo existe nenhum registro da tabela corrente na top_field
_nCount	:= 0   // Contador para checar se a quantidade de registro esta dIferente
_cQuery	:= " SELECT FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC "
_cQuery	+= " FROM TOP_FIELD "
//_cQuery	+= " WHERE FIELD_TABLE LIKE '%"+RetSQLName(_cArquivo)+"%' AND FIELD_TYPE <> 'X' "
_cQuery	+= " WHERE FIELD_TABLE LIKE '%"+_cArquivo+"%' AND FIELD_TYPE <> 'X' "
_cQuery	:= ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), '__TOP', .F., .T.)
dbSelectArea("__TOP")



While !eof()
      _lCria := .F.
      _nPos := AScan(_aCamposSX3,{|x| alltrim(x[1]) == alltrim(FIELD_NAME)} )
	  If _nPos = 0
	     _lErro := .T.
	     exit
	  EndIf
      _cType := iIf(alltrim(FIELD_TYPE)=='P','N',alltrim(FIELD_TYPE))
	  If !(_aCamposSX3[_nPos][2] == _cType .and. alltrim(str(_aCamposSX3[_nPos][3])) == alltrim(FIELD_PREC) .and. ;
	       alltrim(str(_aCamposSX3[_nPos][4])) == alltrim(FIELD_DEC) ) 
	      _lErro := .T. 
      EndIf   
      _nCount++
      dbskip()
end
__TOP->( dbCloseArea() )

// _lCria				<==> VerIfica se existem campos necessarios a serem criados na TOP_FIELD
// len(_aCamposSX3) > 0	<==> Verifica se o Array de campos contem os campos para a alteracao
If _lCria .and. len(_aCamposSX3) > 0   
   _nPos1 := AScan(_aCamposSX3,{|x| alltrim(x[2]) == 'N' })
   _nPos2 := AScan(_aCamposSX3,{|x| alltrim(x[2]) == 'D' })
   _nPos3 := AScan(_aCamposSX3,{|x| alltrim(x[2]) == 'L' })
   _nPos4 := AScan(_aCamposSX3,{|x| alltrim(x[2]) == 'M' })
   If (_nPos1=0 .and. _nPos2=0 .and. _nPos3=0 .and. _nPos4=0)
      _lErro := .T.
   EndIf
EndIf		           
   
If _lErro .or. (_nCount <> len(_aCamposSX3)) // Se Verdadeiro deve recriar sua estrutura na top_field
    If _cMsgStopa == "S"
       msgstop("Tabela "+_cArquivo+" sera ajustada.Tecle enter para continuar")
    EndIf

    // Elimina estrutura da tabela original 
    _cQuery := " DELETE FROM TOP_FIELD "
	//_cQuery += " WHERE FIELD_TABLE LIKE '%"+RetSqlName(_cArquivo)+"%' "
	_cQuery += " WHERE FIELD_TABLE LIKE '%"+_cArquivo+"%' "
	_cQuery := Parse(_cQuery)
    TCSQLEXEC(_cQuery)
    If substr(_cBanco,1,6) == "ORACLE"
  	   TCSQLEXEC("COMMIT")
    EndIf

    // Cria registros necessarios na TABELA TOP_FIELD
	For _ni := 1 to len(_aCamposSX3)
        _cType := iIf(_aCamposSX3[_ni][2]=='N','P',_aCamposSX3[_ni][2])

		// Atualiza TOP_FIELD
	    _cQuery := " INSERT INTO TOP_FIELD (FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC)  "
    	//_cQuery += " VALUES ('"+_cUsertable+RetSQLName(_cArquivo)+"','"+_aCamposSX3[_ni][1]+"','"+_cType+"','"+alltrim(str(_aCamposSX3[_ni][3]))+"','"+alltrim(str(_aCamposSX3[_ni][4]))+"')"
    	_cQuery += " VALUES ('"+_cUsertable+_cArquivo+"','"+_aCamposSX3[_ni][1]+"','"+_cType+"','"+alltrim(str(_aCamposSX3[_ni][3]))+"','"+alltrim(str(_aCamposSX3[_ni][4]))+"')"
    	TCSQLEXEC(_cQuery)
	    If substr(_cBanco,1,6) == "ORACLE"
 		   TCSQLEXEC("COMMIT")
	    EndIf

		// Atualiza tabela CHECKTOP 
		_cQuery := " SELECT MAX(R_E_C_N_O_) RECNO "
  	 	_cQuery += " FROM CHECKTOP "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), '__TOP', .F., .T.)
	    _cQuery := " INSERT INTO CHECKTOP  (CHK_TABLE, CHK_NAME, CHK_TYPE, CHK_PREC, CHK_DEC, CHK_DAT,R_E_C_N_O_)  "
    	//_cQuery += " VALUES ('"+_cUsertable+RetSQLName(_cArquivo)+"','"+Alltrim(_aCamposSX3[_ni][1])+"','"+Alltrim(_cType)+"','"+Alltrim(str(_aCamposSX3[_ni][3]))+"','"+Alltrim(str(_aCamposSX3[_ni][4], 0))+"','"+DTOS(dDataBase)+"',"+Alltrim(str(RECNO + 1, 0))+")"
    	_cQuery += " VALUES ('"+_cUsertable+_cArquivo+"','"+Alltrim(_aCamposSX3[_ni][1])+"','"+Alltrim(_cType)+"','"+Alltrim(str(_aCamposSX3[_ni][3]))+"','"+Alltrim(str(_aCamposSX3[_ni][4], 0))+"','"+DTOS(dDataBase)+"',"+Alltrim(str(RECNO + 1, 0))+")"
    	__TOP->( dbCloseArea() )
    	TCSQLEXEC(_cQuery)
	    If substr(_cBanco,1,6) == "ORACLE"
 		   TCSQLEXEC("COMMIT")
	    EndIf
	next _ni

	// Atualiza TOP_FIELD
    _cQuery := " INSERT INTO TOP_FIELD (FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC)  "
   	//_cQuery += " VALUES ('"+_cUsertable+RetSQLName(_cArquivo)+"','@@HAS_DFT_VAL@@','X','0','0') "
   	_cQuery += " VALUES ('"+_cUsertable+_cArquivo+"','@@HAS_DFT_VAL@@','X','0','0') "
   	TCSQLEXEC(_cQuery)
    If substr(_cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    EndIf

	// Atualiza tabela CHECKTOP 
	_cQuery := " SELECT MAX(R_E_C_N_O_) RECNO "
 	_cQuery += " FROM CHECKTOP "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), '__TOP', .F., .T.)
    _cQuery := " INSERT INTO CHECKTOP  (CHK_TABLE, CHK_NAME, CHK_TYPE, CHK_PREC, CHK_DEC, CHK_DAT,R_E_C_N_O_)  "
  	//_cQuery += " VALUES ('"+Alltrim(_cUsertable+RetSQLName(_cArquivo))+"','@@HAS_DFT_VAL@@','X','0','0','"+dtos(ddatabase)+"',"+str(RECNO + 1)+") "
  	_cQuery += " VALUES ('"+Alltrim(_cUsertable+_cArquivo)+"','@@HAS_DFT_VAL@@','X','0','0','"+dtos(ddatabase)+"',"+str(RECNO + 1)+") "
  	__TOP->( dbCloseArea() )
  	TCSQLEXEC(_cQuery)

    If substr(_cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    EndIf
EndIf

DbSelectArea("SX2")
MsGoto(nRecnoAt)

Return

Static Function checkuser()
Local __cUsertable := ''
Local _cQuery
If TCCanOpen("TOP_FIELD")
	_cQuery := " SELECT FIELD_TABLE "
    _cQuery += " FROM TOP_FIELD "
    _cQuery += " WHERE FIELD_TABLE LIKE '%CHECKTOP%'"
    dbUseArea(.T.,"TOPCONN", TCGenQry(,,_cQuery), '__TOP', .F., .T.)
    __cUsertable := substr(alltrim(FIELD_TABLE),1,AT(".",alltrim(FIELD_TABLE)))
    __TOP->( dbCloseArea() )
	If Empty(__cUsertable)
	   TCDelfile("CHECKTOP")
	EndIf
Else
	__cUsertable := ""
EndIf
Return(__cUsertable)

Static Function CheckLOG(_cArqLog,_cBancoLog)
Local __cQueryLog,_lAtualiza,_aCamposCHK := {}
// Cria arquivo CHECKTOP DE LOG DE INFORMACOES ALTERADAS NA TABELA TOP_FIELD
If TCCanOpen("CHECKTOP")
	//__cQueryLog	:= "SELECT COUNT(*) TOTAL FROM CHECKTOP WHERE D_E_L_E_T_ = '' AND CHK_DAT <> '"+dtos(dDataBase)+"' AND CHK_TABLE LIKE '%"+RetSQLName(Alltrim(_cArqLog))+"%'"
	__cQueryLog	:= "SELECT COUNT(*) TOTAL FROM CHECKTOP WHERE D_E_L_E_T_ = '' AND CHK_DAT <> '"+dtos(dDataBase)+"' AND CHK_TABLE LIKE '%"+Alltrim(_cArqLog)+"%'"
	__cQueryLog	:= Parse(__cQueryLog)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,__cQueryLog),'__TOP',.F.,.T.)
	// Verifica se ja foi efetuado algum teste na data de "HOJE"
	_lAtualiza	:= Iif(__TOP->TOTAL >= 0,.T.,.F.)
	If __TOP->TOTAL > 0
		//_cQryLog	:= "DELETE FROM CHECKTOP WHERE D_E_L_E_T_ = '' AND CHK_DAT <> '"+DTOS(dDataBase)+"' AND CHK_TABLE LIKE '%"+RetSQLName(Alltrim(_cArqLog))+"%'"
		_cQryLog	:= "DELETE FROM CHECKTOP WHERE D_E_L_E_T_ = '' AND CHK_DAT <> '"+DTOS(dDataBase)+"' AND CHK_TABLE LIKE '%"+Alltrim(_cArqLog)+"%'"
		_cQryLog	:= Parse(_cQryLog)
		TCSQLEXEC(_cQryLog)
	    If SubStr(_cBancoLog,1,6) == "ORACLE"
	 	   TCSQLEXEC("COMMIT")
	    EndIf
	 EndIf
	__TOP->( dbCloseArea() )
Else  //If !( TCCanOpen("CHECKTOP") )
	AADD(_aCamposCHK,{'CHK_TABLE','C',64,0})
	AADD(_aCamposCHK,{'CHK_NAME' ,'C',32,0})
	AADD(_aCamposCHK,{'CHK_TYPE' ,'C',2 ,0})
	AADD(_aCamposCHK,{'CHK_PREC' ,'C',4 ,0})
	AADD(_aCamposCHK,{'CHK_DEC'  ,'C',4 ,0})
	AADD(_aCamposCHK,{'CHK_NUM'  ,'N',2 ,0})
	AADD(_aCamposCHK,{'CHK_DAT'  ,'D',8 ,0})
	AADD(_aCamposCHK,{'CHK_LOG'  ,'L',1 ,0})
	dbCreate("CHECKTOP",_aCamposCHK,"TOPCONN")
EndIf
Return(_lAtualiza)