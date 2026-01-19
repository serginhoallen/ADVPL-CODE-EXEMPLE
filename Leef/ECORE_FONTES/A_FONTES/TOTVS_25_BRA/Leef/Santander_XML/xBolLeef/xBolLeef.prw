#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'fwlibversion.ch'
#include "rwmake.ch"
#INCLUDE "RESTFUL.CH"


WSRESTFUL XBOLEEF DESCRIPTION "API GERADOR BOLETO COM SENHA"
	WSDATA JDADOS   AS STRING		// Obrigatório
	WSMETHOD POST	DESCRIPTION "Gera Boleto com Senha."	WSSYNTAX "/xboleef"	PATH "/xboleef"
END WSRESTFUL

// WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE TEMPO
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE XBOLEEF
	Local lOK			:= .T.
	Local oJson     	:= Nil
	Local  cArqBol     	:= ''      // STRING
	Local  aBitmap     	:= {}      // STRING
	Local  aDadosEmp   	:= {}      // STRING
	Local  aDadosTit   	:= {}      // STRING
	Local  aDadosBanco 	:= {}      // STRING
	Local  aDatSacado  	:= {}      // STRING
	Local  aBolText    	:= {}      // STRING
	Local  CB_RN_NN    	:= ''      // STRING
	Local  aDesc     	:= {}      //
	Local  cQrPix      	:= ''      // STRING
	Local  cPassword   	:= ''      // STRING
	Local  nTxPer      	:= 0      // FLOAT
	Local  nTotAbat    	:= 0      // FLOAT
	Local  nValorSld   	:= 0      // FLOAT
	Local  aSEEMSG   	:= {}      //
	Local  cPathTemp   	:= ''      // STRING
	Local 	aImgCode		:= {}
	local nKK
	Private nLimite   :=0
	::JDADOS	:= ::GetContent()
	// CONOUT('[REST_XBOLEEF]',VarINfo("::JDADOS",::JDADOS))
	::SetContentType("application/json")	// define o tipo de retorno do método
	oJson  	:= JsonObject():New()
	cError 	:= oJson:FromJson(::JDADOS)
	If !(Empty(cError))
		SetRestFault(500, cError)
		::SetResponse('{')
		::SetResponse('"Code": "9",')
		::SetResponse('"Message": "'+ cError +'"')
		::SetResponse('}')
		FreeObj( oJson)
		lOK		:= .F.
	else
		CONOUT('[REST_XBOLEEF]',VarINfo("oJson-Json",oJson))
		cArqBol    :=iif(oJson:HasProperty('cArqBol')     ,oJson['cArqBol']		,Nil)
		aBitmap    :=iif(oJson:HasProperty('aBitmap')     ,oJson['aBitmap']		,aBitmap)
		aDadosEmp  :=iif(oJson:HasProperty('aDadosEmp')   ,oJson['aDadosEmp']	,aDadosEmp)
		aDadosTit  :=iif(oJson:HasProperty('aDadosTit')   ,oJson['aDadosTit']	,aDadosTit)
		aDadosBanco:=iif(oJson:HasProperty('aDadosBanco') ,oJson['aDadosBanco']	,aDadosBanco)
		aDatSacado :=iif(oJson:HasProperty('aDatSacado')  ,oJson['aDatSacado']	,aDatSacado)
		aBolText   :=iif(oJson:HasProperty('aBolText')    ,oJson['aBolText']	,aBolText)
		CB_RN_NN   :=iif(oJson:HasProperty('CB_RN_NN')    ,oJson['CB_RN_NN']	,CB_RN_NN)
		aDesc      :=iif(oJson:HasProperty('aDesc')       ,oJson['aDesc']		,aDesc)
		cQrPix     :=iif(oJson:HasProperty('cQrPix')      ,oJson['cQrPix']		,cQrPix)
		cPassword  :=iif(oJson:HasProperty('cPassword')   ,oJson['cPassword']	,cPassword)
		nTxPer     :=iif(oJson:HasProperty('nTxPer')      ,oJson['nTxPer']		,nTxPer)
		nTotAbat   :=iif(oJson:HasProperty('nTotAbat')    ,oJson['nTotAbat']	,nTotAbat)
		nValorSld  :=iif(oJson:HasProperty('nValorSld')   ,oJson['nValorSld']	,nValorSld)
		aSEEMSG    :=iif(oJson:HasProperty('aSEEMSG')     ,oJson['aSEEMSG']		,aSEEMSG)
		cPathTemp  :=iif(oJson:HasProperty('cPathTemp')   ,oJson['cPathTemp']	,'\SPOOL\')
		aImgCode   :=iif(oJson:HasProperty('aImgCode')    ,oJson['aImgCode']	,aImgCode)
		FreeObj( oJson)
		if len(aImgCode) > 0
			CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," Len do aImgCode > 0")
			lImgCode:= (len(aImgCode[1]) >1)
			if lImgCode
				aBitmap:={}
			endif
			For nKK:=1 to len(aImgCode)
				CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," ForNExt do aImgCode["+cvaltochar(nKK)+"]")
				aItemBMP:= aImgCode[nKK]
				CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," aItemBMP com rn = "+cvaltochar(len(aItemBMP)))
				if len(aItemBMP)>1
					if lImgCode
						cNomBmp:= lower(GetSrvProfString("Startpath","") + aItemBMP[1])
						cBuffer:= Decode64(aItemBMP[2])
						CONOUT('[REST_XBOLEEF-REST_POST_U_XBOLLEEF]'," aItemBMP com rn = "+cvaltochar(nKK)+" "+cNomBmp)
						if !(file(cNomBmp))
							MEMOWRITE(cNomBmp,cBuffer)
							sleep(1000)
						endif
						aAdd(aBitmap, cNomBmp)
					endif
				endif
			next
		endif
		cRetPdr:= '{'
		cRetPdr+= '"Code": "9",'
		cRetPdr+= '"Message": "teste"'
		cRetPdr+= '}'
		aRetXbo:={lOk,{cRetPdr}}
		CONOUT('[REST_XBOLEEF-ANTES_DO_U_XBOLLEEF]',VarINfo("aRetXbo",aRetXbo))
		aRetXbo:=U_xBolLeef(cArqBol,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrPix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,cPathTemp)
		CONOUT('[REST_XBOLEEF-VOLTANDO_U_XBOLLEEF]',VarINfo("aRetXbo",aRetXbo))
		lOk:=aRetXbo[1]
		if lOk
			if len(aRetXbo[2]) > 0
				oBjRet:= aRetXbo[2]
				CONOUT('[REST_XBOLEEF-RETORNO_U_XBOLLEEF]',VarINfo("oBjRet",oBjRet))
				if Valtype(oBjRet) == "A"
					if Len(oBjRet) > 0
						cJson := FWJsonSerialize(oBjRet)
						::SetResponse(cJson)
					endif
				endif
			endif
		endif
	endif
