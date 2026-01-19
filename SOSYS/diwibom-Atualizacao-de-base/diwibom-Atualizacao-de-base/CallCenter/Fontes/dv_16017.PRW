#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_16017 ³ Autor ³ Eleandro Casagrande   ³ Data ³Jan/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rel. Comparativo de Vendas e Metas entre periodos          ³±±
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
//Este fonte foi aprovado em 20200908 pelo Gabriel como sendo o correto para o relatório
User function dv_16017()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Periodo anterior  de                         ³
//³ mv_par02     // Perioro anterior ate                         ³
//³ mv_par03     // Periodo atual  de                            ³
//³ mv_par04     // Periodo atual ate                            ³
//³ mv_par05     // Represen  de                                 ³
//³ mv_par06     // Represen ate                                 ³
//³ mv_par07     // Litros/Reais                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZN"
cDesc1  := "Este programa ira emitir relatorio comparativo entre as litragens e"
cDesc2  := "metas de dois periodos distintos, para os representantes solicitados."
cDesc3  := "Especifico para a distribuidora Divibom."
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("DV1601",Len(SX1->X1_GRUPO))
titulo  := "Comparativo de Vendas e Metas entre periodos "
nomeprog:= "DV_16017"
wnrel   := "DV_16017"
nTipo   := 0
cbcont  :=0
cbtext  := space(10)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

cMesAno1I := substr(dtos(mv_par01),5,2) + left(dtos(mv_par01),4) // Inicio  Periodo 1 (anterior)
cMesAno1F := substr(dtos(mv_par02),5,2) + left(dtos(mv_par02),4) // Termino Periodo 1 (anterior)
cMesAno2I := substr(dtos(mv_par03),5,2) + left(dtos(mv_par03),4) // Inicio  Periodo 2 (atual)
cMesAno2F := substr(dtos(mv_par04),5,2) + left(dtos(mv_par04),4) // Termino Periodo 2 (atual)
             
cAnoMes1I := left(dtos(mv_par01),4) + substr(dtos(mv_par01),5,2) // Inicio  Periodo 1 (anterior)
cAnoMes1F := left(dtos(mv_par02),4) + substr(dtos(mv_par02),5,2)  // Termino Periodo 1 (anterior)
cAnoMes2I := left(dtos(mv_par03),4) + substr(dtos(mv_par03),5,2)  // Inicio  Periodo 2 (atual)
cAnoMes2F := left(dtos(mv_par04),4) + substr(dtos(mv_par04),5,2)  // Termino Periodo 2 (atual)


//----------------------  
// Processa querys 
Processa({|| ApenDB() })


//----------------------------------
// Gera arquivo temporario e imprime
RptStatus({|| RptDetail() })


RETURN






// ----------------------
// Querys 
Static function ApenDB()

// vendedores 
cQuery := "SELECT A3.A3_COD, A3.A3_NOME"
cQuery += "  FROM "+RetSQLName("SA3")+" A3 "
cQuery += " WHERE A3.A3_FILIAL  = '"+xfilial("SA3")+"' "
cQuery += "   AND A3.D_E_L_E_T_ = '' "
cQuery += "   AND A3.A3_COD BETWEEN '"+mv_par05+"' AND '"+ mv_par06+"' "
cQuery += " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)
//MemoWrite("c:\qry_vendedores.txt", cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"VEN",.f.,.f.)      

DbSelectArea("VEN")



// realizado periodo anterior em litros
/*20170821
cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
cQuery += "        D2.D2_GRUPO, "
cQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS "
cQuery += "  FROM "+RetSqlName("SD2") + " D2 ,"
cQuery += "       "+RetSqlName("SB1") + " B1 ,"
cQuery += "       "+RetSqlName("SA1") + " A1 ,"
cQuery += "       "+RetSqlName("SF4") + " F4 "
cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND F4.D_E_L_E_T_ = '' "
cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
cQuery += "    AND D2.D2_COD     = B1.B1_COD "
cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
cQuery += "    AND D2.D2_TIPO    = 'N' "
cQuery += "    AND D2.D2_LOCAL   = '01' "
cQuery += "    AND F4.F4_CALCLIT = 'S' "
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
if !empty(mv_par08)
   cQuery += "    AND A1.A1_COORDE  =  '"+MV_PAR08+"' "
endif   
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
//cQuery += "    AND B1.B1_ENVDMIS = 'S' "
cQuery += " GROUP BY A1.A1_VEND, "
cQuery += "          D2.D2_GRUPO "
cQuery += " ORDER BY A1.A1_VEND, "
cQuery += "          D2.D2_GRUPO "*/

//20230606 - Troca_Segunda_Unidade

cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
//cQuery += " SELECT F2.F2_VEND1, "
cQuery += "        D2.D2_GRUPO, "
cQuery += "        SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS " //Troca_Segunda_Unidade SUM(D2.D2_QTSEGUM) AS LITROS "
cQuery += "  FROM "+RetSqlName("SD2") + " D2 ,"
cQuery += "       "+RetSqlName("SB1") + " B1 ,"
cQuery += "       "+RetSqlName("SA1") + " A1 ,"
cQuery += "       "+RetSqlName("SF4") + " F4 ,"
cQuery += "       "+RetSqlName("SF2") + " F2 "
cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND F4.D_E_L_E_T_ = '' "
cQuery += "    AND F2.D_E_L_E_T_ = '' "
cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
cQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
cQuery += "    AND D2.D2_COD     = B1.B1_COD "
cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
cQuery += "    AND D2.D2_TIPO    = 'N' "
cQuery += "    AND D2.D2_LOCAL   = '01' "
cQuery += "    AND F4.F4_CALCLIT = 'S' "
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
//cQuery += "    AND F2.F2_VEND1    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
if !empty(mv_par08)
   cQuery += "    AND A1.A1_COORDE  =  '"+MV_PAR08+"' "
endif   
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
cQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
cQuery += "    AND D2.D2_SERIE	 = F2.F2_SERIE "

//cQuery += "    AND A1.A1_VEND    = F2.F2_VEND1"

cQuery += " GROUP BY A1.A1_VEND, "
//cQuery += " GROUP BY F2.F2_VEND1, "
cQuery += "          D2.D2_GRUPO "
cQuery += " ORDER BY A1.A1_VEND, "
//cQuery += " ORDER BY F2.F2_VEND1, "
cQuery += "          D2.D2_GRUPO "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"RANT",.f.,.f.)      

DbSelectArea("RANT")



