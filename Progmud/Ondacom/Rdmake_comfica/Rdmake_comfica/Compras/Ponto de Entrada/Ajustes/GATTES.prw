#include "protheus.ch"

/*/{Protheus.doc} GATTES
Gatilho para replicar TES no doc de entrada
@type function
@version 1.0
@author Elias
@since 11/25/2024
/*/
User Function GATTES()

Local nPosTes   := aScan(aHeader,{|x| AllTrim(x[2])=="D1_TES"})
Local cTes      := aCols[n][nPosTES]
Local nX        := 0

If (type("L103AUTO")) == 'U'
    l103Auto := .F.
elseif (type("l140auto")) == "U"
    l140auto := .F.
endif
//If  (type("_lTesRes")) == "U"
//    _lTesRes := .F.
//endif
 

If !l103Auto .and. !l140auto //.and. !_lTesRes
   // If n == 1
        If MsgYesNo("Deseja replicar a TES para os demais itens?", "Totvs")
            For nX := 1 To Len(aCols)
                n := nX
                aCols[nX][nPosTES] := cTes
                MaFisRef("IT_TES","MT100",cTes)
                if ExistTrigger("D1_TES")
                    Posicione("SX3",2,"D1_TES","")
                    RunTrigger(2,Len(aCols))
                endif	
            Next nX
           // n := 1
        Endif
        //_lTesRes := .T.
   // Endif
Endif

Return cTEs
