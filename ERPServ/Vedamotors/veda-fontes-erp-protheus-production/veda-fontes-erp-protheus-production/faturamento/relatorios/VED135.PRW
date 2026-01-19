#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "SET.CH"
#INCLUDE "protheus.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED135    บAutor  ณFabricio Cargnin    บ Data ณ  11/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de faturamento com lucratividade departamento de  บฑฑ
ฑฑบ          ณcustos                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED135()
******************************
Local cSavCur1:=""
Local cSavRow1:=""
Local cSavCol1:=""
Local cSavCor1:=""
Local cSavScr1:=""
Local CbTxt:=""
Local CbCont:=""
Local cabec1:=""
Local cabec2:=""
Local cabec3:=""
Local nOrdem:=0
Local cDesc1 :="Este relatorio emite a relacao de faturamento com valores de lucratividade conforme parโmetros"
Local CDesc2 :=""
Local cDesc3 :=""
Local cString:="SC5"

Private cPerg		:="VED135"

Private lin   := 80
Private tamanho:="G"  //M=132 colunas, P=80 colunas, G=220 colunas
Private titulo :="Relatorio de Faturamento x Lucratividade"
Private nomeprog:="VED135"

Private nLastKey:= 0
Private aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }
Private wnrel:=""

AjustaSX1(cPerg)

cbText   := space(10)
cbCont   := 0

wnrel    	:= "VED135"

m_pag		:= 1

Pergunte(cPerg,.T.)

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,"",.F.,"",,Tamanho)

If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If LastKey() == 27 .OR. nLastKey == 27
	Return
Endif

titulo 	:= "Faturamento x Lucratividade"

RptStatus({|| GeraRel() })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/24/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GeraRel()
****************************
Local cReg  := space(06)
Local nFatorEX:=SuperGetMV("VD_FT135EX",.F.,20.45)      //// Markup Exporta็ใo
Local nFatorMI:=SuperGetMV("VD_FT135MI",.F.,18.45) 		//// Markup Mercado Interno
Local aExcel:={}

Local nTQuant	:=0
Local nTValFre	:=0
Local nTTotalFrete:=0
Local nTCusto	:=0
Local nTDespesa	:=0
Local nTLucroR	:=0
Local cChave	:=""
Local nTTotal	:=0
Local nTODespesa:=0

Local nTTQuant	:=0
Local nTTValFre	:=0
Local nTTTotalFrete:=0
Local nTTCusto	:=0
Local nTTDespesa	:=0
Local nTTLucroR	:=0
Local nTTTotal	:=0
Local nTTODespesa:=0


If mv_par01==1
	/*
	01    	POR CLIENTE
	02    	POR PRODUTO
	03    	POR ESTADO
	04    	POR MERCADO
	05    	POR VENDEDOR
	06    	POR GRUPO DE VENDA
	*/
	If Rtrim(mv_par02)=="01"
		cQuery:=" SELECT F2_CLIENTE,D2_LOJA,A1_NOME, F2_CLIENTE+D2_LOJA AS CHV, "
	ElseIf Rtrim(mv_par02)=="02"
		cQuery:=" SELECT D2_COD, B1_DESC,  D2_COD AS CHV, "
	ElseIf Rtrim(mv_par02)=="03"
		cQuery:=" SELECT A1_EST,  A1_EST AS CHV, "
	ElseIf Rtrim(mv_par02)=="04"
		cQuery:=" SELECT  CT1_DESC01,CT1_DESC01 AS CHV, "
	ElseIf Rtrim(mv_par02)=="05"
		cQuery:=" SELECT F2_VEND1, A3_NOME, F2_VEND1 AS CHV, "
	ElseIf Rtrim(mv_par02)=="06"
		cQuery:=" SELECT B1_GRVENDA+'-'+(SELECT ZV_DESC FROM SZV010 ZV WHERE ZV_FILIAL=' ' AND ZV_GRUPO=B1_GRVENDA AND ZV.D_E_L_E_T_<>'*' ) B1_GRVENDA ,  B1_GRVENDA AS CHV, "
	Else
		Alert("Parametro de Ordem do Relat๓rio INVมLIDO")
		Return
	Endif
	
Else
	
	If Rtrim(mv_par02)=="01"
		cQuery:=" SELECT F2_CLIENTE+D2_LOJA AS CHV, "
	ElseIf Rtrim(mv_par02)=="02"
		cQuery:=" SELECT D2_COD AS CHV, "
	ElseIf Rtrim(mv_par02)=="03"
		cQuery:=" SELECT A1_EST AS CHV, "
	ElseIf Rtrim(mv_par02)=="04"
		cQuery:=" SELECT CT1_DESC01 AS CHV, "
	ElseIf Rtrim(mv_par02)=="05"
		cQuery:=" SELECT  F2_VEND1 AS CHV, "
	ElseIf Rtrim(mv_par02)=="06"
		cQuery:=" SELECT  B1_GRVENDA AS CHV, "
	Else
		Alert("Parametro de Ordem do Relat๓rio INVมLIDO")
		Return
	Endif
	
	cQuery+=" D2_EMISSAO, B1_GRUPO, D2_COD, B1_DESC, D2_PEDIDO,D2_DOC, CT1_DESC01, F2_VEND1, A3_NOME, ''''+B1_GRVENDA B1_GRVENDA, D2_UM, F2_CLIENTE, A1_NOME, D2_LOJA, A1_EST, "
	
Endif

