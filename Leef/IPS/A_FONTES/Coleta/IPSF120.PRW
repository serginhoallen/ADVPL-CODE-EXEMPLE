#Include "Protheus.Ch"
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ IPSF120  ≥ Autor ≥ Fabio Briddi          ≥ Data ≥30/07/2008≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ SELECAO DE CERTIFICADOS PARA VENDA                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ SEM PARAMETROS                                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ PETROQUIMICA DO SUL                                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥        ≥      ≥                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
User Function IPSF120()


Local aCores :=    {{ " EMPTY(ZF9_PREF)" ,"ENABLE"  },;	// NAO GERADO O TITULO NO FINANCEIRO
{ "!EMPTY(ZF9_PREF)" ,"DISABLE" } }    //JA GERADO O TITULO

Private cCadastro	:= "SeleÁ„o de Certificados para Venda"
Private aRotina		:= {{ "Pesquisar"      ,"AxPesqui"   ,0,1},;
						{ "Visualizar"     ,"U_PSF120Mnt",0,2},;
						{ "Sel x Mun"      ,"U_PSF120Mnt",0,3},;
						{ "Sel x Est"      ,"U_PSF120Mnt",0,3},;
						{ "Excluir"        ,"U_PSF120Mnt",0,5},;
						{ "Gera Financ"    ,"U_F120Financ(1)",0,7},;
						{ "Estorn Fin "    ,"U_F120Financ(2)",0,7},;
						{ "Imp Nota Deb"   ,"U_IPSFR120(ZF9->ZF9_PREF,ZF9->ZF9_NUMTIT)",0,7},;
						{ "Legenda"        ,"U_LegPSF120" ,0,7} }

Private lAchaSE1 := .F.

ZF9->( DbSetOrder( 1 ) )

mBrowse( 6,1,22,75,"ZF9",,,,,, aCores)

RetIndex("ZF9")

Return

*******************
*** LEGENDAS
*******************
User Function LegPSF120(cP_ALIAS, nP_REG, nP_OPC)

BrwLegenda(cCadastro, 'SituaÁ„o', { {"ENABLE"    ,'LanÁada'},;
									{"DISABLE"   ,'Encerrada'}})

Return(Nil)


/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

User Function PSF120Mnt( cAlias, nReg, nOpcx )

//-- Genericas
Local nCntFor		:= 0
Local lSelEstado	:= .F. //Controle de seleÁ„o por Estado, ou Municipio

//-- Enchoice
Local aVisual		:= {}
Local aAltera		:= {}
Local aButtons		:= {}
Local nOpca			:= 0

//-- GetDados
Local aNoFields	    := {}
Local nUsado        := 0

//-- Controle de dimensoes de objetos
Local aObjects		:= {}
Local aInfo			:= {}

//-- Enchoice
Private aTela[0][0]
Private aGets[0]

//-- GetDados
Private aHeader	:= {}
Private aCols	:= {}
Private aPosObj := {}
Private oGetD

//-- Dialog
Private oDlgEsp
Private oEnch

//-- Rodape
Private nQtdeTotal := 0
Private nCidades   := 0
Private oSay1, oSay2
Private oPanel

Private aSelZF6 := {}
Private aSelCid := {}

If !Empty( ZF9->Zf9_Pref ) .And. nOpcx == 5 //exclusao
	MsgAlert( "Este Selecao de Venda nao pode ser excluida, pois ja gerou titulo no financeiro!" )
	Return
EndIf


nOpcMenu := If(nOpcx=6,2,nOpcx)
cFieldOk := IF(nOpcx==3 .or. nOpcx == 4,"U_PSF120FldOK()","")


//-- Configura variaveis da Enchoice
RegToMemory( cAlias, ( nOpcx==3 .or. nOpcx==4) ) // pega todos os dados que est· nesse registro.

//Se for opÁ„o 4 (SelecÁ„o por Estado)...
IF nOpcx==4
	//...Marco o controle
	lSelEstado := .T.
EndIf


// Campos que irao aparecer na GetDados
//aAdd( aVisual, 'XXX_XXXXXX')

//-- Campos que nao irao aparecer na GetDados
//aAdd( aNoFields, 'XXX_XXXXXX')

//-- Configura variaveis do aHeader do aCols
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ZF9")
Do While ( !Eof() .And. SX3->X3_ARQUIVO == "ZF9" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		aAdd( aVisual , { TRIM(SX3->X3_CAMPO) } )
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo

***************************************************************************************************
//Aqui vem a modificaÁ„o da GetDados!!!
//Se a opc„o selecionada for 7, mudo a GetDados para o novo layout, onde nesse layout somo todos os
//cerificados coletados do Estado.
//IMPORTANTE!!! O campo Estado È obrigatÛrio na opÁ„o 3 (SelxMun)
//Alterado por Denis 04/12/2008
***************************************************************************************************
If lSelEstado //SeleÁ„o por Estado
	//                             1,           2,                  3, 4, 5,             	6,    7,  8, 9, 10
	aAdd(aHeader,{"Cod Est"         ,"ZZ0_CODEST","@!"               ,02,00,".T."         	,".F.","C","","R" } )
	aAdd(aHeader,{"Estado"          ,"ZZ0_NOMEST","@!"               ,40,00,".f."         	,".F.","C","","R" } )
	aAdd(aHeader,{"Qtde DisponÌvel" ,"ZZ0_QDISPO","@E 999,999,999.99",12,02,".f."         	,".F.","N","","R" } )
	//	aAdd(aHeader,{"Qtde Selecionada","ZZ0_QSELEC","@E 999,999,999.99",12,02,"U_VSELECAO()",".T.","N","","R" } )
	aAdd(aHeader,{"Qtde Selecionada","ZZ0_QSELEC","@E 999,999,999.99",12,02,".T."			,".T.","N","","R" } )
	aAdd(aHeader,{""                ,"ZZ0_STATUS","@!"               ,01,00,".f. "      	,".F.","C","","R" } )
	
	//SeleÁ„o por MunicÌpio
Else
	//                             1,           2,                  3, 4, 5,             6,    7,  8, 9, 10
	aAdd(aHeader,{"Cod Mun"         ,"ZZ0_CODMUN","@!"               ,07,00,".f."         ,".F.","C","","R" } )
	aAdd(aHeader,{"MunicÌpio"       ,"ZZ0_NOMMUN","@!"               ,40,00,".f."         ,".F.","C","","R" } )
	aAdd(aHeader,{"Qtde DisponÌvel" ,"ZZ0_QDISPO","@E 999,999,999.99",12,02,".f."         ,".F.","N","","R" } )
	aAdd(aHeader,{"Qtde Selecionada","ZZ0_QSELEC","@E 999,999,999.99",12,02,"U_VSELECAO()",".T.","N","","R" } )
	aAdd(aHeader,{""                ,"ZZ0_STATUS","@!"               ,01,00,".f. "        ,".F.","C","","R" } )
EndIf

n := 1

//-- Inicializa o item da getdados se a linha estiver em branco.

If Len( aCols ) == 1
	//	GDFieldPut( 'ZF6_ITEM'  , StrZero(1,Len(ZF6->ZF6_ITEM)), 1 ) // Coloca no campo o seu conteudo
EndIf

If nOpcX != 3 .and. nOpcX != 4
	U_VIS_IPSF120()
EndIf

//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 035, .T., .T. } ) // -- Coordenadas do Cabecalho (Enchoice)
AAdd( aObjects, { 100, 050, .T., .T. } ) // -- Coordenadas dos Itens (GetDados)
AAdd( aObjects, { 100, 015, .T., .T. } ) // -- Coordenadas do Rodape
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

*******************************
//Alterado por Denis 04/12/2008
//Para nova definiÁ„o da venda...
//CriaÁ„o de um bot„o na Enchoice para selecionar a venda por Estado e por Municipio
//Miss„o: Aglutinar os saldos de certificados de coletas por municipio do estado e apresentar ao usuario
//O usuario informar· a quantidade a ser vendida. Esta quantidade vandida dever· abater os saldos dos certificados
//sem se preocupar com o rateio, apenas retirando o que pode de cada certificado (ZF6) .
//Ao final, quando todas as quantidades forem selecionadas dos estados escolhidos o sistema subtrai o saldo e
//finaliza a venda!
//A criaÁ„o deste bot„o servir· para o usuario escolher o tipo de venda que deseja fazer se por estado,
//ou por municÌpio.

Define MsDialog oDlgEsp Title cCadastro From aSize[7],00 To aSize[6],aSize[5] Pixel // -- Monta a Janela maior onde montara o Enchoice e o GetDados

//-- Monta a enchoice (Cabecalho).
oEnch     := MsMGet():New("ZF9"  ,nReg      ,nOpcMenu    , , , , ,aPosObj[1]    ,,3,,,,,,.T.)
//-- Parametros MsMGet(): 1-Alias, 2-Recno(),3-Opcao Menu,4,5,6,7

oDlgEsp:Refresh()
oEnch:Refresh()

//-- Monta a GetDados (Itens).
oGetD := MsGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], nOpcMenu,'U_PSF120LinOk','U_PSF120TudOk',''         ,    .T.,      ,       ,      ,          ,'U_PSF120FldOK'	,         ,       ,      ,    )
//-- Parametros MsGetDados(            nT,              nL,             nB,              nR,     nOpc,       cLinhaOk,        cTudoOk,   cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax      ,cFieldOk			,cSuperDel,aTeclas,cDelOk,oWnd)


