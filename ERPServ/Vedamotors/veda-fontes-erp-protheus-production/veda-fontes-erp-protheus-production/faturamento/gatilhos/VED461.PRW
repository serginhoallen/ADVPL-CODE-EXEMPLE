User Function VED461(cFontePai)

    Local cCliente:=""
    Local cLoja:=""
    Local cNomeClien:=""

    Local aRetorno:={}

    If(cFontePai=='M410ALOK')
        cCliente:=AllTrim(SC5->C5_CLIENTE)
        cLoja:=AllTrim(SC5->C5_LOJACLI)
    ElseIf(cFontePai=='VED122a' .or. cFontePai=='VED122')
        cCliente:=AllTrim(M->C5_CLIENTE)
        cLoja:=AllTrim(M->C5_LOJACLI)
    EndIf

    DbSelectArea("SA1")
    DbSetOrder(1)
    DbSeek(xFilial("SA1")+cCliente+cLoja)
    cNomeClien:=AllTrim(SA1->A1_NOME)
    DBCLOSEAREA("SA1")

    aRetorno:=U_crdRaNcc(cCliente,cLoja)

    If(aRetorno[1]>0 .or. aRetorno[2]>0)
    
        Aviso("Crédito RA/NCC","O cliente "+cCliente+" "+cLoja+" - "+cNomeClien+" informado no pedido  possui saldo positivo em crédito proveniente de NCC ou RA."+Chr(13)+Chr(10)+;
				Chr(13)+Chr(10)+;
				"Valor em RA: R$ "+AllTrim(TRANSFORM(aRetorno[1],"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor em NCC: R$ "+AllTrim(TRANSFORM(aRetorno[2],"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor total em crédito: R$ "+AllTrim(TRANSFORM((aRetorno[1]+aRetorno[2]),"@E 999,999,999.99"))+Chr(13)+Chr(10)+;	
                Chr(13)+Chr(10)+;
				"Informe o cliente sobre o crédito disponível.",;		
				{"Ok"},3)    
    EndIf
    
Return