If mv_par01==1  /// Sintetico
	cQuery+=" SUM(D2_QUANT) AS D2_QUANT, "
	cQuery+=" SUM(D2_TOTAL) AS D2_TOTAL, "
	cQuery+=" SUM(D2_VALFRE) AS D2_VALFRE,"
	cQuery+=" SUM(D2_VALIMP5) AS D2_VALIMP5,"
	cQuery+=" SUM(D2_VALIMP6) AS D2_VALIMP6,"
	cQuery+=" SUM(D2_VALICM) AS D2_VALICM, "
	cQuery+=" SUM(D2_TOTAL+D2_VALFRE) AS TOTAL_FRETE, "
	
	If mv_par12==1
		cQuery+=" SUM(DA1_PRCVEN*D2_QUANT) AS CUSTO,"
	Else
		cQuery+=" SUM(D2_CUSTO1) AS CUSTO,"
	Endif
	
	cQuery+=" SUM ((D2_TOTAL/100)*D2_COMIS1) AS COMISSAO_ITEM,"
	cQuery+=" SUM(   CASE WHEN A1_EST = 'EX'  "
	cQuery+="    THEN (((D2_VALFRE+D2_TOTAL)/100) * "+Str(nFatorEX,6,2)+")"
	cQuery+="    ELSE (((D2_VALFRE+D2_TOTAL)/100) * "+Str(nFatorMI,6,2)+") END )"
	cQuery+="   AS OUTRAS_DESPESAS,"
	cQuery+=" SUM(CASE
	
	cQuery+="      	WHEN A1_EST = 'EX' THEN  (D2_VALIMP5+D2_VALIMP6+D2_VALICM)+((D2_TOTAL/100)*D2_COMIS1)+(((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorEX,6,2)+")"
	
	cQuery+="      	ELSE (D2_VALIMP5+D2_VALIMP6+D2_VALICM)+((D2_TOTAL/100)*D2_COMIS1)+(((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorMI,6,2)+")END) "
	
	cQuery+="   AS T_DESPESA,
	"
	cQuery+=" SUM((CASE WHEN A1_EST = 'EX' THEN D2_TOTAL+D2_VALFRE-(D2_VALIMP6+D2_VALIMP5+D2_VALICM)-(((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorEX,6,2)+")"
	
	cQuery+="			ELSE D2_TOTAL+D2_VALFRE-(D2_VALIMP6+D2_VALIMP5+D2_VALICM)-(((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorMI,6,2)+")"
	
	cQuery+="          	END) -((D2_TOTAL/100)*D2_COMIS1)-
	If mv_par12==1
		cQuery+="((D2_QUANT *ISNULL(DA1_PRCVEN,0)))) "
	Else
		cQuery+="((D2_CUSTO1))) "
	Endif
	cQuery+="   AS LUCRO_R "
	
Else
	cQuery+=" D2_QUANT, "
	cQuery+=" D2_PRCVEN, "
	cQuery+=" D2_TOTAL, "
	cQuery+=" D2_VALFRE,"
	cQuery+=" D2_VALIMP5,"
	cQuery+=" D2_VALIMP6,"
	cQuery+=" D2_VALICM, "
	cQuery+=" (D2_TOTAL+D2_VALFRE) AS TOTAL_FRETE, "
	If mv_par12==1
		cQuery+=" (DA1_PRCVEN*D2_QUANT) CUSTO,"
	Else
		cQuery+="  D2_CUSTO1 CUSTO,"
	Endif
	cQuery+="  D2_COMIS1,"
	cQuery+="  ((D2_TOTAL/100)*D2_COMIS1) AS COMISSAO_ITEM,"
	cQuery+="    CASE WHEN A1_EST = 'EX'  "
	cQuery+="    THEN (((D2_VALFRE+D2_TOTAL)/100) * "+Str(nFatorEX,6,2)+")"
	cQuery+="    ELSE (((D2_VALFRE+D2_TOTAL)/100) * "+Str(nFatorMI,6,2)+") END "
	cQuery+="   AS OUTRAS_DESPESAS,"
	cQuery+="    ROUND((D2_VALIMP5+D2_VALIMP6+ D2_VALICM)+((D2_TOTAL/100)*D2_COMIS1)+ CASE WHEN A1_EST = 'EX'"
	cQuery+="    THEN (((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorEX,6,2)+")"
	cQuery+="    ELSE (((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorMI,6,2)+") END,2) "
	cQuery+="    AS T_DESPESA,"
	cQuery+="   RTRIM(D2_TOTAL+D2_VALFRE)-(D2_VALIMP6+D2_VALIMP5+D2_VALICM)-(CASE WHEN A1_EST = 'EX'"
	cQuery+="    THEN (((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorEX,6,2)+")"
	cQuery+="    ELSE (((D2_VALFRE+D2_TOTAL)/100)* "+Str(nFatorMI,6,2)+")"
	cQuery+="   END) -((D2_TOTAL/100)*D2_COMIS1)-"
	If mv_par12==1
		cQuery+="((D2_QUANT *ISNULL(DA1_PRCVEN,0))) "
	Else
		cQuery+="(D2_CUSTO1) "
	Endif
	cQuery+="   AS LUCRO_R "
