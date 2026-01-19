#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ MT103DRF   ³ Autor ³ Celio Oliveira        ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Ponto de entrada pertence ao MATA103X (Funcoes de validacao e  ³±±
±±³          ³ controle de interface de entrada). E executado na rotina de    ³±±  
±±³          ³ validacao do codigo do fornecedor, NFEFORNECE(), para nota de  ³±± 
±±³          ³ entrada padrao. Tambem e executado na rotina A103Fiscal do     ³±± 
±±³          ³ MATA103 quando da classificacao de pre-nota de entrada.        ³±± 
±±³          ³ Permite altear o combobox com a informacao de geracao da DIRF, ³±± 
±±³          ³ e o codigo de retencao. Disponivel para IRRF, ISS, PIS, Cofins ³±±
±±³          ³ e CSLL.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE   ³ MT103DRF - Altera combobox ([nCombo], [cCodRet]) --> aImpRet   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PARAMETROS³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RETORNO   ³ Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT103DRF()
Local nCombo  := PARAMIXB[1] 
Local cCodRet := PARAMIXB[2] 
//Local oCombo  := PARAMIXB[3] 
//Local oCodRet := PARAMIXB[4] 
Local aImpRet := {}

nCombo := 1

/*
If nCombo == 1 .And. SA2->A2_TIPO == 'J'
   cCodRet := "1708"
  aAdd(aImpRet,{"IRR",nCombo,cCodRet})
ElseIf nCombo == 1 .And. SA2->A2_TIPO == 'F'
   cCodRet := "0588"
   aAdd(aImpRet,{"IRR",nCombo,cCodRet})
EndIf
*/

If nCombo == 1
   cCodRet := SA2->A2_XCODRET
    aAdd(aImpRet,{"IRR",nCombo,cCodRet}) 
EndIf

nCombo  := 2
cCodRet := "    "
aAdd(aImpRet,{"ISS",nCombo,cCodRet})

nCombo  := 1
cCodRet := "5952"
aAdd(aImpRet,{"PIS",nCombo,cCodRet})

nCombo  := 1
cCodRet := "5952"
aAdd(aImpRet,{"COF",nCombo,cCodRet})
              
nCombo  := 1
cCodRet := "5952"
aAdd(aImpRet,{"CSL",nCombo,cCodRet})
//oCombo:=Refresh()
//oCodRet:=Refresh()
Return aImpRet
