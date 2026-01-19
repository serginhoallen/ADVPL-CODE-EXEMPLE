#Include "Protheus.ch"
#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED401      บAutor  Willian Wamser    บ Data ณ  18/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para editar os dados da tabela Z22010.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED401()

	Private cCadastro := "Fluxo Caixa - Edi็ใo de C. Receber e C. Pagar"
	Private aRotina := {}

	Public _cQual := "Z22" //Utilizada pela rotina de exclusใo

	C2MENUDEF()

	DbSelectArea("Z22")
	DbSetOrder(1)
	DbGoTop()

	MBrowse(,,,,"Z22")

Return

Static Function C2MENUDEF()

	AADD(aRotina, {"Pesquisar"	, "AxPesqui", 0, 1 })
	AADD(aRotina, {"Visualizar"	, "AxVisual", 0, 2 })
	AADD(aRotina, {"Alterar"	, "AxAltera", 0, 4 })
	AADD(aRotina, {"Excluir"	, "axDeleta", 0, 5 })
	AADD(aRotina, {"Gerar Versao", "U_VED401A", 0, 7 })

//AADD(aRotina, {"Incluir"	, "AxInclui", 0, 3 })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A    บAutor  ณWillian Wamser Rosa    บ Data ณ  18/03/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para copiar os dados do fluxo de caixa passado บฑฑ
ฑฑบ          ณcomo parโmetro da Z22010 e gera uma nova versใo.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED401A()
	***********************

	Local cPerg:="VED401A"
	Local dDtFluxo:= date()
	Local cVersaoFlu:= "0"
	Local cVersaoNew:=""

	Private nLoop:=1

	dbSelectArea("Z22")
	dbSelectArea("Z23")
	dbSelectArea("Z24")
	dbSelectArea("Z25")
	dbSelectArea("Z26")
	dbSelectArea("Z27")
	dbSelectArea("Z28")
	
	fAjusSX1(cPerg)

	If Pergunte(cPerg,.T.)
		dDtFluxo:=mv_par01
		cVersaoFlu:= AllTrim(mv_par02)
		If(fConsFluxo(dDtFluxo,cVersaoFlu))
				MsgRun("Aguarde, copiando os dados do fluxo de data "+DtoS(dDtFluxo)+" versใo "+cVersaoFlu+".." ,,{||cVersaoNew:=fInsere(dDtFluxo,cVersaoFlu)})
				Aviso("Fluxo Caixa - C๓pia","Versใo "+cVersaoNew+" gerada com sucesso!",{"Ok"})
		Else
			Alert("Por favor, verifique a data e versใo do fluxo repassado, este fluxo nใo ้ valido.")
		EndIf
	EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  18/03/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por validar se o projeto digitado existe บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsFluxo(dDtFluxo,cVersaoFlu)

	Local lRetorno:=.F.
	Local cquery:=""

	cQuery+=" SELECT "
	cQuery+=" Z23_VERSAO "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z23")+" "
	cQuery+=" WHERE  "
	cQuery+="  Z23_DTFLUX='"+DTOS(dDtFluxo)+"' "
	cQuery+="  AND "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z23_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z23_VERSAO='' "
	EndIf
	cQuery+="  AND "
	cQuery+="  Z23_FILIAL='"+xFilial("Z23")+"' "
	cQuery+="  AND " 
	cQuery+="  D_E_L_E_T_<>'*' "

	If Select("QRYZ23") <> 0
		QRYZ23->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ23"

	If (QRYZ23->(!Eof()))
		lRetorno:=.T.
	EndIf
	
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsere(dDtFluxo,cVersaoFlu)

	Local cVersaoNew:=""

	cVersaoNew:=fRetVersao(dDtFluxo)
	cVersaoNew:=AllTrim(STR(VAL(cVersaoNew)+1))
	
	fInsereZ22(dDtFluxo,cVersaoFlu,cVersaoNew)
	fInsereZ23(dDtFluxo,cVersaoFlu,cVersaoNew)
	fInsereZ24(dDtFluxo,cVersaoFlu,cVersaoNew)
	fInsereZ25(dDtFluxo,cVersaoFlu,cVersaoNew)
	fInsereZ26(dDtFluxo,cVersaoFlu,cVersaoNew)
	fInsereZ27(dDtFluxo,cVersaoFlu,cVersaoNew)
	fInsereZ28(dDtFluxo,cVersaoFlu,cVersaoNew)

