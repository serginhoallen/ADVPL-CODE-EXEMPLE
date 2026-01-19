#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³CNABXFUN  ºAutor  ³                    º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Funcoes CNAB                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function IniVar() 

Public __cNumBor := SE2->E2_NUMBOR  //Variavel que vai saber qual bordero passou
Public __cNum    := '0001'          //Contador de borderos
Public __cLinhas := '000001'        //Contador de linhas do arquivo
Public __cLinBor := '000000'        //Contador de linhas do bordero

Return('0000')                                                     

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function ContBor()

If SE2->E2_NUMBOR <> __cNumBor //Já estou no proximo bordero //Var Public que sabe qual bordero anterior
   __cNumbor := SE2->E2_NUMBOR
   __cNum := StrZERO((Val(__cNum)+1),4)
EndIf

Return(__cNum)

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function ContLin(cRet)

__cLinhas := StrZERO((Val(__cLinhas)+1),6) //Contador de linhas do arquivo
If cRet == '3'
	__cLinBor := StrZERO((Val(__cLinBor)+1),6)
EndIf

Return(cRet) 

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function ContTr9()

__cLinhas := StrZERO((Val(__cLinhas)+1),6) //Contador de linhas do arquivo

Return('9999')

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function SaldAbt()


Local aArea    := GetArea()
Local aAreaSE2 := SE2->(GetArea())
local nAbat    := 0

//Procura abatimento
nAbat := Posicione('SE2',1,xFilial('SE2')+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+'AB-','E2_VALOR')

//Volto area original
RestArea(aAreaSE2)
RestArea(aArea)

//Return(STRZERO((SE2->E2_SALDO - SE2->E2_SDDECRE - nAbat )*100, 15))
Return(STRZERO((SE2->E2_SALDO - SE2->E2_SDDECRE - nAbat + SE2->E2_SDACRES)*100, 15))

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function FimBord()

nSomaValor := 0  
__cLinBor := '000000'

Return(Space(10))

/*
*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function xxx()


Local aArea    := GetArea()
Local aAreaSE2 := SE2->(GetArea())
local nAbat    := 0

//Procura abatimento
nAbat := Posicione('SE2',1,xFilial('SE2')+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+'AB-','E2_VALOR')

//Volto area original
RestArea(aAreaSE2)
RestArea(aArea)

//Return(STRZERO((SE2->E2_VALOR-nAbat)*100, 15))
Return(STRZERO((SE2->E2_SALDO-nAbat)*100, 15))

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function xxx()

Local cRet := SE2->E2_CODBAR

If Len(Alltrim(cRet)) <> 44 .and. !SubStr(cRet,1,2) $ '81/82/83/84/85'     //44 posicoes é o código de barras, se tiver 47 entao o que temos é a linha digitavel

   cRet := Substr(SE2->E2_CODBAR,01,03)            // banco
   cRet := cRet + Substr(SE2->E2_CODBAR,04,01)     // moeda
   cRet := cRet + Substr(SE2->E2_CODBAR,33,01)     // dac
   cRet := cRet + Substr(SE2->E2_CODBAR,34,04)     // fator vcto
   cRet := cRet + Substr(SE2->E2_CODBAR,38,10)     // valor
   cRet := cRet + Substr(SE2->E2_CODBAR,05,05)     // livre
   cRet := cRet + Substr(SE2->E2_CODBAR,11,10)     // livre
   cRet := cRet + Substr(SE2->E2_CODBAR,22,10)     // livre

//a decomposicao dos nuemro digital dos titulo de concessionarias eh diferente
ElseIf Len(Alltrim(cRet)) <> 44 .and. SubStr(cRet,1,2) $ '81/82/83/84/85'

//concessionarias sao 4 cadeias de 11 caracteres + 1 digito verificador, portanto vamos tirar estes digito...
   
   cRet := Substr(SE2->E2_CODBAR,01,11)            
   cRet := cRet + Substr(SE2->E2_CODBAR,13,11)     
   cRet := cRet + Substr(SE2->E2_CODBAR,25,11)     
   cRet := cRet + Substr(SE2->E2_CODBAR,37,11)     

EndIf

Return(cRet)

*****************************************************************************
*****************************************************************************
*****************************************************************************
User Function xxx()

nQtdTitLote++

Return(nQtdTitLote) 

*/