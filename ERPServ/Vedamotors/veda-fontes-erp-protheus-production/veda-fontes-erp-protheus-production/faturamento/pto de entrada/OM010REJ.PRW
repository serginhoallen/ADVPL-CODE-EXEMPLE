#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOM010REJ  บAutor  ณFabricio Cargnin    บ Data ณ  06/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE para complementar o filtro do reajuste da tabela de      บฑฑ
ฑฑบ          ณpre็os.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function OM010REJ()
***********************
Local cQuery	:=ParamIXB[1]
Local cPerg		:="VCOM010REJ"
Local cCondicao	:=""

fAjustSX1(cPerg)                                   

If Pergunte(cPerg,.T.)
   cCondicao:= "  AND (SELECT B1_POSIPI FROM "+RetSqlTab("SB1")+" WHERE "+RetSqlFil("SB1")+" AND B1_COD=DA1_CODPRO AND "+RetSqlDel("SB1")+") BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'  "
   cCondicao+= "  AND (SELECT B1_PROC FROM "+RetSqlTab("SB1")+" WHERE "+RetSqlFil("SB1")+" AND B1_COD=DA1_CODPRO AND "+RetSqlDel("SB1")+") BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
   If !Empty(mv_par05)
   		cCondicao+= "  AND (SELECT B1_TIPO FROM "+RetSqlTab("SB1")+" WHERE "+RetSqlFil("SB1")+" AND B1_COD=DA1_CODPRO AND "+RetSqlDel("SB1")+") IN "+FormatIn( Alltrim(mv_par05), ";" )+"  "
   Endif
Else
   cCondicao:=" AND 1<>1 " /// Caso usuแrio cancelar tela de parโmetros retorna condi็ใo que nใo reajusta nenhum item
Endif

cQuery:=fAjustQuery(cQuery,cCondicao)

Pergunte("OMS011",.F.) /// Restaura pergunta padrใo

Return cQuery

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOM010REJ  บAutor  ณFabricio Cargnin    บ Data ณ  06/06/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria perguntas personalizadas                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjustSX1(cPerg)
********************************

aTam := TamSX3("B1_POSIPI")
aHelpPor := {}
aAdd(aHelpPor, "NCM Inicial 							 ")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")
PutSx1(cPerg,"01","NCM De ? ","","","mv_ch1",aTam[3],aTam[1],aTam[2],0,"G","","SYD","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("B1_POSIPI")
aHelpPor := {}
aAdd(aHelpPor, "NCM Final	 							 ")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")
PutSx1(cPerg,"02","NCM Ate ? ","","","mv_ch2",aTam[3],aTam[1],aTam[2],0,"G","","SYD","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("B1_PROC")
aHelpPor := {}
aAdd(aHelpPor, "Fornecedor padrใo inicial				")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")
PutSx1(cPerg,"03","Fornecedor de ? ","","","mv_ch3",aTam[3],aTam[1],aTam[2],0,"G","","SA2VD","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("B1_PROC")
aHelpPor := {}
aAdd(aHelpPor, "Fornecedor padrใo final				")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")
PutSx1(cPerg,"04","Fornecedor ate ? ","","","mv_ch4",aTam[3],aTam[1],aTam[2],0,"G","","SA2VD","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
aAdd(aHelpPor, "Informe os tipos separados por ;")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")

U_XPutSx1(cPerg,"05","Tp.Produto(separados por ;) ? ","","","mv_ch5","C",50,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,{},{})


Return     


Static Function fAjustQuery(cQuery,cCondicao)
*********************************************
Local nPosOrdem:=At("ORDER BY",cQuery)

If nPosOrdem<>0
	cQuery:=Subs(cQuery,1,nPosOrdem-1)+cCondicao+Subs(cQuery,nPosOrdem)
Else
	cQuery+=cCondicao
Endif

Return cQuery

