#INCLUDE "PROTHEUS.CH" 
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPDPIS07   ºAutor  ³ Diego Bueno       º Data ³  26/12/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para possibilitar a geração do registro   º±±
±±º          ³ 0500 quando o código da conta contábil é diferente do      º±±
±±º          ³ informado na nota fiscal.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FISA008                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPDPIS07()
Local 	aArea 		:=  GetArea()
Local 	aAreaSD2 	:=  SD2->(GetArea())
Local 	aAreaSB1 	:=  SB1->(GetArea())
Local 	aAreaCTT 	:=  CTT->(GetArea())
Local	cFilSFT		:=	PARAMIXB[1]	//FT_FILIAL
Local	cTpMov		:=	PARAMIXB[2]	//FT_TIPOMOV
Local	cSerie		:=	PARAMIXB[3]	//FT_SERIE
Local	cDoc		:=	PARAMIXB[4]	//FT_NFISCAL
Local	cClieFor	:=	PARAMIXB[5]	//FT_CLIEFOR
Local	cLoja		:=	PARAMIXB[6]	//FT_LOJA
Local	cItem		:=	PARAMIXB[7]	//FT_ITEM
Local	cProd		:=	PARAMIXB[8]	//FT_PRODUTO
Local   cFilSED     :=  xFilial("SED")	 	
Local	cConta		:=	""
Local   cGprProdCtb :=  ""
Local   cGrpCcCtb   :=  ""

if GetMv("MV_XSPDPIS",,.F.)

	DbSelectArea("SD2")
	SD2->(DbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	
	DbSelectArea("SC5")
	SC5->(DbSetOrder(1))                                                                                                     
	
	DbSelectArea("SED")
	SED->(DbSetOrder(1))                                                                                                     
	

	if SD2->(DbSeek( cFilSFT + cDoc + cSerie + cClieFor + cLoja + cProd + cItem )) ;
		.And. SC5->(DbSeek( SD2->(D2_FILIAL + D2_PEDIDO) ) )  ;
		.And. SED->(DbSeek( cFilSED + SC5->C5_NATUREZ ) )
		 cConta := SED->ED_XCTAREC
	else
		cConta := Space(20)
	Endif


Endif
RestArea(aAreaSD2)
RestArea(aAreaSB1)
RestArea(aAreaCTT)
RestArea(aArea)
Return cConta