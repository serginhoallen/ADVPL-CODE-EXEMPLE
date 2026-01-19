#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO2     บ Autor ณ AP6 IDE            บ Data ณ  05/10/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function AJU_SF3()

Local cCadastro := "Ajustes Fiscais"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.

Private _xMENSPROC := "Processando Ajuste Fiscal... "
Private cPerg := Padr("AJUFIS", Len(SX1->X1_GRUPO))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                         ณ
//ณ mv_par01     // Cliente Anterior                             ณ
//ณ mv_par02     // Loja    Anterior                             ณ
//ณ mv_par03     // Cliente Atual                                ณ
//ณ mv_par04     // Loja    Atual                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_ValidPerg()
Pergunte(cPerg,.F.)

AADD(aSays,Padr("                                                                            ",75))
AADD(aSays,Padr("                  Este Programa Tem Como Objetivo Efetuar o Ajuste das in   ",75))
AADD(aSays,Padr("                   forma็๕es referentes ao periodo fiscal de 2009 - 09      ",75))
AADD(aSays,Padr("                                                                            ",75))
AADD(aSays,Padr("                               A J U S T E S   F I S C A I S                ",75))
AADD(aSays,Padr("                                                                            ",75))

AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg .Or. Pergunte(cPerg,.T.)) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| _GeraInfo() },_xMENSPROC)
Endif

Return

//FUNCAO PRINCIPAL
Static Function _GeraInfo()

Private _aArea    := {}
Private _aArea2   := {}
Private _sQuery   := ""
Private cTmpAlias := GetNextAlias()
Private cAliasTmp := GetNextAlias()
Private _aAreaSF3 := {}
Private _aAreaSFT := {}
Private nDespBon  := 0
Private _sIn      := ""

If Empty(mv_par02)
   _sIn := ALLTRIM(mv_par01)
Else
   _sIn := ALLTRIM(mv_par01)+ALLTRIM(mv_par02)
EndIf

