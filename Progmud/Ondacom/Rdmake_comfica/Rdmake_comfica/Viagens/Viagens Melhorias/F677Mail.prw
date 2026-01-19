#Include 'Protheus.ch'
#Include "Protheus.ch"
#Include "Totvs.ch"
#Include "RESTFUL.ch"
#Include "tbiconn.ch"
#Include "FWMVCDef.ch"
#include 'rwmake.ch'

//--------------------------------------------------------------------
/*
/{Protheus.doc} F677MAIL
Ponto de entrada para envio de e-mail personalizado nos Eventos sobre prestação de contas

@author Isaias Gravatal
@since  09/03/2024
@obs    
@version 1.0
/
*/
//--------------------------------------------------------------------


User Function F677MAIL()
	
    Local nOpcao     := PARAMIXB[1]
	Local cAssunto   := PARAMIXB[2]
	Local cMensagem  := PARAMIXB[3]
	Local aRet := {'',''}

	Default cCodAprv := ""
	Default cRecPag  := ""

	//Opções de envio (nOpcao)
	// 1 - Aviso ao Gestor sobre prestação pendente de aprovação
	// 2 - Aviso ao participante sobre prestação reprovada pelo gestor
	// 3 - Aviso ao participante sobre prestação reprovada pelo Depto Viagens
	// 4 - Aviso ao participante sobre pagamento liberado
	// 5 - Aviso ao participante sobre prestação finalizada pelo Depto Viagens

	If nOpcao == 1	//Aviso ao Gestor sobre prestação pendente de aprovação

		nLayOut	:= 4
		aRet[1] := "Prestação de Contas - Aprovação"
		aRet[2] := "A prestação de contas está pendente de sua aprovação."

	ElseIf nOpcao == 2	//Aviso ao participante sobre prestação reprovada pelo gestor.

		If !MsgYesNo("Deseja alterar mensagem padrão de reprovação de prestação de contas?", "Reprovação de Prestação")
			cNomeGestor := GETADVFVAL("RD0","RD0_NOME",xFilial("RD0")+ cCodAprv ,1,"")+". "

			aRet[1] := "Prestação de Contas - Reprovada"
			aRet[2] := "Prestação de contas foi reprovada pelo Aprovador: "
			aRet[2] += AllTrim(cNomeGestor) + ". Por favor, entre em contato com o mesmo para maiores esclarecimentos. "
		Else
			oDlg1Frm := MSDialog():New( 091, 232, 250, 500, "Reprovação de Prestação de conta!" ,,, .F.,,,,,, .T.,,, .T. )

			oSay1Frm := TSay():New( 010 ,008 ,{ || "Assunto"}, oDlg1Frm ,,,.F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )
			oSay2Frm := TSay():New( 025 ,008 ,{ || "Mensagem"}, oDlg1Frm ,,,.F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )

			oGet1Frm := TGet():New( 008 ,060 ,{ | u | If( PCount() == 0 ,cAssunto , cAssunto := u )}, oDlg1Frm, 50, 008,,, CLR_BLACK, CLR_WHITE,,,, .T., "",,, .F., .F.,, .F. ,.F., "", "cAssunto"  ,,)
			oGet2Frm := TGet():New( 023 ,060 ,{ | u | If( PCount() == 0 ,cMensagem, cMensagem:= u )}, oDlg1Frm, 50, 008,,, CLR_BLACK, CLR_WHITE,,,, .T., "",,, .F., .F.,, .F. ,.F., "", "cMensagem" ,,)

			oBtn1Frm := TButton():New( 040 ,020 ,"Enviar  " ,oDlg1Frm ,{ || oDlg1Frm:End(), lVolta := .F. } ,040 ,012 ,,,,.T. ,,"" ,,,,.F. )
			// oBtn2Frm := TButton():New( 040 ,080 ,"Cancelar" ,oDlg1Frm ,{ || oDlg1Frm:End(), lVolta := .T. } ,040 ,012 ,,,,.T. ,,"" ,,,,.F. )
			oDlg1Frm:Activate( ,,,.T.)

			aRet[1] := cAssunto
			aRet[2] := cMensagem
		EndIf

	ElseIf nOpcao == 3	//Aviso ao participante sobre prestação reprovada pelo Depto Viagens.

		If !MsgYesNo("Deseja alterar mensagem padrão de reprovação de prestação de contas?", "Reprovação de Prestação")
			cNomeGestor := GETADVFVAL("RD0","RD0_NOME",xFilial("RD0")+ cCodAprv ,1,"")+". "

			aRet[1] := "Prestação de Contas - Reprovada"
			aRet[2] := "Prestação de contas foi reprovada na conferência pelo Departamento de Viagens."
			aRet[2] += AllTrim(cNomeGestor) + ". Por favor, entre em contato com o mesmo para maiores esclarecimentos. "
		Else
			oDlg1Frm := MSDialog():New( 091, 232, 250, 500, "Reprovação de Prestação de conta!" ,,, .F.,,,,,, .T.,,, .T. )

			oSay1Frm := TSay():New( 010 ,008 ,{ || "Assunto"}, oDlg1Frm ,,,.F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )
			oSay2Frm := TSay():New( 025 ,008 ,{ || "Mensagem"}, oDlg1Frm ,,,.F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )

			oGet1Frm := TGet():New( 008 ,060 ,{ | u | If( PCount() == 0 ,cAssunto , cAssunto := u )}, oDlg1Frm, 50, 008,,, CLR_BLACK, CLR_WHITE,,,, .T., "",,, .F., .F.,, .F. ,.F., "", "cAssunto"  ,,)
			oGet2Frm := TGet():New( 023 ,060 ,{ | u | If( PCount() == 0 ,cMensagem, cMensagem:= u )}, oDlg1Frm, 50, 008,,, CLR_BLACK, CLR_WHITE,,,, .T., "",,, .F., .F.,, .F. ,.F., "", "cMensagem" ,,)

			oBtn1Frm := TButton():New( 040 ,020 ,"Enviar  " ,oDlg1Frm ,{ || oDlg1Frm:End(), lVolta := .F. } ,040 ,012 ,,,,.T. ,,"" ,,,,.F. )
			oBtn2Frm := TButton():New( 040 ,080 ,"Cancelar" ,oDlg1Frm ,{ || oDlg1Frm:End(), lVolta := .T. } ,040 ,012 ,,,,.T. ,,"" ,,,,.F. )
			oDlg1Frm:Activate( ,,,.T.)

			aRet[1] := cAssunto
			aRet[2] := cMensagem
		EndIf
	ElseIf nOpcao == 4	//Aviso ao participante sobre pagamento liberado

		aRet[1] := "Prestação de Contas - Liberada ao Financeiro"
		aRet[2] := "Prestação de contas foi liberada para acerto financeiro."

		If cRecPag == "P"
			aRet[2] += " Aguarde o pagamento do valor pendente. "
		ElseIf cRecPag == "R"
			aRet[2] += " A empresa aguarda a devolução do valor pendente. "
		EndIf

	ElseIf nOpcao == 5	//Aviso ao participante sobre prestação finalizada pelo Depto Viagens.

		aRet[1] := "Prestação de Contas - Finalizada"
		aRet[2] := "Prestação de contas foi finalizada pelo Departamento de Viagens."

	EndIf

Return aRet


