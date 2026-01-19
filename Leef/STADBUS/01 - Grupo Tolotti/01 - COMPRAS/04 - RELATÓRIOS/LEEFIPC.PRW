#include "protheus.ch"
#include "RwMake.ch"

USER FUNCTION	LFIMPCOM(lReenv,cFilDoc,cFornece,cLoja,cDocto)
	Local aTRB      := GetArea()
	Local cTitle    :=	'Gerando Html para impressao do Pedido Compra'
	Local cMSG      :=	'Gerando Html para impressao do Pedido Compra'
	Private nTipo    :=	1
	Private _cFil    :=	''
	Private _cNumPed :=	''
	Private nValFrete 	:= 0
	Private nValPed   	:= 0    
	Private nValDesp  	:= 0
	Private nValSegu  	:= 0
	Private nValDesc  	:= 0
	Private nValIPI   	:= 0
	Private nValICMS  	:= 0
	Private cTipFret  	:= ""
	Private cCondPag  	:= ""
	Private cURLLogo    := ""                     // EndereÃ§o do logo da empresa carregado no html
	Private cWid        := ""                     // Largura do logo carregado no html
	Private cHei        := ""                     // Altura do logo carregado no html
	Private cTransp     := ""                     
	Private cMsgXML     := ""                      // Mensagem no topo do e-mail
	Private cNomeEmp	:= ""
	Private cEndEmp	:= ""
	Private cBairEmp	:= ""
	Private cCidEmp	:= ""
	Private cFoneEmp	:= ""
	Private cCNPJEmp	:= ""
	Private cCEPEmp	:= ""
	Private cEstEmp	:= ""
	Private cFaxEmp	:= ""
	Private cIEEmp	:= ""
	Private cTelEmp	:= ""
	Private cEntrega	:= ""
	Private cProdForn	:= ""
	Private PC_EMP    :=""
	Private PC_END    :=""
	Private PC_BAI    :=""
	Private PC_CID    :=""
	Private PC_FONE   :=""
	Private PC_CNPJ   :=""
	Private PC_CEP    :=""
	Private PC_UF     :=""
	Private PC_FAX    :=""
	Private PC_IE     :=""
	Private PC_COMPRA :=""
	Private PC_FORN   :=""
	Private PC_CODF   :=""
	Private PC_LOJAF  :=""
	Private PC_ENDF   :=""
	Private PC_BAIF   :=""
	Private PC_CIDF   :=""
	Private PC_FONEF  :=""
	Private PC_CNPJF  :=""
	Private PC_CEPF   :=""
	Private PC_UFF    :=""
	Private PC_FAXF   :=""
	Private PC_IEF    :=""
	Private PC_NUM    :=""
	Private PC_EMIS    :=""
    Private PC_IT      :=""
    Private PC_COD     :=""	
    Private PC_CODFOR  :=""
    Private PC_DESC    :=""
    Private PC_QTD     :=""
    Private PC_UN      :=""
    Private PC_VLUNI   :=""
    Private PC_VLTOT   :=""
    Private PC_IPI     :=""
    Private PC_DTENT   :=""
    Private PC_OBS     :=""
    Private PC_VLPRO   :=""
    Private PC_VLFR    :=""
    Private PC_DESP    :=""
    Private PC_SEG     :=""
    Private PC_TOTNF   :=""
    Private PC_ICMS    :=""
    Private PC_TPFR    :=""
    Private PC_CONPA   :=""
    Private PC_TRANSP  :=""
    Private PC_ENTREGA :=""
    Private _TxtHTML   := ""
	msgRun(cMSG + _cNumPed ,cTitle,{|| PrintaPC(cFilDoc,cDocto,nTipo)})
	RestArea(aTRB)
Return nil

