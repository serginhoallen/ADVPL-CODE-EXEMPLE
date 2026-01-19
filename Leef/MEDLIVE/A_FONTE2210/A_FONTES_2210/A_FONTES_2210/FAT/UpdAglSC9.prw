#include "protheus.ch"

// Faz aglutinação em batch
//CHAMADO PELO AGENDADOR DE TAREFAS DO WINDOWS 
//TAREFA Excluir Tarefas Multiplas
//D:\TOTVS\ERP_CLIENT\SMARTCLIENT_X64\smartclient.exe
//-c=leef -p=u_updaglsc9 -e=leef4 -m
User Function UpdAglSC9()
RPCSetEnv("01","0101",,,"FAT")

BEGINSQL ALIAS "AGLSC9"

SELECT C9_FILIAL,C9_DATALIB,C9_PEDIDO,C9_ITEM,C9_LOTECTL,COUNT(*) FROM %table:SC9% SC9
WHERE SC9.%NOTDEL% AND C9_BLEST = '' AND C9_ORDSEP = ''
GROUP BY C9_FILIAL,C9_DATALIB,C9_PEDIDO,C9_ITEM,C9_LOTECTL
HAVING COUNT(*) > 1

ENDSQL

//SELECT DISTINCT C9_PEDIDO,C9_ITEM FROM  %table:SC9% SC9,%table:SC6% SC6 WHERE C9_BLEST = '' AND C9_ORDSEP = '' 
//AND SC9.%NOTDEL%  AND SC6.%NOTDEL% 
//AND C6_FILIAL = C9_FILIAL AND C6_NUM = C9_PEDIDO AND C6_ITEM = C9_ITEM AND C6_PRODUTO = C9_PRODUTO

DBSelectArea("AGLSC9")
DBgotop()
While !eof()
    U_REFAZSC9(AGLSC9->C9_PEDIDO,AGLSC9->C9_ITEM)

    DBSelectArea("AGLSC9")
    DBSkip()
Enddo


aglsc9->( DBCLOSEAREA( ))
RpcClearEnv()
MsgInfo("Rotina concluida com sucesso!")
Return

//-------------------------------------------------------
//Função SchedDef
//-------------------------------------------------------
Static Function SchedDef(aEmp)
	Local aParam := {} as Array

	aParam := {	 ;
		"P"         ,;  // Tipo: R para relatorio P para processo
	nil 	,;  // Pergunte do relatorio, caso nao use passar "PARAMDEF"
	""       ,;  // Alias
	nil        ,;  // Array de ordens
	nil			,;
		}
Return aParam
