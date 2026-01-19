#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#DEFINE ENTER CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fb602fat ³ Autor ³ Ezequiel Pianegonda   ³ Data ³16/07/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rel. Comparativo de Vendas dos coordenadores               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³16/07/2012³ Ezequiel      ³Ajuste para acrescentar as devolucoes       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function FB602FAT()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Periodo anterior  de                         ³
//³ mv_par02     // Perioro anterior ate                         ³
//³ mv_par03     // Periodo atual  de                            ³
//³ mv_par04     // Periodo atual ate                            ³
//³ mv_par05     // Coordenador de                               ³
//³ mv_par06     // Coordenador ate                              ³
//³ mv_par07     // Litros/Reais                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Variaveis obrigatorias dos programas de relatorio
cString := "SZW"
cDesc1  := "Este programa ira emitir relatorio comparativo entre as litragens e"
cDesc2  := "metas de dois periodos distintos, para os representantes solicitados."
cDesc3  := "Especifico para a distribuidora Divibom."
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := "DVCOOR"
titulo  := "Comparativo de Vendas e Metas entre periodos (NOVO)"
nomeprog:= "FB602FAT"
wnrel   := "FB602FAT"
nTipo   := 0
cbcont  := 0
cbtext  := space(10)
_nTotMeGer := 0

//Perguntas no Arquivo SX1
//_ValidPerg()
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

cMesAno1I := left(dtos(mv_par01),4) + substr(dtos(mv_par01),5,2) // Inicio  Periodo 1 (anterior)
cMesAno1F := left(dtos(mv_par02),4) + substr(dtos(mv_par02),5,2) // Termino Periodo 1 (anterior)
cMesAno2I := left(dtos(mv_par03),4) + substr(dtos(mv_par03),5,2) // Inicio  Periodo 2 (atual)
cMesAno2F := left(dtos(mv_par04),4) + substr(dtos(mv_par04),5,2) // Termino Periodo 2 (atual)

// Processa querys 
Processa({|| ApenDB() })

// Gera arquivo temporario e imprime
RptStatus({|| RptDetail() })


RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_COORD  ºAutor  ³Microsiga           º Data ³  07/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function ApenDB()

// vendedores 
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A3.A3_NOME "
cQuery += "   FROM "+RetSQLName("SA3")+" A3 "
cQuery += "  WHERE A3.A3_FILIAL  = '"+xfilial("SA3")+"' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND A3.A3_COD     BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQuery += " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"VEN",.f.,.f.)

DbSelectArea("VEN")

//20230606 - Troca_Segunda_Unidade

// realizado periodo anterior em litros
cQuery := ""
cQuery += " SELECT A1.A1_COORDE, "  
If mv_par08 == 1
   //20190627 
   //cQuery += "        A1.A1_VEND, "
   cQuery += "        F2.F2_VEND1, " 
EndIf
cQuery += "        D2.D2_GRUPO, "
cQuery += "        SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3))  AS LITROS " + ENTER  //Troca_Segunda_Unidade  SUM(D2.D2_QTSEGUM) AS LITROS 
cQuery += "   FROM "+RetSqlName("SD2")+" D2, "
cQuery += "        "+RetSqlName("SB1")+" B1, "
cQuery += "        "+RetSqlName("SA1")+" A1, "
cQuery += "        "+RetSqlName("SF4")+" F4, "
cQuery += "        "+RetSqlName("SF2")+" F2 " + ENTER //20190627
cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND F4.D_E_L_E_T_ = '' "
cQuery += "    AND F2.D_E_L_E_T_ = '' " + ENTER //20190627 
cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"'"
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"'"
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"'"
cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"'"
cQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"'" + ENTER //20190627
cQuery += "    AND F2.F2_DOC = D2.D2_DOC " + ENTER //20190627
cQuery += "    AND F2.F2_CLIENTE = D2.D2_CLIENTE " + ENTER //20190627
cQuery += "    AND F2.F2_LOJA = D2.D2_LOJA " + ENTER //20190627
cQuery += "    AND D2.D2_COD     = B1.B1_COD " + ENTER
cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD " + ENTER
cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO " + ENTER
cQuery += "    AND D2.D2_LOCAL   = '01' " + ENTER
cQuery += "    AND D2.D2_TIPO    = 'N' " + ENTER
cQuery += "    AND F4.F4_CALCLIT = 'S' " + ENTER
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'" + ENTER
cQuery += "    AND A1.A1_COORDE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'" + ENTER
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' " + ENTER
//cQuery += "    AND B1.B1_ENVDMIS = 'S' "
cQuery += " GROUP BY A1.A1_COORDE, "
If mv_par08 == 1
   //20190627 
   //cQuery += "        A1.A1_VEND, "
   cQuery += "        F2.F2_VEND1, " 
EndIf
cQuery += "          D2.D2_GRUPO " + ENTER
cQuery += " ORDER BY A1.A1_COORDE, "
If mv_par08 == 1
   //20190627 
   //cQuery += "        A1.A1_VEND, "
   cQuery += "        F2.F2_VEND1, " 
EndIf
cQuery += "          D2.D2_GRUPO " 
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"RANT",.f.,.f.)      

DbSelectArea("RANT")

// realizado periodo atual em litros
cQuery := ""
cQuery += " SELECT A1.A1_COORDE, "
If mv_par08 == 1
   //20190627 
   //cQuery += "        A1.A1_VEND, "
   cQuery += " F2.F2_VEND1, " 
