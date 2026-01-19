#Include "Topconn.ch"
#Include "Protheus.ch"
#Include "RwMake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³	GTMNWF00	ºAutor	³Dario Jr		º Data ³	16/01/16	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	GRUPO TOLOTTI-MANUTENCAO-WORKFLOW-00						º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	PROCESSOS DE WORKFLOW										º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³ PROTHEUS - SIGAMNT											º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³ 01 - FINALIZAÇÃO DE O.S.										º±±
±±º			³	 - CHAMADA PELO PONTO DE ENTRADA MNT41501					º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º01		³ 																º±±
±±ºSolicit.	³ GUSTAVO HIRSCH												º±±
±±ºData		³ 15/01/2016													º±±
±±ºResp.	³ VANDERLEI														º±±
±±º			³																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBS:		³ 																º±±
±±º			³																º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION GTMNWF00(cTipo)
	
Do	Case
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		//	01	WORKFLOW PARA ENVIO DE MENSAGEM DE E-MAIL COM INFORMAÇÕES DA INCLUSÃO DA O.S.
		//		Esse Workflow será chamado a partir de Ponto de Entrada na inclusão de O.S.
		//		Anexar ao e-mail a Ordem de Serviço preenchida com os dados lançados.
		//		Apresentar as informações no corpo da mensagem:
		//		- Dados do Veículo (Numero de Frota, Placa, Nome, Km Atual, Média consumo,
		//							Variação dia, Ano Fabricação, Modelo, Centro Custos, Operação)
		//							Custo hora) 
		//		- Dados do Serviço (Serviço,Sequencia,Descrição, Observações,
		//							Dados do Socorro (quando O.S. de Socorro),Executantes)
		//		- Custo da O.S.
		//		- Tempo médio entre ocorrências de O.S. do mesmo serviço
		//		- Tempo médio entre etapas realizadas
		//		Informar as divergências (quando houver) no corpo da mensagem:
		//		- O.S. Atrasada
		//		- Produto não aplicável ao veículo
		//		- Produto subtituído antes do previsto
		//		Os endereços de e-mail devem ser informados no parâmetro 'ZZ_WFMNT01',
		//		separados por ponto e vírgula.
		
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
	Case cTipo	=	"01"								//	01-INCLUSAO_OS
		Private cPara	:=	""
		Private aDestina:=	{}
		Private nSubTot	:=	0 							//	SUBTOTAL (SOMA TOTAL DOS ITENS)
		Private nValDesc:=	0							//	DESCONTOS(SOMA VALOR DOS DESCONTOS)
		Private nValImp	:=	0							//	IPI		 (SOMA VALOR DO IPI)
		Private nValImp	:=	0							//	ICMS	 (SOMA VALOR DO ICMS)
		Private nValImp	:=	0							//	IR		 (SOMA VALOR DO IR)
		Private nValImp	:=	0							//	ICMSRET  (SOMA VALOR DO ICMSST)
		Private nValImp	:=	0							//	ICMSCOMP (SOMA VALOR DO ICMSCOMPL)
		Private nValTot :=	0							//	TOTAL	 (VALOR TOTAL DO PEDIDO
		
		//	Gera relatório da Ordem de Serviço em PDF, salvando em disco para anexá-lo ao e-mail
		//U_GTCORE01("03")
		
		oProcess := TWFProcess():New("000001","FINALIZACAO DE OS")
		oProcess :NewTask( "MNT.FIN.OS","\WORKFLOW\MNT\MNT_FIN_OS.HTM" )
		oHtml    := oProcess:oHTML
		// Define os endereços de e-mail (parâmetro 'ZZ_WFMNT01')
		cEndMail	:=	SUPERGETMV('ZZ_WFMNT01')
		For	n = 1 To Len(cEndMail)
			cNomMail	:=	SubStr(cEndMail,n,AT(';',SubStr(cEndMail,n,Len(cEndMail) - n)))
			ceMail		:=	SubStr(cEndMail,AT(';',SubStr(cEndMail,n,Len(cEndMail) - n)),Len(cEndMail) - n)
			Aadd(aDestina,{cNomMail,ceMail})
			n	:=	(AT(';',SubStr(cEndMail,n,Len(cEndMail) - n)) + 1)
		Next
		// Gera e envia a mensagem para cada destinatário
		For nDes = 1 To Len(aDestina)
			// Define cTo 
			cPara	:=	aDestina[nDes,2]
			// Preenche dados do destinatário
			oHtml:ValByName("NOME",aDestina[nDes,1])
