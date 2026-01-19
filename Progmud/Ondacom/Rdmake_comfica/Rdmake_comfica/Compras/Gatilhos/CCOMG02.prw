#Include "Rwmake.ch"
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : CCOMG02 - Legenda do anexo banco de conhecimento
<Data>		 : 17/10/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function CCOMG02()

	Local _cLegenda := "BR_VERMELHO"
	Local _cChave   := ""
	Local cQuery    := ""


	_cChave := SC7->(C7_FILIAL+C7_NUM)

	if select("QRYAC9") > 0
		QRYAC9->(Dbclosearea())
	Endif

	cQuery += "SELECT top 1 AC9_CODENT FROM AC9010 AC9 WHERE AC9.AC9_FILENT = '"+SC7->C7_FILIAL+"' AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = '"+_cChave+"' AND AC9.D_E_L_E_T_ <> '*'"

	TCQuery cQuery New Alias "QRYAC9"

	If !EMPTY(QRYAC9->AC9_CODENT)

		_cLegenda := "BR_VERDE"

	EndIf

	QRYAC9->(Dbclosearea())

Return(_cLegenda)
