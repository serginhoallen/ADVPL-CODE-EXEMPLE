#Include "rwmake.ch"

User function MT103IPC()

Local _aArea     := GetArea()
Local _nItem     := Paramixb[1] // Número do item do aCols
   
	GdFieldPut("D1_XDESCRI", FBuscaCPO("SC7", 1, xFilial('SC7') + GdFieldGet('D1_PEDIDO', _nitem) + GDFieldget('D1_ITEMPC', _nitem), 'C7_DESCRI'), _nitem)
 
  	RestArea(_aArea)
   
Return