Return cVersaoNew

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar a versใo atual do fluxo.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetVersao(dDtFluxo)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+=" SELECT TOP 1 "
	cQuery+="  Z23_VERSAO "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z23")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z23_FILIAL='"+xFilial("Z23")+"' "
	cQuery+="  AND "
	cQuery+="  Z23_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+=" ORDER BY CAST (Z23_VERSAO AS INT) DESC "

	If Select("QRYVER") <> 0
		QRYVER->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVER"

	If (QRYVER->(!Eof()))
		cRetorno:=QRYVER->Z23_VERSAO
	EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  18/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z22010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ22(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z22_DTREF, "
	cQuery+=" 	Z22_PRF, "
	cQuery+=" 	Z22_DOC, "
	cQuery+=" 	Z22_TIPO, "
	cQuery+=" 	Z22_DTEMIS, "
	cQuery+=" 	Z22_CLIFOR, "
	cQuery+=" 	Z22_LCLFOR, "
	cQuery+=" 	Z22_HISTOR, "
	cQuery+=" 	Z22_VORIG, "
	cQuery+=" 	Z22_VPAGAR, "
	cQuery+=" 	Z22_VRECEB, "
	cQuery+=" 	Z22_VDISPO, "
	cQuery+=" 	Z22_DTFLUX, "
	cQuery+=" 	Z22_NATURE, "
	cQuery+=" 	Z22_TPCLFO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z22")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z22_FILIAL='"+xFilial("Z22")+"' "
	cQuery+="  AND "
	cQuery+="  Z22_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  AND "
	//cQuery+="  Z22_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z22_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z22_VERSAO='' "
	EndIf

	If Select("QRYZ22") <> 0
		QRYZ22->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ22"

	IF (QRYZ22->(!Eof()))

		While(QRYZ22->(!Eof()))

			Reclock("Z22" , .T.)

				Z22->Z22_DTREF:=STOD(QRYZ22->Z22_DTREF)
				Z22->Z22_PRF:= QRYZ22->Z22_PRF
				Z22->Z22_DOC:= QRYZ22->Z22_DOC
				Z22->Z22_TIPO:= QRYZ22->Z22_TIPO
				Z22->Z22_DTEMIS:= STOD(QRYZ22->Z22_DTEMIS)
				Z22->Z22_CLIFOR:= QRYZ22->Z22_CLIFOR
				Z22->Z22_LCLFOR:= QRYZ22->Z22_LCLFOR
				Z22->Z22_HISTOR:=QRYZ22->Z22_HISTOR
				Z22->Z22_VORIG:=QRYZ22->Z22_VORIG
				Z22->Z22_VPAGAR:=QRYZ22->Z22_VPAGAR
				Z22->Z22_VRECEB:=QRYZ22->Z22_VRECEB
				Z22->Z22_VDISPO:=QRYZ22->Z22_VDISPO
				Z22->Z22_DTFLUX:=STOD(QRYZ22->Z22_DTFLUX)
				Z22->Z22_NATURE:=QRYZ22->Z22_NATURE
				Z22->Z22_FILIAL:= xFilial("Z22")
				Z22->Z22_VERSAO:=cVersaoNew
				Z22->Z22_TPCLFO:=QRYZ22->Z22_TPCLFO

				Z22->Z22_DTCADA:=Date()
				Z22->Z22_HRCADA:=Time()
				Z22->Z22_NUSUCA:=UsrRetName(RetCodUsr())
				Z22->Z22_DTALTE:=Date()
				Z22->Z22_HRALTE:=Time()
				Z22->Z22_NUSUAL:=UsrRetName(RetCodUsr())
							
			Z22->(MSUnlock())

			QRYZ22->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z23010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ23(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+="  Z23_DCONTA, "
	cQuery+="  Z23_VDISPO, "
	cQuery+="  Z23_DTFLUX "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z23")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z23_FILIAL='"+xFilial("Z23")+"' "
	cQuery+="  AND "
	cQuery+="  Z23_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  AND "
	//cQuery+="  Z23_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z23_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z23_VERSAO='' "
	EndIf

	If Select("QRYZ23") <> 0
		QRYZ23->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ23"

	IF (QRYZ23->(!Eof()))

		While(QRYZ23->(!Eof()))

			Reclock("Z23" , .T.)

				Z23->Z23_DCONTA:=QRYZ23->Z23_DCONTA
				Z23->Z23_VDISPO:=QRYZ23->Z23_VDISPO
				Z23->Z23_DTFLUX:=STOD(QRYZ23->Z23_DTFLUX)
				Z23->Z23_FILIAL:= xFilial("Z23")
				Z23->Z23_VERSAO:=cVersaoNew
			
			Z23->(MSUnlock())

			QRYZ23->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z24010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ24(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	 Z24_DESCRI, "
 	cQuery+=" 	 Z24_VRECEB, "
 	cQuery+=" 	 Z24_VDISPO, "
 	cQuery+=" 	 Z24_VORIG, "
 	cQuery+=" 	 Z24_DTFLUX, "
 	cQuery+=" 	 Z24_DTREF "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z24")+" "
	cQuery+=" WHERE "
	cQuery+="  	 D_E_L_E_T_<>'*' "
	cQuery+="  	 AND "
	cQuery+="  	 Z24_FILIAL='"+xFilial("Z24")+"' "
	cQuery+="  	 AND "
	cQuery+="  	 Z24_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  	 AND "
	//cQuery+="  	 Z24_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z24_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z24_VERSAO='' "
	EndIf

	If Select("QRYZ24") <> 0
		QRYZ24->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ24"

	IF (QRYZ24->(!Eof()))

		While(QRYZ24->(!Eof()))

			Reclock("Z24" , .T.)

				Z24->Z24_DTREF:=STOD(QRYZ24->Z24_DTREF)
				Z24->Z24_DESCRI:= QRYZ24->Z24_DESCRI
				Z24->Z24_VORIG:=QRYZ24->Z24_VORIG			
				Z24->Z24_VRECEB:=QRYZ24->Z24_VRECEB
				Z24->Z24_VDISPO:=QRYZ24->Z24_VDISPO
				Z24->Z24_DTFLUX:=STOD(QRYZ24->Z24_DTFLUX)
				Z24->Z24_FILIAL:= xFilial("Z24")
				Z24->Z24_VERSAO:=cVersaoNew
			
			Z24->(MSUnlock())

			QRYZ24->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z25010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ25(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z25_FILIAL,
 	cQuery+=" 	Z25_DTREF, "
 	cQuery+=" 	Z25_NUM, "
 	cQuery+=" 	Z25_TIPO, "
 	cQuery+=" 	Z25_DTEMIS, "
 	cQuery+=" 	Z25_CLIENT, "
 	cQuery+=" 	Z25_LOJCLI, "
 	cQuery+=" 	Z25_VRECEB, "
 	cQuery+=" 	Z25_VDISPO, "
 	cQuery+=" 	Z25_DTFLUX, "
 	cQuery+=" 	Z25_VERSAO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z25")+" "
	cQuery+=" WHERE "
	cQuery+="  	 D_E_L_E_T_<>'*' "
	cQuery+="  	 AND "
	cQuery+="  	 Z25_FILIAL='"+xFilial("Z25")+"' "
	cQuery+="  	 AND "
	cQuery+="  	 Z25_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  	 AND "
	//cQuery+="  	 Z25_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z25_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z25_VERSAO='' "
	EndIf

	If Select("QRYZ25") <> 0
		QRYZ25->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ25"

	IF (QRYZ25->(!Eof()))

		While(QRYZ25->(!Eof()))

			Reclock("Z25" , .T.)

				Z25->Z25_DTREF:=STOD(QRYZ25->Z25_DTREF)
				Z25->Z25_NUM:= QRYZ25->Z25_NUM
				Z25->Z25_TIPO:=QRYZ25->Z25_TIPO			
				Z25->Z25_DTEMIS:=STOD(QRYZ25->Z25_DTEMIS)
				Z25->Z25_CLIENT:=QRYZ25->Z25_CLIENT
				Z25->Z25_LOJCLI:=QRYZ25->Z25_LOJCLI
				Z25->Z25_VRECEB:=QRYZ25->Z25_VRECEB
				Z25->Z25_VDISPO:=QRYZ25->Z25_VDISPO
				Z25->Z25_DTFLUX:=STOD(QRYZ25->Z25_DTFLUX)
				Z25->Z25_FILIAL:= xFilial("Z25")
				Z25->Z25_VERSAO:=cVersaoNew
			
			Z25->(MSUnlock())

			QRYZ25->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z26010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ26(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z26_FILIAL,
 	cQuery+=" 	Z26_DTREF, "
 	cQuery+=" 	Z26_NUM, "
 	cQuery+=" 	Z26_TIPO, "
 	cQuery+=" 	Z26_DTEMIS, "
 	cQuery+=" 	Z26_FORNEC, "
 	cQuery+=" 	Z26_LOJFOR, "
 	cQuery+=" 	Z26_VPAGAR, "
 	cQuery+=" 	Z26_VDISPO, "
 	cQuery+=" 	Z26_DTFLUX, "
 	cQuery+=" 	Z26_VERSAO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z26")+" "
	cQuery+=" WHERE "
	cQuery+="  	 D_E_L_E_T_<>'*' "
	cQuery+="  	 AND "
	cQuery+="  	 Z26_FILIAL='"+xFilial("Z26")+"' "
	cQuery+="  	 AND "
	cQuery+="  	 Z26_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  	 AND "
	//cQuery+="  	 Z26_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z26_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z26_VERSAO='' "
	EndIf

	If Select("QRYZ26") <> 0
		QRYZ26->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ26"

	IF (QRYZ26->(!Eof()))

		While(QRYZ26->(!Eof()))

			Reclock("Z26" , .T.)

				Z26->Z26_DTREF:=STOD(QRYZ26->Z26_DTREF)
				Z26->Z26_NUM:= QRYZ26->Z26_NUM
				Z26->Z26_TIPO:=QRYZ26->Z26_TIPO			
				Z26->Z26_DTEMIS:=STOD(QRYZ26->Z26_DTEMIS)
				Z26->Z26_FORNEC:=QRYZ26->Z26_FORNEC
				Z26->Z26_LOJFOR:=QRYZ26->Z26_LOJFOR
				Z26->Z26_VPAGAR:=QRYZ26->Z26_VPAGAR
				Z26->Z26_VDISPO:=QRYZ26->Z26_VDISPO
				Z26->Z26_DTFLUX:=STOD(QRYZ26->Z26_DTFLUX)
				Z26->Z26_FILIAL:= xFilial("Z26")
				Z26->Z26_VERSAO:=cVersaoNew
			
			Z26->(MSUnlock())

			QRYZ26->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z27010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ27(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z27_FILIAL, "
	cQuery+=" 	Z27_DESCRI, "
	cQuery+=" 	Z27_VPAGAR, "
	cQuery+=" 	Z27_VRECEB, "
	cQuery+=" 	Z27_DTFLUX, "
	cQuery+=" 	Z27_VERSAO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z27")+" "
	cQuery+=" WHERE "
	cQuery+="  	 D_E_L_E_T_<>'*' "
	cQuery+="  	 AND "
	cQuery+="  	 Z27_FILIAL='"+xFilial("Z27")+"' "
	cQuery+="  	 AND "
	cQuery+="  	 Z27_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  	 AND "
	//cQuery+="  	 Z27_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z27_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z27_VERSAO='' "
	EndIf

	If Select("QRYZ27") <> 0
		QRYZ27->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ27"

	IF (QRYZ27->(!Eof()))

		While(QRYZ27->(!Eof()))

			Reclock("Z27" , .T.)

				Z27->Z27_DESCRI:= QRYZ27->Z27_DESCRI
				Z27->Z27_VPAGAR:=QRYZ27->Z27_VPAGAR
				Z27->Z27_VRECEB:=QRYZ27->Z27_VRECEB
				Z27->Z27_DTFLUX:=STOD(QRYZ27->Z27_DTFLUX)
				Z27->Z27_FILIAL:= xFilial("Z27")
				Z27->Z27_VERSAO:=cVersaoNew
			
			Z27->(MSUnlock())

			QRYZ27->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z28010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ28(dDtFluxo,cVersaoFlu,cVersaoNew)
    
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" Z28_FILIAL, "
	cQuery+=" Z28_DESCRI, "
	cQuery+=" Z28_VPAGAR, "
	cQuery+=" Z28_VRECEB, "
	cQuery+=" Z28_VDISPO, "
	cQuery+=" Z28_DTFLUX, "
	cQuery+=" Z28_VERSAO "		
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z28")+" "
	cQuery+=" WHERE "
	cQuery+="  	 D_E_L_E_T_<>'*' "
	cQuery+="  	 AND "
	cQuery+="  	 Z28_FILIAL='"+xFilial("Z28")+"' "
	cQuery+="  	 AND "
	cQuery+="  	 Z28_DTFLUX='"+DtoS(dDtFluxo)+"' "
	cQuery+="  	 AND "
	//cQuery+="  	 Z28_VERSAO='"+cVersaoFlu+"' "
	If(cVersaoFlu<>'' .AND. !Empty(cVersaoFlu))
		cQuery+="  Z28_VERSAO='"+cVersaoFlu+"' "
	Else
		cQuery+="  Z28_VERSAO='' "
	EndIf

	If Select("QRYZ28") <> 0
		QRYZ28->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ28"

	IF (QRYZ28->(!Eof()))

		While(QRYZ28->(!Eof()))

			Reclock("Z28" , .T.)

				Z28->Z28_DESCRI:= QRYZ28->Z28_DESCRI
				Z28->Z28_VPAGAR:=QRYZ28->Z28_VPAGAR
				Z28->Z28_VRECEB:=QRYZ28->Z28_VRECEB
				Z28->Z28_VDISPO:=QRYZ28->Z28_VDISPO
				Z28->Z28_DTFLUX:=STOD(QRYZ28->Z28_DTFLUX)
				Z28->Z28_FILIAL:= xFilial("Z28")
				Z28->Z28_VERSAO:=cVersaoNew
			
			Z28->(MSUnlock())

			QRYZ28->(Dbskip())
		
		EndDo

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  19/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada nos gatilhos p/ salvar dados da altera็ใo บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD401Alt()

	/*Utilizado e todos os campos editaveis da tela*/

	M->Z22_HRALTE:=Time()
	M->Z22_NUSUAL:=UsrRetName(RetCodUsr())

Return Date()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED401 บ Autor ณ Willian Wamser        บ Data ณ  22/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fun็ใo utilizada na consulta especifica CCFZ22 que ้ usada บฑฑ
ฑฑบDescricao ณ no campo Z22_CLIFOR da tabela Z22010.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function CCLFOZ22()

    Public lCCLFOZ22:=.T.

    IF(FunName()=='VED401')
        If (M->Z22_TPCLFO ='1')
            ConPad1(,,,"SA1")
        Else
            ConPad1(,,,"FOR")
        EndIf
             
        If(Len(aCpoRet)>0)

            M->Z22_CLIFOR:=aCpoRet[1]
            M->Z22_LCLFOR:=aCpoRet[2]
            
        EndIf

    EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED401 บ Autor ณ Willian Wamser        บ Data ณ  22/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fun็ใo utilizada no campo Z22_CLIFOR como SEGUNDO gatilho. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VED401B()

    Local cLojaRet:=""

    If(!lCCLFOZ22)
        If(M->Z22_TPCLFO = '1') //cliente
            DbSelectArea("SA1")
            DBSetOrder(1)
            DbSeek(xFilial("SA1")+M->Z22_CLIFOR)
            cLojaRet:=SA1->A1_LOJA
        
        ElseIf(M->Z22_TPCLFO = '2') //fornecedor
            DbSelectArea("SA2")
            DBSetOrder(1)
            DbSeek(xFilial("SA2")+M->Z22_CLIFOR)
            cLojaRet:=SA2->A2_LOJA
        
        EndIf
    Else
        cLojaRet:= M->Z22_LCLFOR
    EndIf
    If(Empty(cLojaRet) .or. cLojaRet=='')
        cLojaRet:='01'
    EndIf
    lCCLFOZ22:=.F.
return cLojaRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  22/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para permitir a edi็ใo dos campos ou nใo,    บฑฑ
ฑฑบDesc.     ณ dependendo se o campo Z22_VERSAO estiver preenchido.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED401ED()

	Local lRetorno:=.T.

	If(Empty(M->Z22_VERSAO).or.M->Z22_VERSAO=='')
		lRetorno:=.F.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED401A      บAutor  Willian Wamser    บ Data ณ  18/03/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Parโmetros                                       	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fAjusSX1(cPerg)
	*******************************
	Local aArea := GetArea()

	U_XPutSx1(cPerg,"01","Dt. Fluxo","","","mv_ch1","D",08,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a data do fluxo que deseja gerar novamente."},{""},{""})
	U_XPutSx1(cPerg,"02","Versใo Fluxo","","","mv_ch2","C",03,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a versใo da data do fluxo que deseja gerar novamente."},{""},{""})

	RestArea(aArea)

Return
