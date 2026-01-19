#INCLUDE "rwmake.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_ETPA   º Autor ³ Jose Vergani       º Data ³  16/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Etiquetas com dados dos produtos para identificacao nas    º±±
±±º          ³ prateleiras do almoxarifado                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_ETPA()

cString :="SB1"
titulo  :="Etiqueta de Produtos"
cDesc1  :="Este programa ir  imprimir etiquetas de Produtos para identifica-"
cDesc2  :="cao em prateleiras do almox 05 conforme parametros especificados"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   :=Padr("ML_ETA",Len(SX1->X1_GRUPO))
wnrel   :="ML_ETA"
nTipo   :=0

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif
SetDefault(aReturn,cString)
If nLastKey==27
   Return
Endif

RptStatus({|| RptDetail()})
   
Return

Static Function RptDetail()

Local _sQuery   := ""
Local cTmpAlias := ""
Local _aArea    := {}

//Inicializa os codigos de caracter Comprimido/Normal da impressora
nTipo := IIF(aReturn[4]==1,15,18)
li    := 06
m_pag := 1

//Impressao do Relatorio
SET DEVICE TO PRINT
_nCont := 0

_aArea    := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery := " SELECT SB1.B1_COD, "
_sQuery += "        SB1.B1_DESC "
_sQuery += "   FROM "+RetSqlName("SB1")+" SB1 "
_sQuery += "  WHERE SB1.D_E_L_E_T_ = '' "
_sQuery += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
_sQuery += "    AND SB1.B1_MSBLQL  <> '1' "
_sQUery += "    AND SB1.B1_GRUPO   = '"+MV_PAR03+"' "
_sQuery += "    AND SB1.B1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY SB1.B1_COD "
_sQuery := ChangeQuery(_sQuery)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.F.)
While !(cTmpAlias)->(Eof())
   _nCont := _nCont + 1
   If _nCont == 2
      xPro_cod2 := ALLTRIM((cTmpAlias)->B1_COD)
      xPro_Des2 := ALLTRIM((cTmpAlias)->B1_DESC)
      Imprime()
   Else
      xPro_cod1 := ALLTRIM((cTmpAlias)->B1_COD)
      xPro_Des1 := ALLTRIM((cTmpAlias)->B1_DESC)
   EndIf
   
   (cTmpAlias)->(DbSkip())

EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

If _nCont == 1
   xPro_cod2 := Replicate("*",15)
   xPro_Des2 := Replicate("*",46)
   Imprime()
EndIf

SetPrc(0,0)  // Zera a impressora

Set Device to Screen
If aReturn[5] == 1
   Set Printer To 
   DbCommitAll()
   ourspool(wnrel)
Endif
MS_FLUSH()

//FUNCAO DE IMPRESSAO
Static Function imprime()
   @ 00 ,001 PSAY xPro_Cod1 
   @ 00 ,049 PSAY xPro_Cod2

   @ 01 ,001 PSAY xPro_Des1      
   @ 01 ,049 PSAY xPro_Des2
   
   @ 06,001 PSAY " "

   _nCont := 0
   Store "" to xPro_cod1,xPro_des1
   Store "" to xPro_cod2,xPro_des2

	SetPrc(0,0)  // Zera a impressora

Return 

//Cria Perguntas no SX1
Static Function _ValidPerg()
   local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
   AADD(_aRegs,{cPerg, "01", " De Produto                  ?", "",    "",    "mv_ch1", "C", 15, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
   AADD(_aRegs,{cPerg, "02", "Ate Produto                  ?", "",    "",    "mv_ch2", "C", 15, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
   AADD(_aRegs,{cPerg, "03", "Grupo de Produtos            ?", "",    "",    "mv_ch3", "C", 04, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})

   DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)
Return