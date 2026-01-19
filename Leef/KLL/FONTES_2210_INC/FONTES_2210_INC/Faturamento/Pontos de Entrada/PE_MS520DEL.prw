#include 'protheus.ch'
#include 'parmtype.ch'
#include "topconn.ch"

/*/{Protheus.doc} MS520DEL
Apaga as informações de NF na tabela D00 - antes de excluir a NF

@type function
@author Rafael Scheibler
@since 05/01/2020
@version P12.1.25

@return lRet
/*/

user function MS520DEL()

Local _cNUMNF := SF2->F2_DOC
Local _cSERNF := SF2->F2_SERIE
Local _cQuery  := ""
Local _cAlias

    _cQuery := "SELECT R_E_C_N_O_ "
    _cQuery += "FROM "+RetSqlName("D00")+" "
    _cQuery += "WHERE D00_NUMNF = '"+_cNUMNF+"' AND D00_SERNF = '"+_cSERNF+"' AND D_E_L_E_T_ <> '*' "

    TCQuery _cQuery New Alias ( _cAlias := GetNextAlias() )

    While !(_cAlias)->( Eof() )

        DbSelectArea("D00")
		D00->(DbGoTo((_cAlias)->R_E_C_N_O_))
		RecLock("D00",.F.)
			D00->D00_NUMNF := " "
			D00->D00_SERNF := " "
		MsUnlock()

        (_cAlias)->( dbSkip() )

    EndDo

    (_cAlias)->( dbCloseArea() )

Return
