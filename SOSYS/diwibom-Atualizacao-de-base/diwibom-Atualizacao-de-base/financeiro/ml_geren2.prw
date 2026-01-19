#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ ML_GEREN ณ Autor ณ Eleandro Casagrande   ณ Data ณ Jan/2006 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Relatorio Gerencial Divibom                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUtilizacaoณ Especifico para Divibom                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤdeฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ml_gere2()

cString  := "SBM"
titulo   := "Relatorio Gerencial Divibom"
cDesc1   := "Este programa ira emitir relatorio gerencial por vendedor conforme "
cDesc2   := "os parametros estabelecidos                                        "
cDesc3   := "Especifico para a distribuidora Divibom."
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg    := "MLGERE"
nTipo    := 0
cCancel  := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText    := " "
cbcont   :=0
cbtext   := space(10)
li       := 80
m_pag    :=1
nomeprog := wnrel   :="ML_GEREN"
nLastKey := 0

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

titulo := "Relatorio Gerencial Divibom"

//Envia controle para a funcao SETPRINT
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
   Return
Endif            
_qtddias := (mv_par04 - mv_par03 )
//alert(_qtddias) // se a diferenca de dias entre as data for maior que 31 a mascara sera sem decimais
if substr(dtos(mv_par03),5,2)  == substr(dtos(mv_par04),5,2)
   cMesAnoI := substr(dtos(mv_par03),5,2) + left(dtos(mv_par03),4)   
   cMesAnoF := substr(dtos(mv_par04),5,2) + left(dtos(mv_par04),4)   
   
   cMesAnoI2 := substr(dtos(mv_par03),5,2) + left(dtos(mv_par03),4)   
   cMesAnoF2 := substr(dtos(mv_par04),5,2) + left(dtos(mv_par04),4)   
   
else
   cMesAnoI := substr(dtos(mv_par03),5,2) + left(dtos(mv_par03),4)   
   cMesAnoF := "12" + left(dtos(mv_par03),4)   
   
   cMesAnoI2 := "01" + left(dtos(mv_par04),4)   
   cMesAnoF2 := substr(dtos(mv_par04),5,2) + left(dtos(mv_par04),4)   
endif
//alert(cmesanoi + " "  + cmesanof)                                      
//alert(cmesanoi2 + " "  + cmesanof2)                                      

//----------------------  
// Processa querys 
Processa({|| ApenDB() })
                        

//----------------------------------
// Gera arquivo temporario e imprime
RptStatus({|| RptDetail() })


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_GEREN  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณQuerys                                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function ApenDB()

Local nPot := IIF(mv_par08==1,mv_par09,NIL)
Local _cPot := NIL

If nPot != NIL
   If nPot == 1
      _cPot := "A"
   ElseIf nPot == 2
      _cPot := "B"
   ElseIf nPot == 3
      _cPot := "C"
   ElseIf nPot == 4
      _cPot := "D"
   Else
      _cPot := "E"
   EndIf
   
EndIf

// vendedores 
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A3.A3_NOME "
cQuery += "   FROM "+RetSQLName("SA3")+" A3 "
cQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND A3.A3_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += " ORDER BY A3.A3_COD"
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"VEN",.f.,.f.)      

DbSelectArea("VEN")


// objetivos
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A3.A3_NOME, "
cQuery += "        ZN.ZN_MESANO, "
cQuery += "        ZN.ZN_GRUPO, "
cQuery += "        SUM(ZN.ZN_TOTAL) AS META "
cQuery += "   FROM "+RetSQLName("SA3")+" A3, "
cQuery += "        "+RetSQLName("SZN")+" ZN  "
cQuery += "  WHERE A3.A3_FILIAL  = '" + xfilial("SA3") + "' "
cQuery += "    AND ZN.ZN_FILIAL  = '" + xfilial("SZN") + "' "
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND ZN.D_E_L_E_T_ = '' "
cQuery += "    AND ZN.ZN_VENDE   = A3.A3_COD "
cQuery += "    AND ZN.ZN_GRUPO BETWEEN '0001' AND '0007' "
cQuery += "    AND ZN.ZN_VENDE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "    AND (( ZN.ZN_MESANO BETWEEN '" + cMesAnoI + "' AND '" + cMesAnoF + "') OR "
cQuery += "         ( ZN.ZN_MESANO BETWEEN '" + cMesAnoI2 + "' AND '" + cMesAnoF2 + "')) "
cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          A3.A3_NOME, "
cQuery += "          ZN.ZN_MESANO, "
cQuery += "          ZN.ZN_GRUPO "
cQuery += " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"MET",.f.,.f.)

DbSelectArea("MET")


// numero de clientes do vendedor por potencial
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A1.A1_POTENCI, "
cQuery += "        COUNT(A1.A1_POTENCI) AS NRCLI "
cQuery += "   FROM "+RetSQLName("SA1")+" A1, "
cQuery += "        "+RetSQLName("SA3")+" A3  "
cQuery += "  WHERE A1.A1_FILIAL   = '" + xfilial("SA1") + "' "
cQuery += "    AND A3.A3_FILIAL   = '" + xfilial("SA3") + "' "
cQuery += "    AND A1.D_E_L_E_T_  = '' "
cQuery += "    AND A3.D_E_L_E_T_  = '' "
cQuery += "    AND A1.A1_VEND     = A3.A3_COD "
cQuery += "    AND A1.A1_VEND BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "    AND (A1.A1_POSFREG = 'S' "
cQuery += "    AND A1.A1_DTCAD    <= '"+dtos(MV_PAR04)+"' "
cQuery += "     OR A1.A1_POSFREG  = 'N' "
cQuery += "    AND A1.A1_DTCANC   > '"+dtos(MV_PAR04) + "' ) "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          A1.A1_POTENCI "
cQuery += " ORDER BY A3.A3_COD, "
cQuery += "          A1.A1_POTENCI "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"NRC",.f.,.f.)

DbSelectArea("NRC")



// numero de conservadoras do vendedor
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        A1.A1_COD, "
cQuery += "        A1.A1_LOJA, "
cQuery += "        COUNT(T9.T9_CLIENTE) AS TOTCONS "
cQuery += "   FROM "+RetSqlName("SA3")+" A3, "
cQuery += "        "+RetSqlName("ST9")+" T9, "
cQuery += "        "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery += "    AND T9.T9_FILIAL  = '"+XFILIAL("ST9")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND T9.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND T9.T9_CLIENTE = A1.A1_COD  "
cQuery += "    AND T9.T9_LOJACLI = A1.A1_LOJA "  
cQuery += "    AND A1.A1_VEND    = A3.A3_COD "  
cQuery += "    AND T9.T9_CODFAMI = '000100' "   // familia das conservadoras 
cQuery += "    AND T9.T9_CLIENTE <> '001839' "  // cliente <> divibom
cQuery += "    AND T9.T9_SITBEM  = 'A' "        // situacao do bem Ativo
cQuery += "    AND A1.A1_POSFREG = 'S' "        // situacao do cliente Ativo
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          A1.A1_COD, "
cQuery += "          A1.A1_LOJA "
cQuery += " ORDER BY A3.A3_COD, "
cQuery += "          A1.A1_COD, "
cQuery += "          A1.A1_LOJA "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"NCO",.f.,.f.)      

