#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDM330   บAutor  ณFabricio Cargnin    บ Data ณ  11/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCแlculo dos percentuais de rateio para proporcionaliza็ใo   บฑฑ
ฑฑบ          ณda apropria็ใo do custo das produ็๕es (MV_PRODPR0=2)        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED179()
***********************
Local cPerg:="VED179"

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	MsgRun("Aguarde, calculando ultimos pre็os de compra...",,{|| fProcessa()})
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDM330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento do cแlculo do rateio                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcessa()
***************************
Local cQueryUPD
Local nStatus

cQueryUPD:= " DROP TABLE COMPRAS_PRODUTO_TMP "

nStatus := 	TCSQLExec(cQueryUPD)

cQueryUPD:= " SELECT B1_COD, B1_DESC, "
cQueryUPD+= " ( SELECT TOP 1 LEFT(LTRIM(RTRIM(D1_DOC))+'         ',9)+LEFT(LTRIM(RTRIM(D1_SERIE))+'   ',3)+D1_FORNECE+D1_LOJA+LEFT(LTRIM(RTRIM(D1_COD))+'               ',15)+D1_ITEM FROM "+RetSqlTab("SD1")+" , "+RetSqlTab("SF4")
cQueryUPD+= " 	WHERE D1_FILIAL='"+xFilial("SD1")+"' AND D1_COD=B1_COD AND D1_QUANT<>0 AND "
cQueryUPD+= " 		SD1.D_E_L_E_T_<>'*' AND F4_FILIAL='"+xFilial("SF4")+"' AND F4_CODIGO=D1_TES AND F4_ESTOQUE='S' AND 		SF4.D_E_L_E_T_<>'*'  AND D1_TIPO<>'D' AND D1_TIPO<>'B' "  //// AND ( F4_DUPLIC='S' OR SUBSTRING(D1_CF,1,1)='3')
cQueryUPD+= " 				ORDER BY D1_EMISSAO DESC) DOC, "
cQueryUPD+= " 				99999999.9999 AS TR_QUANT, 99999999.99 AS TR_TOTAL, 99999999.99 AS TR_PRECO, 99999999.99 AS TR_FRETE "
cQueryUPD+= " 		INTO COMPRAS_PRODUTO_TMP "
cQueryUPD+= " 		FROM "+RetSqlTab("SB1")+" "
cQueryUPD+= " 		WHERE "
cQueryUPD+= " 		B1_FILIAL='"+xFilial("SB1")+"' AND B1_MSBLQL<>'1' AND SB1.D_E_L_E_T_<>'*' AND  "    
///cQueryUPD+= " 		B1_COD='VE-210010Z' AND  "   /// Teste 
cQueryUPD+= " 		B1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND "
cQueryUPD+= " 		EXISTS ( SELECT TOP 1 D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM FROM "+RetSqlTab("SD1")+" , "+RetSqlTab("SF4")+" "
cQueryUPD+= " 			WHERE D1_FILIAL='"+xFilial("SD1")+"' AND D1_COD=B1_COD AND D1_QUANT<>0 AND 		SD1.D_E_L_E_T_<>'*' AND "
cQueryUPD+= " 					F4_FILIAL='"+xFilial("SF4")+"' AND F4_CODIGO=D1_TES AND F4_ESTOQUE='S'  AND 		SF4.D_E_L_E_T_<>'*' AND D1_TIPO<>'D' AND D1_TIPO<>'B'  "     ///AND ( F4_DUPLIC='S' OR SUBSTRING(D1_CF,1,1)='3') - Retirado conforme conversado com Ademir
cQueryUPD+= " 				ORDER BY D1_EMISSAO DESC) "
cQueryUPD+= "      AND ( NOT ( B1_TIPO='PA' AND EXISTS (SELECT G1_COD FROM "+RetSqlTab("SG1")+" WHERE G1_FILIAL=' ' AND G1_COD=B1_COD AND SG1.D_E_L_E_T_<>'*' ) )) "



nStatus := 	TCSQLExec(cQueryUPD)

