
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPUCPUC   ºAutor  ³Josue Valente       º Data ³  05/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento de Parte US e Parte RS no pedido de compras     º±±
±±º          ³ C7_SCHTXUS / C7_SCHVLUS / C7_SCHVLRS                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER LTDA.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPUCPUC(_cCampo)

	Private _nPTXUS		:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_SCHTXUS"})
	Private _nPVLUS		:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_SCHVLUS"})
	Private _nPVLRS		:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_SCHVLRS"})
	Private _nPQUANT	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_QUANT"})
	Private _nPTOTAL	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_TOTAL"})
	Private _nPPreco	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_PRECO"})

 	Private _nRet		:= aCols[n,_nPPreco]
	
	If aCols[n,_nPTXUS] > 0 .and. aCols[n,_nPVLUS] > 0
	
		_nRet				:= ( ( aCols[n,_nPTXUS] * aCols[n,_nPVLUS] ) + aCols[n,_nPVLRS] )
		aCols[n,_nPTOTAL]	:= _nRet * aCols[n,_nPQuant]

	Endif

Return(_nRet)