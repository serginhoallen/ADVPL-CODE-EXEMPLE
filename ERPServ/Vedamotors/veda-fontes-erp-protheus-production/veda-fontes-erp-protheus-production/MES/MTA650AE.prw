#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA650AE  ºAutor  ³Fabricio Cargnin    º Data ³  11/23/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE após a exclusão da OP                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MTA650AE()
************************
   Local cOP:=PARAMIXB[1]////+PARAMIXB[2]+PARAMIXB[3]
   Local nRec

   /// Verificar se a OP gerou necessidade em outra filial

   Z08->(DBSetOrder(2))    /// Filial + Filial Origem + OP

   If Z08->(DBSeek(xFilial("Z08")+SC2->C2_FILIAL+cOP))  
      Reclock("Z08",.F.)
         Z08->(DBDelete())
      Z08->(MSUnlock())
   Endif

   /// Verificar se a OP foi gerada a partir de uma necessidade de outra filial

   Z08->(DBSetOrder(5))	/// Filial + Filial Destino + OP Destino

   If Z08->(DBSeek(xFilial("Z08")+xFilial("SC2")+cOP))  
	  While Z08->(DBSeek(xFilial("Z08")+SC2->C2_FILIAL+cOP))
         Reclock("Z08",.F.)
            Z08->Z08_STATUS := ""
            Z08->Z08_OPDEST := ""
         Z08->(MSUnlock())
      End
   Endif

   // limpar os campos para integração com Syneco
   SC2->(recLock("SC2"), .f.)
      SC2->C2_XSTAINT := ""
      SC2->C2_MSEXP   := ""
   SC2->(msUnlock())

Return