/*
			// Preenche os dados do cabeçalho
			oHtml:ValByName("C7_NUM"	, SC7->C7_NUM)					//	NÚMERO DO PEDIDO
			dbSelectArea("SA2")
			dbSetOrder(1)
			dbGoTop()
			If dbSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA)
					// Preenche os dados do fornecedor 
				oHtml:ValByName("A2_COD"	, SA2->A2_COD)				//	CODIGO DO FORNECEDOR
				oHtml:ValByName("A2_LOJA"	, SA2->A2_LOJA)				//	LOJA
				oHtml:ValByName("A2_CGC"	, SA2->A2_CGC)				//	CNPJ
				oHtml:ValByName("A2_NOME"	, SA2->A2_NOME)				//	RAZÃO SOCIAL
				oHtml:ValByName("A2_END"	, SA2->A2_END)				//	ENDEREÇO
				oHtml:ValByName("A2_MUN"	, SA2->A2_MUN)				//	CIDADE
				oHtml:ValByName("A2_EST"	, SA2->A2_EST)				//	ESTADO
				oHtml:ValByName("A2_TEL"	, SA2->A2_TEL)				//	FONE
				oHtml:ValByName("A2_CONTATO", SA2->A2_CONTATO)			//	CONTATO
				oHtml:ValByName("A2_EMAIL"	, SA2->A2_EMAIL)				//	E-MAIL
			EndIf
				// Preenche os dados dos itens do pedido 
			dbSelectArea("TRB1")
			dbGoTop()
			While !EOF("TRB1")
				nSubTot	+=	TRB1->C7_TOTAL 								//	SUBTOTAL (SOMA TOTAL DOS ITENS)
				nValDesc+=	TRB1->C7_VLDESC								//	DESCONTOS(SOMA VALOR DOS DESCONTOS)
				nValImp	+=	TRB1->C7_VALIPI								//	IPI		 (SOMA VALOR DO IPI)
				nValImp	+=	TRB1->C7_VALICM								//	ICMS	 (SOMA VALOR DO ICMS)
				nValImp	+=	TRB1->C7_VALIR								//	IR		 (SOMA VALOR DO IR)
				nValImp	+=	TRB1->C7_ICMSRET							//	ICMSRET  (SOMA VALOR DO ICMSST)
				nValImp	+=	TRB1->C7_ICMCOMP							//	ICMSCOMP (SOMA VALOR DO ICMSCOMPL)
				dbSelectArea("TRB1")
				dbSkip()
			EndDo
			nValTot :=	((nSubTot - nValDesc) + nValImp)			//	TOTAL	 (VALOR TOTAL DO PEDIDO
			oHtml:ValByName("SUBTOT"	, TransForm(nSubTot,"@E 999,999,999.99" ))	//	SUBTOTAL
			oHtml:ValByName("VLDESC"	, TransForm(nValDesc,"@E 999,999,999.99"))	//	DESCONTOS
			oHtml:ValByName("VLTIMP"	, TransForm(nValImp,"@E 999,999,999.99" ))	//	IMPOSTOS
			oHtml:ValByName("VLTOT"		, TransForm(nValTot,"@E 999,999,999.99" ))	//	TOTAL

*/

			// Envia e-mail 
			oProcess:cSubject := "ORDEM DE SERVIÇO INCLUÍDA: " + STJ->TJ_ORDEM   

			oProcess:cTo      := cPara
			oProcess:Start()
			WFSendMail()
		Next nDes

		If Select("TRB1") > 0
			dbSelectArea("TRB1")
			dbCloseArea("TRB1")
		EndIf
		// Finaliza o processo 
		oProcess:Finish()