_aArea := GetArea()
_sQuery := ""
_sQuery := " SELECT SD2.D2_DOC, "
_sQuery += "        SD2.D2_SERIE, "
_sQuery += "        SD2.D2_CLIENTE, "
_sQuery += "        SD2.D2_LOJA, "
_sQuery += "        SD2.D2_CF, "
_sQuery += "        SD2.D2_COD, "
_sQuery += "        SD2.D2_ITEM, "
_sQuery += "        SD2.D2_TOTAL, "
_sQuery += "        SD2.D2_DESPESA "
_sQuery += "   FROM "+RetSqlName("SD2")+" SD2 "
_sQuery += "  WHERE SD2.D2_FILIAL  = '"+xFilial("SD2")+"'" 
_sQuery += "    AND SD2.D_E_L_E_T_ = '' "
_sQuery += "    AND SD2.D2_DOC IN "+FORMATIN(_sIn,";")
_sQuery += "    AND SD2.D2_SERIE = '' "
_sQuery += " ORDER BY SD2.D2_DOC, "
_sQuery += "          SD2.D2_SERIE, "
_sQuery += "          SD2.D2_CLIENTE, "
_sQuery += "          SD2.D2_LOJA, "
_sQuery += "          SD2.D2_ITEM, "
_sQuery += "          SD2.D2_COD, "
_sQuery += "          SD2.D2_CF DESC "
DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cTmpAlias, .F., .T.)
Do While !(cTmpAlias)->(Eof())
   
   nDespBon := 0
   
   //REGRAVA A TABELA SFT - ITENS FISCAIS
   _aAreaSFT := GetArea()
   DbSelectArea("SFT")
   DbSetOrder(6)
   DbSeek(xFilial("SFT")+"S"+(cTmpAlias)->D2_DOC+(cTmpAlias)->D2_SERIE)
   Do While !Eof() .And. SFT->FT_TIPOMOV == "S" .And. SFT->FT_NFISCAL == (cTmpAlias)->D2_DOC .And. SFT->FT_SERIE == (cTmpAlias)->D2_SERIE;
                   .And. SFT->FT_CLIEFOR == (cTmpAlias)->D2_CLIENTE .And. SFT->FT_LOJA == (cTmpAlias)->D2_LOJA
      
      If ALLTRIM(SFT->FT_PRODUTO) != ALLTRIM((cTmpAlias)->D2_COD)
         DbSelectArea("SFT")
         DbSkip()
         Loop
      EndIf
      
      nDespBon := 0
      
      If ALLTRIM(SFT->FT_CFOP) == "5910" //venda bonificada
         RecLock("SFT",.F.)
	      SFT->FT_VALCONT := (cTmpAlias)->D2_TOTAL
	      SFT->FT_OUTRICM := (cTmpAlias)->D2_TOTAL
	      SFT->FT_BASEPIS := 0
	      SFT->FT_VALPIS  := 0
	      SFT->FT_BASECOF := 0
	      SFT->FT_VALCOF  := 0
	      SFT->FT_TOTAL   := (cTmpAlias)->D2_TOTAL
	      SFT->FT_DESPESA := 0
	      MsUnlock("SFT")
         nDespBon += (cTmpAlias)->D2_DESPESA
      EndIf
      If ALLTRIM(SFT->FT_CFOP) == "5405" //venda normal
         RecLock("SFT",.F.)
	      SFT->FT_VALCONT := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_OUTRICM := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_BASEPIS := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_VALPIS  := ((((cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA)*SFT->FT_ALIQPIS)/100)
	      SFT->FT_BASECOF := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_VALCOF  := ((((cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA)*SFT->FT_ALIQCOF)/100)
	      SFT->FT_TOTAL   := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_DESPESA := (cTmpAlias)->D2_DESPESA + nDespBon
	      MsUnlock("SFT")
      EndIf
      If ALLTRIM(SFT->FT_CFOP) == "5102" //venda com substituicao
         RecLock("SFT",.F.)
	      SFT->FT_VALCONT := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_OUTRICM := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_BASEPIS := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA 
	      SFT->FT_VALPIS  := ((((cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA)*SFT->FT_ALIQPIS)/100)
	      SFT->FT_BASECOF := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_VALCOF  := ((((cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA)*SFT->FT_ALIQCOF)/100)
	      SFT->FT_TOTAL   := (cTmpAlias)->D2_TOTAL + (cTmpAlias)->D2_DESPESA
	      SFT->FT_DESPESA := (cTmpAlias)->D2_DESPESA
	      MsUnlock("SFT")
      EndIf
      
      DbSelectArea("SFT")
      DbSkip()
   EndDo
   RestArea(_aAreaSFT)
      
   (cTmpAlias)->(DbSkip())
EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

msginfo("Itens gravados")

_aArea2 := GetArea()
_sQuery := ""
_sQuery := " SELECT SD2.D2_DOC, "
_sQuery += "        SD2.D2_SERIE, "
_sQuery += "        SD2.D2_CLIENTE, "
_sQuery += "        SD2.D2_LOJA, "
_sQuery += "        SD2.D2_CF, "
_sQuery += "        SUM(SD2.D2_TOTAL) AS D2_TOTAL, "
_sQuery += "        SUM(SD2.D2_DESPESA) AS D2_DESPESA "
_sQuery += "   FROM "+RetSqlName("SD2")+" SD2 "
_sQuery += "  WHERE SD2.D2_FILIAL  = '"+xFilial("SD2")+"'" 
_sQuery += "    AND SD2.D_E_L_E_T_ = '' "
_sQuery += "    AND SD2.D2_DOC IN "+FORMATIN(_sIn,";")
_sQuery += "    AND SD2.D2_SERIE = '' "
_sQuery += " GROUP BY SD2.D2_DOC, "
_sQuery += "          SD2.D2_SERIE, "
_sQuery += "          SD2.D2_CLIENTE, "
_sQuery += "          SD2.D2_LOJA, "
_sQuery += "          SD2.D2_CF "
_sQuery += " ORDER BY SD2.D2_DOC, "
_sQuery += "          SD2.D2_SERIE, "
_sQuery += "          SD2.D2_CLIENTE, "
_sQuery += "          SD2.D2_LOJA, "
_sQuery += "          SD2.D2_CF DESC "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasTmp, .F., .T.)
Do While !(cAliasTmp)->(Eof())

 
   //REGRAVA A TABELA SF3 - LIVROS FISCAIS
   _aAreaSF3 := GetArea()
   DbSelectArea("SF3")
   DbSetOrder(4)
   DbSeek(xFilial("SF3")+(cAliasTmp)->D2_CLIENTE+(cAliasTmp)->D2_LOJA+(cAliasTmp)->D2_DOC+(cAliasTmp)->D2_SERIE)
   Do While !Eof() .And. SF3->F3_FILIAL == xFilial("SF3") .And. SF3->F3_NFISCAL == (cAliasTmp)->D2_DOC ;
                   .And. SF3->F3_SERIE == (cAliasTmp)->D2_SERIE .And. SF3->F3_CLIEFOR == (cAliasTmp)->D2_CLIENTE ;
                   .And. SF3->F3_LOJA == (cAliasTmp)->D2_LOJA
                   
      If SF3->F3_CFO != (cAliasTmp)->D2_CF
         DbSelectArea("SF3")
         DbSkip()
         Loop
      EndIf
      
      nDespBon := 0
      
      If ALLTRIM(SF3->F3_CFO) == "5910" //venda bonificada
         RecLock("SF3",.F.)
         SF3->F3_REPROC  := "" //20230531 "N"
	      SF3->F3_VALCONT := (cAliasTmp)->D2_TOTAL
	      SF3->F3_OUTRICM := (cAliasTmp)->D2_TOTAL
	      SF3->F3_DESPESA := 0
	      MsUnlock("SF3")
	      nDespBon += (cAliasTmp)->D2_DESPESA
      EndIf
      If ALLTRIM(SF3->F3_CFO) == "5405" //venda normal
         RecLock("SF3",.F.)
         SF3->F3_REPROC  := "" //20230531 "N"
	      SF3->F3_VALCONT := (cAliasTmp)->D2_TOTAL + (cAliasTmp)->D2_DESPESA
	      SF3->F3_OUTRICM := (cAliasTmp)->D2_TOTAL + (cAliasTmp)->D2_DESPESA
	      SF3->F3_DESPESA := (cAliasTmp)->D2_DESPESA + nDespBon
	      MsUnlock("SF3")
      EndIf
      If ALLTRIM(SF3->F3_CFO) == "5102" //venda com substituicao
         RecLock("SF3",.F.)
         SF3->F3_REPROC  := "" //20230531 "N"
	      SF3->F3_VALCONT := (cAliasTmp)->D2_TOTAL + (cAliasTmp)->D2_DESPESA
	      SF3->F3_OUTRICM := (cAliasTmp)->D2_TOTAL + (cAliasTmp)->D2_DESPESA
	      SF3->F3_DESPESA := (cAliasTmp)->D2_DESPESA
	      MsUnlock("SF3")
      EndIf
      
      DbSelectArea("SF3")
      DbSkip()
   EndDo   
   RestArea(_aAreaSF3)
   
   (cAliasTmp)->(DbSkip())
EndDo
(cAliasTmp)->(DbCloseArea())
RestArea(_aArea2)

Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida o TudoOk do Processamento                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function _TudoOk()

Local _aArea    := GetArea()
Local _lRet     := .T.

RestArea(_aArea)

Return(_lRet)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Perguntas no SX1                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function _ValidPerg()
	local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Intervalo de Notas Fiscais   ?", "",    "",    "mv_ch1", "C", 60, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "02", "Continuacao                  ?", "",    "",    "mv_ch2", "C", 60, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	
	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1",.T.)
      else
         RecLock ("SX1",.F.)
      endif
      For _j := 1 to FCount()
         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock("SX1")
   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete()
         msunlock("SX1")
      endif
      dbskip()
   enddo
   
   restarea(_aArea)
Return