If nOpcx == 4 //SeleÁ„o por Estado
	//-- Monta  Rodape.
	@ aPosObj[ 3, 1 ]      , aPosObj[ 3, 2 ] To aPosObj[ 3, 3 ], aPosObj[ 3, 4 ] Label " Selecionados: " Pixel Of oPanel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 050 Say "Estados: " Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 100 Say oSay1 PROMPT Transform(nCidades,"@E 999") Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 200 Say "Quantidades: " Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 250 Say oSay2 PROMPT Transform(nQtdeTotal,"@E 999,999,999.99") Pixel
Else
	//-- Monta  Rodape.
	@ aPosObj[ 3, 1 ]      , aPosObj[ 3, 2 ] To aPosObj[ 3, 3 ], aPosObj[ 3, 4 ] Label " Selecionados: " Pixel Of oPanel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 050 Say "Cidades: " Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 100 Say oSay1 PROMPT Transform(nCidades,"@E 999") Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 200 Say "Quantidades: " Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 250 Say oSay2 PROMPT Transform(nQtdeTotal,"@E 999,999,999.99") Pixel
EndIf



Activate MsDialog oDlgEsp On Init EnchoiceBar(oDlgEsp                     ,{||nOpca:=1, If( oGetD:TudoOk(),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},,aButtons )
// EnchoiceBar(1-Objeto da Janela Principal,2-Sera executado se pressionado Ok                           ,3-Botao Cancela  ,,5-Para acrescentar botoes na barra

If nOpcx != 2
	If nOpcA == 1
		PSF120Grv( nOpcx, lSelEstado )
		If __lSX8  // RETORNA .T. SE ALGUM CAMPO TEM NUMERACAO AUTOMATICA
			ConfirmSX8() // CONFIRMA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
		EndIf
	Else
		If __lSX8
			RollbackSX8() // CANCELA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
		EndIf
	Endif
EndIf

Return(nOpca)

************************************************************************
**** GERACAO DO TITULO NO FINANCEIRO - Fernando Mazzarolo 17/02/09
****
****  _nTipo => 1 = Gera Titulo no SE1 , 2=Exclui o mesmo
**********************************************************************

User Function F120Financ( _nTipo )

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de variaveis.                                            ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

Local   aVetor    		:= {}        // Dados do Execauto
Private lmsErroAuto		:= .F.       // Variavel obrigatoria para uso do Execauto

Private oOk        := Loadbitmap(GetResources(), 'LBOK')
Private oNo        := Loadbitmap(GetResources(), 'LBNO')
Private nBaseInss  := 0
Private	nValInss   := 0
Private nTaxaINSS  := GetNewPar("IP_TXINSS", 0.11) // 0.11
Private cPrefPad   := GetMV("MV_PREFNDC")  // NDC
Private cParcela    := AllTrim(GetMv("MV_1DUP"))

/*
If !Empty(ZF9->ZF9_PREF) .And. _nTipo == 1 // Inclusao
MsgAlert("Este registro ja possui integracao com o financeiro!")
Return
EndIf
*/

If Empty(ZF9->ZF9_PREF) .And. _nTipo == 2 // Exclusao
	
	MsgAlert("Este registro nao possui integracao com o financeiro!")
	Return
	
EndIf

aDados :=  {}
aDadosAux := {}

If _nTipo == 1 //Inclusao
	
	//Monta a Interface com o usuario
	_lOk   := .f.
	_lMark := .f.
	
	_aListBox := {}
	
	// Seleciona os registro em aberto
	cQuery := " SELECT R_E_C_N_O_ RECZF9 , ZF9_CODSEL "
	cQuery += " FROM " + RetSqlName('ZF9')
	cQuery += " WHERE ZF9_FILIAL  = '" + xFilial("ZF9") + "' "
	cQuery += " AND   ZF9_PREF    = '" + Space(3)       + "' "
	cQuery += " AND   ZF9_CODCLI <> '002511' "
	cQuery += " AND   D_E_L_E_T_ <> '*' "                  
	cQuery += " ORDER BY ZF9_CODSEL  "                  
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
	
	DbSelectArea('TRB01')
	DbGoTop()
	While !Eof('TRB01')
		
		DbSelectArea('ZF9')
		DbGoto( TRB01->RECZF9 )
		aAdd(_aListBox, {.F., ZF9->ZF9_CODSEL, ZF9->ZF9_CODCLI + "/" + ZF9->ZF9_LOJCLI + " - " + AllTrim(ZF9->ZF9_NOMCLI), ZF9->ZF9_QTDE, ZF9->ZF9_VALTOT ,TRB01->RECZF9})
		
		DbSelectArea('TRB01')
		
		DbSkip()
		
	EndDo
	
	TRB01->( DbCloseArea() )
	
	DEFINE MSDIALOG _oDlgFrt TITLE "Geracao Nota de Debito" FROM 0,0 TO 220,500 PIXEL
	
	
	
	@ 15,03 LISTBOX _oListBox FIELDS HEADER " ", "Selecao", "Cliente", "Quantidade", "Valor Total"	SIZE 245,92 OF _oDlgFrt PIXEL;
	ON DbLCLICK (_lMark := Inverte(_oListBox:nAt), _oListBox:Refresh())
	
	_oListBox:SetArray(_aListBox)
	_oListBox:bLine := { || { Iif( _aListBox[_oListBox:nAt,1], oOk, oNo ), _aListBox[_oListBox:nAt,2],AllTrim( _aListBox[_oListBox:nAt,3]), Transform(_aListBox[_oListBox:nAt,4],"@E 999,999,999.99"), Transform(_aListBox[_oListBox:nAt,5],"@E 999,999,999.99") } }
	
	ACTIVATE MSDIALOG _oDlgFrt CENTERED on init EnchoiceBar( _oDlgFrt, {|| ( _lOk := .T., _oDlgFrt:End() ) }, {|| (_lOk := .F., _oDlgFrt:End() ) } )
	
	If( _lOk )
		
		
		For nI := 1 To Len(_aListBox)
			
			If _aListBox[nI,1] // Marcado
				
				DbSelectArea('ZF9')
				DbGoto( _aListBox[nI,6] )
				
				nPos := aScan(aDados,{|X| X[1] == ZF9->ZF9_CODCLI .AND. X[5] == ZF9->ZF9_LOJCLI })
				
				If nPos <= 0
					
					// aAdd( aDados, {ZF9->ZF9_CODCLI, 0, ZF9->ZF9_DTEMIS, ZF9->ZF9_VENCTO, ZF9->ZF9_LOJCLI} )
					aAdd( aDados, {ZF9->ZF9_CODCLI, 0, ZF9->ZF9_DTEMIS, ZF9->ZF9_VENCTO, ZF9->ZF9_LOJCLI, 0, 0} )
					//			  	  	1          2          3             4                   5         6  7
					nPos := Len(aDados)
					
				EndIf
				
				nValTit := ZF9->ZF9_VALTOT
				
				// Desconta
				IF ZF9->ZF9_RTINSS > 0
					
					nBaseInss  := NoRound( ( ( ZF9->ZF9_MOBRA * ZF9->ZF9_QTDE ) / 1000 ), 2)
					nValInss   := Round( ( nBaseInss * nTaxaINSS ), 2)
					//nValTit    -= nValInss
					
				EndIf
				
				aDados[nPos,2] += nValTit
				aDados[nPos,6] += nBaseInss
				aDados[nPos,7] += nValInss
				
				aAdd( aDadosAux, { ZF9->ZF9_CODCLI , ZF9->ZF9_CODSEL ,ZF9->ZF9_LOJCLI })
				
			EndIf
			
		Next
		
		If Len(aDados) <= 0
			
			MsgAlert( "Nao foi selecionado nenhum registro!")
			Return
			
		EndIf
		
		For nK := 1 To Len(aDados)
			
			cNumTit := POSICIONE("ZF9", 1, XFILIAL("ZF9") + aDadosAux[nK,2] , "ZF9_NUMTIT") //RetNumTit( cPrefPad ) //Retorna o Proximo numero de nota de debito
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1") + aDados[nK,1] + aDados[nK,5])
			
			// 7/1/16 - Fernando Mazza - > Criado pq tava dando bug no execauto, dizendo q nao existia essa variavel 
			Private ED_PERCINS := 11
			
			// Monta array com as informacoes do titulo
			aAdd(aVetor, {"E1_FILIAL" , xFilial("SE1")              , Nil})
			aAdd(aVetor, {"E1_PREFIXO", cPrefPad                    , Nil})
			aAdd(aVetor, {"E1_NUM"    , cNumTit                     , Nil})
			aAdd(aVetor, {"E1_PARCELA", cParcela                    , Nil})
			aAdd(aVetor, {"E1_TIPO"   , "NDC"                   	, Nil})
			aAdd(aVetor, {"E1_NATUREZ", AllTrim(GetMv("MV_NOTACR")) , Nil})
			aAdd(aVetor, {"E1_CLIENTE", aDados[nK,1]            	, Nil})
			aAdd(aVetor, {"E1_LOJA"   , SA1->A1_Loja            	, Nil})
			aAdd(aVetor, {"E1_NOMCLI" , SA1->A1_NReduz				, Nil})
			aAdd(aVetor, {"E1_EMISSAO", aDados[nK,3]				, Nil})
			aAdd(aVetor, {"E1_VENCTO" , aDados[nK,4]				, Nil})
			aAdd(aVetor, {"E1_VENCREA", aDados[nK,4]            	, Nil})
			aAdd(aVetor, {"E1_VALOR"  , aDados[nK,2]        		, Nil})
			aAdd(aVetor, {"E1_HIST"   , "NOTA DE DEBITO LOGISTICA"	, Nil})
			aAdd(aVetor, {"E1_BASEINS", aDados[nK,6]                , Nil})
			aAdd(aVetor, {"E1_INSS"   , aDados[nK,7]                , Nil})
			
			nOpcSE1 := If(_nTipo == 1, 3, 5) 
			
			MsExecAuto( { |x,y| FINA040(x,y)}, aVetor, nOpcSE1 ) // MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)  // 3 - Inclusao, 4 - AlteraÁ„o, 5 - Exclus„o
			
			If lmsErroAuto
				
				_lOK := .F.
				MostraErro()
				
			Else
				//=========< Verificar a existencia do registro no SE1 implementado em  20/06/2012 >==========//
				DbSelectArea("SE1")
				DbSetOrder(1)
				//                   E1_FILIAL    + E1_PREFIXO + E1_NUM  + E1_PARCELA + E1_TIPO
				lAchaSE1 := .F.
				lAchaSE1 := DbSeek(xFilial("SE1") + cPrefPad  + cNumTit + cParcela   + "NDC"  )
				
				//===========================================================================================//
				
				For nL := 1 To Len(aDadosAux)
					
					If aDadosAux[nL,1] == aDados[nK,1] .And. aDadosAux[nL,3] == aDados[nK,5]
						
						DbSelectArea("ZF9")
						DbSetOrder(1)
						If DbSeek(xFilial("ZF9") + aDadosAux[nL,2] )
							
							If lAchaSE1 == .T.   // IF colocado em 20/06/2012
								RecLock("ZF9",.F.)
								ZF9->ZF9_PREF :=  cPrefPad  // ZF9->ZF9_NUMTIT := If(_nTipo == 1 , cNumTit, Space(6))
								MsUnLock()
							EndIf
							           
							//Por algum motivo deppois da atualizacao parou de gravar o INSS em alguns caso ai forco a gravacao
							If  aDados[nK,7] > 0 .And. SE1->E1_INSS == 0                     
							
								RecLock("SE1",.F.)
								SE1->E1_INSS := aDados[nK,7]
								MsUnLock()
								
							EndIf
														
						EndIf
						
					EndIf
					
				Next
				
			EndIf
			
		Next
		
	EndIf
	
	// EndIf
	
Else
	
	// Exclusao
	
	IF MsgYesNo( "Deseja Estornar a Nota de Debito: " + ZF9->ZF9_Pref + " / " + ZF9->ZF9_NumTit + "  ? " )
		
		cPrefPad := ZF9->ZF9_Pref
		cNumTit  := ZF9->ZF9_NumTit
		
		// Seleciona os registro em aberto
		cQuery := "SELECT R_E_C_N_O_ RECZF9 "
		cQuery += " FROM " + RetSqlName('ZF9')
		cQuery += " WHERE ZF9_FILIAL      = '" + xFilial("ZF9")     	+ "' "
		cQuery += " AND   ZF9_PREF        = '" + ZF9->ZF9_Pref       + "' "
		cQuery += " AND   ZF9_NUMTIT      = '" + ZF9->ZF9_NumTit     + "' "
		cQuery += " AND   D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
		
		DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
		
		DbSelectArea('TRB01')
		DbGoTop()
		While !Eof('TRB01')
			
			DbSelectArea('ZF9')
			DbGoto(TRB01->RECZF9 )
			
			nPos := aScan(aDados,{|X| X[1] == ZF9->ZF9_CODCLI .And.  X[5] == ZF9->ZF9_LOJCLI })
			
			If nPos <= 0
				
				//aAdd( aDados, {ZF9->ZF9_CODCLI, 0, ZF9->ZF9_DTEMIS, ZF9->ZF9_VENCTO, ZF9->ZF9_LOJCLI} )
				aAdd( aDados, {ZF9->ZF9_CODCLI, 0, ZF9->ZF9_DTEMIS, ZF9->ZF9_VENCTO, ZF9->ZF9_LOJCLI, 0, 0} )
				//			  	  	1          2          3             4                   5         6  7
				
				nPos := Len(aDados)
				
			EndIf
			
			nValTit := ZF9->ZF9_VALTOT 
			
			// Desconta
			IF ZF9->ZF9_RTINSS > 0
				
				nBaseInss  := NoRound( ( ( ZF9->ZF9_MOBRA * ZF9->ZF9_QTDE ) / 1000 ), 2)
				nValInss   := Round( ( nBaseInss * nTaxaINSS ), 2)
				//nValTit    -= nValInss
				
			EndIf
			
			aDados[nPos,2] += nValTit
			aDados[nPos,6] += nBaseInss
			aDados[nPos,7] += nValInss
			
			aAdd( aDadosAux, { ZF9->ZF9_CODCLI , ZF9->ZF9_CODSEL ,ZF9->ZF9_LOJCLI })
			
			DbSelectArea('TRB01')
			DbSkip()
			
		EndDo
		
		TRB01->( DbCloseArea() )
		
		For nK := 1 To Len(aDados)
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial( "SA1") + aDados[nK,1]  + aDados[nK,5])
			
			// Monta array com as informacoes do titulo
			aAdd(aVetor, {"E1_FILIAL" , xFilial("SE1")              , Nil})
			aAdd(aVetor, {"E1_PREFIXO", cPrefPad                    , Nil})
			aAdd(aVetor, {"E1_NUM"    , cNumTit                     , Nil})
			aAdd(aVetor, {"E1_PARCELA", cParcela                    , Nil})
			aAdd(aVetor, {"E1_TIPO"   , "NDC"                   	, Nil})
			aAdd(aVetor, {"E1_NATUREZ", AllTrim(GetMv("MV_NOTACR"))	, Nil})
			aAdd(aVetor, {"E1_CLIENTE", aDados[nK,1]            	, Nil})
			aAdd(aVetor, {"E1_LOJA"   , SA1->A1_Loja            	, Nil})
			aAdd(aVetor, {"E1_NOMCLI" , SA1->A1_NReduz				, Nil})
			aAdd(aVetor, {"E1_EMISSAO", aDados[nK,3]				, Nil})
			aAdd(aVetor, {"E1_VENCTO" , aDados[nK,4]				, Nil})
			aAdd(aVetor, {"E1_VENCREA", aDados[nK,4]            	, Nil})
			aAdd(aVetor, {"E1_VALOR"  , aDados[nK,2]         		, Nil})
			aAdd(aVetor, {"E1_HIST"   , "NOTA DE DEBITO LOGISTICA"	, Nil})
			aAdd(aVetor, {"E1_BASEINS", aDados[nK,6]                , Nil})
			aAdd(aVetor, {"E1_INSS"   , aDados[nK,7]                , Nil})
			
			nOpcSE1 := If( _nTipo == 1 , 3 ,  5 )

			msExecAuto({|x,y| Fina040(x,y)}, aVetor, nOpcSE1)
			
			If lmsErroAuto
				
				_lOK := .F.
				MostraErro()
				lmsErroAuto := .f.
				
			Else
				//=========< Verificar a existencia do registro no SE1 implementado em  20/06/2012 >==========//
				DbSelectArea("SE1")
				DbSetOrder(1)
				//                   E1_FILIAL    + E1_PREFIXO + E1_NUM  + E1_PARCELA + E1_TIPO
				lAchaSE1 := .F.
				lAchaSE1 := DbSeek(xFilial("SE1") + cPrefPad  + cNumTit + cParcela   + "NDC"  )
				
				//===========================================================================================//
				
				DbSelectArea("SE1")
				DbSetOrder(2)
				If DbSeek(xFilial("SE1") + aDados[nK,1] + aDados[nK,5] + cPrefPad + cNumTit + cParcela + "IN-" )
					                    //aDados[nK,7]
					If ((SE1->E1_VALOR == aDados[nK,7] ) .And. (SE1->E1_NUM == cNumTit) .And. (SE1->E1_TIPO == "IN-"))
						
						aVetor := {}
						
						aAdd(aVetor, {"E1_FILIAL" , xFilial("SE1")     , Nil})
						aAdd(aVetor, {"E1_PREFIXO", SE1->E1_PREFIXO    , Nil})
						aAdd(aVetor, {"E1_NUM"    , SE1->E1_NUM        , Nil})
						aAdd(aVetor, {"E1_PARCELA", SE1->E1_PARCELA    , Nil})
						aAdd(aVetor, {"E1_TIPO"   , "IN-"              , Nil})
						aAdd(aVetor, {"E1_NATUREZ", SE1->E1_NATUREZ	   , Nil})
						aAdd(aVetor, {"E1_CLIENTE", SE1->E1_CLIENTE    , Nil})
						aAdd(aVetor, {"E1_LOJA"   , SE1->E1_LOJA       , Nil})
						aAdd(aVetor, {"E1_NOMCLI" , SE1->E1_NOMCLI	   , Nil})
						aAdd(aVetor, {"E1_EMISSAO", SE1->E1_EMISSAO	   , Nil})
						aAdd(aVetor, {"E1_VENCTO" , SE1->E1_VENCTO	   , Nil})
						aAdd(aVetor, {"E1_VENCREA", SE1->E1_VENCREA    , Nil})
						aAdd(aVetor, {"E1_VALOR"  , SE1->E1_VALOR      , Nil})
						
						nOpcSE1 := If(_nTipo == 1 ,3 ,5)
						
						MsExecAuto({|x,y| FINA040(x,y)}, aVetor, nOpcSE1)
						
					EndIf
					
				EndIF
				
				
				For nL := 1 To Len( aDadosAux )
					
					If aDadosAux[nL,1] == aDados[nK,1] .And. aDadosAux[nL,3] == aDados[nK,5]
						
						DbSelectArea("ZF9")
						DbSetOrder(1)
						If DbSeek(xFilial("ZF9") + aDadosAux[nL,2] )
							
							If lAchaSE1 == .F.   // IF colocado em 20/06/2012
								RecLock("ZF9",.F.)
								ZF9->ZF9_PREF :=Space(3)  // ZF9->ZF9_NUMTIT := If(_nTipo == 1, cNumTit, Space(6))
								MsUnLock()
							EndIf
							
						EndIf
						
					EndIf
					
				Next
				
			EndIf
			
		Next
		
	EndIf
	
