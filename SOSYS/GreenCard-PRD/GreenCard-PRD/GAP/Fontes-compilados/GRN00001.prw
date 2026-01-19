#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

#DEFINE PASTAPDF "\PDFEMAIL\"

/*/{Protheus.doc} GRN00001
	
	Tratamento do valor do desconto e decrescimo

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/
User Function GRN00001(cNomeArq,;
						 	cPathCli,; 
						 	cCodBar,;
						 	cCodBDig,;
							cBenefic,;
							cNossoNum,;
							dVencto,;
							dDtDoc,;
							cNumDoc,;
							cCarteira,;
							cAgencia,;
							cCodBenef,;
							nValorTit,;
							cNomePag,;
							cCnpjPag,;
							cEspecfDoc,;
							cAceite,;
							dDtMovto,;
							dDtOper,;
							cCip,;
							cEspecie,;
							cCnpjBenf,;
							aObs1,;
							aObs2,;
							cEndPag,;
							lSacAval,;
							lPJ,;
							cNumBco,;
							cNomeBco,;
							nVlDesc,;
							nVlMult,;
							cLocalPgto,;
							cBmp,;
							lImpPdf,;
							oPrint;
						 ) 
						 
Local aArea 			:= GetArea()

Default cNomeArq	:= "" 
Default cPathCli	:= "" 
Default cCodBar		:= "" 
Default cCodBDig	:= ""
Default cBenefic	:= ""
Default cNossoNum	:= ""
Default dVencto		:= CTOD('')
Default dDtDoc		:= CTOD('')
Default cNumDoc		:= ""
Default cCarteira	:= ""
Default cAgencia	:= ""
Default cCodBenef	:= ""
Default nValorTit	:= 0
Default cNomePag	:= ""
Default cCnpjPag	:= ""
Default cEspecfDoc	:= ""
Default cAceite		:= ""
Default dDtMovto	:= CTOD('')
Default dDtOper		:= CTOD('')
Default cCip		:= ""
Default cEspecie	:= ""
Default cCnpjBenf	:= ""
Default aObs1		:= {}                      
Default aObs2		:= {}                      
Default cEndPag		:= ""
Default lSacAval	:= .F.
Default lPJ			:= .T.
Default cNumBco		:= "" 
Default cNomeBco	:= ""
Default nVlDesc		:= 0
Default nVlMult		:= 0
Default lImpPdf		:= .F.
Default oPrint		:= Nil


If !lImpPdf 
	//Criação do objeto
	oPrint 	:= FWMSPrinter():New(cNomeArq, IMP_PDF,.F. ,Iif(lImpPdf, "",AllTrim(cPathCli)),.T.,,,,,.F.,,lImpPdf/*Não  apresenta o pdf*/)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4) 
	oPrint:SetMargin(10,10,10,10)
EndIf

//Impressão do layout do boleto
ImpLayout(oPrint,;	
			cCodBar,; 
			cCodBDig,;	
			cBenefic,;
			cNossoNum,;
			dVencto,;
			dDtDoc,;
			cNumDoc,;
			cCarteira,;
			cAgencia,;
			cCodBenef,;
			nValorTit,;
			cNomePag,;
			cCnpjPag,;
			cEspecfDoc,;
			cAceite,;
			dDtMovto,;
			dDtOper,;
			cCip,;
			cEspecie,;
			cCnpjBenf,;
			aObs1,;
			aObs2,;
			cEndPag,;
			lSacAval,;
			lPJ,;
			cNumBco,;
			cNomeBco,;
			nVlDesc,;
			nVlMult,;
			cLocalPgto,;
			cBmp;
			)

//Local de gravação do arquivo pdf
If !lImpPdf
	oPrint:cPathPDF := cPathCli
EndIf

If !lImpPdf
	oPrint:Preview()
EndIf

RestArea(aArea)
Return 


/*/{Protheus.doc} GRN00001
	
	Imprime o layout do arquivo

	@type function
    @author TOTVS
    @since 18/06/2022
    @version 1.0
/*/ 
Static Function ImpLayout(oPrint,;
								cCodBar,; 
								cCodBDig,;	
								cBenefic,;
								cNossoNum,;
								dVencto,;
								dDtDoc,;
								cNumDoc,;
								cCarteira,;
								cAgencia,;
								cCodBenef,;
								nValorTit,;
								cNomePag,;
								cCnpjPag,;
								cEspecfDoc,;
								cAceite,;
								dDtMovto,;
								dDtOper,;
								cCip,;
								cEspecie,;
								cCnpjBenf,;
								aObs1,;
								aObs2,;
								cEndPag,;
								lSacAval,;
								lPJ,;
								cNumBco,; 
								cNomeBco,;
								nVlDesc,;
								nVlMult,;
								cLocalPgto,;
								cBmp;
								) 

