#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE007
//Tela para impressao de etiquetas - documento de entrada
//Config impressora - altura 10, largura  8.5 - 180
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/

User Function KLLE007()

	Local	 _cQuery		:= ""
	Private	 cPerg 			:= "KLLE007   "
	Private  _nReg      	:= 0

	Private lRefresh 		:= .T.

    If !Pergunte(cPerg,.T.)
		Return()
    Else
		
		_cQuery += " SELECT * FROM ( " + chr(13)
		_cQuery += " SELECT SD1.D1_FILIAL, SD1.D1_SERIE, SD1.D1_DOC, SD1.D1_OP, SC2.C2_PRODUTO, SD1.D1_ITEM, SD1.D1_COD, SC2.C2_QUANT, SD1.D1_QUANT, " + chr(13) 
		_cQuery += " SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_DTDIGIT, SD1.D1_LOTECTL, SD1.D1_DTVALID, SD1.D1_TIPO "
		_cQuery += " FROM " + RetSqlName("SD1") + " SD1 " + chr(13)
		_cQuery += " INNER JOIN " + RetSqlName("SF1") + " SF1 ON SF1.D_E_L_E_T_ <> '*' AND SF1.F1_FILIAL = '" + xFilial("SF1") + "' " + chr(13)
		_cQuery += " AND SF1.F1_DOC = SD1.D1_DOC AND SF1.F1_SERIE = SD1.D1_SERIE AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA " + chr(13)
		_cQuery += " INNER JOIN " + RetSqlName("SC2") + " SC2 ON SC2.D_E_L_E_T_ <> '*' AND SC2.C2_FILIAL = '" + xFilial("SC2") + "' AND SC2.C2_NUM + SC2.C2_ITEM + SC2.C2_SEQUEN = SD1.D1_OP " + chr(13)
		_cQuery += " WHERE SD1.D1_FILIAL = '" + xFilial("SF1") + "' AND SD1.D1_DOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND SD1.D1_SERIE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' " + chr(13)
		_cQuery += " AND SD1.D_E_L_E_T_ <> '*' AND SD1.D1_FORNECE BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND SD1.D1_LOJA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' " + chr(13)
		_cQuery += " AND SD1.D1_EMISSAO BETWEEN '" + DtoS(MV_PAR09) + "' AND '" + DtoS(MV_PAR10) + "' " + chr(13)
		_cQuery += " AND SD1.D1_COD BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' AND SD1.D1_LOTECTL BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' " + chr(13)
		_cQuery += " AND SD1.D1_TIPO <> 'C' AND SD1.D1_OP <> ' ' AND (SUBSTRING(D1_CF,2,3) = '902' OR D1_CF = '1949 ') " 
		
		_cQuery += " UNION ALL " + chr(13)
		
		_cQuery += " SELECT SD1.D1_FILIAL, SD1.D1_SERIE, SD1.D1_DOC, SD1.D1_OP, '' AS C2_PRODUTO, SD1.D1_ITEM, SD1.D1_COD, 0 AS C2_QUANT, SD1.D1_QUANT, " + chr(13) 
		_cQuery += " SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_DTDIGIT, SD1.D1_LOTECTL, SD1.D1_DTVALID, SD1.D1_TIPO "
		_cQuery += " FROM " + RetSqlName("SD1") + " SD1 " + chr(13)
		_cQuery += " INNER JOIN " + RetSqlName("SF1") + " SF1 ON SF1.D_E_L_E_T_ <> '*' AND SF1.F1_FILIAL = '" + xFilial("SF1") + "' " + chr(13)
		_cQuery += " AND SF1.F1_DOC = SD1.D1_DOC AND SF1.F1_SERIE = SD1.D1_SERIE AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA " + chr(13)
		_cQuery += " WHERE SD1.D1_FILIAL = '" + xFilial("SF1") + "' AND SD1.D1_DOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND SD1.D1_SERIE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' " + chr(13)
		_cQuery += " AND SD1.D_E_L_E_T_ <> '*' AND SD1.D1_FORNECE BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND SD1.D1_LOJA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' " + chr(13)
		_cQuery += " AND SD1.D1_EMISSAO BETWEEN '" + DtoS(MV_PAR09) + "' AND '" + DtoS(MV_PAR10) + "' " + chr(13)
		_cQuery += " AND SD1.D1_COD BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' AND SD1.D1_LOTECTL BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "' " + chr(13)
		_cQuery += " AND SD1.D1_TIPO <> 'C' AND SD1.D1_OP = ' ' AND SUBSTRING(D1_CF,2,3) <> '902' " + chr(13)
		_cQuery += " ) TAB ORDER BY D1_DOC, D1_ITEM "
		
        If (Select("TMP") <> 0)
			TMP->(DbCloseArea())
        EndIf

		TcQuery _cQuery New Alias "TMP"

		DbSelectArea("TMP")
		TMP->(DbGotop())

        If TMP->( EOF() )
			MsgInfo("Conforme parametros informados não foi encontrado nenhum registro!","Registros não encontrados")
			TMP->(dbCloseArea())
			Return()
        ELse
			dbSelectArea("TMP")
			//Contando os registros e voltando ao topo da tabela
			Count To _nReg
			TMP->(DbGoTop())
			DesenhaTela()
        EndIf

    EndIf
	
    If MsgYesNo("Deseja retornar para tela de parâmetros ?","Seleção de parâmetros")
		u_KLLE007()
    EndIf
	
