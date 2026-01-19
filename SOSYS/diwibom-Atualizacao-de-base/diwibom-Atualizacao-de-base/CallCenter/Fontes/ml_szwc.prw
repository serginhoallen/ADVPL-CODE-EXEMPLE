#include "rwmake.ch"  

User Function ML_SZWC() 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZWC ³ Autor ³ Eleandro Casagrande   ³ Data ³Jul/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta meta do coordenador por grupo                     ³±±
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
cPerg    := Padr("MLSZWC",Len(SX1->X1_GRUPO))
Processa( { ||ValidPerg() } )
Pergunte(cPerg,.T.)

// chama o processamento do arquivo temporario
ProcesTMP()

Return       


           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa arquivo temporario                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ProcesTMP()

cInd := ""
aCampos := {}

aAdd (aCampos, { "COORDE"   ,"C", 03, 0 })
aAdd (aCampos, { "VENDED"   ,"C", 03, 0 })
aAdd (aCampos, { "GRUPO_"   ,"C", 04, 0 })
aAdd (aCampos, { "METLTS"   ,"N", 14, 3 })

cInd    := "COORDE+VENDED+GRUPO_"
cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,cInd,,,"Selecionando Registros...")
dbgotop()
   

dbselectarea("SZW")    
ProcRegua(LastRec())

dbselectarea("SZW")    
dbsetorder(1)
dbseek(xFilial("SZW") + mv_par01)

do while ! eof () .and. xFilial("SZW") + mv_par01 == ZW_FILIAL + ZW_COORD

   incproc("Processando registros..."+strzero(recno(),5) )
   
   if SZW->ZW_COORD < mv_par01 .or. SZW->ZW_COORD > mv_par02
      dbselectarea("SZW")
      dbskip()
      loop
   endif

   if SZW->ZW_VEND < mv_par03 .or. SZW->ZW_VEND > mv_par04
      dbselectarea("SZW")
      dbskip()
      loop
   endif    
 
   if SZW->ZW_GRUPO < mv_par05 .or. SZW->ZW_GRUPO > mv_par06
      dbselectarea("SZW")
      dbskip()
      loop
   endif    

   if SZW->ZW_ANOMES <> mv_par07
      dbselectarea("SZW")
      dbskip()
      loop
   endif
      
   dbselectarea("TMP")
   if dbseek(SZW->ZW_COORD + SZW->ZW_VEND + SZW->ZW_GRUPO)
      reclock("TMP", .f. )
   else
      reclock("TMP", .t. )
   endif         
   TMP->COORDE  := SZW->ZW_COORD
   TMP->VENDED  := SZW->ZW_VEND
   TMP->GRUPO_  := SZW->ZW_GRUPO
   TMP->METLTS  := TMP->METLTS + SZW->ZW_META
   msunlock()
                         
   dbselectarea("SZW")
   dbskip()
   
enddo



// montando a tela da consulta dos dados 

dbselectarea("TMP")
dbgotop()
aCmp := {}

aAdd(aCmp, { "COORDE"   , "Coordenador "    , "@!"             , "04" , "00" })
aAdd(aCmp, { "VENDED"   , "Vendedor"        , "@!"             , "06" , "00" })
aAdd(aCmp, { "GRUPO_"   , "Grupo"           , "@!"             , "40" , "00" })
aAdd(aCmp, { "METLTS"   , "Meta em litros"  , "@E 999,999.999" , "10" , "03" })
                                  
@ 080,001 TO 570,770 DIALOG oDlg TITLE "Consulta metas"
@ 010,005 to 190,380 browse "TMP" Fields aCmp

@ 190,258 BUTTON "Totais"        SIZE 30,20 ACTION totais()
@ 190,288 BUTTON "Sair"          SIZE 30,20 ACTION close(oDlg)
ACTIVATE DIALOG oDlg CENTERED

// fechamento e exclusao dos arquivos temporarios
retindex("SZW")
dbselectarea("TMP")
dbclosearea()
ferase(cArq)


RETURN





//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Coordenador  de     ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Coordenador ate     ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Vendedor  de        ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"04","Vendedor ate        ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"05","Grupo  de           ?","","","mv_ch5","C",04,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"06","Grupo ate           ?","","","mv_ch6","C",04,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"07","Ano/Mes p/consulta  ?","","","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
                    
DbSelectArea("SX1")                                             
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
         If j<=Len(aRegs[i])
            FieldPut(j,aRegs[i,j])
         EndIf
      Next
      MsUnlock()
   EndIf
Next

RETURN


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais da consulta                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function totais()

cInd1    := ""
aCampos1 := {}

aAdd (aCampos1, { "COORDE"   ,"C", 03, 0 })
aAdd (aCampos1, { "GRUPO_"   ,"C", 04, 0 })
aAdd (aCampos1, { "METLTS"   ,"N", 14, 3 })

cInd1    := "COORDE+GRUPO_"
cArq1    := CriaTrab(aCampos1,.T.)
cArqInd1 := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq1, "TOT", .F., .F.)
IndRegua("TOT",cArqInd1,cInd1,,,"Selecionando Registros...")
dbgotop()

                                                   
dbselectarea("TMP")
dbgotop()
do while ! eof ()

   dbselectarea("TOT")
   if dbseek(tmp->COORDE + tmp->GRUPO_)
      reclock("TOT", .f. )
   else
      reclock("TOT", .t. )
   endif         
   TOT->COORDE  := TMP->COORDE
   TOT->GRUPO_  := TMP->GRUPO_
   TOT->METLTS  := TOT->METLTS + TMP->METLTS
   msunlock()

   dbselectarea("TMP")
   dbskip()

enddo

dbselectarea("TOT")
dbgotop()
do while ! eof ()

   @ 200, 300 TO 400, 620 DIALOG oDlg2 TITLE "Totais"
   @ 010, 005 SAY "COORDE"
   @ 020, 005 SAY "GRUPO"
   @ 040, 005 SAY "LITROS"
   @ 010, 065 GET COORDE   PICTURE "@!"             SIZE 50,30  When .F.
   @ 020, 065 GET GRUPO_   PICTURE "@!"             SIZE 50,30  When .F.
   @ 040, 065 GET METLTS   PICTURE "9,999,999.999"  SIZE 50,30  When .F.
   @ 083, 125 BMPBUTTON TYPE 1 ACTION Close(oDlg2)
   ACTIVATE DIALOG oDlg2 CENTERED
       
   dbskip()

enddo

dbselectarea("TOT")
dbclosearea()

RETURN
