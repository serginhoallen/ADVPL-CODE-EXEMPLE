#Include 'Protheus.ch'

/*/{Protheus.doc} FB607FAT
(long_description)
@author everson.totvs
@since 02/06/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB607FAT( nView, aParams, aView )
	Local aDados := {}
	Local nI := 0
	Local aColunas := {}
	Local cDataHora := ""
	
	Private _oExcel := FWMsExcelEx():New()
	
	CURSORWAIT()
	
	aDados := aClone( U_FB504FAT( nView, aParams, 2 ) )
	
	If Empty( AllTrim( aView[1][1] ) )
		
		MsgStop( "Não há registros para serem apresentados", "Rotina Cancelada!" ) 
	
		CURSORARROW()
	
		Return
	
	Endif

	_oExcel:AddworkSheet( "Gerencial" /*cPlanilha*/ )
	_oExcel:AddTable( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Codigo" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Nome" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Total" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "%Margem" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "R$Margem" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "%Contribuicao" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "R$Contribuicao" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	
	For nI := 1 To Len( aView )
		
		_oExcel:AddRow( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, aView[nI] /*aRow*/, /*aCelStyle*/ )

	Next nI	
	
	If nView == 1
	
		cTabela := "Vendedor"	
		
	ElseIf nView == 2		
		
		cTabela := "Produto"

	ElseIf nView == 3		
		
		cTabela := "Cliente"
		
	ElseIf nView == 4		
		
		cTabela := "Fabricante"					
		
	Endif
	
	_oExcel:AddworkSheet( "Analitico" /*cPlanilha*/ )
	_oExcel:AddTable( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Nota Fiscal" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Série" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Item NF" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Vendedor" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Nome Vendedor" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Pedido" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Item PV" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Cliente" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Loja Cliente" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Nome" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Produto" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Produto Fab" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Descricao" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Grupo" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Descricao" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Fabricante" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Loja Fabricante" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Nome Fabricante" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )		
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Quantidade" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Preço" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Total" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "%Margem" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "%Contribuicao" /*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "TES" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )	
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "CFOP" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Empenho" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
	_oExcel:AddColumn( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, "Contrato" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )	


	For nI := 1 To Len( aDados )
	
		_oExcel:AddRow( "Analitico" /*cPlanilha*/, cTabela /*cTabela*/, aDados[nI] /*aRow*/, /*aCelStyle*/ )
	
	Next nI		
	
	cDataHora := DTOS( MsDate() ) + STRTRAN( Time(), ":", "_" )
	
	_oExcel:Activate()
	_oExcel:GetXMLFile( "c:\temp\" + cTabela + cDataHora + ".xml" )
	
	CURSORARROW()
	
	lExcel := ApOleClient( "MSExcel" )
	
	If lExcel
		
		_oExcelApp := MsExcel():New()
		_oExcelApp:WorkBooks:Open( "c:\temp\" + cTabela + cDataHora + ".xml" )
		_oExcelApp:SetVisible( .T. )	
		_oExcelApp := nil
	
	Else
	
		MsgInfo( "O Excel não foi encontrado! O arquivo gerado: " + "c:\temp\" + cTabela + cDataHora + ".xml" + " deverá ser acessado por outro terminal.", "Atenção!" )
	
	Endif
	
Return

