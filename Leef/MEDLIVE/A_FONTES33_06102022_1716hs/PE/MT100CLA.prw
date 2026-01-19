#include 'protheus.ch'
#include 'topconn.ch'
/*/{Protheus.doc} MT100CLA
//Ponto de entrada ao chamar classificação de notas
@author Marcelo Alberto Lauschner
@since 22/10/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
User function MT100CLA()
	Local	aAreaOld	:= GetArea()
	
	Processa({ || sfVldDiverg()},"Conciliando lotes WMS...")
	
	RestArea(aAreaOld)
	
Return 


/*/{Protheus.doc} sfVldDiverg
//Função responsável pelo ajuste de Lotes
@author Marcelo Alberto Lauschner
@since 22/10/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Static Function sfVldDiverg()

	Local	cKeySD1
	Local	nQteConf	:= 0
	Local	nRecCont	:= 0
	Local	nRecAtu		:= 0
	Local   aAreaSD1	:= GetArea()
	Local 	cQry 		:= ""
	
	// Percorre os itens 
	DbSelectArea("SD1")
	DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	DbSeek(xFilial("SD1")+cNFiscal+cSerie+cA100For+cLoja)
	While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cNFiscal+cSerie+cA100For+cLoja
		nRecCont++
		DbSelectArea("SD1")
		SD1->(DbSkip())
	Enddo
	
	ProcRegua(nRecCont)
	
	cQry := "SELECT D1_FILIAL,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_COD,D1_ITEM"
	cQry += "  FROM " + RetSqlName("SD1") + " D1 "
	cQry += " WHERE D1.D_E_L_E_T_ = ' ' "
	cQry += "   AND D1_LOJA = '"+cLoja+"' "
	cQry += "   AND D1_FORNECE = '"+cA100For+"' "
	cQry += "   AND D1_SERIE ='"+cSerie+"' "
	cQry += "   AND D1_DOC = '"+cNFiscal+"' "
	cQry += "   AND D1_FILIAL ='"+xFilial("SD1") + "' "

	TcQuery cQry New Alias "QSD1"

	While !Eof() 
		
		nRecAtu++
		
		cKeySD1		:= QSD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
		DbSelectArea("SD1")
		DbSetOrder(1)
		If DbSeek(cKeySD1)
			IncProc("Validando Produto: " + SD1->D1_COD  + " " + cValToChar(nRecAtu) + "/" + cValToChar(nRecCont))
			U_AGWMSA06(cKeySD1,@nQteConf,.F.,.T.)		
		Endif 
		
		DbSelectArea("QSD1")
		QSD1->(DbSkip())
	Enddo
	QSD1->(DbCloseArea())

	updAgendamentoKeep()
Return


Static Function updAgendamentoKeep() 
	Local cQry := ""
    cQry := "UPDATE KEEP_MEDLIVE.dbo.agenda_recebimentos SET status_code = 'C', status = 'Classificada' WHERE deleted_at IS NULL AND recno_sf1 = " + cValToChar(SF1->(Recno()))
    TCSQLExec(cQry)
Return
