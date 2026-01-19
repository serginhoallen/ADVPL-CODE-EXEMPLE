#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Bacszm   ³ Autor ³  Ricardinho           ³ Data ³ Out/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta meta atingida                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_AJUM()
                                                         
// saidas
msginfo("inicio das notas de saida")

dbselectarea("SD2")
dbsetorder(5)
dbseek(xFilial("SD2")) 
do while ! eof () 
   
   if sd2 -> d2_tipo <> "N"
      dbselectarea("SD2")
      dbskip()
      loop
   endif
   
   _cCalLit := fBuscaCpo("SF4",1,xFilial("SF4") + sd2 -> d2_tes , "F4_CALCLIT" )
   
   if _cCalLit <> "S"
      dbselectarea("SD2")
      dbskip()
      loop
   endif   
   
   if sd2 -> d2_grupo < "0001" .or. sd2 -> d2_grupo > "0007"
      dbselectarea("SD2")
      dbskip()
      loop
   endif   
  
   _cMesAno := "012008" //substr(dtos(sd2->d2_emissao) , 5 , 2 ) + substr(dtos(sd2->d2_emissao), 1, 4 )
   _cVended := "010   " //posicione("SF2",1,xFilial("SF2") + SD2->D2_DOC + SD2->D2_SERIE, "F2_VEND1")
   _cGrupo  := sd2 -> d2_grupo
   _nQtAtin := sd2 -> d2_qtsegum //Troca_Segunda_Unidade
  
   //Troca_Segunda_Unidade
   dbselectarea("SB1")
   dbsetorder(1)
   if dbseek(xFilial("SB1") + sd2 -> d2_cod )
      _nQtAtin := round(sd2 -> d2_quant * sb1 -> b1_dconv,3)
   endif   

   dbselectarea("SZN")
   dbsetorder(1)
   if dbseek(xFilial("SZN") + _cMesAno + _cVended + _cGrupo )
   
      reclock("SZN", .F. )
      
      zn_total := zn_total + _nQtAtin          
      
      msunlock()
          
   endif

   dbselectarea("SD2")
   dbskip()

enddo

msginfo("inicio das notas de entrada")

// devolucoes

dbselectarea("SD1")
dbsetorder(6)
dbseek(xFilial("SD1")) 
do while ! eof () 
     
   if sd1 -> d1_tipo <> "D"
      dbskip()
      loop
   endif
   
   if sd1 -> d1_grupo < "0001" .or. sd1 -> d1_grupo > "0007"
      dbselectarea("SD1")
      dbskip()
      loop
   endif   
   
   _cCalLit := fBuscaCpo("SF4",1,xFilial("SF4") + sd1 -> d1_tes , "F4_CALCLIT" )
   
   if _cCalLit <> "S"
      dbselectarea("SD1")
      dbskip()
      loop
   endif   
   
   _cMesAno := "012008" //substr(dtos(sd1->d1_emissao) , 5 , 2 ) + substr(dtos(sd1->d1_emissao), 1, 4 )
   _cVended := "010   " //posicione("SF2",1,xFilial("SF2") + SD1->D1_NFORI + SD1->D1_SERIORI, "F2_VEND1")
   _cGrupo  := sd1 -> d1_grupo
   _nQtAtin := sd1 -> d1_qtsegum

   //Troca_Segunda_Unidade
   dbselectarea("SB1")
   dbsetorder(1)
   if dbseek(xFilial("SB1") + sd1 -> d1_cod )
      _nQtAtin := round(sd2 -> d1_quant * sb1 -> b1_dconv,3)
   endif   

  
   dbselectarea("SZN")
   dbsetorder(1)
   if dbseek(xFilial("SZN") + _cMesAno + _cVended + _cGrupo )
   
      reclock("SZN", .F. )
      
      zn_total := zn_total - _nQtAtin          
      
      msunlock()
          
   endif

   dbselectarea("SD1")
   dbskip()

enddo

Alert("Metas Atualizadas")

return
