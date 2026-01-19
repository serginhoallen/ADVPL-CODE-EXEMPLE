#include "FINR140.CH"
#Include "PROTHEUS.Ch"
#INCLUDE "fwcommand.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED362      บAutor  Willian Wamser    บ Data ณ  23/10/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina criada para criar os PR (Provis๓rios) de impostos naบฑฑ
ฑฑบDesc.     ณ tabela SE2010.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED362()

	fProcessa()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED362      บAutor  Willian Wamser    บ Data ณ  27/10/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria็ใo dos parโmetros dentro da SX1.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusteSx1(cPerg)
	**********************************

	//Impostos normais - Gerar
	U_xPutSx1(cPerg,"01","PIS"		                    ,"","","mv_ch1","N",1,0,1,"C","","","","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"02","COFINS"		                ,"","","mv_ch2","N",1,0,1,"C","","","","","mv_par02","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"03","IPI"		                    ,"","","mv_ch3","N",1,0,1,"C","","","","","mv_par03","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"04","ICMS"		                    ,"","","mv_ch4","N",1,0,1,"C","","","","","mv_par04","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"05","ICMS DIFAL"		            ,"","","mv_ch5","N",1,0,1,"C","","","","","mv_par05","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"06","ICMS Contribuicao"            ,"","","mv_ch6","N",1,0,1,"C","","","","","mv_par06","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"07","CSLL"		                    ,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"08","IRPJ"		                    ,"","","mv_ch8","N",1,0,1,"C","","","","","mv_par08","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"09","Comissao"		                ,"","","mv_ch9","N",1,0,1,"C","","","","","mv_par09","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})

	//Folha de pagamento - Gerar
	U_xPutSx1(cPerg,"10","Folha Pagamento"	            ,"","","mv_ch10","N",1,0,1,"C","","","","","mv_par10","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"11","FGTS"		                    ,"","","mv_ch11","N",1,0,1,"C","","","","","mv_par11","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"12","INSS"		                    ,"","","mv_ch12","N",1,0,1,"C","","","","","mv_par12","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"13","IRRF"		                    ,"","","mv_ch13","N",1,0,1,"C","","","","","mv_par13","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})

	//Impostos normais - Ignorar
	U_xPutSx1(cPerg,"14","Ig. PIS M๊s Atual"            ,"","","mv_ch14","N",1,0,1,"C","","","","","mv_par14","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"15","Ig. COFINS M๊s Atual"         ,"","","mv_ch15","N",1,0,1,"C","","","","","mv_par15","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"16","Ig. IPI M๊s Atual"            ,"","","mv_ch16","N",1,0,1,"C","","","","","mv_par16","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"17","Ig. ICMS M๊s Atual"           ,"","","mv_ch17","N",1,0,1,"C","","","","","mv_par17","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"18","Ig. ICMS DIFAL M๊s Atual"     ,"","","mv_ch18","N",1,0,1,"C","","","","","mv_par18","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"19","Ig. ICMS CONT. M๊s Atual"     ,"","","mv_ch19","N",1,0,1,"C","","","","","mv_par19","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"20","Ig. CSLL M๊s Atual"           ,"","","mv_ch20","N",1,0,1,"C","","","","","mv_par20","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"21","Ig. IRPJ M๊s Atual"           ,"","","mv_ch21","N",1,0,1,"C","","","","","mv_par21","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"22","Ig. Comissao M๊s Atual"       ,"","","mv_ch22","N",1,0,1,"C","","","","","mv_par22","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})

	//Folha de pagamento - Ignorar
	U_xPutSx1(cPerg,"23","Ig. Fol. Pag. M๊s Atual"      ,"","","mv_ch23","N",1,0,1,"C","","","","","mv_par23","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"24","Ig. FGTS M๊s Atual"           ,"","","mv_ch24","N",1,0,1,"C","","","","","mv_par24","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"25","Ig. INSS M๊s Atual"           ,"","","mv_ch25","N",1,0,1,"C","","","","","mv_par25","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"26","Ig. IRRF M๊s Atual"           ,"","","mv_ch26","N",1,0,1,"C","","","","","mv_par26","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})

	//Exclusใo especifica
	/*
        U_xPutSx1(cPerg,"27","Apaga PIS"		            ,"","","mv_ch27","N",1,0,1,"C","","","","","mv_par27","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"28","Apaga COFINS"		            ,"","","mv_ch28","N",1,0,1,"C","","","","","mv_par28","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	U_xPutSx1(cPerg,"29","Apaga IPI"		            ,"","","mv_ch29","N",1,0,1,"C","","","","","mv_par29","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
        */
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED362      บAutor  Willian Wamser    บ Data ณ  23/10/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina aonde processa os dados.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcessa()

	Local cPerg	:= 'VED362'
	Local aIgnorar:={}

	Local nParam1:=0
	Local nParam2:=0
	Local nParam3:=0
	Local nParam4:=0
	Local nParam5:=0
	Local nParam6:=0
	Local nParam7:=0
	Local nParam8:=0
	Local nParam9:=0
	Local nParam10:=0
	Local nParam11:=0
	Local nParam12:=0
	Local nParam13:=0
	Local nParam14:=0
	Local nParam15:=0
	Local nParam16:=0
	Local nParam17:=0
	Local nParam18:=0
	Local nParam19:=0
	Local nParam20:=0
	Local nParam21:=0
	Local nParam22:=0
	Local nParam23:=0
	Local nParam24:=0
	Local nParam25:=0
	Local nParam26:=0
	//Local nParam27:=0
	//Local nParam28:=0
	//Local nParam29:=0

	Local aRetorno:={}
	Local aDFolhaWf:={}
	lOCAL aGeraImp:={}

	fAjusteSx1(cPerg)
	If(Aviso("Provis๓rios de Impostos/Folha","Este processo irแ apagar os provis๓rios de impostos e folha de pagamento antigos. Deseja realmente inserir os provis๓rios de impostos e folha de pagamento novos?",{"Sim","Nใo"})=1)
		If(Pergunte(cPerg,.T.))

			/*
			If(mv_par27=1 .or. mv_par28=1 .or.mv_par29=1)

				If(Aviso("Provis๓rios de Impostos/Folha","Os parโmetros de exclusใo de PIS, COFINS ou IPI estใo marcados, isso farแ que o sistema nใo gere esses impostos e exclua o que existir deles no perํodo. Deseja realmente excluir esses impostos?",{"Sim","Nใo"})=2)
					Aviso("Provis๓rios de Impostos/Folha","Opera็ใo abortada!",{"Ok"})
					Return
				EndIf
			EndIf
                        */

			AAdd(aGeraImp,mv_par01)
			AAdd(aGeraImp,mv_par02)
			AAdd(aGeraImp,mv_par03)
			AAdd(aGeraImp,mv_par04)
			AAdd(aGeraImp,mv_par05)
			AAdd(aGeraImp,mv_par06)
			AAdd(aGeraImp,mv_par07)
			AAdd(aGeraImp,mv_par08)
			AAdd(aGeraImp,mv_par09)
			AAdd(aGeraImp,mv_par10)
			AAdd(aGeraImp,mv_par11)
			AAdd(aGeraImp,mv_par12)
			AAdd(aGeraImp,mv_par13)
			/*
                        AAdd(aGeraImp,mv_par27)
			AAdd(aGeraImp,mv_par28)
			AAdd(aGeraImp,mv_par29)
                        */

			AAdd(aIgnorar, mv_par14) //1 - Ig. PIS M๊s Atual
			AAdd(aIgnorar, mv_par15) //2 - Ig. COFINS M๊s Atual
			AAdd(aIgnorar, mv_par16) //3 - Ig. IPI M๊s Atual
			AAdd(aIgnorar, mv_par17) //4 - Ig. ICMS M๊s Atual
			AAdd(aIgnorar, mv_par18) //5 - Ig. ICMS DIFAL M๊s Atual
			AAdd(aIgnorar, mv_par19) //6 - Ig. ICMS CONT. M๊s Atual
			AAdd(aIgnorar, mv_par20) //7 - Ig. CSLL M๊s Atual
			AAdd(aIgnorar, mv_par21) //8 - Ig. IRPJ M๊s Atual
			AAdd(aIgnorar, mv_par22) //9 - Ig. Comissao M๊s Atual
			AAdd(aIgnorar, mv_par23) //10 - Ig. Fol. Pag. M๊s Atual
			AAdd(aIgnorar, mv_par24) //11 - Ig. FGTS M๊s Atual
			AAdd(aIgnorar, mv_par25) //12 - Ig. INSS M๊s Atual
			AAdd(aIgnorar, mv_par26) //13 - Ig. IRRF M๊s Atual

			MsgRun("Aguarde, excluํndo os provis๓rios antigos..","Provis๓rios de Impostos/Folha",{|| fExcluiSE2(aIgnorar)})

			If((mv_par01=1).or.(mv_par02=1).or.(mv_par03=1).or.(mv_par04=1).or.(mv_par05=1).or.(mv_par06=1).or.(mv_par07=1).or.(mv_par08=1).or.(mv_par09=1)/*.or.(mv_par27=1).or.(mv_par28=1).or.(mv_par29=1)*/)

				nParam1:=mv_par01
				nParam2:=mv_par02
				nParam3:=mv_par03
				nParam4:=mv_par04
				nParam5:=mv_par05
				nParam6:=mv_par06
				nParam7:=mv_par07
				nParam8:=mv_par08
				nParam9:=mv_par09
				nParam10:=mv_par10
				nParam11:=mv_par11
				nParam12:=mv_par12
				nParam13:=mv_par13
				nParam14:=mv_par14
				nParam15:=mv_par15
				nParam16:=mv_par16
				nParam17:=mv_par17
				nParam18:=mv_par18
				nParam19:=mv_par19
				nParam20:=mv_par20
				nParam21:=mv_par21
				nParam22:=mv_par22
				nParam23:=mv_par23
				nParam24:=mv_par24
				nParam25:=mv_par25
				nParam26:=mv_par26
				/*
                                nParam27:=mv_par27
				nParam28:=mv_par28
				nParam29:=mv_par29
                                */
				MsgRun("Aguarde, inserindo os novos provis๓rios..","Provis๓rios de Impostos/Folha",{|| aRetorno:=fInsereSE2(aIgnorar)})

				mv_par01:=nParam1
				mv_par02:=nParam2
				mv_par03:=nParam3
				mv_par04:=nParam4
				mv_par05:=nParam5
				mv_par06:=nParam6
				mv_par07:=nParam7
				mv_par08:=nParam8
				mv_par09:=nParam9
				mv_par10:=nParam10
				mv_par11:=nParam11
				mv_par12:=nParam12
				mv_par13:=nParam13
				mv_par13:=nParam13
				mv_par14:=nParam14
				mv_par15:=nParam15
				mv_par16:=nParam16
				mv_par17:=nParam17
				mv_par18:=nParam18
				mv_par19:=nParam19
				mv_par20:=nParam20
				mv_par21:=nParam21
				mv_par22:=nParam22
				mv_par23:=nParam23
				mv_par24:=nParam24
				mv_par25:=nParam25
				mv_par26:=nParam26

                                /*
                                mv_par27:=nParam27
				mv_par28:=nParam28
				mv_par29:=nParam29
                                */

			EndIf

			If((mv_par10=1).or.(mv_par11=1).or.(mv_par12=1).or.(mv_par13=1))
				MsgRun("Aguarde, inserindo os novos provis๓rios da folha..","Provis๓rios de Impostos/Folha",{|| aDFolhaWf:=fInsFolSE2(aIgnorar)})
			EndIf

			Aviso("Provis๓rios de Impostos/Folha","Registros criados com sucesso!",{"Ok"})

			If(Len(aRetorno)>0 .AND. Len(aDFolhaWf)>0)
				U_VED383(aRetorno[1],aRetorno[2],aRetorno[3],aRetorno[4],aDFolhaWf)
			ElseIf(Len(aRetorno)>0 .AND. Len(aDFolhaWf)<=0)
				U_VED383(aRetorno[1],aRetorno[2],aRetorno[3],aRetorno[4],aDFolhaWf)
			ElseIf(Len(aRetorno)<=0 .AND. Len(aDFolhaWf)>0)
				U_VED383({},aIgnorar,RetCodUsr(),aGeraImp,aDFolhaWf)
			EndIf

                Else
                        Aviso("Provis๓rios de Impostos/Folha","Opera็ใo abortada!",{"Ok"})
		Endif
	Else
		Aviso("Provis๓rios de Impostos/Folha","Opera็ใo abortada!",{"Ok"})
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED362     บAutor  Willian Wamser    บ Data ณ  15/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na tabela SE2.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereSE2(aIgnorar)

	Local aDadosTit:={}
	Local aGeraImp:={}
	Local cQuery:=""
	Local cNumTit:=""
	Local dDtAtual:=dDataBase //Date()
	Local dDtVenc:=Date()
	Local dDtEmissao:=FirstDate(dDtAtual)
	//Local dDtPeriodo:=Date()
	Local lMsErroAuto:=.F.

        /*Local lPosterPis:=.F.
        Local lPosMesCof:=.F.
        Local lPosMesIpi:=.F.
        Local lPosMesIcm:=.F.
        Local lPosMesIcdf:=.F.
        Local lPosMesIcco:=.F.
        Local lPosMesCsll:=.F.
        Local lPosMesIrpj:=.F.
        Local lPosMesComi:=.F.
                
        Local lSvPis:=.F.
        Local lSvCofins:=.F.
        Local lSvIpi:=.F.
        Local lSvIcms:=.F.
        Local lSvIcmsDif:=.F.
        Local lSvIcmsCon:=.F.
        Local lSvCsll:=.F.
        Local lSvIrpj:=.F.
        Local lSvComiss:=.F.
        
        Local vPis:=0
        Local vCofins:=0
        Local vIpi:=0
        Local vIcms:=0
        Local vIcmsDifal:=0
        Local vIcmsContr:=0
        Local vCsll:=0
        Local vIrpj:=0
        Local vComissao:=0*/

        //Variaveis para log
        Local aLinhaWf:={}

        Local nBaseFat:=0
        Local nPisWf:=0
        Local nCofinsWf:=0
        Local nIpiWf:=0
        Local nIcmsWf:=0
        Local nIcmsDfWf:=0
        Local nIcmsCtbWf:=0
        Local nCsllWf:=0
        Local nIrpjWf:=0
        Local nComissWf:=0
        Local nSeqReg:=1

        Local lTotaliza:=.F.
        Local aRetorno:={}
    
        cQuery+=" select  "
        cQuery+="   CAST( "
        cQuery+="       CAST(ANO AS VARCHAR) + '-' + CAST(MES AS VARCHAR) + CAST('-01' AS VARCHAR) "
        cQuery+="   AS DATE) AS PERIODO, "
        cQuery+="   SUM(VALOR) AS VALOR, "
        /*cQuery+="   (SUM(VALOR) * 0.0065) AS PIS, "
        cQuery+="   (SUM(VALOR) * 0.0309) AS COFINS, "
        cQuery+="   (SUM(VALOR) * 0.0453) AS IPI, "
        cQuery+="   (SUM(VALOR) * 0.0233) AS ICMS, "
        cQuery+="   (SUM(VALOR) * 0.0022) AS ICMS_DIFAL, "
        cQuery+="   (SUM(VALOR) * 0.0015) AS ICMSCONTRIB, "
        cQuery+="   (SUM(VALOR) * 0.0134) AS CSLL, "
        cQuery+="   (SUM(VALOR) * 0.0258) AS IRPJ, "
        cQuery+="   (SUM(VALOR) * 0.0426) AS COMISSAO "*/
        cQuery+="   (SUM(VALOR) * 0.0091) AS PIS, "
        cQuery+="   (SUM(VALOR) * 0.0428) AS COFINS, "
        cQuery+="   (SUM(VALOR) * 0.0392) AS IPI, "
        cQuery+="   (SUM(VALOR) * 0.0370) AS ICMS, "
        cQuery+="   (SUM(VALOR) * 0.0018) AS ICMS_DIFAL, "
        cQuery+="   (SUM(VALOR) * 0.0013) AS ICMSCONTRIB, "
        cQuery+="   (SUM(VALOR) * 0.0158) AS CSLL, "
        cQuery+="   (SUM(VALOR) * 0.0299) AS IRPJ, "
        cQuery+="   (SUM(VALOR) * 0.0429) AS COMISSAO "
        cQuery+=" from( "
        cQuery+="     select YEAR(F2_EMISSAO) ANO, "
        cQuery+="       MONTH(F2_EMISSAO) MES, "
        cQuery+="       SUM(D2_TOTAL) VALOR "
        cQuery+="     FROM "+RetSqlName("SF2")+" AS SF2   "
        cQuery+="       INNER JOIN "+RetSqlName("SD2")+" AS SD2   ON SD2.D2_FILIAL = SF2.F2_FILIAL "
        cQuery+="       AND SD2.D2_DOC = SF2.F2_DOC "
        cQuery+="       AND SD2.D2_SERIE = SF2.F2_SERIE "
        cQuery+="       AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
        cQuery+="       AND SD2.D2_LOJA = SF2.F2_LOJA "
        cQuery+="       AND SD2.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SF4")+" AS SF4   ON SF4.F4_CODIGO = SD2.D2_TES "
        cQuery+="       AND SF4.D_E_L_E_T_ <> '*' "
        cQuery+="       AND SF4.F4_DUPLIC = 'S' "
        cQuery+="       INNER JOIN "+RetSqlName("SB1")+" AS SB1   ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
        cQuery+="       AND SB1.B1_COD = SD2.D2_COD "
        cQuery+="       AND SB1.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SA1")+" AS SA1   ON SA1.A1_COD = F2_CLIENTE "
        cQuery+="       AND SA1.A1_LOJA = F2_LOJA "
        cQuery+="       AND SA1.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SA3")+" AS SA3   ON SA3.A3_COD = F2_VEND1 "
        cQuery+="       AND SA3.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT JOIN "+RetSqlName("SZV")+" AS SZV   ON SZV.ZV_GRUPO = SB1.B1_GRVENDA "
        cQuery+="       AND SZV.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT JOIN "+RetSqlName("CT1")+" AS CT1   ON SA1.A1_CTAREC = CT1.CT1_CONTA "
        cQuery+="       AND CT1.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT JOIN "+RetSqlName("ACY")+" AS ACY   ON SA1.A1_GRPVEN = ACY.ACY_GRPVEN "
        cQuery+="       AND ACY.D_E_L_E_T_ <> '*' "
        cQuery+="     WHERE F2_EMISSAO >= '"+DTOS(FirstDate(MonthSub(Date(),1)))+"' "
        //cQuery+="     WHERE YEAR(F2_EMISSAO) >= YEAR(GETDATE()) "
        //cQuery+="       AND MONTH(F2_EMISSAO) >= MONTH(GETDATE()) "
        cQuery+="     GROUP BY YEAR(F2_EMISSAO), "
        cQuery+="       MONTH(F2_EMISSAO) "//VENCIDOS
        cQuery+="     union all "
        cQuery+="     SELECT "
        /*cQuery+="     SELECT YEAR(C6_ENTREG) ANO, "
        cQuery+="       MONTH(C6_ENTREG) MES, "*/
        cQuery+="     CASE WHEN YEAR(C6_ENTREG)< = YEAR(GETDATE()) THEN    YEAR(GETDATE()) ELSE YEAR(C6_ENTREG)   END AS ANO, "
        cQuery+="     CASE WHEN  C6.C6_ENTREG < = CONVERT(VARCHAR(10), GETDATE(), 112) THEN    MONTH(GETDATE()) ELSE MONTH(C6_ENTREG)  END AS MES, "
        cQuery+="       SUM( "
        cQuery+="         ( "
        cQuery+="           ((C6.C6_QTDVEN - C6.C6_QTDENT) * C6.C6_PRCVEN) *CASE "
        cQuery+="             WHEN C5_MOEDA = '1' THEN 1 "//REAL
        cQuery+="             WHEN C5_MOEDA = '2' THEN M2_MOEDA2 "// DOLAR
        cQuery+="             WHEN C5_MOEDA = '3' THEN M2_MOEDA3 "//UFRI
        cQuery+="             WHEN C5_MOEDA = '4' THEN M2_MOEDA4 "//TAXA VEDA
        cQuery+="             WHEN C5_MOEDA = '5' THEN M2_MOEDA5 "// EURO
        cQuery+="             WHEN C5_MOEDA = '6' THEN M2_MOEDA6 "//RMB
        cQuery+="             WHEN C5_MOEDA = '7' THEN M2_MOEDA7 "//FRANCO SUIวOS
        cQuery+="             WHEN C5_MOEDA = '8' THEN M2_MOEDA8 "//IENE
        cQuery+="           END "
        cQuery+="         ) "
        cQuery+="       ) AS VALOR "
        cQuery+="     FROM "+RetSqlName("SC6")+" AS C6   "
        cQuery+="       INNER JOIN "+RetSqlName("SC5")+" AS C5   ON C5.D_E_L_E_T_ <> '*' "
        cQuery+="       AND C6.C6_FILIAL = C5.C5_FILIAL "
        cQuery+="       AND C6.C6_NUM = C5.C5_NUM "
        cQuery+="       INNER JOIN "+RetSqlName("SA1")+" AS SA1   ON SA1.A1_COD = C5.C5_CLIENTE "
        cQuery+="       AND SA1.A1_LOJA = C5.C5_LOJACLI "
        cQuery+="       AND SA1.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SA3")+" AS SA3   ON SA3.A3_COD = C5.C5_VEND1 "
        cQuery+="       AND SA3.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT OUTER JOIN "+RetSqlName("CT1")+" AS CT1   ON SA1.A1_CTAREC = CT1.CT1_CONTA "
        cQuery+="       AND CT1.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SM2")+" AS M2   ON M2_DATA = C5_ENTREG "
        cQuery+="       AND M2.D_E_L_E_T_ = '' "
        cQuery+="     WHERE (C6.D_E_L_E_T_ <> '*') "
        cQuery+="       AND (C6.C6_BLQ = '') "
        cQuery+="       AND ( "
        cQuery+="         C6.C6_ENTREG < CONVERT(VARCHAR(10), GETDATE(), 112) "
        cQuery+="       ) "
        cQuery+="       AND (C6.C6_QTDENT = 0) "
        cQuery+="       AND (C6.C6_NOTA = '') "
       // cQuery+="       AND C5_LIBEROK <> ' ' "
        cQuery+="       AND (C6.C6_SERIE = '') "
        cQuery+="       AND ( "
        cQuery+="         ( "
        cQuery+="           SELECT SUM(C6_QTDENT) AS Expr1 "
        cQuery+="           FROM "+RetSqlName("SC6")+"   "
        cQuery+="           WHERE (D_E_L_E_T_ <> '*') "
        cQuery+="             AND (C6_BLQ = '') "
        cQuery+="             AND (C6_NUM = C6.C6_NUM) "
        cQuery+="         ) = 0 "
        cQuery+="       ) "
        cQuery+="     GROUP BY YEAR(C6_ENTREG), "
        cQuery+="       MONTH(C6_ENTREG),C6_ENTREG "
        cQuery+="     UNION ALL "
        //A FATURAR
        cQuery+="     SELECT YEAR(C6_ENTREG) ANO, "
        cQuery+="       MONTH(C6_ENTREG) MES, "
        cQuery+="       SUM( "
        cQuery+="         ( "
        cQuery+="           ((C6.C6_QTDVEN - C6.C6_QTDENT) * C6.C6_PRCVEN) *CASE "
        cQuery+="             WHEN C5_MOEDA = '1' THEN 1 "//REAL 
        cQuery+="             WHEN C5_MOEDA = '2' THEN M2_MOEDA2   "//DOLAR
        cQuery+="             WHEN C5_MOEDA = '3' THEN M2_MOEDA3 "//UFRI
        cQuery+="             WHEN C5_MOEDA = '4' THEN M2_MOEDA4  "//TAXA VEDA
        cQuery+="             WHEN C5_MOEDA = '5' THEN M2_MOEDA5 " //EURO
        cQuery+="             WHEN C5_MOEDA = '6' THEN M2_MOEDA6 " //RMB
        cQuery+="             WHEN C5_MOEDA = '7' THEN M2_MOEDA7 " //FRANCO SUIวOS
        cQuery+="             WHEN C5_MOEDA = '8' THEN M2_MOEDA8 " //IENE
        cQuery+="           END "
        cQuery+="         ) "
        cQuery+="       ) AS VALOR "
        cQuery+="     FROM "+RetSqlName("SC6")+" AS C6   "
        cQuery+="       INNER JOIN "+RetSqlName("SC5")+" AS C5   ON C5.D_E_L_E_T_ <> '*' "
        cQuery+="       AND C6.C6_FILIAL = C5.C5_FILIAL "
        cQuery+="       AND C6.C6_NUM = C5.C5_NUM "
        cQuery+="       INNER JOIN "+RetSqlName("SA1")+" AS SA1   ON SA1.A1_COD = C5.C5_CLIENTE "
        cQuery+="       AND SA1.A1_LOJA = C5.C5_LOJACLI "
        cQuery+="       AND SA1.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SA3")+" AS SA3   ON SA3.A3_COD = C5.C5_VEND1 "
        cQuery+="       AND SA3.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT OUTER JOIN "+RetSqlName("CT1")+" AS CT1   ON SA1.A1_CTAREC = CT1.CT1_CONTA "
        cQuery+="       AND CT1.D_E_L_E_T_ <> '*' "
        cQuery+="       INNER JOIN "+RetSqlName("SB1")+" AS SB1   ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
        cQuery+="       AND SB1.B1_COD = C6.C6_PRODUTO "
        cQuery+="       AND SB1.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT OUTER JOIN "+RetSqlName("SZV")+" AS SZV   ON SZV.ZV_GRUPO = SB1.B1_GRVENDA "
        cQuery+="       AND SZV.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT JOIN "+RetSqlName("SE4")+" AS SE4   ON SE4.E4_CODIGO = C5.C5_CONDPAG "
        cQuery+="       AND SE4.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT JOIN "+RetSqlName("ACY")+" AS ACY   ON SA1.A1_GRPVEN = ACY.ACY_GRPVEN "
        cQuery+="       AND ACY.D_E_L_E_T_ <> '*' "
        cQuery+="       LEFT OUTER JOIN "+RetSqlName("SM2")+" AS M2   ON M2_DATA = C5_ENTREG "
        cQuery+="       AND M2.D_E_L_E_T_ <> '*' "
        cQuery+="     WHERE (C6.D_E_L_E_T_ <> '*') "
        cQuery+="       AND ( "
        cQuery+="         C6.C6_ENTREG >= CONVERT(VARCHAR(10), GETDATE(), 112) "
        cQuery+="       ) "
        cQuery+="       AND (C6.C6_QTDENT = 0) "
        cQuery+="       AND (C6.C6_NOTA = '') "
        cQuery+="       AND (C6.C6_SERIE = '') "
        cQuery+="       AND C5_LIBEROK <> ' ' "
        cQuery+="       AND ( "
        cQuery+="         ( "
        cQuery+="           SELECT SUM(C6_QTDENT) AS Expr1 "
        cQuery+="           FROM "+RetSqlName("SC6")+"   "
        cQuery+="           WHERE (D_E_L_E_T_ <> '*') "
        cQuery+="             AND (C6_BLQ = '') "
        cQuery+="             AND (C6_NUM = C6.C6_NUM) "
        cQuery+="         ) = 0 "
        cQuery+="       ) "
        cQuery+="     GROUP BY YEAR(C6_ENTREG), "
        cQuery+="       MONTH(C6_ENTREG) "
        cQuery+="   ) AS TAB "
        cQuery+=" GROUP BY ANO, "
        cQuery+="   MES "
        cQuery+=" ORDER BY ANO, "
        cQuery+="   MES "
        
	If Select("QRYPR") <> 0
            QRYPR->(dbCloseArea())
	End

        cQuery := ChangeQuery(cQuery)
        TCQUERY cQuery NEW ALIAS "QRYPR"

	While(QRYPR->(!Eof()))

            aDadosTit := {}	
            dDtEmissao:=FirstDate(QRYPR->PERIODO)

            nBaseFat:=QRYPR->VALOR

		If(mv_par01=1)
			//If (mv_par27=2) .or. ((nSeqReg>2) .and. (mv_par27=1))
		        	If(QRYPR->PIS>0)
                    
                    
                                        lTotaliza:=.T.
                                        dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"25"),.F.)
                                
                                        cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"PIS"

                                
                                        If(aIgnorar[1]=2 .or.(aIgnorar[1]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                                aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                                aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                                aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                                aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                                aAdd(aDadosTit,{"E2_FORNECE" ,"000142"       , Nil})
                                                aAdd(aDadosTit,{"E2_LOJA"    ,"05"           , Nil})
                                                        
                                                aAdd(aDadosTit,{"E2_VALOR",QRYPR->PIS, Nil})
                                                nPisWf:=QRYPR->PIS
                                
                                        
                                                aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                                aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                                aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                                aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                                aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                                aAdd(aDadosTit,{"E2_NATUREZ" , '5013'  	     , Nil})
                                                aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                                aAdd(aDadosTit,{"E2_HIST" , "PIS APURACAO MENSAL", Nil})

                                                aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                                
                                                lMsErroAuto:=fCriaSE2(aDadosTit)
                                                aDadosTit := {}
                                        
                                                If(lMsErroAuto)
                                                        Return lMsErroAuto
                                                EndIf
                			EndIF
                		EndIf
			//EndIf 
		EndIf
            
		If(mv_par02=1)
			//If (mv_par28=2) .or. ((nSeqReg>2) .and. (mv_par28=1))
				If(QRYPR->COFINS>0)
                                    
                                        lTotaliza:=.T.
                                        dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"25"),.F.)
                        
                                        cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"COF"
                    	                
					If(aIgnorar[2]=2 .or.(aIgnorar[2]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))
                        
                                                aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                                aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                                aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                
                                                aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                                aAdd(aDadosTit,{"E2_FORNECE" ,"000142"       , Nil})
                                                aAdd(aDadosTit,{"E2_LOJA"    ,"04"           , Nil})
                                                
                                                aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->COFINS , Nil})
                                                nCofinsWf:=QRYPR->COFINS
                                                
                                                aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                                aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                                aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                                aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                                aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                                aAdd(aDadosTit,{"E2_NATUREZ" , '5000'  	     , Nil})
                                                aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil})
                                                aAdd(aDadosTit,{"E2_HIST" , "COFINS APURACAO MENSAL", Nil}) 

                                                aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                                
                                                fCriaSE2(aDadosTit)
                                                aDadosTit := {}	

                                                If(lMsErroAuto)
                                                        Return lMsErroAuto
                                                EndIf

					EndIf
				EndIf
			//EndIf
		EndIf
            
		If(mv_par03=1)
			//If (mv_par29=2) .or. ((nSeqReg>2) .and. (mv_par29=1))
				If(QRYPR->IPI>0)

                    
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"25"),.F.)
                                                        
                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"IPI"
                        
                    			If(aIgnorar[3]=2 .or.(aIgnorar[3]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                                aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                                aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                                aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                        
                                                aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                                aAdd(aDadosTit,{"E2_FORNECE" ,"000142"       , Nil})
                                                aAdd(aDadosTit,{"E2_LOJA"    ,"01"           , Nil})
                                                
                                        
                                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->IPI	 , Nil})
                                                        nIpiWf:=QRYPR->IPI
                                        
                                                
                                                aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                                aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                                aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                                aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                                aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc  	 , Nil})
                                                aAdd(aDadosTit,{"E2_NATUREZ" , '5008'  	     , Nil})
                                                aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil})
                                                aAdd(aDadosTit,{"E2_HIST" , "IPI APURACAO MENSAL", Nil}) 

                                                aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                                
                                                fCriaSE2(aDadosTit)
                                                aDadosTit := {}	

                                                If(lMsErroAuto)
                                                        Return lMsErroAuto
                                                EndIf

                                        EndIf
                
				EndIf
			//EndIf
		EndIf

		If(mv_par04=1)
			If(QRYPR->ICMS>0)
                    
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"20"))

                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"ICM"

			        If(aIgnorar[4]=2 .or.(aIgnorar[4]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"ESTADO"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"00"           , Nil})
                                        
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->ICMS	 , Nil})
                                        nIcmsWf:=QRYPR->ICMS
                                        
                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '5004'  	     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "ICMS NORMAL APURACAO MENSAL", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        fCriaSE2(aDadosTit)
                                        aDadosTit := {}	

                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
			        EndIf
	                EndIf
                EndIf

                If(mv_par05=1)
                        If(QRYPR->ICMS_DIFAL>0)
                        
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"09"),.F.)
                                
                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"ICMDF"

                                If(aIgnorar[5]=2 .or.(aIgnorar[5]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"ESTADO"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"00"           , Nil})

                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->ICMS_DIFAL, Nil})
                                        nIcmsDfWf:=QRYPR->ICMS_DIFAL

                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '5021'  	     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil})
                                        aAdd(aDadosTit,{"E2_HIST" , "DIFA ICMS APURACAO MENSAL", Nil}) 

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        fCriaSE2(aDadosTit)
                                        aDadosTit := {}	

                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
                                EndIf
                        EndIf
                EndIf

                If(mv_par06=1)
                        If(QRYPR->ICMSCONTRIB>0)
                        
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"20"))
                                
                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"ICMCT"

                                If(aIgnorar[6]=2 .or.(aIgnorar[6]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"ESTADO"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"00"           , Nil})

                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->ICMSCONTRIB, Nil})
                                        nIcmsCtbWf:=QRYPR->ICMSCONTRIB

                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , 'ICMS'  	     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil})
                                        aAdd(aDadosTit,{"E2_HIST" , "FUNDO CONTRIBUICAO MELHORIAS", Nil}) 

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        fCriaSE2(aDadosTit)
                                        aDadosTit := {}	

                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
                                EndIf
                        EndIf
                EndIf

                If(mv_par07=1)
                        If(QRYPR->CSLL>0)
                        
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(LastDate(MonthSum(QRYPR->PERIODO,1)),.F.)

                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"CSLL"

                                If(aIgnorar[7]=2 .or.(aIgnorar[7]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000142"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"06"           , Nil})
                                        
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->CSLL	 , Nil})
                                        nCsllWf:=QRYPR->CSLL
                                        
                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc    	 , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '5002'  	     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil})
                                        aAdd(aDadosTit,{"E2_HIST" , "CSLL APURACAO MENSAL", Nil}) 

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        fCriaSE2(aDadosTit)
                                        aDadosTit := {}	

                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
                                EndIf
                        EndIf
                EndIf

                If(mv_par08=1)
                        If(QRYPR->IRPJ>0)
                        
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(LastDate(MonthSum(QRYPR->PERIODO,1)),.F.)
                                
                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"IRPJ"
                        
                                If(aIgnorar[8]=2 .or.(aIgnorar[8]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))
                                                
                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"IMA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit    	 , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000142"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"03"           , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->IRPJ	 , Nil})
                                        nIrpjWf:=QRYPR->IRPJ
                                                        
                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc  	 , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '5010'  	     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "IRPJ APURACAO MENSAL", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        fCriaSE2(aDadosTit)
                                        aDadosTit := {}	

                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
                                EndIf
                        EndIf
                EndIf

                If(mv_par09=1)
                        If(QRYPR->COMISSAO>0)
                        
                                lTotaliza:=.T.
                                dDtVenc:=DataValida(STOD(cValToChar(Year(MonthSum(QRYPR->PERIODO,1)))+(IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1)))))+"15"),.F.)
                                
                                cNumTit:=IIf(Len(cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))>1,cValToChar(Month(MonthSum(QRYPR->PERIODO,1))),"0"+cValToChar(Month(MonthSum(QRYPR->PERIODO,1))))+SubStr(cValToChar(Year(MonthSum(QRYPR->PERIODO,1))),3,2)+"COMIS"                                
                        
                                If(aIgnorar[9]=2 .or.(aIgnorar[9]=1 .and. ((Month(dDtVenc)>Month(dDtAtual) .AND. (Year(dDtVenc)=Year(dDtAtual))) .or. (Year(dDtVenc)>Year(dDtAtual)))))

                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"COA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit    	 , Nil})
                                        
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000487"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"01"           , Nil})
                                        
                                        
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYPR->COMISSAO, Nil})
                                        nComissWf:=QRYPR->COMISSAO
                                                                
                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc  	 , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '3040'  	     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "COMISSOES REPRESENTANTES REF "+(IIf(Len(cValToChar(Month(dDtVenc)))>1,cValToChar(Month(dDtVenc)),"0"+cValToChar(Month(dDtVenc))))+"/"+cValToChar(Year(dDtVenc))+"", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        fCriaSE2(aDadosTit)
                                        aDadosTit := {}	

                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
                                EndIf
                        EndIf
                EndIF
            
                If(lTotaliza)
                                AAdd(aLinhaWf,{nBaseFat,nPisWf,nCofinsWf, nIpiWf,nIcmsWf,nIcmsDfWf,nIcmsCtbWf,nCsllWf,nIrpjWf,nComissWf,QRYPR->PERIODO})
                EndIf
            
                lTotaliza:=.F.
                QRYPR->(dbSkip())
                nSeqReg+=1        
        EndDo
        
        //Chamar workflow
