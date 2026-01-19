#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ				บAutor	ณDario Jr		บ Data ณ	02/07/17	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	GRUPO TOLOTTI-FINANCEIRO-PONTOS DE ENTRADA-01				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGAFIN - MANUTENวรO DE BORDERิ					บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ	BORDERิ DE PAGAMENTOS("F240MARK") - P.E. F240MARK			บฑฑ
ฑฑบ         ณ                                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	F240MARK()
//////////////////////////////////////////////////////////////////////////////////////
////////////////	F240MARK - ALTERA POSIวีES DE CAMPOS		//////////////////////
//////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA EXECUTADO NA MONTAGEM DA TELA DE BORDERิ DE PAGAMENTOS			//
//	POSSIBILITANDO ALTERAR A POSIวรO DOS CAMPOS.									//
//																					//
//	ESSE PONTO DE ENTRADA NรO POSSUI RETORNO										//
//																					//
//	AQUI ELE ษ UTILIZADO PARA ALTERAR A POSIวรO DOS CAMPOS CONFORME SOLICITADO		//
//																					//
//																					//
//	APLICA-SE A TODAS AS EMPRESAS/FILIAIS DO GRUPO									//
//////////////////////////////////////////////////////////////////////////////////////
Local aArea	:=	GetArea()
Local aRet	:=	PARAMIXB
Local aXRet	:=	{}
Local aYRet	:=	{}

/*
1-Filial
2-Razใo Social Fornecedor	[13]
3-Valor Tํtulo				[17]				
4-Acr้scimo					[32]
5-Decr้scimo				[42]
6-Valor Total				[31]
7-N๚mero da NF				
*/

aAdd(aXRet,aRet[1])
aAdd(aXRet,aRet[2])


For	nPosCpo = 3	To	Len(aRet)
	Do Case
		Case	aRet[nPosCpo][1] = "E2_NOMFOR "
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_VALOR  "
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_ACRESC "
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_DECRESC"
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_SALDO  "
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_PREFIXO"
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_NUM    "
				aAdd(aXRet,aRet[nPosCpo])
		Case	aRet[nPosCpo][1] = "E2_PARCELA"
				aAdd(aXRet,aRet[nPosCpo])
		Otherwise
				aAdd(aYRet,aRet[nPosCpo])
	EndCase
Next nPosCpo

For	nX = 1	To	Len(aYRet)
	aAdd(aXRet,aYRet[nX])
Next

RestArea(aArea)

Return(aXRet)
