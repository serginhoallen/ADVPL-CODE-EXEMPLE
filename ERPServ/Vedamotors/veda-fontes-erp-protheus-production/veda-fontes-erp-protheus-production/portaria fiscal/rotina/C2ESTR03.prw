#Include "Protheus.ch"
#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

//Relatorio de Romaneio de Carga
/*User Function C2ESTR03()

Private cPergt := "C2ESTR03"

C2SX1()

If Pergunte(cPergt)

C2RELATO()

EndIf

Return
*/
User Function C2RELATO()



Local cPergt   := "A"
Local oReport
Local oSection
//Local nX := 0
//Local cPicture := "@E 999,999,999.99"

IF DB1->DB1_HOMOLO <> '1' .AND. DB1->DB1_HOMOLO <> '9' .AND. DB1->DB1_HOMOLO <> '8'
	MsgStop("Solicite liberação do departamento Resp. Para impressão do romaneio")
	Return
EndIf

//oReport := TReport():New(cPergt,"Romaneio de Recebimentos de Cargas",cPergt, {|oReport| C2IMPRES(oReport)},"Romaneio de Recebimentos de Cargas")
oReport := TReport():New('C2ESTR03',"Romaneio de Recebimentos de Cargas",cPergt, {|oReport| C2IMPRES(oReport)},"Romaneio de Recebimentos de Cargas")
oReport:SetLandsCape()
oSection:= TRSection():New(oReport)

//oReport:SetLineHeight(120)
oReport:SetLineHeight(100)
oReport:HideParamPage()
//oReport:nFontBody := IIF(oReport:nFontBody < 10, 10,oReport:nFontBody)

oReport:nfontbody:=8
//oReport:cfontbody:="Calibri"

//    oReport:nLineHeight := IIF(oReport:nLineHeight < 50, 50,oReport:nLineHeight)

TRCELL():New(oSection, "DB1_NRAVRC"	,,"Nr.Aviso",,TamSx3("DB1_NRAVRC")[1])
TRCELL():New(oSection, "DB1_NRDOC"  ,,"Docto",,15)
TRCELL():New(oSection, "DB3_NUMPC"  ,,"Pedido",,TamSx3("DB3_NUMPC")[1]+5)
//   	TRCELL():New(oSection, "DB1_CLIFOR"	,,,,TamSx3("DB1_CLIFOR")[1])
TRCELL():New(oSection, "A2_NOME"	,,"Cliente",,25)
//TRCELL():New(oSection, "DB1_ENTREG"	,,,,TamSx3("DB1_ENTREG")[1])
TRCELL():New(oSection, "B1_COD"	    ,,"Codigo",,20)
//TRCELL():New(oSection, "B1_DESC"	,,"Produto",,40)
TRCELL():New(oSection, "B1_DESC"	,,"Produto",,50/*TamSx3("B1_DESC")[1]*/)
TRCELL():New(oSection, "DB1_ESPECI"	,,"Especie",,TamSx3("DB1_ESPECI")[1])
TRCELL():New(oSection, "DB1_VOLUME"	,,"Volume",,TamSx3("DB1_VOLUME")[1])
//TRCELL():New(oSection, "DB3_QTDERE"	,,,,TamSx3("DB3_QTDERE")[1]+5) //Deve ficar em branco
TRCELL():New(oSection, "DB3_QTDERE"	,,"Qtde Recebida.....",,TamSx3("DB3_QTDERE")[1]+5) //Deve ficar em branco
TRCELL():New(oSection, "B1_UM"		,,"UM",,TamSx3("B1_UM")[1])

oReport:PrintDialog()

Return

Static Function C2IMPRES(oReport)

Local cAliasQRY := GetNextAlias()
Local cWhere := ""
Local cNroAviRec:=0
//Local cSqlCliFor:=""

cWhere := "1','2','3','8','9"


/*
If MV_PAR07 == 1 //Listar divergência? == Ambos


ElseIf MV_PAR07 == 2 //Listar divergência? == Nao

cWhere := "1','2','3"

Else //Listar divergência? == Sim

cWhere := "1','2','9"

EndIf
*/

MakeSqlExpr(oReport:uParam)

oReport:Section(1):BeginQuery()

DbSelectArea("DB1")
cNroAviRec:=DB1->DB1_NRAVRC

fValZDB(cNroAviRec)

If(DB1->DB1_TIPO=="1") //1 cliente 2 fornecedor

	BeginSql Alias cAliasQRY
	
		Select DB1_NRAVRC,DB1_NRDOC, DB3_NUMPC ,DB1_CLIFOR,(A1_NOME) A2_NOME ,DB1_ENTREG,B1_COD,B1_DESC,B1_UM,DB1_VOLUME,DB1_ESPECI
		
		From %Table:DB1% DB1
		
		Inner Join %Table:SA1% As SA1
		On SA1.%NotDel% And A1_FILIAL = %xFilial:SA1% And A1_COD = DB1_CLIFOR And A1_LOJA = DB1_LOJA
		
		Inner Join %Table:DB3% DB3
		On DB3.%NotDel% And DB3_FILIAL = %xFilial:DB3% And DB3_NRAVRC = DB1_NRAVRC
		
		Inner Join %Table:SB1% SB1
		On SB1.%NotDel% And B1_FILIAL = %xFilial:SB1% And B1_COD = DB3_CODPRO
		
		Where
		DB1.%NotDel% And DB1_FILIAL = %xFilial:DB1%
		/*And DB1_EMISSA = %Exp:DB1->DB1_EMISSA%
		And DB1_CLIFOR = %Exp:DB1->DB1_CLIFOR%
		And DB1_NRDOC  = %Exp:DB1->DB1_NRDOC%*/
		And DB1_NRAVRC = %Exp:cNroAviRec%
		And DB1_HOMOLO In (%Exp:cWhere%)
				
		Order By DB1_CLIFOR, DB1_NRDOC
	
	EndSql