// realizado periodo atual em litros
/*20170821
cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
cQuery += "        D2.D2_GRUPO, "
cQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS "
cQuery += "   FROM "+RetSqlName("SD2") + " D2 ,"
cQuery += "        "+ RetSqlName("SB1") + " B1 ,"
cQuery += "        "+ RetSqlName("SA1") + " A1 ,"
cQuery += "        "+ RetSqlName("SF4") + " F4 "
cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND F4.D_E_L_E_T_ = '' "
cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
cQuery += "    AND D2.D2_COD     = B1.B1_COD "
cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
cQuery += "    AND D2.D2_TIPO    = 'N' "
cQuery += "    AND D2.D2_LOCAL   = '01' "
cQuery += "    AND F4.F4_CALCLIT = 'S' "
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
if !empty(mv_par08)
   cQuery += "    AND A1.A1_COORDE  =  '"+MV_PAR08+"' "
endif   
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
//cQuery += "    AND B1.B1_ENVDMIS = 'S' "
cQuery += " GROUP BY A1.A1_VEND, "
cQuery += "          D2.D2_GRUPO "
cQuery += " ORDER BY A1.A1_VEND, "
cQuery += "          D2.D2_GRUPO "*/

cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
//cQuery += " SELECT F2.F2_VEND1, "
cQuery += "        D2.D2_GRUPO, "
cQuery += "        SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS " //Troca_Segunda_Unidade SUM(D2.D2_QTSEGUM) AS LITROS
cQuery += "  FROM "+RetSqlName("SD2") + " D2 ,"
cQuery += "       "+RetSqlName("SB1") + " B1 ,"
cQuery += "       "+RetSqlName("SA1") + " A1 ,"
cQuery += "       "+RetSqlName("SF4") + " F4 ,"
cQuery += "       "+RetSqlName("SF2") + " F2 "
cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND F4.D_E_L_E_T_ = '' "
cQuery += "    AND F2.D_E_L_E_T_ = '' "
cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
cQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
cQuery += "    AND D2.D2_COD     = B1.B1_COD "
cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
cQuery += "    AND D2.D2_TIPO    = 'N' "
cQuery += "    AND D2.D2_LOCAL   = '01' "
cQuery += "    AND F4.F4_CALCLIT = 'S' "
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
//cQuery += "    AND F2.F2_VEND1    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
if !empty(mv_par08)
   cQuery += "    AND A1.A1_COORDE  =  '"+MV_PAR08+"' "
endif   
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
cQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
cQuery += "    AND D2.D2_SERIE	 = F2.F2_SERIE "

//cQuery += "    AND A1.A1_VEND    = F2.F2_VEND1"

cQuery += " GROUP BY A1.A1_VEND, "
//cQuery += " GROUP BY F2.F2_VEND1, "
cQuery += "          D2.D2_GRUPO "
cQuery += " ORDER BY A1.A1_VEND, "
//cQuery += " ORDER BY F2.F2_VEND1, "
cQuery += "          D2.D2_GRUPO "
cQuery := ChangeQuery(cQuery)

MemoWrite("c:\qry_periodo_atu.txt", cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"RATU",.f.,.f.)

DbSelectArea("RATU")



// objetivos periodo anterior do vendedor
cQuery := ""
cQuery += " SELECT A3.A3_COD, A3.A3_NOME, ZN.ZN_MESANO, ZN.ZN_GRUPO, SUM(ZN.ZN_TOTAL) AS METAS"
cQuery += "   FROM "+RetSQLName("SA3") + " A3, "
cQuery += "        "+ RetSQLName("SZN") + " ZN  "
cQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
cQuery += "    AND ZN.ZN_FILIAL  = '" + xfilial("SZN") + "' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND ZN.D_E_L_E_T_ = '' "
cQuery += "    AND ZN.ZN_VENDE   = A3.A3_COD "
cQuery += "    AND ZN.ZN_GRUPO BETWEEN '0001' AND '0007' "
cQuery += "    AND ZN.ZN_VENDE BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "    AND ZN.ZN_MESANO BETWEEN '" + cMesAno1I + "' AND '" + cMesAno1F + "' "
cQuery += " GROUP BY A3.A3_COD, A3.A3_NOME, ZN.ZN_MESANO, ZN.ZN_GRUPO "
cQuery += " ORDER BY A3.A3_COD"
cQuery := ChangeQuery(cQuery)
//MemoWrite("c:\qry_obj_ant.txt", cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MANT",.f.,.f.)      

DbSelectArea("MANT")

 

// objetivos periodo atual do vendedor
cQuery := " SELECT A3.A3_COD, A3.A3_NOME, ZN.ZN_MESANO, ZN.ZN_GRUPO, SUM(ZN.ZN_TOTAL) AS METAS"
cQuery += "   FROM "+RetSQLName("SA3")+" A3, "
cQuery += "        "+RetSQLName("SZN")+" ZN  "
cQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
cQuery += "    AND ZN.ZN_FILIAL  = '" + xfilial("SZN") + "' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND ZN.D_E_L_E_T_ = '' "
cQuery += "    AND ZN.ZN_VENDE   = A3.A3_COD "
cQuery += "    AND ZN.ZN_GRUPO BETWEEN '0001' AND '0007' "
cQuery += "    AND ZN.ZN_VENDE BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "    AND ZN.ZN_MESANO BETWEEN '" + cMesAno2I + "' AND '" + cMesAno2F + "' "
cQuery += " GROUP BY A3.A3_COD, A3.A3_NOME, ZN.ZN_MESANO, ZN.ZN_GRUPO "
cQuery += " ORDER BY A3.A3_COD"
cQuery := ChangeQuery(cQuery)
//MemoWrite("c:\qry_obj_atu.txt", cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MATU",.f.,.f.)      