//////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
	Case cTipo	=	"02"								//	02-ALTERAÇÃO_OS
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		//	02	WORKFLOW PARA ENVIO DE MENSAGEM DE E-MAIL COM INFORMAÇÕES DA ALTERAÇÃO DA O.S.
		//		Esse Workflow será chamado a partir de Ponto de Entrada na finalização de O.S.
		//		Anexar ao e-mail a Ordem de Serviço preenchida com os dados lançados no Retorno.
		//		Apresentar as informações no corpo da mensagem:
		//		- Dados do Veículo (Numero de Frota, Placa, Nome, Km Atual, Média consumo,
		//							Variação dia, Ano Fabricação, Modelo, Centro Custos, Operação)
		//		- Dados do Serviço (Serviço,Sequencia,Descrição (se Preventiva), Observações,
		//							Dados do Socorro (quando O.S. de Socorro),Executantes)
		//		- Custo da O.S.
		//		- Tempo médio entre ocorrências de O.S. do mesmo serviço
		//		- Tempo médio entre etapas realizadas
		//		Informar as divergências (quando houver) no corpo da mensagem:
		//		- O.S. Atrasada
		//		- Produto não aplicável ao veículo
		//		- Produto subtituído antes do previsto
		//		Os endereços de e-mail devem ser informados no parâmetro 'ZZ_WFMNT01',
		//		separados por ponto e vírgula.
		
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		Private cPara	:=	""
		Private aDestina:=	{}
		Private nSubTot	:=	0 							//	SUBTOTAL (SOMA TOTAL DOS ITENS)
		Private nValDesc:=	0							//	DESCONTOS(SOMA VALOR DOS DESCONTOS)
		Private nValImp	:=	0							//	IPI		 (SOMA VALOR DO IPI)
		Private nValImp	:=	0							//	ICMS	 (SOMA VALOR DO ICMS)
		Private nValImp	:=	0							//	IR		 (SOMA VALOR DO IR)
		Private nValImp	:=	0							//	ICMSRET  (SOMA VALOR DO ICMSST)
		Private nValImp	:=	0							//	ICMSCOMP (SOMA VALOR DO ICMSCOMPL)
		Private nValTot :=	0							//	TOTAL	 (VALOR TOTAL DO PEDIDO
		
		//	Gera relatório da Ordem de Serviço em PDF, salvando em disco para anexá-lo ao e-mail
		//U_GTCORE01("03")
		
		oProcess := TWFProcess():New("000001","FINALIZACAO DE OS")
		oProcess :NewTask( "MNT.FIN.OS","\WORKFLOW\MNT\MNT_FIN_OS.HTM" )
		oHtml    := oProcess:oHTML
		// Define os endereços de e-mail (parâmetro 'ZZ_WFMNT01')
			//*************************
			//Aadd(aDestina,{**NOME,**EMAIL})


		// Gera e emvia a mensagem para cada destinatário
		For nDes = 1 To Len(aDestina)
			// Define cTo 
			cPara	:=	aDestina[nDes,2]
			// Preenche dados do destinatário
			oHtml:ValByName("NOME",aDestina[nDes,1])