EndIf
cQuery += " D2.D2_GRUPO, "
cQuery += " SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS " + ENTER //Troca_Segunda_Unidade  SUM(D2.D2_QTSEGUM) 
cQuery += "   FROM "+RetSqlName("SD2")+" D2,"
cQuery += "        "+RetSqlName("SB1")+" B1,"
cQuery += "        "+RetSqlName("SA1")+" A1,"
cQuery += "        "+RetSqlName("SF4")+" F4, "
cQuery += "        "+RetSqlName("SF2")+" F2 " + ENTER //20190627 
cQuery += "  WHERE D2.D_E_L_E_T_ = '' "
cQuery += "    AND B1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND F4.D_E_L_E_T_ = '' " 
cQuery += "    AND F2.D_E_L_E_T_ = '' " + ENTER //20190627
cQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"'"
cQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"'"
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"'"
cQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"'"
cQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"'" + ENTER //20190627
cQuery += "    AND F2.F2_DOC = D2.D2_DOC " + ENTER //20190627
cQuery += "    AND F2.F2_CLIENTE = D2.D2_CLIENTE " + ENTER //20190627
cQuery += "    AND F2.F2_LOJA = D2.D2_LOJA " + ENTER //20190627
cQuery += "    AND D2.D2_COD     = B1.B1_COD " + ENTER 
cQuery += "    AND D2.D2_CLIENTE = A1.A1_COD " + ENTER 
cQuery += "    AND D2.D2_TES     = F4.F4_CODIGO " + ENTER 
cQuery += "    AND D2.D2_LOCAL   = '01' " + ENTER 
cQuery += "    AND D2.D2_TIPO    = 'N' " + ENTER 
cQuery += "    AND F4.F4_CALCLIT = 'S' " + ENTER 
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'" + ENTER 
cQuery += "    AND A1.A1_COORDE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'" + ENTER 
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' " + ENTER 	
//cQuery += "    AND B1.B1_ENVDMIS = 'S' "
cQuery += " GROUP BY A1.A1_COORDE, "
If mv_par08 == 1
   //20190627 
   //cQuery += "        A1.A1_VEND, "
   cQuery += "        F2.F2_VEND1, " 
EndIf
cQuery += "          D2.D2_GRUPO " + ENTER 
cQuery += " ORDER BY A1.A1_COORDE, "
If mv_par08 == 1
   //20190627 
   //cQuery += "        A1.A1_VEND, "
   cQuery += "        F2.F2_VEND1, " 
EndIf
cQuery += "          D2.D2_GRUPO "
//cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"RATU",.f.,.f.)      

DbSelectArea("RATU")


// objetivos periodo anterior -->
// registros gravados agrupados pelo codigo do coordenador
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A3.A3_NOME, "
If mv_par08 == 1
   cQuery += "        ZW.ZW_VEND, "
EndIf
cQuery += "        ZW.ZW_ANOMES, "
cQuery += "        ZW.ZW_GRUPO, "
cQuery += "        SUM(ZW.ZW_META) AS METAS"
cQuery += "   FROM "+RetSQLName("SA3")+" A3, "
cQuery += "        "+RetSQLName("SZW")+" ZW  "
cQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
cQuery += "    AND ZW.ZW_FILIAL  = '" + xfilial("SZW") + "' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND ZW.D_E_L_E_T_ = '' "
cQuery += "    AND ZW.ZW_COORD   = A3.A3_COD "
cQuery += "    AND ZW.ZW_COORD   BETWEEN '0001' AND '0007' "
cQuery += "    AND ZW.ZW_COORD   BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "    AND ZW.ZW_ANOMES  BETWEEN '" + cMesAno1I + "' AND '" + cMesAno1F + "' "
cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          A3.A3_NOME, "
If mv_par08 == 1
   cQuery += "          ZW.ZW_VEND, "
EndIf
cQuery += "          ZW.ZW_ANOMES, "
cQuery += "          ZW.ZW_GRUPO "
If mv_par08 == 2
   cQuery += " ORDER BY A3.A3_COD"
Else
   cQuery += " ORDER BY A3.A3_COD, "
   cQuery += "          ZW.ZW_VEND, "
   cQuery += "          ZW.ZW_GRUPO "
EndIf

cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MANT",.f.,.f.)      

DbSelectArea("MANT")


// objetivos periodo atual
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A3.A3_NOME, "
If mv_par08 == 1
   cQuery += "        ZW.ZW_VEND, "
EndIf
cQuery += "        ZW.ZW_ANOMES, "
cQuery += "        ZW.ZW_GRUPO, "
cQuery += "        SUM(ZW.ZW_META) AS METAS "
cQuery += "   FROM "+RetSQLName("SA3")+" A3, "
cQuery += "        "+RetSQLName("SZW")+" ZW  "
cQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
cQuery += "    AND ZW.ZW_FILIAL  = '" + xfilial("SZW") + "' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND ZW.D_E_L_E_T_ = '' "
cQuery += "    AND ZW.ZW_COORD   = A3.A3_COD "
cQuery += "    AND ZW.ZW_GRUPO   BETWEEN '0001' AND '0007' "
cQuery += "    AND ZW.ZW_COORD   BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "    AND ZW.ZW_ANOMES  BETWEEN '" + cMesAno2I + "' AND '" + cMesAno2F + "' "
cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          A3.A3_NOME, "
If mv_par08 == 1
   cQuery += "          ZW.ZW_VEND, "
EndIf
cQuery += "          ZW.ZW_ANOMES, "
cQuery += "          ZW.ZW_GRUPO "
If mv_par08 == 2
   cQuery += " ORDER BY A3.A3_COD"
Else
   cQuery += " ORDER BY A3.A3_COD, "
   cQuery += "          ZW.ZW_VEND, "
   cQuery += "          ZW.ZW_GRUPO "
EndIf
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MATU",.f.,.f.)      

DbSelectArea("MATU")


// devolucoes
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
If mv_par08 == 1
   cQuery += "        A1.A1_VEND, "
