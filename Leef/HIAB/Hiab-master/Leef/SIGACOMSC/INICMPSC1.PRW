#include 'protheus.ch'

/*/{Protheus.doc} TXMLREIMPORT
Funcao responsavel por inicializar os campos das linhas da Solicitacao de compras conforme linha "a cima"
@author Jan Ravier
@since 25/11/2020
@type function
/*/
user function INICMPSC1(cCampo)

	local uRet
	local uValAtu
	local cTipoCmp := tamSx3(cCampo)[3]
	local nProc    := 0
	local nLinAnt  := 0
	local nLinAtu  := if(type('n') = 'N',n,len(aCols))

	/* Inicializo o retorno de acordo com o tipo do campo */
	if cTipoCmp = 'C'
		uRet := ''
	elseif cTipoCmp = 'N'
		uRet := 0
	elseif cTipoCmp = 'D'
		uRet := dDataBase
	endif

	if nLinAtu > len(aCols)
		return uRet
	endif

	uValAtu  := aCols[nLinAtu][aScan(aHeader,{|x| allTrim(x[2]) == cCampo})]

	for nProc := 1 to 30

		/* A validacao da linha executa os inicializadores, entao eh preciso validar e se essa funcao for  */
		/* chamada da rotinha padrao de validacao da linha, saio da funcao com o valor pre preenchido */
		if procName(nProc) == 'A110LINOK'
			return uValAtu
		endif

	next

	if len(aCols) > 1 .and. nLinAtu == len(aCols)

		nlinAnt := nLinAtu

		while nLinAnt <> 0

			nlinAnt--

			if !aCols[nlinAnt][len(aHeader) + 1] /* Se nao esta deletado */

				uRet    := aCols[nlinAnt][aScan(aHeader,{|x| allTrim(x[2]) == cCampo})]
				nLinAnt := 0 /* Forco pra sair do loop */

			endif

		enddo

	endif

return uRet