/*
			// Preenche os dados do cabeçalho
			oHtml:ValByName("C7_NUM"	, SC7->C7_NUM)					//	NÚMERO DO PEDIDO
			dbSelectArea("SA2")
			dbSetOrder(1)
			dbGoTop()
			If dbSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA)
					// Preenche os dados do fornecedor 
				oHtml:ValByName("A2_COD"	, SA2->A2_COD)				//	CODIGO DO FORNECEDOR
				oHtml:ValByName("A2_LOJA"	, SA2->A2_LOJA)				//	LOJA
				oHtml:ValByName("A2_CGC"	, SA2->A2_CGC)				//	CNPJ
				oHtml:ValByName("A2_NOME"	, SA2->A2_NOME)				//	RAZÃO SOCIAL
				oHtml:ValByName("A2_END"	, SA2->A2_END)				//	ENDEREÇO
				oHtml:ValByName("A2_MUN"	, SA2->A2_MUN)				//	CIDADE
				oHtml:ValByName("A2_EST"	, SA2->A2_EST)				//	ESTADO
				oHtml:ValByName("A2_TEL"	, SA2->A2_TEL)				//	FONE
				oHtml:ValByName("A2_CONTATO", SA2->A2_CONTATO)			//	CONTATO
				oHtml:ValByName("A2_EMAIL"	, SA2->A2_EMAIL)				//	E-MAIL
			EndIf
				// Preenche os dados dos itens do pedido 
			dbSelectArea("TRB1")
			dbGoTop()
			While !EOF("TRB1")
				nSubTot	+=	TRB1->C7_TOTAL 								//	SUBTOTAL (SOMA TOTAL DOS ITENS)
				nValDesc+=	TRB1->C7_VLDESC								//	DESCONTOS(SOMA VALOR DOS DESCONTOS)
				nValImp	+=	TRB1->C7_VALIPI								//	IPI		 (SOMA VALOR DO IPI)
				nValImp	+=	TRB1->C7_VALICM								//	ICMS	 (SOMA VALOR DO ICMS)
				nValImp	+=	TRB1->C7_VALIR								//	IR		 (SOMA VALOR DO IR)
				nValImp	+=	TRB1->C7_ICMSRET							//	ICMSRET  (SOMA VALOR DO ICMSST)
				nValImp	+=	TRB1->C7_ICMCOMP							//	ICMSCOMP (SOMA VALOR DO ICMSCOMPL)
				dbSelectArea("TRB1")
				dbSkip()
			EndDo
			nValTot :=	((nSubTot - nValDesc) + nValImp)			//	TOTAL	 (VALOR TOTAL DO PEDIDO
			oHtml:ValByName("SUBTOT"	, TransForm(nSubTot,"@E 999,999,999.99" ))	//	SUBTOTAL
			oHtml:ValByName("VLDESC"	, TransForm(nValDesc,"@E 999,999,999.99"))	//	DESCONTOS
			oHtml:ValByName("VLTIMP"	, TransForm(nValImp,"@E 999,999,999.99" ))	//	IMPOSTOS
			oHtml:ValByName("VLTOT"		, TransForm(nValTot,"@E 999,999,999.99" ))	//	TOTAL
			// Envia e-mail 
			oProcess:cSubject := "AVISO DE PEDIDO DE COMPRAS GERADO: " + SC7->C7_NUM   
*/
			oProcess:cTo      := cPara
			oProcess:Start()
			WFSendMail()
		Next nDes

		If Select("TRB1") > 0
			dbSelectArea("TRB1")
			dbCloseArea("TRB1")
		EndIf
		// Finaliza o processo 
		oProcess:Finish()
