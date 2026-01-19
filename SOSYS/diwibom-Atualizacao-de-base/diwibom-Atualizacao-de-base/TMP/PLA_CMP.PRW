#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLA_CMP   บ Autor ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte que gera os dados a serem apresentados na planilha deบฑฑ
ฑฑบ          ณ compras.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cData1  - Ano que deve ser analisado                       บฑฑ
ฑฑบ          ณ cSubGpo - Codigo do subgrupo de produto                    บฑฑ
ฑฑบ          ณ cForn   - Codigo do fornecedor avaliado                    บฑฑ
ฑฑบ          ณ cLoja   - Codigo da loja do fornecedor avaliado            บฑฑ
ฑฑบ          ณ cFil    - Codigo da filial selecionada                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para empresa Eletronor                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function PLA_CMP(cData,cSubGpo,cForn,cLoja,cFil)

Local _aArea    := GetArea()
Local _sQuery   := ""
Local cTmpAlias := ""
Local nTotal    := 0

Local dDataIni := CTOD("01/01/"+cData)
Local dDataFim := CTOD("31/12/"+cData)

cTmpAlias := GetNextAlias()
_sQuery   := " SELECT SUM(SD1.D1_TOTAL) AS TOTAL "
_sQuery   += "   FROM "+RetSqlName("SD1")+" SD1, "
_sQuery   += "        "+RetSqlName("SB1")+" SB1, "
_sQuery   += "        "+RetSqlName("SF4")+" SF4 "
_sQuery   += "  WHERE SD1.D_E_L_E_T_ = '' "
If !Empty(cFil) // <- CASO A FILIAL SEJA ESPECIFICADA FILTRA NESTE IF CASO CONTRARIO PEGA A FILIAL EM QUE SE ESTA LOGADO
	_sQuery   += "    AND SD1.D1_FILIAL  = '"+cFil+"' "
Else
   _sQuery   += "    AND SD1.D1_FILIAL  = '"+xFilial("SD1")+"' "
Endif
_sQuery   += "    AND SD1.D1_COD     = SB1.B1_COD "
_sQuery   += "    AND SD1.D1_TES     = SF4.F4_CODIGO "
//CASO O ALMOXARIFADO DEVA SER ANALISADO, HABILITAR ESTE PARAMETRO NA QUERY
//_sQuery   += "    AND D1.D1_LOCAL   = '01' "
_sQuery   += "    AND ( SD1.D1_TIPO <> 'B'   " //DESCONSIDERA NOTAS DE BENEFICIAMENTO
_sQuery   += "    AND   SD1.D1_TIPO <> 'D' ) " //DESCONSIDERA NOTAS DE DEVOLUCAO
_sQuery   += "    AND SF4.D_E_L_E_T_ = '' "
_sQuery   += "    AND SF4.F4_FILIAL  = '"+xFilial("SF4")+"' "
_sQuery   += "    AND SF4.F4_DUPLIC  = 'S' "   //SOMENTE TES QUE GERA DUPLICATAS
_sQuery   += "    AND SD1.D1_FORNECE = '"+cForn+"' "
_sQuery   += "    AND SD1.D1_LOJA    = '"+cLoja+"' "
_sQuery   += "    AND SD1.D1_DTDIGIT BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+"'"
_sQuery   += "    AND SB1.D_E_L_E_T_ = '' "
_sQuery   += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
_sQuery   += "    AND SB1.B1_SUBGPO  = '"+cSubGpo+"' "
_sQuery   += "    AND SB1.B1_MSBLQL  <> '1' "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cTmpAlias,.F.,.F.)
If !(cTmpAlias)->(Eof())
   nTotal := (cTmpAlias)->TOTAL
EndIf
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

Return(nTotal)