#include 'protheus.ch'
#include 'parmtype.ch'


/*/{Protheus.doc} MT250EST
// Ponto de Entrada que valida se o Apontamento de Produção Simples ( MATA250 ) pode ser excluído 
@author Marcelo Alberto Lauschner
@since 10/02/2019
@version 1.0
@return Logical
@type User Function
/*/
User function MT250EST()

	Local	lRet		:= .T.
	Local	aAreaOld	:= GetArea()
	Local	cInAdvice		:= ""
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS 
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 

	If lIntSpark .And. cFilAnt $ cFilExeWms
		// Se o armazém e o tipo de Produto estiverem habilitados para integração
		If SD3->D3_LOCAL $ cArmIntSpk .And. SD3->D3_TIPO $ cTpPrdInt
		
			lRet	:= U_AGWMSA14(5/*nInOpc*/,;
			.T./*lExibeItens*/,;
			SD3->D3_COD,; // SD3->D3_OP/*cInNumOP*/,; 31/10/2019 - Alterado o envio para ser o código do produto 
			SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF)/*cKeySD3*/,;
			SD3->D3_COD/*cInCodPrd*/,;
			SD3->D3_QUANT/*nInQteRec*/,;
			SD3->D3_LOTECTL/*cD3LOTECTL*/,;
			/*dC7DATPRF*/,;
			/*dD3DTVALID*/,;
			@cInAdvice)
			
			If !lRet
				lRet	:= MsgYesNo("Este produto já foi recebido e guardado no WMS-Spark. Será necessário retirar manualmente no WMS-Spark. Deseja ESTORNAR a Ordem de Produção?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Else	
				MsgInfo("Excluído o Aviso de recebimento no WMS-Spark",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Endif
		Endif		
	Endif
	
	RestArea(aAreaOld)
	
Return lRet

