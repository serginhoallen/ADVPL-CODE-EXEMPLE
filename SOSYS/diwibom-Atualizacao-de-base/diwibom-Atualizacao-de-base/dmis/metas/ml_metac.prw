#include "rwmake.ch"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_METAC ³ Autor ³ Eleandro Casagrande   ³ Data ³Ago/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta estimativa de venda do grupo x meta por produto   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_METAC()

cPerg    := Padr("MLMETC",Len(SX1->X1_GRUPO))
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

aAdd (aCampos, { "GRUPO"    ,"C", 04, 0 })
aAdd (aCampos, { "CODPRO"   ,"C", 06, 0 })
aAdd (aCampos, { "DESPRO"   ,"C", 30, 0 })
aAdd (aCampos, { "METCXS"   ,"N", 14, 3 })
aAdd (aCampos, { "METLTS"   ,"N", 14, 3 })
aAdd (aCampos, { "METTON"   ,"N", 14, 3 })
aAdd (aCampos, { "METDIN"   ,"N", 14, 3 })
aAdd (aCampos, { "ATIVO"    ,"C", 01, 0 })
aAdd (aCampos, { "EDMIS"    ,"C", 01, 0 })

cInd    := "GRUPO+CODPRO"
cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,cInd,,,"Selecionando Registros...")
dbgotop()
   

aCampos1 := {}

aAdd (aCampos1, { "GRUPO"    ,"C", 04, 0 })
aAdd (aCampos1, { "TOTCXS"   ,"N", 14, 3 })
aAdd (aCampos1, { "TOTLTS"   ,"N", 14, 3 })
aAdd (aCampos1, { "TOTTON"   ,"N", 14, 3 })
aAdd (aCampos1, { "TOTDIN"   ,"N", 14, 3 })

cInd1    := "GRUPO"
cArq1    := CriaTrab(aCampos1,.T.)
cArqInd1 := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq1, "TMP1", .F., .F.)
IndRegua("TMP1",cArqInd1,cInd1,,,"Selecionando Registros...")
dbgotop()



// gerando o arquivo de trabalho 


dbselectarea("SZM")    
ProcRegua(LastRec())

dbselectarea("SZM")    
dbsetorder(2)
dbseek(xFilial("SZM") + mv_par05)

do while ! eof () .and. xFilial("SZM") + mv_par05 == ZM_FILIAL + ZM_ANOMES

   incproc("Processando registros..."+strzero(recno(),5) )
   
   if SZM->ZM_VEND < mv_par01 .or. SZM->ZM_VEND > mv_par02
      dbselectarea("SZM")
      dbskip()
      loop
   endif
   
   _cProduto := SZM -> ZM_COD
   _cGrupo   := ""
   dbselectarea("SB1")
   dbsetorder(1)
   if dbseek(xFilial("SB1") + _cProduto )
      if SB1->B1_GRUPO < mv_par03 .or. SB1->B1_GRUPO > mv_par04
         dbselectarea("SZM")
         dbskip()
         loop
      endif  
      _cGrupo := SB1->B1_GRUPO
   endif      

   if szm -> zm_anomes <> mv_par05 
      dbselectarea("SZM")
      dbskip()
      loop
   endif
      
   dbselectarea("TMP")
   if dbseek(_cGrupo + _cProduto)
      reclock("TMP", .f. )
   else
      reclock("TMP", .t. )
   endif         
   TMP->GRUPO  := SB1->B1_GRUPO
   TMP->CODPRO := _cProduto
   TMP->DESPRO := SB1->B1_DESC
   TMP->METCXS := TMP->METCXS + SZM->ZM_ESTCXS
   TMP->METLTS := TMP->METLTS + SZM->ZM_ESTLTS
   TMP->METTON := TMP->METTON + SZM->ZM_ESTTON
   TMP->METDIN := TMP->METDIN + SZM->ZM_ESTDIN 
   TMP->ATIVO  := SB1->B1_ATIVO
   TMP->EDMIS  := SB1->B1_ENVDMIS
   msunlock()

   // acumula os totais por grupo
   dbselectarea("TMP1")
   if dbseek(_cGrupo)
      reclock("TMP1", .f. )
   else
      reclock("TMP1", .t. )
   endif  
   TMP1->GRUPO  := SB1->B1_GRUPO
   if sb1 -> b1_envdmis == "S"
      TMP1->TOTCXS := TMP1->TOTCXS + SZM->ZM_ESTCXS
      TMP1->TOTLTS := TMP1->TOTLTS + SZM->ZM_ESTLTS
      TMP1->TOTTON := TMP1->TOTTON + SZM->ZM_ESTTON
      TMP1->TOTDIN := TMP1->TOTDIN + SZM->ZM_ESTDIN
   endif   
   msunlock()       
         
   dbselectarea("SZM")
   dbskip()
   
