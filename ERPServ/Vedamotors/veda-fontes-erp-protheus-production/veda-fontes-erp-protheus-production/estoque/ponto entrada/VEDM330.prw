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

User Function VEDM330()
***********************
Local cPerg:="VEDM330"

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	MsgRun("Aguarde, calculando informa็๕es de rateio...",,{|| fProcessa()})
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

/// Update produ็๕es com requisi็๕es manuais ///
/// ---- UPDATE OPS QUE NรO TEM REQUISICAO AUTOMมTICA (EXCEวรO MOD - TEM APENAS REQ MANUAL)----
cQueryUPD:= " UPDATE "+RetSqlName("SD3")
////cQueryUPD+= "  SET D3_RATEIO=(D3_QUANT/(CASE WHEN C2_DATRF<>' ' THEN C2_QUJE ELSE CASE WHEN C2_QUJE>C2_QUANT THEN C2_QUJE ELSE C2_QUANT END END))*100 "

cQueryUPD+= " SET D3_RATEIO=((D3_QUANT)/( "
cQueryUPD+= " (SELECT SUM(D3_QUANT) FROM "+RetSqlName("SD3")+" D32  "
cQueryUPD+= " 		WHERE D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF IN ('PR0','PR1') AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S') "

/* Alterado em 10/02/2020 ---> Versใo 12.1.25 mudou m้todo de cแlculo da proporcionaliza็ใo (Cแlculo agora leva em considera็ใo o percentual direto em rela็ใo a quantidade produzida) 
cQueryUPD+= " -ISNULL((SELECT SUM(D3_QUANT) FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF IN ('PR0','PR1') AND D32.D_E_L_E_T_<>'*' "
cQueryUPD+= "        AND D32.D3_ESTORNO<>'S' AND D32.D3_NUMSEQ<SD3.D3_NUMSEQ),0) "
*/

cQueryUPD+= " ))*100 "

cQueryUPD+= " FROM "+RetSqlTab("SD3") //// +", "+RetSqlTab("SC2")
cQueryUPD+= " WHERE  "        
cQueryUPD+= " D3_FILIAL='"+xFilial("SD3")+"' AND D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D3_ESTORNO<>'S' AND D3_CF LIKE 'PR%' AND "+RetSQLDel("SD3")+" AND D3_QUANT<>0 AND "
////cQueryUPD+= " C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM=SUBSTRING(D3_OP,1,6) AND C2_ITEM=SUBSTRING(D3_OP,7,2) AND C2_SEQUEN=SUBSTRING(D3_OP,9,3) AND "+RetSQLDel("SC2")+" AND "
///  alterado 05/04/2018 --- cQueryUPD+= " NOT EXISTS (SELECT D3_CF FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF IN ('RE1','DE1') AND D32.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D32.D3_COD NOT LIKE 'MOD%') "
cQueryUPD+= " EXISTS (SELECT D3_CF FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF IN ('RE0','RE6','RE5','DE0','DE6','DE5') AND D32.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D32.D3_COD NOT LIKE 'MOD%') "

cQueryUPD+= " AND D3_OP BETWEEN '"+mv_par02+"' AND  '"+mv_par03+"'" 

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do rateio :" + TCSQLError(),{"Voltar"})
    Return
Endif

/// Update produ็๕es com requisi็๕es automแticas ///
/* alterado em 05/04/2018
cQueryUPD:= " UPDATE "+RetSqlName("SD3")
cQueryUPD+= "  SET D3_RATEIO=((D3_QUANT)/((D3_QUANT)+"
cQueryUPD+= "  ISNULL((SELECT SUM(D3_QUANT) FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=D31.D3_FILIAL AND D32.D3_OP=D31.D3_OP AND D32.D3_CF IN ('PR0','PR1') AND D32.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D32.D3_NUMSEQ>D31.D3_NUMSEQ), 0)))*100 "
cQueryUPD+= "  FROM "+RetSqlName("SD3")+" D31 "
cQueryUPD+= "  WHERE "
cQueryUPD+= "  D31.D3_FILIAL='"+xFilial("SD3")+"' AND D31.D3_CF LIKE 'PR%' AND D31.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D31.D_E_L_E_T_<>'*' AND D31.D3_ESTORNO<>'S' AND D3_QUANT<>0 AND "
cQueryUPD+= "  EXISTS (SELECT D3_CF FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=D31.D3_FILIAL AND D32.D3_OP=D31.D3_OP AND D32.D3_CF IN ('RE1','DE1') AND D32.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D3_COD NOT LIKE 'MOD%') "
*/

cQueryUPD:= " UPDATE "+RetSqlName("SD3")
cQueryUPD+= "  SET D3_RATEIO=100
cQueryUPD+= "  FROM "+RetSqlName("SD3")+" D31 "
cQueryUPD+= "  WHERE "
cQueryUPD+= "  D31.D3_FILIAL='"+xFilial("SD3")+"' AND D31.D3_CF LIKE 'PR%' AND D31.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D31.D_E_L_E_T_<>'*' AND D31.D3_ESTORNO<>'S' AND D3_QUANT<>0 AND "
cQueryUPD+= "  NOT EXISTS (SELECT D3_CF FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=D31.D3_FILIAL AND D32.D3_OP=D31.D3_OP AND D32.D3_CF IN ('RE0','RE6','RE5','DE0','DE6','DE5') AND D32.D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D3_COD NOT LIKE 'MOD%') "