EndIf
cQuery += "        D1.D1_GRUPO AS GRUPO, "
cQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS DEVOLU " //Troca_Segunda_Unidade SUM(D1.D1_QTSEGUM) 
cQuery += "   FROM "+RetSqlName("SD1")+" D1, "
cQuery += "        "+RetSqlName("SA1")+" A1, "
cQuery += "        "+RetSqlName("SB1")+" B1, "
cQuery += "        "+RetSqlName("SD2")+" D2, "
cQuery += "        "+RetSqlName("SA3")+" A3  "
cQuery += "  WHERE D1.D1_FILIAL   = '"+XFILIAL("SD1")+"' "  
cQuery += "    AND A1.A1_FILIAL   = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND B1.B1_FILIAL   = '"+XFILIAL("SB1")+"' "
cQuery += "    AND D2.D2_FILIAL   = '"+XFILIAL("SD2")+"' "
cQuery += "    AND A3.A3_FILIAL   = '"+XFILIAL("SA3")+"' "  
cQuery += "    AND D1.D_E_L_E_T_  = '' "
cQuery += "    AND A1.D_E_L_E_T_  = '' "
cQuery += "    AND B1.D_E_L_E_T_  = '' "
cQuery += "    AND D2.D_E_L_E_T_  = '' "
cQuery += "    AND A3.D_E_L_E_T_  = '' "
cQuery += "    AND D1.D1_FORNECE  = A1.A1_COD "
cQuery += "    AND D1.D1_LOJA     = A1.A1_LOJA "
cQuery += "    AND A1.A1_COORDE   = A3.A3_COD "
cQuery += "    AND D1.D1_TIPO     = 'D' "
//20130530 - alterado para a linha de baixo, conforme relatorio gerencial novo            cQuery += "    AND D1.D1_CF       = '1411' "
cQuery += "    AND D1.D1_CF       IN ('1411','1949') "
cQuery += "    AND D1.D1_COD      = B1.B1_COD "
cQuery += "    AND D1.D1_LOCAL    = '01' "
//20130530 - nao tem essa linha nas devolucoes do relatorio gerencial novo                cQuery += "    AND B1.B1_ENVDMIS  = 'S' "
cQuery += "    AND D1_NFORI = D2_DOC "
cQuery += "    AND D1_SERIORI = D2_SERIE "
cQuery += "    AND D1_ITEMORI = D2_ITEM "
cQuery += "    AND D2_EMISSAO BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += "    AND D1.D1_DTDIGIT  BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += "    AND A1.A1_COORDE   BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
cQuery += " GROUP BY A3.A3_COD, "
If mv_par08 == 1
   cQuery += "          A1.A1_VEND, "
EndIf
cQuery += "          D1.D1_GRUPO "
cQuery += " ORDER BY A3.A3_COD, "
If mv_par08 == 1
cQuery += "          A1.A1_VEND, "
EndIf
cQuery += "          D1.D1_GRUPO "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.f.,.f.)

DbSelectArea("DEV")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_COORD  ºAutor  ³Microsiga           º Data ³  07/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
// Arquivo TRB e impressao
Static Function RptDetail()

// Cria arquivo temporario 
aCampos := {}
aIndice := {}
_cVend  := ""
_cCoor  := ""

AADD(aCampos,{"TRB_CODROT" ,"C",06,0})     // Codigo da rota
AADD(aCampos,{"TRB_CODVEN" ,"C",06,0})     // Codigo do vendedor
AADD(aCampos,{"TRB_RPA001" ,"N",12,2})     // Realizado do grupo 0001 (periodo anterior)
AADD(aCampos,{"TRB_RPA002" ,"N",12,2})     // Realizado do grupo 0002 (periodo anterior)
AADD(aCampos,{"TRB_RPA003" ,"N",12,2})     // Realizado do grupo 0003 (periodo anterior)
AADD(aCampos,{"TRB_RPA005" ,"N",12,2})     // Realizado do grupo 0005 (periodo anterior)
AADD(aCampos,{"TRB_RPA006" ,"N",12,2})     // Realizado do grupo 0006 (periodo anterior)
AADD(aCampos,{"TRB_RPA007" ,"N",12,2})     // Realizado do grupo 0007 (periodo anterior)
AADD(aCampos,{"TRB_RPATOT" ,"N",12,2})     // Total do realizado periodo anterior
//
AADD(aCampos,{"TRB_RPT001" ,"N",12,2})     // Realizado do grupo 0001 (periodo atual)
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
AADD(aCampos,{"TRB_MPA007" ,"N",12,2})     // Objetivo do grupo s0007  (periodo anterior)
AADD(aCampos,{"TRB_MPATOT" ,"N",12,2})     // Total dos objetivos periodo anterior
//
AADD(aCampos,{"TRB_MPT001" ,"N",12,2})     // Objetivo do grupo 0001  (periodo atual)
AADD(aCampos,{"TRB_MPT002" ,"N",12,2})     // Objetivo do grupo 0002  (periodo atual)
AADD(aCampos,{"TRB_MPT003" ,"N",12,2})     // Objetivo do grupo 0003  (periodo atual)
AADD(aCampos,{"TRB_MPT005" ,"N",12,2})     // Objetivo do grupo 0005  (periodo atual)
AADD(aCampos,{"TRB_MPT006" ,"N",12,2})     // Objetivo do grupo 0006  (periodo atual)
AADD(aCampos,{"TRB_MPT007" ,"N",12,2})     // Objetivo do grupo 0007  (periodo atual)
AADD(aCampos,{"TRB_MPTTOT" ,"N",12,2})     // Total dos objetivos periodo atual

//cAlias  := "TRBPRO"
cArqTRB := CriaTrab(aCampos,.T.)

//dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//Mesmo em processadores velozes, a CriaTrab nunca provocar  erros
//IndRegua("TRBPRO",cArqTrb,"TRB_CODROT+TRB_CODVEN")

aAdd(aIndice,"TRB_CODROT+TRB_CODVEN")
aTmpTable := U_USCriaTMP(aCampos,aIndice,"TRBPRO")
oTmpTable := aTmpTable[1]