If(Len(aLinhaWf)>0)

            //array aIgnorar
            //1 - Ig. PIS M๊s Atual       
            //2 - Ig. COFINS M๊s Atual
            //3 - Ig. IPI M๊s Atual     
            //4 - Ig. ICMS M๊s Atual      
            //5 - Ig. ICMS DIFAL M๊s Atual
            //6 - Ig. ICMS CONT. M๊s Atual
            //7 - Ig. CSLL M๊s Atual      
            //8 - Ig. IRPJ M๊s Atual      
            //9 - Ig. Comissao M๊s Atual
            //10 - Ig. Fol. Pag. M๊s Atual
            //11 - Ig. FGTS M๊s Atual  
            //12 - Ig. INSS M๊s Atual      
            //13 - Ig. IRRF M๊s Atual
                
            AAdd(aGeraImp,mv_par01)
            AAdd(aGeraImp,mv_par02)
            AAdd(aGeraImp,mv_par03)
            AAdd(aGeraImp,mv_par04)
            AAdd(aGeraImp,mv_par05)
            AAdd(aGeraImp,mv_par06)
            AAdd(aGeraImp,mv_par07)
            AAdd(aGeraImp,mv_par08)
            AAdd(aGeraImp,mv_par09)
            AAdd(aGeraImp,mv_par10)
            AAdd(aGeraImp,mv_par11)
            AAdd(aGeraImp,mv_par12)
            AAdd(aGeraImp,mv_par13)
            /*AAdd(aGeraImp,mv_par27)
            AAdd(aGeraImp,mv_par28)
            AAdd(aGeraImp,mv_par29)*/
            
            AAdd(aRetorno,aLinhaWf)
            AAdd(aRetorno,aIgnorar)
            AAdd(aRetorno,RetCodUsr())
            AAdd(aRetorno,aGeraImp)
EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED362     บAutor  Willian Wamser    บ Data ณ  15/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na tabela SE2 com  บฑฑ
ฑฑบDesc.     ณ os dados da folha de pagamento.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsFolSE2(aIgnorar)

	Local aDadosTit:={}
	Local cQuery:=""
	Local cNumTit:=""
	Local dDtVenc:=Date()
	Local dDtAtual:=dDataBase
	Local dDtEmissao:=FirstDate(dDtAtual)
	Local lMsErroAuto:=.F.
	Local i:=1
	Local nSomaMes:=0

	Local aDadosWf:={}
	Local lTotaliza:=.F.

	Local cTipoWf:=""
	Local dDataWf:=Date()
	Local nValorWf:=0
        Local cDiaPagFol:=""
        Local nQtdMesFol:=0

        cDiaPagFol:=AllTrim(SuperGetMV("VD362DTFOL",.F.,"/C/D/"))

        nQtdMesFol:=SuperGetMV("VD362QTRGF",.F.,7)

	If(mv_par10=1)
                //PROVISORIO FOLHA PROXIMOS 6 MESES
                cQuery+=" SELECT "
                cQuery+=" COUNT (RA_MAT)* 2640.64  AS FOLHA FROM "+RetSqlName("SRA")+" "
                cQuery+=" WHERE RA_DEMISSA = ' ' AND RA_PROCES ='00001' AND RA_FILIAL = '"+xFilial("SRA")+"' AND D_E_L_E_T_ <>'*' "
                
                If Select("QRYFOLPAG") <> 0
                        QRYFOLPAG->(dbCloseArea())
                End

                cQuery := ChangeQuery(cQuery)
                TCQUERY cQuery NEW ALIAS "QRYFOLPAG"

                aDadosTit := {}	
                
                If(QRYFOLPAG->(!Eof())).and.(QRYFOLPAG->FOLHA>0)

                        While(i<=nQtdMesFol)
                        
                                dDtVenc:=STOD(cValToChar(Year(dDtAtual))+(IIf(Len(cValToChar(Month(dDtAtual)))>1,cValToChar(Month(dDtAtual)),"0"+cValToChar(Month(dDtAtual))))+cDiaPagFol)
                                dDtVenc:=DataValida(MonthSum(dDtVenc,nSomaMes))
                                cNumTit:=IIf(Len(cValToChar(Month(dDtVenc)))>1,cValToChar(Month(dDtVenc)),"0"+cValToChar(Month(dDtVenc)))+SubStr(cValToChar(Year(dDtVenc)),3,2)+"FOL"

                                If(aIgnorar[10]=2 .or.(aIgnorar[10]=1 .and. ((Month(dDtVenc)<>Month(dDtAtual)) .or. (Month(dDtVenc)==Month(dDtAtual) .and. Year(dDtVenc)<>Year(dDtAtual)) ) ))
                
                                        lTotaliza:=.T.
                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"FOA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000108"      , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"1"           , Nil})
                                        
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYFOLPAG->FOLHA, Nil})
                                        
                                        nValorWf:=QRYFOLPAG->FOLHA
                                        cTipoWf:="Folha"
                                        dDataWf:=dDtVenc

                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "237"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '3015003'     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "ORDENADOS E SALARIOS", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        lMsErroAuto:=fCriaSE2(aDadosTit)
                                        aDadosTit := {}
                                        
                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf

                                        AAdd(aDadosWf,{dDataWf,cTipoWf,nValorWf})
                                EndIf
                                i+=1
                                nSomaMes+=1
                        EndDo
                EndIf
                nSomaMes:=0
        EndIf
    
        If(mv_par11=1)
                //PROVISORIO AUTOMATICO FGTS 6 MESES
                i:=1
                cQuery:=""
                cQuery+=" SELECT COUNT (RA_MAT)*  313.81 AS FGTS   FROM "+RetSqlName("SRA")+" "
                cQuery+=" WHERE RA_DEMISSA = ' ' AND RA_PROCES ='00001' AND RA_FILIAL = '"+xFilial("SRA")+"' AND D_E_L_E_T_ <>'*' "
        
                If Select("QRYFGTS") <> 0
                        QRYFGTS->(dbCloseArea())
                End

                cQuery := ChangeQuery(cQuery)
                TCQUERY cQuery NEW ALIAS "QRYFGTS"

                aDadosTit := {}	
        
	        If(QRYFGTS->(!Eof())).and.(QRYFGTS->FGTS>0)

		        While(i<=nQtdMesFol)
                
                                dDtVenc:=STOD(cValToChar(Year(dDtAtual))+(IIf(Len(cValToChar(Month(dDtAtual)))>1,cValToChar(Month(dDtAtual)),"0"+cValToChar(Month(dDtAtual))))+"20")
                                dDtVenc:=DataValida(MonthSum(dDtVenc,nSomaMes),.F.)
                                cNumTit:=IIf(Len(cValToChar(Month(dDtVenc)))>1,cValToChar(Month(dDtVenc)),"0"+cValToChar(Month(dDtVenc)))+SubStr(cValToChar(Year(dDtVenc)),3,2)+"FGTS"

                                //If(aIgnorar[11]=2 .or.(aIgnorar[11]=1 .and. Month(dDtVenc)<>Month(dDtAtual)))
                                If(aIgnorar[11]=2 .or.(aIgnorar[11]=1 .and. ((Month(dDtVenc)<>Month(dDtAtual)) .or. (Month(dDtVenc)==Month(dDtAtual) .and. Year(dDtVenc)<>Year(dDtAtual)) ) )) 
                                        lTotaliza:=.T.
                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"FOA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000128"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"01"           , Nil})
                                        
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYFGTS->FGTS,   Nil})
                                        
                                        nValorWf:=QRYFGTS->FGTS
                                        cTipoWf:="FGTS"
                                        dDataWf:=dDtVenc

                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '3063003'     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "FGTS SOBRE SALARIOS", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        lMsErroAuto:=fCriaSE2(aDadosTit)
                                        aDadosTit := {}
                
                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf
                
                                        AAdd(aDadosWf,{dDataWf,cTipoWf,nValorWf})
                                EndIf   
                                i+=1
                                nSomaMes+=1
	                EndDo
                EndIf
                nSomaMes:=0
        EndIf

        If(mv_par12=1)
        //PROVISORIO AUTOMATICO INSS 6 MESES
                i:=1
                cQuery:=""
                cQuery+=" SELECT COUNT (RA_MAT)*  1497.56  AS INSS   FROM "+RetSqlName("SRA")+" "
                cQuery+=" WHERE RA_DEMISSA = ' ' AND RA_PROCES ='00001' AND RA_FILIAL = '"+xFilial("SRA")+"' AND D_E_L_E_T_ <>'*' "

	        If Select("QRYINSS") <> 0
                        QRYINSS->(dbCloseArea())
	        End

                cQuery := ChangeQuery(cQuery)
                TCQUERY cQuery NEW ALIAS "QRYINSS"

                aDadosTit := {}	
        
	        If(QRYINSS->(!Eof())).and.(QRYINSS->INSS>0)

		        While(i<=nQtdMesFol)
                                
                                dDtVenc:=STOD(cValToChar(Year(dDtAtual))+(IIf(Len(cValToChar(Month(dDtAtual)))>1,cValToChar(Month(dDtAtual)),"0"+cValToChar(Month(dDtAtual))))+"20")
                                dDtVenc:=DataValida(MonthSum(dDtVenc,nSomaMes),.F.)
                                cNumTit:=IIf(Len(cValToChar(Month(dDtVenc)))>1,cValToChar(Month(dDtVenc)),"0"+cValToChar(Month(dDtVenc)))+SubStr(cValToChar(Year(dDtVenc)),3,2)+"INSS"
                
                                //If(aIgnorar[12]=2 .or.(aIgnorar[12]=1 .and. Month(dDtVenc)<>Month(dDtAtual)))
                                If(aIgnorar[12]=2 .or.(aIgnorar[12]=1 .and. ((Month(dDtVenc)<>Month(dDtAtual)) .or. (Month(dDtVenc)==Month(dDtAtual) .and. Year(dDtVenc)<>Year(dDtAtual)) ) ))
                                        lTotaliza:=.T.
                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"FOA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                                                
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000125"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"01"           , Nil})
                                        
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYINSS->INSS,   Nil})
                                        
                                        nValorWf:=QRYINSS->INSS
                                        cTipoWf:="INSS"
                                        dDataWf:=dDtVenc

                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '3064003'     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "INSS S/ORDENADOS E SALARIOS", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )
                                        
                                        lMsErroAuto:=fCriaSE2(aDadosTit)
                                        aDadosTit := {}
                    
			                If(lMsErroAuto)
                                                Return lMsErroAuto
			                EndIf
                    
                                        AAdd(aDadosWf,{dDataWf,cTipoWf,nValorWf})
		                EndIF
                                i+=1
                                nSomaMes+=1
	                EndDo
                EndIf
                nSomaMes:=0
        EndIf

        If(mv_par13=1)
                //PROVISORIO IRFF  PROXIMO 6 MESES
                i:=1
                cQuery:=""
                cQuery+=" SELECT COUNT (RA_MAT)*334.06  AS IRFF   FROM "+RetSqlName("SRA")+" "
                cQuery+=" WHERE RA_DEMISSA = ' ' AND RA_PROCES ='00001' AND RA_FILIAL = '"+xFilial("SRA")+"' AND D_E_L_E_T_ <>'*' "

	        If Select("QRYIRRF") <> 0
                        QRYIRRF->(dbCloseArea())
	        End

                cQuery := ChangeQuery(cQuery)
                TCQUERY cQuery NEW ALIAS "QRYIRRF"

                aDadosTit := {}	
        
	        If(QRYIRRF->(!Eof())).and.(QRYIRRF->IRFF>0)

		        While(i<=nQtdMesFol)
                
                                dDtVenc:=STOD(cValToChar(Year(dDtAtual))+(IIf(Len(cValToChar(Month(dDtAtual)))>1,cValToChar(Month(dDtAtual)),"0"+cValToChar(Month(dDtAtual))))+"20")
                                dDtVenc:=DataValida(MonthSum(dDtVenc,nSomaMes),.F.)
                                cNumTit:=IIf(Len(cValToChar(Month(dDtVenc)))>1,cValToChar(Month(dDtVenc)),"0"+cValToChar(Month(dDtVenc)))+SubStr(cValToChar(Year(dDtVenc)),3,2)+"IRRF"
                                
		                //If(aIgnorar[13]=2 .or.(aIgnorar[13]=1 .and. Month(dDtVenc)<>Month(dDtAtual)))
                                If(aIgnorar[13]=2 .or.(aIgnorar[13]=1 .and. ((Month(dDtVenc)<>Month(dDtAtual)) .or. (Month(dDtVenc)==Month(dDtAtual) .and. Year(dDtVenc)<>Year(dDtAtual)) ) ))
                                        lTotaliza:=.T.
                                        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
                                        aAdd(aDadosTit,{"E2_PREFIXO" ,"FOA"	         , Nil})    
                                        aAdd(aDadosTit,{"E2_NUM"     , cNumTit       , Nil})
                        
                                        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
                                        aAdd(aDadosTit,{"E2_FORNECE" ,"000142"       , Nil})
                                        aAdd(aDadosTit,{"E2_LOJA"    ,"02"           , Nil})
                
                                        aAdd(aDadosTit,{"E2_VALOR"   ,QRYIRRF->IRFF,   Nil})
                    
                                        nValorWf:=QRYIRRF->IRFF
                                        cTipoWf:="IRRF"
                                        dDataWf:=dDtVenc

                                        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
                                        aAdd(aDadosTit,{"E2_PORTADO" , "001"		 , Nil})  
                                        aAdd(aDadosTit,{"E2_EMISSAO" , dDtEmissao    , Nil})
                                        aAdd(aDadosTit,{"E2_VENCTO"  , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_VENCREA" , dDtVenc	     , Nil})
                                        aAdd(aDadosTit,{"E2_NATUREZ" , '5011'     , Nil})
                                        aAdd(aDadosTit,{"E2_MOEDA" , 1  	         , Nil}) 
                                        aAdd(aDadosTit,{"E2_HIST" , "IRRF S/ORDENADOS E SALARIOS", Nil})

                                        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )

                                        lMsErroAuto:=fCriaSE2(aDadosTit)
                                        aDadosTit := {}
                    
                                        If(lMsErroAuto)
                                                Return lMsErroAuto
                                        EndIf

                                         AAdd(aDadosWf,{dDataWf,cTipoWf,nValorWf})
                    
		                EndIf
                                i+=1
                                nSomaMes+=1
	                EndDo
                EndIf
                nSomaMes:=0
        EndIf

Return aDadosWf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED362    บAutor  ณWillian Wamser      บ Data ณ  23/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria o registro com os dados na SE2.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCriaSE2(aDadosTit)

	Private lAutoErrNoFile := .F.
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.

	Begin Transaction

		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,3)  // 3 - Inclusao, 4 - Altera็ใo, 5 - Exclusใo

		If lMsErroAuto
			DisarmTransaction()
			Mostraerro()
		Endif

	End Transaction

