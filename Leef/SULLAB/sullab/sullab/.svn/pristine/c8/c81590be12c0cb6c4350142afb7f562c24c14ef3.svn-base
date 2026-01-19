#INCLUDE "TOTVS.CH"


User Function CalcPricing()

	Local   oPricing    	  as Object
	Private cFamilia 	      as Character
	Private aExames 	      as Array
	Private aFamilias 	      as Array
	Private aConsumiveis      as Array
	Private aConTotais        as Array
	Private aTotais     	  as Array
	
	cFamilia 	    := "0061"
	aExames 	    := {}
	aFamilias 	    := {}
	aConsumiveis    := {}
	aConTotais      := {}
	aTotais     	:= {}
	
	oPricing := PRICING():new()
	oPricing:cProposta := "123"
	oPricing:cRevisao  := "123"
	oPricing:calculo()
	
	//APRESENTA AS FAMILIAS NA TELA, CASO ENCONTRE CADASTRO TRAS DADOS JA PRƒ-SELECIONADOS
	//AO SELECIONAR UM FAMILIA CHAMA EXAMES RELACIONADOS AQUELA FAMILIA
	oPricing:aExames := oPricing:oExame:getExames(cFamilia)
	aExames := oPricing:aExames 
	
	//APRESENTA OS EXAMES VINCULADOS AQUELA FAMILIA 
	//USUARIO SELECIONA ALGUM EXAME
	//SISTEMA BUSCA OS CONSUMIVEIS VINCULADOS A ESSE EXAME
	//REGRA PARA FORMATAR ARRAY A EXAMES PARA TRAZER OS COMPONENTES
	oPricing:aConsumiveis := oPricing:oConsumivel:getConsumiveis(aExames)
	aConsumiveis := oPricing:oConsumivel:retFormatCons(oPricing:aConsumiveis) 
	
	//RETORNA TOTAIS	
	oPricing:aTotais := oPricing:oTotais:TotalCalculo(oPricing:aConsumiveis)
	aTotais := oPricing:aTotais
	
	//APOS ANALISAR O CALCULO E ESCOLHER UM EQUIPAMENTO SISTEMA SALVA CALCULO
	//oPricing:salvar()
	
Return 