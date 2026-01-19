#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO2     º Autor ³ AP6 IDE            º Data ³  18/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function AJUA1()

//Declaracao de Variaveis

Private cString := ""

dbSelectArea("SA1")
dbSetOrder(1)
DbSeek(xFilial("SA1"))
Do While !Eof()
   
   //ESTES CODIGOS SERAO ANALISADOS
   If SA1->A1_COD $ "000145/000386/000624/000625/000732/000885/000912/001002/001070/001329/001330/001335/001363/001375/001396/001450/001451/001452/001476/001598/001599/001600/001601/001625/001638/001687/001737/001738/001756/001814/001816/001956/001978/002445/003362/005066/009252/009253/009255/009256/009257/009258/009259/009260/009261/009262/009263/009264/009275"
      DbSelectArea("SA1")
      DbSkip()
      Loop
   EndIf
   
   RecLock("SA1",.F.)
   
   //INFORMACOES DE COBRANCA
   If Empty(SA1->A1_ENDCOB)
      SA1->A1_ENDCOB := SA1->A1_END
   EndIf
   
   If Empty(SA1->A1_BAIRROC)
      SA1->A1_BAIRROC := SA1->A1_BAIRRO
   EndIf
   
   If Empty(SA1->A1_MUNC)
      SA1->A1_MUNC := SA1->A1_MUN
   EndIf
   
   If Empty(SA1->A1_CEPC)
      SA1->A1_CEPC := SA1->A1_CEP
   EndIf
   
   If Empty(SA1->A1_ESTC)
      SA1->A1_ESTC := SA1->A1_EST
   EndIf
   
   //INFORMACOES DE ENTREGA
   If Empty(SA1->A1_ENDENT)
      SA1->A1_ENDENT := SA1->A1_END
   EndIf
   
   If Empty(SA1->A1_BAIRROE)
      SA1->A1_BAIRROE := SA1->A1_BAIRRO
   EndIf
   
   If Empty(SA1->A1_CEPE)
      SA1->A1_CEPE := SA1->A1_CEP
   EndIf
   
   If Empty(SA1->A1_MUNE)
      SA1->A1_MUNE := SA1->A1_MUN
   EndIf
   
   If Empty(SA1->A1_ESTE)
      SA1->A1_ESTE := SA1->A1_EST
   EndIf
   
   //INFORMACOES DE RECEBIMENTO
   If Empty(SA1->A1_ENDREC)
      SA1->A1_ENDREC := SA1->A1_END
   EndIf
   
   MsUnlock("SA1")
   
   DbSelectArea("SA1")
   DbSkip()
   
EndDo
   
Return
