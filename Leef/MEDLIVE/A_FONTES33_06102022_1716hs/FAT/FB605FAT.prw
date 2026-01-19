// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : SIGAFAT
// Fonte    : FB605FAT
// Função   : FB605FAT
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 07/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Relatorio para relação de Movimento de Pedidos de Venda
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "TopConn.ch"
#Include "Protheus.ch"
/*/{Protheus.doc} FB605FAT
Relatorio de posição de pedido de venda. O relatorio de produtividade de cada vendedor.
@author Everson da Costa Almeida
@since 07/08/2015
@version 1.0
@return nulo, nulo

@obs 
	21/06/2016 - Realizei alterações para aumentar a perfomance, principalmente nos filtros dos joins.
	21/06/2016 - Modifiquei a seção que retornar o valor de "Faturando", inserindo um filtro pelo campo C5_BLQ = ""

/*/
User Function FB605FAT()
	Local cPerg := PADR( "FB605FAT", Len( SX1->X1_GRUPO ), "" )
	Local oReport := nil
	
	ValidPerg( cPerg )
	
	Pergunte( cPerg, .F. )
	
	oReport := ReportDef( cPerg )
	
	oReport:PrintDialog()
	
	If SELECT( "TRB" ) > 0
		
		TRB->( dbCloseArea() )
		
	Endif

Return

/*/{Protheus.doc} ReportDef
Definição das características do report
@author Everson da Costa Almeida
@since 07/08/2015
@version 1.0
@param cPerg, character, Codigo do grupo de perguntas
@return oReport, objeto de impressão

/*/
Static Function ReportDef( cPerg )
	Local oSection1 := NIL
	Local oSection2 := NIL
	Local oSection3 := NIL
	
	oReport := TReport():New( "FB605FAT", "Relatório de Movimento de Pedidos", cPerg, {|oReport| PrintReport( oReport ) }, "Este relatorio ira imprimir efetuar a impressão conforme os parametros solicitados." )
	
	oReport:nFontBody := 7
	oReport:HideParamPage()
	
	oReport:SetTotalInLine( .F. )
	
	oSection1 := TRSection():New( oReport, "Pedidos de Venda" )
	oSection1:SetTotalInLine( .F. )

	oSection1:SetHeaderPage()
	oSection1:lAutoSize := .T.
	
	TRCell():New( oSection1, "C5_NUM", "SC5", "Pedido", , 10 )
	TRCell():New( oSection1, "C5_EMISSAO", "SC5", "Emissão", ,15 )
	TRCell():New( oSection1, "C5_FECENT", "SC5", "Entrega", ,15 )
	TRCell():New( oSection1, "A1_NOME", "SA1", "Cliente", , 30, .F., , , .T. )
	TRCell():New( oSection1, "A1_TEL", "SA1", "Telefone", ,20 )
	TRCell():New( oSection1, "A3_NOME", "SA3", "Vendedor", , 30, .F., , , .T. )
	TRCell():New( oSection1, "C5_MDCONTR", "SC5", "Contrato", ,20 )
	TRCell():New( oSection1, "C6_VALOR", "SC6", "Faturando", X3PICTURE( "C6_VALOR" ), 22 )
	TRCell():New( oSection1, "C6_VALOR2", "SC6", "Não Faturado", X3PICTURE( "C6_VALOR" ), 22 )
	TRCell():New( oSection1, "C6_VALOR3", "SC6", "Já Faturado", X3PICTURE( "C6_VALOR" ), 22 )
	TRCell():New( oSection1, "C6_VALOR4", "SC6", "Valor Total", X3PICTURE( "C6_VALOR" ), 22 )
	TRCell():New( oSection1, "C6_VALOR5", "SC6", "Valor s/ Est.", X3PICTURE( "C6_VALOR" ), 22 ) 
	
Return oReport