//////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
	Case cTipo	=	"03"								//	02-FINALIZAÇÃO_OS
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		//	02	WORKFLOW PARA ENVIO DE MENSAGEM DE E-MAIL COM INFORMAÇÕES DA FINALIZAÇÃO DA O.S.
		//		Esse Workflow será chamado a partir de Ponto de Entrada na finalização de O.S.
		//		Anexar ao e-mail a Ordem de Serviço preenchida com os dados lançados no Retorno.
		//		Apresentar as informações no corpo da mensagem:
		//		- Dados do Veículo (Numero de Frota, Placa, Nome, Km Atual, Média consumo,
		//							Variação dia, Ano Fabricação, Modelo, Centro Custos, Operação)
		//		- Dados do Serviço (Serviço,Sequencia,Descrição (se Preventiva), Observações,
		//							Dados do Socorro (quando O.S. de Socorro),Executantes)
		//		- Custo da O.S.
		//		- Tempo médio entre ocorrências de O.S. do mesmo serviço
		//		- Tempo médio entre etapas realizadas
		//		Informar as divergências (quando houver) no corpo da mensagem:
		//		- O.S. Atrasada
		//		- Produto não aplicável ao veículo
		//		- Produto subtituído antes do previsto
		//		Os endereços de e-mail devem ser informados no parâmetro 'ZZ_WFMNT01',
		//		separados por ponto e vírgula.
		
		/////////////////////////////////////////////////////////////////////////////////////////////
		/////////////////////////////////////////////////////////////////////////////////////////////
		Private cPara	:=	""
		Private aDestina:=	{}
		Private nSubTot	:=	0 							//	SUBTOTAL (SOMA TOTAL DOS ITENS)
		Private nValDesc:=	0							//	DESCONTOS(SOMA VALOR DOS DESCONTOS)
		Private nValImp	:=	0							//	IPI		 (SOMA VALOR DO IPI)
		Private nValImp	:=	0							//	ICMS	 (SOMA VALOR DO ICMS)
		Private nValImp	:=	0							//	IR		 (SOMA VALOR DO IR)
		Private nValImp	:=	0							//	ICMSRET  (SOMA VALOR DO ICMSST)
		Private nValImp	:=	0							//	ICMSCOMP (SOMA VALOR DO ICMSCOMPL)
		Private nValTot :=	0							//	TOTAL	 (VALOR TOTAL DO PEDIDO
		
		//	Gera relatório da Ordem de Serviço em PDF, salvando em disco para anexá-lo ao e-mail
		//U_GTCORE01("03")
		
		oProcess := TWFProcess():New("000001","FINALIZACAO DE OS")
		oProcess :NewTask( "MNT.FIN.OS","\WORKFLOW\MNT\MNT_FIN_OS.HTM" )
		oHtml    := oProcess:oHTML
		// Define os endereços de e-mail (parâmetro 'ZZ_WFMNT01')
			//*************************
			//Aadd(aDestina,{**NOME,**EMAIL})


		// Gera e emvia a mensagem para cada destinatário
		For nDes = 1 To Len(aDestina)
			// Define cTo 
			cPara	:=	aDestina[nDes,2]
			// Preenche dados do destinatário
			oHtml:ValByName("NOME",aDestina[nDes,1])