Static Function PrintaPC(_cFil,_cNumPed,nTipo )
		//  "\workflow\wfpedcom_env.htm" )
		dbSelectArea("SA2")
		dbsetOrder(1)	

		dbSelectArea("SC7")
		dbsetOrder(1)
		
		dbSelectArea("SY1")
		SY1->(DbSetOrder(3)) // Y1_USER

		SC7->(dbGoTop())
		SC7->(DbSeek(_cFil + _cNumPed ))
		SA2->(DbSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA))
		
		// Preenche informaÃ§Ãµes para buscar logo conforme a empresa
		If SubStr(SM0->M0_CODFIL,1,2) == "01" // Stadtbus
			cURLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
			cWid     := "201"
			cHei     := "60"
			cMsgXML  := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
		EndIf
		If SubStr(SM0->M0_CODFIL,1,2) == "02" // Conesul
			cURLLogo := "http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png"
			cWid     := "200"
			cHei     := "48"
			cMsgXML  := "Enviar XML da NF-e para o e-mail: notas@conesulrs.com.br"
		EndIf
		If SubStr(SM0->M0_CODFIL,1,2) == "03" // Sevilha
			cURLLogo := "http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png"
			cWid := "200"
			cHei := "64"
			cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
		EndIf
		cNomeEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_NOMECOM"))  
		cEndEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_ENDCOB"))
		cBairEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_BAIRCOB")) 
		cCidEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CIDCOB"))
		cFoneEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_TEL"))		
		cCNPJEmp  := Transform(Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CGC")) , "@R 99.999.999/9999-99")
		cCEPEmp   := Transform(Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CEPCOB")),"@R 99999-999")		
		cEstEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_ESTCOB"))
		cFaxEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_FAX"))		
		cIEEmp    := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_INSC"))
		cTelEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_TEL"))
		
		//   CABECALHO DO HTML 
		IPC_head(@_TxtHTML)
		PC_EMP   :=cNomeEmp
		PC_END   :=cEndEmp  
		PC_BAI   :=cBairEmp 
		PC_CID   :=cCidEmp 
		PC_FONE  :=if(!empty(cFoneEmp),Alltrim(cFoneEmp),"")
		PC_CNPJ  :=cCNPJEmp 
		PC_CEP   :=cCEPEmp 
		PC_UF    :=cEstEmp 
		PC_FAX   :=if(!empty(cFaxEmp),Alltrim(cFaxEmp),"")
		PC_IE    :=cIEEmp
		If SY1->(dbSeek("0101  " + SC7->C7_USER))		
			PC_COMPRA:= Alltrim(UsrFullName(SC7->C7_USER)+" | " + Alltrim(SY1->Y1_EMAIL)+" | " + Alltrim(SY1->Y1_TEL)   )
		Else	
			PC_COMPRA:= Alltrim(UsrFullName(SC7->C7_USER))
		EndIf	
		//preenche dados de fornecedor
		PC_FORN   :=SA2->A2_NOME   
		PC_CODF   :=SA2->A2_COD    
		PC_LOJAF  :=SA2->A2_LOJA   
		PC_ENDF   :=SA2->A2_END    
		PC_BAIF   :=SA2->A2_BAIRRO 
		PC_CIDF   :=SA2->A2_MUN 
		PC_FONEF  :=if(!empty(SA2->A2_TEL),Alltrim(SA2->A2_DDD+SA2->A2_TEL),"")
		PC_CNPJF  :=transform(SA2->A2_CGC,"@R 99.999.999/9999-99")
		PC_CEPF   :=transform(SA2->A2_CEP,"@R 99999-999")
		PC_UFF    :=SA2->A2_EST 
		PC_FAXF   :=if (!empty(SA2->A2_FAX),Alltrim(SA2->A2_DDD+SA2->A2_FAX),"")
		PC_IEF    :=SA2->A2_INSCR
		PC_NUM    :=SC7->C7_NUM     
		PC_EMIS    :=dtoc(SC7->C7_EMISSAO)
		alert("ANTES PC_NUM   ="+PC_NUM    )
		IPC_head_I(@_TxtHTML,cURLLogo		,cWid    		,cHei    		,cMsgXML ,PC_EMP    ,PC_END    ,PC_BAI    ,PC_CID    ,PC_FONE   ,PC_CNPJ   ,PC_CEP    ,PC_UF     ,PC_FAX    ,PC_IE     ,PC_COMPRA ,PC_FORN   ,PC_CODF   ,PC_LOJAF  ,PC_ENDF   ,PC_BAIF   ,PC_CIDF   ,PC_FONEF  ,PC_CNPJF  ,PC_CEPF   ,PC_UFF    ,PC_FAXF   ,PC_IEF    ,PC_NUM    ,PC_EMIS)
		
		while !SC7->(EOF()) .AND. SC7->C7_FILIAL == _cFil .AND. SC7->C7_NUM == _cNumPed
			cProdForn := _GetCodProd(SA2->A2_COD, SA2->A2_LOJA, SC7->C7_PRODUTO)
			PC_IT      :=SC7->C7_ITEM 
			PC_COD     :=SC7->C7_PRODUTO 
			PC_CODFOR  :=Alltrim(SC7->C7_SPRDFOR)
			PC_DESC    :=Alltrim(fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_DESC")) + cProdForn 
			If nTipo == 2 .AND. !Vazio(SC7->C7_SEGUM)
				PC_QTD  :=transform(SC7->C7_QTSEGUM,"@e 99,999.99")
				PC_UN   :=fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_SEGUM")
				PC_VLUNI:=transform(SC7->C7_TOTAL/SC7->C7_QTSEGUM,"@e 9999,999.99")
				PC_VLTOT:=transform(SC7->C7_TOTAL,"@e 9999,999.99")
			Else
				PC_QTD  :=transform(SC7->C7_QUANT,"@e 99,999.99")
				PC_UN   :=fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_UM")
				PC_VLUNI:=transform(SC7->C7_PRECO,"@e 9999,999.99")
				PC_VLTOT:=transform(SC7->C7_TOTAL,"@e 9999,999.99")
			EndIf
			PC_IPI  :=SC7->C7_IPI
			PC_DTENT:=dtoc(SC7->C7_DATPRF)
			PC_OBS  :=alltrim(SC7->C7_OBS)

			IPC_Det_I(@_TxtHTML)

			nValPed   += SC7->C7_TOTAL
			nValFrete += SC7->C7_VALFRE
			nValDesp  += SC7->C7_DESPESA
			nValSegu  += SC7->C7_SEGURO
			nValDesc  += SC7->C7_VLDESC
			nValIPI   += SC7->C7_VALIPI
			nValICMS  += SC7->C7_VALICM
			cTipFret  := SC7->C7_TPFRETE
			cCondPag  := SC7->C7_COND

			If ! Empty(SC7->C7_STRANSP)
				cTransp := Alltrim(SC7->C7_STRANSP) +" "+ Alltrim(fBuscaCpo("SA4",1,xFilial("SA4") + SC7->C7_STRANSP , "A4_NOME"))
			Else	
				cTransp := " - "
			EndIf

			If ! Empty(SC7->C7_SENTREG)
				cEntrega := Alltrim(SC7->C7_SENTREG)
			Else
				cEntrega := " - "
			EndIf

			SC7->(dbSkip())
		End
		PC_VLPRO:=transform(nValPed  ,"@e 9999,999.99")
		PC_VLFR :=transform(nValFrete,"@e 9999,999.99")
		PC_DESP :=transform(nValDesp ,"@e 9999,999.99")
		PC_SEG  :=transform(nValSegu ,"@e 9999,999.99")
		PC_TOTNF:=transform((nValPed + nValFrete + nValDesp + nValSegu + nValIPI) - nValDesc,"@e 9999,999.99")
		PC_ICMS :=transform(nValICMS ,"@e 9999,999.99")
		PC_IPI  :=transform(nValIPI  ,"@e 9999,999.99")
		PC_TPFR :=tipoFrete(cTipFret)
		PC_CONPA:=fBuscaCpo("SE4",1,xFilial("SE4") + cCondPag , "E4_DESCRI") 
		PC_TRANSP:=cTransp
		PC_ENTREGA:=cEntrega
		IPC_Footer(@_TxtHTML)
		MemoWrite("Leef_PC.htm",_TxtHTML)
Return(.T.)

Static Function tipoFrete(cTipFrete)
	if cTipFrete == "C"
		Return "CIF"
	elseif cTipFrete == "F"
		Return "FOB"
	elseif cTipFrete == "T"
		Return "Por Conta Terceiros"
	elseif cTipFrete == "S"
		Return "Sem Frete"
	endIf
Return "Nenhum"


Static Function _GetCodProd(cCod, cLoja, cProd)
Local cRet := ""
dbSelectArea("SA5")
SA5->(dbSetOrder(1)) // A5_FILIAL+A5_FORNECE+A5_LOJA+A5_PRODUTO
If SA5->(MsSeek( xFilial("SA5") + cCod + cLoja + cProd ))
	cRet := " - (" + Alltrim(SA5->A5_CODPRF) + ")"
Endif
Return cRet

Static function IPC_head(_TxtHTML)
_TxtHTML:=' <!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01//EN" "http://www.w3.org/TR/html4/strict.dtd">  '
_TxtHTML+=' <html> '                  
_TxtHTML+=' <head> '                   
_TxtHTML+='  <meta http-equiv="CONTENT-TYPE" content="text/html; charset=windows-1252">                 '
_TxtHTML+='  <title>Pedido de Compra</title>                '
_TxtHTML+='  <meta name="GENERATOR" content="BrOffice.org 3.1 (Win32)">           '
_TxtHTML+='  <meta name="CREATED" content="0;0">            '
_TxtHTML+='  <meta name="CHANGED" content="20090525;9410800">                     '
_TxtHTML+='  <style type="text/css">  '
_TxtHTML+='<!-- '
_TxtHTML+='A:link { text-decoration: none }                 '
_TxtHTML+='.style21 {font-family: Arial, Helvetica, sans-serif}                   '
_TxtHTML+='.Tab_Left_Bottom {         '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left {                '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left_Top {            '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left_right {          '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Right_Top {           '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Right_Top_Left {      '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left_Bottom_Top {     '
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left_Bottom_Top_Right {                     '
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='border: 1px solid #999999; '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Bottom_Top {          '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Bottom_Top_right {    '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Right_Bottom {        '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Right {               '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='#apDiv1 {                  '
_TxtHTML+='position:absolute;         '
_TxtHTML+='left:600px;                '
_TxtHTML+='top:33px;                  '
_TxtHTML+='width:126px;               '
_TxtHTML+='height:153px;              '
_TxtHTML+='z-index:1;                 '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Top {                 '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Bottom {              '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.style114 {                '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left_Bottom_Top {     '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: none;  '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.Tab_Left_Bottom_right {   '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: solid;  '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #201d84;            '
_TxtHTML+='}    '
_TxtHTML+='.style151 {font-size: 10px}'
_TxtHTML+='.style152 {                '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: solid;   '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: none; '
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #000000;            '
_TxtHTML+='}    '
_TxtHTML+='.style155 {font-weight: bold; font-family: Arial, Helvetica, sans-serif;}                    '
_TxtHTML+='.style158 {font-size: 10px; font-weight: normal;}'
_TxtHTML+='.style162 {                '
_TxtHTML+='border-top-width: 1px;     '
_TxtHTML+='border-right-width: 1px;   '
_TxtHTML+='border-bottom-width: 1px;  '
_TxtHTML+='border-left-width: 1px;    '
_TxtHTML+='border-top-style: none;    '
_TxtHTML+='border-right-style: solid; '
_TxtHTML+='border-bottom-style: solid;'
_TxtHTML+='border-left-style: none;   '
_TxtHTML+='border-top-color: #999999; '
_TxtHTML+='border-right-color: #999999;                     '
_TxtHTML+='border-bottom-color: #999999;                    '
_TxtHTML+='border-left-color: #999999;'
_TxtHTML+='font-family: Arial, Helvetica, sans-serif;       '
_TxtHTML+='font-size: 10px;           '
_TxtHTML+='color: #000000;            '
_TxtHTML+='} '
_TxtHTML+='.style163 {font-family: Arial, Helvetica, sans-serif; color: #000000; }'
_TxtHTML+='.style164 {font-size: 10px; font-family: Arial, Helvetica, sans-serif; color: #000000; }'
_TxtHTML+='.style165 {font-size: 12px; color: #000000; }'
_TxtHTML+='.style166 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: none; border-right-style: solid; border-bottom-style: none; border-left-style: none; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; }'
_TxtHTML+='.style167 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: none; border-right-style: solid; border-bottom-style: solid; border-left-style: solid; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; } '
_TxtHTML+='.style168 {font-size: 12px; font-weight: bold; color: #000000; }        '
_TxtHTML+='.style169 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: none; border-right-style: none; border-bottom-style: solid; border-left-style: none; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; }   '
_TxtHTML+='.style170 {color: #000000; }             '
_TxtHTML+='.style172 {color: #999999}               '
_TxtHTML+='.style173 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: solid; border-right-style: none; border-bottom-style: none; border-left-style: solid; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; }  '
_TxtHTML+='.style174 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: solid; border-right-style: none; border-bottom-style: none; border-left-style: none; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; }   '
_TxtHTML+='.style175 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: none; border-right-style: none; border-bottom-style: solid; border-left-style: solid; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; }  '
_TxtHTML+='.style176 {color: #666666}               '
_TxtHTML+='.style177 {font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; border: 1px solid #999999; }                              '
_TxtHTML+='.style178 {border-top-width: 1px; border-right-width: 1px; border-bottom-width: 1px; border-left-width: 1px; border-top-style: solid; border-right-style: solid; border-bottom-style: solid; border-left-style: none; border-top-color: #999999; border-right-color: #999999; border-bottom-color: #999999; border-left-color: #999999; font-family: Arial, Helvetica, sans-serif; font-size: 10px; color: #000000; } '
_TxtHTML+='.style179 {color: #000000; font-size: 10px; }                           '
_TxtHTML+='.style184 {font-size: 14px; font-weight: bold; color: #000000; }        '
_TxtHTML+='.style185 {color: #FF0000}               '
_TxtHTML+='-->    '
_TxtHTML+='  </style>                               '
_TxtHTML+='</head>                                  '
Return(_TxtHTML)


Static Function IPC_head_I(_TxtHTML,cURLLogo		,cWid    		,cHei    		,cMsgXML ,PC_EMP    ,PC_END    ,PC_BAI    ,PC_CID    ,PC_FONE   ,PC_CNPJ   ,PC_CEP    ,PC_UF     ,PC_FAX    ,PC_IE     ,PC_COMPRA ,PC_FORN   ,PC_CODF   ,PC_LOJAF  ,PC_ENDF   ,PC_BAIF   ,PC_CIDF   ,PC_FONEF  ,PC_CNPJF  ,PC_CEPF   ,PC_UFF    ,PC_FAXF   ,PC_IEF    ,PC_NUM    ,PC_EMIS)
Alert("PC_NUM     = "+PC_NUM    )
_TxtHTML+='<body>                                   '
_TxtHTML+='<center>                                 '
_TxtHTML+='<table style="page-break-before: always;" border="0" cellpadding="0" cellspacing="0" width="1046"  height="50">   '
_TxtHTML+='  <tbody>                                '
_TxtHTML+='    <tr>                                 '
_TxtHTML+='	  <td width="215">                      '
_TxtHTML+='		 <img style="width: '+cWid+'px; height: '+cHei+'px;" alt="Stadtbus" src="'+cURLLogo+'">                            '
_TxtHTML+='      </td>                              '
_TxtHTML+='      <td width="915">                   '
_TxtHTML+='      <p class="style176"> <strong> <font face="Verdana, Arial, Helvetica, sans-serif" size="2">'+PC_EMP+' </font> </strong> </p>                  '
_TxtHTML+='      </td>                              '
_TxtHTML+='    </tr>                                '
_TxtHTML+='    '
_TxtHTML+='    <tr>                                 '
_TxtHTML+='      <td colspan="1" height="1">        '
_TxtHTML+='      <p class="style176" ><strong><font face="Verdana, Arial, Helvetica, sans-serif" size="3">Pedido de Compras</font></strong></p>             '
_TxtHTML+='      </td>                              '
_TxtHTML+='    </tr>		                        '
_TxtHTML+='  </tbody>                               '
_TxtHTML+='</table>                                 '
_TxtHTML+='<table border="0" cellspacing="0" cellpadding="0" width="1046">         '
_TxtHTML+='    '
_TxtHTML+='  <tbody>                                '
_TxtHTML+='  <tr height="40">                       '
_TxtHTML+='    <td width="215">                     '
_TxtHTML+='      </td>	                            '
_TxtHTML+='      <td width="915">                   '
_TxtHTML+='      <p class="style176" align="right"> <font face="Verdana, Arial, Helvetica, sans-serif" size="2">'+cMsgXML+'</font></p>                        '
_TxtHTML+='      </td>                              '
_TxtHTML+='    </tr>	                            '
_TxtHTML+='  </tbody>                               '
_TxtHTML+='</table>                                 '
_TxtHTML+='    '
_TxtHTML+='</center>                                '
_TxtHTML+='    '
_TxtHTML+='    '
_TxtHTML+='<form action="mailto:%WFMailTo%" method="post" name="cotcom" target="_blank" id="cotcom">                             '
_TxtHTML+='  <center>                               '
_TxtHTML+='  <table bgcolor="#999999" border="0" cellpadding="2" cellspacing="0" width="1046">           '
_TxtHTML+='    <tbody>                              '
_TxtHTML+='      <tr>                               '
_TxtHTML+='        <td>                             '
_TxtHTML+='        <p style="margin-bottom: 0cm; text-decoration: none;"><font color="#ffffff">                              '
_TxtHTML+='        <font face="Arial, Helvetica, sans-serif"><font style="font-size: 9pt;" size="2">Dados do Pedido e do Fornecedor:</font></font></font></p>    '
_TxtHTML+='        <table bgcolor="#ffffff" border="0" cellspacing="0" width="100%">    '
_TxtHTML+='          <tbody>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="Tab_Left_Top" height="21" width="9%">          '
_TxtHTML+='              <b><div class="style163" align="left"><span class="style151">EMPRESA: </span></div>                 '
_TxtHTML+='              </td></b>                  '
_TxtHTML+='              <td colspan="3" class="style152"><b>'+PC_EMP+'</b>          '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="Tab_Top" width="9%">                           '
_TxtHTML+='              <div class="style164" align="left"><b>FORNECEDOR:</b></div>    '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 109px;" colspan="3" class="Tab_Top"><span class="style164"><b>'+PC_FORN+' ('+PC_CODF+' - '+PC_LOJAF+')</b></span></td> '
_TxtHTML+='              <td style="width: 130px;" class="Tab_Right_Top_Left">     '
_TxtHTML+='              <div class="style165" align="center"><span class="style21"><span class="style155">NÚMERO</span></span></div>                       '
_TxtHTML+='              </td>                      '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="Tab_Left">      '
_TxtHTML+='              <div class="style163" align="left"><span class="style151">ENDEREÇO:</span></div>                    '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td colspan="3" class="style166">'+PC_END+' </td>           '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style164" align="left">ENDEREÇO:</div>        '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 109px;" colspan="3"><span class="style164">'+PC_ENDF+'</span></td>                  '
_TxtHTML+='              <td style="width: 130px;" class="Tab_Left_right">         '
_TxtHTML+='              <div class="style165" align="center"><span class="style155">'+PC_NUM+' </span></div>                  '
_TxtHTML+='              </td>                      '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="Tab_Left" height="7">                          '
_TxtHTML+='              <div class="style163" align="left"><span class="style151">BAIRRO:</span></div>                      '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td width="21%"><span class="style164">'+PC_BAI+'</span></td>    '
_TxtHTML+='              <td height="7">            '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">CEP:             '
_TxtHTML+='              </span></div>              '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style166">'+PC_CEP+'</td>                        '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style164" align="left">BAIRRO:</div>          '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 143px;"><span class="style164"> '+PC_BAIF+'</span></td>                             '
_TxtHTML+='              <td style="width: 63px;">  '
_TxtHTML+='              <div class="style164" align="right">                      '
_TxtHTML+='              <div align="left">CEP: </div>                             '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 109px;"><span class="style164">'+PC_CEPF+'</span></td>                              '
_TxtHTML+='              <td style="width: 130px;" class="style167">&nbsp;</td>    '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="Tab_Left" height="8">                          '
_TxtHTML+='              <div class="style163" align="left"><span class="style158"> CIDADE:</span></div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td width="21%"><span class="style164">'+PC_CID+'</span></td>    '
_TxtHTML+='              <td width="4%">            '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">UF:</span></div> '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style166" width="12%">'+PC_UF+'</td>             '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style164" align="left">CIDADE:</div>          '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 143px;"><span class="style164">'+PC_CIDF+' </span></td>                             '
_TxtHTML+='              <td style="width: 63px;">  '
_TxtHTML+='              <div class="style164" align="right">                      '
_TxtHTML+='              <div align="left">UF:</div>'
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 109px;"><span class="style164">'+PC_UFF+'</span></td>                               '
_TxtHTML+='              <td style="width: 130px;" class="Tab_Left_right">         '
_TxtHTML+='              <div class="style168" align="center"><span class="style21">EMISSÃO</span></div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="Tab_Left">      '
_TxtHTML+='              <div class="style163" align="left"><span class="style151">FONE: </span></div>                       '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td><span class="style164"> '+PC_FONE+' </span></td>        '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">FAX:              </span></div>                            '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style166">'+PC_FAX+'</td>                        '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style164" align="left">FONE:</div>            '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 143px;"><span class="style164"> '+PC_FONEF+' </span></td>                           '
_TxtHTML+='              <td style="width: 63px;">  '
_TxtHTML+='              <div class="style164" align="right">                      '
_TxtHTML+='              <div align="left">FAX: </div>                             '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 109px;"><span class="style164">'+PC_FAXF+'</span></td>                              '
_TxtHTML+='              <td style="width: 130px;" class="Tab_Left_right">         '
_TxtHTML+='              <div class="style168" align="center"><span class="style21">'+PC_EMIS+'</span></div>                    '
_TxtHTML+='              </td>                      '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="Tab_Left_Bottom">                              '
_TxtHTML+='              <div class="style164" align="left"><span class="style158">CNPJ: </span></div>                       '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style169">'+PC_CNPJ+'</td>                       '
_TxtHTML+='              <td class="Tab_Bottom">    '
_TxtHTML+='              <div class="style170" align="left">I.E.:</div>            '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style162">'+PC_IE+'</td>                         '
_TxtHTML+='              <td class="Tab_Bottom">    '
_TxtHTML+='              <div class="style164" align="left"><span class="style158">CNPJ: </span></div>                       '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 143px;" class="style169">'+PC_CNPJF+'</td>'
_TxtHTML+='              <td style="width: 63px;" class="Tab_Bottom">              '
_TxtHTML+='              <div class="style170" align="left">I.E.:</div>            '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td style="width: 109px;" class="Tab_Bottom"><span class="style164">'+PC_IEF+'</span></td>            '
_TxtHTML+='              <td style="width: 130px;" class="style167">&nbsp;</td>    '
_TxtHTML+='            </tr>                        '
_TxtHTML+='			                                '
_TxtHTML+='			                                '
_TxtHTML+='			<tr>                            '
_TxtHTML+='              <td class="Tab_Left_Bottom">                              '
_TxtHTML+='              <div class="style163" align="left"><span class="style158">Comprador: </span></div>                  '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style169">'+PC_COMPRA+'</td>                     '
_TxtHTML+='    '
_TxtHTML+='            </tr>                        '
_TxtHTML+='			                                '
_TxtHTML+='			                                '
_TxtHTML+='          </tbody>                       '
_TxtHTML+='        </table>                         '
_TxtHTML+='        </td>                            '
_TxtHTML+='      </tr>                              '
_TxtHTML+='      <tr>                               '
_TxtHTML+='        <td></td>                        '
_TxtHTML+='      </tr>                              '
_TxtHTML+='    </tbody>                             '
_TxtHTML+='  </table>                               '
_TxtHTML+='  <br>                                   '
_TxtHTML+='  </center>                              '
_TxtHTML+='  <center>                               '
_TxtHTML+='  <table bgcolor="#999999" border="0" cellpadding="2" cellspacing="0" height="103" width="917">                   '
_TxtHTML+='    <tbody>                              '
_TxtHTML+='      <tr>                               '
_TxtHTML+='        <td width="989">                 '
_TxtHTML+='        <p style="margin-bottom: 0cm; text-decoration: none;"><font color="#ffffff">                              '
_TxtHTML+='        <font face="Arial, Helvetica, sans-serif"><font style="font-size: 9pt;" size="2">Itens: </font>           '
_TxtHTML+='        </font> </font> </p>             '
_TxtHTML+='        <table bgcolor="#ffffff" border="0" cellpadding="1" cellspacing="0" width="1046">                         '
_TxtHTML+='          <tbody>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="style177" align="left" height="30" width="5%"> Item </td>                                '
_TxtHTML+='              <td class="style178" align="left" width="7%">             '
_TxtHTML+='              <div class="style21" align="left">Código </div>           '
_TxtHTML+='              </td>                      '
_TxtHTML+='			                                '
_TxtHTML+='			  <td class="style178" align="left" width="7%">                '
_TxtHTML+='              <div class="style21" align="left">Seu Código</div>        '
_TxtHTML+='              </td>                      '
_TxtHTML+='			                                '
_TxtHTML+='			                                '
_TxtHTML+='              <td class="style178" align="left" width="26%">            '
_TxtHTML+='              <div class="style21" align="left">Descrição</div>         '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style178" align="right" width="7%">            '
_TxtHTML+='              <div class="style21" align="right">Qtd.</div>             '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style178" align="left" width="4%">             '
_TxtHTML+='              <div class="style21" align="center">UM</div>              '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style178" align="right" width="8%">            '
_TxtHTML+='              <div class="style21" align="right">                       '
_TxtHTML+='              <div align="center">Vlr Unitário</div>                    '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style178" align="right" width="8%">            '
_TxtHTML+='              <div class="style21" align="right">                       '
_TxtHTML+='              <div align="center">Vlr Total</div>                       '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style178" align="right" width="7%">            '
_TxtHTML+='              <div class="style21" align="right">                       '
_TxtHTML+='              <div align="center">% IPI</div>                           '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style178" align="left" width="7%">             '
_TxtHTML+='              <div class="style21" align="left">                        '
_TxtHTML+='              <div align="left">Data Entrega </div>                     '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='			                                '
_TxtHTML+='			  <td class="style178" align="left" width="9%">                '
_TxtHTML+='              <div class="style21" align="left">                        '
_TxtHTML+='              <div align="left">Observações</div>                       '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='    '
_TxtHTML+='            </tr>                        '
Return(_TxtHTML)


Static Function IPC_Det_I(_TxtHTML)
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="style167" align="left">'+PC_IT+'</td>            '
_TxtHTML+='              <td class="style162" align="left">                        '
_TxtHTML+='              <div class="style21" align="left">'+PC_COD+'</div>          '
_TxtHTML+='              </td>                      '
_TxtHTML+='			  <td class="style162" align="left">                           '
_TxtHTML+='              <div class="style21" align="left">'+PC_CODFOR+'</div>       '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style162" align="left">                        '
_TxtHTML+='              <div class="style21" align="left">'+PC_DESC+'</div>         '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style162" align="right">'+PC_QTD+'</td>          '
_TxtHTML+='              <td class="style162" align="left">'+PC_UN+'</td>            '
_TxtHTML+='              <td class="style162" align="right"><span class="style179">'+PC_VLUNI+'</span></td>                    '
_TxtHTML+='              <td class="style162" align="right"><span class="style179">'+PC_VLTOT+'</span></td>                    '
_TxtHTML+='              <td class="style162" align="right"><span class="style179">'+PC_IPI+'</span></td>                      '
_TxtHTML+='              <td class="style162" align="left"><span class="style179">'+PC_DTENT+'</span></td>                     '
_TxtHTML+='			  <td class="style162" align="left"><span class="style179">'+PC_OBS+'</span></td>                          '
_TxtHTML+='            </tr>                        '
Return(_TxtHTML)


static Function IPC_Footer(_TxtHTML)
_TxtHTML+='          </tbody>                       '
_TxtHTML+='        </table>                         '
_TxtHTML+='        </td>                            '
_TxtHTML+='      </tr>                              '
_TxtHTML+='    </tbody>                             '
_TxtHTML+='  </table>                               '
_TxtHTML+='  <br>                                   '
_TxtHTML+='  <table bgcolor="#999999" border="0" cellpadding="2" cellspacing="0" width="1046">                               '
_TxtHTML+='    <tbody>                              '
_TxtHTML+='      <tr>                               '
_TxtHTML+='        <td>                             '
_TxtHTML+='        <p style="margin-bottom: 0cm; text-decoration: none;" align="Lefts"><font color="#ffffff" face="Arial, Helvetica, sans-serif" size="2">Totais: </font></p>                         '
_TxtHTML+='        <table bgcolor="#ffffff" border="0" cellpadding="0" cellspacing="0" width="100%">                         '
_TxtHTML+='          <tbody>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='    '
_TxtHTML+='              <td class="Tab_Top" width="189">                          '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">Valor Mercadorias</span> </div>                            '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="Tab_Top"><span class="style164">'+PC_VLPRO+'</span></td>                                   '
_TxtHTML+='              <td class="style174" height="20">&nbsp;</td>              '
_TxtHTML+='              <td class="Tab_Top" width="89">                           '
_TxtHTML+='              <div class="style164" align="right">                      '
_TxtHTML+='              <div align="left">Seguro</div>                            '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="Tab_Right_Top" width="130"><span class="style164">'+PC_SEG+'</span></td>                   '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='    '
_TxtHTML+='              <td class="style114">      '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">Valor do IPI </span></div>                                 '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td width="119"><span class="style163">                   '
_TxtHTML+='              <label></label><span class="style151">'+PC_IPI+'</span></span></td>                                   '
_TxtHTML+='              <td height="20" width="16">&nbsp;</td>                    '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">Tipo Frete</span></div>                                    '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="Tab_Right" height="20"><span class="style21"><span class="style164">'+PC_TPFR+'</span></span></td>                        '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="style114">      '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">Valor ICMS</span> </div>                                   '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td><span class="style21"><span class="style164">'+PC_ICMS+'</span></span></td>                       '
_TxtHTML+='              <td height="20">&nbsp;</td>'
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style164" align="right">                      '
_TxtHTML+='              <div align="left"> Valor Frete</div>                      '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="Tab_Right"><span class="style21"><span class="style164">'+PC_VLFR+'</span></span></td>     '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>                         '
_TxtHTML+='              <td class="style114">      '
_TxtHTML+='              <div class="style114 style165 style170" align="right">    '
_TxtHTML+='              <div align="left"><span class="style151">Despesas</span></div> '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td><span class="style164">'
_TxtHTML+='              <label></label>'+PC_DESP+'</span></td>                      '
_TxtHTML+='              <td>&nbsp;</td>            '
_TxtHTML+='              <td>                       '
_TxtHTML+='              <div class="style163" align="right">                      '
_TxtHTML+='              <div align="left"><span class="style151">CondiÃ§Ã£o Pagto</span></div>                                '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="Tab_Right" height="19"><span class="style170">'+PC_CONPA+'</span></td>                     '
_TxtHTML+='            </tr>                        '
_TxtHTML+='            <tr>			                '
_TxtHTML+='			  <td class="style164">         '
_TxtHTML+='              <div class="style114 style165 style170" align="right">    '
_TxtHTML+='              <div align="left"><span class="style151">Transportadora</span></div>                                '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='			                                '
_TxtHTML+='			  <td><span class="style164">   '
_TxtHTML+='              <label></label>'+PC_TRANSP+'</span></td>                    '
_TxtHTML+='			  			                    '
_TxtHTML+='              <td class="style164">&nbsp;</td>                          '
_TxtHTML+='              <td class="style164">      '
_TxtHTML+='              <div class="style164" align="right">                      '
_TxtHTML+='              <div align="left"><b>Valor Total</b></div>                '
_TxtHTML+='              </div>                     '
_TxtHTML+='              </td>                      '
_TxtHTML+='              <td class="style164"><span class="style164"><b>'+PC_TOTNF+'</b></span></td>                           '
_TxtHTML+='            </tr>                        '
_TxtHTML+='			                                '
_TxtHTML+='			                                '
_TxtHTML+='			<tr>			                '
_TxtHTML+='			  <td class="style114">         '
_TxtHTML+='				<div class="style114 style165 style170" align="right">     '
_TxtHTML+='					<div align="left"><span class="style151">EndereÃ§o de Entrega</span></div>                        '
_TxtHTML+='				</div>                      '
_TxtHTML+='              </td>			            '
_TxtHTML+='			  <td><span class="style164">'+PC_ENTREGA+'</span></td>			  			                   			 '
_TxtHTML+='            </tr>                        '
_TxtHTML+='			                                '
_TxtHTML+='			                                '
_TxtHTML+='          </tbody>                       '
_TxtHTML+='        </table>                         '
_TxtHTML+='        <p><br>                          '
_TxtHTML+='        </p>                             '
_TxtHTML+='        </td>                            '
_TxtHTML+='      </tr>                              '
_TxtHTML+='      <tr>                               '
_TxtHTML+='        <td>&nbsp;</td>                  '
_TxtHTML+='      </tr>                              '
_TxtHTML+='    </tbody>                             '
_TxtHTML+='  </table>                               '
_TxtHTML+='  </center>                              '
_TxtHTML+='  <center>                               '
_TxtHTML+='  <table bgcolor="#999999" border="0" cellpadding="2" cellspacing="0" width="1046">                               '
_TxtHTML+='    <tbody>                              '
_TxtHTML+='      <tr>                               '
_TxtHTML+='        <td width="916">                 '
_TxtHTML+='        <p><br>                          '
_TxtHTML+='        </p>                             '
_TxtHTML+='        </td>                            '
_TxtHTML+='      </tr>                              '
_TxtHTML+='    </tbody>                             '
_TxtHTML+='  </table>                               '
_TxtHTML+='  </center>                              '
_TxtHTML+='</form>                                  '
_TxtHTML+='<center>                                 '
_TxtHTML+='<table style="width: 1046px;" border="0" cellpadding="0" cellspacing="0" width="800">                             '
_TxtHTML+='  <tbody>                                '
_TxtHTML+='    <tr>                                 '
_TxtHTML+='      <td style="width: 915px;">&nbsp;</td>                             '
_TxtHTML+='    </tr>                                '
_TxtHTML+='    <tr>                                 '
_TxtHTML+='      <td style="width: 915px;">         '
_TxtHTML+='      <p align="center"> <font face="Arial, Helvetica, sans-serif"><font style="font-size: 8pt;" size="1"><span class="style172"><br>            '
_TxtHTML+='      <em>(C) 2019 Leef Tecnologia de Negócios &nbsp;&nbsp;&nbsp;Desenvolvimento&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Impressao Pedido de Compras</em></span></font></font>           '
_TxtHTML+='      </p>                               '
_TxtHTML+='      </td>                              '
_TxtHTML+='    </tr>                                '
_TxtHTML+='  </tbody>                               '
_TxtHTML+='</table>                                 '
_TxtHTML+='</center>                                '
_TxtHTML+='</body>                                  '
_TxtHTML+='</html>                                  '
return(_TxtHTML)