DbSelectArea("NCO")


// clientes que nao compram no periodo selecionado
_dData := (ddatabase - mv_par05)
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        COUNT(A1.A1_COD) AS NCOMPRA "
cQuery += "   FROM "+RetSqlName("SA3")+" A3, "
cQuery += "        "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.A1_VEND    = A3.A3_COD "  
//cQuery := cQuery + "   AND A1.A1_ULTCOM >= '" + dtos(MV_PAR03) + "' "
//cQuery := cQuery + "   AND A1.A1_ULTCOM <= '" + dtos(MV_PAR04) + "' "
cQuery += "    AND A1.A1_ULTCOM  <= '" + dtos(_dData) + "' "
cQuery += "    AND A1.A1_ULTCOM  <> '' "
cQuery += "    AND A1.A1_POSFREG = 'S' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += " GROUP BY A3.A3_COD "
cQuery += " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"CPR",.f.,.f.)      

DbSelectArea("CPR")


// indenizacoes pagas
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        SUM(ZD.ZD_VALOR) AS VLRIND "
cQuery += "   FROM "+RetSqlName("SA3")+" A3, "
cQuery += "        "+RetSqlName("SZB")+" ZB, "
cQuery += "        "+RetSqlName("SZD")+" ZD, "
cQuery += "        "+RetSqlName("SA1")+" A1 "
cQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery += "    AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "  
cQuery += "    AND ZD.ZD_FILIAL  = '"+XFILIAL("SZD")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND ZB.D_E_L_E_T_ = '' "
cQuery += "    AND ZD.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.A1_COD     = ZD.ZD_CLIENTE "  
cQuery += "    AND A1.A1_LOJA    = ZD.ZD_LOJA "  
cQuery += "    AND A1.A1_VEND    = A3.A3_COD " 
cQuery += "    AND ZB.ZB_CODIGO  = ZD.ZD_CODIGO "  
cQuery += "    AND ZB.ZB_MOTIND BETWEEN '001' AND '005' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "    AND ZD.ZD_DTPGIND BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += " GROUP BY A3.A3_COD "
cQuery += " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"IND",.f.,.f.)      

DbSelectArea("IND")


// indenizacoes por nota de devolucao
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        SUM(D1.D1_TOTAL) AS VLRIND "
cQuery += "   FROM "+RetSqlName("SA3")+" A3, "
cQuery += "        "+RetSqlName("SD1")+" D1, "
cQuery += "        "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery += "    AND A1.A1_VEND    = A3.A3_COD "
cQuery += "    AND D1.D1_TIPO    = 'D' "
cQuery += "    AND D1.D1_TES     = '025' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += " GROUP BY A3.A3_COD "
cQuery += " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"INDD",.f.,.f.)      

DbSelectArea("INDD")


// devolucoes
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        D1.D1_GRUPO, "
cQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
cQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
cQuery += "   FROM "+RetSqlName("SA3")+" A3, "
cQuery += "        "+RetSqlName("SD1")+" D1, "
cQuery += "        "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery += "    AND A1.A1_VEND    = A3.A3_COD "
cQuery += "    AND D1.D1_TIPO    = 'D' "
cQuery += "    AND D1.D1_TES     = '005' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          D1.D1_GRUPO "
cQuery += " ORDER BY A3.A3_COD, "
cQuery += "          D1.D1_GRUPO "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.f.,.f.)      