Return()


/*/{Protheus.doc} DesenhaTela
//Montando a tela de monitoramento
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function DesenhaTela()

	Local cTitDialog	:= "Itens Doc. Entrada - imp. etiquetas: "
	Local nOpcA			:= 0
	Local _y
	
	Private oDlgVis, oFldDados

	//botoes de legenda
	Private oBtnLSD1		:= Nil

	//botoes de pesquisa nos itens das getdados
	Private oPesqSS1		:= Nil

	//variaveis da aba ordens de servico
	Private aColSSD1 	:= {}
	Private oGDSD1		:= Nil
	Private aHeadSD1	:= {}
	Private aCols		:= {}
	Private _aBotao		:= {} //botoes EnchoiceBar

	Private oSize		:= nil
	Private aInfo		:= {}
	Private aPosObj		:= {}

	Private _lProces	:= .F.

	//cria aHeader e preencha aCols
	RptStatus({|| DadosSD1() },cTitDialog)

	//monta tela principal
	aSizeAut	:= MsAdvSize(,.F.,400)
	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }

	oDlgVis 	:= 	MSDIALOG():New(aSizeAut[2],aSizeAut[1],aSizeAut[6],aSizeAut[5],cTitDialog,,,,,,,,,.T.)
	oDlgVis:lEscClose  := .T.
	oDlgVis:lMaximized := .T. //Maximizar a Janela

	//Objetos de tamanho da tela
	oSize := FwDefSize():New(.T.,,,oDlgVis)

	oSize:AddObject('HEADER',100,00,.T.,.F.)
	oSize:AddObject('GRID'  ,100,10,.T.,.T.)
	//oSize:AddObject('FOOT'  ,100,90,.T.,.F.)

	oSize:aMargins 	:= { 3, 3, 3, 3 }
	oSize:Process()

	aPosObj := {}
	aAdd(aPosObj,{oSize:GetDimension('HEADER', 'LININI'),oSize:GetDimension('HEADER', 'COLINI'),oSize:GetDimension('HEADER', 'LINEND'),oSize:GetDimension('HEADER', 'COLEND')})
	aAdd(aPosObj,{oSize:GetDimension('GRID'  , 'LININI'),oSize:GetDimension('GRID'  , 'COLINI'),oSize:GetDimension('GRID'  , 'LINEND'),oSize:GetDimension('GRID'  , 'COLEND')})
	//aAdd(aPosObj,{oSize:GetDimension('FOOT'  , 'LININI'),oSize:GetDimension('FOOT'  , 'COLINI'),oSize:GetDimension('FOOT'  , 'LINEND'),oSize:GetDimension('FOOT'  , 'COLEND')})

	Aadd( _aBotao, {"#Qtd Impres. = Qtd."  , {|| AtuImpQtd()}, "#Qtd. Impressão...", "#Qtd Impres. = Qtd." , {|| .T.}} )
	Aadd( _aBotao, {"#Qtd Impres. = 1"     , {|| AtuImp1()}, "#Qtd. Impressão = 1...", "#Qtd Impres. = 1." , {|| .T.}} )  
	Aadd( _aBotao, {"#Zerando Qtd. Impres.", {|| AtuImp0()}, "#Zerando Qtd. Impres...", "#Zerando Qtd. Impres." , {|| .T.}} )

	//getdado
	oGDSD1 		:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
	/*GD_INSERT+GD_UPDATE+GD_DELETE+GD_UPDATE*/GD_UPDATE ,;//0
	,;
	,;
	,;
	{"QtdImp"},;
	,;
	9999,,,,oDlgVis,@aHeadSD1,@aColsSD1)

	ACTIVATE MSDIALOG oDlgVis CENTERED ON INIT EnchoiceBar(oDlgVis,{||nOpcA:=1,oDlgVis:End()},{||nOpcA:=0,oDlgVis:End()},,_aBotao) 

	//caso o usuario clique no OK
    If (nOpcA == 1)

        If (_lProces <> .T.) //validando forcando para entrar somente

			//processamento posterior - confirmacao da tela
			_xnQtdImp := aScan(aHeadSD1, { |x| x[2] == "QtdImp"})
			_xnDOCP   := aScan(aHeadSD1, { |x| x[2] == "D1_COD"})
			_xnOPP    := aScan(aHeadSD1, { |x| x[2] == "C2_PRODUTO"})  
			_xnOP     := aScan(aHeadSD1, { |x| x[2] == "D1_OP"})
			_xnDDoc   := aScan(aHeadSD1, { |x| x[2] == "DESCDOC"})
			_xnDOP    := aScan(aHeadSD1, { |x| x[2] == "DESCOP"})
			_xnLote	  := aScan(aHeadSD1, { |x| x[2] == "D1_LOTECTL"})
			_xnDtDig  := aScan(aHeadSD1, { |x| x[2] == "D1_DTDIGIT"})
			_xnDoc    := aScan(aHeadSD1, { |x| x[2] == "D1_DOC"})
			_xnSer    := aScan(aHeadSD1, { |x| x[2] == "D1_SERIE"})

			_xFornece :=  aScan(aHeadSD1, { |x| x[2] == "D1_FORNECE"})
			_xLojaFor :=  aScan(aHeadSD1, { |x| x[2] == "D1_LOJA"})

            For _y:= 1 to Len(OGDSD1:aCols)

                If (OGDSD1:aCols[_y][_xnQtdImp] > 0)
					
                    If (Alltrim(OGDSD1:aCols[_y][_xnOPP]) <> "" )
						_cCodBar := Posicione("SB1",1,xFilial("SB1") + OGDSD1:aCols[_y][_xnOPP],"B1_CODBAR")
						aadd(aCols,{OGDSD1:aCols[_y][_xnOPP],;
						            OGDSD1:aCols[_y][_xnDOP],;
									SUBSTR(OGDSD1:aCols[_y][_xnOP],2,10),;
									_cCodBar ,;
									OGDSD1:aCols[_y][_xnDtDig] ,;
									OGDSD1:aCols[_y][_xnQtdImp],;
									OGDSD1:aCols[_y][_xnDoc],;
									OGDSD1:aCols[_y][_xnSer],;
									OGDSD1:aCols[_y][_xFornece],;
									OGDSD1:aCols[_y][_xLojaFor] })
                    Else
						_cCodBar := Posicione("SB1",1,xFilial("SB1") + OGDSD1:aCols[_y][_xnDOCP],"B1_CODBAR")
						aadd(aCols,{OGDSD1:aCols[_y][_xnDOCP],;
						            OGDSD1:aCols[_y][_xnDDoc],;
									OGDSD1:aCols[_y][_xnLote],;
									_cCodBar ,;
									OGDSD1:aCols[_y][_xnDtDig],;
									OGDSD1:aCols[_y][_xnQtdImp],; 
									OGDSD1:aCols[_y][_xnDoc],; 
									OGDSD1:aCols[_y][_xnSer],;
									OGDSD1:aCols[_y][_xFornece],;
									OGDSD1:aCols[_y][_xLojaFor] })
                    EndIf
							
					_cCodBar := ""
					
                EndIf

            Next _y

			//verificando impressao etiqueta 
            If (Len( aCols ) > 0)
				ProcesImp()
            EndIf

			_lProces := .T.

        Endif

    EndIf