/*/{Protheus.doc} PrintReport
Executa a impressão
@author Everson da Costa Almeida
@since 07/08/2015
@version 1.0
@param oReport, objeto, objeto de impressão
@return nulo, nulo

/*/
Static Function PrintReport( oReport )
	Local cQuery := ""
	Local oSection1 := oReport:Section(1)
	Local aResultado := {}
	
	TRFunction():New(oSection1:Cell( "C6_VALOR" ), , "SUM", , , "@E 999,999,999.99" /*Picture*/, /*uFormula*/, .F., .T. )
	TRFunction():New(oSection1:Cell( "C6_VALOR2" ), , "SUM", , , "@E 999,999,999.99" /*Picture*/, /*uFormula*/, .F., .T. )
	TRFunction():New(oSection1:Cell( "C6_VALOR3" ), , "SUM", , , "@E 999,999,999.99" /*Picture*/, /*uFormula*/, .F., .T. )
	TRFunction():New(oSection1:Cell( "C6_VALOR4" ), , "SUM", , , "@E 999,999,999.99" /*Picture*/, /*uFormula*/, .F., .T. )
	TRFunction():New(oSection1:Cell( "C6_VALOR5" ), , "SUM", , , "@E 999,999,999.99" /*Picture*/, /*uFormula*/, .F., .T. )
 
	cQuery := "  SELECT " + CRLF 
	cQuery += "  	DISTINCT( SC5.C5_NUM ), " + CRLF		
	cQuery += "  	SC5.C5_EMISSAO, " + CRLF 
	cQuery += "  		(	SELECT " + CRLF 
	cQuery += "  				MAX( SC6.C6_ENTREG ) " + CRLF 
	cQuery += "  			FROM " + CRLF  
	cQuery += "  				" + RetSQLName( "SC6" ) + " SC6 " + CRLF 
	cQuery += "  			WHERE " + CRLF
	cQuery += "  		 		SC6.D_E_L_E_T_ = '' " + CRLF 
	cQuery += "  		 		AND SC6.C6_BLQ <> 'R' " + CRLF 
	cQuery += "  		 		AND SC6.C6_NUM = SC5.C5_NUM " + CRLF 
	If !Empty( DTOS( MV_PAR09 ) ) .AND. !Empty( DTOS( MV_PAR10 ) )
	
		cQuery += " 			AND SC6.C6_ENTREG >= '" + DTOS( MV_PAR09 ) + "' AND SC6.C6_ENTREG <= '" + DTOS( MV_PAR10 ) + "' " + CRLF
	
	Endif 
	cQuery += "  				AND SC6.C6_FILIAL ='" + xFilial( "SC6" ) + "' " + CRLF
	cQuery += " 	 	) " + CRLF 
	cQuery += " 	AS C5_FECENT, " + CRLF 
	cQuery += "  	SA1.A1_NOME, " + CRLF 
	cQuery += "  	SA1.A1_TEL, " + CRLF 
	cQuery += "  	COALESCE( SA3.A3_NOME, '' ) AS A3_NOME, " + CRLF 
	cQuery += "  	SC5.C5_MDCONTR, " + CRLF 
	cQuery += "  		( " + CRLF	
	cQuery += " 			SELECT " + CRLF  
	cQuery += "  				COALESCE( SUM( SC6.C6_VALOR ), 0 ) " + CRLF 
	cQuery += "  			FROM " + CRLF  
	cQuery += "  				" + RetSQLName( "SC6" ) + " SC6 " + CRLF 
	cQuery += "  				INNER JOIN " + RetSQLName( "SC9" ) + " SC9 " + CRLF 
	cQuery += "  					ON SC9.C9_FILIAL ='" + xFilial( "SC9" ) + "' " + CRLF 
	cQuery += "  					AND SC6.C6_NUM = SC9.C9_PEDIDO " + CRLF 
	cQuery += "  				INNER JOIN " + RetSQLName( "SC5" ) + " SC52 " + CRLF 
	cQuery += "  					ON SC52.C5_FILIAL ='" + xFilial( "SC5" ) + "' " + CRLF 
	cQuery += "  					AND SC6.C6_NUM = SC52.C5_NUM " + CRLF 
	cQuery += "  			WHERE " + CRLF 
	cQuery += " 				SC6.C6_FILIAL ='" + xFilial( "SC6" ) + "' " + CRLF
	cQuery += " 				AND SC52.C5_BLQ = '' " + CRLF 
	cQuery += "  				AND SC6.D_E_L_E_T_ = '' " + CRLF
	cQuery += "  				AND SC9.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 				AND SC6.C6_NUM = SC5.C5_NUM " + CRLF 
	cQuery += "  				AND SC6.C6_BLQ <> 'R' " + CRLF
	cQuery += "  				AND SC9.C9_QTDLIB > 0 " + CRLF
	cQuery += "  				AND SC9.C9_NFISCAL = '' " + CRLF
	cQuery += "  				AND SC9.C9_BLEST = '' " + CRLF 
	cQuery += "  				AND SC9.C9_BLCRED = '' " + CRLF 
	cQuery += "  				AND ( SC9.C9_BLWMS = '' OR SC9.C9_BLWMS = '01' OR SC9.C9_BLWMS = '05'  ) " + CRLF 
	cQuery += "  				AND SC9.C9_SEQUEN = '01' " + CRLF 
	cQuery += "  				AND SC9.C9_ITEM = SC6.C6_ITEM " + CRLF 
	cQuery += "  		) " + CRLF 
	cQuery += " 	AS C6_VALOR, --FATURANDO " + CRLF
	cQuery += "  		( " + CRLF 
	cQuery += " 			( " + CRLF 
	cQuery += "  				SELECT   " + CRLF
	cQuery += "  					COALESCE( SUM( SC6.C6_VALOR ), 0 ) " + CRLF 
	cQuery += "  				FROM " + CRLF  
	cQuery += "  					" + RetSQLName( "SC6" ) + " SC6 " + CRLF 
	cQuery += "  						INNER JOIN " + RetSQLName( "SC9" ) + " SC9 " + CRLF 
	cQuery += " 							ON SC9.C9_FILIAL ='" + xFilial( "SC9" ) + "' " + CRLF
	cQuery += "  							AND SC6.C6_NUM = SC9.C9_PEDIDO " + CRLF  							
	cQuery += "  							AND SC9.C9_ITEM = SC6.C6_ITEM " + CRLF
	cQuery += " 							AND SC9.C9_SEQUEN = '01' " + CRLF 							
	cQuery += "  						INNER JOIN " + RetSQLName( "SC5" ) + " SC52 " + CRLF 
	cQuery += "  							ON SC52.C5_FILIAL ='" + xFilial( "SC5" ) + "' " + CRLF 
	cQuery += "  							AND SC6.C6_NUM = SC52.C5_NUM " + CRLF 
	cQuery += "  				WHERE " + CRLF 
	cQuery += " 					SC6.C6_FILIAL ='" + xFilial( "SC6" ) + "' " + CRLF 
	cQuery += "  					AND SC6.C6_NUM = SC5.C5_NUM " + CRLF 
	cQuery += "  					AND SC6.C6_BLQ <> 'R' " + CRLF 					
	cQuery += "  					AND SC6.D_E_L_E_T_ = '' " + CRLF 
	cQuery += "  					AND SC52.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 					AND SC9.D_E_L_E_T_ = ''  
	cQuery += "  					AND SC9.C9_QTDLIB > 0  " + CRLF
	cQuery += "  					AND SC9.C9_NFISCAL = '' " + CRLF 
	cQuery += "  					AND ( SC9.C9_BLEST <> '' OR SC9.C9_BLCRED <> '' OR SC52.C5_BLQ = '1' ) " + CRLF
	cQuery += "  			) " + CRLF 
	cQuery += " 			+ " + CRLF 
	cQuery += " 			( " + CRLF 	
	cQuery += " 				SELECT " + CRLF
	cQuery += " 					COALESCE( SUM( SC6.C6_VALOR ), 0 ) " + CRLF 			
	cQuery += " 				FROM " + CRLF
	cQuery += " 					" + RetSQLName( "SC6" ) + "  SC6 " + CRLF  			
	cQuery += " 				WHERE " + CRLF  				
	cQuery += " 					SC6.D_E_L_E_T_ = '' " + CRLF 				
	cQuery += " 					AND SC6.C6_FILIAL ='" + xFilial( "SC6" ) + "' " + CRLF 
	cQuery += "  					AND SC6.C6_BLQ <> 'R' " + CRLF 
	cQuery += "  					AND SC6.C6_NUM = SC5.C5_NUM " + CRLF  				
	cQuery += " 					AND SC6.C6_NUM NOT IN ( SELECT SC9.C9_PEDIDO FROM  SC9010  SC9 WHERE SC9.D_E_L_E_T_ = '' AND SC9.C9_FILIAL = '" + xFilial( "SC9" ) + "' AND SC9.C9_PEDIDO = SC6.C6_NUM AND SC9.C9_ITEM = SC6.C6_ITEM ) " + CRLF 		
	cQuery += " 			) " + CRLF 
	cQuery += " 		) " + CRLF 		
	cQuery += " 	AS C6_VALOR2, --NÃO FATURADO " + CRLF
	cQuery += "  		( " + CRLF  
	cQuery += "  			SELECT  " + CRLF
	cQuery += "  				COALESCE( SUM( SC6.C6_VALOR ), 0 ) " + CRLF 
	cQuery += "  			FROM " + CRLF 
	cQuery += "  				" + RetSQLName( "SC6" ) + " SC6 " + CRLF 
	cQuery += "  					INNER JOIN " + RetSQLName( "SC9" ) + " SC9 " + CRLF 
	cQuery += "  						ON SC9.C9_FILIAL ='" + xFilial( "SC9" ) + "' " + CRLF 
	cQuery += "  						AND SC6.C6_NUM = SC9.C9_PEDIDO " + CRLF
	cQuery += " 						AND SC9.C9_ITEM = SC6.C6_ITEM " + CRLF
	cQuery += " 						AND SC9.C9_SEQUEN = '01' " + CRLF 
	cQuery += "  			WHERE " + CRLF
	cQuery += " 				SC6.D_E_L_E_T_ = '' " + CRLF 
	cQuery += " 				AND SC6.C6_FILIAL ='" + xFilial( "SC6" ) + "' " + CRLF  				
	cQuery += "  				AND SC6.C6_NUM = SC5.C5_NUM " + CRLF 
	cQuery += "  				AND SC6.C6_BLQ <> 'R' " + CRLF 
	cQuery += "  				AND SC9.D_E_L_E_T_ = '' " + CRLF 
	cQuery += "  				AND SC9.C9_NFISCAL <> '' " + CRLF 
	cQuery += "  		) " + CRLF 
	cQuery += " 	AS C6_VALOR3, --JÁ FATURADO " + CRLF
	cQuery += "  		( " + CRLF  
	cQuery += "  			SELECT  " + CRLF
	cQuery += "  				COALESCE( SUM( SC6.C6_VALOR ), 0 ) " + CRLF 
	cQuery += "  			FROM " + CRLF 
	cQuery += "  				" + RetSQLName( "SC6" ) + " SC6 " + CRLF 
	cQuery += "  					INNER JOIN " + RetSQLName( "SC9" ) + " SC9 " + CRLF 
	cQuery += "  						ON SC9.C9_FILIAL ='" + xFilial( "SC9" ) + "' " + CRLF
	cQuery += "  						AND SC6.C6_NUM = SC9.C9_PEDIDO " + CRLF 
	cQuery += " 						AND SC9.C9_ITEM = SC6.C6_ITEM " + CRLF 
	cQuery += "  						AND SC9.C9_SEQUEN = '01' " + CRLF
	cQuery += "  			WHERE " + CRLF 
	cQuery += " 				SC6.D_E_L_E_T_ = '' " + CRLF 
	cQuery += "  				AND SC6.C6_FILIAL ='" + xFilial( "SC6" ) + "' " + CRLF 
	cQuery += " 				AND SC6.C6_NUM = SC5.C5_NUM " + CRLF 
	cQuery += "  				AND SC6.C6_BLQ <> 'R' " + CRLF 
	cQuery += "  				AND SC9.D_E_L_E_T_ = '' " + CRLF 
	cQuery += "  				AND SC9.C9_BLEST = '02' " + CRLF 
	cQuery += "  		) " + CRLF 
	cQuery += " 	AS C6_VALOR5 --VALOR SEM ESTOQUE " + CRLF
	cQuery += "  FROM " + RetSQLName( "SC5" ) + " SC5 " + CRLF 
	cQuery += "  	INNER JOIN  " + RetSQLName( "SC6" ) + "  SC6 " + CRLF 
	cQuery += "  		ON SC6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF 
	cQuery += " 		AND SC5.C5_NUM = SC6.C6_NUM " + CRLF 
	cQuery += "  	INNER JOIN  " + RetSQLName( "SA3" ) + "  SA3 " + CRLF		
	cQuery += "  		ON SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF 
	cQuery += "  		AND SC5.C5_VEND1 = SA3.A3_COD " + CRLF  		
	cQuery += "  	INNER JOIN  " + RetSQLName( "SA1" ) + "  SA1 " + CRLF 
	cQuery += " 		ON SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' " + CRLF 
	cQuery += "  		AND SC5.C5_CLIENTE = SA1.A1_COD " + CRLF 
	cQuery += "  		AND SC5.C5_LOJACLI = SA1.A1_LOJA " + CRLF 
	cQuery += "  	INNER JOIN  " + RetSQLName( "SF4" ) + "  SF4 " + CRLF 
	cQuery += " 		ON SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' " + CRLF 
	cQuery += "  		AND SC6.C6_TES = SF4.F4_CODIGO " + CRLF 
	cQuery += "  WHERE " + CRLF 
	cQuery += "  	SC5.D_E_L_E_T_ = '' " + CRLF  	
	cQuery += "  	AND SA1.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC6.D_E_L_E_T_ = '' " + CRLF 
	cQuery += " 	AND SA3.D_E_L_E_T_ = '' " + CRLF 		
	cQuery += " 	AND SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF	
	cQuery += " 	AND SC5.C5_NUM >= '" + MV_PAR01 + "' " + CRLF
	cQuery += " 	AND SC5.C5_NUM <= '" + MV_PAR02 + "' " + CRLF
	cQuery += " 	AND SC5.C5_VEND1 >= '" + MV_PAR03 + "' " + CRLF
	cQuery += " 	AND SC5.C5_VEND1 <= '" + MV_PAR04 + "' " + CRLF
	cQuery += " 	AND SC5.C5_CLIENTE >= '" + MV_PAR05 + "' " + CRLF
	cQuery += " 	AND SC5.C5_LOJACLI >= '" + MV_PAR06 + "' " + CRLF
	cQuery += " 	AND SC5.C5_CLIENTE <= '" + MV_PAR07 + "' " + CRLF
	cQuery += " 	AND SC5.C5_LOJACLI <= '" + MV_PAR08 + "' " + CRLF 
	If !Empty( DTOS( MV_PAR09 ) ) .AND. !Empty( DTOS( MV_PAR10 ) )
			
		cQuery += " 	AND SC6.C6_ENTREG >= '" + DTOS( MV_PAR09 ) + "' " + CRLF
		cQuery += " 	AND SC6.C6_ENTREG <= '" + DTOS( MV_PAR10 ) + "' " + CRLF
	 	
	Endif
	
	If !Empty( DTOS( MV_PAR11 ) ) .AND. !Empty( DTOS( MV_PAR12 ) )
	
		cQuery += " 	AND SC5.C5_EMISSAO >= '" + DTOS( MV_PAR11 ) + "' " + CRLF
		cQuery += " 	AND SC5.C5_EMISSAO <= '" + DTOS( MV_PAR12 ) + "' " + CRLF
	 
	Endif
	
	If !Empty( MV_PAR13 )
			
		cQuery += " 	AND SA1.A1_SATIV1 = '" + MV_PAR13 + "' " + CRLF
		
	Endif
	
	If MV_PAR14 == 3//gerados ou não por contratos
	
		cQuery += " 	AND SC5.C5_MDCONTR >= '" + MV_PAR15 + "' " + CRLF
		cQuery += " 	AND SC5.C5_MDCONTR <= '" + MV_PAR16 + "' " + CRLF		
	
	Endif
	
	If MV_PAR14 == 1//traz somente os que foram gerados por Contratos	
		
		cQuery += " 	AND SC5.C5_MDCONTR <> '' " + CRLF
		cQuery += " 	AND SC5.C5_MDCONTR >= '" + MV_PAR15 + "' " + CRLF
		cQuery += " 	AND SC5.C5_MDCONTR <= '" + MV_PAR16 + "' " + CRLF		
	
	Endif
	
	If MV_PAR14 == 2	//traz somente o que não foi gerado por contrato
		
		cQuery += " 	AND SC5.C5_MDCONTR = '' " + CRLF	
	
	Endif
	cQuery += "  	AND SC6.C6_BLQ <> 'R' " + CRLF 	
	cQuery += " 	AND SF4.F4_DUPLIC = 'S' " + CRLF 	
	cQuery += "  ORDER BY SC5.C5_NUM " + CRLF

	MemoWrite( "C:\Temp\QryPosicaoPV.TXT", cQuery )
	
	TCQUERY cQuery NEW ALIAS "TRB"	

	TCSetField( "TRB", "C5_EMISSAO", "D" )
	TCSetField( "TRB", "C5_FECENT", "D" )
	
	oSection1:Init()
	
    TRB->( dbGoTop() )
    While !oReport:Cancel() .AND. !TRB->( EOF() ) 
				
		oSection1:Cell("C5_NUM"   ):SetValue( AllTrim( TRB->C5_NUM ) )
		oSection1:Cell("C5_EMISSAO"    ):SetValue( TRB->C5_EMISSAO )
		oSection1:Cell("C5_FECENT"     ):SetValue(  TRB->C5_FECENT )
		oSection1:Cell("A1_NOME"     ):SetValue(  AllTrim( TRB->A1_NOME ) )
		oSection1:Cell("A1_TEL"     ):SetValue( AllTrim( TRB->A1_TEL ) )
		oSection1:Cell("A3_NOME"     ):SetValue(  AllTrim( TRB->A3_NOME ) )
		oSection1:Cell("C5_MDCONTR"     ):SetValue(  Alltrim( TRB->C5_MDCONTR ) )
		oSection1:Cell("C6_VALOR"     ):SetValue(  TRB->C6_VALOR )
		oSection1:Cell("C6_VALOR2"     ):SetValue(  TRB->C6_VALOR2 )
		oSection1:Cell("C6_VALOR3"     ):SetValue(  TRB->C6_VALOR3 )
		oSection1:Cell("C6_VALOR4"     ):SetValue(  TRB->( C6_VALOR + C6_VALOR2 + C6_VALOR3 ) )
		oSection1:Cell("C6_VALOR5"     ):SetValue(  TRB->C6_VALOR5 )    
    	
    	oSection1:PrintLine()
                        
        TRB->( dbSkip() )
        
     End
     
     oSection1:Finish()