enddo



// montando a tela da consulta dos dados 

dbselectarea("TMP")
dbgotop()
aCmp := {}

aAdd(aCmp, { "GRUPO"  , "Grupo"         , "@!"             , "04" , "00" })
aAdd(aCmp, { "CODPRO" , "Produto"       , "@!"             , "06" , "00" })
aAdd(aCmp, { "DESPRO" , "Descricao"     , "@!"             , "40" , "00" })
aAdd(aCmp, { "METCXS" , "Caixas"        , "@E 999,999.999" , "10" , "03" })
aAdd(aCmp, { "METLTS" , "Litros"        , "@E 999,999.999" , "10" , "03" })
aAdd(aCmp, { "METTON" , "Tonelada"      , "@E 999,999.999" , "10" , "03" })
aAdd(aCmp, { "METDIN" , "Dinheiro"      , "@E 999,999.999" , "10" , "03" })
aAdd(aCmp, { "ATIVO"  , "Ativo"         , "@!"             , "01" , "00" })
aAdd(aCmp, { "EDMIS"  , "EnvDmis"       , "@!"             , "01" , "00" })

                                  
@ 080,001 TO 570,770 DIALOG oDlg TITLE "Estimativas de Venda"
@ 010,005 to 210,380 browse "TMP" Fields aCmp

@ 220,258 BUTTON "Totais"        SIZE 30,20 ACTION totais()
@ 220,288 BUTTON "Sair"          SIZE 30,20 ACTION close(oDlg)
ACTIVATE DIALOG oDlg CENTERED

// fechamento e exclusao dos arquivos temporarios
retindex("SZM")
dbselectarea("TMP")
dbclosearea()
ferase(cArq)

dbselectarea("TMP1")
dbclosearea()
ferase(cArq1)

RETURN




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais da consulta                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function totais()
                                                   
_tot1 := 0
_tot2 := 0
_tot3 := 0
_tot4 := 0

dbselectarea("TMP1")
dbgotop()
do while ! eof ()

   @ 200, 300 TO 400, 620 DIALOG oDlg2 TITLE "Totais da consulta considerando DMIS = Sim"
   @ 010, 005 SAY "GRUPO"
   @ 025, 005 SAY "CAIXAS"
   @ 040, 005 SAY "LITROS"
   @ 055, 005 SAY "TONELADA"            
   @ 070, 005 SAY "DINHEIRO"
   @ 010, 065 GET GRUPO   PICTURE "@!"             SIZE 50,30  When .F.
   @ 025, 065 GET TOTCXS  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
   @ 040, 065 GET TOTLTS  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
   @ 055, 065 GET TOTTON  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
   @ 070, 065 GET TOTDIN  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
   @ 083, 125 BMPBUTTON TYPE 1 ACTION Close(oDlg2)
   ACTIVATE DIALOG oDlg2 CENTERED
 
   _tot1 := _tot1 + TOTCXS
   _tot2 := _tot2 + TOTLTS
   _tot3 := _tot3 + TOTTON
   _tot4 := _tot4 + TOTDIN
       
   dbskip()

enddo

@ 200, 300 TO 400, 620 DIALOG oDlg2 TITLE "Total geral"
@ 025, 005 SAY "CAIXAS"
@ 040, 005 SAY "LITROS"
@ 055, 005 SAY "TONELADA"            
@ 070, 005 SAY "DINHEIRO"
@ 025, 065 GET _tot1  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
@ 040, 065 GET _tot2  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
@ 055, 065 GET _tot3  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
@ 070, 065 GET _tot4  PICTURE "9,999,999.999"  SIZE 50,30  When .F.
@ 083, 125 BMPBUTTON TYPE 1 ACTION Close(oDlg2)
ACTIVATE DIALOG oDlg2 CENTERED


RETURN




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Vendedor  de        ?","Vendedor  de        ?","Vendedor  de        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Vendedor ate        ?","Vendedor ate        ?","Vendedor ate        ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Grupo  de           ?","Grupo  de           ?","Grupo  de           ?","mv_ch3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"04","Grupo ate           ?","Grupo ate           ?","Grupo ate           ?","mv_ch4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"05","Ano/Mes p/consulta  ?","Ano/Mes p/consulta  ?","Ano/Mes p/consulta  ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
                    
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