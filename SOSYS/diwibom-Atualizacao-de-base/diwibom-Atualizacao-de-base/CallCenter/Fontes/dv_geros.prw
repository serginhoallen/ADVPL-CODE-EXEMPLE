#INCLUDE "TOPCONN.CH"
#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function DV_GEROS()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_GEROS ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera ordem de servico baseado nos parametros               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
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

@ 100,000 TO 350,540 DIALOG oDlg TITLE "Gerar Ordem de Servico"
@ 010,005 TO 060,265
@ 035,035 SAY "Esta Rotina permite gerar ordem de servico cfe parametros."
@ 070,105 BUTTON "_Gerar Ordem Servico."              SIZE 70,20 ACTION U_DV_GAUTO()
@ 100,105 BUTTON "_Abandonar"                         SIZE 70,20 ACTION U_DV_SAIDA()
ACTIVATE DIALOG oDlg Centered
Return                                 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DV_GAUTO ³ Autor ³  Eleandro Casagrande  ³ Data ³  Jun/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera ordem de servico automaticamente                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DV_GAUTO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_GAUTO()

//ÚÄÅ KFT037 ÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro     ³
//³ mv_par01              Da Conservadora   ³
//³ mv_par02              Ate Conservadora  ³
//³ mv_par03              Do Cliente        ³
//³ mv_par04              Ate Cliente       ³
//³ mv_par05              Fabricante        ³
//³ mv_par06              Posicao Freguesia ³
//³ mv_par07              Do Setor          ³
//³ mv_par08              Ate o Setor       ³
//³ mv_par09              Do Vendedor       ³
//³ mv_par10              Ate o Vendedor    ³
//³ mv_par11              Conservadoras     ³
//³ mv_par12              Clientes X Conserv³
//³ mv_par13              Do Municipio      ³
//³ mv_par14              Ate o Municipio   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cPerg   :="KFT037"
VldPerg()
If Pergunte(cPerg,.T.)                // Se Confirmar Parametros

   If !MsgBox("Gera ordem de servico ?","Aviso","YESNO")
      Return(.F.)
   EndIf

   dbselectarea("SA1")
   dbsetorder(1)

   dbselectarea("SZ8")
   dbsetorder(2)
   ProcRegua(RecCount())
   dbgotop()
   _ct:=0

   do while ! eof()

		IncProc('Gerando ordens de servico...')

      dbselectarea("SA1")
      dbsetorder(1)
      dbseek(xFilial("SA1")+SZ8->Z8_CLIENTE+SZ8->Z8_LOJA)

      dbselectarea("SZ8") 

      if SZ8->Z8_CODIGO >= mv_par01 .and. SZ8->Z8_CODIGO <= mv_par02 
         dbselectarea("SZ8") 
         dbskip()
         loop
      endif

      if SZ8->Z8_CLIENTE >= mv_par03 .and. SZ8->Z8_CLIENTE <= mv_par04 
         dbselectarea("SZ8") 
         dbskip()
         loop
      endif

      if mv_par05 == 1
	      _cm := "M"   // Metalfrio
      elseif mv_par05 == 2
         _cm := "P"   // Prosdocimo
      else
   	   _cm := "T"   // Todos
      endif

      if mv_par05 <> 3
         if subs(SZ8->Z8_FABRICA,1,1) <> _cm 
            dbselectarea("SZ8") 
            dbskip()
            loop
         endif   
      endif   

      if mv_par06 == 1
   	   _dm := "S"   // Sim
      elseif mv_par05 == 2
         _dm := "N"   // Nao
      else
	      _dm := "T"   // Todos
      endif
   
      if mv_par06 <> 3
         if SA1->A1_POSFREG <>  _dm
            dbselectarea("SZ8") 
            dbskip()
            loop
         endif   
      endif   
                  
      // parametro 07 e 08 fora
   
      if mv_par09 >= SA1->A1_VEND .AND. mv_par10 <= SA1->A1_VEND
         dbselectarea("SZ8") 
         dbskip()
         loop
      endif  

      if (mv_par11 == 1 .and. SZ8->Z8_STATUS == "I") .or. ;
         (mv_par11 == 2 .and. SZ8->Z8_STATUS == "A")
         dbselectarea("SZ8") 
         dbskip()
         loop
      endif

      // parametro 12 (nao importa)

      if SA1->A1_MUN < mv_par13 .OR. SA1->A1_MUN > mv_par14
         dbselectarea("SZ8")
         dbskip()
         loop
      endif      
  
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      //³ cria novos registros ORDEM SERVICO CONSERVADORAS ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   dbselectarea("SZ9")
	   dbgobottom()
	   _cPrxcodi := strzero(val(SZ9->Z9_CODIGO)+1,6)

      dbselectarea("SZ9")
      RecLock("SZ9",.T.)
      Z9_CODIGO  := _cPrxcodi
      Z9_AFIXO   := SZ8->Z8_ATFIXO
      Z9_DESCRI  := SZ8->Z8_MODELO
      Z9_CLIENTE := SZ8->Z8_CLIENTE
      Z9_NOMECLI := SZ8->Z8_NOME
      Z9_LOJA    := SZ8->Z8_LOJA
      Z9_DATA    := ddatabase  
      Z9_OBSERVA := " ** Gerado automaticamente pelo sistema ** "
      Msunlock()

      _ct:=_ct+1
      // 

      dbselectarea("SZ8")
      dbskip()
      
   enddo

   msginfo("Total de registros --> "+strzero(_ct,5), "Aviso" )
 
endif

return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DV_SAIDA ³ Autor ³  Eleandro Casagrande  ³ Data ³  Mar/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Saida                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DV_SAIDA                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_SAIDA()

Close(oDlg)

Return 




***********************
static Function VldPerg
***********************

cAlias := Alias()
aRegs  := {}

AADD(aRegs,{cPerg,"01","Da conservadora    ?","Da conservadora    ?","Da conservadora    ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ8",""})
AADD(aRegs,{cPerg,"02","Ate conservadora   ?","Ate conservadora   ?","Ate conservadora   ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SZ8",""})
AADD(aRegs,{cPerg,"03","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Ate cliente        ?","Ate cliente        ?","Ate cliente        ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"05","Fabricante         ?","Fabricante         ?","Fabricante         ?","mv_ch5","N",01,0,0,"C","","mv_par05","Metalfrio","","","","","Prosdocimo","","","","","Todas","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Posicao freguesia  ?","Posicao freguesia  ?","Posicao freguesia  ?","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Do setor           ?","Do setor           ?","Do setor           ?","mv_ch7","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ate o setor        ?","Ate o setor        ?","Ate o setor        ?","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"10","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"11","Conservadoras      ?","Conservadoras      ?","Conservadoras      ?","mv_chb","N",01,0,0,"C","","mv_par11","Ativas","","","","","Inativas","","","","","Todas","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","Clientes X Conserv ?","Clientes X Conserv ?","Clientes X Conserv ?","mv_chc","N",01,0,0,"C","","mv_par12","Possui","","","","","Nao Possui","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13","Do Municipio       ?","Do Municipio       ?","Do Municipio       ?","mv_chd","C",15,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SZE",""})
AADD(aRegs,{cPerg,"14","Ate o Municipio    ?","Ate o Municipio    ?","Ate o Municipio    ?","mv_che","C",15,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SZE",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
    	 If j<=Len(aRegs[i])
	        FieldPut(j,aRegs[i,j])
	     Endif
      Next
      MsUnlock()
   Endif
Next
DbSelectArea(cAlias)

Return