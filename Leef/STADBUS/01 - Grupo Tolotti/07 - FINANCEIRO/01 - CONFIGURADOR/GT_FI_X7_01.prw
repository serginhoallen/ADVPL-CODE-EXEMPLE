#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³	GTFIX701	ºAutor	³Dario Jr		º Data ³	20/09/14	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	GRUPO TOLOTTI-FINANCEIRO-DICIONARIO DE GATILHOS-01			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	FUNÇÕES DIVERSAS PARA O DICIONÁRIO DE GATILHOS				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGAFIN											º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³	01 - MOVTO BANCARIO - CAMPO E5_HISTOR						º±±
±±º			³																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	GTFIX701(cRotina,xVar01)

DO CASE
	CASE	cRotina = "HIST. MOVTO. BANCARIO"
		Do Case
			Case	xVar01 = "E5_BANCO"
				//////////////////////////////////////////////////////////////////////////////////////
				////////////////	01 - MOVTO BANCARIO - CAMPO E5_HISTOR		//////////////////////
				//////////////////////////////////////////////////////////////////////////////////////
				//	FUNÇÃO QUE EFETUA UM GATILHO A PARTIR DO CAMPO E5_BANCO,						//
				//	PARA O CAMPO E5_HISTOR.															//
				//																					//
				//	01 - PREENCHE O HISTÓRICO COM O HISTÓRICO PADRÃO								//
				//		SE O CAMPO 'E5_ZCODHIS' (Cod Histor) ESTÁ PREENCHIDO,						//
				//		PROCURA A DESCRIÇÃO DO HISTÓRICO											//
				//		NO CAMPO 'CT8_DESC' (Desc Hist) DA TABELA 'CT8' (HISTÓRICO PADRÃO)			//
				//		ADICIONA O CONTEÚDO DESSE CAMPO À VARIÁVEL 'cHist' 							//
				//	02 - PREENCHE O HISTÓRICO COM O NUMERO DO CHEQUE								//
				//		SE O CAMPO 'E5_NUMCHEQ' (Num Cheque) ESTÁ PREENCHIDO,						//
				//		ADICIONA O CONTEÚDO DESSE CAMPO À VARIÁVEL 'cHist' 							//
				//	03 - PREENCHE O HISTÓRICO COM O NUMERO DO DOCUMENTO								//
				//		SE O CAMPO 'E5_DOCUMEN' (Documento) ESTÁ PREENCHIDO,						//
				//		ADICIONA O CONTEÚDO DESSE CAMPO À VARIÁVEL 'cHist' 							//
				//	04 - PREENCHE O HISTÓRICO COM O NOME REDUZIDO DO BANCO							//
				//		SE O CAMPO 'E5_BANCO' NÃO COMEÇA COM 'CX',									//
				//		PROCURA O NOME REDUZIDO DO BANCO				 							//
				//		NO CAMPO 'A6_NREDUZ' (Nome Red.Bco) DA TABELA 'SA6' (BANCOS)				//
				//		ADICIONA O CONTEÚDO DESSE CAMPO À VARIÁVEL 'cHist' 							//
				//	05 - PREENCHE O HISTÓRICO COM O BENEFICIÁRIO									//
				//		SE O CAMPO 'E5_BENEF' (Beneficiario) ESTÁ PREENCHIDO,						//
				//		ADICIONA O CONTEÚDO DESSE CAMPO À VARIÁVEL 'cHist' 							//
				//////////////////////////////////////////////////////////////////////////////////////
				Private	cHist	:=	""
				//	01 - PREENCHE O HISTÓRICO COM O HISTÓRICO PADRÃO
				If	!Empty(M->E5_ZCODHIS)
					dbSelectArea("CT8")
					dbSetOrder(1)
					dbSeek(xFilial("CT8")+M->E5_ZCODHIS)
					cHist	:=	ALLTRIM(CT8->CT8_DESC)
				EndIf
				//	02 - PREENCHE O HISTÓRICO COM O NUMERO DO CHEQUE
				If	!Empty(M->E5_NUMCHEQ)
					cHist	:=	cHist	+	" "	+	ALLTRIM(M->E5_NUMCHEQ)
				EndIf
				//	03 - PREENCHE O HISTÓRICO COM O NUMERO DO DOCUMENTO
				If	!Empty(M->E5_DOCUMEN)
					cHist	:=	cHist	+	" "	+	ALLTRIM(M->E5_DOCUMEN)
				EndIf
				//	04 - PREENCHE O HISTÓRICO COM O NOME REDUZIDO DO BANCO
				If	LEFT(M->E5_BANCO,2)	!=	"CX"
					DbSelectArea("SA6")
					DbSetOrder(1)
					DbSeek(xFilial("SA6") + M->E5_BANCO + M->E5_AGENCIA + M->E5_CONTA)
					cHist	:=	cHist	+	" "	+	ALLTRIM(SA6->A6_NREDUZ)
				EndIf
				//	05 - PREENCHE O HISTÓRICO COM O BENEFICIÁRIO
				If	!Empty(M->E5_BENEF)
					cHist	:=	cHist	+	" "	+	M->E5_BENEF
				EndIf
				Return(cHist)
				//////////////////////////////////////////////////////////////////////////////////////
		End Case
		//////////////////////////////////////////////////////////////////////////////////////
END CASE

RETURN()