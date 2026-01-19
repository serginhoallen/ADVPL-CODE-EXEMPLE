#Include "Protheus.ch"
#Include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTLJV1     ºAutor  ³Dario Jr           º Data ³  04/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para Validações Personalizadas no Módulo SIGALOJA   º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºObs:      ³ Parâmetro 'cRotina', define o comportamento dessa função   º±±
±±º          ³           que deve ser específico para cada processo       º±±
±±º          ³           Incrementar o comando 'Do Case' com a validação  º±±
±±º          ³           desejada, e na chamada dessa user function,      º±±
±±º          ³           informar o cRotina referente ao Caso             º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


/*/{Protheus.doc} GTLJV1
Função para Validações Personalizadas no Módulo SIGALOJA 
@author Stadbus
@since 04/02/2012
@version 1.0
@param cRotina, character, define o comportamento dessa função que deve ser específico para cada processo ncrementar o comando 'Do Case' com a validação desejada, e na chamada dessa user function,informar o cRotina referente ao Caso 
@return lOk, retorna verdadeiro se a validação estiver correta
@table SZ5
/*/User Function GTLJV1(cRotina)

Local lOk := .T.


Do Case
	Case cRotina == "GTLJA1"	// Chamado pela rotina ML_SZ5
		/****************************************************************************************************************************************/
		/**/// Alterado em 12/04/2012 por Dario Jr - Inclusão de cálculo de Pis/Cofins e preenchimento dos campos referentes a estes impostos /**/
		/**/If INCLUI																														  /**/
		/**/	nVLALPIS	:=	M->Z5_ALIQPIS																								  /**/
		/**/	nVLALCOF	:=	M->Z5_ALIQCOF																								  /**/
		/**/Else																															  /**/
		/**/	Return(.T.)																													  /**/
		/**/EndIf																															  /**/
		/**/																																  /**/
		/**/Do Case																															  /**/
		/**/	Case cNumEmp $ "01010100"	// StadtBus Matriz 																					  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC+M->Z5_VT_ELET)*M->Z5_VLPSG) +	((M->Z5_PE+M->Z5_PETC+M->Z5_PE_ELET)*M->Z5_VLPSG/2)										  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010101"	// StadtBus São Luís																				  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC)*Z5_VLPSG/2)						  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010102"	// StadtBus Mato Grosso																				  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*Z5_VLPSG/2)	  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010103"	// StadtBus Bagé 																					  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR)*Z5_VLPSG/2)			  /**/
		/**/		nVLBSPIS	:=	nVLBSPIS + (M->Z5_VTURC*M->Z5_VLVTURC) + (M->Z5_PEURC*M->Z5_VLPEURC) + (M->Z5_VTURC*M->Z5_VLVTURC)		  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010104"	// StadtBus Campo Bom																				  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010105|01170100|"	// StadtBus Cachoeirinha																			  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010106"	// StadtBus Botucatu																				  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010107"	// StadtBus Rosário do Sul																				  /**/
		/**/		nVLBSPIS	:=	M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010108"	// StadtBus Esteio																				  /**/
		/**/		nVLBSPIS	:=	0//M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	0//nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010109"	// StadtBus Luiz Eduardo Magalhães																	  /**/
		/**/		nVLBSPIS	:=	0//M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	0//nVLBSPIS																								  /**/
		/**/	Case cNumEmp $ "01010110"	// StadtBus Teutônia																				  /**/
		/**/		nVLBSPIS	:=	0//M->Z5_VLRCAIX + ((M->Z5_VT+M->Z5_VTTC)*M->Z5_VLPSG) + ((Z5_PE+Z5_PETC+Z5_INTEGR+Z5_PETC2)*(Z5_VLPSG)/2)	  /**/
		/**/		nVLBSCOF	:=	0//nVLBSPIS																								  /**/
		/**/End Case																														  /**/
		/**/																																  /**/
		/**/nVLPIS		:=	(nVLBSPIS * nVLALPIS)/100																						  /**/
		/**/nVLCOF		:=	(nVLBSCOF * nVLALCOF)/100																						  /**/
		/**/																																  /**/
		/**/M->Z5_BASEPIS	:=	nVLBSPIS																									  /**/
		/**/M->Z5_BASECOF	:=	nVLBSCOF																									  /**/
		/**/M->Z5_VALPIS	:=	nVLPIS																								 		  /**/
		/**/M->Z5_VALCOF	:=	nVLCOF																								 		  /**/
		/****************************************************************************************************************************************/

		// Valida diferença de Caixa e diferença de Vales
		
		If M->Z5_DIFVLR <> 0 .Or. M->Z5_DIFVALE <> 0
			
			// Monta diálogo de alerta
			cAlert	:=	"ATENÇÃO! Foram encontradas as seguintes divergências:"
			cDica1	:=	"Clique em 'Cancelar' para Voltar e corrigir ou"
			cDica2	:=	"Clique em 'Confirmar' para gravar com divergência"
			DEFINE DIALOG oDlg TITLE "LANÇAMENTO COM DIFERENÇA" FROM 100,100 TO 300,800 PIXEL
			oFont1 := TFont():New('Verdana',,-18,,.T.)
			oFont2 := TFont():New('Verdana',,-12,,.T.)
			
			
			oSay:= TSay():New(010,030,{||cAlert										},oDlg,,oFont1,,,,.T.,CLR_GRAY	,CLR_WHITE,300,20)

			oSay:= TSay():New(030,010,{||"Vlr Caixa (R$):"							},oDlg,,oFont2,,,,.T.,CLR_BLACK	,CLR_WHITE,090,20)
			oSay:= TSay():New(030,080,{||TransForm(M->Z5_VLRCAIX,"@E 999,999.99")	},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,050,20)
			oSay:= TSay():New(030,120,{||"Vlr Inform(R$):"							},oDlg,,oFont2,,,,.T.,CLR_BLACK	,CLR_WHITE,100,20)
			oSay:= TSay():New(030,180,{||TransForm(M->Z5_VLRARR,"@E 999,999.99")	},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,050,20)
			oSay:= TSay():New(030,230,{||"Diferença (R$):"							},oDlg,,oFont2,,,,.T.,CLR_BLACK	,CLR_WHITE,100,20)
			
			If M->Z5_DIFVLR < 0
				oSay:= TSay():New(030,280,{||TransForm(M->Z5_DIFVLR,"@E 999,999.99")},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,050,20)
			Else
				oSay:= TSay():New(030,280,{||TransForm(M->Z5_DIFVLR,"@E 999,999.99")},oDlg,,oFont2,,,,.T.,CLR_BLUE	,CLR_WHITE,050,20)
			Endif
			
			nQtdVales := M->Z5_VT
			nQtdVales += M->Z5_PE
			nQtdVales += M->Z5_VTTC
			nQtdVales += M->Z5_PETC
			nQtdVales += M->Z5_PETC2
			nQtdVales += M->Z5_VTURC
			nQtdVales += M->Z5_PEURC
			nQtdVales += M->Z5_URCINT
			nQtdVales += M->Z5_URCMEIA
			nQtdVales += M->Z5_INTEGR
			nQtdVales += M->Z5_PE_100X
			nQtdVales += M->Z5_PE_ELET
			nQtdVales += M->Z5_VT_ELET
			oSay:= TSay():New(040,010,{||"Quant Vales (Calc.):"						},oDlg,,oFont2,,,,.T.,CLR_BLACK	,CLR_WHITE,090,20)
			oSay:= TSay():New(040,080,{||TransForm(nQtdVales,"999,999" )			},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,050,20)
			oSay:= TSay():New(040,120,{||"Quant Vales (Inf.):"		   				},oDlg,,oFont2,,,,.T.,CLR_BLACK	,CLR_WHITE,100,20)
			oSay:= TSay():New(040,180,{||TransForm(M->Z5_VTINFOR,"@E 999,999")		},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,050,20)
			oSay:= TSay():New(040,230,{||"Dif.  Vales:"								},oDlg,,oFont2,,,,.T.,CLR_BLACK	,CLR_WHITE,100,20)
			If M->Z5_DIFVALE < 0
				oSay:= TSay():New(040,280,{||TransForm(M->Z5_DIFVALE,"@E 999,999")	},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,050,20)
			Else
				oSay:= TSay():New(040,280,{||TransForm(M->Z5_DIFVALE,"@E 999,999")	},oDlg,,oFont2,,,,.T.,CLR_BLUE	,CLR_WHITE,050,20)
			Endif
			
			oSay:= TSay():New(060,010,{||cDica1										},oDlg,,oFont1,,,,.T.,CLR_GRAY	,CLR_WHITE,300,20)
			oSay:= TSay():New(070,010,{||cDica2										},oDlg,,oFont1,,,,.T.,CLR_GRAY	,CLR_WHITE,300,20)
			SButton():New(080,280,01,{||oDlg:End(),lOk := .T.},oDlg,.T.,,)
			SButton():New(080,310,02,{||oDlg:End(),lOk := .F.},oDlg,.T.,,)

			ACTIVATE DIALOG oDlg CENTERED 
		Endif
		If lOk
			//Alterado em 09/08/2012 por Dario Jr - Efetua Gravação do registro
			//U_GTLJG1("GTLJA1")
			//	NÃO VALIDA CAIXA COM VALOR NEGATIVO
			If M->Z5_VLRCAIX < 0
				Alert("Não é permitido  caixa com valor negativo")
				lOk := .F.
			EndIf
		EndIf
	Case cRotina == "GTLJA1V2"	// Chamado pela rotina ML_SZ5 _ Validação do campo "Z5_CARRO" e do Campo "Z5_LINHA"

		dbSelectArea("ST9")
		dbSetOrder(1)
		dbGoTop()
		If !dbSeek(xFilial("ST9") + M->Z5_CARRO)
			Alert("Carro não localizado no cadastro de Bens(MNT)")
			lOk := .F.
			Return(lOk)
		Endif
		
		Do Case
		Case cNumEmp $ "010105"	// Validação para Filial de Cachoeirinha
			If	(Alltrim(M->Z5_CARRO)	<	'001000'	.And.	Alltrim(M->Z5_LINHA)	>	'100')	.Or.;
				(Alltrim(M->Z5_CARRO)	>=	'001000'	.And.	Alltrim(M->Z5_LINHA)	<=	'100')
				Alert("Linha inválida para o veículo informado")
				lOk	:=	.F.
				Return(lOk)
			Endif
	End Case

EndCase


Return(lOk)