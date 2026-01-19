//Bibliotecas
#Include "Protheus.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³MT120ISC  ºAutor  ³Henrique Martins    º Data ³  13/09/2022 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Ponto de entrada para atualizar os campos customizados no  º±±
±±º          ³ pedido de compras, trazendo informações da solicitacao     º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function MT120ISC()

    CXTEL      := Alltrim(SC1->C1_XTEL)
    CXEMAIL    := alltrim(SC1->C1_XEMAIL)
    CFILIALENT := SC1->C1_FILENT
    cXEndEnt   := Alltrim(SC1->C1_XENDENT)

	aCols[n][aScan(aHeader,{|x| AllTrim(x[2]) == "C7_XEMAIL"})]  := alltrim(SC1->C1_XEMAIL)
    aCols[n][aScan(aHeader,{|x| AllTrim(x[2]) == "C7_XTEL"})]    := Alltrim(SC1->C1_XTEL)
    aCols[n][aScan(aHeader,{|x| AllTrim(x[2]) == "C7_XCDESCR"})] := Alltrim(SC1->C1_XCDESCR)
    aCols[n][aScan(aHeader,{|x| AllTrim(x[2]) == "C7_XENDENT"})]    := Alltrim(SC1->C1_XENDENT)

Return
