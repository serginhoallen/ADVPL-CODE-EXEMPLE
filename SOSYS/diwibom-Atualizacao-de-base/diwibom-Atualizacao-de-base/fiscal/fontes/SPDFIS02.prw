#include "rwmake.ch"
#include "Topconn.ch"
#include "protheus.ch"
  
User Function SPDFIS02()

// � A SEGUNDA UNIDADE MESMO NESSA ROTINA
 
Local aAliasIT  := ParamIXB[1]                                                  // Recebe o Alias principal
Local cTipoMov  := ParamIXB[2]                                                  // Recebe o tipo de movimento - E = ENTRADA / S = SAIDA, para registros gerados a partir de notas fiscais. Para registros não originados de notas esta posição terá conteúdo Nil.
Local cRegSped  := Iif  (Len(ParamIXB)  >  2,ParamIXB[3],"")                 // Recebe o  nome do registro, quando passado(1105, G140, H010, K200).
Local aRet      := Array(4)                                                     // Array para armazenar dados do retorno da função
Local cPrefix   := Iif (ValType(cTipoMov)=='C',Iif (cTipoMov$"E","D1","D2"),"") // Prefixo da tabela - D1_ / D2_
Local aAreaAnt  := GetArea()

If cRegSped  ==  "C170" //.AND. 
  
   _prod  := (aAliasIT)->FT_PRODUTO
   _quant := (aAliasIT)->FT_QUANT

   DbSelectArea("SB1")
   DbSetOrder(1)

   If  ("SB1")->(dbSeek(xFilial("SB1")+_prod))

        if SB1->B1_UM <> SB1->B1_SEGUM .AND. cTipoMov = 'E' .AND. !EMPTY(SB1->B1_SEGUM) .AND. SB1->B1_CONV > 0
            
            aRet[1]  :=  SB1->B1_SEGUM // ("SB1")->B1_SEGUM 
            If SB1->B1_TIPCONV = 'D' 
                aRet[2]  :=  _quant / SB1->B1_CONV //(aAliasIT)->&("QTD")
            ELSE
                aRet[2]  :=  _quant * SB1->B1_CONV //(aAliasIT)->&("QTD")
            ENDIF

            aRet[3]  :=  ("SB1")->B1_CONV           //Fator
            aRet[4]  :=  ("SB1")->B1_TIPCONV        //Tipo de Conversão     

        ELSE
            aRet[1]  :=  SB1->B1_UM // ("SB1")->B1_SEGUM 
            aRet[2]  :=  _quant
            aRet[3]  :=  ""//("SB1")->B1_CONV           //Fator
            aRet[4]  :=  ""//("SB1")->B1_TIPCONV        //Tipo de Conversão
        ENDIF

   Endif

   DbSelectArea("SFT")

EndIf

If cRegSped  ==  "0220" //.AND.            

    _prod := SB1->B1_COD

    IF SB1->B1_UM <> SB1->B1_SEGUM .AND. !EMPTY(SB1->B1_SEGUM)

        aRet      := Array(5) 

        DbSelectArea("SB5")
        DbSetOrder(1)

        If  ("SB5")->(dbSeek(xFilial("SB5")+_prod))  
            aRet[5]  :=  SB5->B5_2CODBAR
        ENDIF    
    ENDIF
Endif

RESTAREA(aAreaAnt)

return aRet