EndIf

Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥INVERTE   ∫Autor  ≥ FERNANDO MAZZAROLO ∫ Data ≥  09/23/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ INVERTE A MARCACAO NA TELA                                  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function RetNumTit(_cPref)


Local cRet := "000000"

cQuery := "SELECT MAX(E1_NUM) E1_NUM "
cQuery += " FROM " + RetSQLName("SE1")
cQuery += " WHERE E1_FILIAL  = '" + xFilial("ZF2") + "'"
cQuery += "   AND E1_PREFIXO = '" + _cPref         + "'"
cQuery += "   AND D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
If !EoF() .And. !Empty( TW1->E1_NUM )
	cRet := TW1->E1_NUM
EndIf
TW1->( DbCloseArea() )

cRet := Soma1( cRet ) //Lote Novo

Return( cRet )


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥INVERTE   ∫Autor  ≥ FERNANDO MAZZAROLO ∫ Data ≥  09/23/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ INVERTE A MARCACAO NA TELA                                  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Inverte(_nMarca)

_aListBox[ _nMarca, 1 ] := !_aListBox[ _nMarca, 1 ]

Return( _aListBox[ _nMarca, 1 ] )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥PSF120FldOK ∫Autor  ≥Denis Tsuchiya    ∫ Data ≥  12/05/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function PSF120FldOK()
Local lRet 	 := .T.
Local cCampo := ReadVar()
Local xValCpo
Local aArea  := GetArea()