Return

// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : SIGAFAT
// Fonte    : FB605FAT
// Função   : VALIDPERG
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 07/08/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Cria as Perguntas na SX1
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | Grupo de Perguntas
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function VALIDPERG( cPerg )
	Local aArea  := GetArea()
	Local aRegs  := {}
	Local aHelps := {}
	Local nI := 0
	Local nJ := 0
	Local cOrdem := "00"
	Local cOrd := "0"
	Local aVal := {}

	cPerg := PADR( cPerg, 10, "" )

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	aHelps = {}
	aRegs = {}

	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o número do pedido              ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Pedido De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_NUM" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"SC5",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui
	
	
	
	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o número do pedido              ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Pedido Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_NUM" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"SC5",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui
	


	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do vendedor            ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Vendedor De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "A3_COD" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"SA3",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui

	
	
	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do vendedor            ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Vendedor Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "A3_COD" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"SA3",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui
	
	



	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do cliente             ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Cliente De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_CLIENTE" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"SA1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui
	
	



	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do cliente             ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Loja Cliente De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_LOJACLI" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui

	



	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do cliente             ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Cliente Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_CLIENTE" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"SA1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui
	

	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do cliente             ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Loja Cliente Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_LOJACLI" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui	



	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe a data de entrega do pedido     ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Data Entrega De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"D",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_FECENT" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui



	
	
	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe a data de entrega do pedido     ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Data Entrega Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"D",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_FECENT" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui



	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe a data de emissao      ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Data Emissão De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"D",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_EMISSAO" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui
	

	
	
	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe a data de emissao do pedido     ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Data Emissão Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"D",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_EMISSAO" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui	


	
	
	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe a data de emissao do pedido     ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Segmento Cliente?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "A1_SATIV1" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"T3",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui	

	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Defina se a consulta deverá trazer PV ge",;
						"rados por Contratos.                    ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Gerado por contrato?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"N",; //TIPO Caractere Tipo do parâmetro
					1,; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"C",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"Sim",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"Não",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"Ambos",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui	


	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do contrato            ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Contrato De ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_MDCONTR" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"CN9",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui

	
	
	//Replicar para outros parametros a partir daqui
	cOrdem := Soma1( cOrdem )
	cOrd := Soma1( cOrd )
	
	AADD( aHelps, { cOrdem,;
					{	"Informe o codigo do contrato            ",;
						"                                        ",;
						"                                        "  } } )
					   //1234567890123456789012345678901234567890

	AADD ( aRegs, {;
					cPerg,; //grupo
					cOrdem,;  //ordem
					"Contrato Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
					"",; //PERSPA Caractere Descrição da pergunta em espanhol
					"",; //PERENG Caractere Descrição da pergunta em inglês
					"mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
					"C",; //TIPO Caractere Tipo do parâmetro
					TAMSX3( "C5_MDCONTR" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
					0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
					0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
					"G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
					"",; //VALID Caractere Expressão de validação do parâmetro
					"mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
					"",; //DEF01 Caractere Descrição da opção 1 do combo em português
					"",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
					"",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
					"",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
					"",; //VAR02 Caractere Não é informado
					"",; //DEF02 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
					"",; //CNT02 Caractere Não é informado
					"",; //VAR03 Caractere Não é informado
					"",; //DEF03 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
					"",; //CNT03 Caractere Não é informado
					"",; //VAR04 Caractere Não é informado
					"",; //DEF04 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
					"",; //CNT04 Caractere Não é informado
					"",; //VAR05 Caractere Não é informado
					"",; //DEF05 Caractere Descrição da opção X do combo em português
					"",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
					"",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
					"",; //CNT05 Caractere Não é informado
					"CN9",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
					"",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
					"",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
					"",; //HELP Caractere Conteúdo do campo X1_HELP
					""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.

	//Replicar para outros parametros até aqui

	

	DbSelectArea( "SX1" )
	SX1->( DbSetOrder ( 1 ) )
	For nI := 1 To Len ( aRegs )
		
		If !SX1->( DbSeek ( cPerg + aRegs[nI][2] ) )
		
			RecLock( "SX1", .T. )
		
		Else
		
			RecLock( "SX1", .F. )
		
		Endif
		
		For nJ := 1 To FCount()
			//Campos CNT nao sao gravados para preservar conteudo anterior.
			If nJ <= Len( aRegs [nI] ) .AND. Left( FieldName( nJ ), 6 ) != "X1_CNT" .AND. FieldName( nJ ) != "X1_PRESEL"
			
				FieldPut( nJ, aRegs[nI][nJ] )
			
			Endif
		
		Next
		
		SX1->( MsUnlock() )
		
	Next

	//Deleta do SX1 as perguntas que nao constam em aRegs
	SX1->( DbSeek ( cPerg, .T. ) )
	While !SX1->( EOF() ) .AND. SX1->X1_GRUPO == cPerg
		
		If aScan( aRegs, {|aVal| aVal[2] == SX1->X1_ORDEM } ) == 0
		
			Reclock( "SX1", .F. )
		
			SX1->( dbDelete() )
		
			SX1->( Msunlock() )
		
		Endif
		
		SX1->( Dbskip() )
		
	End

	//Gera helps das perguntas
	For nI := 1 To Len( aHelps )
		
		PutSX1Help( "P." + AllTrim( cPerg ) + aHelps[nI][1] + ".", aHelps[nI][2], {}, {} )
	
	Next

	Restarea( aArea )

Return