DbSelectArea("DEV")


// realizado
cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
cQuery += "        D2.D2_GRUPO, "
cQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "
cQuery += "        SUM(D2.D2_TOTAL) AS VALOR "
cQuery += "   FROM "+RetSqlName("SD2")+" D2, "
cQuery += "        "+RetSqlName("SB1")+" B1, "
cQuery += "        "+RetSqlName("SA1")+" A1, "
cQuery += "        "+RetSqlName("SF4")+" F4 "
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
cQuery += "    AND F4.F4_CALCLIT = 'S' "    
if mv_par07 == 2
   // venda liquida
   cQuery += "    AND D2.D2_QTDEDEV = 0 "     // apenas o que foi realmente vendido
endif   
cQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
cQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
cQuery += " GROUP BY A1.A1_VEND, "
cQuery += "       D2.D2_GRUPO "
cQuery += " ORDER BY A1.A1_VEND, "
cQuery += "       D2.D2_GRUPO "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"REA",.f.,.f.)

DbSelectArea("REA")


// Numero de visitas e pedidos atendidos
cQuery := ""
cQuery += " SELECT ZX.ZX_VEND, "
cQuery += "        SUM(ZX_CLIVIS) AS QTVIS, "
cQuery += "        SUM(ZX_CLIATE) AS QTPED "
cQuery += "   FROM "+RetSqlName("SZX")+" ZX "
cQuery += "  WHERE ZX.ZX_FILIAL  = '" + xFilial("SZX") + "' "
cQuery += "    AND ZX.D_E_L_E_T_ = '' "
cQuery += "    AND ZX.ZX_VEND BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "    AND ZX.ZX_DATA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' "
cQuery += " GROUP BY ZX.ZX_VEND "
cQuery += " ORDER BY ZX.ZX_VEND "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"VIS",.f.,.f.)      

DbSelectArea("VIS")


// numero de clientes abertos no periodo
cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
cQuery += "        COUNT(A1.A1_COD) AS ABERTO "
cQuery += "   FROM "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "    AND A1.A1_DTCAD BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
cQuery += "    AND A1.A1_DTCANC  = '' "
cQuery += " GROUP BY A1.A1_VEND "
cQuery += " ORDER BY A1.A1_VEND "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"ABE",.f.,.f.)      

DbSelectArea("ABE")


// numero de clientes fechados no periodo
cQuery := ""
cQuery += " SELECT A1.A1_VEND, "
cQuery += "        COUNT(A1.A1_COD) AS FECHADO "
cQuery += "   FROM "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A1.A1_FILIAL  = '" + xfilial("SA1") + "' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
If _cPot != NIL
   cQuery += "    AND A1.A1_POTENCI = '"+_cPot+"'"
EndIf
cQuery += "    AND A1.A1_VEND BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "    AND A1.A1_DTCANC BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
cQuery += " GROUP BY A1.A1_VEND "
cQuery += " ORDER BY A1.A1_VEND "
cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"FEC",.f.,.f.)      

DbSelectArea("FEC")

RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_GEREN  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function rptdetail()

//------------------------
// Cria arquivo temporario 
aCampos := {}

AADD(aCampos,{"TRB_CODROT" ,"C",03,0})     // Codigo da rota
AADD(aCampos,{"TRB_OBJ001" ,"N",12,2})     // Objetivo do grupo 0001
AADD(aCampos,{"TRB_OBJ002" ,"N",12,2})     // Objetivo do grupo 0002
AADD(aCampos,{"TRB_OBJ003" ,"N",12,2})     // Objetivo do grupo 0003
AADD(aCampos,{"TRB_OBJ006" ,"N",12,2})     // Objetivo do grupo 0006
AADD(aCampos,{"TRB_OBJTOT" ,"N",12,2})     // Total dos objetivos
//
AADD(aCampos,{"TRB_REA001" ,"N",12,2})     // Realizado do grupo 0001 Qtde
AADD(aCampos,{"TRB_REA002" ,"N",12,2})     // Realizado do grupo 0002 Qtde
AADD(aCampos,{"TRB_REA003" ,"N",12,2})     // Realizado do grupo 0003 Qtde
AADD(aCampos,{"TRB_REA006" ,"N",12,2})     // Realizado do grupo 0006 Qtde
AADD(aCampos,{"TRB_REATOT" ,"N",12,2})     // Total do realizado Qtde
AADD(aCampos,{"TRB_VLRTOT" ,"N",12,2})     // Total do realizado Valor
//
AADD(aCampos,{"TRB_VAR001" ,"N",07,2})     // Variacao do grupo 0001
AADD(aCampos,{"TRB_VAR002" ,"N",07,2})     // Variacao do grupo 0002
AADD(aCampos,{"TRB_VAR003" ,"N",07,2})     // Variacao do grupo 0003
AADD(aCampos,{"TRB_VAR006" ,"N",07,2})     // Variacao do grupo 0006
AADD(aCampos,{"TRB_VARTOT" ,"N",07,2})     // Total da variacao
//                      
AADD(aCampos,{"TRB_POTENA" ,"N",12,2})     // Clientes com potencial A
AADD(aCampos,{"TRB_POTENB" ,"N",12,2})     // Clientes com potencial B
AADD(aCampos,{"TRB_POTENC" ,"N",12,2})     // Clientes com potencial C
AADD(aCampos,{"TRB_POTEND" ,"N",12,2})     // Clientes com potencial D
AADD(aCampos,{"TRB_POTENE" ,"N",12,2})     // Clientes com potencial E
AADD(aCampos,{"TRB_POTTOT" ,"N",12,2})     // Total do potencial
//
AADD(aCampos,{"TRB_NRCONS" ,"N",12,2})     // Numero de conservadoras
AADD(aCampos,{"TRB_PECONS" ,"N",06,2})     // Percentual 
//
AADD(aCampos,{"TRB_FTCONS" ,"N",12,2})     // Faturamento da conservadora
// 
AADD(aCampos,{"TRB_CLSCOM" ,"N",12,2})     // Clientes sem comprar
AADD(aCampos,{"TRB_PESCOM" ,"N",06,2})     // Percentual
//
AADD(aCampos,{"TRB_VLRIND" ,"N",12,2})     // Valor da indenizacao
AADD(aCampos,{"TRB_PERIND" ,"N",06,2})     // Percentual da indenizacao
//
AADD(aCampos,{"TRB_VLRDEV" ,"N",12,2})     // Valor da Devolucao
AADD(aCampos,{"TRB_PERDEV" ,"N",06,2})     // Percentual            
//
AADD(aCampos,{"TRB_NRVISI" ,"N",06,0})     // Numero de visitas 
AADD(aCampos,{"TRB_NRPEDI" ,"N",06,0})     // Numero de pedidos     
// 
AADD(aCampos,{"TRB_ABERTO" ,"N",06,0})     // Numero de clientes abertos
AADD(aCampos,{"TRB_FECHAD" ,"N",06,0})     // Numero de clientes fechados