DbSelectArea("MATU")


   
/*  
// objetivos periodo anterior metas do coordenador
cQuery := "SELECT A3.A3_COD, A3.A3_NOME, ZW.ZW_ANOMES, ZW.ZW_GRUPO, SUM(ZW.ZW_META) AS METAS"
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSQLName("SA3") + " A3, "
cQuery := cQuery + RetSQLName("SZW") + " ZW  "
cQuery := cQuery + "WHERE A3.A3_FILIAL = '" + xfilial("SA3") + "' "
cQuery := cQuery + "  AND ZW.ZW_FILIAL = '" + xfilial("SZW") + "' "
cQuery := cQuery + "  AND A3.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "  AND ZW.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "  AND ZW.ZW_VEND = A3.A3_COD "
IF !EMPTY(MV_PAR08)
   cQuery := cQuery + "  AND ZW.ZW_COORD = '" + mv_par08 + "' "
ENDIF
cQuery := cQuery + "  AND ZW.ZW_GRUPO BETWEEN '0001' AND '0007' "
cQuery := cQuery + "  AND ZW.ZW_VEND BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery := cQuery + "  AND ZW.ZW_ANOMES BETWEEN '" + cAnoMes1I + "' AND '" + cAnoMes1F + "' "
cQuery := cQuery + "GROUP BY A3.A3_COD, A3.A3_NOME, ZW.ZW_ANOMES, ZW.ZW_GRUPO "
cQuery := cQuery + "ORDER BY A3.A3_COD"

cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MANT",.f.,.f.)      

DbSelectArea("MANT")

 


// objetivos periodo atual do coordenador
cQuery := "SELECT A3.A3_COD, A3.A3_NOME, ZW.ZW_ANOMES, ZW.ZW_GRUPO, SUM(ZW.ZW_META) AS METAS"
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSQLName("SA3") + " A3, "
cQuery := cQuery + RetSQLName("SZW") + " ZW  "
cQuery := cQuery + "WHERE A3.A3_FILIAL = '" + xfilial("SA3") + "' "
cQuery := cQuery + "  AND ZW.ZW_FILIAL = '" + xfilial("SZW") + "' "
cQuery := cQuery + "  AND A3.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "  AND ZW.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "  AND ZW.ZW_VEND = A3.A3_COD "
IF !EMPTY(MV_PAR08)
   cQuery := cQuery + "  AND ZW.ZW_COORD = '" + mv_par08 + "' "
ENDIF
cQuery := cQuery + "  AND ZW.ZW_GRUPO BETWEEN '0001' AND '0007' "
cQuery := cQuery + "  AND ZW.ZW_VEND BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery := cQuery + "  AND ZW.ZW_ANOMES BETWEEN '" + cAnoMes2I + "' AND '" + cAnoMes2F + "' "
cQuery := cQuery + "GROUP BY A3.A3_COD, A3.A3_NOME, ZW.ZW_ANOMES, ZW.ZW_GRUPO "
cQuery := cQuery + "ORDER BY A3.A3_COD"

cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MATU",.f.,.f.)      

DbSelectArea("MATU")

*/

  

// devolucoes
/*20170821
cQuery := ""
cQuery := " SELECT A3.A3_COD, "
cQuery += "        D1.D1_GRUPO AS GRUPO, "
cQuery += "        SUM(D1.D1_QTSEGUM) AS DEVOLU "
cQuery += "   FROM "+RetSqlName("SD1")+" D1, "
cQuery += "        "+RetSqlName("SA1")+" A1, "
cQuery += "        "+RetSqlName("SB1")+" B1, "
cQuery += "        "+RetSqlName("SA3")+" A3  "
cQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
cQuery += "    AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "  
cQuery += "    AND D1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
//cQuery += "    AND A1.A1_VEND    = A3.A3_COD "
cQuery += "    AND D1.D1_TIPO    = 'D' "
cQuery += "    AND D1.D1_CF      = '1411' "
cQuery += "    AND D1.D1_COD     = B1.B1_COD "
cQuery += "    AND D1.D1_LOCAL   = '01' "
//cQuery += "    AND B1.B1_ENVDMIS = 'S' "
//cQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
If mv_par09 == 1
	cQuery += "    AND D1.D1_DATORI BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
Else
	cQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
Endif
cQuery += "    AND A1.A1_VEND    BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
if !empty(mv_par08)
   cQuery += "    AND A1.A1_COORDE  =  '"+MV_PAR08+"' 
endif   
cQuery += " GROUP BY A3.A3_COD, D1.D1_GRUPO "
cQuery += " ORDER BY A3.A3_COD, D1.D1_GRUPO "*/

cQuery := ""
cQuery := " SELECT F2.F2_VEND1, "
cQuery += "        D1.D1_GRUPO AS GRUPO, "
cQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS DEVOLU " //Troca_Segunda_Unidade SUM(D1.D1_QTSEGUM) 
cQuery += "   FROM "+RetSqlName("SD1")+" D1, "
cQuery += "        "+RetSqlName("SA1")+" A1, "
cQuery += "        "+RetSqlName("SB1")+" B1, "
cQuery += "        "+RetSqlName("SF2")+" F2  "
cQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
cQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "  
cQuery += "    AND D1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND F2.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery += "    AND D1.D1_TIPO    = 'D' "
cQuery += "    AND D1.D1_CF      = '1411' "
cQuery += "    AND D1.D1_COD     = B1.B1_COD "
cQuery += "    AND D1.D1_LOCAL   = '01' "
If mv_par09 == 1
	cQuery += "    AND D1.D1_DATORI BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
Else
	cQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
Endif
cQuery += "    AND F2.F2_VEND1    BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
if !empty(mv_par08)
   cQuery += "    AND A1.A1_COORDE  =  '"+MV_PAR08+"' 
endif   
cQuery += "    AND D1.D1_NFORI = F2.F2_DOC "
cQuery += "    AND D1.D1_SERIORI = F2.F2_SERIE "
cQuery += " GROUP BY F2.F2_VEND1, D1.D1_GRUPO "
cQuery += " ORDER BY F2.F2_VEND1, D1.D1_GRUPO "
cQuery := ChangeQuery(cQuery)

//MemoWrite("c:\qry_devol.txt", cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.f.,.f.)      


Return



// -----------------------
// Arquivo TRB e impressao
Static Function RptDetail()

//------------------------
// Cria arquivo temporario 
aCampos := {}

AADD(aCampos,{"TRB_CODROT" ,"C",03,0})     // Codigo da rota
AADD(aCampos,{"TRB_RPA001" ,"N",12,2})     // Realizado do grupo 0001 (periodo anterior)
AADD(aCampos,{"TRB_RPA002" ,"N",12,2})     // Realizado do grupo 0002 (periodo anterior)
AADD(aCampos,{"TRB_RPA003" ,"N",12,2})     // Realizado do grupo 0003 (periodo anterior)
AADD(aCampos,{"TRB_RPA005" ,"N",12,2})     // Realizado do grupo 0005 (periodo anterior)
AADD(aCampos,{"TRB_RPA006" ,"N",12,2})     // Realizado do grupo 0006 (periodo anterior)
AADD(aCampos,{"TRB_RPA007" ,"N",12,2})     // Realizado do grupo 0007 (periodo anterior)
AADD(aCampos,{"TRB_RPATOT" ,"N",12,2})     // Total do realizado periodo anterior
//
AADD(aCampos,{"TRB_RPT001" ,"N",12,2})     // Realizado do grupo 0001 (periodo atual) - devolucao (periodo atual)
AADD(aCampos,{"TRB_RPT002" ,"N",12,2})     // Realizado do grupo 0002 (periodo atual)
AADD(aCampos,{"TRB_RPT003" ,"N",12,2})     // Realizado do grupo 0003 (periodo atual)
AADD(aCampos,{"TRB_RPT005" ,"N",12,2})     // Realizado do grupo 0005 (periodo atual)
AADD(aCampos,{"TRB_RPT006" ,"N",12,2})     // Realizado do grupo 0006 (periodo atual)
AADD(aCampos,{"TRB_RPT007" ,"N",12,2})     // Realizado do grupo 0007 (periodo atual)
AADD(aCampos,{"TRB_RPTTOT" ,"N",12,2})     // Total do realizado periodo atual      