/*
			// Preenche os dados do cabeçalho
			oHtml:ValByName("C7_NUM"	, SC7->C7_NUM)					//	NÚMERO DO PEDIDO
			dbSelectArea("SA2")
			dbSetOrder(1)
			dbGoTop()
			If dbSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA)
					// Preenche os dados do fornecedor 
				oHtml:ValByName("A2_COD"	, SA2->A2_COD)				//	CODIGO DO FORNECEDOR
				oHtml:ValByName("A2_LOJA"	, SA2->A2_LOJA)				//	LOJA
				oHtml:ValByName("A2_CGC"	, SA2->A2_CGC)				//	CNPJ
				oHtml:ValByName("A2_NOME"	, SA2->A2_NOME)				//	RAZÃO SOCIAL
				oHtml:ValByName("A2_END"	, SA2->A2_END)				//	ENDEREÇO
				oHtml:ValByName("A2_MUN"	, SA2->A2_MUN)				//	CIDADE
				oHtml:ValByName("A2_EST"	, SA2->A2_EST)				//	ESTADO
				oHtml:ValByName("A2_TEL"	, SA2->A2_TEL)				//	FONE
				oHtml:ValByName("A2_CONTATO", SA2->A2_CONTATO)			//	CONTATO
				oHtml:ValByName("A2_EMAIL"	, SA2->A2_EMAIL)				//	E-MAIL
			EndIf
				// Preenche os dados dos itens do pedido 
			dbSelectArea("TRB1")
			dbGoTop()
			While !EOF("TRB1")
				nSubTot	+=	TRB1->C7_TOTAL 								//	SUBTOTAL (SOMA TOTAL DOS ITENS)
				nValDesc+=	TRB1->C7_VLDESC								//	DESCONTOS(SOMA VALOR DOS DESCONTOS)
				nValImp	+=	TRB1->C7_VALIPI								//	IPI		 (SOMA VALOR DO IPI)
				nValImp	+=	TRB1->C7_VALICM								//	ICMS	 (SOMA VALOR DO ICMS)
				nValImp	+=	TRB1->C7_VALIR								//	IR		 (SOMA VALOR DO IR)
				nValImp	+=	TRB1->C7_ICMSRET							//	ICMSRET  (SOMA VALOR DO ICMSST)
				nValImp	+=	TRB1->C7_ICMCOMP							//	ICMSCOMP (SOMA VALOR DO ICMSCOMPL)
				dbSelectArea("TRB1")
				dbSkip()
			EndDo
			nValTot :=	((nSubTot - nValDesc) + nValImp)			//	TOTAL	 (VALOR TOTAL DO PEDIDO
			oHtml:ValByName("SUBTOT"	, TransForm(nSubTot,"@E 999,999,999.99" ))	//	SUBTOTAL
			oHtml:ValByName("VLDESC"	, TransForm(nValDesc,"@E 999,999,999.99"))	//	DESCONTOS
			oHtml:ValByName("VLTIMP"	, TransForm(nValImp,"@E 999,999,999.99" ))	//	IMPOSTOS
			oHtml:ValByName("VLTOT"		, TransForm(nValTot,"@E 999,999,999.99" ))	//	TOTAL
			// Envia e-mail 
			oProcess:cSubject := "AVISO DE PEDIDO DE COMPRAS GERADO: " + SC7->C7_NUM   
*/
			oProcess:cTo      := cPara
			oProcess:Start()
			WFSendMail()
		Next nDes

		If Select("TRB1") > 0
			dbSelectArea("TRB1")
			dbCloseArea("TRB1")
		EndIf
		// Finaliza o processo 
		oProcess:Finish()
//////////////////////////////////////////////////////////////////////////////////////
End	Case

RETURN
//////////////////////////////////////////////////////////////////////////////////////
////////////////	GERA_QRY - DEFINE VARIÁVEL 'cQuery'	//////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
Static Function GERA_QRY(cQry)

Do	Case
	Case	cQry	==	"ITENS_DO_PEDIDO"
		cQuery	:=	"	SELECT		SUM(C7_TOTAL)	C7_TOTAL	,SUM(C7_VLDESC)	C7_VLDESC	,	"
		cQuery	+=	"				SUM(C7_VALIPI)	C7_VALIPI	,SUM(C7_VALICM)	C7_VALICM	,	"
		cQuery	+=	"				SUM(C7_VALIR)	C7_VALIR	,SUM(C7_ICMSRET)C7_ICMSRET	,	"
		cQuery	+=	"				SUM(C7_ICMCOMP)	C7_ICMCOMP									"
		cQuery	+=	"	FROM		"	+ RetSqlName("SC7") +	"								"
		cQuery	+=	"	WHERE		C7_FILIAL	>=	'" + cFilAnt + "'							"
		cQuery	+=	"	AND			C7_NUM		=	'" + SC7->C7_NUM + "'						"
		cQuery	+=	"	AND			C7_QUJE		<	C7_QUANT									"
		cQuery	+=	"	AND			"	+ RetSqlName('SC7') +	".D_E_L_E_T_	=	''			"
End	Case
Return(cQuery)




#include "rwmake.ch"


User Function NGIMPOS()
/*
If INCLUI
	Alert("Vai executar o WorkFlow 01")
	U_GTMNWF00("01")
ElseIf ALTERA
	Alert("Vai executar o WorkFlow 02")
	U_GTMNWF00("01")
EndIf
*/
MNTR675()

Return .T.