Return()



/*/{Protheus.doc} DadosSD1
//Listando dados para a tela de monitoramento
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function DadosSD1()

	Aadd(aHeadSD1, {;
	"Filial",;	 //X3Titulo()
	"D1_FILIAL",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_FILIAL")[1] ,;	//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN    

	Aadd(aHeadSD1, {;
	"Série",;	 //X3Titulo()
	"D1_SERIE",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_SERIE")[1] ,;	//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN    

	Aadd(aHeadSD1, {;
	"Documento",;		//X3Titulo()
	"D1_DOC",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_DOC")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN              

	Aadd(aHeadSD1, {;
	"O.P.",;		//X3Titulo()
	"D1_OP",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_OP")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN 
	
	Aadd(aHeadSD1, {;
	"Produto OP",;	//X3Titulo()
	"C2_PRODUTO",;  	//X3_CAMPO
	"@!",;			//X3_PICTURE
	TamSx3("C2_PRODUTO")[1],;			//X3_TAMANHO
	0,;				//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"SB1",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	
	Aadd(aHeadSD1, {;
	"Descrição Prod. OP",;	//X3Titulo()
	"DESCOP",; //X3_CAMPO
	"@!",;		//X3_PICTURE
	40,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	
	Aadd(aHeadSD1, {;
	"Item",;		//X3Titulo()
	"D1_ITEM",;  	//X3_CAMPo
	"@!",;		//X3_PICTURE
	TamSx3("D1_ITEM")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSD1, {;
	"Produto",;	//X3Titulo()
	"D1_COD",;  	//X3_CAMPO
	"@!",;			//X3_PICTURE
	TamSx3("D1_COD")[1],;			//X3_TAMANHO
	0,;				//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"SB1",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSD1, {;
	"Descrição Prod. Doc.",;	//X3Titulo()
	"DESCDOC",; //X3_CAMPO
	"@!",;		//X3_PICTURE
	40,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSD1, {;
	"Qtd. Impres",;	//X3Titulo()
	"QtdImp",;  //X3_CAMPO
	"@E 99999999.99",; //X3_PICTURE
	11,;			//X3_TAMANHO
	2,;				//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO 
	"N",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN    
	
	Aadd(aHeadSD1, {;
	"Quant. OP",;	//X3Titulo()
	"C2_QUANT",;  	//X3_CAMPO
	"@E 99999999.99",;		//X3_PICTURE
	TamSx3("C2_QUANT")[1],;	//X3_TAMANHO
	TamSx3("C2_QUANT")[2],;	//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"N",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSD1, {;
	"Quant. Doc",;	//X3Titulo()
	"D1_QUANT",;  	//X3_CAMPO
	"@E 99999999.99",;		//X3_PICTURE
	TamSx3("D1_QUANT")[1],;			//X3_TAMANHO
	TamSx3("D1_QUANT")[2],;				//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"N",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN        

	Aadd(aHeadSD1, {;
	"Fornecedor",;	//X3Titulo()
	"D1_FORNECE",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_FORNECE")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN                                                       

	Aadd(aHeadSD1, {;
	"Loja",;	//X3Titulo()
	"D1_LOJA",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_LOJA")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSD1, {;
	"Digitação",;//X3Titulo()
	"D1_DTDIGIT",;  	//X3_CAMPO
	"",;			//X3_PICTURE
	TamSx3("D1_DTDIGIT")[1],;			//X3_TAMANHO
	0,;				//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"D",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN   
	

	Aadd(aHeadSD1, {;
	"Lote",;//X3Titulo()
	"D1_LOTECTL",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("D1_LOTECTL")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN               

	Aadd(aHeadSD1, {;
	"Dt. Valid",;//X3Titulo()
	"D1_DTVALID",;	//X3_CAMPO
	"",;			//X3_PICTURE
	TamSx3("D1_DTVALID")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"D",;			//X3_TIPO
	"",;			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN  


	//limpa aCols
	aColsSD1	:= {}

	ProcRegua(_nReg)

    Do While TMP->(!EOF())

		Aadd( aColsSD1,{ ;
		TMP->D1_FILIAL,;
		TMP->D1_SERIE,;
		TMP->D1_DOC,;
		TMP->D1_OP,;
		TMP->C2_PRODUTO,;
		If(Alltrim(TMP->C2_PRODUTO) <> "",Alltrim(POSICIONE("SB1",1,xFilial("SB1") + Alltrim(TMP->C2_PRODUTO),"B1_DESC")),""),;
		TMP->D1_ITEM,;
		TMP->D1_COD,;
		Alltrim(POSICIONE("SB1",1,xFilial("SB1") + TMP->D1_COD,"B1_DESC")),;
		0,;
		TMP->C2_QUANT,;
		TMP->D1_QUANT,;
		TMP->D1_FORNECE,;
		TMP->D1_LOJA,;
		StoD(TMP->D1_DTDIGIT),;
		TMP->D1_LOTECTL,;
		StoD(TMP->D1_DTVALID),;
		TMP->D1_TIPO,;
		.F. })

		IncProc(TMP->D1_SERIE + TMP->D1_DOC + TMP->D1_ITEM)
		dbSelectArea("TMP")
		TMP->(dbSkip())

    EndDo

Return()


/*/{Protheus.doc} AtuImpQtd
//Atualiza Impressao conforme quantidade
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function AtuImpQtd()

	Local _nQtdImp := aScan(aHeadSD1, { |x| x[2] == "QtdImp"})
	Local _nQuant  := aScan(aHeadSD1, { |x| x[2] == "D1_QUANT"}) 
	Local _x

    For _x:= 1 to Len(aColsSD1)
		aColsSD1[_x][_nQtdImp] := aColsSD1[_x][_nQuant]
    Next _x

	//getdado
	oGDSD1 		:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
	GD_UPDATE ,;
	,;
	,;
	,;
	{"QtdImp"},;
	,;
	9999,,,,oDlgVis,@aHeadSD1,@aColsSD1)

	oDlgVis:refresh()

