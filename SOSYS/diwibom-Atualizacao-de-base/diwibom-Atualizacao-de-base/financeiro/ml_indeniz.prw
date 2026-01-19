#include "rwmake.ch"

// Programa: ML_INDENIZ
// Autor...: Alexandre Dalpiaz
// Data....: 03/06/03
// Funçao..: Gatilhos para calculo das indenizaçoes no campo C5_CLIENTE

User Function ML_INDENIZ()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄL¿
//³Somente traz o saldo da indenizacao se o tipo digitado for 01   ³
//³que é desconto na nota fiscal. Campo a ser atualizado C5_DESCONT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLÙ

_aAlias := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as indenizacoes do cliente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cQuery := "SELECT SUM(ZB_SALDO) INDENIZA "
_cQuery += " FROM " + RetSqlName('SZB')
_cQuery += " WHERE D_E_L_E_T_ <> '*' "
_cQuery += " AND ZB_CLIENTE = '" + M->C5_CLIENTE + "' "
_cQuery += " AND ZB_SALDO > 0 "
//_cQuery += " AND ZB_STATUS = '2' "        // liberado
//_cQuery += " AND ZB_SITUA IN ('6','7') "        // liberado
_cQuery += " AND ZB_SITUA IN ('11') "        // liberado para pagamento
_cQuery += " AND ZB_TIPO = '01' "         // indenizacao na nota fiscal
_cQuery += " AND ZB_RESERV = ' ' "        // reservado = ' ' 
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TMPIND',.f.,.f.)

_nRet := 0
If !eof()
	_nRet := TMPIND->INDENIZA
EndIf                     

DbCloseArea()

RestArea(_aAlias)

Return(_nRet)