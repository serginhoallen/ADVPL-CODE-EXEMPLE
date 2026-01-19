#include "tbiconn.ch"
#include "PROTHEUS.CH"
#include "FWMVCDEF.CH"

/*/{Protheus.doc} User Function WMSA030I
	(A rotina WMSA030 (Rotina Automática) se utiliza do conceito de MVC do Protheus, portanto não possui a mesma estrutura de MsExecAuto, conforme o modelo antigo utilizado no Protheus.
	 No entanto é possível, por meio do modelo de dados, utilizar a mesma para funcionar de forma muito semelhante como apresentado nos exemplos abaixo.)
	@type  Function
	@author Willian Wamser
	@since 11/09/2023
	@version 1.0.0
	@see (https://tdn.totvs.com/pages/releaseview.action?pageId=471949787
	https://tdn.totvs.com/pages/releaseview.action?pageId=28574107)
/*/
// ¹ Usado no fonte VED485.
//Inclusão
User Function WMSA030I(aDados)

	Local oModel, oModelCab, oModelDet
	Local cRetorno:=""
	
	SetFunName("WMSA030")

	oModel    := FwLoadModel("WMSA030")
	oModelCab := oModel:GetModel("MdFieldCDC3")
	oModelDet := oModel:GetModel("MdGridIDC3")

	oModel:SetOperation(MODEL_OPERATION_INSERT) // Seta operação de inclusão
	oModel:Activate() // Ativa o Modelo

	oModelCab:SetValue("DC3_LOCAL",  aDados[1])
	oModelCab:SetValue("DC3_CODPRO", aDados[2])
	oModelCab:SetValue("DC3_REABAS", aDados[3])
	oModelCab:SetValue("DC3_PRIEND", aDados[4])

	oModelDet:SetValue("DC3_ORDEM" , aDados[5])
	oModelDet:SetValue("DC3_QTDUNI", aDados[6])
	oModelDet:SetValue("DC3_TPESTR", aDados[7])
	oModelDet:SetValue("DC3_CODNOR", aDados[8])
	oModelDet:SetValue("DC3_DESPIC", aDados[9])
	oModelDet:SetValue("DC3_TIPSEP", aDados[10])
	oModelDet:SetValue("DC3_NUNITI", aDados[11])
	oModelDet:SetValue("DC3_EMBDES", aDados[12])
	oModelDet:SetValue("DC3_TIPEND", aDados[13])
	oModelDet:SetValue("DC3_UMMOV" , aDados[14])
	
	If(Len(aDados)>=15)		
		oModelDet:SetValue("DC3_PERREP", aDados[15])
	EndIf

	If(Len(aDados)>=16)
		oModelDet:SetValue("DC3_TIPREP", aDados[16])
	EndIf
	
	//Validação e Gravação do Modelo
	If oModel:VldData()
		oModel:CommitData()
	Else
		VarInfo("Erro",oModel:GetErrorMessage())
		cRetorno:="Estrutura: "+aDados[7]+" - "+aDados[9]+" | Norma: "+RDescNorma(aDados[8])+" | "+oModel:aErrorMessage[6]
	EndIf

Return cRetorno