AADD(aCampos,{"TRB_DPT001" ,"N",12,2})     // Devolucao do grupo 0001 (periodo atual)
AADD(aCampos,{"TRB_DPT002" ,"N",12,2})     // Devolucao do grupo 0002 (periodo atual)
AADD(aCampos,{"TRB_DPT003" ,"N",12,2})     // Devolucao do grupo 0003 (periodo atual)
AADD(aCampos,{"TRB_DPT005" ,"N",12,2})     // Devolucao do grupo 0005 (periodo atual)
AADD(aCampos,{"TRB_DPT006" ,"N",12,2})     // Devolucao do grupo 0006 (periodo atual)
AADD(aCampos,{"TRB_DPT007" ,"N",12,2})     // Devolucao do grupo 0007 (periodo atual)
AADD(aCampos,{"TRB_DPTTOT" ,"N",12,2})     // Total do devolvido periodo atual      
//
AADD(aCampos,{"TRB_MPA001" ,"N",12,2})     // Objetivo do grupo 0001  (periodo anterior)
AADD(aCampos,{"TRB_MPA002" ,"N",12,2})     // Objetivo do grupo 0002  (periodo anterior)
AADD(aCampos,{"TRB_MPA003" ,"N",12,2})     // Objetivo do grupo 0003  (periodo anterior)
AADD(aCampos,{"TRB_MPA005" ,"N",12,2})     // Objetivo do grupo 0005  (periodo anterior)
AADD(aCampos,{"TRB_MPA006" ,"N",12,2})     // Objetivo do grupo 0006  (periodo anterior)
AADD(aCampos,{"TRB_MPA007" ,"N",12,2})     // Objetivo do grupo 0007  (periodo anterior)
AADD(aCampos,{"TRB_MPATOT" ,"N",12,2})     // Total dos objetivos periodo anterior
//
AADD(aCampos,{"TRB_MPT001" ,"N",12,2})     // Objetivo do grupo 0001  (periodo atual)
AADD(aCampos,{"TRB_MPT002" ,"N",12,2})     // Objetivo do grupo 0002  (periodo atual)
AADD(aCampos,{"TRB_MPT003" ,"N",12,2})     // Objetivo do grupo 0003  (periodo atual)
AADD(aCampos,{"TRB_MPT005" ,"N",12,2})     // Objetivo do grupo 0005  (periodo atual)
AADD(aCampos,{"TRB_MPT006" ,"N",12,2})     // Objetivo do grupo 0006  (periodo atual)
AADD(aCampos,{"TRB_MPT007" ,"N",12,2})     // Objetivo do grupo 0007  (periodo atual)
AADD(aCampos,{"TRB_MPTTOT" ,"N",12,2})     // Total dos objetivos periodo atual

cAlias  := "TRBPRO"
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRBPRO",cArqTrb,"TRB_CODROT")


// --------------------------------------
// inclui registros no arquivo temporario

