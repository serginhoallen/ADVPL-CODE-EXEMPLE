#INCLUDE "rwmake.ch"

User Function VED057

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
Local nDescAv := 0.00
Local nPrcVen := TMP1->CK_PRCVEN

If !Empty(M->CJ_DESC1)
	nDesc1  := 1 - (M->CJ_DESC1/100)
Endif
If !Empty(M->CJ_DESC2)
	nDesc2  := 1 - (M->CJ_DESC2/100)
Endif
If !Empty(M->CJ_DESC3)
	nDesc3  := 1 - (M->CJ_DESC3/100)
Endif
If !Empty(M->CJ_DESC4)
	nDesc4  := 1 - (M->CJ_DESC4/100)
Endif
If !Empty(M->CJ_DESCAV)
	nDescAv := 1 - (M->CJ_DESCAV/100)
Endif

If !Empty(nDescAv)
	nPrcVen := TMP1->CK_PRUNIT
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
	If !Empty(nDescAv)
		nPrcVen *= nDescAv
	Endif
Endif

Return(nPrcVen)