cQueryUPD:= " UPDATE COMPRAS_PRODUTO_TMP "
cQueryUPD+= " SET TR_FRETE= (( SELECT ISNULL(SUM(D1_TOTAL),0) FROM "+RetSqlTab("SF8")
cQueryUPD+= "INNER JOIN "+RetSqlTab("SD1")+" ON D1_FILIAL='"+xFilial("SD1")+"' AND D1_DOC=F8_NFDIFRE AND D1_SERIE=F8_SEDIFRE AND D1_FORNECE=F8_TRANSP AND D1_LOJA=F8_LOJTRAN AND D1_COD=B1_COD AND SD1.D_E_L_E_T_<>'*' "
cQueryUPD+= " WHERE
cQueryUPD+= " 	F8_FILIAL='"+xFilial("SF8")+"' AND SF8.D_E_L_E_T_<>'*' AND "
cQueryUPD+= " 	F8_NFORIG=SUBSTRING(DOC,1,9) AND "
cQueryUPD+= " 	F8_SERORIG=SUBSTRING(DOC,10,3) AND "
cQueryUPD+= " 	F8_FORNECE=SUBSTRING(DOC,13,6) AND " 
cQueryUPD+= " 	F8_LOJA=SUBSTRING(DOC,19,2) ) + "
cQueryUPD+= "(SELECT ISNULL(SUM(D1_TOTAL),0) FROM "+RetSqlTab("SD1")
cQueryUPD+= " WHERE
cQueryUPD+= " 	D1_FILIAL='"+xFilial("SD1")+"' AND SD1.D_E_L_E_T_<>'*' AND "
cQueryUPD+= " 	D1_NFORI=SUBSTRING(DOC,1,9) AND "
cQueryUPD+= " 	D1_SERIORI=SUBSTRING(DOC,10,3) AND "
cQueryUPD+= " 	D1_FORNECE=SUBSTRING(DOC,13,6) AND " 
cQueryUPD+= " 	D1_LOJA=SUBSTRING(DOC,19,2) AND  " 
cQueryUPD+= " 	D1_ITEMORI=SUBSTRING(DOC,36,4) AND D1_COD=B1_COD )  " 
cQueryUPD+= "  )"

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do pre็o de compras (Passo 2) :" + TCSQLError(),{"Voltar"})
    Return
Endif


cQueryUPD:= " UPDATE COMPRAS_PRODUTO_TMP "
cQueryUPD+= " SET     "
cQueryUPD+= " 	TR_QUANT=D1_QUANT ,"
cQueryUPD+= " 	TR_TOTAL=D1_TOTAL, "
cQueryUPD+= " 	TR_PRECO=D1_VUNIT "
cQueryUPD+= " FROM COMPRAS_PRODUTO_TMP, "+RetSqlTab("SD1") 
cQueryUPD+= " WHERE
cQueryUPD+= " 	D1_FILIAL='"+xFilial("SD1")+"' AND "
cQueryUPD+= " 	D1_COD=B1_COD AND SD1.D_E_L_E_T_<>'*' AND "
cQueryUPD+= " 	D1_DOC=SUBSTRING(DOC,1,9) AND "
cQueryUPD+= " 	D1_SERIE=SUBSTRING(DOC,10,3) AND "
cQueryUPD+= " 	D1_FORNECE=SUBSTRING(DOC,13,6) AND "
cQueryUPD+= " 	D1_LOJA=SUBSTRING(DOC,19,2) "

nStatus := 	TCSQLExec(cQueryUPD)


If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do pre็o de compras (Passo 3) :" + TCSQLError(),{"Voltar"})
    Return
Endif


cQueryUPD:= " UPDATE  "+RetSqlName("SB1")
cQueryUPD+= " SET     "
cQueryUPD+= " 	B1_VDFRTCO=TR_FRETE/TR_QUANT,  "
cQueryUPD+= " 	B1_VDPRCOM=TR_TOTAL/TR_QUANT  ,  "
cQueryUPD+= " 	B1_VDPRTOT=(TR_TOTAL+TR_FRETE)/TR_QUANT ,  "
cQueryUPD+= " 	B1_VDDTPRC='"+DTOS(DDATABASE)+"'"
cQueryUPD+= " FROM COMPRAS_PRODUTO_TMP TMP , "+RetSqlTab("SB1") 
cQueryUPD+= " WHERE
cQueryUPD+= " 	B1_FILIAL='"+xFilial("SB1")+"' AND "
cQueryUPD+= " 	TMP.B1_COD=SB1.B1_COD AND SB1.D_E_L_E_T_<>'*' "

nStatus := 	TCSQLExec(cQueryUPD)

////B1_VDFRTCO  /// Frete Unitario Compra
////B1_VDPRCOM  /// Pre็o de compra
////B1_VDPRTOT  /// Pre็o de Compra + Despesa + Frete
////B1_VDDTPRC  /// Data Pre็o de Compra

If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do pre็o de compras (Passo 4) :" + TCSQLError(),{"Voltar"})
    Return
Else
	Aviso("Processamento","Cแlculo do cแlculo do pre็o de compras realizado com sucesso!",{"Voltar"})
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDM330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclusใo perguntas                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fAjusSX1(cPerg)
*******************************
Local aArea := GetArea()

U_XPutSx1(cPerg,"01","Produto de"		,"","","mv_ch1","C",15,0,1,"G","","SB1"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o produto inicial"},{""},{""})
U_XPutSx1(cPerg,"02","Produto ate"		,"","","mv_ch2","C",15,0,1,"G","","SB1"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o produto final"},{""},{""})

RestArea(aArea)

Return 
