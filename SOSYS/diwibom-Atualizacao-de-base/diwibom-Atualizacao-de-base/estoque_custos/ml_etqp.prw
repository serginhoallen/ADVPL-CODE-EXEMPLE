#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_ETQD   º Autor ³ Jose Vergani       º Data ³  16/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Etiquetas com dados dos clientes para envio de correspon-  º±±
±±º          ³ dencias                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_ETQP()

cString :="SUS"
titulo  :="Etiqueta de Produtos"
cDesc1  :="Este programa ir  imprimir etiquetas de Clientes para mala direta"
cDesc2  :="conforme parametros especificados"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   :=Padr("MLETQP",Len(SX1->X1_GRUPO))
wnrel   :="MLETQP"
nTipo   :=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 06
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Relatorio                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO PRINT
_nCont := 0

_aArea    := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery := " SELECT SUS.US_NOME, "
_sQuery += "        SUS.US_END, "
_sQuery += "        SUS.US_MUN, "
_sQuery += "        SUS.US_EST, "
_sQuery += "        SUS.US_BAIRRO, "
_sQuery += "        SUS.US_CEP "
_sQuery += "   FROM "+RetSqlName("SUS")+" SUS "
_sQuery += "  WHERE SUS.D_E_L_E_T_ = '' "
_sQuery += "    AND SUS.US_FILIAL  = '"+xFilial("SUS")+"' "
_sQuery += "    AND SUS.US_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY SUS.US_NOME "
_sQuery := ChangeQuery(_sQuery)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.F.)
While !(cTmpAlias)->(Eof())
   
   For nX:=1 To mv_par03
	
	   _nCont := _nCont + 1
	   If _nCont == 2
	      xPro_cod2 := ALLTRIM((cTmpAlias)->US_NOME)
	      xPro_Des2 := "END: "+ALLTRIM((cTmpAlias)->US_END)
	      xPro_Std2 := ALLTRIM((cTmpAlias)->US_BAIRRO) + SPACE(10) + ALLTRIM((cTmpAlias)->US_MUN)
	      xPro_Stx2 := "CEP :"+TRANSFORM(ALLTRIM((cTmpAlias)->US_CEP),"@R 99999-999")+SPACE(07)+ALLTRIM((cTmpAlias)->US_EST)
	      Imprime()
	   Else
	      xPro_cod1 := ALLTRIM((cTmpAlias)->US_NOME)
	      xPro_Des1 := "END: "+ALLTRIM((cTmpAlias)->US_END)
	      xPro_Std1 := ALLTRIM((cTmpAlias)->US_BAIRRO) + SPACE(10) + ALLTRIM((cTmpAlias)->US_MUN)
	      xPro_Stx1 := "CEP :"+TRANSFORM(ALLTRIM((cTmpAlias)->US_CEP),"@R 99999-999")+SPACE(07)+ALLTRIM((cTmpAlias)->US_EST)
	   EndIf
   
   Next nX
   
   (cTmpAlias)->(DbSkip())

EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

If _nCont == 1
   xPro_cod2 := Replicate("*",15)
   xPro_Des2 := Replicate("*",46)
   xPro_Std2 := Replicate("*",46)
   xPro_Stx2 := Replicate("*",15)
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


Static Function imprime()
   @ 00 ,001 PSAY xPro_Cod1 
   @ 00 ,049 PSAY xPro_Cod2

   @ 01 ,001 PSAY xPro_Des1      
   @ 01 ,049 PSAY xPro_Des2
   
   @ 02 ,001 PSAY xPro_Std1
   @ 02 ,049 PSAY xPro_Std2
   
   @ 03 ,001 PSAY xPro_Stx1
   @ 03 ,049 PSAY xPro_Stx2
   
   @ 06,001 PSAY " "

   _nCont := 0
   Store "" to xPro_cod1,xPro_des1,xPro_Std1,xPro_Stx1
   Store "" to xPro_cod2,xPro_des2,xPro_Std2,xPro_Stx2

SetPrc(0,0)  // Zera a impressora

Return 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
   local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3     GRPSXG
   AADD(_aRegs,{cPerg, "01", "De Prospect                  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SUS", ""})
   AADD(_aRegs,{cPerg, "02", "Ate Prospect                 ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SUS", ""})
   AADD(_aRegs,{cPerg, "03", "Numero de Etiquetas          ?", "",    "",    "mv_ch3", "N", 10, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})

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
   
   RestArea(_aArea)
Return