Return()


/*/{Protheus.doc} AtuImp0
//zerando quantidade de impressao
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function AtuImp0()

	Local _nQtdImp := aScan(aHeadSD1, { |x| x[2] == "QtdImp"})
	Local _x

    For _x:= 1 to Len(aColsSD1)
		aColsSD1[_x][_nQtdImp] := 0
    Next _x

	//getdado
	oGDSD1 	:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
	GD_UPDATE,;
	,;
	,;
	,;
	{"QtdImp"},;
	,;
	9999,,,,oDlgVis,@aHeadSD1,@aColsSD1)

	oDlgVis:refresh()

Return()


/*/{Protheus.doc} AtuImp
//zerando quantidade de impressao
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function AtuImp1()()

	Local _nQtdImp := aScan(aHeadSD1, { |x| x[2] == "QtdImp"})
	Local _x

    For _x:= 1 to Len(aColsSD1)
		aColsSD1[_x][_nQtdImp] := 1
    Next _x

	//getdado
	oGDSD1 	:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
	GD_UPDATE,;
	,;
	,;
	,;
	{"QtdImp"},;
	,;
	9999,,,,oDlgVis,@aHeadSD1,@aColsSD1)

	oDlgVis:refresh()

Return()


/*/{Protheus.doc} ProcesImp
//Processamento de impressao de etiquetas
@author Celso Rene
@since 26/06/2019
@version 1.0
@type function
/*/
Static Function ProcesImp()

	Local _cFonte            := "Courier"

	Private cFilePrint		:= "etiqueta_recebimento_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private cSession		:= GetPrinterSession()
	Private aDevice			:= {}
	Private lOk				:= .F.
	Private lExec			:= .F.

	Private nLin    		:= 0
	Private nLinBar 		:= 0
	Private nCol 			:= 0
	Private nColBar 		:= 0

	Private oPrinter	  		:= Nil
	Private oSetup  		:= Nil

	Private oFont08N		:= TFont():New(_cFonte,,08,.T.,.T.)
	Private oFont09N		:= TFont():New(_cFonte,,09,.T.,.T.)
	Private oFont10N		:= TFont():New(_cFonte,,10,.T.,.T.)
	Private oFont14N		:= TFont():New(_cFonte,,14,.T.,.T.)
	Private oFont22N		:= TFont():New(_cFonte,,22,.T.,.T.)

    aAdd(aDevice,"DISCO") // 1
    aAdd(aDevice,"SPOOL") // 2
    aAdd(aDevice,"EMAIL") // 3
    aAdd(aDevice,"EXCEL") // 4
    aAdd(aDevice,"HTML" ) // 5
    aAdd(aDevice,"PDF"  ) // 6

    nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
	nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
	cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
	oSetup:SetPropert(PD_PAPERSIZE   , 6)

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

    nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
    oSetup := FWPrintSetup():New( nFlags , cFilePrint )

    oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
    oSetup:SetPropert(PD_ORIENTATION , nOrientation)
    oSetup:SetPropert(PD_DESTINATION , nLocal)
    oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
    oSetup:SetPropert(PD_PAPERSIZE   , 6)

    lAdjustToLegacy := .F.
    lDisableSetup   := .T.
    lViewPDF        := .T.
    lPdfAsPng       := .T.

    oPrinter := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

	fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
	oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]
	oPrinter:SetPortrait()

	Processa( {|| lExec := R001Exec() }, "Imprimindo etiquetas" ,"Aguarde...." )

	If lExec
		oPrinter:Preview() // Abre preview do PDF
	EndIf

    FreeObj( oPrinter )
    FreeObj( oSetup )
    oPrinter   := Nil
    oSetup   := Nil