dbselectarea("VEN")
dbgotop()
do while ! eof ()

   _cVend := ven -> a3_cod
   
   // inclui o realizado do periodo anterior
   dbselectarea("RANT")
   dbgotop()
   do while ! eof () 
       if rant -> a1_vend <> _cVend
       //if rant -> F2_VEND1 <> _cVend
         dbskip()
         loop
      endif                                    
      //
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      do case
         case rant -> d2_grupo == "0001"
              TRB_RPA001 := ( TRB_RPA001 + rant -> litros )
         case rant -> d2_grupo == "0002"     
              TRB_RPA002 := ( TRB_RPA002 + rant -> litros )
         case rant -> d2_grupo == "0003"     
              TRB_RPA003 := ( TRB_RPA003 + rant -> litros )
         case rant -> d2_grupo == "0004"                   
              TRB_RPA003 := ( TRB_RPA003 + rant -> litros )
         case rant -> d2_grupo == "0005"     
              TRB_RPA005 := ( TRB_RPA005 + rant -> litros )
         case rant -> d2_grupo == "0006"          
              TRB_RPA006 := ( TRB_RPA006 + rant -> litros )
         case rant -> d2_grupo == "0007"          
              TRB_RPA007 := ( TRB_RPA007 + rant -> litros )
      endcase        
      TRB_RPATOT := ( TRB_RPA001 + TRB_RPA002 + TRB_RPA003 + TRB_RPA005 + TRB_RPA006 + TRB_RPA007 )        
      msunlock() 
      //
      dbselectarea("RANT")
      dbskip()               

   enddo      
   

   // inclui o realizado do periodo atual_____________________________________________________________
   dbselectarea("RATU")
   dbgotop()
   do while ! eof () 
   	  if ratu -> a1_vend <> _cVend
      //if ratu -> F2_VEND1 <> _cVend
         dbskip()
         loop
      endif                                    
      //                                    
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      do case
         case ratu -> d2_grupo == "0001"
              TRB_RPT001 := ( TRB_RPT001 + ratu -> litros  )
         case ratu -> d2_grupo == "0002"     
              TRB_RPT002 := ( TRB_RPT002 + ratu -> litros )
         case ratu -> d2_grupo == "0003"     
              TRB_RPT003 := ( TRB_RPT003 + ratu -> litros )
         case ratu -> d2_grupo == "0004"     
              TRB_RPT003 := ( TRB_RPT003 + ratu -> litros )
         case ratu -> d2_grupo == "0005"     
              TRB_RPT005 := ( TRB_RPT005 + ratu -> litros )
         case ratu -> d2_grupo == "0006"          
              TRB_RPT006 := ( TRB_RPT006 + ratu -> litros )
         case ratu -> d2_grupo == "0007"          
              TRB_RPT007 := ( TRB_RPT007 + ratu -> litros )             
      endcase        
      TRB_RPTTOT := ( TRB_RPT001 + TRB_RPT002 + TRB_RPT003 + TRB_RPT005 + TRB_RPT006 + TRB_RPT007 )          
      msunlock() 
      //
      dbselectarea("RATU")
      dbskip()               

   enddo      



   // inclui metas periodo anterior_____________________________________________________________
   dbselectarea("MANT")
   dbgotop()
   do while ! eof () 
      if mant -> a3_cod <> _cVend
         dbskip()
         loop
      endif                                    
      //
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      do case
         case mant -> zn_grupo == "0001"
              TRB_MPA001 := ( TRB_MPA001 + mant -> metas )
         case mant -> zn_grupo == "0002"     
              TRB_MPA002 := ( TRB_MPA002 + mant -> metas )
         case mant -> zn_grupo == "0003"     
              TRB_MPA003 := ( TRB_MPA003 + mant -> metas ) 
         case mant -> zn_grupo == "0004"     
              TRB_MPA003 := ( TRB_MPA003 + mant -> metas ) 
         case mant -> zn_grupo == "0005"     
              TRB_MPA005 := ( TRB_MPA005 + mant -> metas )              
         case mant -> zn_grupo == "0006"          
              TRB_MPA006 := ( TRB_MPA006 + mant -> metas )
         case mant -> zn_grupo == "0007"          
              TRB_MPA007 := ( TRB_MPA007 + mant -> metas )             
      endcase        
      TRB_MPATOT := ( TRB_MPA001 + TRB_MPA002 + TRB_MPA003 + TRB_MPA005 + TRB_MPA006 + TRB_MPA007 )        
      msunlock() 
      //
      dbselectarea("MANT")
      dbskip()               

   enddo      


   // inclui metas periodo atual_____________________________________________________________
   dbselectarea("MATU")
   dbgotop()
   do while ! eof () 
      if matu -> a3_cod <> _cVend
         dbskip()
         loop
      endif                                    
      //
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .F. )
      else
         reclock("TRBPRO", .T. )
      endif            
      TRB_CODROT := _cVend
      do case
         case matu -> zn_grupo == "0001"
              TRB_MPT001 := ( TRB_MPT001 + matu -> metas )
         case matu -> zn_grupo == "0002"     
              TRB_MPT002 := ( TRB_MPT002 + matu -> metas )
         case matu -> zn_grupo == "0003"     
              TRB_MPT003 := ( TRB_MPT003 + matu -> metas )
         case matu -> zn_grupo == "0004"     
              TRB_MPT003 := ( TRB_MPT003 + matu -> metas )
         case matu -> zn_grupo == "0005"     
              TRB_MPT005 := ( TRB_MPT005 + matu -> metas )
         case matu -> zn_grupo == "0006"          
              TRB_MPT006 := ( TRB_MPT006 + matu -> metas )
         case matu -> zn_grupo == "0007"          
              TRB_MPT007 := ( TRB_MPT007 + matu -> metas )

      endcase        
      TRB_MPTTOT := ( TRB_MPT001 + TRB_MPT002 + TRB_MPT003 + TRB_MPT005 + TRB_MPT006 + TRB_MPT007 )        
      msunlock() 
      //
      dbselectarea("MATU")
      dbskip()               

   enddo      


   // inclui as devolucoes do vendedor e grupo_____________________________________________________________
   dbselectarea("DEV")
   dbgotop()
   do while ! eof () 
      //20170821 
      //if dev -> a3_cod <> _cVend
      if dev -> F2_VEND1 <> _cVend
         dbskip()
         loop
      endif                                    
      //
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      do case
         case dev -> grupo == "0001"
              TRB_DPT001 := ( TRB_DPT001 + dev -> devolu )              
         case dev -> grupo == "0002"     
              TRB_DPT002 := ( TRB_DPT002 + dev -> devolu )
         case dev -> grupo == "0003"     
              TRB_DPT003 := ( TRB_DPT003 + dev -> devolu )
         case dev -> grupo == "0004"     
              TRB_DPT003 := ( TRB_DPT003 + dev -> devolu )
         case dev -> grupo == "0005"     
              TRB_DPT005 := ( TRB_DPT005 + dev -> devolu )
         case dev -> grupo == "0006"          
              TRB_DPT006 := ( TRB_DPT006 + dev -> devolu )
         case dev -> grupo == "0007"          
              TRB_DPT007 := ( TRB_DPT007 + dev -> devolu )
      endcase        
      TRB_DPTTOT := ( TRB_DPT001 + TRB_DPT002 + TRB_DPT003 + TRB_DPT005 + TRB_DPT006 + TRB_DPT007 )        
      msunlock() 
      //
      dbselectarea("DEV")
      dbskip()               

   enddo      

   dbselectarea("VEN")
   dbskip()

enddo

//u_showtrb("TRBPRO")

// ------------------------------------------------------------------------------------------------  
// inicio da impressao
// ------------------------------------------------------------------------------------------------


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa regua de impressao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo       := IIF(aReturn[4]==1,15,18)
li          := 80
m_pag       := 1
cCancel     := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "         DESCRICAO DO GRUPO                             META ANTERIOR       LITROS ANTERIOR       % PARTIC        --x--       DEVOLUCAO        META ATUAL       LITROS ATUAL      % PARTIC       % ATINGIDO      % CRESC. "
cabec2 := "                                                                                                                                                                                                                          "     

_Vez:=1
// Totais de litros anterior
_nTlant001 := 0
_nTlant002 := 0
_nTlant003 := 0
_nTlant005 := 0
_nTlant006 := 0
_nTlant007 := 0
_nTlantGER := 0
// Totais de litros atual
_nTlatu001 := 0
_nTlatu002 := 0
_nTlatu003 := 0
_nTlatu005 := 0
_nTlatu006 := 0
_nTlatu007 := 0
_nTlatuGER := 0
// Totais de devolucoes atual
_nTdatu001 := 0
_nTdatu002 := 0
_nTdatu003 := 0
_nTdatu005 := 0
_nTdatu006 := 0
_nTdatu007 := 0
_nTdatuGER := 0
// Totais de metas anterior
_nTMant001 := 0
_nTMant002 := 0
_nTMant003 := 0
_nTMant005 := 0
_nTMant006 := 0
_nTMant007 := 0
_nTMantGER := 0
// Totais de metas atual
_nTMatu001 := 0
_nTMatu002 := 0
_nTMatu003 := 0
_nTMatu005 := 0
_nTMatu006 := 0
_nTMatu007 := 0
_nTMatuGER := 0

