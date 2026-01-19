#include "rwmake.ch"        

User Function Sql2dbfA()     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("_CAREA,_NREC,_CALIAS,_ALIASOK,NREC,NCOP")
SetPrvt("ASTRU,I,_CAMPO")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³SQL2DBF   ³ Autor ³ AVERAGE-MJBARROS      ³ Data ³ 29/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Geracao de DBFs a partir de Tabelas em Banco de Dados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

_cArea  := Select()
_nRec   := RecNo()
_cAlias := Space(3)
_AliasOk:=.F.
_CopyAll:=.F.
lExit   :=.F.
While .T.
@0,0 TO 250,400 DIALOG oDlg TITLE "Importacao de Tabelas de Banco de Dados p/ DBF" 
                      
//@50,40 SAY "Arquivo..:" SIZE 60,8 PIXEL
//@50,80 GET _cAlias PICTURE "!!!" Valid AliasValid() SIZE 80,8 PIXEL
@50,40 SAY "Arquivo..:" 
@50,80 GET _cAlias PICTURE "!!!" Valid AliasValid()
@ 35,150 BMPBUTTON TYPE 01 ACTION (lExit:=.F.,Close(oDlg))
@ 65,150 BMPBUTTON TYPE 02 ACTION (lExit:=.T.,Close(oDlg))

ACTIVATE DIALOG oDlg  CENTERED

If !lExit
   If _CopyAll
      If MsgYesNo("Confirma a importação de todas as tabelas ?")
         GeraDbf()
      Endif
   Else
      GeraDBF()
   Endif
Else
   Return(nil) 
Endif
Endd   
*----------------------------------------------------------------------------
Static Function AliasValid()
*----------------------------------------------------------------------------
_CopyAll:=.F.

If ! Empty(Select(_cAlias))
   _AliasOk:=.T.
Else
   If Empty(_cAlias)
      _AliasOk:=.T.
      _CopyAll:=.T.
   Else
      _AliasOk:=.F.
   Endif
Endif
Return _AliasOk
*----------------------------------------------------------------------------
Static Function GeraDbf()
*----------------------------------------------------------------------------
Local nArq:=0,cTotArq

If _CopyAll
   dbselectArea("SX2")
   dbClearFilter()
   dbSetOrder(1)
   dbGotop()
   cTotArq:="/"+Trim(Str(LastRec(),7,0))+")"

   WHILE !SX2->(EOF())

      _cAlias := AllTrim(SX2->X2_CHAVE)
      cArqSQL := AllTrim(SX2->X2_ARQUIVO)
      cIndSQL := _cAlias + "1"
      ++nArq

      // Testa existencia do arquivo no SQL
      If TCCANOPEN(cArqSQL)
         If Select(_cAlias) = 0
            Use &(cArqSQL) Alias (_cAlias) New Shared Via "TOPCONN"

            // Verifica existencia no SQL. Veja instrucoes abaixo
            If TCCANOPEN(cArqSQL,cIndSQL)
               dbSetIndex(cIndSQL)
            End
         Endif

         If (_cAlias)->(LastRec()) > 0
            // Copia para DBF
            CopyDBF("Processando... "+cArqSQL+" ("+Trim(Str(nArq,7,0))+cTotArq)
         Endif
      End
      SX2->(dbSkip())
   END
Else
   CopyDBF("Gerando "+_cAlias+".dbf")
Endif
   
*---------------------------*
Static Function CopyDBF(cMsg)
*---------------------------*
DbSelectarea(_cAlias)
DbGotop()
astru:=dbstruct()
DbCreate(_cAlias,astru)
Use (_cAlias) new alias newdbf shared
Processa({|lend| Createdbf()},cMsg)
newdbf->(DbCloseArea())

*---------------------------*
Static Function Createdbf()
*---------------------------*
Local nRec,nCop:=0   
Local i
DbSelectarea(_cAlias)
nRec:=LastRec()
ProcRegua(nRec)

Do While ! Eof()
  ncop:=ncop+1
  IncProc('Copiando registro '+alltrim(str(ncop,7,0))+' de '+trim(str(nrec,7,0)) )
  newdbf->(DbAppend())
  For i:=1 to Len(astru)
      _campo:=FieldGet(i)
      newdbf->(FieldPut(i,_campo))
  Next
  DbSkip()
Enddo

If ! _CopyAll
   MsgInfo(trim(str(nrec,7,0))+" registros lidos, "+alltrim(str(ncop,7,0))+" copiados ")
Endif

Return(nil)