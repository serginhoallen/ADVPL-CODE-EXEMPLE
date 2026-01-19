#include "protheus.ch"
#include "rwmake.ch"

 User Function LFD3COD
 // ponto de entrada valida usar na validação de usuario do campo D3_COD 
 Local lRet := .T.
 //Local PosCodOri :=   Local nPosTes := aScan( aHeader, {|o| AllTrim(o[1]) == "Produto origem" } )
 Local PosCodOri := 1
 Local PosCodDes := 6
if FUNNAME()="MATA261"   // VERIFICA SE E CHAMADO DA MATA261
   if READVAR()="M->D3_COD" .and. alltrim(aCols[n,6])<> ''   // VERIFICA SE O CAMPO E D3_COD
      if aCols[n,PosCodOri] <> aCols[n,PosCodDes]            // VERIFICA SE HA DIVERVENCIA NO ACOLS           
          Alert("Produto Origem X Produto Destino - Divergência ")
          Lret := .f.
      endif
   endif
endif 
REturn lRet
