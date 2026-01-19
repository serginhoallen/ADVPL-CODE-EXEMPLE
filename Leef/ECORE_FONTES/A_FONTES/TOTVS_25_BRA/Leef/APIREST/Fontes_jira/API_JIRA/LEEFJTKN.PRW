#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.ch"
#include "topconn.ch"
#Include "FileIo.ch"

Static cLFTitMSG := 'Leef Tools - Token'
Static cLeefTool := 'Leef Tools - Token'

/*/{Protheus.doc} JIRATKN
Tela de acesso aos parametros do Token da API do jira
@type function
@version 1.0
@author Daniel Assis
@since 12/18/2024
/*/
User Function JIRATKN()
	Local cSenhaPFX := ''
    Local cUrlEndP  := '' // "https://jira.e-core.com/rest/"
	Private cUrlEP  := '' // "https://jira.e-core.com/rest/"
	Private cTokenJir    := "" // Token Jira
	Private lUsrAudit := .F.
	if !(lUsrAudit:=(u_Leefer() .or. (RetCodUsr() == '000000')))
		FWAlertinfo("Acesso não autorizado ao Leef Audit Jira", "LAJ - Leef Audit Jira")
		return
	endif
	cSenhaPFX  := padr(cTokenJir:=U_GETOKEN(.F.),60)
    cUrlEndP    := padr(cUrlEP:=U_GETUENDP(.F.),60)
	SetPrvt("oDlg2","oGrp2","oSay1","oSay2","oGet1","oGet2","oBtn3","oBtn2")
	oDlg2      := MSDialog():New( 092,232,175,760,cLeefTool,,,.F.,,,,,,.T.,,,.T. )
	oGrp2      := TGroup():New( 004,004,042,260," EndPoint - Token de Acesso Ao Jira",oDlg2,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oGet2      := TGet():New( 012,008,{|u| If(PCount()>0,cUrlEndP:=u,cUrlEndP)},oGrp2,160,008,'@X',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUrlEndP",,)
	oGet3      := TGet():New( 022,008,{|u| If(PCount()>0,cSenhaPFX:=u,cSenhaPFX)},oGrp2,160,008,'@X',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cSenhaPFX",,)
	oBtn3      := TButton():New( 022,180,"Gravar",oGrp2,{||cTokenJir:=alltrim(cSenhaPFX),U_GETOKEN(.T.,@cTokenJir),cUrlEndP:=U_GETUENDP(.T.,cUrlEndP),FWAlertInfo("Parametro gravado com Sucesso."),oDlg2:End()},060,012,,,,.T.,,"",,,,.F. )
	oDlg2:Activate(,,,.T.)
Return

/*/{Protheus.doc} GETUENDP
Função que busca ou grava nos parâmetros o endpoint de acesso ao Jira.
@type function
@version 1.0
@author Daniel Assis
@since 12/18/2024
@param lSave, logical, Parametro que informa se irá Gravar ou somente Buscar o EndPoint. Se o parametro estiver True e já existir é executada a atuialização.
@param cUEPgrv, character, EndPoint a ser Gravado.
@return Character, Retorna o EndPoint
/*/
User Function GETUENDP(lSave,cUEPgrv)
    Local cUrEPRet := ''
	// Path do certificado pfx exportado
	Default lSave :=  .F.
	dbSelectArea("SX6")
	DBSetorder(1)
	if lSave
		If !SX6->( DbSeek( xFilial("SX6") + "LFUEPJIRA" ) )
			RecLock("SX6", .T.)
			//SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LFUEPJIRA"
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "End Point Jira"
			SX6->X6_PROPRI  := 'U'
		else
			RecLock("SX6", .F.)
		EndIf
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG :=  Encode64(cUEPgrv)
    	SX6->( MsUnlock() )
	endif
	If SX6->( DbSeek( xFilial("SX6") + "LFUEPJIRA" ) )
		cUrEPRet := AllTrim( SX6->X6_CONTEUD)
    	cUrlEP := alltrim(Decode64(cUrEPRet))
        cUrEPRet := cUrlEP 
	endif
return(cUrEPRet)

/*/{Protheus.doc} GETOKEN
Função responsavel pela busca ou gravação do Token.
@type function
@version 1.0
@author Daniel Assis
@since 12/18/2024
@param lSave, logical, Parametro que informa se irá Gravar ou somente Buscar o Token. Se o parametro estiver True e já existir é executada a atuialização.
@param cPassGrv, character, Token a ser Encodado e gravado no parametro.
@return Character, Em caso do param lSave estiver Falso retorna o Token gravado no parametro, já decodado.
/*/
User Function GETOKEN(lSave,cPassGrv)
	// Path do certificado pfx exportado
    Local cPassRet := ''
	Default lSave :=  .F.
	dbSelectArea("SX6")
	DBSetorder(1)
	if lSave
		If !SX6->( DbSeek( xFilial("SX6") + "LFTKNJIRA" ) )
			RecLock("SX6", .T.)
			//SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LFTKNJIRA"
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Token Jira"
			SX6->X6_PROPRI  := 'U'
		else
			RecLock("SX6", .F.)
		EndIf
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG :=  Encode64(cPassGrv)
    	SX6->( MsUnlock() )
	endif
	If SX6->( DbSeek( xFilial("SX6") + "LFTKNJIRA" ) )
		cPassRet := AllTrim( SX6->X6_CONTEUD)
    	cTokenJir := alltrim(Decode64(cPassRet))
        cPassRet := cTokenJir
	endif
return(cPassRet)





