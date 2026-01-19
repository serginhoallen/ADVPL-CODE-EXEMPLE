#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED443      บAutor  Willian Wamser    บ Data 26/10/21       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela de altera็ใo de projetoบฑฑ
ฑฑบDesc.     ณ da tela de nใo conformidade.                     		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED443()

	//Local cEstilo:=""

	Private oDlgVDExp
	Private lConfirma:=.F.
	Private cIptCodigo:=Space(8)
	Private cIptDescri:=Space(30)
	Private cTitulo:=""
	Private cDescCampo:=""

	oMainWnd:ReadClientCoords()
	oDlgAltPro:= MsDialog():New(1,1,100,525,OemToAnsi("Projeto da nใo conformidade"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgAltPro:lMaximized := .F.
	oDlgAltPro:lEscClose  := .F.

	oPnlBody := TPanel():New(nil,nil,,oDlgAltPro,,.T.,.F.,,,1,1,,)
	oPnlBody:Align := CONTROL_ALIGN_ALLCLIENT
	
	oIptCodigo:= TGet():New(09,05,bSetGet(cIptCodigo),oPnlBody,40,14,,,,,,,,.T.,,,{||.T.},,,{|| fCngCodigo(cIptCodigo)},.F.,,,,,,,.T.,,,"C๓digo",1)
	oBotConsul := TButton():New(16,45,"P",oPnlBody,{|| fConsulta()}	,10,16,,,,.T.)
	oIptDescri:= TGet():New(09,56,bSetGet(cIptDescri),oPnlBody,150,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Descri็ใo',1)
	
	oBotSvAtSt := TButton():New(16,207,"&Salvar",oPnlBody,{|| MsgRun("Aguarde, alterando os registros..",,{||fbtnAltRec()} )}	,55,16,,,,.T.)

	//CSS

	/*cEstilo:= "QPushButton {background-image: url(rpo:totvssearch.png);background-repeat: none; margin: 2px; "
    cEstilo+= " border-style: outset;"
    cEstilo+= " border-width: 2px;"
    cEstilo+= " border: 1px solid #C0C0C0;"
    cEstilo+= " border-radius: 0px;"
    cEstilo+= " border-color: #C0C0C0;"
    cEstilo+= " font: bold 12px Arial;"
    cEstilo+= " padding: 6px;"
    cEstilo+= "}"
    cEstilo+= "QPushButton:pressed {"
    cEstilo+= " background-color: #e6e6f9;"
    cEstilo+= " border-style: inset;"
    cEstilo+= "}"
	
	oBotConsul:SetCss(cEstilo)*/

	ACTIVATE DIALOG oDlgAltPro CENTER

Return

Static Function fConsulta()

	U_Z15P443()
	fCngCodigo(cIptCodigo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED443      บAutor  Willian Wamser    บ Data ณ  26/10/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo OnChange do campo oIptDescri        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCngCodigo(cProjeto)

	DBSelectArea("Z15")
	DbSetOrder(1)
	DBSeek(xFilial("Z15")+cProjeto)
	cIptDescri:= Z15->Z15_DESCRI
	DBCloseArea("Z15")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED443    บAutor  Willian Wamser    บ Data ณ  26/10/21 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo OnClick do componente oBotSvAtSt.   				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAltRec()
	
    cFNC:= QI2->QI2_FNC

	If(cIptCodigo<>'' .and. !Empty(cIptCodigo))
		
		If(Aviso("Altera็ใo de projeto","Voc๊ deseja realmente alterar o campo projeto da nใo conformidade "+cFNC+" ?",{"Sim","Nใo"})=1)

			fUpdateQI2(cFNC,cIptCodigo)

			Aviso("Altera็ใo de projeto","Altera็ใo realizada com sucesso!",{"Ok"})
			Close(oDlgAltPro)
		Else
			Aviso("Altera็ใo de projeto","Opera็ใo abortada.",{"Ok"})
		EndIf
			
	Else
		Aviso("Altera็ใo de projeto","Por favor, preencha o campo c๓digo.",{"Ok"})
		oIptCodigo:SetFocus()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED443    บAutor  Willian Wamser    บ Data ณ  26/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que atualiza o coordenador na Z15010.  			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUpdateQI2(cFNC,cProjeto)

	Local cUpdateQI2:=""
	Local nStatusDel:=0

	cUpdateQI2+=" UPDATE "
	cUpdateQI2+=" "+RetSqlName("QI2")+" "
	cUpdateQI2+=" SET "
	cUpdateQI2+=" QI2_CDPROJ= '"+cProjeto+"' "
	cUpdateQI2+=" WHERE "
	cUpdateQI2+=" QI2_FNC = "+cFNC+" "
	cUpdateQI2+=" AND "
	cUpdateQI2+=" D_E_L_E_T_<>'*' "
	cUpdateQI2+=" AND "
	cUpdateQI2+=" QI2_FILIAL='"+xFilial("QI2")+"' "

	nStatusDel := TCSqlExec(cUpdateQI2)

	if (nStatusDel < 0)
		lErro:=.T.
		conout("fUpdateQI2: TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED443      บAutor  Willian Wamser    บ Data ณ  26/10/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por chamar a consulta personalizada.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Z15P443()

	//Esta fun็ใo ้ utilizada na consulta especifica no configurador chamada Z15PZF QUE ษ USADA NO CAMPO Z17_COSUPR.

	Local cTitulo		:= "Projetos"
	Local cQuery		:= "" 								//obrigatorio
	Local cAlias		:= "Z15"							//obrigatorio
	Local cCpoChave		:= "Z15_CODPRO" 					//obrigatorio
	Local cTitCampo		:= RetTitle(cCpoChave)			//obrigatorio
	Local cMascara		:= PesqPict(cAlias,cCpoChave)	//obrigatorio
	//Local nTamCpo		:= TamSx3(cCpoChave)[1]
	Local cRetCpo		:= "M->QI2_CDPROJ"					//obrigatorio
	Local nColuna		:= 1
	//Local cCodigo		:= M->Z15_COSUPR		//pego o conteudo e levo para minha consulta padrใo
	Local lIncluir		:=.T.
	Local cFonte		:="VED443"
	Local aCamPesq 		:= {"1 - C๓d. Projeto","2 - Descri็ใo"}
	Private bRet 		:= .F.

	//Monto minha consulta, neste caso quero retornar apenas uma coluna, mas poderia inserir outros campos para compor outras colunas no grid, lembrando que nใo posso utilizar um alias para o nome do campo, deixar o nome real.
	//Posso fazer qualquer tipo de consulta, usando INNER, GROUPY BY, UNION's etc..., desde que mantenha o nome dos campos no SELECT.

	cQuery += " SELECT "
	cQuery += " 	Z15_CODPRO, "
	cQuery += " 	REPLACE(RTRIM(LTRIM(Z15_DESCRI)),'''','') Z15_DESCRI "
	cQuery += " FROM "
	cQuery += " 	"+RetSQLName("Z15")+" "
	cQuery += " WHERE "
	cQuery += " 	Z15_FILIAL='"+xFilial("Z15")+"' "
	cQuery += " 	AND "
	cQuery += " 	D_E_L_E_T_<>'*' "
	cQuery += "	 	AND "
	cQuery += " 	Z15_STATUS=0 "
	cQuery += "	 	AND "
	cQuery += " 	Z15_MODELO=0 "
	cQuery += " ORDER BY Z15_CODPRO "

	bRet := U_FiltroF3(cTitulo,cQuery,200,cAlias,cCpoChave,cTitCampo,cMascara,cRetCpo,nColuna,lIncluir,cFonte,aCamPesq)
Return(bRet)
