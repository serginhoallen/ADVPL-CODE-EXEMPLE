#Include 'Protheus.ch'

/*
Função para localizar codigo de funcinoário a partir do código de usuário
*/
User Function DWPEST01()

Local _cFuncio := space(6)

_cQuery := " select RA_CODFUNC from "+RetSqlName("SRA")+" where RA_CODUSR = '"+__CUSERID+"' and D_E_L_E_T_ = ' ' "

_aRetQry = U_Qry2Array(_cQuery)

if Len(_aRetQry) > 1

	_cFuncio := _aRetQry[1][1]

Endif

Return _cFuncio

