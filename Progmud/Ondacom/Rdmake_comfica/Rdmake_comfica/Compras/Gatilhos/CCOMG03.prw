#Include "Rwmake.ch"
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

/*/f/
���������������������������������������������������������������������������������������������������������������������������������������������������
<Descricao>	 : CCOMG03 - Numera��o automatica pedido de compra
<Data>		 : 20/11/2024
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
���������������������������������������������������������������������������������������������������������������������������������������������������
*/

User Function CCOMG03()

	Local _cAliasB 	:= GetNextAlias()
	Local cCodigo 	:= ""//GetNumSC7()
	Local lAchou	:= .F.

	cCodigo := FWGetSX5("ZZ","02")[1][4]

	While !lAchou
		
		_Qryb := "SELECT TOP 1 C7_NUM "
		_Qryb += "FROM "+RetSqlName("SC7")+" SC7 WHERE SC7.D_E_L_E_T_ <> '*' AND C7_NUM = '"+cCodigo+"' ORDER BY SC7.R_E_C_N_O_ DESC "

		Iif(Select(_cAliasB)>0,(_cAliasB)->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,_Qryb),_cAliasB,.F.,.T.)
		(_cAliasB)->(dbGoTop())

		If (_cAliasB)->(!EoF())
			cCodigo := StrZero((Val((_cAliasB)->C7_NUM) + 1), 6)
		Else
			lAchou := .T.
		EndIf
		
		(_cAliasB)->(dbCloseArea())

	End

	cCodAux	:= Soma1(cCodigo)
	FwPutSX5(, "ZZ", '02', cCodAux, cCodAux, cCodAux)

Return(cCodigo)
