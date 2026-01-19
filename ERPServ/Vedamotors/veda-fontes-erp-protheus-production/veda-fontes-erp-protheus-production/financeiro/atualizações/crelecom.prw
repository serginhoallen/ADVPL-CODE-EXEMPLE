#INCLUDE "PROTHEUS.CH"

user Function CreleCom()

//зддддддддддддддддддддддддддддддддд©
//ЁInicializa Objeto WS - WSMTSELLERЁ
//юддддддддддддддддддддддддддддддддды
oObj := WSMTSELLER():New()
WsChgUrl( @oObj,"MTSELLER.APW" )

//здддддддддддддддддддддддддддддд©
//ЁParametros do metodo GETHEADERЁ
//юдддддддддддддддддддддддддддддды
oObj:_URL					:= 'http://192.168.0.3:82/WS/MTSELLER.apw'
oObj:cUSERCODE				:= 'MSALPHA'
oObj:cSELLERCODE			:= '000084'   //codigo do vendedor
oObj:dREGISTERDATEFROM		:= CtoD( '01/01/2014' )
oObj:dREGISTERDATETO 		:= CtoD( '07/03/2014' )
oObj:dRECEIVABLEDATEFROM	:= CtoD( '01/03/2014' )
oObj:dRECEIVABLEDATETO 		:= CtoD( '31/12/2014' )
oObj:cQUERYADDWHERE	 		:= ""

//cUSERCODE,cSELLERCODE,dREGISTERDATEFROM,dREGISTERDATETO,dRECEIVABLEDATEFROM,dRECEIVABLEDATETO,cQUERYADDWHERE
If oObj:GETCOMMISSION()
   _crele := 1
else
	alert('nao deu')
endif

alert('acabou')

return