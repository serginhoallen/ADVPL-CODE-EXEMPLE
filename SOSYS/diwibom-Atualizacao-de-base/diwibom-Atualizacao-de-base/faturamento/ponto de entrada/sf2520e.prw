#include "rwmake.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SF2520E  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de entrada na exclusao da nota fiscai                ³±±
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
*/
User Function SF2520E()

Local _aAmb     := U_SalvaAmb()

Local _aArea    := GetArea()
Local _cNumnf   := SF2->F2_DOC
Local _cSernf   := SF2->F2_SERIE
Local _cCliente := SF2->F2_CLIENTE
Local _cLojnf   := SF2->F2_LOJA
Local _nDescont := SF2->F2_DESCONT
Local _cCtrBoni := SF2->F2_CTRBONI
Local xNumMov   := SF2->F2_CODMOVI
Local _cCodigo  := ""
Local _nValor   := 0
Local _nValorb  := 0
Local _xOldCli   := ""

//Verifica Desconto por indenizacao
If _nDescont > 0
   
   //Deleta a indenizacao paga pela nota
   _aAreaSZD := GetArea()
   dbselectarea("SZD")
   dbsetorder(3)
   If dbseek(xFilial("SZD")+_cSernf+_cNumnf)
      _cCodigo := SZD->ZD_CODIGO
      _nValor  := SZD->ZD_VALOR
      reclock("SZD",.f.)
      dbdelete()
      msunlock("SZD")
   Endif
   RestArea(_aAreaSZD)

   //Retorna o saldo da indenizacao
   _aAreaSZB := GetArea()
   dbselectarea("SZB")
   dbsetorder(1)   
   If dbseek(xFilial("SZB")+_cCodigo)
      reclock("SZB",.F.)
      ZB_SALDO := ZB_SALDO + _nValor
      IF ZB_SALDO==ZB_TOTAL      
         // aberto
         //ZB_SITUA := "6" 
         ZB_SITUA := "11" 
      ELSEIF (ZB_SALDO>0 .AND. ZB_SALDO < ZB_TOTAL)
         // pagto parcial
         //ZB_SITUA := "7" 
         ZB_SITUA := "11" 
      ELSE         
         // pagto total
         //ZB_SITUA := "8" 
         ZB_SITUA := "12" 
      ENDIF   
      msunlock("SZB")
   endif
   RestArea(_aAreaSZB)

EndIf

//Verifica se tem contrato bonificacao
If !Empty( _cCtrBoni )

   // estorna o item gerado referente ao pagamento do contrato de bonificacao
   _aAreaSZS := GetArea()
   dbselectarea("SZS")
   dbsetorder(3)
   if dbseek(xFilial("SZS") + _cNumnf + _cSernf )
      _nValorb  := szs -> zs_valor
      reclock("SZS", .f. )
      dbdelete()
      msunlock("SZS")
   endif
   RestArea(_aAreaSZS)

   // retorna o saldo e situacao referente ao contrato de bonificacao
   _aAreaSZR := GetArea()
   dbselectarea("SZR")
   dbsetorder(1)
   if dbseek(xFilial("SZR") + _cCtrBoni )
      reclock("SZR",.f.)
      szr -> zr_saldo := (szr -> zr_saldo + _nValorb) 
      if szr -> zr_saldo == szr -> zr_total
         // aberto
         szr -> zr_situa := "1"
      elseif ( szr -> zr_saldo > 0 .and. szr -> zr_saldo < szr -> zr_total )
         // pagto parcial
         szr -> zr_situa := "3"   
      else
         // pagto total
         szr -> zr_situa := "2"
      endif   
      msunlock("SZR")
   endif 
   RestArea(_aAreaSZR)
   
endif              

