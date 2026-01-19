/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  QNCFNCBT    บAutor  Willian Wamser    บ Data ณ  05/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ ponto de entrada que permite mudar os bot๕es da barra de   บฑฑ
ฑฑบDesc.     ณ bot๕es da tela de Cadastramento de Ocorr๊ncias/            ฐฑฑ
ฑฑบDesc.     ณ Nใo-conformidades.Na cria็ใo da barra de bot๕es da tela de ฐฑฑ
ฑฑบDesc.     ณ Cadastramento de Ocorr๊ncias/Nใo-conformidades.            ฐฑฑ
ฑฑบFonte: QNCA040.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function QNCFNCBT()

    Local aArray:=ParamIXB[4]
    Local cFNC:=ParamIXB[2]

    AAdd(aArray,{"SDUPROP",{||U_VED441(cFNC,"QNCA040")},"Anexo Vedamotors","Anexo Vedamotors *"})
    AAdd(aArray,{"SDUPROP",{||U_VED452(cFNC)},"Custos Adicionais","Custos Adicionais *"})
    
Return aArray
