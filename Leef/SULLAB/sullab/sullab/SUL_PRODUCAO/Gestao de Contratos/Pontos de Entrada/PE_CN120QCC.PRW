#INCLUDE "Protheus.ch" 

// Atua em conjunto com o Ponto de entrada PE_CN120CMP
/*/{Protheus.doc} CN120QCC
//TODO Altera Query e Adiciciona campo de "Nome do Cliente" na tela inicial de escolha de contratos.  Atua em conjunto com o PE_CN120CMP. Referencia : http://tdn.totvs.com/pages/releaseview.action?pageId=6089678
@author marcio.borges
@since 22/11/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
User Function CN120QCC
	Local cQuery1 := PARAMIXB[1]
	Local cQuery2 := PARAMIXB[2]
	Local cQuery3 := PARAMIXB[3]
	Local cQuery4 := PARAMIXB[4]
	Local cQuery5 := PARAMIXB[5]
	Local cQRet   := ""
	

	
	
	
	
	//----------------------------------------------------------------------
	//Adiciona campos no select 
	cquery1 := strtran ( cquery1, "CN9_FILCTR  FROM", "CN9_FILCTR, A1_NOME AS NOMECLI  FROM")
	//Adiciona tabelas no from e amarração no where
	cQueryTmp:= ""
	cQueryTmp += ", " + RetSqlName("CNC")+ " CNC, " + RetSqlName("SA1")+ " SA1 WHERE "   
	cQueryTmp += " CNC_FILIAL = CN9_FILIAL AND CNC_NUMERO = CN9_NUMERO  AND CNC_REVISA = CN9_REVISA AND CNC_CLIENT = A1_COD AND CNC_LOJACL = A1_LOJA  AND CNC.D_E_L_E_T_ <> '*' AND SA1.D_E_L_E_T_ <> '*' AND " 
	cquery1 := strtran ( cquery1, " WHERE ", cQueryTmp)
	//Adiciona campo no Group by
		cQuery4 += ", A1_NOME "
	//----------------------------------------------------------------------
	cQRet := cQuery1
	cQRet += cQuery2+" "+cQuery4
	cQRet += " UNION "
	cQRet += cQuery1
	cQRet += cQuery3+" "+cQuery4+" "+cQuery5

Return cQRet