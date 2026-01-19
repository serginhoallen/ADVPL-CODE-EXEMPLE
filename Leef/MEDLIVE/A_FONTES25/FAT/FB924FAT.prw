#Include 'Protheus.ch'

User Function FB924FAT()
	Local cPedido := ""
	Local cAviso := ""
	cPedido := POSICIONE("SC6",4,XFILIAL("SC6")+SF2->F2_DOC+SF2->F2_SERIE,"C6_NUM")
	cAviso := POSICIONE("SC5",1,XFILIAL("SC5")+cPedido,"C5_MAVISO")

Return cAviso 