cAlias  := "TRBPRO"
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)
IndRegua("TRBPRO",cArqTrb,"TRB_CODROT")

// --------------------------------------
// inclui registros no arquivo temporario
dbselectarea("VEN")
dbgotop()
do while ! eof ()

   _cVend := ven -> a3_cod
   
   // inclui os objetivos/metas do vendedor_____________________________________________________________________
   dbselectarea("MET")
   dbgotop()
   do while ! eof () 
      if met -> a3_cod <> _cVend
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
         case met -> zn_grupo == "0001"
              TRB_OBJ001 := ( TRB_OBJ001 + met -> meta )
         case met -> zn_grupo == "0002"     
              TRB_OBJ002 := ( TRB_OBJ002 + met -> meta )
         case met -> zn_grupo == "0003"     
              TRB_OBJ003 := ( TRB_OBJ003 + met -> meta )
         case met -> zn_grupo == "0004"     
              TRB_OBJ003 := ( TRB_OBJ003 + met -> meta )
         case met -> zn_grupo == "0005"     
              TRB_OBJ003 := ( TRB_OBJ003 + met -> meta )
         case met -> zn_grupo == "0006"          
              TRB_OBJ006 := ( TRB_OBJ006 + met -> meta )
         case met -> zn_grupo == "0007"          
              TRB_OBJ001 := ( TRB_OBJ001 + met -> meta )
      endcase        
      TRB_OBJTOT := ( TRB_OBJ001 + TRB_OBJ002 + TRB_OBJ003 + TRB_OBJ006 )        
      msunlock() 
      //
      dbselectarea("MET")
      dbskip()               

   enddo      
   

   // inclui o realizado do vendedor_____________________________________________________________________
   dbselectarea("REA")
   dbgotop()
   do while ! eof ()       
   
      if rea -> a1_vend <> _cVend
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
         case rea -> d2_grupo == "0001"
              if mv_par06 == 1      // litros
                 TRB_REA001 := ( TRB_REA001 + rea -> litros )
                 // inclui a variacao
                 TRB_VAR001 := ( TRB_REA001 / TRB_OBJ001 ) * 100
              elseif mv_par06 == 2  // valor
                 TRB_REA001 := ( TRB_REA001 + rea -> valor )                            
              endif   
              
         case rea -> d2_grupo == "0002"     
              if mv_par06 == 1      // litros
                 TRB_REA002 := ( TRB_REA002 + rea -> litros )
                 // inclui a variacao
                 TRB_VAR002 := ( TRB_REA002 / TRB_OBJ002 ) * 100
              elseif mv_par06 == 2  // valor
                 TRB_REA002 := ( TRB_REA002 + rea -> valor )
              endif                 
              
         case rea -> d2_grupo == "0003"     
              if mv_par06 == 1      // litros
                 TRB_REA003 := ( TRB_REA003 + rea -> litros )
                 // inclui a variacao
                 TRB_VAR003 := ( TRB_REA003 / TRB_OBJ003 ) * 100
              elseif mv_par06 == 2  // valor
                 TRB_REA003 := ( TRB_REA003 + rea -> valor )
              endif                    
              
         case rea -> d2_grupo == "0004"     

              if mv_par06 == 2 // valor
                 TRB_REA003 := ( TRB_REA003 + rea -> valor )
              endif   

         case rea -> d2_grupo == "0005"     

              if mv_par06 == 1      // litros
                 TRB_REA003 := ( TRB_REA003 + rea -> litros )
              elseif mv_par06 == 2 // valor
                 TRB_REA003 := ( TRB_REA003 + rea -> valor )
              endif   

         case rea -> d2_grupo == "0006"          
              if mv_par06 == 1      // litros
                 TRB_REA006 := ( TRB_REA006 + rea -> litros )
                 // inclui a variacao
                 TRB_VAR006 := ( TRB_REA006 / TRB_OBJ006 ) * 100
              elseif mv_par06 == 2  // valor
                 TRB_REA006 := ( TRB_REA006 + rea -> valor )
              endif                  
              
         case rea -> d2_grupo == "0007"          
              if mv_par06 == 1      // litros
                 TRB_REA001 := ( TRB_REA001 + rea -> litros )
                 // inclui a variacao
                 TRB_VAR001 := ( TRB_REA001 / TRB_OBJ001 ) * 100
              elseif mv_par06 == 2  // valor
                 TRB_REA001 := ( TRB_REA001 + rea -> valor )
              endif                  

      endcase        
      TRB_REATOT := ( TRB_REA001 + TRB_REA002 + TRB_REA003 + TRB_REA006 )        
      TRB_VLRTOT := ( TRB_VLRTOT + rea -> VALOR )
      if mv_par06 == 1      // litros
         // inclui a variacao
         TRB_VARTOT := ( TRB_REATOT / TRB_OBJTOT ) * 100
      endif
      msunlock() 
      //
      dbselectarea("REA")
      dbskip()               

   enddo        
               
                 

   // inclui o numero de clientes___________________________________________________________________________
   dbselectarea("NRC")
   dbgotop()
   do while ! eof () 
      if nrc -> a3_cod <> _cVend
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
         case nrc -> a1_potenci == "A"
              TRB_POTENA := ( TRB_POTENA + nrc -> nrcli )
         case nrc -> a1_potenci == "B"              
              TRB_POTENB := ( TRB_POTENB + nrc -> nrcli )
         case nrc -> a1_potenci == "C"                            
              TRB_POTENC := ( TRB_POTENC + nrc -> nrcli )
         case nrc -> a1_potenci == "D"                                          
              TRB_POTEND := ( TRB_POTEND + nrc -> nrcli )
         case nrc -> a1_potenci == "E"              
              TRB_POTENE := ( TRB_POTENE + nrc -> nrcli )
      endcase        
      TRB_POTTOT := ( TRB_POTENA + TRB_POTENB + TRB_POTENC + TRB_POTEND + TRB_POTENE )

      msunlock()
      //          
      dbselectarea("NRC")
      dbskip()               
   
   enddo  
   

   // inclui o numero de conservadoras_____________________________________________________________________
   dbselectarea("NCO")
   dbgotop()
   do while ! eof () 
      if nco -> a3_cod <> _cVend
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
      TRB_NRCONS := TRB_NRCONS + nco -> totcons
      TRB_PECONS := ( TRB_NRCONS / TRB_POTTOT ) 
      TRB_FTCONS := ( TRB_REATOT / TRB_NRCONS )   
   
      //          
      dbselectarea("NCO")
      dbskip()               
   enddo  
   

   
   // inclui o numero de clientes sem comprar______________________________________________________________
   dbselectarea("CPR")
   dbgotop()
   do while ! eof () 
      if cpr -> a3_cod <> _cVend
         dbskip()
         loop
      endif                                    
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend               
      TRB_CLSCOM := TRB_CLSCOM + cpr -> ncompra
      TRB_PESCOM := ( TRB_CLSCOM / TRB_POTTOT ) * 100
                 
      dbselectarea("CPR")
      dbskip()
   enddo  

                    
   // inclui as indenizacoes pagas___________________________________________________________________
   dbselectarea("IND")
   dbgotop()
   do while ! eof () 
      if ind -> a3_cod <> _cVend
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
      TRB_VLRIND := TRB_VLRIND + ind -> vlrind
      TRB_PERIND := ( TRB_VLRIND / TRB_VLRTOT ) * 100
              
      //
      dbselectarea("IND")
      dbskip()
   enddo  


   // inclui indenizacoes pagas por devolucao via nota fiscal de entrada___________________________
   dbselectarea("INDD")
   dbgotop()
   do while ! eof () 
      if indd -> a3_cod <> _cVend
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
      TRB_VLRIND := TRB_VLRIND + indd -> vlrind
      TRB_PERIND := ( TRB_VLRIND / TRB_VLRTOT ) * 100
              
      //
      dbselectarea("INDD")
      dbskip()
   enddo  


   // inclui as devolucoes____________________________________________________________________________
   dbselectarea("DEV")
   dbgotop()
   do while ! eof () 
      if dev -> a3_cod <> _cVend
         dbskip()
         loop
      endif                                    
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            

      TRB_CODROT := _cVend               
      TRB_VLRDEV := TRB_VLRDEV + dev -> vlrdev
      TRB_PERDEV := ( TRB_VLRDEV / TRB_VLRTOT ) * 100
      
      dbselectarea("DEV")
      dbskip()
   enddo  


   // inclui o numero de visitas do roteiro______________________________________
   dbselectarea("VIS")
   dbgotop()
   do while ! eof () 
      if vis -> zx_vend <> _cVend
         dbskip()
         loop
      endif                                    
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend               
      TRB_NRVISI := TRB_NRVISI + vis -> qtvis
      TRB_NRPEDI := TRB_NRPEDI + vis -> qtped

      dbselectarea("VIS")
      dbskip()
   enddo  


   // inclui o numero de clientes abertos___________________________________________________________________
   dbselectarea("ABE")
   dbgotop()
   do while ! eof () 
      if abe -> a1_vend <> _cVend
         dbskip()
         loop
      endif                                    
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend               
      TRB_ABERTO := abe -> aberto

      dbselectarea("ABE")
      dbskip()
   enddo  


   // inclui o numero de clientes fechados______________________________________
   dbselectarea("FEC")
   dbgotop()
   do while ! eof () 
      if fec -> a1_vend <> _cVend
         dbskip()
         loop
      endif                                    
      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend               
      TRB_FECHAD := fec -> fechado

      dbselectarea("FEC")
      dbskip()
   enddo  

   dbselectarea("VEN")
   dbskip()

