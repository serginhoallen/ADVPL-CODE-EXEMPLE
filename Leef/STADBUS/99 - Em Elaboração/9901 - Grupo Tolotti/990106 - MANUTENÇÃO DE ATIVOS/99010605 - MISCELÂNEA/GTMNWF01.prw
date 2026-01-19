#include "totvs.ch"
#include "protheus.ch"
#Include "TopConn.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTMNWF01     º Autor ³ DARIO JR	       º Data ³	  28/12/18º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Workflow Personalizado para envio de e-mail de relatórios	  º±± 
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*/{Protheus.doc} GTMNWF01
Workflow Personalizado para envio de e-mail de relatórios
@type function
@author DARIO JR
@since 28/12/2018
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
USER FUNCTION	GTMNWF01(cTipo)
Do Case
/*********************************************************************************************************************/
	/*	01	WORKFLOW PARA ENVIO DE MENSAGEM DE E-MAIL COM RELATÓRIO DE O.S. ABERTAS
			Esse Workflow será chamado a partir de Schedule.
			No Corpo da mensagem deve conter:
			* Cabeçalho com Data/Hora;
			* Totalizadores de O.S. Abertas:
				- Por Filial
				- 	Se a empresa é Conesul
				 		- Por Município
				 	senão
				 		- por Filial.
				 	E por Centro de Custos;

			Os endereços de e-mail devem ser informados no parâmetro 'GT_MNWF01',separados por ponto e vírgula.
	*/	
	/*********************************************************************************************************************/
	Case cTipo	=	"01"								//	01-RELATÓRIO DE O.S. ABERTAS
		Private cPara	:=	""
		Private cFilIni	:=	""
		Private aDestCop:=	{}
		Private aDestina:=	{}

/*****************************************************************************************************************************/
/*
	Tratamento de parâmetros necessários (para automação do relatório)
	PREMISSAS:
	1	O Processo automático deverá percorrer toda a SM0 (Filiais) e para cara Filial, definir os parâmetros
	1.1	Se a Filial Inicia-se com '01'
		1.1.1	Deve ser copiado o diretor da Stadtbus (adm@stadtbus.com.br)
		1.1.2	O Código da Filial define a alocação do custo
	1.2	Se a Filial Inicia-se com '02'
		1.2.1	Deve ser copiado o diretor da Conesul (gerencia@conesulrs.com.br)
		1.2.2	Os quatro dígitos iniciais do Centro de Custos da O.S. definem o município de alocação do custo
	2	Deverão ser considerados todos os Bens Ativos na Filial
*/
/*****************************************************************************************************************************/
		Aadd(aDestCop,{'Ti','ti@stadtbus.com.br'})
		dbSelectArea("SM0")
		dbGoTop()
		While !EOF("SM0")
			//	Adiciona aos destinatários, o e-mail da direção da empresa
			Do Case
				Case 	SM0->M0_CODIGO	=	'01'	//	Stadtbus
					Aadd(aDestCop,{'Adm','adm@stadtbus.com.br'})
				Case 	SM0->M0_CODIGO	=	'02'	//	Conesul
					Aadd(aDestCop,{'Gerencia','gerencia@conesulrs.com.br'})			
			EndCase
		
		
			
			dbSelectArea("SM0")
			dbSkip()
		EndDo
			
		//	Cria o Processo de Workflow
		oProcess := TWFProcess():New("000001","RELATÓRIO DE O.S. ABERTAS")
		oProcess :NewTask( "GTMNWF01_01","\WORKFLOW\MNT\GTMNWF01_01.HTM" )
		oHtml    := oProcess:oHTML



		// Define os endereços de e-mail (parâmetro 'GT_MNWF01')
		cEndMail	:=	SUPERGETMV('GT_MNWF01')
		For	n = 1 To Len(cEndMail)
			cNomMail	:=	SubStr(cEndMail,n,AT(';',SubStr(cEndMail,n,Len(cEndMail) - n)))
			ceMail		:=	SubStr(cEndMail,AT(';',SubStr(cEndMail,n,Len(cEndMail) - n)),Len(cEndMail) - n)
			Aadd(aDestina,{cNomMail,ceMail})
			n	:=	(AT(';',SubStr(cEndMail,n,Len(cEndMail) - n)) + 1)
		Next
		//  envia a mensagem para cada destinatário
		For nDes = 1 To Len(aDestina)
			// Define cTo 
			cPara	:=	aDestina[nDes,2]
			// Preenche dados do destinatário
			oHtml:ValByName("NOME",aDestina[nDes,1])

			//	Define os parâmetros para seleção de dados
			If	Substring( aDestina[ nDes,2 ],AT('@',aDestina[ nDes,2 ]),07)	=	'conesul'
				MV_PAR01	:=	''	//	DA FILIAL
				MV_PAR02	:=	''	//	ATÉ A FILIAL
			Else
				MV_PAR01	:=	''	//	DA FILIAL
				MV_PAR02	:=	''	//	ATÉ A FILIAL
			EndIf
			MV_PAR03	:=	''	//	DO CENTRO DE CUSTOS
			MV_PAR04	:=	''	//	ATÉ O CENTRO DE CUSTOS
			MV_PAR05	:=	''	//	DO BEM
			MV_PAR06	:=	''	//	ATÉ O BEM
		
		//	Define os dados para o corpo do e-mail
		cQry		:=	GTMNRE041(1)
 		aMaisAnt	:=	{}
		aMaisAnt	:=	U_Qry2Array(cQry1)
		
		// Gera a mensagem
			// Preenche os dados do cabeçalho
			oHtml:ValByName("A2_COD"	, SA2->A2_COD)				//	CODIGO DO FORNECEDOR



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
			oProcess:cSubject := "RELATÓRIO DE O.S. ABERTAS"  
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
	/*********************************************************************************************************************/
End Case
RETURN
/*********************************************************************************************************************/