Local aArea 	:= GetArea() 
Local oFont6n	:= TFont():New("Arial",,6,,.T.,,,,,.F.,.F.)
Local oFont6	:= TFont():New("Arial",,6,,.F.,,,,,.F.,.F.)
Local oFont10n	:= TFont():New("Arial",,10,,.T.,,,,,.F.,.F.)
Local oFont14n	:= TFont():New("Arial",,14,,.T.,,,,,.F.,.F.)
Local nX		:= 0 
Local nLinAux	:= 0

Default cNumBco 	:= "341-7"
Default cNomeBco 	:= "Banco Itaú S.A."
Default cBmp		:= "\pdfemail\logoitau.jpg"

oPrint:StartPage()

oPrint:SayBitMap( 20,40,cBmp,30,30 )
oPrint:Say(45,75,cNomeBco				, oFont10n)//Banco

//Box 1
oPrint:Box(50,40,270,550 )
oPrint:Line(30,150,50,150)//Coluna 1 linha 1
oPrint:Say(45,155,cNumBco, oFont14n)//Numeros do codigo de barras linha 5  
oPrint:Line(30,200,50,200)//Coluna 2 linha 1
oPrint:Say(45,230,cCodBDig, oFont14n)//Numeros do codigo de barras linha 5  

oPrint:Line(75,040,75,550)//Linha 2
If cNumBco = "237"
	oPrint:Say(57,45,"Beneficiário"	, oFont6)
	oPrint:Say(70,045,substr(alltrim(cBenefic)+" "+alltrim(SM0->M0_CGC)+" "+alltrim(SM0->M0_ENDCOB),1,47), oFont10n)//Beneficiario Linha 1
Else
	oPrint:Say(57,45,"Cedente"	, oFont6)
	oPrint:Say(70,045,cBenefic, oFont10n)//Beneficiario Linha 1
EndIf

oPrint:Line(50,265,75,265)//Coluna 1 linha 2
oPrint:Say(57,270,"Ag/Cód do Cedente"	, oFont6)
oPrint:Say(70,275,Alltrim(cAgencia)+"/"+cCodBenef, oFont10n)
oPrint:Line(50,350,75,350)//Coluna 2 linha 2
oPrint:Say(57,355,"Espécie"	, oFont6)
oPrint:Say(70,355,cEspecfDoc, oFont10n)
oPrint:Line(50,400,75,400)//Coluna 3 linha 2
oPrint:Say(57,405,"Quantidade"	, oFont6)
oPrint:Line(50,460,75,460)//Coluna 4 linha 2
oPrint:Say(57,465,"Nosso número"	, oFont6)
oPrint:Say(70,465,cNossoNum, oFont10n)

oPrint:Line(100,040,100,550)//Linha 3
oPrint:Say(82,45,"Nº documento"	, oFont6)
oPrint:Say(95,45,cNumDoc, oFont10n)
oPrint:Line(75,185,100,185)//Coluna 1 linha 3
oPrint:Say(82,190,"CPF/CNPJ"	, oFont6)
oPrint:Say(95,190,cCnpjBenf, oFont10n)
oPrint:Line(75,300,100,300)//Coluna 2 linha 3
oPrint:Say(82,305,"Vencimento"	, oFont6)
oPrint:Say(95,305,dtoc(dVencto), oFont10n)
oPrint:Line(75,415,100,415)//Coluna 3 linha 3 
oPrint:Say(82,420,"(=) Valor Documento"	, oFont6)
oPrint:Say(95,420,Transform(nValorTit,X3PICTURE("E1_VALOR")), oFont10n)