// ****************************************************************************
// *************** ATENÇÃO: ESTA FUNÇÃO NÃO PODE SER WMSA030¹ *****************
// ****************************************************************************
// ¹ O nome User Function WMSA030 é reservado para o PE padrão do MVC
// ¹ Usado no fonte VED485.
//Alteração
User Function WMSA030U(aDados)
	Local oModel, oModelDet
	Local cRetorno:=""

	SetFunName("WMSA030")

	oModel    := FwLoadModel("WMSA030")
	oModelDet := oModel:GetModel("MdGridIDC3")

	// Posiciona no registro que se deseja alterar
	DC3->(DbSetOrder(1)) // DC3_FILIAL, DC3_CODPRO, DC3_LOCAL
	DC3->(DbSeek(xFilial("DC3")+PadR(aDados[2],TamSx3("DC3_CODPRO")[1])+aDados[1]))

	oModel:SetOperation(MODEL_OPERATION_UPDATE) // Seta operação de modificação
	oModel:Activate() // Ativa o Modelo

	// Altera o pulmão para separação do saldo restante
	/*
	If oModelDet:SeekLine( { {"DC3_TPESTR","000001"},{"DC3_CODNOR","000001"} } )
		oModelDet:SetValue("DC3_TIPSEP", "2") // Saldo Restante
	EndIf
	*/

	// Adiciona a doca na sequencia de abastecimento
	oModelDet:AddLine()

	oModelDet:SetValue("DC3_ORDEM" , aDados[5])
	oModelDet:SetValue("DC3_QTDUNI", aDados[6])
	oModelDet:SetValue("DC3_TPESTR", aDados[7])
	oModelDet:SetValue("DC3_CODNOR", aDados[8])
	oModelDet:SetValue("DC3_DESPIC", aDados[9])
	oModelDet:SetValue("DC3_TIPSEP", aDados[10])
	oModelDet:SetValue("DC3_NUNITI", aDados[11])
	oModelDet:SetValue("DC3_EMBDES", aDados[12])
	oModelDet:SetValue("DC3_TIPEND", aDados[13])
	oModelDet:SetValue("DC3_UMMOV" , aDados[14])
	
	If(Len(aDados)>=15)		
		oModelDet:SetValue("DC3_PERREP", aDados[15])
	EndIf

	If(Len(aDados)>=16)
		oModelDet:SetValue("DC3_TIPREP", aDados[16])
	EndIf
	
	

	//Validação e Gravação do Modelo
	If oModel:VldData()
		oModel:CommitData()
	Else
		VarInfo("Erro",oModel:GetErrorMessage())
		cRetorno:="Estrutura: "+aDados[7]+" - "+aDados[9]+" | Norma: "+RDescNorma(aDados[8])+" | "+oModel:aErrorMessage[6]
	EndIf

Return cRetorno

// ****************************************************************************
// *************** ATENÇÃO: ESTA FUNÇÃO NÃO PODE SER WMSA030¹ *****************
// ****************************************************************************
//Função não desenvolvida.
// ¹ O nome User Function WMSA030 é reservado para o PE padrão do MVC
//Deleção
/*
User Function WMSA030D()
	Local oModel

	Local _cEmpresa := "99" // Código da Empresa que deseja manipular
	Local _cFilial  := "01" // Código da Filial que deseja manipular]

	Local cArmazem := "01"
	Local cProduto := "789458965321"

	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial MODULO "WMS"

	SetFunName("WMSA030")

	oModel := FwLoadModel("WMSA030")

	// Posiciona no registro que se deseja excluir
	DC3->(DbSetOrder(1))
	DC3->(DbSeek(xFilial("DC3")+PadR(cProduto,TamSx3("DC3_CODPRO")[1])+cArmazem))

	oModel:SetOperation(MODEL_OPERATION_DELETE) // Seta operação de exclusão
	oModel:Activate() // Ativa o Modelo

	//Validação e Gravação do Modelo
	If oModel:VldData()
		oModel:CommitData()
	Else
		VarInfo("Erro",oModel:GetErrorMessage())
	EndIf

	RESET ENVIRONMENT
Return
*/

/*/{Protheus.doc} RDescNorma
	(Retorna a descrição da norma)
	@type  Static Function
	@author user
	@since 27/09/2023
	@version 1.0.0
	@param cNorma, String, Código da norma
	@return cRetorno, String, Descrição completa da norma
	
/*/
Static Function RDescNorma(cNorma)
	
	Local cRetorno:=""

	DbSelectArea("DC2")
	DbSetOrder(1)
	DbSeek(xFilial("DC2")+cNorma)
	cRetorno:=cValToChar(DC2->DC2_LASTRO)+" X "+cValToChar(DC2->DC2_CAMADA)
	
Return cRetorno