dbselectarea("TRBPRO")
dbgotop()
setregua(lastrec())
do while ! eof ()

   incregua()
   if li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
   endif
   
   if _Vez == 1
      @ li, 000 psay "Periodo anterior de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02) + space(90) + "Periodo atual de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04);
      + "  Coordenador: " + iif(empty(mv_par08),"Todos",MV_PAR08)
      li++
      li++
      _Vez := 2
   endif   

   @ li, 000 psay TRB_CODROT + " - " + posicione("SA3",1,xFilial("SA3")+TRB_CODROT,"A3_NOME")
   li++

   reclock("TRBPRO",.f.)
   TRB_RPTTOT := (TRB_RPTTOT - TRB_DPTTOT)
   msunlock()
   
   for _ix := 1 to 6
   
       if _ix == 1 
       
          // diminui as devolucoes
          reclock("TRBPRO",.f.)
          TRB_RPT001 := TRB_RPT001 - TRB_DPT001         
          msunlock()
       
          @ li, 009 psay posicione("SBM",1,xFilial("SBM")+"0001","BM_DESC")
          @ li, 054 psay TRB_MPA001   picture "999,999,999.99"                     // metas periodo anterior 
          @ li, 077 psay TRB_RPA001   picture "999,999,999.99"                     // litros periodo anterior
          @ li, 098 psay round((TRB_RPA001/TRB_RPATOT)*100,2)  picture "999.99"    // % participacao periodo anterior
          @ li, 126 psay TRB_DPT001                            picture "99,999.99" // devolucoes do grupo 0001          
          @ li, 139 psay TRB_MPT001   picture "999,999,999.99"                     // metas periodo atual     
          @ li, 163 psay TRB_RPT001   picture "999,999,999.99"                     // litros periodo atual liquido
          
          @ li, 185 psay round((TRB_RPT001/TRB_RPTTOT)*100,2)  picture "999.99"    // % participacao periodo atual
          @ li, 195 psay round((TRB_RPT001/TRB_MPT001)*100,2)  picture "999.99"    // percentual atingido
          @ li, 205 psay round((TRB_RPT001/TRB_RPA001)*100,2)  picture "9999.99"   // percentual de crescimento
          _nTlant001 := _nTlant001 + TRB_RPA001                                    // totais de litros periodo anterior
          _nTlatu001 := _nTlatu001 + TRB_RPT001                                    // totais de litros periodo atual  
          //
          _nTMant001 := _nTMant001 + TRB_MPA001                                    // totais de metas periodo anterior
          _nTMatu001 := _nTMatu001 + TRB_MPT001                                    // totais de metas periodo atual 
          //
          _nTdatu001 := _nTdatu001 + TRB_DPT001                                    // totais de devolucoes periodo atual
          li++
      	 if li > 58
			  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
			 endif
			
       elseif _ix == 2

          // diminui as devolucoes
          reclock("TRBPRO",.f.)
          TRB_RPT002 := TRB_RPT002 - TRB_DPT002 
          msunlock()

          @ li, 009 psay posicione("SBM",1,xFilial("SBM")+"0002","BM_DESC")
          @ li, 054 psay TRB_MPA002   picture "999,999,999.99"                     // metas periodo anterior 
          @ li, 077 psay TRB_RPA002   picture "999,999,999.99"                     // litros periodo anterior
          @ li, 098 psay round((TRB_RPA002/TRB_RPATOT)*100,2)  picture "999.99"    // % participacao periodo anterior
          @ li, 126 psay TRB_DPT002                            picture "99,999.99" // devolucoes do grupo 0002                    
          @ li, 139 psay TRB_MPT002   picture "999,999,999.99"                     // metas periodo atual     
          @ li, 163 psay TRB_RPT002   picture "999,999,999.99"                     // litros periodo atual
          @ li, 185 psay round((TRB_RPT002/TRB_RPTTOT)*100,2)  picture "999.99"    // % participacao periodo atual
          @ li, 195 psay round((TRB_RPT002/TRB_MPT002)*100,2)  picture "999.99"    // percentual atingido
          @ li, 205 psay round((TRB_RPT002/TRB_RPA002)*100,2)  picture "9999.99"   // percentual de crescimento
          _nTlant002 := _nTlant002 + TRB_RPA002                                    // totais de litros periodo anterior
          _nTlatu002 := _nTlatu002 + TRB_RPT002                                    // totais de litros periodo atual
          //
          _nTMant002 := _nTMant002 + TRB_MPA002                                    // totais de metas periodo anterior
          _nTMatu002 := _nTMatu002 + TRB_MPT002                                    // totais de metas periodo atual  
          //
          _nTdatu002 := _nTdatu002 + TRB_DPT002                                    // totais de devolucoes periodo atual
          li++
      	 if li > 58
			  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
			 endif

       elseif _ix == 3

          // diminui as devolucoes
          reclock("TRBPRO",.f.)
          TRB_RPT003 := TRB_RPT003 - TRB_DPT003         
          msunlock()

          @ li, 009 psay alltrim(posicione("SBM",1,xFilial("SBM")+"0003","BM_DESC")) + " + SECA "
          @ li, 054 psay TRB_MPA003   picture "999,999,999.99"                     // metas periodo anterior 
          @ li, 077 psay TRB_RPA003   picture "999,999,999.99"                     // litros periodo anterior
          @ li, 098 psay round((TRB_RPA003/TRB_RPATOT)*100,2)  picture "999.99"    // % participacao periodo anterior
          @ li, 126 psay TRB_DPT003                            picture "99,999.99" // devolucoes do grupo 0001                    
          @ li, 139 psay TRB_MPT003   picture "999,999,999.99"                     // metas periodo atual     
          @ li, 163 psay TRB_RPT003   picture "999,999,999.99"                     // litros periodo atual
          @ li, 185 psay round((TRB_RPT003/TRB_RPTTOT)*100,2)  picture "999.99"    // % participacao periodo atual
          @ li, 195 psay round((TRB_RPT003/TRB_MPT003)*100,2)  picture "999.99"    // percentual atingido
          @ li, 205 psay round((TRB_RPT003/TRB_RPA003)*100,2)  picture "9999.99"   // percentual de crescimento
          _nTlant003 := _nTlant003 + TRB_RPA003                                    // totais de litros periodo anterior
          _nTlatu003 := _nTlatu003 + TRB_RPT003                                    // totais de litros periodo atual
          //
          _nTMant003 := _nTMant003 + TRB_MPA003                                   // totais de metas periodo anterior
          _nTMatu003 := _nTMatu003 + TRB_MPT003                                   // totais de metas periodo atual
          //
          _nTdatu003 := _nTdatu003 + TRB_DPT003                                    // totais de devolucoes periodo atual          
          li++
      	 if li > 58
			  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
			 endif


       elseif _ix == 4

          // diminui as devolucoes
          reclock("TRBPRO",.f.)
          TRB_RPT005 := TRB_RPT005 - TRB_DPT005         
          msunlock()

          @ li, 009 psay posicione("SBM",1,xFilial("SBM")+"0005","BM_DESC")
          @ li, 054 psay TRB_MPA005   picture "999,999,999.99"                     // metas periodo anterior 
          @ li, 077 psay TRB_RPA005   picture "999,999,999.99"                     // litros periodo anterior
          @ li, 098 psay round((TRB_RPA005/TRB_RPATOT)*100,2)  picture "999.99"    // % participacao periodo anterior
          @ li, 126 psay TRB_DPT005                            picture "99,999.99" // devolucoes do grupo 0005
          @ li, 139 psay TRB_MPT005   picture "999,999,999.99"                     // metas periodo atual     
          @ li, 163 psay TRB_RPT005   picture "999,999,999.99"                     // litros periodo atual
          @ li, 185 psay round((TRB_RPT005/TRB_RPTTOT)*100,2)  picture "999.99"    // % participacao periodo atual
          @ li, 195 psay round((TRB_RPT005/TRB_MPT005)*100,2)  picture "999.99"    // percentual atingido
          @ li, 205 psay round((TRB_RPT005/TRB_RPA005)*100,2)  picture "9999.99"   // percentual de crescimento
          
          _nTlant005 := _nTlant005 + TRB_RPA005                                    // totais de litros periodo anterior
          _nTlatu005 := _nTlatu005 + TRB_RPT005                                    // totais de litros periodo atual
          //
          _nTMant005 := _nTMant005 + TRB_MPA005                                    // totais de metas periodo anterior
          _nTMatu005 := _nTMatu005 + TRB_MPT005                                    // totais de metas periodo atual
          //
          _nTdatu005 := _nTdatu005 + TRB_DPT005                                    // totais de devolucoes periodo atual          
          li++
      	 if li > 58
			  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
			 endif


       elseif _ix == 5

          // diminui as devolucoes
          reclock("TRBPRO",.f.)
          TRB_RPT006 := TRB_RPT006 - TRB_DPT006         
          msunlock()

          @ li, 009 psay posicione("SBM",1,xFilial("SBM")+"0006","BM_DESC")
          @ li, 054 psay TRB_MPA006   picture "999,999,999.99"                     // metas periodo anterior 
          @ li, 077 psay TRB_RPA006   picture "999,999,999.99"                     // litros periodo anterior
          @ li, 098 psay round((TRB_RPA006/TRB_RPATOT)*100,2)  picture "999.99"    // % participacao periodo anterior
          @ li, 126 psay TRB_DPT006                            picture "99,999.99" // devolucoes do grupo 0006
          @ li, 139 psay TRB_MPT006   picture "999,999,999.99"                     // metas periodo atual     
          @ li, 163 psay TRB_RPT006   picture "999,999,999.99"                     // litros periodo atual
          @ li, 185 psay round((TRB_RPT006/TRB_RPTTOT)*100,2)  picture "999.99"    // % participacao periodo atual
          @ li, 195 psay round((TRB_RPT006/TRB_MPT006)*100,2)  picture "999.99"    // percentual atingido
          @ li, 205 psay round((TRB_RPT006/TRB_RPA006)*100,2)  picture "9999.99"   // percentual de crescimento
          
          _nTlant006 := _nTlant006 + TRB_RPA006                                    // totais de litros periodo anterior
          _nTlatu006 := _nTlatu006 + TRB_RPT006                                    // totais de litros periodo atual
          //
          _nTMant006 := _nTMant006 + TRB_MPA006                                    // totais de metas periodo anterior
          _nTMatu006 := _nTMatu006 + TRB_MPT006                                    // totais de metas periodo atual
          //
          _nTdatu006 := _nTdatu006 + TRB_DPT006                                    // totais de devolucoes periodo atual          
          li++
      	 if li > 58
			  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
			 endif
       
       else

          // diminui as devolucoes
          reclock("TRBPRO",.f.)
          TRB_RPT007 := TRB_RPT007 - TRB_DPT007         
          msunlock()

          @ li, 009 psay posicione("SBM",1,xFilial("SBM")+"0007","BM_DESC")
          @ li, 054 psay TRB_MPA007   picture "999,999,999.99"                     // metas periodo anterior 
          @ li, 077 psay TRB_RPA007   picture "999,999,999.99"                     // litros periodo anterior
          @ li, 098 psay round((TRB_RPA007/TRB_RPATOT)*100,2)  picture "999.99"    // % participacao periodo anterior
          @ li, 126 psay TRB_DPT007                            picture "99,999.99" // devolucoes do grupo 0007
          @ li, 139 psay TRB_MPT007   picture "999,999,999.99"                     // metas periodo atual     
          @ li, 163 psay TRB_RPT007   picture "999,999,999.99"                     // litros periodo atual
          @ li, 185 psay round((TRB_RPT007/TRB_RPTTOT)*100,2)  picture "999.99"    // % participacao periodo atual
          @ li, 195 psay round((TRB_RPT007/TRB_MPT007)*100,2)  picture "999.99"    // percentual atingido
          @ li, 205 psay round((TRB_RPT007/TRB_RPA007)*100,2)  picture "9999.99"   // percentual de crescimento
          
          _nTlant007 := _nTlant007 + TRB_RPA007                                    // totais de litros periodo anterior
          _nTlatu007 := _nTlatu007 + TRB_RPT007                                    // totais de litros periodo atual
          //
          _nTMant007 := _nTMant007 + TRB_MPA007                                    // totais de metas periodo anterior
          _nTMatu007 := _nTMatu007 + TRB_MPT007                                    // totais de metas periodo atual
          //
          _nTdatu007 := _nTdatu007 + TRB_DPT007                                    // totais de devolucoes periodo atual          
          li++
      	 if li > 58
			  	 cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
			 endif


       endif
       
   next _ix
                                                           
   //reclock("TRBPRO",.f.)
   //TRB_RPTTOT := (TRB_RPTTOT - TRB_DPTTOT)
   //msunlock()
         
   @ li, 009 psay "Total -->"
   @ li, 054 psay TRB_MPATOT                            picture "999,999,999.99"     // total meta anterior
   @ li, 077 psay TRB_RPATOT                            picture "999,999,999.99"     // total litros anterior
   @ li, 126 psay TRB_DPTTOT                            picture "99,999.99"          // total das devolucoes
   @ li, 139 psay TRB_MPTTOT                            picture "999,999,999.99"     // total meta atual
   @ li, 163 psay TRB_RPTTOT                            picture "999,999,999.99"     // total litros atual
   @ li, 195 psay round((TRB_RPTTOT/TRB_MPTTOT)*100,2)  picture "999.99"             // percentual atingido
   @ li, 205 psay round((TRB_RPTTOT/TRB_RPATOT)*100,2)  picture "9999.99"            // percentual crescimento 
        
   li++
   li++
   if li > 58
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
	endif
    
   dbselectarea("TRBPRO")
   dbskip()

