#INCLUDE 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
#include 'parmtype.ch'

user function fGetObjeto(cNumFilial,cNumCont,cNumRev,cCodObj)
	local cObjeto := ""

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	cQuery := "SELECT ''+RTRIM(SYP.YP_TEXTO) as OBJETO  FROM "+RetSqlName("SYP")+" SYP" +cEoL
	cQuery += "WHERE SYP.YP_CHAVE = '"+cCodObj+"' AND SYP.YP_CAMPO = 'CN9_CODOBJ' AND SYP.D_E_L_E_T_ <> '*'" +cEoL

	MemoWrite("C:\temp\XSYP.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSYP") > 0                       
		XSYP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSYP" 

	while XSYP->(!Eof())
		cObjeto += XSYP->OBJETO
		XSYP->(DbSkip())
	enddo

	if Empty(cObjeto)
		cObjeto := 'Nao Informado'
	endif
return cObjeto
