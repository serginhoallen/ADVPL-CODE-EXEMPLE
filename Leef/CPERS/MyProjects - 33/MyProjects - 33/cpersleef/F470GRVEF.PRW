#INCLUDE "rwmake.ch"

/*/
ExecBlock para Gravar o numero do deposito identificado do banco , na conciliacao automatica
Tecnico:Ulisses-SigaPOA
Data:22/04/07

Alterado em 30/04/07 por Jean Rehermann
A gravação deve usar o arquivo temporário e não as variáveis de memória
/*/

User Function F470GRVEF()

Local _aAreaSE5 := SE5->( GetArea() )

If AllTrim(TRB->DESCRMOV) == "DEP.IDE.IA-DINHE" .Or. AllTrim(TRB->DESCRMOV) == "DEP.DIN-COR.BANC" .Or. AllTrim(TRB->DESCRMOV) == "DEP.IDENT.DINHEI"
	 
	SE5->(dbGoTo(NEWSE5->(RECNO())))
 	RecLock("SE5",.F.)
 	SE5->E5_NUMIDEN	:= TRB->NUMMOV
 	MsUnlock()

Endif

RestArea( _aAreaSE5 )

Return .T.