Endif
cQuery+="  FROM	"+RetSqlTab("SD2")
cQuery+="  	INNER JOIN 		"+RetSqlTab("SB1")+" ON "+RetSqlFil("SB1")+" AND  B1_COD=D2_COD AND B1_COD BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND B1_GRVENDA BETWEEN '"+mv_par15+"' AND '"+mv_par16+"' AND "+RetSqlDel("SB1")
cQuery+="  	INNER JOIN		"+RetSqlTab("SF2")+" ON F2_FILIAL=D2_FILIAL AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE  AND D2_CLIENTE = F2_CLIENTE AND D2_LOJA = F2_LOJA AND F2_TIPO = 'N'  AND "+RetSqlDel("SF2")
cQuery+="  	INNER JOIN		"+RetSqlTab("SA1")+" ON "+RetSqlFil("SA1")+" AND A1_COD = F2_CLIENTE AND A1_LOJA = F2_LOJA  AND A1_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND A1_EST BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' AND "+RetSqlDel("SA1")
cQuery+="  	INNER JOIN		"+RetSqlTab("CT1")+" ON "+RetSqlFil("CT1")+" AND A1_CTAREC = CT1_CONTA AND "+RetSqlDel("CT1")
cQuery+="  	INNER JOIN		"+RetSqlTab("SA3")+" ON "+RetSqlFil("SA3")+" AND F2_VEND1 = A3_COD AND A3_COD BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' AND "+RetSqlDel("SA3")
cQuery+="  	LEFT JOIN		"+RetSqlTab("DA0")+" ON "+RetSqlFil("DA0")+" AND DA0_DATDE<=D2_EMISSAO  AND (DA0_DATATE>=D2_EMISSAO OR DA0_DATATE=' ') AND DA0_STD=1 AND "+RetSqlDel("DA0")
cQuery+="  	LEFT JOIN		"+RetSqlTab("DA1")+" ON "+RetSqlFil("DA1")+" AND DA1_CODTAB=DA0_CODTAB AND DA1_CODPRO=D2_COD  AND DA1.D_E_L_E_T_=' '  AND "+RetSqlDel("DA1")
cQuery+="  	INNER JOIN 		"+RetSqlTab("SF4")+" ON "+RetSqlFil("SF4")+" AND F4_CODIGO=D2_TES AND F4_DUPLIC='S' AND "+RetSqlDel("SF4")
cQuery+="  	INNER JOIN 		"+RetSqlTab("SX5")+" ON "+RetSqlFil("SX5")+" AND X5_TABELA='ZY' AND X5_DESCSPA=A1_CTAREC AND X5_CHAVE BETWEEN '"+mv_par17+"' AND '"+mv_par18+"' AND "+RetSqlDel("SX5")
cQuery+="  WHERE	"
cQuery+="  "+RetSqlFil("SD2")+" AND "
cQuery+="  D2_EMISSAO BETWEEN '"+Dtos(mv_par09)+"' AND '"+Dtos(mv_par10)+"' AND "
cQuery+="  "+RetSqlDel("SD2")

If mv_par01==1
	If Rtrim(mv_par02)=="01"
		cQuery+=" GROUP BY F2_CLIENTE, D2_LOJA, A1_NOME "
	ElseIf Rtrim(mv_par02)=="02"
		cQuery+=" GROUP BY  D2_COD, B1_DESC "
	ElseIf Rtrim(mv_par02)=="03"
		cQuery+=" GROUP BY  A1_EST "
	ElseIf Rtrim(mv_par02)=="04"
		cQuery+=" GROUP BY   CT1_DESC01 "
	ElseIf Rtrim(mv_par02)=="05"
		cQuery+=" GROUP BY F2_VEND1, A3_NOME "
	ElseIf Rtrim(mv_par02)=="06"
		cQuery+=" GROUP BY B1_GRVENDA "
	Endif
Endif

If mv_par21==2

	If Rtrim(mv_par02)=="01"
		cQuery+=" ORDER BY F2_CLIENTE, D2_LOJA, A1_NOME "
	ElseIf Rtrim(mv_par02)=="02"
		cQuery+=" ORDER BY  D2_COD, B1_DESC "
	ElseIf Rtrim(mv_par02)=="03"
		cQuery+=" ORDER BY  A1_EST "
	ElseIf Rtrim(mv_par02)=="04"
		cQuery+=" ORDER BY   CT1_DESC01 "
	ElseIf Rtrim(mv_par02)=="05"
		cQuery+=" ORDER BY F2_VEND1, A3_NOME "
	ElseIf Rtrim(mv_par02)=="06"
		cQuery+=" ORDER BY B1_GRVENDA "
	Endif
	