//Verifica a impressao do lay-out do relatorio
If mv_par08 == 2 //SINTETICO

	// inclui registros no arquivo temporario
	dbselectarea("VEN")
	dbgotop()
	do while !eof()
	
	   _cVend := ven->a3_cod
	   
	   // inclui o realizado do periodo anterior_____________________________________________________________
	   dbselectarea("RANT")
	   dbgotop()
	   do while ! eof () 
	      if rant -> a1_coorde <> _cVend
	         dbskip()
	         loop
	      endif
	      //
	      dbselectarea("TRBPRO")
	      If dbseek(_cVend)
	         reclock("TRBPRO", .f. )
	      Else
	         reclock("TRBPRO", .t. )
	      EndIf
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
	      msunlock("TRBPRO") 
	      //
	      dbselectarea("RANT")
	      dbskip()
	
	   enddo
	
	   // inclui o realizado do periodo atual_____________________________________________________________
	   dbselectarea("RATU")
	   dbgotop()
	   do while ! eof () 
	      if ratu -> a1_coorde <> _cVend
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
	      msunlock("TRBPRO") 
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
	         case mant -> zw_grupo == "0001"
	              TRB_MPA001 := ( TRB_MPA001 + mant -> metas )
	         case mant -> zw_grupo == "0002"     
	              TRB_MPA002 := ( TRB_MPA002 + mant -> metas )
	         case mant -> zw_grupo == "0003"     
	              TRB_MPA003 := ( TRB_MPA003 + mant -> metas ) 
	         case mant -> zw_grupo == "0004"     
	              TRB_MPA003 := ( TRB_MPA003 + mant -> metas ) 
	         case mant -> zw_grupo == "0005"     
	              TRB_MPA005 := ( TRB_MPA005 + mant -> metas )              
	         case mant -> zw_grupo == "0006"          
	              TRB_MPA006 := ( TRB_MPA006 + mant -> metas )
	         case mant -> zw_grupo == "0007"          
	              TRB_MPA007 := ( TRB_MPA007 + mant -> metas )
	
	      endcase        
	      TRB_MPATOT := ( TRB_MPA001 + TRB_MPA002 + TRB_MPA003 + TRB_MPA005 + TRB_MPA006 + TRB_MPA007 )        
	      msunlock("TRBPRO") 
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
	         reclock("TRBPRO", .f. )
	      else
	         reclock("TRBPRO", .t. )
	      endif            
	      TRB_CODROT := _cVend
	      do case
	         case matu -> zw_grupo == "0001"
	              TRB_MPT001 := ( TRB_MPT001 + matu -> metas )
	         case matu -> zw_grupo == "0002"     
	              TRB_MPT002 := ( TRB_MPT002 + matu -> metas )
	         case matu -> zw_grupo == "0003"     
	              TRB_MPT003 := ( TRB_MPT003 + matu -> metas )
	         case matu -> zw_grupo == "0004"     
	              TRB_MPT003 := ( TRB_MPT003 + matu -> metas )
	         case matu -> zw_grupo == "0005"     
	              TRB_MPT005 := ( TRB_MPT005 + matu -> metas )
	         case matu -> zw_grupo == "0006"          
	              TRB_MPT006 := ( TRB_MPT006 + matu -> metas )
	         case matu -> zw_grupo == "0007"          
	              TRB_MPT007 := ( TRB_MPT007 + matu -> metas )
	
	      endcase        
	      TRB_MPTTOT := ( TRB_MPT001 + TRB_MPT002 + TRB_MPT003 + TRB_MPT005 + TRB_MPT006 + TRB_MPT007 )        
			_nTotMeGer += matu -> metas
			
	      msunlock("TRBPRO") 
	      //
	      dbselectarea("MATU")
	      dbskip()               
	
	   enddo      
	
	
	   // inclui as devolucoes do vendedor e grupo_____________________________________________________________
	   dbselectarea("DEV")
	   dbgotop()
	   do while ! eof () 
	      if dev -> a3_cod <> _cVend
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
	
