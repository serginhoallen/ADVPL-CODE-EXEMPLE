#Include "Protheus.ch"
#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED407 บ Autor ณ Willian Wamser        บ Data ณ  20/04/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte criado para importar os dados feito pela placa jiga  บฑฑ
ฑฑบ          ณ referente aos testes dos produtos eletronicos da Servitec  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VED407()

	Local aFiles:={}
	Local i:=1

	Private cCaminho:=""

	RpcSetType(3)
	RpcSetEnv("01","01",,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automแticas

	DbSelectArea("Z37")

	Conout("VED407 - Entrada - Data: "+DTOS(Date())+" | Hora: "+Time())

	ADir(AllTrim(SuperGetMV("VD407CAMIN",.F.,"/C/D/"))+"\*.txt*", aFiles)

	If(Len(aFiles)>0)
		While(i<=Len(aFiles))

			cCaminho:=AllTrim(SuperGetMV("VD407CAMIN",.F.,"/C/D/"))+"\"+aFiles[i]
			//MsgRun("Aguarde, importando teste dos eletr๔nicos para o sistema..",,{|| fImpTxt()})
			fImpTxt()

			i+=1
		EndDo
	EndIf
	Conout("VED407 - Saida - Data: "+DTOS(Date())+" | Hora: "+Time())
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED407  บAutor  ณWillian Wamser    บ Data ณ  23/04/2021      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados que vieram do txt.	                           ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImpTxt(aCabecalho)
	**************************
	Local aTeste:={}
	Local lOK:=.T.
	Local i:=1
	Local lErro:=.F.
	Local cVersaoNew:=""
	Local lNewVersao:=.F.

	aTeste:=fLeArqu()
	aTesteOk:={}
	If len(aTeste)>0

		DA1->(DBSetOrder(1))
		SB1->(DBSetOrder(1))

		/// Valida็ใo dos dados importados

		while (i<=len(aTeste).and.(lOK=.T.))

			If (!U_fConsOP(aTeste[i][3]))
				Conout("VED407 - Por favor, verifique o c๓digo de OP "+aTeste[i][3]+" da linha "+cValToChar(i)+", pois o c๓digo nใo ้ vแlido.")
				lOK:=.F.
			Endif

			aadd(aTesteOk,{aTeste[i][1],aTeste[i][2],aTeste[i][3],aTeste[i][4],aTeste[i][5],aTeste[i][6],aTeste[i][7],aTeste[i][8],aTeste[i][9],aTeste[i][10],aTeste[i][11],aTeste[i][12],aTeste[i][13],aTeste[i][14],aTeste[i][15],aTeste[i][16],aTeste[i][17],aTeste[i][18]})

			i+=1
		EndDo

		If (lOK)

			lNewVersao:=(!fConsZ37(aTesteOk[i-1][4]))
			cVersaoNew:=fRetVersao(aTesteOk[i-1][4])
			cVersaoNew:=AllTrim(STR(VAL(cVersaoNew)+1))
			lErro:=fInsereZ37(aTesteOk)

			If(!lErro)

				If(lNewVersao)
					fCriaArq(aTesteOk[i-1][4],"1",aTesteOk)
				Else
					fCriaArq(aTesteOk[i-1][4],cVersaoNew,aTesteOk)

				EndIf

				If FERASE(AllTrim(cCaminho)) == -1
					Conout('VED407 - Falha na dele็ใo do Arquivo')
				Else
					Conout('VED407 - Arquivo deletado com sucesso.')
				Endif

				Conout("VED407 - Codigo de serie "+aTesteOk[1][4]+" importado com sucesso. ",{"Ok"})
			Else
				Conout("VED407 - Importacao do codigo de serie "+aTesteOk[1][4]+" abortada.",{"Ok"})
			EndIf
		Endif
	Else
		Conout("VED407 - Nenhum conteudo no arquivo.")
		Return .F.

	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED407  บAutor  ณWillian Wamser    บ Data ณ  23/04/2021      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo de dados do txt e retorna.               ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCriaArq(cNumser,cversao,aLinhas)
	*************************
	Local cPastaDest:="testeeletronicos/"
	Local nHandle := FCREATE(cPastaDest+"\"+cNumser+"-"+cversao+".txt")
	Local i:=1

	if nHandle = -1
		conout("VED407 - Erro ao criar arquivo - ferror " + Str(Ferror()))
	else
		While(i<=Len(aLinhas))
			FWrite(nHandle, aLinhas[i][1]+';'+aLinhas[i][2]+';'+aLinhas[i][3]+';'+aLinhas[i][4]+';'+aLinhas[i][5]+';'+aLinhas[i][6]+';'+aLinhas[i][7]+';'+aLinhas[i][8]+';'+aLinhas[i][9]+';'+aLinhas[i][10]+';'+aLinhas[i][11]+';'+aLinhas[i][12]+';'+aLinhas[i][13]+';'+aLinhas[i][14]+';'+aLinhas[i][15]+';'+aLinhas[i][16]+';'+aLinhas[i][17]+';'+aLinhas[i][18]+CRLF)

			i+=1
		EndDo
		FClose(nHandle)
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED407      บAutor  Willian Wamser    บ Data ณ  22/04/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar a versใo atual n๚mero de   บฑฑ
ฑฑบDesc.     ณ s้rie.													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetVersao(cNumSer)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+=" SELECT TOP 1 "
	cQuery+="  Z37_TESTE "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z37")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z37_FILIAL='"+xFilial("Z37")+"' "
	cQuery+="  AND "
	cQuery+="  Z37_NUMSER='"+cNumSer+"' "
	cQuery+=" ORDER BY CAST (Z37_TESTE AS INT) DESC "

	If Select("QRYVER") <> 0
		QRYVER->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVER"

	If (QRYVER->(!Eof()))
		cRetorno:=QRYVER->Z37_TESTE
	EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED407  บAutor  ณWillian Wamser    บ Data ณ  22/04/2021      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerenciar a inser็ใo na tabela Z37.			   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static FUnction fInsereZ37(aTesteOk)

	Local lErro:=.F.
	Local cVersaoNew:=""
	Local lNewVersao:=.F.

	lNewVersao:=(!fConsZ37(aTesteOk[1][4]))
	cVersaoNew:=fRetVersao(aTesteOk[1][4])
	cVersaoNew:=AllTrim(STR(VAL(cVersaoNew)+1))

	Begin Transaction

		Reclock("Z37",.T.)

		Z37_FILIAL:=xFilial("Z37")
		Z37_DATA:=CTOD(aTesteOk[1][1])
		Z37_HORA:=aTesteOk[1][2]
		Z37_OP:=aTesteOk[1][3]
		Z37_NUMSER:=aTesteOk[1][4]
		Z37_FASE:=aTesteOk[1][5]
		Z37_APROVA:=aTesteOk[1][6]
		Z37_FALHA:=aTesteOk[1][7]
		Z37_PATE01:=aTesteOk[1][8]
		Z37_PATE02:=aTesteOk[1][9]
		Z37_PATE03:=aTesteOk[1][10]
		Z37_PATE04:=aTesteOk[1][11]
		Z37_PATE05:=aTesteOk[1][12]
		Z37_PATE06:=aTesteOk[1][13]
		Z37_PATE07:=aTesteOk[1][14]
		Z37_PATE08:=aTesteOk[1][15]
		Z37_PATE09:=aTesteOk[1][16]
		Z37_PATE10:=aTesteOk[1][17]
		Z37_PATE11:=aTesteOk[1][18]

		If(lNewVersao)
			Z37_TESTE:="1"
		Else
			Z37_TESTE:=cVersaoNew
		EndIf

		Z37_DTCADA:=DATE()
		Z37_HRCADA:=TIME()
		Z37_NUSUCA:="VED407"

		Z37->(MSUnlock())

	End Transaction

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED407      บAutor  Willian Wamser    บ Data ณ  22/04/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna se numero de s้rie existe na Z37.  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsZ37(cNumSer)

	Local lRetorno:=.F.
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+="  Z37_NUMSER "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z37")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z37_FILIAL='"+xFilial("Z37")+"' "
	cQuery+="  AND "
	cQuery+="  Z37_NUMSER='"+cNumSer+"' "

	If Select("QRYZ3721") <> 0
		QRYZ3721->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ3721"

	If(QRYZ3721->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED407  บAutor  ณWillian Wamser    บ Data ณ  23/04/2021      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo de dados do txt e retorna.               ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLeArqu()
	*************************

	Local aLinha
	Local aTeste	:={}

	nHandle:=FT_FUSE(cCaminho)  //abrir

	If nHandle==-1
		Conout("Erro de abertura","Falha na abertura do arquivo selecionado!",{"Voltar"})
		Return aTeste
	Endif

	FT_FGOTOP() //vai para o topo

	Procregua(FT_FLASTREC())  //quantos registros para ler

	While !FT_FEOF()
		IncProc()

		//Capturar dados
		cLinha := AllTrim(Upper(FT_FREADLN()))  //lendo a linha

		aLinha := StrTokArr(cLinha,";")

		aadd(aTeste,aLinha)

		FT_FSKIP()   //proximo registro no arquivo txt
	End

	FT_FUSE()  //fecha o arquivo txt

Return aTeste