cQueryUPD+= " AND D3_OP BETWEEN '"+mv_par02+"' AND  '"+mv_par03+"'" 

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do rateio :" + TCSQLError(),{"Voltar"})
    Return
Endif

/*   //// Retirado em 14/05/2021 ap๓s altera็ใo do conceito da TOTVS no cแlculo do m้dio onde deve ser preenchido apenas o percentual relativo a produ็ใo para aloca็ใo do custo.
///// anteriormente era necessแrio informa 100% no ultimo movimento para que o sistema alocasse o saldo total do m๊s na OP.

*/

cQueryUPD:= " UPDATE "+RetSqlName("SD3")
cQueryUPD+= "  SET D3_RATEIO=100 "
cQueryUPD+= " FROM "+RetSqlTab("SD3")+", "+RetSqlTab("SC2")
cQueryUPD+= "  WHERE "
cQueryUPD+= "  D3_FILIAL='"+xFilial("SD3")+"' AND D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D3_ESTORNO<>'S' AND D3_CF LIKE 'PR%' AND SD3.D_E_L_E_T_<>'*' AND  D3_QUANT<>0 AND "
cQueryUPD+= "  C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM=SUBSTRING(D3_OP,1,6) AND C2_ITEM=SUBSTRING(D3_OP,7,2) AND C2_SEQUEN=SUBSTRING(D3_OP,9,3) AND SC2.D_E_L_E_T_<>'*' "
cQueryUPD+= "  AND C2_DATRF LIKE '"+SUBS(DTOS(mv_par01),1,6)+"%'  "
cQueryUPD+= "  AND SD3.R_E_C_N_O_=(SELECT MAX(D32.R_E_C_N_O_) FROM "+RetSqlName("SD3")+" D32 WHERE D32.D3_FILIAL=SD3.D3_FILIAL AND D32.D3_OP=SD3.D3_OP AND D32.D3_CF LIKE 'PR%' AND D32.D3_ESTORNO<>'S' AND D32.D_E_L_E_T_<>'*') "

cQueryUPD+= " AND D3_OP BETWEEN '"+mv_par02+"' AND  '"+mv_par03+"'" 

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do rateio :" + TCSQLError(),{"Voltar"})
    Return
Endif


/// Update produ็๕es com QUANTIDADE ZERADA (PERDAS - REVISAR CONCEITO DE DESTINACAO DE PERDAS) ///
cQueryUPD:= " UPDATE "+RetSqlName("SD3")
cQueryUPD+= " SET D3_RATEIO=0 "
cQueryUPD+= " FROM "+RetSqlTab("SD3") //// +", "+RetSqlTab("SC2")
cQueryUPD+= " WHERE
cQueryUPD+= " D3_FILIAL='"+xFilial("SD3")+"' AND D3_EMISSAO BETWEEN '"+DTOS(GetMV("MV_ULMES")+1)+"' AND '"+DTOS(mv_par01)+"' AND D3_ESTORNO<>'S' AND D3_CF LIKE 'PR%' AND "+RetSQLDel("SD3")+" AND D3_QUANT=0 "

cQueryUPD+= " AND D3_OP BETWEEN '"+mv_par02+"' AND  '"+mv_par03+"'" 

nStatus := 	TCSQLExec(cQueryUPD)


If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do rateio :" + TCSQLError(),{"Voltar"})
    Return
Else
	Aviso("Processamento","Cแlculo do rateio realizado com sucesso!",{"Voltar"})
Endif


/*
UPDATE 
SD3010
SET D3_RATEIO=(D3_QUANT/(D3_QUANT+
ISNULL((SELECT SUM(D3_QUANT) FROM SD3010 D32 WHERE D32.D3_FILIAL=D31.D3_FILIAL AND D32.D3_OP=D31.D3_OP AND D32.D3_CF IN ('PR0','PR1') AND D32.D3_EMISSAO BETWEEN '20170101' AND '20170131' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D32.D3_NUMSEQ>D31.D3_NUMSEQ), 0)))*100
FROM SD3010 D31
WHERE
D31.D3_FILIAL='01' AND D31.D3_CF LIKE 'PR%' AND D31.D3_EMISSAO BETWEEN '20170101' AND '20170131' AND D31.D_E_L_E_T_<>'*' AND D31.D3_ESTORNO<>'S' AND
EXISTS (SELECT D3_CF FROM SD3010 D32 WHERE D32.D3_FILIAL=D31.D3_FILIAL AND D32.D3_OP=D31.D3_OP AND D32.D3_CF IN ('RE1','DE1') AND D32.D3_EMISSAO BETWEEN '20170101' AND '20170131' AND D32.D_E_L_E_T_<>'*' AND D32.D3_ESTORNO<>'S' AND D3_COD NOT LIKE 'MOD%')
*/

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

U_XPutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
U_XPutSx1(cPerg,"02","OP de"							,"","","mv_ch2","C",13,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})
U_XPutSx1(cPerg,"03","OP ate"							,"","","mv_ch3","C",13,0,1,"G","",""	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo m้dio)"},{""},{""})

RestArea(aArea)

Return 
