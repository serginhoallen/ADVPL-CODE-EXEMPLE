#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³	CNMNMO00	ºAutor	³Dario Jr		º Data ³	15/06/14	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	CONESUL-MANUTENÇÃO DE ATIVOS-MOVIMENTAÇÕES-00				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	FUNÇÕES DIVERSAS CHAMADAS POR PONTO DE ENTRADA				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGAMNT											º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³	PONTO DE ENTRADA:	MNTA1302								º±±
±±º			³																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	CNMNMO00(cRotina)

Do Case
	Case	cRotina	==	"MNTA1302"
	//////////////////////////////////////////////////////////////////////////////////////
	////////////	MNTA7003 - LEITURA DO ARQUIVO TXT DE ABASTECIMENTO	//////////////////
	//////////////////////////////////////////////////////////////////////////////////////
	//	PONTO DE ENTRADA EXECUTADO NA IMPORTAÇÃO DE ABASTECIMENTOS						//
	//POSSIBILITANDO A LEITURA E GRAVAÇÃO DE COLUNAS CRIADAS NO ARQUIVO 				//
	//																					//
	//	ESSE PONTO DE ENTRADA É CHAMADO AO FINAL DA GRAVAÇÃO DAS COLUNAS PRÉ-FIXADAS	//
	//																					//
	//	AQUI ELE É UTILIZADO PARA TRATAMENTO DOS CÓDIGOS DE TANQUE (EXCLUSIVO CONESUL)	//
	//////////////////////////////////////////////////////////////////////////////////////
		TR6->TR6_TANQUE	:=	StrZero(Val(Substr(Texlinha,Rat("	",Texlinha)+1,1)),2) 
End Case
ALERT("1")
RETURN()