Return lMsErroAuto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED362    บAutor  ณWillian Wamser      บ Data ณ  16/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclusao dos provis๓rios do PC e folha de pagamento.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fExcluiSE2(aIgnorar)

	Local cQuery:=""
	Local aDadosTit := {}
	Local dDtAtual:=dDataBase

	Private lAutoErrNoFile := .T.
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.

	cQuery+=" SELECT "
	cQuery+="  E2_PREFIXO, "
	cQuery+="  E2_NUM, "
	cQuery+="  E2_PARCELA, "
	cQuery+="  E2_TIPO, "
	cQuery+="  E2_FORNECE, "
	cQuery+="  E2_LOJA "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("SE2")+" E2 "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  E2_FILIAL='"+xFilial("SE2")+"' "
	cQuery+="  AND "
	cQuery+="  E2_PREFIXO IN ('IMA','FOA','COA') "

        /*If(nIgMesAtl=1)
                cQuery+="  AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' "
        EndIf*/
    
        /*"27","Apaga PIS"	
        "28","Apaga COFINS"
        "29","Apaga IPI"*/

If((mv_par01=1).or.(mv_par02=1).or.(mv_par03=1).or.(mv_par04=1).or.(mv_par05=1).or.(mv_par06=1).or.(mv_par07=1).or.(mv_par08=1).or.(mv_par09=1).or.(mv_par10=1).or.(mv_par11=1).or.(mv_par12=1).or.(mv_par13=1)/*.or.(mv_par27=1).or.(mv_par28=1).or.(mv_par29=1)*/)
        cQuery+="  AND ( "

	If(mv_par01=1)/*.or.(mv_par27=1)*/
            
		If(aIgnorar[1]=1)
                cQuery+=" (E2_NUM LIKE '%PIS' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%PIS') OR"
		EndIf
        
	EndIf
        
	If(mv_par02=1)/*.or.(mv_par28=1)*/
		If(aIgnorar[2]=1)
                cQuery+=" (E2_NUM LIKE '%COF' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%COF') OR"
		EndIf
	EndIf

	If(mv_par03=1)/*.or.(mv_par29=1)*/
		If(aIgnorar[3]=1)
                cQuery+=" (E2_NUM LIKE '%IPI' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%IPI') OR"
		EndIf
	EndIf

	If(mv_par04=1)
		If(aIgnorar[4]=1)
                cQuery+=" (E2_NUM LIKE '%ICM' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%ICM') OR"
		EndIf
	EndIf

	If(mv_par05=1)
		If(aIgnorar[5]=1)
                cQuery+=" (E2_NUM LIKE '%ICMDF' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%ICMDF') OR"
		EndIf
	EndIf

	If(mv_par06=1)
		If(aIgnorar[6]=1)
                cQuery+=" (E2_NUM LIKE '%ICMCT' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%ICMCT') OR"
		EndIf
	EndIf

	If(mv_par07=1)
		If(aIgnorar[7]=1)
                cQuery+=" (E2_NUM LIKE '%CSLL' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%CSLL') OR"
		EndIf
	EndIf

	If(mv_par08=1)
		If(aIgnorar[8]=1)
                cQuery+=" (E2_NUM LIKE '%IRPJ' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%IRPJ') OR"
		EndIf
	EndIf

	If(mv_par09=1)
		If(aIgnorar[9]=1)
                cQuery+=" (E2_NUM LIKE '%COMIS' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%COMIS') OR"
		EndIf
	EndIf

	If(mv_par10=1)
		If(aIgnorar[10]=1)
                cQuery+=" (E2_NUM LIKE '%FOL' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%FOL') OR"
		EndIf
	EndIf

	If(mv_par11=1)
		If(aIgnorar[11]=1)
                cQuery+=" (E2_NUM LIKE '%FGTS' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%FGTS') OR"
		EndIf
	EndIf

	If(mv_par12=1)
		If(aIgnorar[12]=1)
                cQuery+=" (E2_NUM LIKE '%INSS' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%INSS') OR"
		EndIf
	EndIf

	If(mv_par13=1)
		If(aIgnorar[13]=1)
                cQuery+=" (E2_NUM LIKE '%IRRF' AND E2_VENCREA NOT BETWEEN '"+DTOS(FirstDate(dDtAtual))+"' AND '"+DtoS(LastDate(dDtAtual))+"' ) OR"
		Else
                cQuery+=" (E2_NUM LIKE '%IRRF') OR"
		EndIF
	EndIf
        
        cQuery:=SubStr(cQuery,1,Len(cQuery)-2)

        cQuery+=" ) "
