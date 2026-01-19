#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
#DEFINE CRLF Chr(13)+Chr(10)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³				ºAutor	³Dario Jr		º Data ³	11/10/19	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	GRUPO TOLOTTI-MANUTENÇÃO DE ATIVOS-PONTOS DE ENTRADA-02		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	PONTOS DE ENTRADA DO MÓDULO MANUTENÇÃO DE ATIVOS			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGAMNT - 	SOLICITAÇÕES DE SERVIÇO				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³	U_GTMNMO02("MNTA280I") - P.E.	MNTA280I					º±±
±±º         ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista ³ Data	   ³ Manutencao Efetuada                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º         ³          ³                                                    º±±
±±º         ³          ³                                                    º±±
±±º         ³          ³                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/

//////////////////////////////////////////////////////////////////////////////////////
//////////////////	MNTA280I - VALIDA INCLUSÃO OU ALTERAÇÃO DA S.S.	//////////////////
//////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA EXECUTADO NA SOLICITAÇÃO DE SERVIÇOS							//
//	PARA VALIDAR DADOS NA INCLUSÃO OU ALTERAÇÃO DA S.S.								//
//																					//
//	ESSE PONTO DE ENTRADA POSSUI RETORNO LOGICO (VALIDADO OU NÃO VALIDADO)			//
//																					//
//	AQUI ELE É UTILIZADO PARA CPOIAR O CONTEÚDO DO CAMPO TQB_DESCSS PARA O CAMPO	//
//	TQB_ZDSCS1 (Histórico da S.S.)													//
//																					//
//	APLICA-SE A TODAS AS EMPRESAS/FILIAIS DO GRUPO									//
//////////////////////////////////////////////////////////////////////////////////////
User Function MNTA280I
	
    Local lRetorno  := .T.
    Local cMsgOld	:=	""
    Local cMsgAtu	:=	""
    Local cUserName	:=	""
    Local cDescSS	:=	""
    
    cUserName	:=	UsrRetName(RetCodUsr())

    cDescSS	:=	Posicione("TQB",1,xFilial("TQB") + M->TQB_SOLICI,"TQB_DESCSS")

    IF	AllTrim(M->TQB_DESCSS)	<>	AllTrim(cDescSS)
	    If Empty(M->TQB_ZDSCS1)
	    	cMsgOld	:=	AllTrim(M->TQB_DESCSS) + CRLF
	    	cMsgOld	+=	"============================================ " + CRLF
	       Else
	    	cMsgOld	:=	AllTrim(M->TQB_DESCSS) + CRLF
	    	cMsgOld	+=	"============================================ " + CRLF
	    	cMsgOld	+=	AllTrim(M->TQB_ZDSCS1) + CRLF
	    	cMsgOld	+=	"============================================ " + CRLF
	   	EndIf
		cMsgAtu	:=	"Em "
		cMsgAtu	+=	DtoC( dDataBase ) + ' - ' + Time() + " " + CRLF
		cMsgAtu	+=	"** "+Alltrim( cUserName )+" **" + " escreveu:" + CRLF
		cMsgAtu	+=	cMsgOld + CRLF
		M->TQB_ZDSCS1	:=	cMsgAtu
	ENDIF
    //lRetorno := MsgYesNo("Atenção", "Deseja realmente incluir/alterar esse registro?")
 
Return lRetorno


/*
User Function MNTA2802
RETURN
User Function MNTA2803
RETURN
User Function MNTA2804
RETURN
User Function MNTA2805
RETURN
User Function MNTA2806
RETURN
User Function MNTA2807
RETURN

User Function MNTA280A
RETURN
User Function MNTA280E
RETURN
User Function MNTA280G
RETURN
User Function MNTA280H
RETURN

*/