enddo



// ------------------------------------------------------------------------------------------------  
// inicio da impressao
// ------------------------------------------------------------------------------------------------
If mv_par06 == 1     // litros
//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "ROTA [                 O B J E T I V O   LITROS                ]  [                R E A L I Z A D O   LITROS             ]   [      V A R I A C A O  %             ]   [  N R.  C L I E N T E S       ]  [ CONSV.  ( % ) ]"
cabec2 := "     [  IMP+MTPK  TAKE HOME  SCO+SEC+KA  CARTEDOR        TOTAL ]  [ IMP+MTKP TAKE HOME   SCO+SEC+KA  CARTEDOR      TOTAL  ]   [ IMPU    TAKE    SCOO    CART    TOT ]   [  A    B    C    D    E   TOT ]  [               ]"     
//
ElseIf mv_par06 == 2 // real
//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "ROTA [                 O B J E T I V O   LITROS                ]  [                R E A L I Z A D O   REAIS              ]   [      V A R I A C A O  %             ]   [  N R.  C L I E N T E S       ]  [ CONSV.  ( % ) ]"
cabec2 := "     [  IMP+MTPK  TAKE HOME  SCO+SEC+KA  CARTEDOR        TOTAL ]  [ IMP+MTKP TAKE HOME   SCO+SEC+KA  CARTEDOR      TOTAL  ]   [ IMPU    TAKE    SCOO    CART    TOT ]   [  A    B    C    D    E   TOT ]  [               ]"     
//                                               
EndIf

