#include "rwmake.ch"


/*/{Protheus.doc} CONVCT1
Rotina de Importacao do Plano de Contas
@author Stadtbus 
@since 08/02/2005 
@version 1.0
/*/User Function CONVCT1()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CONVCT1  ³ Autor ³ Evandro Mugnol        ³ Data ³ 08.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Importacao do Plano de Contas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

If !File("\conv\plano.dbf")
   MsgInfo("Diretorio / Arquivo nao localizado"+CHR(13)+"Abandonando ...")
   Return(.F.)
Else
   HIni := TIME()
	
   DbSelectArea("CT1")
   DbSetOrder(1)
	
   use \conv\plano new exclusive alias PLN
   Index on PLN->CONTA to PLANO.NTX

   DbSelectArea("PLN")
   DbSetOrder(1)
EndIf

If MsgBox ("Atualiza Plano de Contas ?","A T E N C A O","YESNO")
   Processa( { ||_AtuPln() } )
   HFim := TIME()
   PROCTIME := ElapTime(HIni,HFim)
   MsgStop(PROCTIME)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao _AtuPln                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _AtuPln()

DbSelectArea("PLN")
DbSetOrder(1)
DbGoTop()
While !Eof()
   _cCodigo := AllTrim(Str(PLN->CONTA,20))
   _cDescri := IIF(AllTrim(PLN->TIPO)="A",Capital(PLN->DESCRI),PLN->DESCRI)
   _cClasse := IIF(AllTrim(PLN->TIPO)="A","2","1")
   _cNormal := IIF(AllTrim(PLN->COND)="C","2","1")

   aAmbCT1  := { CT1->(Indexord()), CT1->(Recno()) }
   If _cClasse=="2"          // Analitica
      Pergunte("CTB020",.F.)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Posiciona no ultimo codigo reduzido da filial atual     ³
      //³ para calcular o pr¢ximo c¢digo reduzido.                ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("CT1")
      dbSetOrder(2)
      dbSeek(StrZero(Int(Val(xFilial()))+1,2),.T.)
      dbSkip(-1)
      If mv_par01 != 3                 // Automatico / Formula
         If mv_par01 == 1              // Automatico -> Formula Siga
            _cReduz := StrZero(Val(CT1->CT1_RES)+1,4)
         ElseIf mv_par01 == 2          // Formula -> do usuario
            If !Empty(mv_par02)
               _cReduz  := &(mv_par02)
            EndIf
         EndIf
      EndIf
      DbSetOrder(aAmbCT1[1])
      DbGoto(aAmbCT1[2])
   Else
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Caso a conta seja sint‚tica, limpa c¢digo reduzido.     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      _cReduz := ""
   EndIf

   _cDigito := CtbDigCont(_cCodigo)
   _cCtaSup := CtbCtaSup(_cCodigo)

   DbSelectArea("CT1")
   RecLock("CT1",.T.)
   Replace CT1_FILIAL  WITH xFilial("CT1")   ,;
           CT1_CONTA   WITH _cCodigo         ,;
           CT1_DESC01  WITH _cDescri         ,;
           CT1_CLASSE  WITH _cClasse         ,;
           CT1_NORMAL  WITH _cNormal         ,;
           CT1_RES     WITH _cReduz          ,;
           CT1_BLOQ    WITH "2"              ,;
           CT1_DC      WITH _cDigito         ,;
           CT1_CVD02   WITH "1"              ,;
           CT1_CVD03   WITH "1"              ,;
           CT1_CVD04   WITH "1"              ,;
           CT1_CVD05   WITH "1"              ,;
           CT1_CVC02   WITH "1"              ,;
           CT1_CVC03   WITH "1"              ,;
           CT1_CVC04   WITH "1"              ,;
           CT1_CVC05   WITH "1"              ,;
           CT1_CTASUP  WITH _cCtaSup         ,;
           CT1_ACITEM  WITH "1"              ,;
           CT1_ACCUST  WITH "1"              ,;
           CT1_ACCLVL  WITH "1"              ,;
           CT1_DTEXIS  WITH CTOD("01/01/80") ,;
           CT1_AGLSLD  WITH "2"              ,;
           CT1_CCOBRG  WITH "2"              ,;
           CT1_ITOBRG  WITH "2"              ,;
           CT1_CLOBRG  WITH "2"              ,;
           CT1_LALUR   WITH "0"
   MsUnlock()
   DbSelectArea("PLN")
   DbSkip()
EndDo

DbSelectArea("PLN")
DbCloseArea()
fErase("PLANO.NTX")

Return(.T.)
