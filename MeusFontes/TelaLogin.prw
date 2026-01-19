#include 'tbiconn.ch'
#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TOTVS.ch"
#Include 'totvs.ch'
#INCLUDE "DBTREE.CH"
// ------------------------------------------------------------------------
// |  Desenvolvido por: Sérgio Ortória Simões                             |
// |  Data: 23/04/2025                                                    |
// |  "Se ta funcionando então não mexe."                                 |
// |  Linkedin: http://shre.ink/sergiosimoes                              | 
// ------------------------------------------------------------------------

Static __lAdmin:= .F.
Static __cUser := ""
Static __cNome := ""
User Function XTmpDevMan()
	Local cEmp     := ""
	Local cFil     := ""
	Private oSelWnd

	SelUser(@cEmp, @cFil, oSelWnd ) //Chama o fonte SelUser que vai validar o login do usuario que acessar

	if lOk  //Se o login for admin ele chama o fonte de migração de base
		U_MigraBase()
	endif

Return
Static Function SelUser(cEmp, cFil, oWnd, lLogin)

	Static lOk	:= .T.

	Default lLogin  := .t.

	If lLogin
		lOk	:=	Login(cEmp, cFil, oWnd)  //Chama a funções de Login enviando Empresa e Filial
	EndIf

Return lOk

Static Function Login(cEmp, cFil, oWnd)
	Local oModal
	Local oFont
	Local lOk				:= .F.
	Local cUserName := Space(100)
	Local cSenha    := Space(250)
	Local cUserID   := ""

	//Montagem da tela de Login
	oFont := TFont():New('Arial',, -11, .T., .T.)

	oModal  := FWDialogModal():New()
	oModal:SetEscClose(.f.)
	oModal:setTitle("TOTVS TIDEV - Autenticação Administrativa")
	oModal:setSize(120, 140)
	oModal:createDialog()   //Chama o VldLogin() posterior ao usuario inserir as informações
	oModal:AddButton("OK", {|| lOk := VldLogin(cUserName, cSenha, @cUserID),  IF(lOk, oModal:DeActivate(), NIL)}     , "OK",,.T.,.F.,.T.,)
	oModal:AddButton("Cancelar",{|| lOk := .F., oModal:DeActivate()}     , "Cancelar",,.T.,.F.,.T.,)

	@ 010,005 Say "Usuario:" PIXEL of oModal:getPanelMain()   FONT oFont
	@ 018,005 GET oUsuario  VAR cUserName  SIZE 130, 9 OF oModal:getPanelMain() PIXEL FONT oFont

	@ 032,005 Say "Senha:" PIXEL of oModal:getPanelMain()  FONT oFont
	@ 040,005 GET oSenha VAR cSenha PASSWORD  SIZE 130, 9 OF oModal:getPanelMain() PIXEL FONT oFont

	oModal:Activate()

	If lOk
		__cUserId := cUserID
	Else
		Return
	EndIf

Return lOk
Static Function VldLogin(cUser, cSenha, cUserID)
	Local lRet    := .F.
	Local aUser   := {}
	Local nRetPsw := 0
	__lAdmin := .F.

	//Recebe usuario e senha
	cUser     := Alltrim(cUser)
	cSenha    := Alltrim(cSenha)
	nRetPsw   := PswAdmin(cUser, cSenha) //A função retorna 0 se o usuário for do grupo de admin, 1  não admin e 2 se for senha inválida.

	If nRetPsw == 0 .and. ! cUser $ "ATENDCONSULTA,SYSTEM"   //Usuario admin
		lRet     := .T.
		__lAdmin := .T.
	Elseif nRetPsw == 2  //Senha invalida
		FWAlertWarning("Senha e/ou usuario invalidos!")
		lRet:= .F.
	Elseif nRetPsw == 1 .or. cUser == "ATENDCONSULTA" .Or. cUser == "SYSTEM"  // Usuario Não admin
		FWAlertWarning('O usu rio Não   admin!')
		lRet        := .F.
	Endif

	If lRet
		aUser	:= PswRet() //Retorna vetor contendo informações do Usuário ou do Grupo de Usuários.
		cUserID := aUser[1, 1]
		__cNome := aUser[1, 4]
		__cUser := cUserID
	EndIf

Return lRet