Else
	BeginSql Alias cAliasQRY
	
		Select DB1_NRAVRC,DB1_NRDOC, DB3_NUMPC ,DB1_CLIFOR,A2_NOME,DB1_ENTREG,B1_COD,B1_DESC,B1_UM,DB1_VOLUME,DB1_ESPECI
		
		From %Table:DB1% DB1
		
		Inner Join %Table:SA2% As SA2
		On SA2.%NotDel% And A2_FILIAL = %xFilial:SA2% And A2_COD = DB1_CLIFOR And A2_LOJA = DB1_LOJA
		
		Inner Join %Table:DB3% DB3
		On DB3.%NotDel% And DB3_FILIAL = %xFilial:DB3% And DB3_NRAVRC = DB1_NRAVRC
		
		Inner Join %Table:SB1% SB1
		On SB1.%NotDel% And B1_FILIAL = %xFilial:SB1% And B1_COD = DB3_CODPRO
				
		Where
		DB1.%NotDel% And DB1_FILIAL = %xFilial:DB1%
		/*And DB1_EMISSA = %Exp:DB1->DB1_EMISSA%
		And DB1_CLIFOR = %Exp:DB1->DB1_CLIFOR%
		And DB1_NRDOC  = %Exp:DB1->DB1_NRDOC%*/
		And DB1_NRAVRC = %Exp:cNroAviRec%
		And DB1_HOMOLO In (%Exp:cWhere%)
		
		Order By DB1_CLIFOR, DB1_NRDOC
	
	EndSql
EndIf
 
fAtzStatus()
DBCloseArea("DB1")



oReport:Section(1):bOnPrintLine := {|| oReport:ThinLine()}
oReport:Section(1):EndQuery()
oReport:Section(1):Print()



Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  C2ESTR03 º Autor ³ Willian Wamser        º Data ³  31/07/20  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Função para atualizar o registro para situação 1.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigaadv                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fAtzStatus()

	If(DB1->DB1_HOMOLO='8')
		RecLock("DB1", .F.)		
  			DB1->DB1_HOMOLO:='1'
  		MsUnLock()
	Endif

return

/*
Static Function C2SX1()

PutSx1(cPergt,"01","Data De"		   	,"","","MV_CH1","D",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"02","Data Ate"			,"","","MV_CH2","D",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"03","Fornecedor De"		,"","","MV_CH3","C",06,0,0,"G","","SA2"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"04","Fornecedor Ate"		,"","","MV_CH4","C",06,0,0,"G","","SA2"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"05","Doc. Entrada de"	,"","","MV_CH5","C",09,0,0,"G","",""	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"06","Doc. Entrada Ate"	,"","","MV_CH6","C",09,0,0,"G","",""	,"","","MV_PAR06","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPergt,"07","Listar Divergentes"	,"","","MV_CH7","N",01,0,0,"C","",""	,"","","MV_PAR07","Ambos","","","","Não","","","Sim","","","","","","","","",{""},{""},{""})

Return
// Por : Luiz Carlos Jaskiw Junior - 20/02/2014
//REVISAO 000 - FABRICIO EDUARDO RECHE - 25/02/2014 - Removido vinculo com Nota */

Static Function fValZDB(cNrAvisoRc)

	Local cQuery:=""
	Local cUpdate:=""
	Local nStatusDel:=0

	cQuery+=" SELECT "
	cQuery+=" 	ZDB_PROD "
	cQuery+=" FROM "
	cQuery+="  	ZDB010 "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	ZDB_FILIAL='"+xFilial("ZDB")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	ZDB_NRAVRC='"+cNrAvisoRc+"' "

	If Select("QRYZDB") <> 0
		QRYZDB->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZDB"

	If(QRYZDB->(!Eof()))

		cUpdate+=" UPDATE "
		cUpdate+=" 	ZDB010 "
		cUpdate+=" SET "
		cUpdate+=" 	D_E_L_E_T_='*' "
		cUpdate+=" WHERE "
		cUpdate+=" 	D_E_L_E_T_<>'*' "
		cUpdate+=" 	AND "
		cUpdate+=" 	ZDB_FILIAL='"+xFilial("ZDB")+"' "
		cUpdate+=" 	AND "
		cUpdate+=" 	ZDB_NRAVRC='"+cNrAvisoRc+"' "

		nStatusDel := TCSqlExec(cUpdate)

		If (nStatusDel < 0)
			conout("TCSQLError() " + TCSQLError())	
		EndIf

	EndIf

Return
