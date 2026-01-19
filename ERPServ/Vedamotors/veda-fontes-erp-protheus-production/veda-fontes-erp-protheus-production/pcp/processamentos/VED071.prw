#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณANJ792    บAutor  ณFabricio Cargnin    บ Data ณ  11/05/2015 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de aglutinacao de empenhos de OPs                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ VedaMotors                                                บฑฑ
ฑฑบUso       ณ Rotina desenvolvida para aglutina็ใo de empenhos gerados  บฑฑ
ฑฑบUso       ณ para um mesmo produto e OP pelo sistema.                  บฑฑ
ฑฑบUso       ณ O programa farแ a aglutina็ใo do empenho considerando os  บฑฑ
ฑฑบUso       ณ dados de OP e Sequencia (TRT)                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function VED071()
**********************
Local nOpca 	:= 0
Local aSays		:={}
Local aButtons	:={}
Private cCadastro := "Aglutinacao de Empenhos"

fSetSX1("VED071")

oDlgBatch := MsDialog():New(01,01,200,360,OemToAnsi("Aglutinacao de Empenhos"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

TSay():New(010,005,{|| "Essa Rotina tem por objetivo aglutinar os empenhos de produtos"},oDlgBatch,,,,,,.T.)
TSay():New(020,005,{|| "por OP e Sequ่ncia (TRT)" },oDlgBatch,,,,,,.T.)

TButton():New(80,070,"Processar",oDlgBatch,{|| fProcessa()},50,12,,,,.T.)

Activate MSDialog oDlgBatch Centered

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfProcessa บAutor  ณFabricio Cargnin    บ Data ณ  11/05/2015 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa a aglutinacao                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fProcessa()
***************************
Local cPerg:= "VED071"

if !Pergunte(cPerg,.T.)
	Return
Endif

bAction := {|| fProcDados() }

oProcess := MsNewProcess():New( bAction, "Processando", "Aguarde",.T.)
oProcess:Activate()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfProcDadosบAutor  ณFabricio Cargnin    บ Data ณ  04/16/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa os dados.                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fProcDados(cAno, cMes)
**************************************
Local cQuery

cQuery:=" SELECT D4_OP, D4_COD, D4_TRT , COUNT(*) CONT , SUM(D4_QUANT) D4_QUANT, SUM(D4_QTDEORI) D4_QTDEORI, SUM(D4_QTSEGUM) D4_QTSEGUM
cQuery+=" FROM "+RetSqlName("SD4")+" SD4 ,"+RetSqlName("SC2")+" SC2 "
cQuery+=" WHERE "+RetSqlCond("SD4")
cQuery+=" 		AND "+RetSqlCond("SC2")
cQuery+=" 		AND C2_NUM+C2_ITEM+C2_SEQUEN=D4_OP "
cQuery+="   	AND D4_OP BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery+="   	AND C2_EMISSAO BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
cQuery+=" GROUP BY D4_OP, D4_COD, D4_TRT "
cQuery+=" HAVING COUNT(*)>1 "


If Select("QRY") <> 0
	QRY->(dbCloseArea())
Endif

TCQuery cQuery Alias "QRY" New

oProcess:SetRegua2(0)
SD4->(DBSetOrder(1))

oProcess:IncRegua1( "Aglutinando OPs") //--"Filial: "

While QRY->(!EOF())

	oProcess:IncRegua2("Aglutinando OP "+QRY->D4_OP) 
	
	If SD4->(DBSeek(xFilial("SD4")+QRY->D4_COD+QRY->D4_OP+QRY->D4_TRT))

		RecLock("SD4",.F.)
	    SD4->D4_ZQUANT	:=SD4->D4_QUANT
	    SD4->D4_ZQTDEOR	:=SD4->D4_QTDEORI
	    SD4->D4_QUANT	:=QRY->D4_QUANT
	    SD4->D4_QTDEORI	:=QRY->D4_QTDEORI
	    SD4->D4_QTSEGUM	:=QRY->D4_QTSEGUM
		SD4->(MsUnLock())

        SD4->(DBSkip())

        While SD4->D4_OP==QRY->D4_OP.and. xFilial("SD4")==SD4->D4_FILIAL .and.;
         	SD4->(!EOF()) .and. SD4->D4_COD==QRY->D4_COD .and.SD4->D4_TRT==QRY->D4_TRT

			RecLock("SD4",.F.)
		    SD4->D4_ZQUANT	:=SD4->D4_QUANT
		    SD4->D4_ZQTDEOR	:=SD4->D4_QTDEORI
			SD4->(MsUnLock())

			RecLock("SD4",.F.)
			SD4->(DBDelete())
			SD4->(MsUnLock())

        	SD4->(DBSkip())
        End
	Endif

	oProcess:IncRegua1( "Aglutinando OPs") //--"Filial: "
	QRY->(dbSkip())

End


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfSetSX1    บAutor  ณFabricio Cargnin    บ Data ณ  04/16/15  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Perguntas para Consulta.                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fSetSX1(cPerg)
******************************
Local aHelpPor := {}

aTam := TamSX3("D4_OP")
aHelpPor := {}
aAdd(aHelpPor, "Informe a OP INICIAL                     ")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")
PutSx1(cPerg,"01","OP De ? ","","","mv_ch0",aTam[3],aTam[1],aTam[2],0,"G","","SC2","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("D4_OP")
aHelpPor := {}
aAdd(aHelpPor, "Informe a OP FINAL                       ")
aAdd(aHelpPor, "                                         ")
aAdd(aHelpPor, "                                         ")
PutSx1(cPerg,"02","OP Ate? ","","","mv_ch1",aTam[3],aTam[1],aTam[2],0,"G","","SC2","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("D4_DATA ")
aHelpPor := {}
aAdd(aHelpPor, "Informe a data INICIAL de geracao de OP " )
aAdd(aHelpPor, "para processamento.                     " )
aAdd(aHelpPor, "                                        " )
PutSx1(cPerg,"03",OemToAnsi("Data de Emissao de ?"),"","","mv_ch2",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aTam := TamSX3("D4_DATA ")
aHelpPor := {}
aAdd(aHelpPor, "Informe a data FINAL   de geracao de OP " )
aAdd(aHelpPor, "para processamento.                     " )
aAdd(aHelpPor, "                                        " )
PutSx1(cPerg,"04",OemToAnsi("Data de Emissao Ate?"),"","","mv_ch3",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})

Return

