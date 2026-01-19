#include "rwmake.ch"        

User Function AJUNEWCOD()     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AJUNEWCOD³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava novos codigos dos vendedores em determinadas tabelas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

dbselectarea("SA1")
dbgotop()
do while ! eof()
   do case
      case TRIM(SA1->A1_VEND) == "010"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "012"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "012"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "006"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "004"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "007"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "005"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "008"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "006"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "009"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "007"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "011"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "008"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "010"
           msunlock() 

      case TRIM(SA1->A1_VEND) == "009"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "004"
           msunlock() 
      
      case TRIM(SA1->A1_VEND) == "011"
           reclock("SA1",.F.)
           SA1->A1_NEWVEND := "005"
           msunlock() 

   endcase 

   dbselectarea("SA1") 
   dbskip()

enddo


if msgbox("Atualiza tabela de clientes ?","Aviso","YESNO")

   dbselectarea("SA1")
   dbgotop()
   do while ! eof()
   
      if !empty(SA1->A1_NEWVEND)
         reclock("SA1",.F.)
         SA1->A1_VEND := SA1->A1_NEWVEND
         msunlock() 
      endif

      dbselectarea("SA1") 
      dbskip()

   enddo

endif


//  titulos a receber

dbselectarea("SE1")
dbgotop()
do while ! eof()
   do case
      case TRIM(SE1->E1_VEND1) == "010"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "012"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "012"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "006"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "004"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "007"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "005"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "008"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "006"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "009"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "007"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "011"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "008"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "010"
           msunlock() 

      case TRIM(SE1->E1_VEND1) == "009"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "004"
           msunlock() 
      
      case TRIM(SE1->E1_VEND1) == "011"
           reclock("SE1",.F.)
           SE1->E1_NEWVEND := "005"
           msunlock() 

   endcase 

   dbselectarea("SE1") 
   dbskip()

enddo


if msgbox("Atualiza tabela de titulos a receber ?","Aviso","YESNO")

   dbselectarea("SE1")
   dbgotop()
   do while ! eof()
                                   `
      if !empty(SE1->E1_NEWVEND)
         reclock("SE1",.F.)
         SE1->E1_VEND1 := SE1->E1_NEWVEND
         msunlock() 
      endif

      dbselectarea("SE1") 
      dbskip()

   enddo

endif


// notas fiscais de saida


dbselectarea("SF2")
dbgotop()
do while ! eof()
   do case
      case TRIM(SF2->F2_VEND1) == "010"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "012"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "012"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "006"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "004"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "007"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "005"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "008"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "006"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "009"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "007"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "011"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "008"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "010"
           msunlock() 

      case TRIM(SF2->F2_VEND1) == "009"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "004"
           msunlock() 
      
      case TRIM(SF2->F2_VEND1) == "011"
           reclock("SF2",.F.)
           SF2->F2_NEWVEND := "005"
           msunlock() 

   endcase 

   dbselectarea("SF2") 
   dbskip()

enddo


if msgbox("Atualiza tabela de notas fiscais de saida ?","Aviso","YESNO")

   dbselectarea("SF2")
   dbgotop()
   do while ! eof()
   
      if !empty(SF2->F2_NEWVEND)
         reclock("SF2",.F.)
         SF2->F2_VEND1 := SF2->F2_NEWVEND
         msunlock() 
      endif

      dbselectarea("SF2") 
      dbskip()

   enddo

endif


// Metas do vendedor

dbselectarea("SK1")
dbgotop()
do while ! eof()
   do case
      case TRIM(SK1->K1_VENDE) == "010"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "012"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "012"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "006"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "004"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "007"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "005"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "008"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "006"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "009"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "007"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "011"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "008"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "010"
           msunlock() 

      case TRIM(SK1->K1_VENDE) == "009"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "004"
           msunlock() 
      
      case TRIM(SK1->K1_VENDE) == "011"
           reclock("SK1",.F.)
           SK1->K1_NEWVEND := "005"
           msunlock() 

   endcase 

   dbselectarea("SK1") 
   dbskip()

enddo


if msgbox("Atualiza tabela de metas p/vendedor ?","Aviso","YESNO")

   dbselectarea("SK1")
   dbgotop()
   do while ! eof()
   
      if !empty(SK1->K1_NEWVEND)
         reclock("SK1",.F.)
         SK1->K1_VENDE := SK1->K1_NEWVEND
         msunlock() 
      endif

      dbselectarea("SK1") 
      dbskip()

   enddo

endif


// Roteirizacao


return