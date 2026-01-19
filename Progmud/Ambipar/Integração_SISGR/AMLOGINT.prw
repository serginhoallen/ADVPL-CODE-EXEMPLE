#Include "Protheus.ch"
#Include "Topconn.ch"

#Define DIFERENTE_DE "D"
#Define MAIOR_QUE "M"

//-------------------------------------------------------------------
/*/{Protheus.doc} AMLOGINT

Classe para gravar log de integracao.

@author	Joaquim Novaes Junior
@since	25/02/2022
@version P12

/*/
//--------------------------------------------------------------------

class AMLOGINT
	
	data cCod_Integ
	data cTipo_Integ
	data cDesc_Tipo
	data cStatus_Integ
	data cObs_Integ
	data dData_Integ
	data cHora_Integ
	data cUsuario_Integ
	data cTabela_Base
	data nRecno_TBase
	data nID_Cargo
	data cChave_Cadastro
	data cJson_Envio
	data cJson_Retorno

	Method new() Constructor				// Construtor do Objeto
	Method Grava_Log()						// Grava Tabela de Log
	Method RETCOD_Log()                     // Retorna próximo codigo da tabela de integracao.
	Method RETDESC_LOG(cPadrao)             // Retorna descricao de padrao de integração
	
endClass


//-------------------------------------------------------------------
/*/{Protheus.doc} AMLOGINT:NEW

Criação da Classe AMLOGINT

@author	Joaquim Novaes Junior
@since	25/02/2022
@version P12

/*/
//--------------------------------------------------------------------

Method New() Class AMLOGINT

	cTipo_Integ := ""
	cDesc_Tipo := ""
	cObs_Integ := ""
	cStatus_Integ := ""
	dData_Integ := ""
	cHora_Integ := ""
	cUsuario_Integ := ""
	cTabela_Base := ""
	nRecno_TBase := ""
	nID_Cargo := 0
	cChave_Cadastro := ""
	cJson_Envio := ""
	cJson_Retorno := ""

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} AMLOGINT:Grava_Log

Método que irá receber a chave da NFe e atualizar array com 
informações comparativas de campos, para cada item da NF

@author	Joaquim Novaes Junior
@since	15/12/2021
@version P12

/*/
//--------------------------------------------------------------------

Method Grava_Log() Class AMLOGINT

	//Begin Transaction

	RecLock("SZG",.T.)
	SZG->ZG_FILIAL  := xFilial("SZG")
	SZG->ZG_CODINTE := ::RETCOD_Log()
	SZG->ZG_CHVCADA := ::cChave_Cadastro
	SZG->ZG_TIPOINT := ::cTipo_Integ
	SZG->ZG_DESCINT := ::cDesc_Tipo
	SZG->ZG_STINTEG := ::cStatus_Integ
	SZG->ZG_OBSINTE := ::cObs_Integ
	SZG->ZG_DATAINT := ::dData_Integ
	SZG->ZG_HORAINT := ::cHora_Integ
	SZG->ZG_USUAINT := ::cUsuario_Integ
	SZG->ZG_TABBASE := ::cTabela_Base
	SZG->ZG_RECTBAS := ::nRecno_TBase
	SZG->ZG_IDCARGO := ::nID_Cargo
	SZG->ZG_JSENVIO := ::cJson_Envio
	SZG->ZG_JSRETOR := ::cJson_Retorno
	MsUnlock()

	//End Transaction
	
Return()


//-------------------------------------------------------------------
/*/{Protheus.doc} AMLOGINT:RETCOD_Log

Retorna próxima sequencia de codigo da tabela de log.

@author	Joaquim Novaes Junior
@since	25/02/2022
@version P12

/*/
//--------------------------------------------------------------------

Method RETCOD_Log() Class AMLOGINT

	Local cCod_Integ := StrZero(0,TamSX3("ZG_CODINTE")[1])
	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local aArea := GetArea()

	cQuery := "SELECT TOP(1) ZG_CODINTE"
	cQuery += " FROM "+RetSqlName("SZG")+" SZG"
	cQuery += " WHERE"
	cQuery += " ZG_FILIAL = '"+xFilial("SZG")+"' AND"
	cQuery += " SZG.D_E_L_E_T_ = ''"
	cQuery += " ORDER BY ZG_CODINTE DESC"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If !(cAlias)->(Eof())
		cCod_Integ := (cAlias)->ZG_CODINTE
	EndIf
	(cAlias)->(dbCloseArea())

	cCod_Integ := Soma1(cCod_Integ)

	RestArea(aArea)
	
	
Return(cCod_Integ)


//-------------------------------------------------------------------
/*/{Protheus.doc} AMLOGINT:RETCOD_Log

Retorna próxima sequencia de codigo da tabela de log.

@author	Joaquim Novaes Junior
@since	25/02/2022
@version P12

/*/
//--------------------------------------------------------------------

Method RETDESC_LOG(cPadrao) Class AMLOGINT

	Local aRet_Padrao := {"",""}
	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local aArea := GetArea()

	cQuery := "SELECT X5_DESCRI,X5_DESCSPA"
	cQuery += " FROM "+RetSqlName("SX5")+" SX5"
	cQuery += " WHERE"
	cQuery += " X5_FILIAL = '"+xFilial("SX5")+"' AND"
	cQuery += " X5_TABELA = 'ZE' AND"
	cQuery += " X5_CHAVE = '"+cPadrao+"' AND"
	cQuery += " SX5.D_E_L_E_T_ = ''"
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If !(cAlias)->(Eof())
		aRet_Padrao := {AllTrim((cAlias)->X5_DESCRI),AllTrim((cAlias)->X5_DESCSPA)}
	EndIf
	(cAlias)->(dbCloseArea())

	RestArea(aArea)
	
Return(aRet_Padrao)
