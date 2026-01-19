#include "rwmake.ch"        

User Function AJUIND()     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AJUSZB   ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava indenizacoes formato antigo para formato novo        ³±±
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

dbselectarea("SZ1")     // INDENIZACOES ANTIGAS
dbsetorder(4)           //	filial+pedido
dbgotop()
do while ! eof()

   _cPedido:=Z1_PEDIDO
   
   dbselectarea("SZ5")    // SE HOUVER LIBERACOES INDENIZACOES ANTIGAS (JA FOI PAGA)
   dbsetorder(3)
   IF dbseek(xFilial("SZ5")+_cPedido)
  
      dbselectarea("SZB")
      dbgobottom()
      _cPrxcodi := strzero(val(SZB->ZB_CODIGO)+1,6)
       
      reclock("SZB",.t.)
      SZB->ZB_CODIGO  := _cPrxcodi
     	SZB->ZB_CLIENTE := SZ1->Z1_CLIENTE
      SZB->ZB_LOJA    := SZ1->Z1_LOJA
    	SZB->ZB_NOMCLI  := SZ1->Z1_NOMECLI
      SZB->ZB_DATA    := SZ1->Z1_DATA
    	SZB->ZB_LOTE    := ""
      SZB->ZB_OBSERV  := ""
     	SZB->ZB_AFIXO   := SZ1->Z1_CONSERV
      SZB->ZB_LISTA   := ""
      SZB->ZB_TIPO    := SZ1->Z1_TIPO
      SZB->ZB_MOTIND  := SZ1->Z1_MOTIND
      SZB->ZB_TOTAL   := SZ1->Z1_VALIND
      SZB->ZB_VLRLIBE := SZ1->Z1_VALIND
      SZB->ZB_COMNF   := ""
      SZB->ZB_NOTA    := ""
      SZB->ZB_SALDO   := SZ5->Z5_SALDO
      IF SZB->ZB_SALDO == 0
         //SZB->ZB_STATUS  := "2"   //  1-Nao lib.  2-Liberada
         SZB->ZB_SITUA   := "8"   //  8-Pagto Total
      ENDIF   
    	msunlock()


      dbselectarea("SZC")
      reclock("SZC",.t.)
      SZC->ZC_FILIAL  := xFilial("SZC")
      SZC->ZC_CODIGO  := _cPrxcodi
      SZC->ZC_CLIENTE := SZ1->Z1_CLIENTE
      SZC->ZC_LOJA    := SZ1->Z1_LOJA
      SZC->ZC_PRODUTO := SZ5->Z5_PRODUTO
      SZC->ZC_DESCRI  := SZ5->Z5_DESCPRD
      SZC->ZC_QUANT   := SZ5->Z5_QTDIND
      SZC->ZC_VLRUNI  := SZ5->Z5_VALIND
      SZC->ZC_TOTAL   := Round(ZC_QUANT * ZC_VLRUNI, 2)
     	msunlock()
   

      dbselectarea("SF2")
      dbsetorder(1)
      dbseek(xFilial("SF2")+SZ5->Z5_DOC) 
 
      dbselectarea("SZD")
      reclock("SZD",.t.)
      SZD->ZD_FILIAL  := xFilial("SZC")
      SZD->ZD_CODIGO  := _cPrxcodi
      SZD->ZD_CLIENTE := SZ5->Z5_CLIENTE
      SZD->ZD_LOJA    := SZ5->Z5_LOJA
      SZD->ZD_NOMCLI  := SZ1->Z1_NOMECLI
      SZD->ZD_DATA    := SZ5->Z5_DATA
      SZD->ZD_DTPGIND := SZ5->Z5_DATAIND
      SZD->ZD_VALOR   := SZ5->Z5_VALIND
      SZD->ZD_NUMNF   := SZ5->Z5_DOC
      SZD->ZD_EMINF   := SF2->F2_EMISSAO
      //SZD->ZD_PEDIDO  := SZ5->Z5_PEDIDO 
      SZD->ZD_SERNF   := SF2->F2_SERIE
  	   msunlock()
      

   ELSE
   

      dbselectarea("SZB")
      dbgobottom()
      _cPrxcodi := strzero(val(SZB->ZB_CODIGO)+1,6)
       
      reclock("SZB",.t.)
      SZB->ZB_CODIGO  := _cPrxcodi
     	SZB->ZB_CLIENTE := SZ1->Z1_CLIENTE
      SZB->ZB_LOJA    := SZ1->Z1_LOJA
    	SZB->ZB_NOMCLI  := SZ1->Z1_NOMECLI
      SZB->ZB_DATA    := SZ1->Z1_DATA
    	SZB->ZB_LOTE    := ""
      SZB->ZB_OBSERV  := ""
     	SZB->ZB_AFIXO   := SZ1->Z1_CONSERV
      SZB->ZB_LISTA   := ""
      SZB->ZB_TIPO    := SZ1->Z1_TIPO
      SZB->ZB_MOTIND  := SZ1->Z1_MOTIND
      SZB->ZB_TOTAL   := SZ1->Z1_VALIND
      SZB->ZB_VLRLIBE := SZ1->Z1_VALIND
      SZB->ZB_COMNF   := ""
      SZB->ZB_NOTA    := ""
      SZB->ZB_SALDO   := SZ1->Z1_VALIND
      //SZB->ZB_STATUS  := "1"   //  1-Nao lib.  2-Liberada
      SZB->ZB_SITUA   := "4"   //  4-AGUARDANDO LIBERACAO
    	msunlock()

   
      dbselectarea("SZC")
      reclock("SZC",.t.)
      SZC->ZC_FILIAL  := xFilial("SZC")
      SZC->ZC_CODIGO  := _cPrxcodi
      SZC->ZC_CLIENTE := SZ1->Z1_CLIENTE
      SZC->ZC_LOJA    := SZ1->Z1_LOJA
      SZC->ZC_PRODUTO := "999999"
      SZC->ZC_DESCRI  := "INDENIZACAO"
      SZC->ZC_QUANT   := SZ1->Z1_QTDIND
      SZC->ZC_VLRUNI  := SZ1->Z1_VALIND
      SZC->ZC_TOTAL   := Round(ZC_QUANT * ZC_VLRUNI, 2)
     	msunlock()  
        
   
   ENDIF 

   dbselectarea("SZ1")
   dbskip()

enddo

RETURN
