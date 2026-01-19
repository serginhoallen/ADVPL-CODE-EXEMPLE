#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_AJUMT  บ Autor ณ                    บ Data ณ  25/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina criada para ajustar a quantidade de litros por ven- บฑฑ
ฑฑบ          ณ dedor em caso de inconsistencia nos valores gravados pelos บฑฑ
ฑฑบ          ณ pontos de entrada das notas fiscais                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para cliente Divibom                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ML_AJUMT()

Local cCadastro := "Atualizacao Metas Atingidas Vendedores"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.

Private cPerg   := Padr("AJUMET",Len(SX1->X1_GRUPO))
_ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

AADD(aSays,"   Este programa tem como objetivo realizar o ajuste dos valores     ")
AADD(aSays,"   reais vendidos pelos representantes mensalmente, caso o valor     ")
AADD(aSays,"   gravado na tabela esteja inconsistente com os relatorios ge-      ")
AADD(aSays,"   renciais. IMPORTANTE: SOMENTE EXECUTAR EM PERIODOS MENSAIS!       ")

AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg .Or. Pergunte(cPerg,.T.), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| Continua() } )
Endif

MsgInfo("Atualiza็ao realizada com sucesso.")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_AJUMT  บAutor  ณMicrosiga           บ Data ณ  06/25/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Continua()
   
   Local _aAreaQry  := {}
   Local _aAreaQry2 := {}
   Local cAliasTmp  := ""
   Local cAliasTmp2 := ""
   Local _sQuery    := ""
   Local _cMes      := IIF(LEN(cValToChar(Month(mv_par01)))<2,"0"+cValToChar(Month(mv_par01)),cValToChar(Month(mv_par01)))
   Local _cAno      := cValToChar(Year(mv_par01))
   
   //TOTAL FATURADO - ALIMENTA A COLUNA DE METAS ATINGIDAS
   _aAreaQry := GetArea()
   cAliasTmp := GetNextAlias()
   _sQuery := ""
   _sQuery += " SELECT A1.A1_VEND, "
   _sQuery += "        D2.D2_GRUPO AS GRUPO, "
   //_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS "
   //Troca_Segunda_Unidade
   _sQuery += "        SUM(ROUND(SD2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS "
   _sQuery += " FROM "+RetSqlName("SD2")+" D2, "
   _sQuery += "      "+RetSqlName("SB1")+" B1, "
   _sQuery += "      "+RetSqLName("SA1")+" A1, "
   _sQuery += "      "+RetSqlName("SF4")+" F4 "
   _sQuery += " WHERE D2.D_E_L_E_T_ = '' "
   _sQuery += "   AND B1.D_E_L_E_T_ = '' "
   _sQuery += "   AND A1.D_E_L_E_T_ = '' "
   _sQuery += "   AND F4.D_E_L_E_T_ = '' "
   _sQuery += "   AND D2.D2_FILIAL  = '"+xFilial("SD2")+"' "
   _sQuery += "   AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "
   _sQuery += "   AND A1.A1_FILIAL  = '"+xFilial("SA1")+"' "
   _sQuery += "   AND F4.F4_FILIAL  = '"+xFilial("SF4")+"' "
   _sQuery += "   AND D2.D2_COD     = B1.B1_COD "
   _sQuery += "   AND D2.D2_CLIENTE = A1.A1_COD "
   _sQuery += "   AND D2.D2_LOJA    = A1.A1_LOJA "
   _sQuery += "   AND D2.D2_TES     = F4.F4_CODIGO "
   _sQuery += "   AND F4.F4_CALCLIT = 'S' "
   _sQuery += "   AND D2.D2_LOCAL   = '01' "
   _sQuery += "   AND D2.D2_TIPO    = 'N' "
   _sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
   _sQuery += "   AND A1.A1_VEND    = '"+mv_par03+"' "
   _sQuery += "   AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
   _sQuery += " GROUP BY A1.A1_VEND, "
   _sQuery += "       D2.D2_GRUPO "
   _sQuery += " ORDER BY A1.A1_VEND, "
   _sQuery += "       D2.D2_GRUPO "
   _sQuery := ChangeQuery(_sQuery)
   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.f.)
   Do While !(cAliasTmp)->(Eof())
      
      DbSelectArea("SZN")
      DbSetOrder(1)
      If DbSeek(xFilial("SZN")+_cMes+_cAno+mv_par03+(cAliasTmp)->grupo)
         RecLock("SZN",.F.)
         SZN->ZN_ATING := (cAliasTmp)->LITROS
         MsUnlock()
      EndIf
      
      (cAliasTmp)->(DbSkip())
   EndDo
   (cAliasTmp)->(DbCloseArea())
   RestArea(_aAreaQry)
   
   //TOTAL DEVOLVIDO - ALIMENTA A COLUNA DE METAS ATINGIDAS
   _aAreaQry2 := GetArea()
   cAliasTmp2 := GetNextAlias()
   _sQuery := ""
   _sQuery += " SELECT A3.A3_COD, "
   _sQuery += "        D1.D1_GRUPO AS GRUPO, "
      //Troca_Segunda_Unidade
   //_sQuery += "        SUM(D1.D1_QTSEGUM) AS DEVOLU "
   _sQuery += "        SUM(ROUND(D1.D1_QUANT*B1_DCONV,3)) AS DEVOLU "
   _sQuery += "FROM "+RetSqlName("SD1")+" D1, "
   _sQuery += "     "+RetSqlName("SA1")+" A1, " 
   _sQuery += "     "+RetSqlName("SB1")+" B1, "
   _sQuery += "     "+RetSqlName("SA3")+" A3 "
   _sQuery += "WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
   _sQuery += " AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
   _sQuery += " AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
   _sQuery += " AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "  
   _sQuery += " AND D1.D_E_L_E_T_ = '' "
   _sQuery += " AND A1.D_E_L_E_T_ = '' "
   _sQuery += " AND B1.D_E_L_E_T_ = '' "
   _sQuery += " AND A3.D_E_L_E_T_ = '' "
   _sQuery += " AND D1.D1_FORNECE = A1.A1_COD "
   _sQuery += " AND D1.D1_LOJA    = A1.A1_LOJA "
   _sQuery += " AND A1.A1_VEND    = A3.A3_COD "
   _sQuery += " AND D1.D1_TIPO    = 'D' "
   _sQuery += " AND D1.D1_CF      = '1411' "
   _sQuery += " AND D1.D1_COD     = B1.B1_COD "
   _sQuery += " AND D1.D1_LOCAL   = '01' "
   _sQuery += " AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
   _sQuery += " AND A1.A1_VEND    = '"+mv_par03+"' "
   _sQuery += " GROUP BY A3.A3_COD, "
   _sQuery += "       D1.D1_GRUPO "
   _sQuery += " ORDER BY A3.A3_COD, "
   _sQuery += "       D1.D1_GRUPO "
   _sQuery := ChangeQuery(_sQuery)
   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.f.)
   Do While !(cAliasTmp2)->(Eof())
      
      DbSelectArea("SZN")
      DbSetOrder(1)
      If DbSeek(xFilial("SZN")+_cMes+_cAno+mv_par03+(cAliasTmp2)->grupo)
         RecLock("SZN",.F.)
         SZN->ZN_ATING := SZN->ZN_ATING - (cAliasTmp2)->DEVOLU
         MsUnlock("SZN")
      EndIf
      
   (cAliasTmp2)->(DbSkip())
   EndDo
   (cAliasTmp2)->(DbCloseArea())
   RestArea(_aAreaQry2)
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_AJUMT  บAutor  ณMicrosiga           บ Data ณ  06/25/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()
cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
AADD(aRegs,{cPerg,"01","Data Ajuste De    ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data Ajuste Ate   ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Vendedor          ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})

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
