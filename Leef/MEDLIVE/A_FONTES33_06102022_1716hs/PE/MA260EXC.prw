#include 'totvs.ch'


/*/{Protheus.doc} MA260EXC
//Ponto de Entrada na Exclusão de Movimentos de Transferência Simples 
@author Marcelo Alberto Lauschner0
@since 10/02/2019
@version 1.0
@return Nil
@type User Function
/*/
User function MA260EXC()

	Local	lRet		:= .T.
	Local	aAreaOld	:= GetArea()
	Local	cInAdvice		:= ""
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS 
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")   //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 
	Local	cD3CF		:= ""
	Local	cRetStatus	:= ""
	
	If lIntSpark .And. cFilAnt $ cFilExeWms
		
		// Se o armazém e o tipo de Produto estiverem habilitados para integração
		If SD3->D3_LOCAL $ cArmIntSpk .And. SD3->D3_TIPO $ cTpPrdInt .And. Left(SD3->D3_CF,1) == 'R'
			
			cD3CF := If (Left(SD3->D3_CF,1)=='D','R','D')+Subs(SD3->D3_CF,2,2)
			
			//MsgAlert( SD3->D3_DOC+cD3CF+SD3->D3_LOCAL ,SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ)+ cD3CF )
		
			lRet	:= U_AGWMSA14(5/*nInOpc*/,;
			.T./*lExibeItens*/,;
			SD3->D3_COD,;//SD3->D3_DOC+cD3CF+SD3->D3_LOCAL/*cInNumOP*/,; // 31/10/2019 - Alterado para enviar só o código de produto como agrupador
			SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ)+cD3CF/*cKeySD3*/,;
			SD3->D3_COD/*cInCodPrd*/,;
			SD3->D3_QUANT/*nInQteRec*/,;
			SD3->D3_LOTECTL/*cD3LOTECTL*/,;
			/*dC7DATPRF*/,;
			/*dD3DTVALID*/,;
			@cInAdvice)
			
			If !lRet
				MsgAlert("Este produto '" + SD3->D3_COD + "' e quantidade já foi recebido e guardado no WMS-Spark. Será necessário retirar manualmente no WMS-Spark.",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Else	
				MsgInfo("Excluído o Aviso de recebimento no WMS-Spark",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Endif
		ElseIf !(SD3->D3_LOCAL $ cArmIntSpk) .And. SD3->D3_TIPO $ cTpPrdInt .And. Left(SD3->D3_CF,1) == 'R'
			// Verifica o Status da Ordem de Coleta 
			U_AGWMSA09((cFilAnt+SD3->D3_DOC+SD3->D3_NUMSEQ),@cRetStatus,.F.)
			
			If  Substr(cRetStatus,1,3) $ "000#300#800"
				// Efetua o Estorno da requisição no WMS 
				lRet 	:= U_AGWMSA09((cFilAnt+SD3->D3_DOC+SD3->D3_NUMSEQ),@cRetStatus,.F.,.T.)
				If lRet	
					MsgInfo("Excluído o Aviso de recebimento '" + (cFilAnt+SD3->D3_DOC+SD3->D3_NUMSEQ)+ "'no WMS-Spark",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				Endif
			ElseIf Substr(cRetStatus,1,3) > "300"
				lRet	:= .F.
				MsgAlert("Este produto '" + SD3->D3_COD + "' e quantidade já foi retirado do WMS-Spark. Será necessário enviar manualmente para o WMS-Spark.",ProcName(0)+"."+ Alltrim(Str(ProcLine(0)))) 
			Endif
			
		Endif		
	Endif
	
	RestArea(aAreaOld)
	
Return lRet