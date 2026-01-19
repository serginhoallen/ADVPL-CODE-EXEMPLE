#include "rwmake.ch"

User Function CONVSZN()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CONVZN1  ³ Autor ³ Evandro Mugnol        ³ Data ³ 06.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte tabela SK1 para a SZN                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

If !File("\dadosmp8\sk1010.dbf")
   MsgInfo("Diretorio / Arquivo nao localizado"+CHR(13)+"Abandonando ...")
   Return(.F.)
Else
   HIni := TIME()
	
   DbSelectArea("SZN")
   DbSetOrder(1)
	
   use \dadosmp8\sk1010 new exclusive alias MET
   Index on MET->K1_MESANO to METAS.NTX

   DbSelectArea("MET")
   DbSetOrder(1)
EndIf

If MsgBox ("Atualiza Metas dos Vendedores ?","A T E N C A O","YESNO")
   Processa( { ||_AtuMet() } )
   HFim := TIME()
   PROCTIME := ElapTime(HIni,HFim)
   MsgStop(PROCTIME)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao _AtuMet                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _AtuMet()

DbSelectArea("MET")
DbSetOrder(1)
DbGoTop()
While !Eof()                    
   _cMesAno  := MET->K1_MESANO
   _cVende   := MET->K1_VENDE
   _cNomVend := MET->K1_NOMVEND
   _cGrupo   := MET->K1_GRUPO
   _nTotal   := MET->K1_TOTAL

   DbSelectArea("SZN")
   RecLock("SZN",.T.)
   Replace ZN_FILIAL  WITH xFilial("SZN") ,;
           ZN_MESANO  WITH _cMesAno       ,;
           ZN_VENDE   WITH _cVende        ,;
           ZN_NOMVEND WITH _cNomVend      ,;
           ZN_GRUPO   WITH _cGrupo        ,;
           ZN_TOTAL   WITH _nTotal
   MsUnlock()
   DbSelectArea("MET")
   DbSkip()
EndDo

DbSelectArea("MET")
DbCloseArea()
fErase("METAS.NTX")

Return(.T.)
