#include 'protheus.ch'


/*/{Protheus.doc} KLLE009
//Cadastro customizado CB0 - Etiquetas
@author Celso Rene
@since 02/11/2018
@version 1.0
@type function
/*/
User Function KLLE009()

	Private _aRetun := {}
	Private oBrw
	Private aHead		:= {}
	Private cCadastro	:= "CB0"
	Private aRotina     := { }

	Private cFiltro   := ""
	Private aCores  := {;
	{ "CB0->CB0_TIPO == '01' .AND. Empty(CB0->CB0_NFSAI) " , "ENABLE" 		 },;
	{ "CB0->CB0_TIPO == '01' .AND. !Empty(CB0->CB0_NFSAI)" , "DISABLE" 		 },; 
	{ "CB0->CB0_TIPO == '02' " , "BR_LARANJA"    },;
	{ "CB0->CB0_TIPO == '03' " , "BR_PRETO" 	 },;
	{ "CB0->CB0_TIPO == '04' " , "BR_BRANCO"     },;
	{ "CB0->CB0_TIPO == '05' " , "BR_AZUL"  	 } } 					  

	Private cAliasX3 := GetNextAlias()

	AADD(aRotina, { "Pesquisar"	, "AxPesqui"  	    , 0, 1 })
	AADD(aRotina, { "Visualizar", "AxVisual"  	 	, 0, 2 })
	AADD(aRotina, { "Re-Impressão", "u_KLLE008( {CB0->CB0_CODETI,CB0->CB0_CODPRO,CB0->CB0_QTDE,CB0->CB0_LOTE,CB0->CB0_LOCAL,CB0->CB0_LOCALI,CB0->CB0_OP , CB0->CB0_NFENT, CB0->CB0_SERIEE } )" 	, 1, 0, 6 })
	AADD(aRotina, { "Legenda",	    "u__LegenCB0()"	, 1, 0, 8 })

	oBrw := FWMBrowse():New()

	oBrw:AddLegend( "CB0->CB0_TIPO == '01' " , "ENABLE" , "Produto" )
	oBrw:AddLegend( "CB0->CB0_TIPO == '02' " , "BR_LARANJA" , "Endereço" )
	oBrw:AddLegend( "CB0->CB0_TIPO == '03' " , "BR_PRETO" , "Unitilizador" )
	oBrw:AddLegend( "CB0->CB0_TIPO == '04' " , "BR_BRANCO" , "Usuário" )
	oBrw:AddLegend( "CB0->CB0_TIPO == '05' " , "BR_AZUL" , "Embalagem" )

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(1))
	
	If (cAliasX3)->(dbSeek("CB0"))

		While (cAliasX3)->(!Eof()).And.((cAliasX3)->X3_ARQUIVO == cCadastro)

			IF X3USO((cAliasX3)->X3_USADO)
				Aadd(aHead,{ AllTrim((cAliasX3)->X3_TITULO), (cAliasX3)->X3_CAMPO, (cAliasX3)->X3_PICTURE,(cAliasX3)->X3_TAMANHO,(cAliasX3)->X3_DECIMAL,"AllwaysTrue()",(cAliasX3)->X3_USADO,(cAliasX3)->X3_TIPO,(cAliasX3)->X3_ARQUIVO,(cAliasX3)->X3_CONTEXT } )
			ENDIF
			(cAliasX3)->(dbSkip())
		Enddo

	EndIf

	dbSelectArea("CB0")
	dbgotop()

	oBrw:SetAlias("CB0")
	oBrw:SetFields(aHead)
	oBrw:SetDescription("# Cadastros Etiquetas I,D.: Consulta e re-impressão")
	oBrw:Activate()

Return()

/*/{Protheus.doc} _LegenCB0
//Funcao para tela de legenda CB0
@author Celso Rene
@since 02/10/2018
@version 1.0
@type function
/*/

User Function _LegenCB0()

	BrwLegenda(cCadastro,"Legenda" ,{;
	{"ENABLE"    	,"01-Produto"  			},;	
	{"BR_LARANJA"   ,"02-Endereço" 				},;
	{"BR_PRETO"     ,"03-Unitilizador" 			},;
	{"BR_BRANCO"    ,"04-Usuario"	 			},;
	{"BR_AZUL"   	,"05-Volume"	 			}} )

Return()