**************************************************
//Atualizo o campo quantidade disponivel no Estado
**************************************************
IF "ZZ0_CODEST" $ cCAMPO
	
	xVALCPO := ALLTRIM(M->ZZ0_CODEST)

	aCols[n,1] := xVALCPO //cod estado
	aCols[n,2] := POSICIONE("SX5",1,xFILIAL("SX5")+"12"+xVALCPO,"X5_DESCRI") //descricao do estado
	
	nQtdDispUf := 0
	
	cQuery := "SELECT SUM(ZF6_SALDO) AS TOTEST "
	cQuery += "FROM " + RetSqlName('ZF6') + " ZF6, "+ RetSqlName('ZF5') + " ZF5 "
	cQuery += "WHERE ZF6_FILIAL      = '" + xFilial("ZF6")     + "' "
	cQuery += " AND   ZF6_UF          = '" + xVALCPO            + "' "
	cQuery += " AND   ZF6_STATUS      = 'S' "
	cQuery += " AND   ZF6_SALDO       > 0   "
	cQuery += " AND   ZF5_FILIAL      = '" + xFilial("ZF5")   	+ "' "
	cQuery += " AND   ZF5_COLETA      = ZF6_COLETA "
	                                                                 
	cQuery += " AND   ZF5_DTSAID     >= '"+ DTOS(M->ZF9_DTDE) + "' "
	
	cQuery += " AND   ZF5_DTSAID     <= '"+ DTOS(M->ZF9_DTATE) + "' "
	
	cQuery += " AND   ZF6.D_E_L_E_T_ <> '*' "
	cQuery += " AND   ZF5.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
	DbSelectArea('TRB01')
	DbGoTop()
	If !Eof() 
		nQtdDispUf += TRB01->TOTEST
	EndIf	
	DbCloseArea('TRB01')

	//Qtd de Saldo em litros no CDC                             
	cQuery := "SELECT SUM(ZK2_SALDO) AS TOTEST "
	cQuery += "FROM " + RetSqlName('ZK2') + " ZK2, "+ RetSqlName('ZK1') + " ZK1 "
	cQuery += "WHERE  ZK2_FILIAL  = '" + xFilial("ZK2")   + "' "
	cQuery += " AND   ZK2_UF      = '" + xVALCPO          + "' "
	cQuery += " AND   ZK2_SALDO   > 0   "
	
	cQuery += " AND   ZK2_DTCERT     >= '"+ DTOS(M->ZF9_DTDE ) + "' "    ///
	
	cQuery += " AND   ZK2_DTCERT <= '"+ DTOS(M->ZF9_DTATE)+ "' "
	cQuery += " AND   ZK1_FILIAL  = '" + xFilial("ZK1")   + "' "
	cQuery += " AND   ZK1_NUM     = ZK2_NUM "
	cQuery += " AND   ZK1_STATUS  = 'E'     "
	cQuery += " AND   ZK2.D_E_L_E_T_ <> '*' "
	cQuery += " AND   ZK1.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB02',.f.,.t.)
	DbSelectArea('TRB02')
	DbGoTop()
	If !Eof() 
		nQtdDispUf += TRB02->TOTEST
	EndIf	
	DbCloseArea('TRB02')

	aCols[n,3] := nQtdDispUf 
	
ENDIF

***************************************************************
//Valido se quantidade solicitada È maior que...
//...quantidade no estado, ou maior que a quantidade vendida!!!
***************************************************************
IF "ZZ0_QSELEC" $ cCAMPO
	xVALCPO := M->ZZ0_QSELEC
	
	IF xVALCPO > aCols[n,3]
		ALERT("Quantidade selecionada maior que a atendidade pelo UF!")
		RETURN(.F.)
	ENDIF
	
	IF xVALCPO > M->ZF9_QTDE
		ALERT("Quantidade solicitada maior que a quantidade no pedido!")
		Return(.F.)
	EndIf
	
EndIf


RestArea(aArea)

Return(lRET)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥PSF120Lin ≥ Autor ≥ FABIO BRIDDI          ≥ Data ≥05/04/2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Validacoes da linha da GetDados                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ PSF120LINOK()                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥        ≥      ≥                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function PSF120LinOk()

Local lRet := .T.

//-- Nao avalia linhas deletadas.
//If	!GDDeleted( n ) // Retorna se a Linha esta deletada, (n) Linha da posicao do GetDados
//-- Analisa se ha itens duplicados na GetDados.
//	lRet := GDCheckKey( { 'ZF6_PRODUTO' }, 4 ) // Vereifica se nao ha chave duplicada, 4 -> Mensagem padrao
//EndIf

nCidades   := 0// += 1
nQtdeTotal := 0 // += aCols[nI,4]

For nI := 1 To Len( aCols )
	
	If aCols[nI,4] > 0
		nCidades    += 1
		nQtdeTotal  += aCols[nI,4]
	EndIf
Next

oSay1:SetText(Transform(nCidades  ,"@E 999"))
oSay2:SetText(Transform(nQtdeTotal,"@E 999,999,999.99"))

oGetD:oBrowse:Refresh()



