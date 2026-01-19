#INCLUDE "rwmake.ch"                                           

User Function VED057A()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³VED057 º Autor ³ Leonardo J Koerich Jr  º Data ³  22/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Calcular descontos do cabecalho                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nDesc1  := 0.00
Local nDesc2  := 0.00
Local nDesc3  := 0.00
Local nDesc4  := 0.00
Local nDesc5  := 0.00
Local nDesc6  := 0.00
Local nDescAv := 0.00
Local nPrcVen := 0.00

nPosPrcVen	:= ASCAN(aHeader,{ |x| ALLTRIM(x[2])=="C6_PRCVEN" })
nPosPrUnit	:= ASCAN(aHeader,{|x| ALLTRIM(x[2])=="C6_PRUNIT"})

nPrcVen := ACOLS[N,nPosPrcVen]    

If !Empty(M->C5_DESC1)
	nDesc1  := 1 - (M->C5_DESC1/100)
Endif
If !Empty(M->C5_DESC2)
	nDesc2  := 1 - (M->C5_DESC2/100)
Endif
If !Empty(M->C5_DESC3)
	nDesc3  := 1 - (M->C5_DESC3/100)
Endif
If !Empty(M->C5_DESC4)
	nDesc4  := 1 - (M->C5_DESC4/100)
Endif
If !Empty(M->C5_DESC5)
	nDesc5  := 1 - (M->C5_DESC5/100)
Endif
If !Empty(M->C5_DESC6)
	nDesc6  := 1 - (M->C5_DESC6/100)
Endif

//If !Empty(M->C5_DESCAV)
	nDescAv := ( 1 - ((M->C5_DESCAV)/100) )  * ( 1 -  (GdFieldGet("C6_VDDESGR")/100) )
//Endif

//If !Empty(nDescAv)
	nPrcVen := ACOLS[N,nPosPrUnit]
	If !Empty(nDesc1)
		nPrcVen *= nDesc1
	Endif
	If !Empty(nDesc2)
		nPrcVen *= nDesc2
	Endif
	If !Empty(nDesc3)
		nPrcVen *= nDesc3
	Endif
	If !Empty(nDesc4)
		nPrcVen *= nDesc4
	Endif
	If !Empty(nDesc5)
		nPrcVen *= nDesc5
	Endif
	If !Empty(nDesc6)
		nPrcVen *= nDesc6
	Endif
	If !Empty(nDescAv)
		nPrcVen *= nDescAv
	Endif
///Endif

Return(nPrcVen)
