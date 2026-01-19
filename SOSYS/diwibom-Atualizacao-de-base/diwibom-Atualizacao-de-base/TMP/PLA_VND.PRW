#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLA_VND   บ Autor ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte que gera os dados a serem apresentados na planilha deบฑฑ
ฑฑบ          ณ vendas.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cData1 - Primeiro ano que deve ser analisado               บฑฑ
ฑฑบ          ณ cData2 - Segundo  ano que deve ser analisado               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para empresa Eletronor                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function PLA_VND(cData,cSubGpo,cFil)

Local _aArea    := GetArea()
Local _sQuery   := ""
Local cTmpAlias := ""
Local nTotal    := 0

Local dDataIni := CTOD("01/01/"+cData)
Local dDataFim := CTOD("31/12/"+cData)

cTmpAlias := GetNextAlias()
_sQuery   := " SELECT SUM(SD2.D2_TOTAL) AS TOTAL "
_sQuery   += "   FROM "+RetSqlName("SD2")+" SD2, "
_sQuery   += "        "+RetSqlName("SF4")+" SF4, "
_sQuery   += "        "+RetSqlName("SB1")+" SB1 "
_sQuery   += "  WHERE SD2.D_E_L_E_T_ = '' "
If !Empty(cFil) //FILTRA A FILIAL
	_sQuery   += "    AND SD2.D2_FILIAL  = '"+cFil+"' "
Else
   _sQuery   += "    AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
Endif
_sQuery   += "    AND SD2.D2_COD     = SB1.B1_COD "
_sQuery   += "    AND SD2.D2_TES     = SF4.F4_CODIGO "
_sQuery   += "    AND ( SD2.D2_TIPO <> 'B'   " //DESCONSIDERA NF DE BENEFICIAMENTOS
_sQuery   += "    AND   SD2.D2_TIPO <> 'D' ) " //DESCONSIDERA NF DE DEVOLUCOES
_sQuery   += "    AND SF4.D_E_L_E_T_ = '' "
_sQuery   += "    AND SF4.F4_FILIAL  = SD2.D2_FILIAL "
_sQuery   += "    AND SF4.F4_DUPLIC  = 'S' " //SOMENTE TES QUE GERA DUPLICATAS
_sQuery   += "    AND SD2.D2_EMISSAO BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"' "
_sQuery   += "    AND SB1.D_E_L_E_T_ = '' "
_sQuery   += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
_sQuery   += "    AND SB1.B1_SUBGPO  = '"+cSubGpo+"' "
_sQuery   += "    AND SB1.B1_MSBLQL  <> '1' " //SOMENTE PRODUTOS ATIVOS
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cTmpAlias,.F.,.F.)
If !(cTmpAlias)->(Eof())
   nTotal := (cTmpAlias)->TOTAL
EndIf
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

Return(nTotal)