Else
	
	cQuery+=" UNION ALL "	


	If mv_par01==1
		/*
		01    	POR CLIENTE
		02    	POR PRODUTO
		03    	POR ESTADO
		04    	POR MERCADO
		05    	POR VENDEDOR
		06    	POR GRUPO DE VENDA
		*/
		If Rtrim(mv_par02)=="01"
			cQuery+=" SELECT F1_FORNECE, D1_LOJA,A1_NOME, F1_FORNECE+D1_LOJA AS CHV, "
		ElseIf Rtrim(mv_par02)=="02"
			cQuery+=" SELECT D1_COD, B1_DESC,  D1_COD AS CHV, "
		ElseIf Rtrim(mv_par02)=="03"
			cQuery+=" SELECT A1_EST,  A1_EST AS CHV, "
		ElseIf Rtrim(mv_par02)=="04"
			cQuery+=" SELECT  CT1_DESC01,CT1_DESC01 AS CHV, "
		ElseIf Rtrim(mv_par02)=="05"
			cQuery+=" SELECT F2_VEND1, A3_NOME, F2_VEND1 AS CHV, "
		ElseIf Rtrim(mv_par02)=="06"
			cQuery+=" SELECT B1_GRVENDA+'-'+(SELECT ZV_DESC FROM SZV010 ZV WHERE ZV_FILIAL=' ' AND ZV_GRUPO=B1_GRVENDA AND ZV.D_E_L_E_T_<>'*' ) B1_GRVENDA ,  B1_GRVENDA AS CHV, "
		Else
			Alert("Parametro de Ordem do Relat๓rio INVมLIDO")
			Return
		Endif
		
	Else
		
		If Rtrim(mv_par02)=="01"
			cQuery+=" SELECT F1_FORNECE+D1_LOJA AS CHV, "
		ElseIf Rtrim(mv_par02)=="02"
			cQuery+=" SELECT D1_COD AS CHV, "
		ElseIf Rtrim(mv_par02)=="03"
			cQuery+=" SELECT A1_EST AS CHV, "
		ElseIf Rtrim(mv_par02)=="04"
			cQuery+=" SELECT CT1_DESC01 AS CHV, "
		ElseIf Rtrim(mv_par02)=="05"
			cQuery+=" SELECT  F2_VEND1 AS CHV, "
		ElseIf Rtrim(mv_par02)=="06"
			cQuery+=" SELECT  B1_GRVENDA AS CHV, "
		Else
			Alert("Parametro de Ordem do Relat๓rio INVมLIDO")
			Return
		Endif
		
		cQuery+=" D1_DTDIGIT, B1_GRUPO, D1_COD, B1_DESC, D2_PEDIDO,D1_DOC, CT1_DESC01, F2_VEND1, A3_NOME, ''''+B1_GRVENDA B1_GRVENDA, D1_UM, F1_FORNECE, A1_NOME, D1_LOJA, A1_EST, "
		
	Endif
	
	If mv_par01==1  /// Sintetico
		cQuery+=" SUM(D1_QUANT*-1) AS D2_QUANT, "
		cQuery+=" SUM(D1_TOTAL*-1) AS D2_TOTAL, "
		cQuery+=" SUM(D1_VALFRE*-1) AS D2_VALFRE,"
		cQuery+=" SUM(D1_VALIMP1*-1) AS D2_VALIMP5,"
		cQuery+=" SUM(D1_VALIMP1*-1) AS D2_VALIMP6,"
		cQuery+=" SUM(D1_VALICM*-1) AS D2_VALICM, "
		cQuery+=" SUM((D1_TOTAL+D1_VALFRE)*-1) AS TOTAL_FRETE, "
		
		If mv_par12==1
			cQuery+=" SUM(DA1_PRCVEN*D1_QUANT*-1) AS CUSTO,"
		Else
			cQuery+=" SUM(D1_CUSTO*-1) AS CUSTO,"
		Endif
		
		cQuery+=" SUM ((D1_TOTAL/100)*D2_COMIS1*-1) AS COMISSAO_ITEM,"
		cQuery+=" SUM(   CASE WHEN A1_EST = 'EX'  "
		cQuery+="    THEN (((D1_VALFRE+D1_TOTAL)/100*-1) * "+Str(nFatorEX,6,2)+")"
		cQuery+="    ELSE (((D1_VALFRE+D1_TOTAL)/100*-1) * "+Str(nFatorMI,6,2)+") END )"
		cQuery+="   AS OUTRAS_DESPESAS,"
		cQuery+=" SUM(CASE
		
		cQuery+="      	WHEN A1_EST = 'EX' THEN  (D1_VALIMP5+D1_VALIMP6+D1_VALICM)+((D1_TOTAL/100)*D2_COMIS1)+(((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorEX,6,2)+")"
		
		cQuery+="      	ELSE (D1_VALIMP5+D1_VALIMP6+D1_VALICM)+((D1_TOTAL/100)*D2_COMIS1)+(((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorMI,6,2)+")END) "
		
		cQuery+="   AS T_DESPESA,
		"
		cQuery+=" SUM((CASE WHEN A1_EST = 'EX' THEN D1_TOTAL+D1_VALFRE-(D1_VALIMP6+D1_VALIMP5+D1_VALICM)-(((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorEX,6,2)+")"
		
		cQuery+="			ELSE D1_TOTAL+D1_VALFRE-(D1_VALIMP6+D1_VALIMP5+D1_VALICM)-(((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorMI,6,2)+")"
		
		cQuery+="          	END) -((D1_TOTAL/100)*D2_COMIS1*-1)-
		If mv_par12==1
			cQuery+="((D1_QUANT *-1 *ISNULL(DA1_PRCVEN,0)))) "
		Else
			cQuery+="((D1_CUSTO*-1))) "
		Endif
		cQuery+="   AS LUCRO_R "
		
	Else
		cQuery+=" D1_QUANT*-1, "
		cQuery+=" D1_VUNIT*-1, "
		cQuery+=" D1_TOTAL*-1, "
		cQuery+=" D1_VALFRE*-1,"
		cQuery+=" D1_VALIMP5*-1,"
		cQuery+=" D1_VALIMP6*-1,"
		cQuery+=" D1_VALICM*-1, "
		cQuery+=" ((D1_TOTAL+D1_VALFRE)*-1) AS TOTAL_FRETE, "
		If mv_par12==1
			cQuery+=" (DA1_PRCVEN*D1_QUANT*-1) CUSTO,"
		Else
			cQuery+="  D1_CUSTO*-1 CUSTO,"
		Endif
		cQuery+="  D2_COMIS1,"
		cQuery+="  ((D1_TOTAL/100)*D2_COMIS1*-1) AS COMISSAO_ITEM,"
		cQuery+="    CASE WHEN A1_EST = 'EX'  "
		cQuery+="    THEN (((D1_VALFRE+D1_TOTAL)/100*-1) * "+Str(nFatorEX,6,2)+")"
		cQuery+="    ELSE (((D1_VALFRE+D1_TOTAL)/100*-1) * "+Str(nFatorMI,6,2)+") END "
		cQuery+="   AS OUTRAS_DESPESAS,"
		cQuery+="    ROUND((D1_VALIMP5+D1_VALIMP6+ D1_VALICM)+((D1_TOTAL/100*-1)*D2_COMIS1)+ CASE WHEN A1_EST = 'EX'"
		cQuery+="    THEN (((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorEX,6,2)+")"
		cQuery+="    ELSE (((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorMI,6,2)+") END,2) "
		cQuery+="    AS T_DESPESA,"
		cQuery+="   RTRIM(D1_TOTAL+D1_VALFRE)-(D1_VALIMP6+D1_VALIMP5+D1_VALICM)-(CASE WHEN A1_EST = 'EX'"
		cQuery+="    THEN (((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorEX,6,2)+")"
		cQuery+="    ELSE (((D1_VALFRE+D1_TOTAL)/100*-1)* "+Str(nFatorMI,6,2)+")"
		cQuery+="   END) -((D1_TOTAL/100)*D2_COMIS1*-1)-"
		If mv_par12==1
			cQuery+="((D1_QUANT *ISNULL(DA1_PRCVEN,0)*-1)) "
		Else
			cQuery+="(D1_CUSTO*-1) "
		Endif
		cQuery+="   AS LUCRO_R "
	Endif
	cQuery+="  FROM	"+RetSqlTab("SD1")
	cQuery+="  	INNER JOIN 		"+RetSqlTab("SB1")+" ON "+RetSqlFil("SB1")+" AND  B1_COD=D1_COD AND B1_COD BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND B1_GRVENDA BETWEEN '"+mv_par15+"' AND '"+mv_par16+"' AND "+RetSqlDel("SB1")
	cQuery+="  	INNER JOIN		"+RetSqlTab("SF1")+" ON F1_FILIAL=D1_FILIAL AND F1_DOC = D1_DOC AND F1_SERIE = D1_SERIE  AND D1_FORNECE = F1_FORNECE AND D1_LOJA = F1_LOJA AND F1_TIPO = 'D'  AND "+RetSqlDel("SF1")
	cQuery+="  	INNER JOIN		"+RetSqlTab("SA1")+" ON "+RetSqlFil("SA1")+" AND A1_COD = F1_FORNECE AND A1_LOJA = F1_LOJA  AND A1_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND A1_EST BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' AND "+RetSqlDel("SA1")
	cQuery+="  	INNER JOIN		"+RetSqlTab("CT1")+" ON "+RetSqlFil("CT1")+" AND A1_CTAREC = CT1_CONTA AND "+RetSqlDel("CT1")

	cQuery+="  	INNER JOIN		"+RetSqlTab("SF2")+" ON F2_FILIAL=D1_FILIAL AND F2_DOC = D1_NFORI AND F2_SERIE = D1_SERIORI  AND  F2_CLIENTE=D1_FORNECE  AND F2_LOJA=D1_LOJA    AND "+RetSqlDel("SF2")
	cQuery+="  	INNER JOIN		"+RetSqlTab("SD2")+" ON F2_FILIAL=D2_FILIAL AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE  AND D2_CLIENTE = F2_CLIENTE AND D2_LOJA = F2_LOJA    AND D2_COD=D1_COD AND D2_ITEM=D1_ITEMORI AND "+RetSqlDel("SD2")

	cQuery+="  	INNER JOIN		"+RetSqlTab("SA3")+" ON "+RetSqlFil("SA3")+" AND F2_VEND1 = A3_COD AND A3_COD BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' AND "+RetSqlDel("SA3")
	cQuery+="  	LEFT JOIN		"+RetSqlTab("DA0")+" ON "+RetSqlFil("DA0")+" AND DA0_DATDE<=D2_EMISSAO  AND (DA0_DATATE>=D2_EMISSAO OR DA0_DATATE=' ') AND DA0_STD=1 AND "+RetSqlDel("DA0")
	cQuery+="  	LEFT JOIN		"+RetSqlTab("DA1")+" ON "+RetSqlFil("DA1")+" AND DA1_CODTAB=DA0_CODTAB AND DA1_CODPRO=D2_COD  AND DA1.D_E_L_E_T_=' '  AND "+RetSqlDel("DA1")
	cQuery+="  	INNER JOIN 		"+RetSqlTab("SF4")+" ON "+RetSqlFil("SF4")+" AND F4_CODIGO=D1_TES AND F4_DUPLIC='S' AND "+RetSqlDel("SF4")
	cQuery+="  	INNER JOIN 		"+RetSqlTab("SX5")+" ON "+RetSqlFil("SX5")+" AND X5_TABELA='ZY' AND X5_DESCSPA=A1_CTAREC AND X5_CHAVE BETWEEN '"+mv_par17+"' AND '"+mv_par18+"' AND "+RetSqlDel("SX5")
	cQuery+="  WHERE	"
	cQuery+="  "+RetSqlFil("SD1")+" AND "
	cQuery+="  D1_DTDIGIT BETWEEN '"+Dtos(mv_par09)+"' AND '"+Dtos(mv_par10)+"' AND "
	cQuery+="  "+RetSqlDel("SD2")
	
	If mv_par01==1
		If Rtrim(mv_par02)=="01"
			cQuery+=" GROUP BY F1_FORNECE, D1_LOJA, A1_NOME "
		ElseIf Rtrim(mv_par02)=="02"
			cQuery+=" GROUP BY  D1_COD, B1_DESC "
		ElseIf Rtrim(mv_par02)=="03"
			cQuery+=" GROUP BY  A1_EST "
		ElseIf Rtrim(mv_par02)=="04"
			cQuery+=" GROUP BY   CT1_DESC01 "
		ElseIf Rtrim(mv_par02)=="05"
			cQuery+=" GROUP BY F2_VEND1, A3_NOME "
		ElseIf Rtrim(mv_par02)=="06"
			cQuery+=" GROUP BY B1_GRVENDA "
		Endif
	Endif
	
	If Rtrim(mv_par02)=="01"
		cQuery+=" ORDER BY F2_CLIENTE, D2_LOJA, A1_NOME "
	ElseIf Rtrim(mv_par02)=="02"
		cQuery+=" ORDER BY  D2_COD, B1_DESC "
	ElseIf Rtrim(mv_par02)=="03"
		cQuery+=" ORDER BY  A1_EST "
	ElseIf Rtrim(mv_par02)=="04"
		cQuery+=" ORDER BY   CT1_DESC01 "
	ElseIf Rtrim(mv_par02)=="05"
		cQuery+=" ORDER BY F2_VEND1, A3_NOME "
	ElseIf Rtrim(mv_par02)=="06"
		cQuery+=" ORDER BY B1_GRVENDA "
	Endif
	
