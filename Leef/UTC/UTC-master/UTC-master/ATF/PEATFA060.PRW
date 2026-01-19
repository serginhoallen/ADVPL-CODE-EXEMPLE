#Define CRLF Chr(13) + Chr(10)
/*
Ponto de entrada ATFA060 - Padrão MVC
Utilizado! BUTTONBAR
Alimenta o campo FNR_GRPDES com o inicializador do NFR_GRPORI após a criação da tela, antes do usuario manipular a tela
*/
User Function ATFA060
	Local aParam		:= PARAMIXB
	Local nLinha		:= 0
	Local nQtdLinhas	:= 0
	Local xRet			:= .T.
	Local oView			:= FWViewActive()
	Local oModel		:= FWModelActive()
	Local cIdPonto		:= aParam[2]

	If aParam <> NIL
		If cIdPonto == 'BUTTONBAR'
			//ApMsgInfo('Adicionando Botao na Barra de Botoes (BUTTONBAR).' + CRLF + 'ID ' + cIdModel )
			xRet := {}
			oFN9 := oModel:getModel('FieldFN9')
			//alert(oFN9:GetValue('FN9_FILDES'))
			//Seleciona grid FNR
			oFNR := oModel:GetModel("GridFNR")
			nQtdLinhas := oFNR:Length()
			//percorre as linhas da grid
			for nLinha := 1 to nQtdLinhas
				//Vai para a linha setada
				oFNR:GoLine(nLinha)
				//busca o valor da ORIGEM
				//If nLinha==1 
				//EndIf
				cteste:=oFNR:GetValue("FNR_GRPORI")
				//Seta o valor do destino
				oFNR:LoadValue("FNR_GRPDES", cteste)
				oFN9:LoadValue("FN9_GRPDES", cteste)
				//alert(oFNR:GetValue("FNR_GRPDES"))
			next nlinha
			//FN9->FN9_GPRDES:=cteste
			//Refresh da tela
			oView:Refresh('View_FNR')
		EndIf
	EndIf
Return xRet