Else //ANALITICO
   
   // inclui registros no arquivo temporario
	dbselectarea("VEN")
	dbgotop()
	do while !eof()
	
	   _cCoor := ven->a3_cod
	   
	   // inclui o realizado do periodo anterior_____________________________________________________________
	   dbselectarea("RANT")
	   dbgotop()
	   do while ! eof () 
	      if rant -> a1_coorde <> _cCoor
	         dbskip()
	         loop
	      endif                                    
	      //
	      dbselectarea("TRBPRO")
	      dbsetorder(1)
	      //20190627
	      //if dbseek(_cCoor+rant->a1_vend )
	      if dbseek(_cCoor+rant->F2_VEND1)
	         reclock("TRBPRO", .f. )
	      else
	         reclock("TRBPRO", .t. )
	      endif            
	      TRB_CODROT := _cCoor
	      //20190627
	      //TRB_CODVEN := rant->a1_vend
	      TRB_CODVEN := rant->F2_VEND1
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
	      msunlock("TRBPRO") 
	      //
	      dbselectarea("RANT")
	      dbskip()               
	
	   enddo      
	   
	
	   // inclui o realizado do periodo atual_____________________________________________________________
	   dbselectarea("RATU")
	   dbgotop()
	   do while ! eof () 
	      if ratu -> a1_coorde <> _cCoor
	         dbskip()
	         loop
	      endif                                    
	      //
	      dbselectarea("TRBPRO")
	      dbsetorder(1)
	      //20190627
	      //if dbseek(_cCoor+ratu->a1_vend)
	      if dbseek(_cCoor+ratu->F2_VEND1)
	         reclock("TRBPRO", .f. )
	      else
	         reclock("TRBPRO", .t. )
	      endif            
	      TRB_CODROT := _cCoor
	      //20190627
	      //TRB_CODVEN := ratu->a1_vend
	      TRB_CODVEN := ratu->F2_VEND1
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
	      msunlock("TRBPRO") 
	      //
	      dbselectarea("RATU")
	      dbskip()               
	
	   enddo      

	
	   // inclui metas periodo anterior_____________________________________________________________
	   dbselectarea("MANT")
	   dbgotop()
	   do while ! eof () 
	      if mant -> a3_cod <> _cCoor
	         dbskip()
	         loop
	      endif                                    
	      //
	      dbselectarea("TRBPRO")
	      dbsetorder(1)
	      if dbseek(_cCoor+mant->zw_vend)
	         reclock("TRBPRO", .f. )
	      else
	         reclock("TRBPRO", .t. )
	      endif            
	      TRB_CODROT := _cCoor
	      TRB_CODVEN := mant->zw_vend
	      do case
	         case mant -> zw_grupo == "0001"
	              TRB_MPA001 := ( TRB_MPA001 + mant -> metas )
	         case mant -> zw_grupo == "0002"     
	              TRB_MPA002 := ( TRB_MPA002 + mant -> metas )
	         case mant -> zw_grupo == "0003"     
	              TRB_MPA003 := ( TRB_MPA003 + mant -> metas ) 
	         case mant -> zw_grupo == "0004"     
	              TRB_MPA003 := ( TRB_MPA003 + mant -> metas ) 
	         case mant -> zw_grupo == "0005"     
	              TRB_MPA005 := ( TRB_MPA005 + mant -> metas )              
	         case mant -> zw_grupo == "0006"          
	              TRB_MPA006 := ( TRB_MPA006 + mant -> metas )
	         case mant -> zw_grupo == "0007"          
	              TRB_MPA007 := ( TRB_MPA007 + mant -> metas )
	
	      endcase        
	      TRB_MPATOT := ( TRB_MPA001 + TRB_MPA002 + TRB_MPA003 + TRB_MPA005 + TRB_MPA006 + TRB_MPA007 )        
	      msunlock("TRBPRO") 
	      //
	      dbselectarea("MANT")
	      dbskip()               
	
	   enddo
	
	   // inclui metas periodo atual_____________________________________________________________
	   dbselectarea("MATU")
	   dbgotop()
	   do while ! eof () 
	      if matu -> a3_cod <> _cCoor
	         dbskip()
	         loop
	      endif                                    
	      //
	      dbselectarea("TRBPRO")
	      dbsetorder(1)
	      if dbseek(_cCoor+matu->zw_vend)
	         reclock("TRBPRO", .f. )
	      else
	         reclock("TRBPRO", .t. )
	      endif            
	      TRB_CODROT := _cCoor
	      TRB_CODVEN := matu->zw_vend
	      do case
	         case matu -> zw_grupo == "0001"
	              TRB_MPT001 := ( TRB_MPT001 + matu -> metas )
	         case matu -> zw_grupo == "0002"     
	              TRB_MPT002 := ( TRB_MPT002 + matu -> metas )
	         case matu -> zw_grupo == "0003"     
	              TRB_MPT003 := ( TRB_MPT003 + matu -> metas )
	         case matu -> zw_grupo == "0004"     
	              TRB_MPT003 := ( TRB_MPT003 + matu -> metas )
	         case matu -> zw_grupo == "0005"     
	              TRB_MPT005 := ( TRB_MPT005 + matu -> metas )
	         case matu -> zw_grupo == "0006"          
	              TRB_MPT006 := ( TRB_MPT006 + matu -> metas )
	         case matu -> zw_grupo == "0007"          
	              TRB_MPT007 := ( TRB_MPT007 + matu -> metas )
	
	      endcase        
	      TRB_MPTTOT := ( TRB_MPT001 + TRB_MPT002 + TRB_MPT003 + TRB_MPT005 + TRB_MPT006 + TRB_MPT007 )        
	      msunlock("TRBPRO") 
	      //
	      dbselectarea("MATU")
	      dbskip()               
	
	   enddo      
	
	
	   // inclui as devolucoes do vendedor e grupo_____________________________________________________________
	   dbselectarea("DEV")
	   dbgotop()
	   do while ! eof () 
	      if dev -> a3_cod <> _cCoor
	         dbskip()
	         loop
	      endif                                    
	      //
	      dbselectarea("TRBPRO")
	      dbsetorder(1)
	      if dbseek(_cCoor+dev->a1_vend)
	         reclock("TRBPRO", .f. )
	      else
	         reclock("TRBPRO", .t. )
	      endif            
	      TRB_CODROT := _cCoor
	      TRB_CODVEN := dev->a1_vend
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
	      msunlock("TRBPRO")
	      //
	      dbselectarea("DEV")
	      dbskip()
	
	   enddo      
	
	
	   dbselectarea("VEN")
	   dbskip()
	
	enddo
	
EndIf

// ------------------------------------------------------------------------------------------------  
// inicio da impressao
// ------------------------------------------------------------------------------------------------

// Inicializa os codigos de caracter Comprimido/Normal da impressora 
nTipo       := IIF(aReturn[4]==1,15,18)
li          := 80
m_pag       := 1
_cCodVen    := "######"
_cCodCor    := "######"
cCancel     := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.

// Cria o cabecalho
//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "         DESCRICAO DO GRUPO                             META ANTERIOR       LITROS ANTERIOR       % PARTIC        --x--       DEVOLUCAO        META ATUAL    %META     LITROS ATUAL   % PARTIC   % ATINGIDO   % CRESC. "
//                                                                                                                                                                     999.99   999.999.999.99     999.99       999.99     999.99                                       
If mv_par08 == 2
   cabec2 := "                                                                                                                                                                                                                          "     
Else
   cabec2 := "     VENDEDOR                                                                                                                                                                                                             "     
EndIf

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

