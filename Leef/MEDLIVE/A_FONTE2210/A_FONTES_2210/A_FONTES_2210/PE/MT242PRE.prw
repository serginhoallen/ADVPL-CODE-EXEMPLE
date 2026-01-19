#include 'protheus.ch'
#include 'parmtype.ch'


/*/{Protheus.doc} MT242PRE
//Ponto de entrada para validar o Estorno da Desmontagem de Material 
@author Marcelo Alberto Lauschner
@since 13/04/2019
@version 1.0
@return lRet, Logical , Verifica se a desmontagem foi integrada com o WMS e impede que possa ser estornada. 
@type User Function
/*/
User function MT242PRE()
	
	Local		aAreaOld	:= GetArea()
	Local		lRet		:= .T. 
	Local		iZ 
	Local		cQry 		:= ""
	Local		cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD3_")+cEmpAnt
	
	// cSeqEst - Variável Private do fonte MATA242 
	// cProduto - Variável Private do fonte MATA242 
	// cLocOrig - Variável Private do fonte MATA242 
	
	cQry := "SELECT ADVICENUMB " 
	cQry += "  FROM " + cD1Tbl
	cQry += " WHERE D_E_L_E_T_ = ' ' "
	cQry += "   AND D3_NUMSEQ = '" + cSeqEst + "' "
	cQry += "   AND D3_FILIAL = '" + xFilial("SD3") + "' "
	cQry += "   AND D3_COD = '" + cProduto + "' "
	cQry += "   AND D3_LOCAL = '" + cLocOrig + "' "
	
	DBUseArea( .T., "TOPCONN", TcGenQry(,,cQry),"QSD3", .F./*lShared */, .T./*lReadOnly */ )
	
	If !Eof()
		lRet	:= .F. 
		MsgAlert("Não é possível estornar a Desmontagem de Produto pois já foi integrado com o WMS sob Aviso número " + QSD3->ADVICENUMB,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
	Endif
	QSD3->(DbCloseArea())
	
	
	RestArea(aAreaOld)
	
Return lRet	