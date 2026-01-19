#include 'protheus.ch'
#include 'parmtype.ch'
#include 'topconn.ch'


/*/{Protheus.doc} AGWMSM02
// Função para atualização via StartJob dos status dos Pedidos
@author Marcelo Alberto Lauschner
@since 21/02/2019
@version 1.0
@return Nil
@param lSetEnv, logical, Verifica se deve setar a abertura do Ambiente
@param cInEmpAnt, characters, Código da Empresa
@param cInFilAnt, characters, Código da Filial
@param cInFunName, characters, Nome da Função que se atribuída no FunName()
@type function
/*/
User Function AGWMSM02(lSetEnv,cInEmpAnt,cInFilAnt,cInFunName)

	Default		lSetEnv		:= .F. 

	If lSetEnv

		RpcSetEnv(cInEmpAnt,cInFilAnt)

		Sleep(10*1000) // Abertura de tabelas

		SetFunName(cInFunName)
		stCriaArq()

	Endif
Return 		

Static Function stCriaArq()

	Local 	cQry 		:= ""
	Local 	nReg 		:= 0
	Local 	nStatus 	:= 0
	Local 	cSigTp		:= ""
	Local 	cStsWms		:= ""
	Local 	aRetWms		:= {"",0}
	Local 	cLogEnv		:= ""
	Local 	cLogRet		:= ""
	Local 	cRetStatus	:= ""
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados

	Private	cLoteWMS	:= ""

	cQry := "" //Substr(cRetStatus,1,3) + "-" + DTOS(Date()) + "-"+ Time()
	cQry += "SELECT C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,5,16) DTLEITURA"
	cQry += "  FROM " + RetSqlName("SC9") + " SC9, " + RetSqlName("SB1") + " SB1 "
	cQry += " WHERE SB1.D_E_L_E_T_ = ' ' "
	cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
	cQry += "   AND B1_COD = C9_PRODUTO "
	cQry += "   AND B1_FILIAL = '"+xFilial("SB1") + "' "
	cQry += "   AND SC9.D_E_L_E_T_ = ' ' "
	cQry += "   AND C9_BLCRED = '  ' "
	cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")
	cQry += "   AND SUBSTRING(C9_BLINF,1,3) NOT IN('600','700')"
	cQry += "   AND C9_NFISCAL = '      ' "
	cQry += "   AND C9_SERIENF = '   ' "
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
	cQry += " GROUP BY C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,5,16) "
	cQry += " ORDER BY C9_PEDIDO "

	TCQUERY cQry NEW ALIAS "QRP"

	Count to nReg

	dbselectarea("QRP")
	dbGotop()
	ProcRegua(nReg)
	While !Eof()

		IncProc("Processando Pedido Nº-> "+QRP->C9_PEDIDO)


		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+QRP->C9_PEDIDO)

		If SC5->C5_TIPO $ "D#B"
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+QRP->C9_CLIENTE+QRP->C9_LOJA)
		Else
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+QRP->C9_CLIENTE+QRP->C9_LOJA)
		Endif

		Dbselectarea("SA4")
		Dbsetorder(1)
		Dbseek(xFilial("SA4")+SC5->C5_TRANSP)

		nStatus	:= 1	// Vermelho


		// Se todos os itens já foram exportados
		cStsWms		:= ""					// 000-20190220-08:11:00
		If !Empty(QRP->C9_ORDSEP) .And. ( Substr(QRP->DTLEITURA,1,13)  < DTOS(Date())+"-"+Substr(Time(),1,4)) 		
			U_AGWMSA09((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),@cStsWms)			
		Endif
		// Se o pedido já foi separado, faz o ajuste de Volumes e Peso 
		If Substr(cStsWms,1,3) $ "600#700"
			// Efetua o ajuste do 
			U_AGWMSA12((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),QRP->C9_PEDIDO)
		Endif	
		dbSelectArea("QRP")
		dbSkip()
	Enddo

	QRP->(DbCloseArea())

Return