enddo

_nTMantGER := _nTMant001 + _nTMant002 + _nTMant003 + _nTMant005 + _nTMant006 + _nTMant007
_nTlantGER := _nTlant001 + _nTlant002 + _nTlant003 + _nTlant005 + _nTlant006 + _nTlant007
_nTMatuGER := _nTMatu001 + _nTMatu002 + _nTMatu003 + _nTMatu005 + _nTMatu006 + _nTMatu007 
_nTlatuGER := _nTlatu001 + _nTlatu002 + _nTlatu003 + _nTlatu005 + _nTlatu006 + _nTlatu007
//
_nTdatuGER := _nTdatu001 + _nTdatu002 + _nTdatu003 + _nTdatu005 + _nTdatu006 + _nTdatu007

  
@ li, 000 psay "TOTAIS"
li++
if li > 58
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
endif

@ li, 009 psay "IMPULSE"
@ li, 054 psay _nTMant001                                picture "999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant001                                picture "999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant001/_nTlantGER)*100,2)      picture "999.99" 

@ li, 126 psay _nTdatu001                                picture "99,999.99"          // totais das devolucoes do grupo 0001
@ li, 139 psay _nTMatu001                                picture "999,999,999.99"     // totais metas  periodo atual
@ li, 163 psay _nTlatu001                                picture "999,999,999.99"     // totais litros periodo atual
@ li, 185 psay round((_nTlatu001/_nTlatuGER)*100,2)      picture "999.99"
@ li, 195 psay round((_nTlatu001/_nTMatu001)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatu001/_nTlant001)*100,2)      picture "9999.99"
li++
@ li, 009 psay "TAKE HOME"
@ li, 054 psay _nTMant002                                picture "999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant002                                picture "999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant002/_nTlantGER)*100,2)      picture "999.99" 