EndIf

If Select("QRYSE3") <> 0
		QRYSE3->(dbCloseArea())
EndIf

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSE3"

While(QRYSE3->(!Eof()))

        aDadosTit := {}	
        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
        aAdd(aDadosTit,{"E2_PREFIXO" ,QRYSE3->E2_PREFIXO	, Nil})
        aAdd(aDadosTit,{"E2_NUM"     ,QRYSE3->E2_NUM		, Nil})
        aAdd(aDadosTit,{"E2_PARCELA" ,QRYSE3->E2_PARCELA	, Nil})
        aAdd(aDadosTit,{"E2_TIPO"    ,QRYSE3->E2_TIPO		, Nil})
        aAdd(aDadosTit,{"E2_FORNECE" ,QRYSE3->E2_FORNECE 	, Nil})
        aAdd(aDadosTit,{"E2_LOJA"    ,QRYSE3->E2_LOJA		, Nil})
                
        lAutoErrNoFile := .T.
        lMsHelpAuto := .T.
        lMsErroAuto := .F.

        MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,5)  // 3 - Inclusao, 4 - Altera็ใo, 5 - Exclusใo
                
	If lMsErroAuto
          
            MostraErro()
            
	Else
            
	Endif

        QRYSE3->(dbSkip())
EndDo
    
Return lMsErroAuto
