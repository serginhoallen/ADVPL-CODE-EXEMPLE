#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F70GRSE1  ºAutor  ³Eliandro Cardoso    º Data ³  05/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE na baixa de títulos a receber.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function F70GRSE1()
************************
Local aArea 	:= GetArea()
Local cEmailFlw := ''
Local aDados 	:= {}
Local aJson		:= {}
Local cUrl      := SUPERGETMV("NWL_URLAPI", .F., "http://10.17.7.22:8084") //URL INTERNA

If !Empty(SE1->E1_ZCODOP)
	//Tratamento de baixa de numerário
	If SE1->E1_PREFIXO == 'NF' .And. u_fVrfSaldo('NF', Alltrim(SE1->E1_ZCODOP)) == 0
	
		aadd(aJson,{"Chave" 	,SM0->(M0_CODIGO+M0_CODFIL)+Alltrim(SE1->E1_ZCODOP)})
		aadd(aJson,{"DataBaixa" ,Alltrim(Str(Year(SE1->E1_BAIXA)))+"-"+Alltrim(Str(Month(SE1->E1_BAIXA)))+"-"+Alltrim(Str(Day(SE1->E1_BAIXA)))})
	
		u_fMntJson(aJson,'/api/notafiscal/v1/baixanotafiscal', cUrl ,SE1->E1_ZCODOP )
		
	Endif
Endif
RestArea(aArea)
Return