_Vez:=1
tot_obj001 := tot_obj002 := tot_obj003 := tot_obj006 := tot_objtot := 0
tot_rea001 := tot_rea002 := tot_rea003 := tot_rea006 := tot_reatot := tot_vlrtot := 0 
tot_potena := tot_potenb := tot_potenc := tot_potend := tot_potene := tot_pottot := 0 
tot_nrcons := 0

dbselectarea("TRBPRO")
dbgotop()

setregua(lastrec())

dbselectarea("TRBPRO")
dbgotop()
do while !eof()
   
   incregua()
   
   if li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
   endif

   if _Vez == 1
      @ li, 000 psay "Periodo de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04) + " - " + iif(mv_par07 == 1, "Venda Bruta", "Venda Liquida" )
      li++
      li++
      _Vez := 2
   endif   
   
   @ li, 000 psay TRB_CODROT     picture "@!"
   IF _qtddias > 31       // se quantidade de dias > 31  - Adelar 05/01/07
      @ li, 006 psay TRB_OBJ001     picture "@E 9,999,999"
      @ li, 018 psay TRB_OBJ002     picture "@E 9,999,999"
      @ li, 029 psay TRB_OBJ003     picture "@E 9,999,999"
      @ li, 040 psay TRB_OBJ006     picture "@E 9,999,999"
      @ li, 052 psay TRB_OBJTOT     picture "@E 99,999,999"
      //
   ELSE
      @ li, 006 psay TRB_OBJ001     picture "@E 99,999.99"
      @ li, 018 psay TRB_OBJ002     picture "@E 99,999.99"
      @ li, 029 psay TRB_OBJ003     picture "@E 99,999.99"
      @ li, 040 psay TRB_OBJ006     picture "@E 99,999.99"
      @ li, 052 psay TRB_OBJTOT     picture "@E 999,999.99"
   endif
   @ li, 066 psay TRB_REA001     picture "@E 999,999.99"
   @ li, 077 psay TRB_REA002     picture "@E 999,999.99"
   @ li, 088 psay TRB_REA003     picture "@E 999,999.99"
   @ li, 099 psay TRB_REA006     picture "@E 999,999.99"
   @ li, 111 psay TRB_REATOT     picture "@E 999,999.99"

      
   //
   @ li, 126 psay TRB_VAR001     picture "@E 9999.99"
   @ li, 134 psay TRB_VAR002     picture "@E 9999.99"
   @ li, 142 psay TRB_VAR003     picture "@E 9999.99"
   @ li, 150 psay TRB_VAR006     picture "@E 9999.99"
   @ li, 157 psay TRB_VARTOT     picture "@E 9999.99"
   //                      
   @ li, 169 psay TRB_POTENA     picture "@E 999"
   @ li, 174 psay TRB_POTENB     picture "@E 999"
   @ li, 179 psay TRB_POTENC     picture "@E 999"
   @ li, 184 psay TRB_POTEND     picture "@E 999"
   @ li, 189 psay TRB_POTENE     picture "@E 999"
   @ li, 194 psay TRB_POTTOT     picture "@E 9999"
   //
   @ li, 204 psay TRB_NRCONS     picture "@E 9999"
   @ li, 211 psay TRB_PECONS     picture "@E 999.99"
                                                                                                          
 
   // totais objetivos
   tot_obj001 := tot_obj001 + TRB_OBJ001
   tot_obj002 := tot_obj002 + TRB_OBJ002
   tot_obj003 := tot_obj003 + TRB_OBJ003
   tot_obj006 := tot_obj006 + TRB_OBJ006
   tot_objtot := tot_objtot + TRB_OBJTOT
   
   // totais realizados
   tot_rea001 := tot_rea001 + TRB_REA001
   tot_rea002 := tot_rea002 + TRB_REA002
   tot_rea003 := tot_rea003 + TRB_REA003
   tot_rea006 := tot_rea006 + TRB_REA006
   tot_reatot := tot_reatot + TRB_REATOT
   tot_vlrtot := tot_vlrtot + TRB_VLRTOT

   // totais dos potenciais
   tot_potena := tot_potena + TRB_POTENA
   tot_potenb := tot_potenb + TRB_POTENB
   tot_potenc := tot_potenc + TRB_POTENC
   tot_potend := tot_potend + TRB_POTEND
   tot_potene := tot_potene + TRB_POTENE
   tot_pottot := tot_pottot + TRB_POTTOT
  
   tot_nrcons := tot_nrcons + TRB_NRCONS 
     
   li:=li+1

   dbselectarea("TRBPRO")
   dbskip()