Endif




If Select("QSF2") <> 0
	dbSelectArea("QSF2")
	dbCloseArea("QSF2")
Endif

TCQUERY cQuery NEW ALIAS "QSF2"
TCSetField("QSF2","D2_EMISSAO","D",08,0)

DBSelectArea("QSF2")



If mv_par01==1
	If Rtrim(mv_par02)=="01"
		aExcelCab:={"Cod.Cliente","Loja","Nome Cliente             ","Quantidade","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Total Despesas","Lucro Real","Lucro Percentual"}
	ElseIf Rtrim(mv_par02)=="02"
		aExcelCab:={"Cod.Produto    ","Produto                     ","Quantidade","Pre็o Medio","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Total Despesas","Lucro Real","Lucro Percentual"}
	ElseIf Rtrim(mv_par02)=="03"
		aExcelCab:={"Estado","Quantidade","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Total Despesas","Lucro Real","Lucro Percentual"}
	ElseIf Rtrim(mv_par02)=="04"
		aExcelCab:={"Mercado","Quantidade","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Total Despesas","Lucro Real","Lucro Percentual"}
	ElseIf Rtrim(mv_par02)=="05"
		aExcelCab:={"Cod.Vendedor","Nome Vendedor                  ","Quantidade","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Total Despesas","Lucro Real","Lucro Percentual"}
	ElseIf Rtrim(mv_par02)=="06"
		aExcelCab:={"Grupo de Venda              ","Quantidade","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Total Despesas","Lucro Real","Lucro Percentual"}
	Endif
