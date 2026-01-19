#include "rwmake.ch"
#Include "topconn.ch" 

User Function PONAP160()

cUpd__ := ""
cUpd__ := "UPDATE " + RETSQLNAME("SRA") + " SET RA_XHRDIA = B.R6_XHRDIA, RA_XCDESCA = B.R6_XCDESCA "
cUpd__ += "FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR6") + " B "
cUpd__ += "WHERE RA_FILIAL = '" + SPF->PF_FILIAL + "' "
cUpd__ += "AND RA_MAT = '" + SPF->PF_MAT + "' " 
cUpd__ += "AND R6_TURNO = '" + SPF->PF_TURNOPA + "' " 
TcSqlExec(cUpd__)

Return