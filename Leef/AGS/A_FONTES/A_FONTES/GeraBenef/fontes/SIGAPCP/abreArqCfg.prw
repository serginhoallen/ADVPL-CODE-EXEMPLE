#include 'protheus.ch'

/*/ abreArq
	Funcao responsavel por abrir o arquivo de parametrose e gravar num array
	Arquivo de parametros eh o arquivo que estao parametrizados os campos de destino e os campos de origem, podendo ser uma funcao
	@author Jan Ravier
	@since 12/05/2020
	@return aRet, array, array contendo as formulas dos campos para criar o PC
	@param cArquivo, characters, nome do arquivo de parametros
	@type function
/*/
user function abreArqCfg(cArquivo)

	local aRet     := {}
	local cArqForm := cArquivo
	local cLinha   := ''
	local nHandle  := ft_fUse(cArqForm)

	if nHandle = -1
		// showHelpDlg('abreArq',{'Ocorreu um erro no sistema e não será possível finalizar a criação do pedido.'},5,{'Contate o administrador do sistema.'},5 )
		return aRet
	endif

	ft_fGoTop()
	while !(ft_fEof())
		cLinha := ft_FreadLn()
		aAdd(aRet,separa(cLinha,';',.T.))
		ft_fSkip()
	enddo
	ft_fUse()
return aRet

user function loopArqCfg(aConfig,aDados,nLinha)

	local aRet       := {}
	local formula    := nil
	local cCampo     := ''
	local cTipoCampo := ''
	local nLoop      := 0
	local nTamCampo  := 0
	local nDecCampo  := 0
	default nLinha := 0
	for nLoop := 1 to len(aConfig)
		cCampo     := allTrim(aConfig[nLoop][1])
		formula    := execForm(aConfig[nLoop][2],aConfig,aDados,nLinha)
		nTamCampo  := tamSx3(cCampo)[1]
		nDecCampo  := tamSx3(cCampo)[2]
		cTipoCampo := tamSx3(cCampo)[3]
		if cTipoCampo = 'C'
			if len(formula) > nTamCampo
				formula := subStr(formula,1,nTamCampo)
			endif
		elseif cTipoCampo = 'N'
			//Alert("alalalalaal "+ str(formula) )
			//formula := round(formula,nDecCampo)
		endif
        aAdd(aRet,{cCampo,formula,nil})
		formula := nil
	next nLoop
return aRet

static Function execForm(cFormula,aConfig,aDados,nLinha)
	local uRet
	uRet := &(cFormula)
return uRet