@ li, 126 psay _nTdatu002                                picture "99,999.99"          // totais das devolucoes do grupo 0002
@ li, 139 psay _nTMatu002                                picture "999,999,999.99"     // totais metas  periodo atual
@ li, 163 psay _nTlatu002                                picture "999,999,999.99"     // totais litros periodo atual
@ li, 185 psay round((_nTlatu002/_nTlatuGER)*100,2)      picture "999.99"
@ li, 195 psay round((_nTlatu002/_nTMatu002)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatu002/_nTlant002)*100,2)      picture "9999.99"
li++
@ li, 009 psay "SCOOPING + SECA"
@ li, 054 psay _nTMant003                                picture "999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant003                                picture "999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant003/_nTlantGER)*100,2)      picture "999.99" 
@ li, 126 psay _nTdatu003                                picture "99,999.99"          // totais das devolucoes do grupo 0003
@ li, 139 psay _nTMatu003                                picture "999,999,999.99"     // totais metas  periodo atual
@ li, 163 psay _nTlatu003                                picture "999,999,999.99"     // totais litros periodo atual
@ li, 185 psay round((_nTlatu003/_nTlatuGER)*100,2)      picture "999.99"
@ li, 195 psay round((_nTlatu003/_nTMatu003)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatu003/_nTlant003)*100,2)      picture "9999.99"
li++
@ li, 009 psay "KARO"
@ li, 054 psay _nTMant005                                picture "999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant005                                picture "999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant005/_nTlantGER)*100,2)      picture "999.99" 
@ li, 126 psay _nTdatu005                                picture "99,999.99"          // totais das devolucoes do grupo 0005
@ li, 139 psay _nTMatu005                                picture "999,999,999.99"     // totais metas  periodo atual
@ li, 163 psay _nTlatu005                                picture "999,999,999.99"     // totais litros periodo atual
@ li, 185 psay round((_nTlatu005/_nTlatuGER)*100,2)      picture "999.99"
@ li, 195 psay round((_nTlatu005/_nTMatu005)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatu005/_nTlant005)*100,2)      picture "9999.99"
li++
@ li, 009 psay "CARTE DOR"
@ li, 054 psay _nTMant006                                picture "999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant006                                picture "999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant006/_nTlantGER)*100,2)      picture "999.99" 
@ li, 126 psay _nTdatu006                                picture "99,999.99"          // totais das devolucoes do grupo 0006
@ li, 139 psay _nTMatu006                                picture "999,999,999.99"     // totais metas  periodo atual
@ li, 163 psay _nTlatu006                                picture "999,999,999.99"     // totais litros periodo atual
@ li, 185 psay round((_nTlatu006/_nTlatuGER)*100,2)      picture "999.99"
@ li, 195 psay round((_nTlatu006/_nTMatu006)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatu006/_nTlant006)*100,2)      picture "9999.99"
li++
@ li, 009 psay "MULTIPACK"
@ li, 054 psay _nTMant007                                picture "999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant007                                picture "999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant007/_nTlantGER)*100,2)      picture "999.99" 
@ li, 126 psay _nTdatu007                                picture "99,999.99"          // totais das devolucoes do grupo 0007
@ li, 139 psay _nTMatu007                                picture "999,999,999.99"     // totais metas  periodo atual
@ li, 163 psay _nTlatu007                                picture "999,999,999.99"     // totais litros periodo atual
@ li, 185 psay round((_nTlatu007/_nTlatuGER)*100,2)      picture "999.99"
@ li, 195 psay round((_nTlatu007/_nTMatu007)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatu007/_nTlant007)*100,2)      picture "9999.99"
li++
@ li, 009 psay "Total -->"
@ li, 054 psay _nTMantGER                                picture "999,999,999.99"     // totais de meta anterior
@ li, 077 psay _nTlantGER                                picture "999,999,999.99"     // totais de litros anterior 
@ li, 126 psay _nTdatuGER                                picture "99,999.99"          // totais de devolucao 
@ li, 139 psay _nTMatuGER                                picture "999,999,999.99"     // totais de meta atual 
@ li, 163 psay _nTlatuGER                                picture "999,999,999.99"     // totais de litros atual
@ li, 195 psay round((_nTlatuGER/_nTMatuGER)*100,2)      picture "999.99"
@ li, 205 psay round((_nTlatuGER/_nTlantGER)*100,2)      picture "9999.99" 

roda(cbCont,cbText,Tamanho)

// Deleta e fecha os arquivos temporarios
dbSelectArea("TRBPRO")
dbCloseArea()
Ferase(cArqTRB+".DBF")
Ferase(cArqTRB+".IDX")
dbselectarea("VEN")
dbCloseArea()
dbselectarea("RANT")
dbCloseArea()
dbselectarea("RATU")
dbCloseArea()
dbselectarea("MANT")
dbCloseArea()
dbselectarea("MATU")
dbCloseArea()
                      

Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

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

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/DeciGmal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(_aRegs,{cPerg, "01", "Periodo Anter.  De           ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "02", "Periodo Anter. Ate           ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "03", "Periodo Atual   De           ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "04", "Periodo Atual  Ate           ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "05", "Representante   De           ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg, "06", "Representante  Ate           ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg, "07", "Litros/Reais                 ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Litros","","","","","Reais","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg, "08", "Coordenador                  ?","","","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg, "09", "Data da Devolução            ?","","","mv_ch9","N",01,0,1,"C","","mv_par09","Dt.Origem",  "",           "",           "",   "",   "D.Digitacao","",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	 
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