enddo
li++
li++

//totais dos objetivos
If _qtddias > 31       // se quantidade de dias > 31
  @ li, 005 psay TOT_OBJ001  						  picture "@E 99,999,999"
  @ li, 017 psay TOT_OBJ002   					  picture "@E 99,999,999"
  @ li, 028 psay TOT_OBJ003   					  picture "@E 99,999,999"
  @ li, 039 psay TOT_OBJ006    					  picture "@E 99,999,999"
  @ li, 052 psay TOT_OBJTOT     					  picture "@E 99,999,999"
Else
  @ li, 005 psay TOT_OBJ001  						  picture "@E 999,999.99"
  @ li, 017 psay TOT_OBJ002   					  picture "@E 999,999.99"
  @ li, 028 psay TOT_OBJ003   					  picture "@E 999,999.99"
  @ li, 039 psay TOT_OBJ006    					  picture "@E 999,999.99"
  @ li, 052 psay TOT_OBJTOT     					  picture "@E 999,999.99"
EndIf

//totais realizados
  @ li, 065 psay TOT_REA001    						  picture "@E 999,999.99"
  @ li, 076 psay TOT_REA002 						     picture "@E 999,999.99"
  @ li, 087 psay TOT_REA003   						  picture "@E 999,999.99"
  @ li, 098 psay TOT_REA006   						  picture "@E 999,999.99"
  @ li, 110 psay TOT_REATOT  						     picture "@E 9,999,999.99"

//totais percentuais de variacao litros
If mv_par06 == 1
   @ li, 126 psay (TOT_REA001/TOT_OBJ001)*100     picture "999.99"
   @ li, 134 psay (TOT_REA002/TOT_OBJ002)*100     picture "999.99"
   @ li, 142 psay (TOT_REA003/TOT_OBJ003)*100     picture "999.99"
   @ li, 150 psay (TOT_REA006/TOT_OBJ006)*100     picture "999.99"
   @ li, 157 psay (TOT_REATOT/TOT_OBJTOT)*100     picture "999.99"
EndIf

//totais dos potenciais
@ li, 168 psay TOT_POTENA  						  picture "@E 9999"
@ li, 173 psay TOT_POTENB   						  picture "@E 9999"
@ li, 178 psay TOT_POTENC    						  picture "@E 9999"
@ li, 183 psay TOT_POTEND  						  picture "@E 9999"
@ li, 188 psay TOT_POTENE  						  picture "@E 9999"
@ li, 194 psay TOT_POTTOT    						  picture "@E 9999"

@ li, 203 psay TOT_NRCONS                      picture "@E 99999"
@ li, 211 psay (TOT_NRCONS/TOT_POTTOT)         picture "@E 999.99"

//roda(cbCont,cbText,Tamanho)

//li:=80
  
li++
li++
li++
li++
li++


       
li++ 
@ li, 000 psay "___________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++
li++
@ li, 000 psay "ROTA [  FATURAMENTO        N.CLIENTES         ( % )    ]    [  INDENIZACAO      ( % )          RET.MERCADORIA    ( % )    ]   [      P O S I T I V A C A O          ]   [  CLIENTES        CLIENTES    ]      FATURAMENTO       "
li++
@ li, 000 psay "     [  CONSERVADORA       S/ COMPRAR "+space(02)+"      " + space(08) + " ]    [   V A L O R                      V A L O R                  ]   [    NR VISITAS     NR PEDIDOS        ]   [   ABERTOS        FECHADOS    ]      P/CLIENTE"     
li++   
@ li, 000 psay "___________________________________________________________________________________________________________________________________________________________________________________________________________________________"
li++


