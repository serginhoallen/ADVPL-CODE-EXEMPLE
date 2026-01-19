#include "rwmake.ch"

// Programa: ML_NUMIND
// Autor...: Eleandro Casagrande
// Data....: Abr/2005
// Funçao..: Gatilho para trazer o numero das indenizacoes no campo C5_NUMINDE

User Function ML_NUMIND()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄL¿
//³Somente traz o numeros das indenizacoes se o tipo digitado = 01 ³
//³que é desconto na nota fiscal. Campo a ser atualizado C5_NUMINDE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLÙ

_aAlias := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica os numeros das indenizacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cQuery := "SELECT ZB_CODIGO CODIGO"
_cQuery += " FROM " + RetSqlName('SZB')
_cQuery += " WHERE D_E_L_E_T_ <> '*' "
_cQuery += " AND ZB_CLIENTE = '" + M->C5_CLIENTE + "' "
_cQuery += " AND ZB_SALDO > 0 "
//_cQuery += " AND ZB_STATUS = '2' "        // liberado
//_cQuery += " AND ZB_SITUA IN ('6','7') "        // liberado
_cQuery += " AND ZB_SITUA IN ('11') "        // liberado
_cQuery += " AND ZB_TIPO = '01' "         // indenizacao na nota fiscal
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TMPIND',.f.,.f.)

_nRet := ""
If !eof()  
   do while ! eof()
   	_nRet := _nRet + TMPIND->CODIGO + "/"
   	dbskip()
   enddo 	
EndIf                     

DbCloseArea()

RestArea(_aAlias)

Return(_nRet)