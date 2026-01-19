#include 'protheus.ch'
#include 'parmtype.ch'

User Function MT100GE2()

Local aTitAtual := PARAMIXB[1] //ACols dos títulos financeiro a pagar
Local nOpc      := PARAMIXB[2] //1=inclusão de títulos / 2=exclusão de títulos
Local aHeadSE2  := PARAMIXB[3] //AHeader dos títulos financeiros a pagar
Local aParcelas := ParamIXB[5] //Numero da parcela sendo processada
Local nX        := ParamIXB[4] //Array das parcelas do titulo

Local aAreaSD1 := GetArea("SD1")

 
Local nPos   := Ascan(aHeadSE2,{|x| Alltrim(x[2]) == 'E2_LINDIG'})
Local cLinSE2:= PARAMIXB[1][nPos]

// 18-05-2020 - Diego Martins
// Gravar Invoice na SE2 Relatório FINR150 
 
//.....Exemplo de customização
If nOpc == 1 //..

     ////  POSICIONA NO  SD1 
     SD1->(DbSelectArea("SD1"))
     SD1->(DbSetOrder(1)) 
     SD1->(DbSeek(xFilial("SD1") + SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)) )
 
     //SE2->E2_XBLQFIS :="S"
     SE2->E2_CONTAD  := SA2->A2_CONTA 
     SE2->E2_CCD     := SD1->D1_CC
     SE2->E2_CCUSTO  := SD1->D1_CC
     SE2->E2_ITEMCTA := SD1->D1_ITEMCTA
     SE2->E2_FORBCO  := SA2->A2_BANCO
     SE2->E2_FORAGE  := SA2->A2_AGENCIA
     SE2->E2_FORCTA  := SA2->A2_NUMCON 
     SE2->E2_FORMPAG := SA2->A2_FORMPAG
     SE2->E2_HIST    := "PED:. " + Alltrim(SD1->D1_PEDIDO)
     
     SE2->E2_XCDESCR := POSICIONE("CTT",1,xfilial("CTT")+SD1->D1_CC,"CTT_DESC01")

     
     SE2->E2_LINDIG    := cLinSE2
     SE2->E2_CODBAR    := FinLDCB(cLinSE2)                                                                               

     RestArea(aAreaSD1)
Endif
 

Return(Nil)