dbselectarea("TRBPRO")
dbGoTop()
Do While !eof()
   
   If mv_par08 == 2 //SINTETICO
	
	   incregua()
	   
	   if li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
	   endif
	   
	   if _Vez == 1
	      @ li, 000 psay "Periodo anterior de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02) + space(90) + "Periodo atual de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04) 
	      li++
	      li++
	      _Vez := 2
	   endif
	   
	   @ li, 000 psay TRB_CODROT + " - " + fBuscaCpo("SA3",1,xFilial("SA3")+TRB_CODROT,"A3_NOME")
	   li++
	
	   reclock("TRBPRO",.f.)
	   TRB_RPTTOT := (TRB_RPTTOT - TRB_DPTTOT)
	   msunlock("TRBPRO")
	   
	   for _ix := 1 to 6
	   
	       if _ix == 1 
	       
	          // diminui as devolucoes
	          reclock("TRBPRO",.f.)
	          TRB_RPT001 := TRB_RPT001 - TRB_DPT001         
	          msunlock("TRBPRO")
	       
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0001","BM_DESC")
	          @ li, 054 psay TRB_MPA001   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA001   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA001/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT001                            picture "@E 99,999.99" // devolucoes do grupo 0001          
	          @ li, 139 psay TRB_MPT001   picture "@E 999,999,999.99"                     // metas periodo atual            
	          @ li, 156 psay round((TRB_MPT001/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total
	          @ li, 165 psay TRB_RPT001   picture "@E 999,999,999.99"                     // litros periodo atual liquido
	          
	          @ li, 184 psay round((TRB_RPT001/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT001/TRB_MPT001)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT001/TRB_RPA001)*100,2)  picture "@E 9999.99"   // percentual de crescimento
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0002","BM_DESC")
	          @ li, 054 psay TRB_MPA002   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA002   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA002/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT002                            picture "@E 99,999.99" // devolucoes do grupo 0002                    
	          @ li, 139 psay TRB_MPT002   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT002/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT002   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT002/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT002/TRB_MPT002)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT002/TRB_RPA002)*100,2)  picture "@E 9999.99"   // percentual de crescimento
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay alltrim(fBuscaCpo("SBM",1,xFilial("SBM")+"0003","BM_DESC")) + " + SECA "
	          @ li, 054 psay TRB_MPA003   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA003   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA003/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT003                            picture "@E 99,999.99" // devolucoes do grupo 0001                    
	          @ li, 139 psay TRB_MPT003   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT003/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT003   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT003/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT003/TRB_MPT003)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT003/TRB_RPA003)*100,2)  picture "@E 9999.99"   // percentual de crescimento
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0005","BM_DESC")
	          @ li, 054 psay TRB_MPA005   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA005   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA005/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT005                            picture "@E 99,999.99" // devolucoes do grupo 0006
	          @ li, 139 psay TRB_MPT005   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT005/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT005   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT005/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT005/TRB_MPT005)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT005/TRB_RPA005)*100,2)  picture "@E 9999.99"   // percentual de crescimento
	          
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0006","BM_DESC")
	          @ li, 054 psay TRB_MPA006   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA006   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA006/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT006                            picture "@E 99,999.99" // devolucoes do grupo 0006
	          @ li, 139 psay TRB_MPT006   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT006/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT006   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT006/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT006/TRB_MPT006)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT006/TRB_RPA006)*100,2)  picture "@E 9999.99"   // percentual de crescimento
	          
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0007","BM_DESC")
	          @ li, 054 psay TRB_MPA007   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA007   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA007/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT007                            picture "@E 99,999.99" // devolucoes do grupo 0007
	          @ li, 139 psay TRB_MPT007   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT007/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT007   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT007/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT007/TRB_MPT007)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT007/TRB_RPA007)*100,2)  picture "@E 9999.99"   // percentual de crescimento
	          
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
	   @ li, 054 psay TRB_MPATOT                            picture "@E 999,999,999.99"     // total meta anterior
	   @ li, 077 psay TRB_RPATOT                            picture "@E 999,999,999.99"     // total litros anterior
	   @ li, 126 psay TRB_DPTTOT                            picture "@E 99,999.99"          // total das devolucoes
	   @ li, 139 psay TRB_MPTTOT                            picture "@E 999,999,999.99"     // total meta atual
	   @ li, 156 psay round((TRB_MPTTOT/_nTotMeGer)*100,2)  picture "@E 999.99"
	   @ li, 165 psay TRB_RPTTOT                            picture "@E 999,999,999.99"     // total litros atual
	   @ li, 197 psay round((TRB_RPTTOT/TRB_MPTTOT)*100,2)  picture "@E 999.99"             // percentual atingido
	   @ li, 208 psay round((TRB_RPTTOT/TRB_RPATOT)*100,2)  picture "@E 9999.99"            // percentual crescimento 
	        
	   li++
	   li++
	   if li > 58
	      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
		endif
	    
	   dbselectarea("TRBPRO")
	   dbskip()
	   
	Else //ANALITICO
	
	   incregua()
	   if li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
	   endif
	   
	   if _Vez == 1
	      @ li, 000 psay "Periodo anterior de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02) + space(90) + "Periodo atual de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04) 
	      li++
	      li++
	      _Vez := 2
	   endif
	   
	   //quebra por coordenador
	   If _cCodCor <> trbpro->trb_codrot
		   @ li, 000 psay ALLTRIM(TRB_CODROT) + " - " + ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+TRB_CODROT,"A3_NOME"))
		   li++
		   @ li, 000 psay __PrtThinLine()
		   li++
		   _cCodCor := trbpro->trb_codrot
	   EndIf
	   
	   //quebra por vendedor
	   If _cCodVen <> trbpro->trb_codven
	      li++
	      @ li, 005 Psay ALLTRIM(trbpro->trb_codven)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+trbpro->trb_codven,"A3_NOME"))
	      li++
	      @ li,000 Psay Replicate("=",220)
	      li++
	      _cCodVen := trbpro->trb_codven
	   EndIf
	
	   reclock("TRBPRO",.f.)
	   TRB_RPTTOT := (TRB_RPTTOT - TRB_DPTTOT)
	   msunlock("TRBPRO")
	   
	   for _ix := 1 to 6
	       
	       if _ix == 1 
	       
	          // diminui as devolucoes
	          reclock("TRBPRO",.f.)
	          TRB_RPT001 := TRB_RPT001 - TRB_DPT001         
	          msunlock("TRBPRO")
	       
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0001","BM_DESC")
	          @ li, 054 psay TRB_MPA001   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA001   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA001/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT001                            picture "@E 99,999.99" // devolucoes do grupo 0001          
	          @ li, 139 psay TRB_MPT001   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT001/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT001   picture "@E 999,999,999.99"                     // litros periodo atual liquido
	          
	          @ li, 184 psay round((TRB_RPT001/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT001/TRB_MPT001)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT001/TRB_RPA001)*100,2)  picture "@E 9999.99"   // percentual de crescimento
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0002","BM_DESC")
	          @ li, 054 psay TRB_MPA002   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA002   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA002/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT002                            picture "@E 99,999.99" // devolucoes do grupo 0002                    
	          @ li, 139 psay TRB_MPT002   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT002/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT002   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT002/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT002/TRB_MPT002)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT002/TRB_RPA002)*100,2)  picture "@E 9999.99"   // percentual de crescimento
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay alltrim(fBuscaCpo("SBM",1,xFilial("SBM")+"0003","BM_DESC")) + " + SECA "
	          @ li, 054 psay TRB_MPA003   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA003   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA003/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT003                            picture "@E 99,999.99" // devolucoes do grupo 0001                    
	          @ li, 139 psay TRB_MPT003   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT003/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT003   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT003/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT003/TRB_MPT003)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT003/TRB_RPA003)*100,2)  picture "@E 9999.99"   // percentual de crescimento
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0005","BM_DESC")
	          @ li, 054 psay TRB_MPA005   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA005   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA005/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT005                            picture "@E 99,999.99" // devolucoes do grupo 0006
	          @ li, 139 psay TRB_MPT005   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT005/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT005   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT005/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT005/TRB_MPT005)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT005/TRB_RPA005)*100,2)  picture "@E 9999.99"   // percentual de crescimento
	          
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0006","BM_DESC")
	          @ li, 054 psay TRB_MPA006   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA006   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA006/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT006                            picture "@E 99,999.99" // devolucoes do grupo 0006
	          @ li, 139 psay TRB_MPT006   picture "@E 999,999,999.99"                     // metas periodo atual     
 	          @ li, 156 psay round((TRB_MPT006/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total
	          @ li, 165 psay TRB_RPT006   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT006/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT006/TRB_MPT006)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT006/TRB_RPA006)*100,2)  picture "@E 9999.99"   // percentual de crescimento
	          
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
	          msunlock("TRBPRO")
	
	          @ li, 009 psay fBuscaCpo("SBM",1,xFilial("SBM")+"0007","BM_DESC")
	          @ li, 054 psay TRB_MPA007   picture "@E 999,999,999.99"                     // metas periodo anterior 
	          @ li, 077 psay TRB_RPA007   picture "@E 999,999,999.99"                     // litros periodo anterior
	          @ li, 098 psay round((TRB_RPA007/TRB_RPATOT)*100,2)  picture "@E 999.99"    // % participacao periodo anterior
	          @ li, 126 psay TRB_DPT007                            picture "@E 99,999.99" // devolucoes do grupo 0007
	          @ li, 139 psay TRB_MPT007   picture "@E 999,999,999.99"                     // metas periodo atual     
	          @ li, 156 psay round((TRB_MPT007/TRB_MPTTOT)*100,2)  picture "@E 999.99"    // % participacao da meta sobre a meta total	          
	          @ li, 165 psay TRB_RPT007   picture "@E 999,999,999.99"                     // litros periodo atual
	          @ li, 184 psay round((TRB_RPT007/TRB_RPTTOT)*100,2)  picture "@E 999.99"    // % participacao periodo atual
	          @ li, 197 psay round((TRB_RPT007/TRB_MPT007)*100,2)  picture "@E 999.99"    // percentual atingido
	          @ li, 208 psay round((TRB_RPT007/TRB_RPA007)*100,2)  picture "@E 9999.99"   // percentual de crescimento
	          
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
	   @ li, 054 psay TRB_MPATOT                            picture "@E 999,999,999.99"     // total meta anterior
	   @ li, 077 psay TRB_RPATOT                            picture "@E 999,999,999.99"     // total litros anterior
	   @ li, 126 psay TRB_DPTTOT                            picture "@E 99,999.99"          // total das devolucoes
	   @ li, 139 psay TRB_MPTTOT                            picture "@E 999,999,999.99"     // total meta atual
	   @ li, 156 psay round((TRB_MPTTOT/_nTotMeGer)*100,2)  picture "@E 999.99"
	   @ li, 165 psay TRB_RPTTOT                            picture "@E 999,999,999.99"     // total litros atual
	   @ li, 197 psay round((TRB_RPTTOT/TRB_MPTTOT)*100,2)  picture "@E 999.99"             // percentual atingido
	   @ li, 208 psay round((TRB_RPTTOT/TRB_RPATOT)*100,2)  picture "@E 9999.99"            // percentual crescimento 
	        
	   li++
	   li++
	   if li > 58
	      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
		endif
	    
	   dbselectarea("TRBPRO")
	   dbskip()
	   
	EndIf
	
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
@ li, 054 psay _nTMant001                                picture "@E 999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant001                                picture "@E 999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant001/_nTlantGER)*100,2)      picture "@E 999.99" 