Return(lRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥PSF120TudOk≥ Autor ≥ FABIO BRIDDI         ≥ Data ≥05/04/2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Validacao Geral                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ PSF120TUDoK()                                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±                         \
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥        ≥      ≥                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function PSF120TudOk()

Local lRet		:= .T.
Local nQuant	:= 0

//-- Analisa se os campos obrigatorios da Enchoice foram informados.
lRet := Obrigatorio( aGets, aTela )

//-- Analisa se os campos obrigatorios da GetDados foram informados.
If	lRet
	//	lRet := oGetD:ChkObrigat( n )
EndIf

//-- Analisa o linha ok.
If lRet
	lRet := U_PSF120LinOk()
EndIf

***********************************************************************************
//Analiso todas as quantidade no acols para saber se passa do valor a ser atendido!
***********************************************************************************
For nACOLS:=1 To LEN(aCOLS)
	nQuant := nQuant + acols[nAcols,4]
Next
IF nQUANT > M->ZF9_QTDE
	ALERT("Quantidades selecionadas maior que a quantidade da venda!")
	Return(.F.)
Endif

//-- Analisa se todas os itens da GetDados estao deletados.
//If lRet .And.;
//	Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0 // ASCAN: LOCALIZA UM CONTEUDO DNTRO DE UM ARRAY, RETORNA A POSICAO DA LOCALIZACAO
//	Help( ' ', 1, 'OBRIGAT2')
//	lRet := .F.
//EndIf

Return( lRet )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ PSF120Grv ≥ Autor ≥ FABIO BRIDDI         ≥ Data ≥05/04/2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Gravar dados                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ OPCAO                                                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS ≥  Motivo da Alteracao                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥        ≥      ≥                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function PSF120Grv( nOpcx, lSelEstado )

Local bCampo	:= { |nCpo| Field(nCpo) }
Local nCntFor	:= 0
Local nCntFo1	:= 0
Local aAREA		:= GETAREA()

//-- Excluir
If	nOpcx == 5
	
	Begin Transaction
	
	****************************
	//Deleto os registros do ZF0
	****************************
	cQuery := "SELECT R_E_C_N_O_ RECNOZF0 "
	cQuery += "FROM " + RetSqlName('ZF0') + " ZF0 "
	cQuery += "WHERE ZF0_CODSEL      = '" + M->ZF9_CODSEL + "' "
	cQuery += "  AND ZF0.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB02',.f.,.t.)
	DbSelectArea('TRB02')
	DbGoTop()
	Do While !EOF('TRB02')
		
		
		DbSelectArea("ZF0")
		DbGoTo( TRB02->RECNOZF0 )
		
		If !Empty( ZF0->ZF0_COLETA )		
		
			nRecnoZF6 := 0
			
			cQuery := "SELECT R_E_C_N_O_ RECNOZF6 "
			cQuery += "FROM " + RetSqlName('ZF6') + " ZF6 "
			cQuery += "WHERE ZF6_COLETA     = '" + ZF0->ZF0_COLETA + "' "
			cQuery += "  AND ZF6_CERTIF     = '" + ZF0->ZF0_CERTIF + "' "
			cQuery += "  AND ZF6_UF         = '" + ZF0->ZF0_UF     + "' "
			cQuery += "  AND ZF6_CODMUN     = '" + ZF0->ZF0_CODMUN + "' "
			cQuery += "  AND ZF6.D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TW1',.f.,.t.)
			If !Eof() .aND.  TW1->RECNOZF6 > 0
				nRecnoZF6 := TW1->RECNOZF6
			EndIf
			TW1->( DbCloseArea() )
			//ANTES DE DELETAR A VENDA DO CERTIFICADO VOLTAR OS SALDOS DOS CERTIFICADOS
			
			
			iF nRecnoZF6 > 0
				
				DbSelectArea("ZF6")
				DbGoto( nRecnoZF6 )
				//DbSetOrder(2) // NumVenda + certificao
				//If DbSeek( xFilial("ZF6") + ZF0->ZF0_CODSEL + ZF0->ZF0_CERTIF )
				
				RecLock("ZF6",.f.)
				ZF6->ZF6_SALDO  += ZF0->ZF0_QTDVEN
				ZF6->ZF6_SELECA := Space(6)
				MsUnLock()
				
				DbSelectArea("ZF0")
				RecLock('ZF0',.F.)
				DbDelete()
				MsUnLock()
				//EndIf
			Else
				Alert( "Nao foi encontrado o Certificado: "+ ZF0->ZF0_CERTIF + " na Coleta: "+ ZF0->ZF0_COLETA + " . Operacao Cancelada!" )
				DisarmTransaction()
				return
				
			endif
		
		Else
		    //Procura no CDC
		    
			nRecnoZK2 := 0
			
			cQuery := "SELECT R_E_C_N_O_ RECNOZK2 "
			cQuery += "FROM " + RetSqlName('ZK2') + " ZK2 "
			cQuery += "WHERE ZK2_CODSEL     = '" + ZF0->ZF0_CODSEL + "' "
			cQuery += "  AND ZK2_NUM        = '" + ZF0->ZF0_CDC    + "' "
			cQuery += "  AND ZK2_SEQ        = '" + ZF0->ZF0_CDCSEQ + "' "
			cQuery += "  AND ZK2_UF         = '" + ZF0->ZF0_UF     + "' "
			cQuery += "  AND ZK2.D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TW1',.f.,.t.)
			If !Eof() .aND.  TW1->RECNOZK2 > 0
				nRecnoZK2 := TW1->RECNOZK2
			EndIf
			TW1->( DbCloseArea() )
			//ANTES DE DELETAR A VENDA DO CERTIFICADO VOLTAR OS SALDOS DOS CERTIFICADOS
			
			
			iF nRecnoZK2 > 0
				
				DbSelectArea("ZK2")
				DbGoto( nRecnoZK2 )
				
				RecLock("ZK2",.f.)
				ZK2->ZK2_SALDO  += ZF0->ZF0_QTDVEN
				ZK2->ZK2_CODSEL := Space(6)
				MsUnLock()
				
				DbSelectArea("ZF0")
				RecLock('ZF0',.F.)
				DbDelete()
				MsUnLock()
				//EndIf
			endif
		
		EndIf
			
		DbSelectArea("TRB02")
		DbSkip()
	EndDo
	TRB02->( DBCLOSEAREA() )
	
	
	**************************
	//Deleto o registro do ZF9
	**************************
	DbSelectArea('ZF9')
	RecLock('ZF9',.F.)
	DbDelete()
	MsUnLock()
	
	End Transaction
	
EndIf


*******************************************
//Inclus„o quando a SeleÁ„o È por Municipio
*******************************************
If	nOpcx==3
	
	Begin Transaction
	
	// grava o cabecalho
	DbSelectArea("ZF9")
	Reclock("ZF9",(nOpcx==3)  )
	For nCntFor := 1 to fCount() //-- fCount() Retorna qtde de campos de uma Tabela
		//-- Fieldput()  - Grava o conteudo no campo
		//-- FiledName() - Reotorna o nome do campo
		Fieldput(nCntFor,M->&(Fieldname(nCntFor)))
	Next
	ZF9->ZF9_FILIAL	:= xFilial("ZF9")
	MsUnlock()
	
	// Marca os Certificados selecionados no ZF6
	
	For ni:= 1 to Len(aCols)
		
		nQtdSel 	:= aCols[ni,4] //Quantidade Selecionada para o Estado
		nQtdAtend	:= 0			//Quantidade Atendida pelo Estado
		    
		///GRAVACAO DA CDC
		If nQtdSel > 0
		                  
			// Soma as Quantidades Disponiveis por UF + Municipio
			cQuery := "SELECT ZK2_NUM,ZK2_SEQ,ZK2_QUANT,ZK2_SALDO, ZK2.R_E_C_N_O_ AS TB_RECNO " //SUM(ZF6_QTDE) TB_QTDE "
			cQuery += "FROM " + RetSqlName('ZK2') + " ZK2, "+ RetSqlName('ZK1') + " ZK1 "
			cQuery += "WHERE  ZK2_FILIAL      = '" + xFilial("ZK2")     	+ "' "
			cQuery += " AND   ZK2_UF          = '" + ACOLS[NI,1]         + "' "
			cQuery += " AND   ZK2_SALDO       > 0 "
			
			cQuery += " AND   ZK2_DTCERT     >= '"+ DTOS(M->ZF9_DTDE ) + "' "    ///
			
			cQuery += " AND   ZK2_DTCERT     <= '"+ DTOS(M->ZF9_DTATE) + "' "
			cQuery += " AND   ZK1_FILIAL      = '" + xFilial("ZK1")   	+ "' "
			cQuery += " AND   ZK1_NUM         = ZK2_NUM "
			cQuery += " AND   ZK1_STATUS      = 'E' "
			cQuery += " AND   ZK2.D_E_L_E_T_ <> '*' "
			cQuery += " AND   ZK1.D_E_L_E_T_ <> '*' "
			cQuery += "ORDER BY ZK2_FILIAL, ZK2_NUM , ZK2_SEQ "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
			DbSelectArea('TRB01')
			DbGoTop()
			DO WHILE !EOF('TRB01')
				
				nSaldo   := TRB01->ZK2_Saldo
				nQtAtend := 0
				
				DbSelectArea("ZK2")
				DbGoTo(TRB01->TB_RECNO)
				
				//Se o saldo no registro for maior ou igual que a selecionada...
				IF ZK2->ZK2_SALDO >= nQtdSel .And. nQtdSel > 0
				
					//Abato a quantidade selecionada do saldo da coleta...
					RECLOCK("ZK2",.F.)
					ZK2->ZK2_SALDO 	:= ZK2->ZK2_SALDO - nQtdSel
					ZK2->ZK2_CODSEL := M->ZF9_CODSEL
					MSUNLOCK()
					
					nQtAtend := nQtdSel
					
					//Se o saldo no registro for menor que a selecionada...
				ELSEIF ZK2->ZK2_SALDO < nQtdSel .And. nQtdSel > 0
				
					//Marco o saldo como zero e abato o valor da Qtd Selecionada...
					RECLOCK("ZK2",.F.)
					ZK2->ZK2_SALDO 	:= 0
					ZK2->ZK2_CODSEL := M->ZF9_CODSEL
					MSUNLOCK()
					
					nQtAtend := nSaldo
				
					
				ENDIF
				
				//Diminuo o saldo do nQtdSel...
				nQtdSel  -= nQtAtend
				           
	            If nQtAtend > 0
					//Gravo a venda no ZF0
					DbSelectArea("ZF0")
					Reclock("ZF0",.T.)
					ZF0->ZF0_FILIAL := xFILIAL("ZF9")
					ZF0->ZF0_CODSEL	:= M->ZF9_CODSEL
					ZF0->ZF0_CODCLI := M->ZF9_CODCLI
					ZF0->ZF0_LOJA	:= M->ZF9_LOJCLI
					ZF0->ZF0_COLETA	:= ""
					ZF0->ZF0_UF		:= ZK2->ZK2_UF
					ZF0->ZF0_CODMUN := ""
					ZF0->ZF0_QTDVEN	:= nQtAtend
					ZF0->ZF0_CDC    := ZK2->ZK2_NUM //CAMPO NOVO
					ZF0->ZF0_CDCSEQ := ZK2->ZK2_SEQ //CAMPO NOVO
					MSUNLOCK()
				
				EndIf
					
				DbSelectArea("TRB01")
				DBSKIP()
			ENDDO
			//Fecho a tabela temp
			TRB01->( DbCloseArea() )
		
		EndIf
	
		
		If nQtdSel > 0 	//Se houver quantidade a ser atendida
			
			// Soma as Quantidades Disponiveis por UF + Municipio
			cQuery := "SELECT ZF6_CODMUN, ZF6_QTDE, ZF6_NOMMUN, ZF6_SALDO, ZF6.R_E_C_N_O_ AS TB_RECNO " //SUM(ZF6_QTDE) TB_QTDE "
			cQuery += "FROM " + RetSqlName('ZF6') + " ZF6, "+ RetSqlName('ZF5') + " ZF5 "
			cQuery += "WHERE ZF6_FILIAL      = '" + xFilial("ZF6")     	+ "' "
			cQuery += " AND   ZF6_UF          = '" + M->ZF9_UF           + "' "
			cQuery += " AND   ZF6_CODMUN      = '" + ACOLS[NI,1]         + "' "
			cQuery += " AND   ZF6_STATUS      = 'S' "
			cQuery += " AND   ZF6_SALDO       > 0 "
			cQuery += " AND   ZF5_FILIAL      = '" + xFilial("ZF5")   	+ "' "
			cQuery += " AND   ZF5_COLETA      = ZF6_COLETA "
			
			cQuery += " AND   ZF5_DTSAID     >= '"+ DTOS(M->ZF9_DTDE ) + "' "   ///
						
			cQuery += " AND   ZF5_DTSAID     <= '"+ DTOS(M->ZF9_DTATE) + "' "
			cQuery += " AND   ZF6.D_E_L_E_T_ <> '*' "
			cQuery += " AND   ZF5.D_E_L_E_T_ <> '*' "
			cQuery += "ORDER BY ZF6_FILIAL, ZF6_CODMUN "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
			DbSelectArea('TRB01')
			DbGoTop()
			DO WHILE !EOF('TRB01')
				
				nSALDO := TRB01->ZF6_SALDO
				
				DbSelectArea("ZF6")
				DbGoTo(TRB01->TB_RECNO)
				
				//Se o saldo no registro for maior ou igual que a selecionada...
				IF ZF6->ZF6_SALDO >= nQtdSel .And. nQtdSel > 0
					//Abato a quantidade selecionada do saldo da coleta...
					RECLOCK("ZF6",.F.)
					ZF6->ZF6_SALDO 	:= ZF6->ZF6_SALDO - nQtdSel
					ZF6->ZF6_SELECA := M->ZF9_CODSEL
					MSUNLOCK()
					
					//Gravo a venda no ZF0
					DbSelectArea("ZF0")
					Reclock("ZF0",.T.)
					ZF0->ZF0_FILIAL := xFILIAL("ZF9")
					ZF0->ZF0_CODSEL	:= M->ZF9_CODSEL
					ZF0->ZF0_CODCLI := M->ZF9_CODCLI
					ZF0->ZF0_LOJA	:= M->ZF9_LOJCLI
					ZF0->ZF0_COLETA	:= ZF6->ZF6_COLETA
					ZF0->ZF0_UF		:= ZF6->ZF6_UF
					ZF0->ZF0_CODMUN := ZF6->ZF6_CODMUN
					ZF0->ZF0_QTDVEN	:= nQtdSel
					ZF0->ZF0_CERTIF := ZF6->ZF6_CERTIF
					MSUNLOCK()
					
					//...e diminuo o saldo do nQtdSel...
					nQtdSel -= nQtdSel //- nSaldo
					
					//Se o saldo no registro for menor que a selecionada...
				ELSEIF ZF6->ZF6_SALDO < nQtdSel .And. nQtdSel > 0
					//Marco o saldo como zero e abato o valor da Qtd Selecionada...
					RECLOCK("ZF6",.F.)
					ZF6->ZF6_SALDO 	:= 0
					ZF6->ZF6_SELECA := M->ZF9_CODSEL
					MSUNLOCK()
					
					//Gravo a venda no ZF0
					DbSelectArea("ZF0")
					Reclock("ZF0",.T.)
					ZF0->ZF0_FILIAL := xFILIAL("ZF9")
					ZF0->ZF0_CODSEL	:= M->ZF9_CODSEL
					ZF0->ZF0_CODCLI	:= M->ZF9_CODCLI
					ZF0->ZF0_LOJA	:= M->ZF9_LOJCLI
					ZF0->ZF0_COLETA	:= ZF6->ZF6_COLETA
					ZF0->ZF0_UF		:= ZF6->ZF6_UF
					ZF0->ZF0_CODMUN := ZF6->ZF6_CODMUN
					ZF0->ZF0_QTDVEN	:= nSaldo
					ZF0->ZF0_CERTIF := ZF6->ZF6_CERTIF
					MSUNLOCK()
					
					nQtdSel := nQtdSel - nSaldo
					
				ENDIF
				
				DbSelectArea("TRB01")
				DBSKIP()
			ENDDO
			//Fecho a tabela temp
			TRB01->( DbCloseArea() )
			
		ENDIF
		
	NEXT
	
	
	
	/*
	If Len(aSelCid) > 0
	
	For xx := 1 To Len(aSelCid)
	
	For yy := 1 To Len(aSelCid[xx,2])
	
	DbSelectArea('ZF6')
	DbGoTo(aSelCid[xx,2][yy])
	
	RecLock('ZF6',.F.)
	ZF6->ZF6_SELECA := M->ZF9_CODSEL
	MsUnLock()
	
	Next
	Next
	EndIf
	*/
	
	End Transaction
	
	****************************************
	//Inclus„o quando a SeleÁ„o È por Estado
	****************************************
ElseIf nOpcx==4
	
	****************************
	//Para gravaÁ„o do cabeÁalho
	****************************
	Begin Transaction
	DbSelectArea("ZF9")
	Reclock("ZF9",(nOpcx==3 .or. nOpcx==4)  )
	For nCntFor := 1 to fCount() //-- fCount() Retorna qtde de campos de uma Tabela
		//-- Fieldput()  - Grava o conteudo no campo
		//-- FiledName() - Reotorna o nome do campo
		Fieldput(nCntFor,M->&(Fieldname(nCntFor)))
	Next
	ZF9->ZF9_FILIAL	:= xFilial("ZF9")
	MsUnlock()
	
	For ni:= 1 to Len(aCols)
		
		nQtdSel 	:= aCols[ni,4] //Quantidade Selecionada para o Estado
		nQtdAtend	:= 0			//Quantidade Atendida pelo Estado
		
		
		///GRAVACAO DA CDC
		If nQtdSel > 0
		                  
			// Soma as Quantidades Disponiveis por UF + Municipio
			cQuery := "SELECT ZK2_NUM,ZK2_SEQ,ZK2_QUANT,ZK2_SALDO, ZK2.R_E_C_N_O_ AS TB_RECNO " //SUM(ZF6_QTDE) TB_QTDE "
			cQuery += "FROM " + RetSqlName('ZK2') + " ZK2, "+ RetSqlName('ZK1') + " ZK1 "
			cQuery += "WHERE  ZK2_FILIAL      = '" + xFilial("ZK2")     	+ "' "
			cQuery += " AND   ZK2_UF          = '" + ACOLS[NI,1]         + "' "
			cQuery += " AND   ZK2_SALDO       > 0 "                                 
			
			cQuery += " AND   ZK2_DTCERT     >= '"+ DTOS(M->ZF9_DTDE ) + "' "    ///
			
			cQuery += " AND   ZK2_DTCERT     <= '"+ DTOS(M->ZF9_DTATE) + "' "
			cQuery += " AND   ZK1_FILIAL      = '" + xFilial("ZK1")   	+ "' "
			cQuery += " AND   ZK1_NUM         = ZK2_NUM "
			cQuery += " AND   ZK1_STATUS      = 'E' "
			cQuery += " AND   ZK2.D_E_L_E_T_ <> '*' "
			cQuery += " AND   ZK1.D_E_L_E_T_ <> '*' "
			cQuery += "ORDER BY ZK2_FILIAL, ZK2_NUM , ZK2_SEQ "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
			DbSelectArea('TRB01')
			DbGoTop()
			DO WHILE !EOF('TRB01')
				
				nSaldo   := TRB01->ZK2_Saldo
				nQtAtend := 0
				
				DbSelectArea("ZK2")
				DbGoTo(TRB01->TB_RECNO)
				
				//Se o saldo no registro for maior ou igual que a selecionada...
				IF ZK2->ZK2_SALDO >= nQtdSel .And. nQtdSel > 0
				
					//Abato a quantidade selecionada do saldo da coleta...
					RECLOCK("ZK2",.F.)
					ZK2->ZK2_SALDO 	:= ZK2->ZK2_SALDO - nQtdSel
					ZK2->ZK2_CODSEL := M->ZF9_CODSEL
					MSUNLOCK()
					
					nQtAtend := nQtdSel
					
					//Se o saldo no registro for menor que a selecionada...
				ELSEIF ZK2->ZK2_SALDO < nQtdSel .And. nQtdSel > 0
				
					//Marco o saldo como zero e abato o valor da Qtd Selecionada...
					RECLOCK("ZK2",.F.)
					ZK2->ZK2_SALDO 	:= 0
					ZK2->ZK2_CODSEL := M->ZF9_CODSEL
					MSUNLOCK()
					
					nQtAtend := nSaldo
				
					
				ENDIF
				
				//Diminuo o saldo do nQtdSel...
				nQtdSel  -= nQtAtend

	            If nQtAtend > 0	
					//Gravo a venda no ZF0
					DbSelectArea("ZF0")
					Reclock("ZF0",.T.)
					ZF0->ZF0_FILIAL := xFILIAL("ZF9")
					ZF0->ZF0_CODSEL	:= M->ZF9_CODSEL
					ZF0->ZF0_CODCLI := M->ZF9_CODCLI
					ZF0->ZF0_LOJA	:= M->ZF9_LOJCLI
					ZF0->ZF0_COLETA	:= ""
					ZF0->ZF0_UF		:= ZK2->ZK2_UF
					ZF0->ZF0_CODMUN := ""
					ZF0->ZF0_QTDVEN	:= nQtAtend
					ZF0->ZF0_CDC    := ZK2->ZK2_NUM //CAMPO NOVO
					ZF0->ZF0_CDCSEQ := ZK2->ZK2_SEQ //CAMPO NOVO
					MSUNLOCK()
				EndIf	
				DbSelectArea("TRB01")
				DBSKIP()
			ENDDO
			//Fecho a tabela temp
			TRB01->( DbCloseArea() )
		
		EndIf
		
		
		If nQtdSel > 0		
		
			
			
			
			
			// Soma as Quantidades Disponiveis por UF + Municipio
			cQuery := "SELECT ZF6_CODMUN, ZF6_QTDE, ZF6_NOMMUN, ZF6_SALDO, ZF6.R_E_C_N_O_ AS TB_RECNO " //SUM(ZF6_QTDE) TB_QTDE "
			cQuery += "FROM " + RetSqlName('ZF6') + " ZF6, "+ RetSqlName('ZF5') + " ZF5 "
			cQuery += "WHERE ZF6_FILIAL       = '" + xFilial("ZF6")     	+ "' "
			cQuery += " AND   ZF6_UF          = '" + ALLTRIM(aCols[ni,1])+ "' "
			cQuery += " AND   ZF6_STATUS      = 'S' "
			cQuery += " AND   ZF6_SALDO       > 0   "
			cQuery += " AND   ZF5_FILIAL      = '" + xFilial("ZF5")   	+ "' "
			cQuery += " AND   ZF5_COLETA      = ZF6_COLETA "
			
			cQuery += " AND   ZF5_DTSAID     >= '"+ DTOS(M->ZF9_DTDE ) + "' "   ///
						
			cQuery += " AND   ZF5_DTSAID     <= '"+ DTOS(M->ZF9_DTATE) + "' "      
			cQuery += " AND   ZF6.D_E_L_E_T_ <> '*' "
			cQuery += " AND   ZF5.D_E_L_E_T_ <> '*' "
			cQuery += "ORDER BY ZF6_FILIAL, ZF6_CODMUN "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
			DbSelectArea('TRB01')
			DbGoTop()
			DO WHILE !EOF('TRB01')
			 
				nSALDO := TRB01->ZF6_SALDO
				
				//Se houver quantidade a ser atendida
				If nQtdSel > 0
					
					DbSelectArea("ZF6")
					DbGoTo(TRB01->TB_RECNO)
					//Se o saldo no registro for maior ou igual que a selecionada...
					IF ZF6->ZF6_SALDO >= nQtdSel
						//Abato a quantidade selecionada do saldo da coleta...
						RECLOCK("ZF6",.F.)
						ZF6->ZF6_SALDO 	:= ZF6->ZF6_SALDO - nQtdSel
						ZF6->ZF6_SELECA := M->ZF9_CODSEL
						MSUNLOCK()
						
						//Gravo a venda no ZF0
						DbSelectArea("ZF0")
						Reclock("ZF0",.T.)
						ZF0->ZF0_FILIAL := xFILIAL("ZF9")
						ZF0->ZF0_CODSEL	:= M->ZF9_CODSEL
						ZF0->ZF0_CODCLI := M->ZF9_CODCLI
						ZF0->ZF0_LOJA	:= M->ZF9_LOJCLI
						ZF0->ZF0_COLETA	:= ZF6->ZF6_COLETA
						ZF0->ZF0_UF		:= ZF6->ZF6_UF
						ZF0->ZF0_CODMUN := ZF6->ZF6_CODMUN
						ZF0->ZF0_QTDVEN	:= nQtdSel
						ZF0->ZF0_CERTIF := ZF6->ZF6_CERTIF
						MSUNLOCK()
						
						//...e diminuo o saldo do nQtdSel...
						nQtdSel -= nQtdSel //- nSaldo
						
						//Se o saldo no registro for menor que a selecionada...
					ELSEIF ZF6->ZF6_SALDO < nQtdSel
						//Marco o saldo como zero e abato o valor da Qtd Selecionada...
						RECLOCK("ZF6",.F.)
						ZF6->ZF6_SALDO 	:= 0
						ZF6->ZF6_SELECA := M->ZF9_CODSEL
						MSUNLOCK()
						
						//Gravo a venda no ZF0
						DbSelectArea("ZF0")
						Reclock("ZF0",.T.)
						ZF0->ZF0_FILIAL := xFILIAL("ZF9")
						ZF0->ZF0_CODSEL	:= M->ZF9_CODSEL
						ZF0->ZF0_CODCLI	:= M->ZF9_CODCLI
						ZF0->ZF0_LOJA	:= M->ZF9_LOJCLI
						ZF0->ZF0_COLETA	:= ZF6->ZF6_COLETA
						ZF0->ZF0_UF		:= ZF6->ZF6_UF
						ZF0->ZF0_CODMUN := ZF6->ZF6_CODMUN
						ZF0->ZF0_QTDVEN	:= nSaldo
						ZF0->ZF0_CERTIF := ZF6->ZF6_CERTIF
						MSUNLOCK()
						
						nQtdSel := nQtdSel - nSaldo
						
					ENDIF
				ENDIF
				
				DbSelectArea("TRB01")
				DBSKIP()
			ENDDO
			
			//Fecho a tabela temp
			TRB01->( DbCloseArea() )
	   eNDif		
		
	NEXT
	End Transaction
EndIf


RESTAREA(aAREA)

Return NIL

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

User Function VIS_IPSF120(nOpcx)

Local lRet := .T.
Local cNomESt := ""


IF !EMPTY(M->ZF9_UF) //VENDA POR ESTADO
	
	// Soma as Quantidades Disponiveis por UF + Municipio
	/*
	cQuery := "SELECT ZF6_CODMUN, ZF6_NOMMUN, SUM(ZF6_QTDE) TB_QTDE "
	cQuery += "FROM " + RetSqlName('ZF6') + " ZF6 "
	cQuery += "WHERE ZF6_FILIAL      = '" + xFilial("ZF6")     + "' "
	cQuery += "AND   ZF6_UF          = '" + M->ZF9_UF          + "' "
	cQuery += "AND   ZF6_DATA       >= '" + DTOS(M->ZF9_DTDE)  + "' "
	cQuery += "AND   ZF6_DATA       <= '" + DTOS(M->ZF9_DTATE) + "' "
	cQuery += "AND   ZF6_STATUS      = 'S' "
	cQuery += "AND   ZF6_SELECA      = '" + M->ZF9_CODSEL      + "' "
	cQuery += "AND   ZF6.D_E_L_E_T_ <> '*' "
	cQuery += "GROUP BY ZF6_FILIAL, ZF6_CODMUN, ZF6_NOMMUN "
	cQuery += "ORDER BY ZF6_FILIAL, ZF6_NOMMUN "
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
	DbSelectArea('TRB01')
	DbGoTop()
	*/
	//Soma as Quantidades Disponiveis por UF
	cQuery := " SELECT ZF0_CODMUN, SUM(ZF0_QTDVEN) TB_QTDE "
	cQueryG := " GROUP BY ZF0_CODMUN
	
ELSE
	//Soma as Quantidades Disponiveis por UF
	cQuery := " SELECT ZF0_UF, SUM(ZF0_QTDVEN) TB_QTDE "
	cQueryG := " GROUP BY ZF0_UF"
EndIf

cQuery += " FROM " + RetSqlName('ZF0') + " ZF0 "
cQuery += " WHERE ZF0_CODSEL      = '" + M->ZF9_CODSEL      + "' "
cQuery += "  AND ZF0.D_E_L_E_T_ <> '*' "
cQuery += cQueryG
// cQuery := ChangeQuery(cQuery)
dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
DbSelectArea('TRB01')
DbGoTop()

aCols      := Array(0)
nCidades   := 0
nQtdeTotal := 0

IF !EMPTY(M->ZF9_UF)
	Do While !Eof()
		
		cNomMun := POSICIONE("ZF3",1,xFILIAL("ZF3")+TRB01->ZF0_CODMUN ,"ZF3_DESCMU" )
		AAdd(aCols,{ TRB01->ZF0_CODMUN , cNomMun , TRB01->TB_QTDE, TRB01->TB_QTDE, "", .F. })
		nCidades++
		nQtdeTotal += TRB01->TB_QTDE
		DbSkip()
	EndDo
	
ELSE
	Do While !Eof()
		cNomEst := POSICIONE("SX5",1,xFILIAL("SX5")+"12"+TRB01->ZF0_UF ,"X5_DESCRI")
		AAdd(aCols,{ TRB01->ZF0_UF , cNomEst , TRB01->TB_QTDE, TRB01->TB_QTDE, "", .F. })
		nCidades++
		nQtdeTotal += TRB01->TB_QTDE
		DbSkip()
	EndDo
ENDIF


DbCloseArea()

Return(lRet)

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

User Function INC_IPSF120()

Local lRet := .T.
aAreaOld := GetArea()

***********************
//SeleÁ„o por Municipio
***********************
If nOpcMenu == 3
	
	// Soma as Quantidades Disponiveis por UF + Municipio
	cQuery := "SELECT ZF6_CODMUN, ZF6_SALDO, ZF6_NOMMUN, ZF6.R_E_C_N_O_ AS TB_RECNO " //SUM(ZF6_QTDE) TB_QTDE "
	cQuery += "FROM " + RetSqlName('ZF6') + " ZF6, "+ RetSqlName('ZF5') + " ZF5 "
	CQuery += "WHERE ZF6_FILIAL       = '" + xFilial("ZF6")     + "' "
	cQuery += " AND   ZF6_UF          = '" + M->ZF9_UF          + "' "
	cQuery += " AND   ZF6_STATUS      = 'S' "
	cQuery += " AND   ZF6_SALDO       > 0  "
	cQuery += " AND   ZF5_FILIAL      = '" + xFilial("ZF5")   	+ "' "
	cQuery += " AND   ZF5_COLETA      = ZF6_COLETA "
	
	cQuery += " AND   ZF5_DTSAID     >= '"+ DTOS(M->ZF9_DTDE ) + "' "   ///
	
	cQuery += " AND   ZF5_DTSAID     <= '"+ DTOS(M->ZF9_DTATE) + "' "
	cQuery += " AND   ZF6.D_E_L_E_T_ <> '*' "
	cQuery += " AND   ZF5.D_E_L_E_T_ <> '*' "
	cQuery += "ORDER BY ZF6_FILIAL, ZF6_CODMUN "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
	DbSelectArea('TRB01')
	DbGoTop()
	
	aCols := Array(0)
	nCidAux  := 0
	nQtdeCid := 0
	nQtdeAux := 0
	lGeral   := If(M->ZF9_TPSEL="2",.T.,.F.)
	
	If !Eof()
		cCodAnt := TRB01->ZF6_CODMUN
		cNomMun := TRB01->ZF6_NOMMUN
		If lGeral
			AAdd( aSelCid , { TRB01->ZF6_CODMUN , {} } )
		EndIf
		Do While !Eof()
			If cCodAnt <> TRB01->ZF6_CODMUN
				AAdd( aCols , { cCodAnt , cNomMun , nQtdeCid, If( lGeral , nQtdeCid , 0 ), "", .F. })
				nCidAux++
				cNomMun  := TRB01->ZF6_NOMMUN
				nQtdeCid := TRB01->ZF6_SALDO
				nQtdeAux := TRB01->ZF6_SALDO
				cCodAnt  := TRB01->ZF6_CODMUN
				If lGeral
					AAdd( aSelCid , { TRB01->ZF6_CODMUN , {} } )
					AAdd( aSelCid[Len(aSelCid)][2] , TRB01->TB_RECNO )
				EndIf
			Else
				If lGeral
					AAdd( aSelCid[Len(aSelCid)][2] , TRB01->TB_RECNO )
				EndIf
				nQtdeCid += TRB01->ZF6_SALDO
				nQtdeAux += TRB01->ZF6_SALDO
			EndIf
			
			DbSkip()
		EndDo
		AAdd( aCols , { cCodAnt , cNomMun , nQtdeCid, If( lGeral , nQtdeCid , 0 ), "", .F. })
	EndIf
	DbCloseArea()
	*********************************************************************
	//Se a opÁ„o for Selecao por MunicÌpio, o Estado n„o È obrigatÛrio!!!
	*********************************************************************
ELSEIF nOpcMenu == 4
	IF ALLTRIM(M->ZF9_UF) <> ""
		Alert("Para este tipo de seleÁ„o o campo ESTADO n„o deve ser informado.")
		Return(.F.)
	ENDIF
ENDIF



n := 1

If	M->ZF9_TPSEL = "2"
	nCidades    := nCidAux
	nQtdeTotal  := nQtdeAux
	M->ZF9_QTDE := nQtdeAux
EndIf

oSay1:SetText(Transform(nCidades  ,"@E 999"))
oSay2:SetText(Transform(nQtdeTotal,"@E 999,999,999.99"))

oGetD:oBrowse:Refresh()

RestArea(aAreaOld)

Return(lRet)

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

User Function VSELECAO()

aAreaOld := GetArea()

If	M->ZF9_TPSEL = "2"
	RestArea(aAreaOld)
	Return .F.
EndIf

If aCols[n,3] < M->ZZ0_QSELEC
	Iw_MsgBox("Quantidade Selecionada deve ser menor ou igual a DisponÌvel","","INFO")
	RestArea(aAreaOld)
	Return .F.
EndIf

aCols[n,4] := M->ZZ0_QSELEC

nCidAux  := 0
nQtdeAux := 0

For x := 1 To Len(aCols)
	If aCols[x,4] > 0
		nCidAux++
		nQtdeAux += aCols[x,4]
	EndIf
Next

If nQtdeAux > M->ZF9_QTDE
	Iw_MsgBox("Quantidade Selecionada Maior que informada para venda.","","INFO")
	RestArea(aAreaOld)
	Return .F.
EndIf

/*
If( Select("TRB01") != 0 )
DbSelectArea("TRB01")
DbCloseArea()
EndIf

// Soma as Quantidades Disponiveis por UF + Municipio
cQuery := "SELECT ZF6_CODMUN, ZF6_NOMMUN, ZF6_CERTIF, ZF6_QTDE, ZF6_NOMFOR, R_E_C_N_O_ "
cQuery += "FROM " + RetSqlName('ZF6') + " ZF6 "
cQuery += "WHERE ZF6_FILIAL      = '" + xFilial("ZF6")     + "' "
cQuery += "AND   ZF6_UF          = '" + M->ZF9_UF          + "' "
cQuery += "AND   ZF6_CODMUN      = '" + aCols[n,1]         + "' "
cQuery += "AND   ZF6_DATA       >= '" + DTOS(M->ZF9_DTDE)  + "' "
cQuery += "AND   ZF6_DATA       <= '" + DTOS(M->ZF9_DTATE) + "' "
cQuery += "AND   ZF6_STATUS      = 'S' "
cQuery += "AND   ZF6_SELECA      = '' "
cQuery += "AND   ZF6.D_E_L_E_T_ <> '*' "
MemoWrite("IPSF120.SQL",cQuery)
//cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
DbSelectArea('TRB01')
DbGoTop()

nTotCidade := 0

aAux := {}

Do While !Eof()
nTotCidade += TRB01->ZF6_QTDE
If nTotCidade > aCols[n,4]
nTotCidade -= TRB01->ZF6_QTDE
AAdd(aAux,{.F., TRB01->ZF6_CERTIF, TRB01->ZF6_QTDE, "", TRB01->ZF6_NOMFOR, TRB01->R_E_C_N_O_ } )
Else
AAdd(aAux,{.T., TRB01->ZF6_CERTIF, TRB01->ZF6_QTDE, "", TRB01->ZF6_NOMFOR, TRB01->R_E_C_N_O_ } )
EndIf
DbSkip()
EndDo

If( Select("TRB01") != 0 )
DbSelectArea("TRB01")
DbCloseArea()
EndIf

If nTotCidade <> aCols[n,4]
aAux := fSelManual(aAux)
nQtdeSel := 0
nPosCid := Ascan( aSelCid, { |x| x[1] == aCols[n,1] } )
If nPosCid > 0
aSelCid[nPosCid,2] := {}
Else
AAdd( aSelCid , { aCols[n,1] , {} } )
EndIf
For nx := 1 To Len(aAux)
If aAux[nx,1]
nQtdeSel += aAux[nx,3]
AAdd( aSelCid[Len(aSelCid),2] , aAux[nx,6] )
EndIf
Next
aCols[n,4]    := nQtdeSel
M->ZZ0_QSELEC := nQtdeSel
EndIf

*/

nCidAux  := 0
nQtdeAux := 0

For x := 1 To Len(aCols)
	If aCols[x,4] > 0
		nCidAux++
		nQtdeAux += aCols[x,4]
	EndIf
Next

nCidades   := nCidAux
nQtdeTotal := nQtdeAux

oSay1:SetText(Transform(nCidades  ,"@E 999"))
oSay2:SetText(Transform(nQtdeTotal,"@E 999,999,999.99"))

RestArea(aAreaOld)

Return .T.

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

Static Function fSelManual(aAux)

Local 	oDlgAlt
Local 	cVar     := ""
Local 	cTitulo  := "SeleÁ„o Certificados por Cidade"
Local 	oChk1
Local 	oChk2
Local 	nOrdem
Private oOk   := LoadBitmap( GetResources(), "CHECKED" )
Private oNo   := LoadBitmap( GetResources(), "UNCHECKED" )
Private	lSel  := .T.
Private	aList := aClone(aAux)
Private lChk1 := .F.
Private lChk2 := .F.
Private oLbx

Define MsDialog oDlgAlt Title cTitulo From 0,0 To 560,700 Pixel of oMainWnd

@ 255,010 	Button "Inverte SeleÁ„o"       Size 060,15 Of oDlgAlt Pixel Action(Inverte2())
@ 255,080 	Button "Seleciona/Deseleciona";
+ Chr(13) + Chr(10) + "Todos"  Size 060,15 Of oDlgAlt Pixel Action(MarcaTodos())
@ 255,190 	Button "Ok"                    Size 060,15 Of oDlgAlt Pixel Action(lOk:=.T.,oDlgAlt:End())
@ 255,260 	Button "Cancela"               Size 060,15 Of oDlgAlt Pixel Action(oDlgAlt:End())

@ 010,010 	ListBox oLbx;
Fields 	Header "","Certificado", "Qtde","Forncedor","";
Size 	330,220;
Of 		oDlgAlt;
On 		DblClick(Troca(oLbx:nAt));
Pixel

oLbx:SetArray( aList )
oLbx:Align := 3

oLbx:bLine := {|| {	      Iif(aList[oLbx:nAt,01],oOk,oNo),;
aList[oLbx:nAt,02],;
TransForm(aList[oLbx:nAt,03],"@E 999,999,999.99"),;
aList[oLbx:nAt,05],;
aList[oLbx:nAt,04]	}}

Activate MsDialog oDlgAlt Centered

Return(aList)

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

Static Function Troca(nIt)

aList[nIt,1] := !aList[nIt,1]

Return()

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

Static Function Inverte2()

For i := 1 To Len(aList)
	aList[i,1] := !aList[i,1]
Next

Return
/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

Static Function MarcaTodos()

For i := 1 To Len(aList)
	aList[i,1] := lSel
Next

lSel := !lSel

Return

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/
