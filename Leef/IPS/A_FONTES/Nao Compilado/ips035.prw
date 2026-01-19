#include "protheus.ch"


user function IPS037()
dDbUseArea(.T.,, "\CEP\CEP.dbf", "TMP", .T., .F.)
DbSelectArea("TMP")           

nrecno:=LASTREC()
alert("Total de Reg. p/ Importar: "+str(nrecno))

DBGOTOP()


DO WHILE !EOF()

DbSelectAREA("ZAB")
RecLOCK("ZAB",.t.)
ZAB_CIDADE:=TMP->ZZ9_CIDADE
ZZ9_UF    :=TMP->ZZ9_UF
MSUNLOCK()




DBSELECTAREA("TMP")
DBSKIP()
ENDDO

ALERT("IMPORTACAO CLIENTES PETROQUIMICA ENCERRADO.")
RETURN NIL