oPrint:Line(125,040,125,550)//Linha 4
oPrint:Say(107,45,"(-) Descontos / Abatimentos"	, oFont6)
oPrint:Say(120,45,If(nVlDesc>0,Transform(nVlDesc,X3PICTURE("E1_VALOR")),""), oFont10n)
oPrint:Line(100,150,125,150)//Coluna 1 linha 4
oPrint:Say(107,155,"(-) Outras deduções"	, oFont6)
oPrint:Say(120,155,"", oFont10n) //Transform(0,X3PICTURE("E1_VALOR"))
oPrint:Line(100,250,125,250)//Coluna 2 linha 4
oPrint:Say(107,255,"(+) Mora / Multa"	, oFont6)
oPrint:Say(120,255,If(nVlMult>0,Transform(nVlMult,X3PICTURE("E1_VALOR")),""), oFont10n)
oPrint:Line(100,350,125,350)//Coluna 3 linha 4
oPrint:Say(107,355,"(+) Outros acréscimos"	, oFont6)
oPrint:Say(120,355,"", oFont10n) //Transform(0,X3PICTURE("E1_VALOR"))
oPrint:Line(100,450,125,450)//Coluna 4 linha 4
oPrint:Say(107,455,"(=) Valor cobrado"	, oFont6)
oPrint:Say(120,455,If(nValorTit>0,Transform(nValorTit,X3PICTURE("E1_VALOR")),""), oFont10n)

oPrint:Line(150,040,150,550)//Linha 5
If cNumBco = "237"
	oPrint:Say(132,45,"Pagador"	, oFont6)
Else
	oPrint:Say(132,45,"Sacado"	, oFont6)
EndIf
oPrint:Say(145,45,cNomePag	, oFont10n)
oPrint:Say(157,45,"Demonstrativo"	, oFont6)
oPrint:Say(157,430,"Autenticação mecânica"	, oFont6)

nLinAux := 0
For nX := 1 To Len(aObs1)
	oPrint:Say(177+nLinAux,045,aObs1[nX]	, oFont10n)//Observações
	nLinAux += 10
Next

oPrint:Say(275,490,"Corte na linha pontilhada"	, oFont6)
oPrint:Say(280,040,Replicate("- ",155) , oFont6)//Traços de separação



//Novo bloco com os dados do boleto
oPrint:SayBitMap( 280,40,cBmp,30,30 )
oPrint:Say(305,75,cNomeBco				, oFont10n)//Banco

oPrint:Box(310,40,590,550 )
oPrint:Line(290,150,310,150)//Coluna 1 linha 1
oPrint:Say(305,155,cNumBco, oFont14n)//Numeros do codigo de barras linha 5  
oPrint:Line(290,200,310,200)//Coluna 2 linha 1
oPrint:Say(305,230,cCodBDig, oFont14n)//Numeros do codigo de barras linha 5  

oPrint:Line(335,040,335,550)//Linha 2
oPrint:Say(317,45,"Local de pagamento"	, oFont6)
If cNumBco = "237"
	oPrint:Say(330,045,"Pagável preferencialmente no Banco Bradesco e Bradesco Expresso", oFont6n)//Local de pagamento linha 6
Else
	oPrint:Say(330,045,cLocalPgto, oFont6n)//Local de pagamento linha 6
EndIf
oPrint:Line(310,400,335,400)//Coluna 1 linha 2
oPrint:Say(317,405,"Vencimento"	, oFont6)
oPrint:Say(330,490,dtoc(dVencto), oFont10n)

oPrint:Line(360,040,360,550)//Linha 3
If cNumBco = "237"
	oPrint:Say(342,45,"Beneficiário"	, oFont6)
	oPrint:Say(355,045,alltrim(cBenefic)+" "+alltrim(SM0->M0_CGC)+" "+alltrim(SM0->M0_ENDCOB), oFont10n)//Beneficiario Linha 1
Else
	oPrint:Say(342,45,"Cedente"	, oFont6)
	oPrint:Say(355,045,cBenefic, oFont10n)//Beneficiario Linha 1
EndIf

oPrint:Line(335,400,360,400)//Coluna 1 linha 3
oPrint:Say(342,405,"Agência/Código cedente"	, oFont6)
oPrint:Say(355,490,Alltrim(cAgencia)+"/"+cCodBenef, oFont10n)

oPrint:Line(385,040,385,550)//Linha 4
oPrint:Say(367,45,"Data do documento"	, oFont6)
oPrint:Say(380,45,DTOC(dDtDoc)			, oFont10n)
oPrint:Line(360,140,385,140)//Coluna 1 linha 4
oPrint:Say(367,145,"Nº documento"	, oFont6)
oPrint:Say(380,145,cNumDoc		, oFont10n)
oPrint:Line(360,210,385,210)//Coluna 2 linha 4
oPrint:Say(367,215,"Espécie doc"	, oFont6)
oPrint:Say(380,215,cEspecie		, oFont10n)
oPrint:Line(360,280,385,280)//Coluna 3 linha 4
oPrint:Say(367,285,"Aceite"	, oFont6)
oPrint:Say(380,285,cAceite		, oFont10n)
oPrint:Line(360,335,385,335)//Coluna 4 linha 4
oPrint:Say(367,340,"Data processamento"	, oFont6)
oPrint:Say(380,340,DTOC(dDtDoc)			, oFont10n)
oPrint:Line(360,400,385,400)//Coluna 5 linha 4
oPrint:Say(367,405,"Nosso número"	, oFont6)
oPrint:Say(380,465,cNossoNum			, oFont10n) //485