//Estorna o registro do plano de permanencia
_aAreaSD2 := GetArea()
dbselectarea("SD2")
dbsetorder(3)
dbseek(xFilial("SD2") + _cNumnf + _cSernf )
do while ! eof () .and. xFilial("SD2") + _cNumnf + _cSernf == d2_filial + d2_doc + d2_serie
   if sd2->d2_cf == "5910"
      // verifica se tem bonificacao do plano de permanencia
      dbselectarea("SZZ")
      dbsetorder(3)
      if dbseek(xFilial("SZZ") + sd2 -> d2_pedido + sd2 -> d2_cliente + sd2 -> d2_loja + sd2 -> d2_cod + sd2 -> d2_tes )
         dbselectarea("SZZ")
         reclock("SZZ",.f.)
         szz -> zz_nfiscal := ""
         szz -> zz_serie   := ""
         szz -> zz_emissao := ctod("")
         msunlock("SZZ")
      endif   
   endif
   dbselectarea("SD2")
   dbskip()
enddo
RestArea(_aAreaSD2)

//REMOVE DO CONTROLE DE DOCUMENTOS A NOTA EXCLUIDA
_aAreaTMP := GetArea()
DbSelectArea("SD2")
DbSetOrder(3)
DbSeek(xFilial("SD2")+_cNumnf+_cSernf+_cCliente+_cLojnf)
Do While !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_DOC == _cNumnf .And. SD2->D2_SERIE == _cSernf ;
                .And. SD2->D2_CLIENTE == _cCLiente .And. SD2->D2_LOJA == _cLojnf
   
   If !Empty(SD2->D2_CODBEM)
      
      //APAGA DO CONTROLE DE DOCUMENTOS
      _aAreaZZ0 := GetArea()
      DbSelectArea("ZZ0")
      DbSetOrder(1)
      DbSeek(xFilial("ZZ0")+_cNumnf+_cSernf+_cCliente+_cLojnf)
      Do While !Eof() .And. ZZ0->ZZ0_NUMNF == _cNumnf .And. ZZ0->ZZ0_SERIE == _cSernf ;
                      .And. ZZ0->ZZ0_CODCLI == _cCliente .And. ZZ0->ZZ0_LOJA == _cLojnf
         
         _xOldCli := ZZ0->ZZ0_OLDCLI
         
         RecLock("ZZ0",.F.)
         DbDelete()
         MsUnlock("ZZ0")
         
         DbSelectArea("ZZ0")
         DbSkip()
      EndDo
      RestArea(_aAreaZZ0)
      
      //retorna a conservadora ao cliente anterior
      _aAreaST9 := GetArea()
      DbSelectArea("ST9") 
      DbSetOrder(1)
      If Dbseek(xFilial("ST9")+SD2->D2_CODBEM)
         RecLock("ST9")
         ST9->T9_CLIENTE := _xOldCli
         ST9->T9_LOJACLI := "01"
			ST9->T9_NOTA    := _cNumnf
			
			//SE A CONSERVADORA ESTIVER COM UM FUNCIONARIO (MECANICOS)
			//RETORNA PARA A DIWIBOM, CASO CONTRARIO RETORNA PARA O
			//CLIENTE ANTIGO
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+_xOldCli+"01")
			If !Eof()
			   ST9->T9_NOMCLI  := SA1->A1_NOME
			   If EMPTY(SA1->A1_KIBNMAT)
			      ST9->T9_STSKIBN  := "02"  //EM CLIENTE
					ST9->T9_DSTATUS := "ALOC" 			      
			   Else
			      ST9->T9_STSKIBN  := "03"  //EM ESTOQUE
					ST9->T9_DSTATUS := "NOVA" 			      
			   EndIf
			EndIf
			
			ST9->T9_DESCSTA := TABELA("Z3",ST9->T9_STSKIBN)
         MsUnlock("ST9")
      EndIf
      RestArea(_aAreaST9)
      
      //GRAVACAO PARA O CONTROLE DE MOVIMENTACOES DE CONSERVADORAS
		_aAreaSZK := GetArea()
		DbSelectArea("SZK")
		DbSetOrder(1)
		If DbSeek(xFilial("SZK")+xNumMov)
		   RecLock("SZK",.F.)
		   SZK->ZK_STATUS := "4" //CANCELADA
		   MsUnlock("SZK")
		EndIf
		RestArea(_aAreaSZK)
      
   EndIf
   
   DbSelectArea("SD2")
   DbSkip()
EndDo
RestArea(_aAreaTMP)

RetIndex("SZD")
RestArea(_aArea)

U_SalvaAmb(_aAmb)

Return