#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDM330   บAutor  ณFabricio Cargnin    บ Data ณ  21/08/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReprocessa o custo de entrada da empresa 99 baseado no custoบฑฑ
ฑฑบ          ณde saida da empresa 01 (VedaMotors)                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDCUS99()
***********************
Local cPerg:="VEDCUS99"

If cEmpAnt<>"99"
	Alert("Esta fun็ใo ้ de uso exclusivo da empresa 99 (TESTE Servitec).")
	Return
Endif

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	MsgRun("Aguarde","Aguarde, recalculando custo de entrada na filial 99 ...",{|| fProcessa()})
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDM330   บAutor  ณFabricio Cargnin    บ Data ณ  11/21/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento do cแlculo dos custos de entrada             บฑฑ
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

cQueryUPD:= " UPDATE SD1990 "
cQueryUPD+= " 	SET D1_CUSTO=D1_QUANT*( SELECT SUM(D2_CUSTO1)/SUM(D2_QUANT) FROM SD2010 SD2 WHERE "
cQueryUPD+= " 			D2_FILIAL='01' AND D2_DOC=D1_DOC AND D2_SERIE=D1_SERIE AND D2_COD=D1_COD AND " 
cQueryUPD+= " 			D2_EMISSAO=D1_EMISSAO AND SD2.D_E_L_E_T_<>'*') "
cQueryUPD+= " FROM SD1990 "
cQueryUPD+= " WHERE "
cQueryUPD+= " D1_FILIAL='"+xFilial("SD1")+"' AND D1_DTDIGIT BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND SD1990.D_E_L_E_T_<>'*' AND "
cQueryUPD+= " D1_FORNECE='005720' AND "
cQueryUPD+= " EXISTS ( SELECT D2_QUANT FROM SD2010 SD2 WHERE "
cQueryUPD+= " D2_FILIAL=D1_FILIAL AND D2_DOC=D1_DOC AND D2_SERIE=D1_SERIE AND D2_COD=D1_COD AND " 
cQueryUPD+= " D2_EMISSAO=D1_EMISSAO AND SD2.D_E_L_E_T_<>'*') "

nStatus := 	TCSQLExec(cQueryUPD)

If (nStatus < 0)
	Aviso("Inconsist๊ncia","Erro ao processar cแlculo do rateio :" + TCSQLError(),{"Voltar"})
Else
	Aviso("Finalizado","Cแlculo do custo de entrada de remessas finalizado com sucesso!",{"OK"})
Endif

Return


Static Function fAjusSX1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","Data De"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Digitacao De"},{""},{""})
U_XPutSx1(cPerg,"02","Data Ate"	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Digitacao Ate"},{""},{""})


Return