@ li, 126 psay _nTdatu001                                picture "@E 99,999.99"          // totais das devolucoes do grupo 0001
@ li, 139 psay _nTMatu001                                picture "@E 999,999,999.99"     // totais metas  periodo atual
@ li, 156 psay round((_nTMatu001/_nTMatuGer)*100,2)      picture "@E 999.99"    // % participacao da meta sobre a meta total
@ li, 165 psay _nTlatu001                                picture "@E 999,999,999.99"     // totais litros periodo atual
@ li, 184 psay round((_nTlatu001/_nTlatuGER)*100,2)      picture "@E 999.99"
@ li, 197 psay round((_nTlatu001/_nTMatu001)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatu001/_nTlant001)*100,2)      picture "@E 9999.99"
li++
@ li, 009 psay "TAKE HOME"
@ li, 054 psay _nTMant002                                picture "@E 999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant002                                picture "@E 999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant002/_nTlantGER)*100,2)      picture "@E 999.99" 

@ li, 126 psay _nTdatu002                                picture "@E 99,999.99"          // totais das devolucoes do grupo 0002
@ li, 139 psay _nTMatu002                                picture "@E 999,999,999.99"     // totais metas  periodo atual
@ li, 156 psay round((_nTMatu002/_nTMatuGer)*100,2)      picture "@E 999.99"    // % participacao da meta sobre a meta total
@ li, 165 psay _nTlatu002                                picture "@E 999,999,999.99"     // totais litros periodo atual
@ li, 184 psay round((_nTlatu002/_nTlatuGER)*100,2)      picture "@E 999.99"
@ li, 197 psay round((_nTlatu002/_nTMatu002)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatu002/_nTlant002)*100,2)      picture "@E 9999.99"
li++
@ li, 009 psay "SCOOPING + SECA"
@ li, 054 psay _nTMant003                                picture "@E 999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant003                                picture "@E 999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant003/_nTlantGER)*100,2)      picture "@E 999.99" 
@ li, 126 psay _nTdatu003                                picture "@E 99,999.99"          // totais das devolucoes do grupo 0003
@ li, 139 psay _nTMatu003                                picture "@E 999,999,999.99"     // totais metas  periodo atual
@ li, 156 psay round((_nTMatu003/_nTMatuGer)*100,2)      picture "@E 999.99"    // % participacao da meta sobre a meta total
@ li, 165 psay _nTlatu003                                picture "@E 999,999,999.99"     // totais litros periodo atual
@ li, 184 psay round((_nTlatu003/_nTlatuGER)*100,2)      picture "@E 999.99"
@ li, 197 psay round((_nTlatu003/_nTMatu003)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatu003/_nTlant003)*100,2)      picture "@E 9999.99"
li++
@ li, 009 psay "KARO"
@ li, 054 psay _nTMant005                                picture "@E 999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant005                                picture "@E 999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant005/_nTlantGER)*100,2)      picture "@E 999.99" 
@ li, 126 psay _nTdatu005                                picture "@E 99,999.99"          // totais das devolucoes do grupo 0005
@ li, 139 psay _nTMatu005                                picture "@E 999,999,999.99"     // totais metas  periodo atual
@ li, 156 psay round((_nTMatu005/_nTMatuGer)*100,2)      picture "@E 999.99"    // % participacao da meta sobre a meta total
@ li, 165 psay _nTlatu005                                picture "@E 999,999,999.99"     // totais litros periodo atual
@ li, 184 psay round((_nTlatu005/_nTlatuGER)*100,2)      picture "@E 999.99"
@ li, 197 psay round((_nTlatu005/_nTMatu005)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatu005/_nTlant005)*100,2)      picture "@E 9999.99"
li++
@ li, 009 psay "CARTE DOR"
@ li, 054 psay _nTMant006                                picture "@E 999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant006                                picture "@E 999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant006/_nTlantGER)*100,2)      picture "@E 999.99" 
@ li, 126 psay _nTdatu006                                picture "@E 99,999.99"          // totais das devolucoes do grupo 0006
@ li, 139 psay _nTMatu006                                picture "@E 999,999,999.99"     // totais metas  periodo atual
@ li, 156 psay round((_nTMatu006/_nTMatuGer)*100,2)      picture "@E 999.99"    // % participacao da meta sobre a meta total
@ li, 165 psay _nTlatu006                                picture "@E 999,999,999.99"     // totais litros periodo atual
@ li, 184 psay round((_nTlatu006/_nTlatuGER)*100,2)      picture "@E 999.99"
@ li, 197 psay round((_nTlatu006/_nTMatu006)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatu006/_nTlant006)*100,2)      picture "@E 9999.99"
li++
@ li, 009 psay "MULTIPACK"
@ li, 054 psay _nTMant007                                picture "@E 999,999,999.99"     // totais metas  periodo anteror
@ li, 077 psay _nTlant007                                picture "@E 999,999,999.99"     // totais litros periodo anterior
@ li, 098 psay round((_nTlant007/_nTlantGER)*100,2)      picture "@E 999.99" 
@ li, 126 psay _nTdatu007                                picture "@E 99,999.99"          // totais das devolucoes do grupo 0007
@ li, 139 psay _nTMatu007                                picture "@E 999,999,999.99"     // totais metas  periodo atual
@ li, 156 psay round((_nTMatu007/_nTMatuGer)*100,2)      picture "@E 999.99"    // % participacao da meta sobre a meta total
@ li, 165 psay _nTlatu007                                picture "@E 999,999,999.99"     // totais litros periodo atual
@ li, 184 psay round((_nTlatu007/_nTlatuGER)*100,2)      picture "@E 999.99"
@ li, 197 psay round((_nTlatu007/_nTMatu007)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatu007/_nTlant007)*100,2)      picture "@E 9999.99"
li++
@ li, 009 psay "Total -->"
@ li, 054 psay _nTMantGER                                picture "@E 999,999,999.99"     // totais de meta anterior
@ li, 077 psay _nTlantGER                                picture "@E 999,999,999.99"     // totais de litros anterior 
@ li, 126 psay _nTdatuGER                                picture "@E 99,999.99"          // totais de devolucao 
@ li, 139 psay _nTMatuGER                                picture "@E 999,999,999.99"     // totais de meta atual 
@ li, 165 psay _nTlatuGER                                picture "@E 999,999,999.99"     // totais de litros atual
@ li, 197 psay round((_nTlatuGER/_nTMatuGER)*100,2)      picture "@E 999.99"
@ li, 208 psay round((_nTlatuGER/_nTlantGER)*100,2)      picture "@E 9999.99" 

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
/*Static Function _ValidPerg()

aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Periodo Anter.  de ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Periodo Anter. ate ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Periodo Atual   de ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Periodo Atual  ate ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Coordenador     de ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06","Coordenador    ate ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07","Litros/Reais       ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Litros","","","","","","","","","","","","","","","","","","","","","","","","",""})
//AADD(aRegs,{cPerg,"07","Litros/Reais       ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Litros","","","","","Reais","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Modelo do Relatorio?","","","mv_ch8","N",01,0,0,"C","","mv_par08","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})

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
		MsUnlock("SX1")
	Endif
Next

Return              
*/