oPrint:Line(410,040,410,550)//Linha 5
oPrint:Say(392,45,"Uso do banco"	, oFont6)
oPrint:Line(385,140,410,140)//Coluna 1 linha 5
oPrint:Say(392,145,"Carteira"	, oFont6)
oPrint:Say(405,145,cCarteira	, oFont10n)
oPrint:Line(385,180,410,180)//Coluna 2 linha 5
oPrint:Say(392,185,"Espécie"	, oFont6)
oPrint:Say(405,185,	cEspecfDoc	, oFont10n)
oPrint:Line(385,210,410,210)//Coluna 3 linha 4
oPrint:Say(392,215,"Quantidade"	, oFont6)
oPrint:Line(385,335,410,335)//Coluna 4 linha 4
oPrint:Say(392,340,"Valor Documento"	, oFont6)
oPrint:Line(385,400,410,400)//Coluna 5 linha 4
oPrint:Say(392,405,"(=) Valor do Documento"	, oFont6)
oPrint:Say(405,480,Transform(nValorTit,X3PICTURE("E1_VALOR")), oFont10n)

oPrint:Say(417,45,"Instruções (Texto de responsabilidade do cedente)"	, oFont6)
nLinAux := 0
For nX := 1 To Len(aObs2)
	oPrint:Say(440+nLinAux,045,aObs2[nX]	, oFont10n)//Observações
	nLinAux += 10
Next


oPrint:Line(435,400,435,550)//Linha 6
oPrint:Line(410,400,435,400)//Coluna 1 linha 6
oPrint:Say(417,405,"(-) Descontos / Abatimentos"	, oFont6)
oPrint:Say(430,480,If(nVlDesc>0,Transform(nVlDesc,X3PICTURE("E1_VALOR")),""), oFont10n)
oPrint:Line(460,400,460,550)//Linha 7
oPrint:Line(435,400,460,400)//Coluna 1 linha 7
oPrint:Say(442,405,"(-) Outras deduções"	, oFont6)
oPrint:Line(485,400,485,550)//Linha 8
oPrint:Line(460,400,485,400)//Coluna 1 linha 8
oPrint:Say(467,405,"(+) Mora / Multa"	, oFont6)
oPrint:Say(480,480,IF(nVlMult>0,Transform(nVlMult,X3PICTURE("E1_VALOR")),""), oFont10n)
oPrint:Line(510,400,510,550)//Linha 9
oPrint:Line(485,400,510,400)//Coluna 1 linha 9
oPrint:Say(492,405,"(+) Outros acréscimos"	, oFont6)
oPrint:Line(535,040,535,550)//Linha 10
oPrint:Line(510,400,590,400)//Coluna 1 linha 10
oPrint:Say(517,405,"(=) Valor cobrado"	, oFont6)
oPrint:Say(530,480,IF(nValorTit>0,Transform(nValorTit,X3PICTURE("E1_VALOR")),""), oFont10n)
If cNumBco = "237"
	oPrint:Say(542,45,"Pagador"	, oFont6)
Else
	oPrint:Say(542,45,"Sacado"	, oFont6)
EndIf
If lPJ//Mascara para pesso juridica
	oPrint:Say(552,45,Alltrim(cNomePag) + " - CPF/CNPJ "+Transform(cCnpjPag,"@R 99.999.999/9999-99") , oFont10n)
Else//Mascara para pessoa fisica
	oPrint:Say(552,45,Alltrim(cNomePag) + " - CPF/CNPJ "+Transform(cCnpjPag,"@R 999.999.999-99"), oFont10n)
EndIf                                                                                                                               
oPrint:Say(562,45,Alltrim(cEndPag) , oFont10n)

oPrint:Say(542,405,"Cód. Baixa"	, oFont6)

oPrint:Say(597,45,"Sacador/Avalista"	, oFont6)
oPrint:Say(597,405,"Autenticação mecânica - Ficha de Compensação"	, oFont6)
oPrint:FwMSBAR("INT25" ,51,4,cCodBar,oPrint,.F.,Nil,Nil,0.017,1,Nil,Nil,"A",.F. ) //datasupri


oPrint:EndPage()                            
RestArea(aArea)
Return  




