#include 'totvs.ch'
#Include 'Protheus.ch'

/*/{Protheus.doc} BVIEWSB2
O ponto de entrada se encontra na dialog da função MaViewSB2 na criação do botão da dialog de consulta do estoque.
Adiciona botão para mostrar tela de estoque por fmaília de produto e filial.
@type function
@author TOTVS RS - Bruno Silva
@since 05/04/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function BVIEWSB2()
	Local aArea	:= GetArea()
	
	Processa({|| u_FB102FAT() },"Buscando Informações...")
	
	RestArea(aArea)
Return