Else
	aExcelCab:={"Emissao   ","Grupo","Cod.Produto","Produto        ","Pedido","N.Fiscal ","Mercado","Vendedor","Nome Vendedor  ","G.Venda","UN","Cliente","Lj","Nome Cliente   ",;
	"UF","Quantidade","Preco Venda","Total Venda","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Comissao","Outras Despesas","Total Despesas","Lucros R","Lucro P"}
Endif

cChave:=QSF2->CHV

While QSF2->(!EOF())
	
	If mv_par01==1
		If Rtrim(mv_par02)=="01"
			aadd(aExcel,{F2_CLIENTE,D2_LOJA,A1_NOME	,D2_QUANT, D2_VALFRE, TOTAL_FRETE, CUSTO, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		ElseIf Rtrim(mv_par02)=="02"
			aadd(aExcel,{D2_COD, B1_DESC			,D2_QUANT, D2_TOTAL/D2_QUANT, D2_VALFRE, TOTAL_FRETE, CUSTO, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		ElseIf Rtrim(mv_par02)=="03"
			aadd(aExcel,{ A1_EST					,D2_QUANT, D2_VALFRE, TOTAL_FRETE, CUSTO, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		ElseIf Rtrim(mv_par02)=="04"
			aadd(aExcel,{  CT1_DESC01				,D2_QUANT, D2_VALFRE, TOTAL_FRETE, CUSTO, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		ElseIf Rtrim(mv_par02)=="05"
			aadd(aExcel,{ F2_VEND1, A3_NOME			,D2_QUANT, D2_VALFRE, TOTAL_FRETE, CUSTO, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		ElseIf Rtrim(mv_par02)=="06"
			aadd(aExcel,{B1_GRVENDA 				,D2_QUANT, D2_VALFRE, TOTAL_FRETE, CUSTO, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		Endif
		
		nTTTotal     +=D2_TOTAL
		nTTQuant	+=D2_QUANT
		nTTValFre	+=D2_VALFRE
		nTTTotalFrete+=TOTAL_FRETE
		nTTCusto	+=CUSTO
		nTTDespesa	+=T_DESPESA
		nTTODespesa  +=OUTRAS_DESPESAS
		nTTLucroR	+=LUCRO_R
		
	Else
		
		If cChave<>QSF2->CHV
			If  mv_par19==1
				aadd(aExcel,{"SUBTOTAL "+cChave, "", "", "", "","", "", "", "", "", "", "", "", "", "",;
				nTQuant,nTTotal/nTQuant , nTTotal, nTValFre, nTTotalFrete, nTCusto,  , nTODespesa, nTDespesa, nTLucroR, (nTLucroR/nTTotalFrete*100)})
			Endif
			
			cChave:=QSF2->CHV
			nTQuant		:=0
			nTValFre	:=0
			nTTotalFrete:=0
			nTCusto		:=0
			nTDespesa	:=0
			nTODespesa	:=0
			nTLucroR	:=0
			nTTotal		:=0
			nTODespesa  :=0
			
		Endif
		
		aadd(aExcel,{D2_EMISSAO, B1_GRUPO, D2_COD, B1_DESC, D2_PEDIDO,D2_DOC, CT1_DESC01, F2_VEND1, A3_NOME, B1_GRVENDA, D2_UM, F2_CLIENTE, D2_LOJA, A1_NOME , A1_EST,;
		D2_QUANT, D2_PRCVEN, D2_TOTAL, D2_VALFRE, TOTAL_FRETE, CUSTO, D2_COMIS1, OUTRAS_DESPESAS, T_DESPESA, LUCRO_R, (LUCRO_R/TOTAL_FRETE*100)})
		
		nTTotal     +=D2_TOTAL
		nTQuant		+=D2_QUANT
		nTValFre	+=D2_VALFRE
		nTTotalFrete+=TOTAL_FRETE
		nTCusto		+=CUSTO
		nTDespesa	+=T_DESPESA
		nTODespesa  +=OUTRAS_DESPESAS
		nTLucroR	+=LUCRO_R
		
		nTTTotal     +=D2_TOTAL
		nTTQuant	+=D2_QUANT
		nTTValFre	+=D2_VALFRE
		nTTTotalFrete+=TOTAL_FRETE
		nTTCusto	+=CUSTO
		nTTDespesa	+=T_DESPESA
		nTTODespesa  +=OUTRAS_DESPESAS
		nTTLucroR	+=LUCRO_R
		
	Endif
	
	QSF2->(dbSkip())
End


If !Empty(cChave).and. mv_par19==1.and.mv_par01==2
	aadd(aExcel,{"SUBTOTAL "+cChave, "", "", "", "","", "", "", "", "", "", "", "", "", "",;
	nTQuant,nTTotal/nTQuant , nTTotal, nTValFre, nTTotalFrete, nTCusto,  , nTODespesa, nTDespesa, nTLucroR, (nTLucroR/nTTotalFrete*100)})
Endif

If mv_par01==1
	
	If Rtrim(mv_par02)=="01"
		//			If mv_par20==2
		aadd(aExcel,{"TOTAL GERAL","",""	,nTTQuant, nTTValFre, nTTTotalFrete, nTTCusto, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
		//			Endif
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR CLIENTE - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="02"
		//			If mv_par20==2
		aadd(aExcel,{"TOTAL GERAL",""		,nTTQuant,nTTTotalFrete/nTTQuant ,nTTValFre, nTTTotalFrete, nTTCusto, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
		//			Endif
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR PRODUTO - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="03"
		//			If mv_par20==2
		aadd(aExcel,{"TOTAL GERAL"			,nTTQuant, nTTValFre, nTTTotalFrete, nTTCusto, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
		//			Endif
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR ESTADO - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="04"
		//			If mv_par20==2
		aadd(aExcel,{"TOTAL GERAL"			,nTTQuant, nTTValFre, nTTTotalFrete, nTTCusto, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
		//			Endif
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR MERCADO - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="05"
		//			If mv_par20==2
		aadd(aExcel,{"TOTAL GERAL", ""		,nTTQuant, nTTValFre, nTTTotalFrete, nTTCusto, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
		//			Endif
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR VENDEDOR - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="06"
		//			If mv_par20==2
		aadd(aExcel,{"TOTAL GERAL"				,nTTQuant, nTTValFre, nTTTotalFrete, nTTCusto, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
		//			Endif
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR GRUPO DE VENDAS - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	Endif
	
Else
	
	aadd(aExcel,{"TOTAL GERAL ", "", "", "", "","", "", "", "", "", "", "", "", "", "",;
	nTTQuant,nTTTotal/nTTQuant , nTTTotal, nTTValFre, nTTTotalFrete, nTTCusto,  , nTTODespesa, nTTDespesa, nTTLucroR, (nTTLucroR/nTTTotalFrete*100)})
	
	If Rtrim(mv_par02)=="01"
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR CLIENTE - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="02"
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR PRODUTO - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="03"
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR ESTADO - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="04"
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR MERCADO - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="05"
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR VENDEDOR - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	ElseIf Rtrim(mv_par02)=="06"
		cTitExcel:="FATURAMENTO X LUCRATIVIDADE POR GRUPO DE VENDAS - PERIODO "+DTOC(mv_par09)+" A "+DTOC(mv_par10)
	Endif
	
Endif

If mv_par11==2	/// Exporta para Excel
	
	If mv_par20==2
		MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",cTitExcel,aExcelCab,aExcel}})} )
	Else
		MsgRun("Aguarde....", "Exportando para o Excel",{||fFormatExc(aExcelCab,aExcel)} )
	Endif
Else
	
	If Len(aExcel)>0
		
		fImprime(cTitExcel,aExcelCab,aExcel,15)
		
	Endif
	
	If aReturn[5] == 1
		Set Printer TO
		dbCommitall()
		ourspool(wnrel)
	Endif
	MS_FLUSH()
	
Endif

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED135    บAutor  ณFabricio Cargnin    บ Data ณ  07/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria็ใo de perguntas do relat๓rio                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjustaSX1(cPerg)
********************************
Local aArea := GetArea()

PutSx1(cPerg,"01","LayOut","","","mv_ch1","N",01  ,0,1,"C","",""	  ,"","","mv_par01","Sintetico","","","","Analitico","","","","","","","","","","","",{"Formato do relatorio"},{""},{""})
PutSx1(cPerg,"02","Ordem do Relatorio","","","mv_ch2","C",06  ,0,1,"G","","ZW","","","mv_par02","","","","","","","","","","","","","","","","",{"Ordem do relatorio"},{""},{""})
PutSx1(cPerg,"03","Cliente de","","","mv_ch3","C",06,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Cliente"},{""},{""})
PutSx1(cPerg,"04","Cliente Ate","","","mv_ch4","C",06,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Cliente"},{""},{""})
PutSx1(cPerg,"05","Produto de","","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Produto"},{""},{""})
PutSx1(cPerg,"06","Produto Ate","","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Produto"},{""},{""})
PutSx1(cPerg,"07","Vendedor de","","","mv_ch7","C",6,0,1,"G","","SA3","","","mv_par07","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Vendedor"},{""},{""})
PutSx1(cPerg,"08","Vendedor Ate","","","mv_ch8","C",6,0,1,"G","","SA3","","","mv_par08","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Vendedor"},{""},{""})
PutSx1(cPerg,"09","Emissao de","","","mv_ch9","D",8,0,1,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",{"Informe a Data de emissao Inicial"},{""},{""})
PutSx1(cPerg,"10","Emissao Ate","","","mv_cha","D",8,0,1,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",{"Informe a Data de emissao Final"},{""},{""})
PutSx1(cPerg,"11","Emitir","","","mv_chb","N",01  ,0,1,"C","","","","","mv_par11","Relatorio","","","","Excel","","","","","","","","","","","",{"Relat๓rio em Tela ou Gera็ใo em Excel"},{""},{""})
PutSx1(cPerg,"12","Qual custo?","","","mv_chc","N",01  ,0,1,"C","","","","","mv_par12","Standard","","","","Medio","","","","","","","","","","","",{"Custo a considerar?"},{""},{""})
PutSx1(cPerg,"13","Estado De","","","mv_chd","C",02,0,1,"G","","12","","","mv_par13","","","","","","","","","","","","","","","","",{"Informe o Estado Inicial "},{""},{""})
PutSx1(cPerg,"14","Estado Ate","","","mv_che","C",02,0,1,"G","","12","","","mv_par14","","","","","","","","","","","","","","","","",{"Informe o Estado Final"},{""},{""})
PutSx1(cPerg,"15","Grupo de Venda De","","","mv_chf","C",06,0,1,"G","","SZV","","","mv_par15","","","","","","","","","","","","","","","","",{"Informe o Estado Inicial "},{""},{""})
PutSx1(cPerg,"16","Grupo de Venda Ate","","","mv_chg","C",06,0,1,"G","","SZV","","","mv_par16","","","","","","","","","","","","","","","","",{"Informe o Estado Final"},{""},{""})
PutSx1(cPerg,"17","Mercado de Venda De","","","mv_chh","C",06,0,1,"G","","ZY","","","mv_par17","","","","","","","","","","","","","","","","",{"Informe o Mercado Inicial "},{""},{""})
PutSx1(cPerg,"18","Mercado de Venda Ate","","","mv_chi","C",06,0,1,"G","","ZY","","","mv_par18","","","","","","","","","","","","","","","","",{"Informe o Mercado Final"},{""},{""})
PutSx1(cPerg,"19","Subtotal Analitico","","","mv_chj","N",01  ,0,1,"C","","","","","mv_par19","Sim","","","","Nao","","","","","","","","","","","",{"Define se inclui Subtotal no relatorio Analitico"},{""},{""})
PutSx1(cPerg,"20","Formato	","","","mv_chk","N",01  ,0,1,"C","","","","","mv_par20","Tabela","","","","Sem Formata็ใo","","","","","","","","","","","",{"Define se exporta informa็๕es no modelo de Tabela ou C้lulas sem formata็ใo"},{""},{""})

U_XPutSx1(cPerg,"21","Lista Devolu็ใo","","","mv_chl","N",01  ,0,1,"C","",""	  ,"","","mv_par21","Sim","","","","Nao","","","","","","","","","","","",{"Inclui devolu็ใo?"},{""},{""})

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED135    บAutor  ณMicrosiga           บ Data ณ  07/13/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFormatExc(aExcelCab,aExcel)
********************************************
Local cTitulo:="Faturamento x Lucratividade - "+DTOC(mv_par09)+" a "+DTOC(mv_par10)
Local cSheet :="LUCRATIVIDADE"
Local c
oExcel := FWMsExcelEx():New()
oExcel:AddworkSheet(cSheet)
oExcel:AddTable (cSheet,cTitulo)

For c:=1 to len(aExcelCab)
	If ValType(aExcel[1][c])=="C"
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	ElseIf ValType(aExcel[1][c])=="N"
		nTipo:=2
		nAlin:=3
		///		lTotal:=.T.
		lTotal:=.F.
	ElseIf ValType(aExcel[1][c])=="D"
		nTipo:=4
		nAlin:=2
		lTotal:=.F.
	Else
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	Endif
	oExcel:AddColumn(cSheet,cTitulo,aExcelCab[c],nAlin,nTipo,lTotal)
Next c

For c:=1 to len(aExcel)
	oExcel:SetLineBold(.F.)
	oExcel:AddRow("LUCRATIVIDADE",cTitulo,aExcel[c])
Next c

oExcel:Activate()
oExcel:GetXMLFile("VED135.xml")

CpyS2T("VED135.xml", "C:\SMARTCLIENT\" )

ShellExecute("Open", "C:\SMARTCLIENT\VED135.xml","Excel", "C:\",1 )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED135    บAutor  ณFabricio Cargnin    บ Data ณ  07/27/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada da impressใo do relatorio em modelo Protheus        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImprime(cTitExcel,aExcelCab1,aExcel,nLenNum)
*************************************************************
Local aOcultar:={}  /// Colunas a ocultar no relat๓rio quando analitivo
Local i,j
/*                1      2        3               4       5           6          7          8            9            10             11         12          13     14
aExcelCab:={"Emissao","Grupo","Cod.Produto","Produto","Pedido","Nota Fiscal","Mercado","Cod.Vendedor","Vendedor","Grupo de Venda","Unidade","Cod.Cliente","Loja","Nome Cliente",;
"UF","Quantidade","Preco Venda","Total Venda","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Comissao","Outras Despesas","Total Despesas","Lucros R","Lucro P"}
15       16           17           18           19         20                        21                          22            23               24               25        26
*/

If mv_par01==2  	/// Colunas a ocultar no relat๓rio quando gerado analํtico
	If Rtrim(mv_par02)=="01" /// Por cliente
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="02" /// Por Produto
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="03"  /// Por Estado
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="04" /// Por Mercado
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="05" //// Por Vendedor
		aOcultar:={1,2,5,6,12,13,14,18,22,23}
	ElseIf Rtrim(mv_par02)=="06" //// Por Grupo de Venda
		aOcultar:={1,2,5,6,8,9,18,22,23}
	Endif
Endif

cCabec1:=""
cCabec2:=""
Titulo:=cTitExcel

For i:=1 to len(aExcelCab1)
	If Ascan(aOcultar,i)==0
		If ValType(aExcel[1][i])=="N"
			cCabec1+=Padl(aExcelCab1[i],nLenNum)+" "
		Else
			cCabec1+=aExcelCab1[i]+" "
		Endif
	Endif
Next i

If lin > 60
	cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho)
	lin := 8
Endif


For i:=1 to len(aExcel)
	
	nCol:=000
	
	For j:=1 to len(aExcel[i])
		If Ascan(aOcultar,j)==0
			If ValType(aExcel[i][j])=="N"
				@ lin, nCol pSay Padl(Transf(aExcel[i][j],"@E 99,999,999.99"),nLenNum)
				nCol+=nLenNum+1
			Else
				@ lin, nCol pSay Padr(aExcel[i][j],len(aExcelCab1[j]))
				nCol+=len(aExcelCab1[j])+1
			Endif
		Endif
	Next j
	lin++
	
	If lin > 60
		cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho)
		lin := 8
	Endif
	
Next i

Roda(0,"",tamanho)

Return
