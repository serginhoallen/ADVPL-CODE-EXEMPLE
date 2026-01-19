#include 'totvs.ch'

/*/{Protheus.doc} MA260EST
//Ponto de Entrada na Transferência de Armazéns - Validação de Estorno
@author Marcelo Alberto Lauschner
@since 17/03/2019
@version 1.0
@return lRet,Logical, Retorna se a transferência pode ser excluída ou não

@type function
/*/
User function MA260EST()

	Local	cNumSeq		:= ParamIxb[1]
	Local	lRet		:= .T.
	Local	aAreaOld	:= GetArea()
	Local	cInAdvice		:= ""
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS 
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")   //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 
	Local	cRetStatus	:= ""
	
	If lIntSpark .And. cFilAnt $ cFilExeWms
		// Se o armazém e o tipo de Produto estiverem habilitados para integração
		If SD3->D3_LOCAL $ cArmIntSpk .And. SD3->D3_TIPO $ cTpPrdInt
			
			
			//MsgAlert( SD3->D3_DOC+cD3CF+SD3->D3_LOCAL ,SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ)+ cD3CF )
			
			lRet	:= U_AGWMSA14(2/*nInOpc*/,;
			.T./*lExibeItens*/,;
			SD3->D3_COD,;//SD3->D3_DOC+SD3->D3_CF+SD3->D3_LOCAL/*cInNumOP*/,;// 31/10/2019 - Alterado para enviar só o código de produto como agrupador
			SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF)/*cKeySD3*/,;
			SD3->D3_COD/*cInCodPrd*/,;
			SD3->D3_QUANT/*nInQteRec*/,;
			SD3->D3_LOTECTL/*cD3LOTECTL*/,;
			/*dC7DATPRF*/,;
			/*dD3DTVALID*/,;
			@cInAdvice)
			
			If !lRet
				MsgAlert("Este produto '" + SD3->D3_COD + "'já foi recebido e guardado no WMS-Spark. Será necessário gerar um movimento de Transferência inversa!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Endif
		ElseIf !(SD3->D3_LOCAL $ cArmIntSpk) .And. SD3->D3_TIPO $ cTpPrdInt 
			// Verifica o Status da Ordem de Coleta 
			U_AGWMSA09((cFilAnt+SD3->D3_DOC+SD3->D3_NUMSEQ),@cRetStatus,.T.)
			
			If  Substr(cRetStatus,1,3) $ "000#300#800"
				
			ElseIf Substr(cRetStatus,1,3) > "300"
				lRet	:= .F.
				MsgAlert("Este produto '" + SD3->D3_COD + "' e quantidade já foi retirado do WMS-Spark. Será necessário enviar manualmente para o WMS-Spark.",ProcName(0)+"."+ Alltrim(Str(ProcLine(0)))) 
			Endif
		Endif		
	Endif
	
	RestArea(aAreaOld)

Return lRet 