Return(lOK)


User Function xBolLeef(cArqBol,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrPix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG,cPathTemp)
	Local oFont07    	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)	//Fonte Times New Roman 07
	Local oFont07N    	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 07
	Local oFont08    	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)	//Fonte Times New Roman 08
	Local oFont10    	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 08
	Local oFont24 	    := TFont():New("Arial",,20,,.T.,,,,,.F.)
	Local oFont12  		:= TFont():New("Arial",,12,,.T.,,,,,.F.)
	Local _x 			:= 0
	Local _j 			:= 0
	Local lOk := .T.
	//Local lPrint := .T.
	Private lConferencia := .F.
	Default  nTotAbat := 0
	Default  nValorSld:= 0
	Default cArqBol := "BOLETO_" +fWTIMESTAMP(1)
	Default cQrPix :=''
	PRIVATE STR_NUM[99]
	AFILL(STR_NUM,0)
	PRIVATE _XXA[5]
	PRIVATE _XXB[5]
	AFILL(_XXA,"A")
	AFILL(_XXB,"A")
	PRIVATE oPrint
	Private cLibVer:= alltrim(cvaltochar(FwLibVersion()))
	if len(aDadosBanco) > 0
		aDadosBanco[1]:=Transform(aDadosBanco[1],"@R 999-9")
	endif
	lAdjustToLegacy := .F.
	lDisableSetup := .T.
	lPDFAsPNG := .F.
	lRaw := .T.
	lServer := .F.
	lTReport := .F.
	lViewPDF := .T.

	//lAdjustToLegacy := .F.
	//lDisableSetup   := .T.
	//lViewPDF        := .T.
	//lPdfAsPng       := .T.
	//lServer :=iif(lPrint,.F.,.T.)
	oPrint:=FWMSPrinter():New(cArqBol,IMP_PDF ,lAdjustToLegacy    , /*"\SPOOL\"*/              ,lDisableSetup   ,  lTReport    , @oPrint        ,   ,  lServer       ,lPdfAsPng    ,       ,/*lPrint*/)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)

	// Assis em 27/09/2023 - Chamado
	lLibOk:= (cLibVer > "20230806")
	if !Empty(cPassword) .and.  lLibOk
		oPrint:SetPassword(cPassword)
	endif
	oPrint:cPathPDF :=cPathTemp
	PixelX  := oPrint:nLogPixelX()
	PixelY  := oPrint:nLogPixelY()

	oPrint:StartPage()
	oPrint:Box(0030 + _x, 0015, 0130 + _x, 0550)
	oPrint:Box(0160 + _x, 0015, 0430 + _x, 0550)
	oPrint:Box(0490 + _x, 0015, 0765 + _x, 0550)
	for _j := 15 to 550 step 2
		oPrint:Say( 0135 + _x ,_j + _x, "-",oFont07)
	next _j

	//Recibo Sacado
	for _j := 15 to 550 step 2
		oPrint:Say( 0470 + _x ,_j + _x, "-",oFont07)
	next _j
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ?
	//ã BOX: Comprovante de Entrega                         				  ã
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ
	oPrint:Line(0013+ _x, 0120, 0030+ _x, 0120)
	oPrint:Line(0013+ _x, 0170, 0030+ _x, 0170)
	oPrint:Line(0105+ _x, 0350, 0105+ _x, 0550)
	oPrint:Line(0030+ _x, 0350, 0130+ _x, 0350)
	oPrint:Line(105+ _x, 0430, 0130+ _x, 0430)
	oPrint:Line(105+ _x, 0480, 0130+ _x, 0480)
	oPrint:SayBitMap(0008+ _x,0018,aBitMap[2], 50, 20)
	oPrint:Say(0025+ _x, 0470, "Comprovante de Entrega",oFont07N)
	oPrint:Say(0040+ _x, 0018, "Beneficiario",oFont07)
	oPrint:Say(0040+ _x, 0270 ,aDadosEmp[6]   ,oFont10)
	oPrint:Say(0050+ _x, 0018 ,aDadosEmp[1]  ,oFont10)
	oPrint:Say(0060+ _x, 0018, "Pagador",oFont07)
	oPrint:Say(0070+ _x, 0018 ,left(aDatSacado[1],55) + " (" + aDatSacado[2] + ")" 		,oFont10)
	oPrint:Say(0080+ _x, 0018, "Data de Vencimento",oFont07)
	oPrint:Say(0090+ _x, 0018 ,substr(aDadosTit[4],9,2)+"/"+substr(aDadosTit[4],6,2)+"/"+substr(aDadosTit[4],1,4),oFont10)