Return()


/*/{Protheus.doc} xImpEtiq
//Impressao de etiquetas - documento de entrada
@author Celso Rene
@since 25/06/2019
@version 1.0
@type function
/*/
Static Function xImpEtiq( cCodProd, cDescProd, cLoteProd, cCodBar , cEmis , _cDoc , _cSer, _CFornece, _cLojaF )

Local i

	nCol 	:= 60
	nLin 	:= 66

	_cCQ    := ""

	//Busca Forncedor (NOME)
	DBSelectArea("SA2")
	DBSetOrder(1)
	DBSeek(xFilial("SA2")+_CFornece+_cLojaF)

	_cFornece := ALLTRIM(SA2->A2_NOME)
	
	oPrinter:Say( nLin	, nCol 		, AllTrim(cCodProd)		, oFont22N)

	_cCQ := Posicione("SB1",1,xFilial("SB1") + cCodProd ,"B1_TIPOCQ") 
	if (_cCQ == "Q")
		nLin := nLin + 13
		oPrinter:Say( nLin	, nCol		, "INSPECAO C.Q."		, oFont14N)
	endif

	nLin := 090
	oPrinter:Say( nLin 	, nCol		 , "DOC.: "			, oFont09N)
	oPrinter:Say( nLin	, nCol	+ 030, Alltrim(_cDoc)  	, oFont09N)
	oPrinter:Say( nLin 	, nCol	+ 090, "SER.: "			, oFont09N)
	oPrinter:Say( nLin 	, nCol	+ 110, _cSer  			, oFont09N)

	//NOME FORNECEDOR
	nMaxC := 25 //para a fonte 10
	nLind := mlcount(_cFornece,nMaxC,,.t.)

	For i:=1 to 2
        nLin := nLin + 10
        oPrinter:Say(nLin,nCol, memoline(_cFornece,nMaxC,i,,.t.) ,oFont10N)
    Next i

	//Codigo de barras DOC
	nWidth		:= 1.75 //Numero da Largura da barra. Default 0.025
	nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
	nTotalWidth := 100

	nLin := nLin + 008
	oPrinter:Code128( nLin ,nCol + 010 , AllTrim(_cDoc) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)
	
	nLin := nLin + 27

	//DESCRICAO DO PRODUTO
	nLind := mlcount(ALLTRIM(cDescProd),nMaxC,,.t.)

	For i:=1 to 3
        nLin := nLin + 10
        oPrinter:Say(nLin,nCol, memoline(ALLTRIM(cDescProd),nMaxC,i,,.t.) ,oFont09N)
    Next i

	nLin := nLin + 10
	oPrinter:Say( nLin  , nCol  	, "RECEBIMENTO: " + cEmis  , oFont10N)

	//Codigo de barras PRODUTO
	nWidth		:= 1.75 //Numero da Largura da barra. Default 0.025
	nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
	nTotalWidth := 100

	nLin := nLin + 010
	oPrinter:Say( nLin	, nCol 		, "CODIGO: " + AllTrim(cCodBar)	, oFont09N )
	nLin := nLin + 005
	oPrinter:Code128( nLin ,nCol + 010 , AllTrim(cCodBar) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

	//Codigo de barras LOTE
	nWidth		:= 1.75 //Numero da Largura da barra. Default 0.025
	nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
	nTotalWidth := 100

	nLin := nLin + 035
	oPrinter:Say( nLin	, nCol 		, "LOTE: " + AllTrim(cLoteProd)	, oFont09N )
	nLin := nLin + 005
	oPrinter:Code128( nLin ,nCol + 010 , AllTrim(cLoteProd) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

	//Imprime unidade de Medida
	_cUnidMed := POSICIONE("SB1",1,xFilial("SB1")+cCodProd,"SB1->B1_UM")
	nLin := nLin + 15 + 25
	oPrinter:Say(nLin,nCol, "Unid. Medida: " + _cUnidMed,oFont08N)

Return() 


/*/{Protheus.doc} R001Exec
//Imprimindo etiquetas
@author Celso Rene
@since 26/06/2019
@version 1.0
@type function
/*/
Static Function R001Exec()

	Local nEtq		:= 0
	Local nPrd		:= 0

	ProcRegua( Len( aCols ) )

    For nPrd := 1 To Len( aCols )

        If  aCols[nPrd][6] > 0 //Somente  imprime se a quantidade for maior que zero.

            For nEtq := 1 To aCols[nPrd][6]

				IncProc()

				oPrinter:StartPage()

				xImpEtiq( aCols[nPrd][1], aCols[nPrd][2], aCols[nPrd][3], aCols[nPrd][4] , DtoC(aCols[nPrd][5]) , aCols[nPrd][7] , aCols[nPrd][8], aCols[nPrd][9], aCols[nPrd][10])

				oPrinter:EndPage()

            Next nEtq

        Endif
		
    Next nPrd

Return( Len(aCols) > 0 )
