#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO3     ºAutor  ³Microsiga           º Data ³  11/25/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function LP508()
Local cHistorico := ""

cHistorico := "VLR REF."+Alltrim(SEZ->EZ_TIPO)+" "+SEZ->EZ_PREFIXO+"-"+;
              Alltrim(SEZ->EZ_NUM)+" "+Alltrim(SEZ->EZ_PARCELA)+" "+Alltrim(SA2->A2_NREDUZ )+;
              " - EMISSAO "+DTOC(POSICIONE("SE2" , 1 , xFilial("SE2") +SEZ->(EZ_PREFIXO+EZ_NUM+EZ_PARCELA+EZ_TIPO+EZ_CLIFOR+EZ_LOJA),"E2_EMISSAO"))

Return(cHistorico)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LP532     ºAutor  ³Microsiga           º Data ³  12/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Contabilizacao da retencao do PCC                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function LP532(cImposto)
Local aArea    := GetArea()
Local aAreaSE2 := SE2->(GetArea())
Local cChave   := SE2->(E2_PREFIXO+E2_NUM)
Local cTitPai  := PadR(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA),TamSx3("E2_TITPAI")[1])
Local nValor   := 0 
Local cHistorico := ""                                   
Local cFiltro := SE2->(DBFILTER()) // Salva o filtro atual, para restaurar no final da rotina

cNat := ""
If "PIS" $ cImposto
   cNat := "26001003"
ElseIf "COFINS" $ cImposto 
   cNat := "26001004"
ElseIf "CSLL" $ cImposto   
   cNat := "26001005"
Endif   

If (SE2->E2_TIPO <> "TX ")

   dbSelectArea("SE2")
   dbClearFilter()
   dbSetORder(1)
   dbSeek(xFilial("SE2") + cChave, .T. )
   If ( !Eof() )                 
      While ( !Eof() .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM) = xFilial("SE2") + cChave )
            If ( Alltrim(SE2->E2_NATUREZ) == cNat )
               If (SE2->E2_TIPO = "TX " .And. SE2->E2_TITPAI == cTitPai)
                  nValor := SE2->E2_VALOR
               //   cHistorico := cImposto + " " + Alltrim(SE2->E2_TIPO) + " " + SE2->E2_PREFIXO + "-" + Alltrim(SE2->E2_NUM) + " " + Alltrim(SE2->E2_PARCELA) + " " + Alltrim( SA2->A2_NREDUZ ) + " BORDERO " + Alltrim(SE2->E2_NUMBOR)
               		cHistorico := SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+"\"+E2_FORNECE+"\"+E2_LOJA)+"\" + cImposto + " "  +AllTrim(SA2->A2_NOME) + "\"+DTOC(SE2->E2_EMISSAO)                                                            
               Endif   
            Endif      
            dbSkip()
      Enddo
   Endif

Endif

dbSelectArea( "SE2" )
// Restaura o filtro
Set Filter To &cFiltro.

RestArea(aArea)
RestArea(aAreaSE2)

Return({nValor, cHistorico}) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LP532     ºAutor  ³Microsiga           º Data ³  12/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se eh um titulo do PCC, se for, nao contabiliza.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß         
*/

User Function LP510()
Local lRet     := .T.

cNat := Alltrim(SE2->E2_NATUREZ)
If (cNat == "4001001") .Or. (cNat == "4001002") .Or. (cNat == "4001003") .Or. (cNat == "4001004") .Or. (cNat == "4001005") .Or. (cNat == "4002001") .Or. (cNat == "4002001") .Or. (cNat == "4002003")
   lRet := .F.
Endif

Return(lRet)


User Function LP510H()
Local aAreaSE2 := SE2->(GetArea())
Local aHist := {}
Local cHist := ""
Local nHist := 0

AAdd(aHist, "VLR REF. " + IIF(SE2->E2_MULTNAT $ " 2", SE2->(E2_PREFIXO + "-" + E2_NUM + " " + Alltrim(E2_PARCELA)), SEV->(EV_TIPO+ "-"+ EV_PREFIXO + "-" +ALLTRIM(EV_NUM)+" " + AlltRIM(EV_PARCELA)))+ " "+AlltRIM( SA2->A2_NOME ) + " - " )
AAdd(aHist, "EMISSAO " +  IIF(SE2->E2_MULTNAT $ " 2", DtoC(SE2->E2_EMISSAO), DtoC(Posicione ( "SE2" , 1 , xFilial("SE2") +SEV->(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIFOR+EV_LOJA), "E2_EMISSAO"))) + " - " )                                                                                             
//AAdd(aHist, Formula("008"))

For nHist := 1 To Len(aHist)
    cHist += aHist[nHist]
Next nH                                                                                                                                                                                                

RestArea(aAreaSE2)

Return (cHist)

//
// Fim do Arquivo
//