tot_ftcons := tot_clscom := tot_vlrind := tot_vlrdev := tot_nrpedi := tot_nrvisi := 0
tot_aberto := tot_fechad := tot_fclien := tot_totave := 0
_nTM01 := 0
_nTM02 := 0
_Vez   := 1
dbselectarea("TRBPRO")
dbgotop()

setregua(lastrec())

dbselectarea("TRBPRO")
dbgotop()
do while ! eof ()
   incregua()
          
   if _Vez == 1
      @ li, 000 psay "Periodo de " + dtoc(mv_par03) + " ate " + dtoc(mv_par04) 
      li++
      li++
      _Vez := 2
   endif   

   @ li, 000 psay TRB_CODROT  picture "@!"

   @ li, 008 psay TRB_FTCONS  picture "@E 9,999,999.99"

   @ li, 029 psay TRB_CLSCOM  picture "@E 99999"
   @ li, 044 psay TRB_PESCOM  picture "@E 999.99"

   @ li, 061 psay TRB_VLRIND  picture "@E 9,999,999.99"
   @ li, 079 psay TRB_PERIND  picture "@E 999.99"

   @ li, 092 psay TRB_VLRDEV  picture "@E 9,999,999.99"
   @ li, 112 psay TRB_PERDEV  picture "@E 999.99"

   @ li, 135 psay TRB_NRVISI  picture "@E 99999"
   @ li, 150 psay TRB_NRPEDI  picture "@E 99999"

   @ li, 174 psay TRB_ABERTO  picture "@E 99999"
   @ li, 190 psay TRB_FECHAD  picture "@E 99999"
   
   _fc := ( TRB_REATOT / TRB_POTTOT )
   @ li, 205 psay _fc         picture "@E 99,999.99"

   // totais
   tot_ftcons := tot_ftcons + TRB_FTCONS 
   tot_clscom := tot_clscom + TRB_CLSCOM
   tot_vlrind := tot_vlrind + TRB_VLRIND
   tot_vlrdev := tot_vlrdev + TRB_VLRDEV
   tot_nrpedi := tot_nrpedi + TRB_NRPEDI
   tot_nrvisi := tot_nrvisi + TRB_NRVISI
   tot_aberto := tot_aberto + TRB_ABERTO   
   tot_fechad := tot_fechad + TRB_FECHAD
   tot_fclien := tot_fclien + _fc
   tot_totave := tot_totave + 1

   li:=li+1

   dbselectarea("TRBPRO")
   dbskip()

enddo
li++
li++
@ li, 008 psay tot_ftcons/tot_totave         picture "@E 9,999,999.99"   
@ li, 029 psay tot_clscom                    picture "@E 99999"             
@ li, 044 psay (tot_clscom/tot_pottot)*100   picture "@E 999.99"
@ li, 061 psay tot_vlrind                    picture "@E 9,999,999.99"
@ li, 079 psay (tot_vlrind/tot_vlrtot)*100   picture "@E 999.99" 
@ li, 092 psay tot_vlrdev                    picture "@E 9,999,999.99"
@ li, 112 psay (tot_vlrdev/tot_vlrtot)*100   picture "@E 999.99"
@ li, 135 psay tot_nrvisi                    picture "@E 99999"
@ li, 150 psay tot_nrpedi                    picture "@E 99999"
@ li, 174 psay tot_aberto                    picture "@E 99999"
@ li, 190 psay tot_fechad                    picture "@E 99999"
@ li, 205 psay tot_fclien/tot_totave         picture "@E 99,999.99"

// Deleta e fecha os arquivos temporarios
dbSelectArea("TRBPRO")
dbCloseArea()
Ferase(cArqTRB+".DBF")
Ferase(cArqTRB+".IDX")
dbselectarea("VEN")
dbCloseArea()
DbSelectArea("MET")
dbCloseArea()                                                                           
DbSelectArea("NRC")
dbCloseArea()
DbSelectArea("NCO")
dbCloseArea()
DbSelectArea("CPR")
dbCloseArea()
DbSelectArea("IND")
dbCloseArea()
DbSelectArea("INDD")
dbCloseArea()
DbSelectArea("DEV")
dbCloseArea()
DbSelectArea("REA")
dbCloseArea()
DbSelectArea("VIS")
dbCloseArea()


Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

RETURN
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_GEREN  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Perguntas no SX1                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()

	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

   _aRegs = {}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(_aRegs,{cPerg,"01","Vendedor de                     ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg,"02","Vendedor ate                    ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg,"03","Periodo  de                     ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg,"04","Periodo ate                     ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg,"05","Nao compra (N) dias             ?", "",    "",    "mv_ch5", "N", 03, 0,  0,     "G", "",   "mv_par05", "",            "",           "",           "",   "",   "",            "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg,"06","Litros/Reais                    ?", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Litros",      "",           "",           "",   "",   "Reais",       "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg,"07","Selecione a venda               ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",   "mv_par07", "Bruta",       "",           "",           "",   "",   "Liquida",     "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg,"08","Considerar Param. Abaixo        ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Sim",         "",           "",           "",   "",   "Nao",         "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg,"09","Potencial                       ?", "",    "",    "mv_ch9", "N", 01, 0,  0,     "C", "",   "mv_par09", "Potencial A", "",           "",           "",   "",   "Potencial B", "",           "",           "",   "",   "Potencial C",   "",              "",              "",   "",   "Potencial D",   "",              "",              "",   "",   "Potencial E",   "",      "",      "",   "",    ""})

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