//	oPrint:Say(0090+ _x, 0018 ,substr(Dtos(aDadosTit[4]),9,2)+"/"+substr(Dtos(aDadosTit[4]),6,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)
	oPrint:Say(0080+ _x, 0100, "Nro. Documento",oFont07)
	oPrint:Say(0090+ _x, 0100 ,aDadosTit[1],oFont10)
	oPrint:Say(0080+ _x, 0200, "Moeda",oFont07)
	oPrint:Say(0090+ _x, 0200 ,"R$"                              		,oFont10)
	oPrint:Say(0080+ _x, 0280, "Valor",oFont07)
	oPrint:Say(0090+ _x, 0280 ,alltrim(Transform(aDadosTit[5],"@E 9,999,999.99")) 	,oFont10)
	oPrint:Say(0100+ _x, 0018, "Agencia/ Cod. Beneficiario",oFont07)
	oPrint:Say(0110+ _x, 0018 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
	oPrint:Say(0100+ _x, 0150, "Nosso Numero",oFont07)
	oPrint:Say(0110+ _x, 0150,left(aDadosTit[6],(len(alltrim(aDadosTit[6]))-1))+'-'+right(aDadosTit[6],1),oFont10)//oPrint:Say(0110+ _x, 0150 ,alltrim(see->ee_codcart)+'/'+aDadosTit[6],oFont10)
	oPrint:Say(0040+ _x, 0355, "MOTIVOS DE NÃO ENTREGA(para uso do entregador)",oFont07)
	oPrint:Say(0060+ _x, 0355, "[  ] Mudou-se",oFont07)
	oPrint:Say(0080+ _x, 0355, "[  ] Recusado",oFont07)
	oPrint:Say(0100+ _x, 0355, "[  ] Desconhecido",oFont07)
	oPrint:Say(0060+ _x, 0400, "[  ] Ausente",oFont07)
	oPrint:Say(0080+ _x, 0400, "[  ] Não Procurado",oFont07)
	oPrint:Say(0100+ _x, 0400, "[  ] Endereço Insuficiente",oFont07)
	oPrint:Say(0060+ _x, 0465, "[  ] Não Existe o Nãmero",oFont07)
	oPrint:Say(0080+ _x, 0465, "[  ] Falecido",oFont07)
	oPrint:Say(0100+ _x, 0465, "[  ] Outros (anotar no verso)",oFont07)
	oPrint:Say(0110+ _x, 0355, "Recebí(emos) o bloqueto",oFont07)
	oPrint:Say(0120+ _x, 0355, "com os dados ao lado.",oFont07)
	oPrint:Say(0110+ _x, 0435, "Data",oFont07)
	oPrint:Say(0110+ _x, 0485, "Assinatura",oFont07)
	oPrint:Say(0028 + _x , 0125, aDadosBanco[1] ,oFont24 )
	oPrint:Say(0158 + _x , 0125, aDadosBanco[1] ,oFont24 )
	oPrint:Say(0488 + _x , 0125, aDadosBanco[1] ,oFont24 )
	oPrint:Say(0158 + _x, 0250 ,CB_RN_NN[2]    ,oFont12)
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ?
	//ã  BOX: Recibo do Sacado                           				  ã
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ
	oPrint:Line(0143+ _x, 0120, 0160+ _x, 0120)
	oPrint:Line(0143+ _x, 0170, 0160+ _x, 0170)
	oPrint:Line(0180+ _x, 0015, 0180+ _x, 0550)
	oPrint:Line(0200+ _x, 0015, 0200+ _x, 0550)
	oPrint:Line(0240+ _x, 0100, 0200+ _x, 0100)
	oPrint:Line(0240+ _x, 0150, 0220+ _x, 0150)
	oPrint:Line(0220+ _x, 0270, 0200+ _x, 0270)
	oPrint:Line(0240+ _x, 0320, 0200+ _x, 0320)
	oPrint:Line(0240+ _x, 0210, 0200+ _x, 0210)
	oPrint:Line(0220+ _x, 0015, 0220+ _x, 0550)
	oPrint:Line(0240+ _x, 0015, 0240+ _x, 0550)
	oPrint:Line(0260+ _x, 0420, 0260+ _x, 0550)
	oPrint:Line(0280+ _x, 0420, 0280+ _x, 0550)
	oPrint:Line(0300+ _x, 0420, 0300+ _x, 0550)
	oPrint:Line(0320+ _x, 0420, 0320+ _x, 0550)
	oPrint:Line(0160+ _x, 0420, 0340+ _x, 0420)
	oPrint:Line(0340+ _x, 0015, 0340+ _x, 0550)
	oPrint:Line(0200+ _x, 0045, 0180+ _x, 0045)
	oPrint:SayBitMap(0140+ _x,0017,aBitmap[1], 60, 18)
	oPrint:Say(0140+ _x, 0470, "Recibo do Pagador",oFont07N)
	oPrint:Say(0165+ _x, 0017, "Local de Pagamento",oFont07)
	oPrint:Say(0175+ _x, 0017 ,"Pagável em Qualquer Banco até o Vencimento" 	,oFont10)
	oPrint:Say(0165+ _x, 0423, "Vencimento",oFont07)
	oPrint:Say(0175+ _x, 0423 ,substr(aDadosTit[4],9,2)+"/"+substr(aDadosTit[4],6,2)+"/"+substr(aDadosTit[4],1,4),oFont10)
	oPrint:Say(0193+ _x, 0017, "Beneficiario",oFont07)
	oPrint:Say(0188+ _x, 0050 ,aDadosEmp[1] +" "+ aDadosEmp[6]              ,oFont10)

	oPrint:Say(0198+ _x, 0050 , alltrim(aDadosEmp[2]) +",  "+ AllTrim(aDadosEmp[3]) + ' ' +AllTrim(aDadosEmp[4]) 	,oFont08)

	oPrint:Say(0185+ _x, 0423, "Agencia/Cod. Beneficiario",oFont07)
	oPrint:Say(0195+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
	oPrint:Say(0205+ _x, 0017, "Data Documento",oFont07)
	oPrint:Say(0215+ _x, 0017 ,substr(aDadosTit[2],9,2)+"/"+substr(aDadosTit[2],6,2)+"/"+substr(aDadosTit[2],1,4)                        		,oFont10)
	oPrint:Say(0205+ _x, 0103, "Nro. Documento",oFont07)
	oPrint:Say(0215+ _x, 0103 ,aDadosTit[1],oFont10)
	oPrint:Say(0205+ _x, 0215, "Espécie Doc.",oFont07)
	oPrint:Say(0215+ _x, 0215 ,'DM'		                                	,oFont10)
	oPrint:Say(0205+ _x, 0277, "Aceite",oFont07)
	oPrint:Say(0215+ _x, 0277 ,"N"                                       ,oFont10)
	oPrint:Say(0205+ _x, 0323, "Data do Processamento",oFont07)
//	oPrint:Say(0215+ _x, 0323 ,substr(Dtos(aDadosTit[7]),9,2)+"/"+substr(Dtos(aDadosTit[7]),6,2)+"/"+substr(Dtos(aDadosTit[7]),1,4)                        		,oFont10)
	oPrint:Say(0215+ _x, 0323 ,dtoc(date())                        		,oFont10)
	oPrint:Say(0205+ _x, 0423, "Nosso Numero",oFont07)
	oPrint:Say(0215+ _x, 0423 ,/*aDadosTit[6]*/ left(aDadosTit[6],(len(alltrim(aDadosTit[6]))-1))+'-'+right(aDadosTit[6],1) ,oFont10)
	oPrint:Say(0225+ _x, 0017, "Uso do Banco",oFont07)
	oPrint:Say(0225+ _x, 0103, "Carteira",oFont07)
	oPrint:Say(0235+ _x , 0103 ,aDadosBanco[6] ,oFont10)
	oPrint:Say(0225+ _x, 0153, "Moeda",oFont07)
	oPrint:Say(0235+ _x, 0153 ,"R$",oFont10)
	oPrint:Say(0225+ _x, 0213, "Quantidade",oFont07)
	oPrint:Say(0225+ _x, 0323, "Valor",oFont07)
	oPrint:Say(0225+ _x, 0423, "(=) Valor do Documento",oFont07)
	oPrint:Say(0235+ _x, 0423 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)
	oPrint:Say(0245+ _x, 0017, "Instruções (Todas as informações deste bloqueto são de exclusiva responsabilidade do Benefeciário)",oFont07n)
	oPrint:Say(0265+ _x, 0017, "ESTE BOLETO REPRESENTA DUPLICATA CEDIDA FIDUCIARIAMENTE AO BANCO, FICANDO",oFont07n)
	// QRCODE PIX
	if len(alltrim(cQrPix))>0
		oPrint:QRCode(0265+ _x+70,320,cQrPix,95)
	endif
	oPrint:Say(0274+ _x, 0017,"VEDADO O PAGAMENTO DE QUALQUER OUTRA FORMA QUE NãO ATRAVÉS DO PRESENTE BOLETO.",oFont07n)
	oPrint:Say(0290+ _x, 0017, "Não dispensar mora de: R$"+ Transform(((nValorSld*  nTxPer) /100),"@E 9,999,999.99") + " por dia de atraso.",oFont07n)
	oPrint:Say(0280+ _x, 0017, alltrim('MSG EXTRA'),oFont07n)
	if len(aSEEMSG)> 0
		oPrint:Say(0295+ _x, 0017, aSEEMSG[1],oFont07n)
	endif
	if len(aSEEMSG)> 1
		oPrint:Say(0305+ _x, 0017,aSEEMSG[2],oFont07n)
	endif
	if len(aSEEMSG)> 2
		oPrint:Say(0315+ _x, 0017, aSEEMSG[3],oFont07n)
	endif
	if len(aSEEMSG)> 3
		oPrint:Say(0325+ _x, 0017, aSEEMSG[4],oFont07n)
	endif

	oPrint:Say(0245+ _x, 0423, "(-) Desconto/Abatimanto",oFont07)
	oPrint:Say(0265+ _x, 0423, "(-) Outras Deduções",oFont07)
	oPrint:Say(0285+ _x, 0423, "(+) Mora/Multa",oFont07)
	oPrint:Say(0305+ _x, 0423, "(+) Outros Acréscimos",oFont07)
	oPrint:Say(0325+ _x, 0423, "(=) Valor Cobrado",oFont07)

	oPrint:Say(0345+ _x, 0017, "Pagador",oFont07)
	oPrint:Say(0355+ _x, 0017 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
	oPrint:Say(0365+ _x, 0017 ,aDatSacado[3]                                                ,oFont10)
	oPrint:Say(0375+ _x, 0017 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
	oPrint:Say(0385+ _x, 0017 ,aDatSacado[6]                                                ,oFont10)

	oPrint:Say(0425+ _x, 0017, "Sacador/Avalista",oFont07)


	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ?
	//ã  BOX: Ficha de Compensaçõo                             				  ã
	//çõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõçõ
	oPrint:Line(0473+ _x, 0120, 0490+ _x, 0120)
	oPrint:Line(0473+ _x, 0170, 0490+ _x, 0170)


	oPrint:Line(0510+ _x, 0015, 0510+ _x, 0550)
	oPrint:Line(0530+ _x, 0015, 0530+ _x, 0550)
	oPrint:Line(0550+ _x, 0015, 0550+ _x, 0550)
	oPrint:Line(0570+ _x, 0015, 0570+ _x, 0550)

	oPrint:Line(0570+ _x, 0100, 0530+ _x, 0100)

	oPrint:Line(0570+ _x, 0320, 0530+ _x, 0320)
	oPrint:Line(0570+ _x, 0210, 0530+ _x, 0210)
	oPrint:Line(0570+ _x, 0150, 0550+ _x, 0150)
	oPrint:Line(0550+ _x, 0270, 0530+ _x, 0270)
	oPrint:Line(0590+ _x, 0420, 0590+ _x, 0550)
	oPrint:Line(0610+ _x, 0420, 0610+ _x, 0550)
	oPrint:Line(0630+ _x, 0420, 0630+ _x, 0550)
	oPrint:Line(0650+ _x, 0420, 0650+ _x, 0550)
	oPrint:Line(0490+ _x, 0420, 0670+ _x, 0420)
	oPrint:Line(0670+ _x, 0015, 0670+ _x, 0550)
	oPrint:Line(0530+ _x, 0045, 0510+ _x, 0045)
	oPrint:SayBitMap(0470+ _x,0017,aBitmap[1], 60, 18)
	oPrint:Say(0495+ _x, 0017, "Local de Pagamento",oFont07)
	oPrint:Say(0488 + _x, 0250 ,CB_RN_NN[2]    ,oFont12)
	oPrint:Say(0505+ _x, 0017 ,"Pagável em Qualquer Banco até o Vencimento" 	,oFont10)
	oPrint:Say(0495+ _x, 0423, "Vencimento",oFont07)
	oPrint:Say(0505+ _x, 0423 ,substr(aDadosTit[4],9,2)+"/"+substr(aDadosTit[4],6,2)+"/"+substr(aDadosTit[4],1,4),oFont10)
	oPrint:Say(0523+ _x, 0017, "Beneficiario",oFont07)
	oPrint:Say(0518+ _x, 0050 ,aDadosEmp[1] +" "+ aDadosEmp[6],oFont10)

	oPrint:Say(0528+ _x, 0050 , alltrim(aDadosEmp[2]) +",  "+ AllTrim(aDadosEmp[3]) + ' ' +AllTrim(aDadosEmp[4]) 	,oFont08)
	oPrint:Say(0515+ _x, 0423, "Agencia/Cod. Beneficiario",oFont07)
	oPrint:Say(0525+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
	oPrint:Say(0535+ _x, 0017, "Data Documento",oFont07)
	oPrint:Say(0545+ _x, 0017 ,substr(aDadosTit[2],9,2)+"/"+substr(aDadosTit[2],6,2)+"/"+substr(aDadosTit[2],1,4)                        		,oFont10)
	oPrint:Say(0535+ _x, 0103, "Nro. Documento",oFont07)
	oPrint:Say(0545+ _x, 0103 ,aDadosTit[1],oFont10)
	oPrint:Say(0535+ _x, 0213, "Espãcie Doc.",oFont07)
	oPrint:Say(0545+ _x, 0213 ,'DM'		                                	,oFont10)
	oPrint:Say(0535+ _x, 0277, "Aceite",oFont07)
	oPrint:Say(0545+ _x, 0277 ,"N"                                        ,oFont10) //Aqui
	oPrint:Say(0535+ _x, 0323, "Data do Processamento",oFont07)
	oPrint:Say(0545+ _x, 0323 ,dtoc(date())                        		,oFont10)
	oPrint:Say(0535+ _x, 0423, "Nosso Numero",oFont07)
	oPrint:Say(0545+ _x, 0423 ,/*aDadosTit[6]*/ left(aDadosTit[6],(len(alltrim(aDadosTit[6]))-1))+'-'+right(aDadosTit[6],1) ,oFont10)
	oPrint:Say(0555+ _x, 0017, "Uso do Banco",oFont07)
	oPrint:Say(0555+ _x, 0103, "Carteira",oFont07)
	oPrint:Say(0565+ _x, 0103 ,aDadosBanco[6],oFont10)
	oPrint:Say(0555+ _x, 0153, "Moeda",oFont07)
	oPrint:Say(0565+ _x, 0153 ,"R$"                                        	,oFont10)
	oPrint:Say(0555+ _x, 0213, "Quantidade",oFont07)
	oPrint:Say(0555+ _x, 0323, "Valor",oFont07)
	oPrint:Say(0555+ _x, 0423, "(=) Valor do Documento",oFont07)
	oPrint:Say(0565+ _x, 0423 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)
	oPrint:Say(0575+ _x, 0017, "Instruções (Todas as informações deste bloqueto são de exclusiva responsabilidade do Benefeciário)",oFont07n)
	if len(alltrim(cQrPix))>0
		oPrint:QRCode(0585+ _x+80,320,cQrPix,95)
	endif
	oPrint:Say(0620+ _x, 0017, "Não dispensar mora de: R$"+ Transform(((nValorSld *  nTxPer) /100),"@E 9,999,999.99") + " por dia de atraso.",oFont07n)
	oPrint:Say(0610+ _x, 0017, alltrim('MSG EXTRA'),oFont07n)
	if len(aSEEMSG)> 0
		oPrint:Say(0625+ _x, 0017, aSEEMSG[1],oFont07n)
	endif
	if len(aSEEMSG)> 1
		oPrint:Say(0635+ _x, 0017,aSEEMSG[2],oFont07n)
	endif
	if len(aSEEMSG)> 2
		oPrint:Say(0645+ _x, 0017, aSEEMSG[3],oFont07n)
	endif
	if len(aSEEMSG)> 3
		oPrint:Say(0655+ _x, 0017, aSEEMSG[4],oFont07n)
	endif
	oPrint:Say(0575+ _x, 0423, "(-) Desconto/Abatimanto",oFont07)
	oPrint:Say(0595+ _x, 0423, "(-) Outras Deduções",oFont07)
	oPrint:Say(0615+ _x, 0423, "(+) Mora/Multa",oFont07)
	oPrint:Say(0635+ _x, 0423, "(+) Outros Acrãscimos",oFont07)
	oPrint:Say(0655+ _x, 0423, "(=) Valor Cobrado",oFont07)
	oPrint:Say(0675+ _x, 0017, "Pagador",oFont07)
	oPrint:Say(0685+ _x, 0017 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
	oPrint:Say(0695+ _x, 0017 ,aDatSacado[3]                                                ,oFont10)
	oPrint:Say(0705+ _x, 0017 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
	oPrint:Say(0715+ _x, 0017 ,aDatSacado[6]                                                ,oFont10)
	oPrint:Say(0755+ _x, 0017, "Sacador/Avalista",oFont07)
	oPrint:Say(0770+ _x, 0470, "Ficha de Compensaçõo",oFont07N)
	oPrint:Say(0770+ _x, 0380, "Autenticaçõo Mecãnica",oFont07)
	oPrint:Code128C(0820+ _x,020,CB_RN_NN[1], 38 )
	//MSBAR3("INT25",25.5,1,CB_RN_NN[1],oPrint,.F.,,,,1.3,,,,.F.)
	If lConferencia
		oPrint:Say  (0870+ _x,017,CB_RN_NN[1],oFont12C)
	endif
	oPrint:EndPage()
	oPrint:Print()
	FreeObj(oPrint)
	// cBolDir:= "C:\leef\"
	cArqOri := cPathTemp + cArqBol+'.pdf'
//	cArqDst :=	cBolDir+cArqBol+'.pdf'
	CONOUT('[REST_XBOLEEF]#######################################')
	CONOUT('[REST_XBOLEEF]#### VERIFICANDO SE GEROU O BOLETO ####')
	CONOUT('[REST_XBOLEEF]#### Boleto API/REST               ####')
	CONOUT('[REST_XBOLEEF]#### '+cArqOri)
	CONOUT('[REST_XBOLEEF]#######################################')
	oResponse:={}
	if !(File(cArqOri))
		lOk:=.F.
		CONOUT('[REST_XBOLEEF][FALHA]###################################')
		CONOUT('[REST_XBOLEEF][FALHA]##### ARQUIVO PDF NÃO GERADO  #####')
		CONOUT('[REST_XBOLEEF][FALHA]###################################')
	else
		cImagem := " "
		nArq:=fOpen(cArqOri)
		if nArq > -1 // abriu arquivo com sucesso
			cBuffer:=Space(nEof:=Fseek(nArq,0,2))
			Fseek(nArq,0,0)                        // posiciona no inicoResponseio do arquivo
			fRead(nArq,@cBuffer,nEof)              // lê o arquivo e armazena em cBuffer
			fClose(nArq)                           // fecha o arquivo
			cImagem := Encode64(cBuffer)           // Compacta o arquivo para transmissão WEB
			AADD(oResponse,cImagem)
		else
			lOk:=.F.
		endif
	endif
// 	Sleep(1000)
// 	_CopyFile(cArqOri, cArqDst)
	//if !(File(cArqDst))
	//	CONOUT('[REST_XBOLEEF][FALHA]######################################')
	//	CONOUT('[REST_XBOLEEF][FALHA]##### FALHA AO EXECUTA A COPIA   #####')
	//	CONOUT('[REST_XBOLEEF][FALHA]######################################')
	//	CONOUT('[REST_XBOLEEF][FALHA]##### Pasta Origem  : '+cArqOri)
	//	CONOUT('[REST_XBOLEEF][FALHA]##### Pasta Destino : '+cArqDst)
	//	CONOUT('[REST_XBOLEEF][FALHA]######################################')
	//endif
return({lOk,oResponse})

//static function LFJ2XBOL(cArqBol,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN,aDesc,cQrPix,cPassword,nTxPer,nTotAbat,nValorSld,aSEEMSG)
//	Local cRetJson := ''
//	Local oData:= JsonObject():New()
//	oData['cArqBol']      := cArqBol
//	oData['aBitmap']      := aBitmap
//	oData['aDadosEmp']    := aDadosEmp
//	oData['aDadosTit']    := aDadosTit
//	oData['aDadosBanco']  := aDadosBanco
//	oData['aDatSacado']   := aDatSacado
//	oData['aBolText']     := aBolText
//	oData['CB_RN_NN']     := CB_RN_NN
//	oData['aDesc']        := aDesc
//	oData['cQrPix']       := cQrPix
//	oData['cPassword']    := cPassword
//	oData['nTxPer']       := nTxPer
//	oData['nTotAbat']     := nTotAbat
//	oData['nValorSld']    := nValorSld
//	oData['aSEEMSG']      := aSEEMSG
//	oData['cPathTemp']	  := '\SPOOL\'
//	cRetJson:= oData:toJson()
//	FreeObj(oData)
//return(cRetJson)


