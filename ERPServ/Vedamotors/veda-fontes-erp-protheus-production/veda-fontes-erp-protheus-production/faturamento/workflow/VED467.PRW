#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED467    ºAutor  Willian Wamser    º Data ³  21/03/22  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função workflow de alteração de clientes nos campos fiscais.±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED467()

	Local aDados:={}
	Local cMotivo:=""
    Local cCliente:=AllTrim(SA1->A1_COD)+" "+AllTrim(SA1->A1_LOJA)+" - "+AllTrim(SA1->A1_NOME)
    Local lAlterou:=.F.

	If(M->A1_MSBLQL<>"1")//Se não estiver desativado

		If(AllTrim(SuperGetMV("VD467EMAIL",.F.,"/C/D/"))<>"")
			cEmails:=AllTrim(SuperGetMV("VD467EMAIL",.F.,"/C/D/"))
		Else
			cEmails:="FISCAL@VEDAMOTORS.COM.BR"
		EndIf

		AAdd(aDados,{"usuario",UsrRetName(RetCodUsr())})
		AAdd(aDados,{"cliente",cCliente})

		If(M->A1_TIPO<>SA1->A1_TIPO)
			lAlterou:=.T.
			cMotivo+="<li>Tipo.</li>"
		Endif
					
		If(M->A1_CGC<>SA1->A1_CGC)
			lAlterou:=.T.
			cMotivo+="<li>CNPJ/CPF.</li>"
		Endif
					
		If(M->A1_INSCR<>SA1->A1_INSCR)
			lAlterou:=.T.
			cMotivo+="<li>Inscrição Estadual.</li>"
		Endif
					
		If(M->A1_EST<>SA1->A1_EST)
			lAlterou:=.T.
			cMotivo+="<li>Estado (UF)</li>"
		Endif

		If(M->A1_MSBLQL<>SA1->A1_MSBLQL)
			lAlterou:=.T.	
			cMotivo+="<li>Ativo.</li>"
		Endif
					
		If(M->A1_SUFRAMA<>SA1->A1_SUFRAMA)
			lAlterou:=.T.
			cMotivo+="<li>Suframa.</li>"
		Endif

		If(M->A1_CALCSUF<>SA1->A1_CALCSUF)
			lAlterou:=.T.
			cMotivo+="<li>Desc. p/ Suframa.</li>"
		Endif

		If(M->A1_GRPTRIB<>SA1->A1_GRPTRIB)
			lAlterou:=.T.
			cMotivo+="<li>Grupo Tributário.</li>"
		Endif

		If(M->A1_CODMUN<>SA1->A1_CODMUN)
			lAlterou:=.T.
			cMotivo+="<li>Município ZF</li>"
		Endif

		If(M->A1_SIMPNAC<>SA1->A1_SIMPNAC)
			lAlterou:=.T.
			cMotivo+="<li> Opt. Simples Nacional</li>"
		Endif

		If(M->A1_CONTRIB<>SA1->A1_CONTRIB)
			lAlterou:=.T.
			cMotivo+="<li>Contribuinte.</li>"
		Endif

		If(M->A1_MENSAGE<>SA1->A1_MENSAGE)
			lAlterou:=.T.
			cMotivo+="<li>Mensagem.</li>"
		Endif
		If(lAlterou)
			AAdd(aDados,{"motivo",AllTrim(cMotivo)})	
			U_WorkFlow("Alteracao de cliente - Dados fiscais - "+cCliente,cEmails,"WFVD467",aDados)
		EndIf
	
	EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED467    ºAutor  Willian Wamser    º Data ³  17/02/22  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada no gatinho 001  do campo A1_MSBLQL.		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VD467ALT()

	Local dRetorno:=""

	If((M->A1_MSBLQL<>SA1->A1_MSBLQL .AND. (M->A1_MSBLQL=='2' .OR. M->A1_MSBLQL=='')))
		dRetorno:=date()
	EndIf

Return dRetorno
