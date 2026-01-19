#include "protheus.ch"


user function IPS050()

// Deletando antes de importar
DbSelectArea("ZZC")
Dbgotop()
DO WHILE !EOF()
RecLock("ZZC",.F.)
DbDelete()
MsUnlock()
DBSELECTAREA("ZZC")
DBSKIP()
ENDDO

DbUseArea(.T.,, "\PETRO\T008.DBF", "TMP", .T., .F.)
DbSelectArea("TMP")           
nrecno:=LASTREC()
alert("Total de Reg. p/ Importar: "+str(nrecno))
DBGOTOP()

NNUM:=0
DO WHILE !EOF()



DBSELECTAREA("TMP")
DBSKIP()
ENDDO

ALERT("IMPORTACAO CONTAS A RECEBER PETROQUIMICA ENCERRADO.")
RETURN NIL