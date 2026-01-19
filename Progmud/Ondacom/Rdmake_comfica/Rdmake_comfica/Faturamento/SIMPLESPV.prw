#include 'protheus.ch'
#include 'parmtype.ch'
#include "FWMVCDEF.CH"
#include "TopConn.ch"
#Include "PRTOPDEF.CH"

/*/{Protheus.doc} SIMPLESPV 
Função que apresenta a tela de Pedido de Vendas de forma Simplificada.
Author: Cleiton Costa
Since : 20/02/2025 
Gerar tabelas custom e dar Reclock na ZZH e ZZI (ZZH e ZZI)
/*/
User Function SIMPLESPV()
	Local aArea     := GetArea()
	Local aButtons  := {}
	Local lRet      := .T.
	//Local cFiltro   := ""

	Private oBrowse := FwMBrowse():New()

	///Executa operação de inclusão
		While lRet
			aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., 'Confirmar' }, { .T., 'Fechar' }, { .T., Nil }, { .F., Nil }, { .F., Nil }, { .F., Nil }, { .F., Nil }, { .F., Nil } }
			if (FWExecView( "INCLUIR", 'VIEWDEF.SIMPLESPV', 3,, { | u | .T. },,, aButtons ) == 1)
				lRet := .F.
			Else
				if !(MsgNoYes("Deseja incluir outro Pré-Pedido de Venda?","Atenção"))
					lRet := .F.
				Endif
			Endif
		EndDo

	/*/
	//Configuração de Tabela e Menu
		oBrowse:SetAlias('ZZH') 
		oBrowse:SetMenuDef('SIMPLESPV')

	//Descrição, Filtro e Atualização da Tela
		oBrowse:SetDescripton("Pré-Pedido de Venda")
		oBrowse:SetFilterDefault(cFiltro)
		oBrowse:Refresh()
	
	///Legenda
		//oBrowse:AddLegend( "ZZH_XROTINA = '1' .And. Empty(ZZH_LIBEROK).And.Empty(ZZH_NOTA) .And. Empty(ZZH_BLQ)",  'PINK'        ,    'Pré-Pedido de Venda'       ) //Pré-Pedido de Venda    
		//oBrowse:AddLegend( "Empty(ZZH_LIBEROK).And.Empty(ZZH_NOTA) .And. Empty(ZZH_BLQ)"  ,  'ENABLE'      ,    'Pedido em Aberto'          ) //Pedido em Aberto    
		//oBrowse:AddLegend( "!Empty(ZZH_NOTA).Or.ZZH_LIBEROK=='E' .And. Empty(ZZH_BLQ)"    ,  'DISABLE'     ,    'Pedido Encerrado'          ) //Pedido Encerrado
		//oBrowse:AddLegend( "!Empty(ZZH_LIBEROK).And.Empty(ZZH_NOTA).And. Empty(ZZH_BLQ)"  ,  'BR_AMARELO'  ,    'Pedido Liberado'           ) //Pedido Liberado
		//oBrowse:AddLegend( "ZZH_BLQ == '1'"                                               ,  'BR_AZUL'     ,    'Pedido Bloquedo por regra' ) //Pedido Bloquedo por regra
		//oBrowse:AddLegend( "ZZH_BLQ == '2'"                                               ,  'BR_LARANJA'  ,    'Pedido Bloquedo por verba' ) //Pedido Bloquedo por verba	
	
	//Desabilita os Detalhes da parte inferior do Browse
		oBrowse:DisableDetails()

	//Ativa o Browse
		oBrowse:Activate()
	/*/

	RestArea(aArea)
	
Return()



  ///////////////
 /// MENUDEF ///
///////////////
Static Function MenuDef()

	Local aRotina := {}

	///Opções de Ação do Menu
		//ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SIMPLESPV'  OPERATION 2 ACCESS 0
		ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SIMPLESPV'  OPERATION 3 ACCESS 0
		//ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SIMPLESPV'  OPERATION 4 ACCESS 0
		//ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SIMPLESPV'  OPERATION 5 ACCESS 0

Return aRotina


  ////////////////
 /// ModelDef ///
////////////////
Static Function ModelDef()

	Local oModel    := Nil
	Local oStPai    := FWFormStruct(1,'ZZH', /*bAvalCampo*/, /*lViewUsado*/) //Retorna a Estrutura do Alias passado como Parametro (1=Model,2=View)
	Local oStFilho  := FWFormStruct(1,'ZZI', /*bAvalCampo*/, /*lViewUsado*/) //Retorna a Estrutura do Alias passado como Parametro (1=Model,2=View)

	//Instancia do Objeto de Modelo de Dados
		oModel := MpFormModel():New('MDSIMPLESPV',,{|oModel| TudoOK(oModel)},)
		oModel:AddFields('PAI_SIMPLESPV', /*cOwner*/   , oStPai,)
		oModel:AddGrid('FILHO_SIMPLESPV', 'PAI_SIMPLESPV', oStFilho,)
	
	//Fazendo o relacionamento entre o Pai e Filho
		oModel:SetRelation('FILHO_SIMPLESPV', {{'ZZI_FILIAL', 'ZZH_FILIAL'}, {'ZZI_NUM', 'ZZH_NUM'}})

	//Definindo Chave Primaria
		oModel:SetPrimaryKey({})

	//Setando as descrições
		oModel:SetDescription("Pré-Pedido de Venda")
		oModel:GetModel('PAI_SIMPLESPV'):SetDescription('Cabeçalho Pré-Pedido de Vendas')
		oModel:GetModel('FILHO_SIMPLESPV'):SetDescription('Itens Pré-Pedido de Vendas')

	///Validar ZZH
		oStPai:SetProperty( "ZZH_TIPO" 	 , MODEL_FIELD_VALID, {|| Pertence("NCIPDB").and.A410Limpa()		   			})
		oStPai:SetProperty( "ZZH_CLIENT" , MODEL_FIELD_VALID, {|| VldCliLoj(oModel) /*A410Cli().And.A410ReCalc()*/		})
		oStPai:SetProperty( "ZZH_LOJACL" , MODEL_FIELD_VALID, {|| VldCliLoj(oModel) /*A410Loja().And.A410ReCalc()*/  	})
		oStPai:SetProperty( "ZZH_NATURE" , MODEL_FIELD_VALID, {|| Existcpo("SED") .And. MafisGet("NF_NATUREZA")			})
		oStPai:SetProperty( "ZZH_EMISSA" , MODEL_FIELD_VALID, {|| MaVldTabPrc(M->ZZH_TABELA,M->ZZH_CONDPAG,,M->ZZH_EMISSAO)})
		oStPai:SetProperty( "ZZH_TIPOCL" , MODEL_FIELD_VALID, {|| .T.})
		oStPai:SetProperty( "ZZH_CONDPA" , MODEL_FIELD_VALID, {|| ExistCpo("SE4") .And. A410AcrFin().And. MaVldTabPrc(M->ZZH_TABELA,M->ZZH_CONDPAG,,M->ZZH_EMISSAO).And. A410Recalc()})
		oStPai:SetProperty( "ZZH_ESTPRE" , MODEL_FIELD_VALID, {|| VldEstado(oModel)})
		oStPai:SetProperty( "ZZH_MUNPRE" , MODEL_FIELD_VALID, {|| VldMunic(oModel) })
		oStPai:SetProperty( "ZZH_RECISS" , MODEL_FIELD_VALID, {|| Pertence("12") .And. MaFisGet("NF_RECISS")})
		oStPai:SetProperty( "ZZH_ZZOBS"  , MODEL_FIELD_VALID, {|| .T.})

	///Bloqueia campos
		oStPai:SetProperty("ZZH_NUM"       , MODEL_FIELD_WHEN   , {|| .F.} )
		oStPai:SetProperty("ZZH_TIPO"      , MODEL_FIELD_WHEN   , {|| .F.} )
		oStPai:SetProperty("ZZH_NATURE"    , MODEL_FIELD_WHEN   , {|| .F.} )
		oStPai:SetProperty("ZZH_EMISSA"    , MODEL_FIELD_WHEN   , {|| .F.} )
		oStPai:SetProperty("ZZH_TIPOCL"    , MODEL_FIELD_WHEN   , {|| .F.} )
		oStPai:SetProperty("ZZH_CONDPA"    , MODEL_FIELD_WHEN   , {|| .F.} )
		oStPai:SetProperty("ZZH_RECISS"    , MODEL_FIELD_WHEN	, {|| .F.} )
	
	///Validar ZZI
		oStFilho:SetProperty( "ZZI_ITEM"   , MODEL_FIELD_VALID, {|| .T.                               })
		oStFilho:SetProperty( "ZZI_PRODUT" , MODEL_FIELD_VALID, {|| VldProd(oModel)                   })
		oStFilho:SetProperty( "ZZI_DESCRI" , MODEL_FIELD_VALID, {|| .T.                   			  })
		oStFilho:SetProperty( "ZZI_UM"     , MODEL_FIELD_VALID, {|| .T. /*ExistCpo("SAH")*/	          })
		oStFilho:SetProperty( "ZZI_QTDVEN" , MODEL_FIELD_VALID, {|| VldTot(oModel,"ZZI_QTDVEN")       })
		oStFilho:SetProperty( "ZZI_PRCVEN" , MODEL_FIELD_VALID, {|| VldTot(oModel,"ZZI_PRCVEN")       })
		oStFilho:SetProperty( "ZZI_VALOR"  , MODEL_FIELD_VALID, {|| .T.								  })
		oStFilho:SetProperty( "ZZI_QTDLIB" , MODEL_FIELD_VALID, {|| CalcQtdeLib(oModel,M->ZZI_QTDLIB) }) 
		oStFilho:SetProperty( "ZZI_TES"    , MODEL_FIELD_VALID, {|| VldTES(oModel)	 	   			  })
		oStFilho:SetProperty( "ZZI_CC"     , MODEL_FIELD_VALID, {|| VldCC(oModel)   				  })
		oStFilho:SetProperty( "ZZI_XDESCC" , MODEL_FIELD_VALID, {|| .T.							 	  })
		oStFilho:SetProperty( "ZZI_ITEMCT" , MODEL_FIELD_VALID, {|| VldItmCTA(oModel)				  })
		oStFilho:SetProperty( "ZZI_LOCAL"  , MODEL_FIELD_VALID, {|| VldLocal(oModel)    			  })
		oStFilho:SetProperty( "ZZI_CONTA"  , MODEL_FIELD_VALID, {|| VldCTACON(oModel)      			  })

	//Ações do Modelo
		oModel:SetActivate( {|oModel| SetKey( VK_F12, {||  fAlterar( oModel )}) , SetPreValue(oModel)})
		oModel:SetVldActive( { | oModel | fAlterar( oModel ) } )

Return(oModel)



  ////////////////
 /// ViewDef  ///
////////////////
Static Function ViewDef()

	Local oView         := Nil
	Local oModel        := FWLoadModel('SIMPLESPV')
	Local oStPai        := FWFormStruct(2, 'ZZH')
	Local oStFilho      := FWFormStruct(2, 'ZZI')

	//Criando a View
		oView := FWFormView():New()
		oView :SetModel(oModel)
	
	///Altera a Consulta padrão do Cliente
		//oStPai:SetProperty("ZZH_CLIENT",MVC_VIEW_LOOKUP,{|| "SA1"}) //https://terminaldeinformacao.com/2023/08/07/f3-customizado-em-mvc-ti-responde-068/

	///Remove os campos da Tela de Pré-Pedido de Venda
		//RemoField(oStPai,oStFilho)
	
	//Adicionando os campos do cabeçalho e o grid dos filhos
		oView:AddField('VIEW_PAI' ,oStPai   ,'PAI_SIMPLESPV'  )
		oView:AddGrid('VIEW_FILHO',oStFilho ,'FILHO_SIMPLESPV')

	//Setando o dimensionamento de tamanho
		oView:CreateHorizontalBox('CABEC',60)
		oView:CreateHorizontalBox('GRID' ,40)

	//Amarrando a view com as box
		oView:SetOwnerView('VIEW_PAI'  ,'CABEC')
		oView:SetOwnerView('VIEW_FILHO','GRID' )

		oView:EnableTitleView('VIEW_FILHO'  , 'Itens'     )
		oView:EnableTitleView('VIEW_PAI'    , 'Cabeçalho' )

	//Campo sequencial
		oView:AddIncrementField('VIEW_FILHO', 'ZZI_ITEM')

	//Habilitando título
		oView:SetCloseOnOk({ || .T. })

Return oView



  ////////////////
 /// TudoOK   ///
////////////////
Static Function TudoOK(oModel)

	Local   nOpc       	:= oModel:GetOperation()
	Local   lRetFin    	:= .T.
	Private lMsErroAuto := .F.

	//Se for Inclusão
	If nOpc == 3 
		IncluiPV(oModel)
	EndIf
	
	//Se for Alteração
	If nOpc == 4

	EndIf
	
	//Se for Exclusão
	If nOpc == 5

	EndIf

Return lRetFin



  ////////////////
 /// fAlterar ///
////////////////
Static Function fAlterar( oModel )
	
	Local lRet       := .T.
	Local nOperation := oModel:GetOperation()
	Local aArea      := GetArea()
	Public nOpere    := oModel:GetOperation()

	//Se for Inclusão
		If nOperation == 3

		EndIf

	RestArea(aArea)

Return lRet

/*/{Protheus.doc} CalcQtdeLib
Função que calcula a quantidade liberada 
author : Cleiton Henrique
since  : 25/02/2025
/*/
Static Function CalcQtdeLib(oModel,nQtdLib)
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')

	///Se Qtde Liberada for Maior que Qtde Venda
		if nQtdLib > oModelZZI:GetValue("ZZI_QTDVEN") 
			oModelZZI:LoadValue("ZZI_QTDLIB",oModelZZI:GetValue("ZZI_QTDVEN"))
			MsgAlert("A Quantidade Liberada não pode ser maior que a Quantidade Vendida." ,"Atenção")
		Endif

	///Se for negativo
		if nQtdLib < 0
			oModelZZI:LoadValue("ZZI_QTDLIB",0)
			MsgAlert("A Quantidade Liberada não pode ser menor que Zero." ,"Atenção")
		Endif

Return (.T.)


/*/{Protheus.doc} PESQREC
	@Description  Função que pesquisa o Recno do item
	@type 		  Function
	@author       Cleiton Henrique
	@since        06/04/2024
	@version 	  1.0
	@param        oModel
	@return       nRecno
	@example
	(examples)
	@see (links_or_references)
	/*/
Static Function PESQREC(cTab,oModel)
	Local nRecno  := 0
	Local cQry    := ""
	Local cTabNum := SubStr(cTab,3,1) 
	Local cCampo  := Iif(cTabNum == "6","ZZI_NUM","C9_PEDIDO")

	///Se tabela aberta, fecha tabela
	if Select("TRBREC") > 0 
		TRBREC->(DbCloseArea())
	Endif

	///Seleciona o Recno pelo N° do PV e Item
	cQry := " SELECT R_E_C_N_O_ AS RECNO FROM "+RetSQLName(cTab)+" "
	cQry += " WHERE D_E_L_E_T_='' " 
	cQry += " AND "+cCampo+" = '"+ZZH->ZZH_NUM+"' " 
	cQry += " AND C"+cTabNum+"_ITEM = '"+oModel:GetValue("ZZI_ITEM")+"' " 
	cQry += " ORDER BY C"+cTabNum+"_ITEM "
	cQry := ChangeQuery(cQry)

	TcQuery cQry New Alias "TRBREC"

	While TRBREC->(!Eof())
		nRecno := TRBREC->RECNO
		
		TRBREC->(dbSkip())
	EndDo
	TRBREC->(DbCloseArea())

Return nRecno


/*/RemoField
Função que Remove os campos da Tela de Pré-Pedido de Venda.
Author : Cleiton Costa
Since  : 21/02/2025
/*/
Static Function RemoField(oStPai,oStFilho)

	Local cQuery   		:= ""
	Local aCpoZZH       := { Padr('ZZH_NUM'	    ,10),;
							 Padr('ZZH_TIPO'	,10),;
							 Padr('ZZH_CLIENT'  ,10),;
							 Padr('ZZH_LOJACL'  ,10),;
							 Padr('ZZH_NATURE'  ,10),;
							 Padr('ZZH_EMISSA'  ,10),;
							 Padr('ZZH_TIPOCL'  ,10),;
							 Padr('ZZH_CONDPA'  ,10),;
							 Padr('ZZH_ESTPRE'  ,10),;
							 Padr('ZZH_MUNPRE'  ,10),;
							 Padr('ZZH_RECISS'  ,10) ;
						   }
	Local aCpoZZI       := { Padr('ZZI_ITEM'    ,10),;
							 Padr('ZZI_PRODUT'  ,10),;
							 Padr('ZZI_UM'	    ,10),;
							 Padr('ZZI_QTDVEN'  ,10),;
							 Padr('ZZI_PRCVEN'  ,10),;
							 Padr('ZZI_VALOR'   ,10),;
							 Padr('ZZI_QTDLIB'  ,10),;
							 Padr('ZZI_TES'	    ,10),;
							 Padr('ZZI_CC'      ,10),;
							 Padr('ZZI_XDESCC'  ,10),;
							 Padr('ZZI_ITEMCT'  ,10),;
							 Padr('ZZI_LOCAL'   ,10),;
							 Padr('ZZI_CONTA'   ,10) ;
						   }

	///////////////////////////
	/// Busca Campos da SX3 ///
	///////////////////////////

		///Se tabela estiver aberta, Fecha tabela
		If Select("TRBSX3") > 0
			TRBSX3->(DBCloseArea())
		Endif

		///Pesquisa campos da tabela cTableName
		cQuery := " SELECT X3_CAMPO FROM " +RetSQLName("SX3")+ " "
		cQuery += " WHERE ( X3_ARQUIVO = 'ZZH' "
		cQuery += " OR X3_ARQUIVO = 'ZZI' ) "
		cQuery += " AND D_E_L_E_T_='' "
		//cQuery += " ORDER BY X3_ORDEM "
		cQuery := ChangeQuery(cQuery)

		TcQuery cQuery New Alias "TRBSX3"

		WHILE TRBSX3->(!Eof()) //<== Verifica se encontrou registro
			
			///Verifica se o campo não está no Grupo de Campos da ZZH
			IF !(aScan(aCpoZZH,TRBSX3->X3_CAMPO) > 0) 
				
				///Verifica se o campo não está no Grupo de Campos da ZZI
				IF !(aScan(aCpoZZI,TRBSX3->X3_CAMPO) > 0)
					
					///Verifica se o campo é da Tabela ZZH
					if Substr(TRBSX3->X3_CAMPO,1,2) == "ZZH"
						oStPai:RemoveField(AllTrim(TRBSX3->X3_CAMPO))

					///Verifica se o campo é da Tabela ZZI
					Elseif Substr(TRBSX3->X3_CAMPO,1,2) == "ZZI"
						oStFilho:RemoveField(AllTrim(TRBSX3->X3_CAMPO))

					Endif
				Endif
			Endif
			TRBSX3->(DBSkip())
		EndDo
		TRBSX3->(DBCloseArea())

Return 

/*/SetPreValue
Função que coloca previamente os valores fixados
Author : Cleiton Costa - Multisoluction, A Solução que Voce Precisa! 
Since  : 21/02/2025
/*/
Static Function SetPreValue(oModel)
	
	Local aArea        := GetArea()
	Local lRet         := .T.
	Local nOperation   := oModel:GetOperation()
	Local oModelZZH    := oModel:GetModel('PAI_SIMPLESPV'  )
	Local oModelZZI    := oModel:GetModel('FILHO_SIMPLESPV')
	Local cSC5Num	   := oModelZZH:GetValue("ZZH_NUM")

	//Se for Inclusão
		If nOperation == 3 

			//Valida numeração do Novo Pedido de Venda
				SC5->(DbSetOrder(1))
				While (SC5->(DbSeek(xFilial('SC5') + cSC5Num )))
					//Gerando o Próximo Número 
					cSC5Num := GetSXENum("SC5","C5_NUM")
					ConfirmSX8()
				EndDo

			oModelZZH:LoadValue("ZZH_NUM"    , cSC5Num )
			oModelZZI:LoadValue("ZZI_NUM"    , cSC5Num )
			oModelZZH:LoadValue("ZZH_TIPO"   , "B"     )
			oModelZZH:LoadValue("ZZH_NATURE" , "90103" )
			oModelZZH:LoadValue("ZZH_EMISSA" , Date()  )
			oModelZZH:LoadValue("ZZH_TIPOCL" , "F"     )
			oModelZZH:LoadValue("ZZH_CONDPA" , "025"   )
			oModelZZH:LoadValue("ZZH_RECISS" , "2"     )
		Endif
	
	//Se for Alteração
	if nOperation == 4

	Endif
	
	//Se for Exclusão
	if nOperation == 5

	EndIf	
	
	RestArea(aArea)

Return lRet


/*/VldCliLoj
Função que valida Cliente e loja informado
Author: Cleiton Costa
Since : 24/02/2025 
/*/
Static Function VldCliLoj(oModel)
	Local lRet		 := .T.
	Local oModelZZH  := oModel:GetModel('PAI_SIMPLESPV')

	///Se preencher Cliente e Loja
	if !(Empty(AllTrim(oModelZZH:GetValue("ZZH_CLIENT")))) .And. !(Empty(AllTrim(oModelZZH:GetValue("ZZH_LOJACL"))))

		///Busca Cliente e Loja
		SA2->(DbSetOrder(1))
		SA2->(DbGoTop())
		if !(SA2->(DbSeek( xFilial("SA2") + oModelZZH:GetValue("ZZH_CLIENT") + oModelZZH:GetValue("ZZH_LOJACL") )))
			//MsgAlert("Cliente e Loja não Encontrados!"+Chr(13)+Chr(10)+;
					 //"Favor Verifique o Cliente e Loja Informados."   ,;
					 //"Atenção")
			lRet := .F.
		Endif

	///Se preencher somente Cliente
	Elseif !(Empty(AllTrim(oModelZZH:GetValue("ZZH_CLIENT")))) .And. Empty(AllTrim(oModelZZH:GetValue("ZZH_LOJACL")))

		///Busca Cliente
		SA2->(DbSetOrder(1))
		if !(SA2->(DbSeek( xFilial("SA2") + oModelZZH:GetValue("ZZH_CLIENT") )))
			//MsgAlert("Cliente não Encontrado!"+Chr(13)+Chr(10)+;
					 //"Favor Verifique o Cliente Informado."   ,;
					 //"Atenção")
			lRet := .F.
		Endif
	
	///Se preencher somente Loja
	Elseif Empty(AllTrim(oModelZZH:GetValue("ZZH_CLIENT"))) .And. !(Empty(AllTrim(oModelZZH:GetValue("ZZH_LOJACL"))))

		//MsgAlert("Favor informar um Cliente antes de informar a Loja!","Atenção")
		lRet := .F.
		
	Endif

Return lRet 

/*/VldEstado
Função que valida o Estado digitado
Author: Cleiton Costa
Since : 24/02/2025 
/*/
Static Function VldEstado(oModel)
	Local lRet 		 := .T. 
	Local oModelZZH  := oModel:GetModel('PAI_SIMPLESPV')

	///Valida Estado Digitado
	if !(Empty(AllTrim(oModelZZH:GetValue("ZZH_ESTPRE"))))
		lRet := ExistCpo("SX5","12"+oModelZZH:GetValue("ZZH_ESTPRE"))
	Endif

Return lRet 

/*/VldMunic
Função que valida o Municipio digitado
Author: Cleiton Costa
Since : 24/02/2025 
/*/
Static Function VldMunic(oModel)
	Local lRet 		 := .T. 
	Local oModelZZH  := oModel:GetModel('PAI_SIMPLESPV')
	Public cMunic    := ""

	///Valida Estado Digitado
	if !(Empty(AllTrim(oModelZZH:GetValue("ZZH_ESTPRE")))) .And. !(Empty(AllTrim(oModelZZH:GetValue("ZZH_MUNPRE"))))
		
		///Busca Estado e Municipio
		CC2->(DbSetOrder(1)) 
		if !(CC2->(DbSeek( xFilial("CC2") + oModelZZH:GetValue("ZZH_ESTPRE") + oModelZZH:GetValue("ZZH_MUNPRE") )))
			//MsgAlert("Estado e Municipio não Encontrados!"+Chr(13)+Chr(10)+;
					 //"Favor Verifique o Estado e Municipio Informados."   ,;
					 //"Atenção")
			lRet := .F.
		Else
			cMunic := PadR(CC2->CC2_MUN,TamSx3("C5_DESCMUN")[1])
		Endif

	Elseif Empty(AllTrim(oModelZZH:GetValue("ZZH_ESTPRE"))) .And. !(Empty(AllTrim(oModelZZH:GetValue("ZZH_MUNPRE"))))
		
		//MsgAlert("Favor informar um Estado antes de informar o Municipio!","Atenção")
		lRet := .F.

	Endif

Return lRet 

/*/VldProd
Função que valida o Produto digitado
Author: Cleiton Costa
Since : 24/02/2025 
/*/
Static Function VldProd(oModel)
	Local lRet 		 := .T. 
	Local oModelZZH  := oModel:GetModel('PAI_SIMPLESPV')
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')
	Local cProdut    := oModelZZI:GetValue("ZZI_PRODUT")
	Local cDescProd  := ""
	Local cUm  		 := ""
	Local cCtaContab := ""
	Local cLocal     := ""
	
	if !(Empty(AllTrim(oModelZZI:GetValue("ZZI_PRODUT"))))

		SB1->(DbSetOrder(1))
		if !(SB1->(DbSeek( xFilial("SB1") + PadR( AllTrim(oModelZZI:GetValue("ZZI_PRODUT")),TamSx3("B1_COD")[1]) )))
			//MsgAlert("Produto não Encontrado!"+Chr(13)+Chr(10)+;
					 //"Favor Verifique o Produto Informados."  ,;
					 //"Atenção")			
			lRet := .F.
		Else

			///Verifica se Cliente e Loja está preenchido
			IF !(Empty(AllTrim(oModelZZH:GetValue("ZZH_CLIENT")))) .AND. !(Empty(AllTrim(oModelZZH:GetValue("ZZH_LOJACL")))) 
				
				///Busca Dados do Pedido
				cDescProd  := Posicione("SB1",1,xFilial("SB1") + cProdut,"B1_DESC"  )
				cUm		   := Posicione("SB1",1,xFilial("SB1") + cProdut,"B1_UM"    )
				cCtaContab := Posicione("SB1",1,xFilial("SB1") + cProdut,"B1_CONTA" )
				cLocal     := Posicione("SB1",1,xFilial("SB1") + cProdut,"B1_LOCPAD")

				///Atualiza os campos de Descrição, Unicade e Conta Contabil
				oModelZZI:LoadValue("ZZI_DESCRI", PadR(cDescProd,TamSx3("ZZI_DESCRI")[1]))
				oModelZZI:LoadValue("ZZI_UM"    , cUm	     )
				oModelZZI:LoadValue("ZZI_CONTA" , cCtaContab )
				oModelZZI:LoadValue("ZZI_LOCAL" , cLocal     )

			///Se não preencher Cliente e Loja
			Else
				MsgAlert("Para a inclusão dos produtos, é necessário preencher primeiro o Cliente e Loja.","Atenção")
				lRet := .F.
			Endif
		Endif
	Endif

Return lRet 

/*/VldTot
Função que Calcula e Valida o Valor Total
Author: Cleiton Costa
Since : 24/02/2025 
/*/
Static Function VldTot(oModel,cCampo)
	Local lRet 		 := .T. 
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')
	Local nQtdVen    := oModelZZI:GetValue("ZZI_QTDVEN")
	Local nPrcVen    := oModelZZI:GetValue("ZZI_PRCVEN")
	Local nValTot    := 0

	///Se valida a Quantida Vendida
	if cCampo == "ZZI_QTDVEN" 
		
		///Se Quantidade Vendia, menor que zero
		if !(nQtdVen >= 0)
			lRet:= .F.
		
		Else
			///Se Preço não for negativo
			if nPrcVen >= 0
				nValTot := Round((nQtdVen * nPrcVen),2)
				oModelZZI:LoadValue("ZZI_VALOR",nValTot) //<==Atualiza o valor do Total
			Endif
		Endif

	///Se valida o Preço de Venda
	Elseif cCampo == "ZZI_PRCVEN"
		
		///Se Quantidade Vendia, menor que zero
		if !(nPrcVen >= 0)
			lRet:= .F.

		Else
			///Se Quantidade Vendia não for negativo
			if nQtdVen >= 0
				nValTot := Round((nQtdVen * nPrcVen),2)
				oModelZZI:LoadValue("ZZI_VALOR",nValTot) //<==Atualiza o valor do Total
			Endif
		Endif

	Endif


Return lRet

/*/VldCC
Função que Valida o Centro de Custo
Author: Cleiton Costa
Since : 25/02/2025 
/*/
Static Function VldCC(oModel)
	Local lRet 		 := .T. 
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')
	Local cDescCC    := ""

	CTT->(DbSetOrder(1))
	if !(CTT->(DbSeek( xFilial("CTT") + oModelZZI:GetValue("ZZI_CC") )))
		lRet := .T.
	
	Else
		cDescCC := PadR(CTT->CTT_DESC01,TamSx3("ZZI_XDESCC")[1]) //<== recebe a Descrição do Centro de Custo

		///Atualiza o campo de Descrição Centro de Custo
		oModelZZI:LoadValue("ZZI_XDESCC",cDescCC )
	Endif 

Return lRet 

/*/VldTES
Função que Valida a Tes (Tipo de Entrada e Saida)
Author: Cleiton Costa
Since : 25/02/2025 
/*/
Static Function VldTES(oModel)
	Local lRet 		 := .T. 
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')
	Local cMVEst     := SuperGetMV("MV_ESTADO",.F.,"SP")

	Public cCF       := ""
	Public cSitTrab  := ""

	SF4->(DbSetOrder(1))
	if !(SF4->(DbSeek( xFilial("SF4") + oModelZZI:GetValue("ZZI_TES") ))) .Or. Val(oModelZZI:GetValue("ZZI_TES")) < 500
		lRet := .F.
	Else
		///Regra do MV_ESTADO - CFOP
			IF (cMVEst <> SA2->A2_EST)
				cCF := "6" + SubStr(SF4->F4_CF,2,4)
			Else
				cCF := "5" + SubStr(SF4->F4_CF,2,4)
			Endif

		///Posiciona no Produto antes de trazer a Origem
			SB1->(DbSetOrder(1))
			SB1->(DbGoTop())
			SB1->(DbSeek(xFilial("SB1") + oModelZZI:GetValue("ZZI_PRODUT") ))
			cSitTrab :=	(SB1->B1_ORIGEM + CodSitTri())
	Endif

Return lRet 

/*/VldItmCTA
Função que Valida o Item Conta Contabil
Author: Cleiton Costa
Since : 25/02/2025 
/*/
Static Function VldItmCTA(oModel)
	Local lRet 		 := .T. 
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')

	CTD->(DbSetOrder(1))
	if !(CTD->(DbSeek( xFilial("CTD") + oModelZZI:GetValue("ZZI_ITEMCT") )))
		lRet := .F.
	Endif

Return lRet 

/*/VldLocal
Função que Valida o Armazem 
Author: Cleiton Costa
Since : 25/02/2025 
/*/
Static Function VldLocal(oModel)
	Local lRet 		 := .T. 
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')

	NNR->(DbSetOrder(1))
	if !(NNR->(DbSeek( xFilial("NNR") + oModelZZI:GetValue("ZZI_LOCAL") )))
		lRet := .F.
	Endif

Return lRet 

/*/VldCTACON
Função que Valida a Conta Contabil
Author: Cleiton Costa
Since : 25/02/2025 
/*/
Static Function VldCTACON(oModel)
	Local lRet 		 := .T. 
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')

	CT1->(DbSetOrder(1))
	if !(CT1->(DbSeek( xFilial("CT1") + oModelZZI:GetValue("ZZI_CONTA") )))
		lRet := .F.
	Endif

Return lRet 

/*/IncluiPV
Função que Inclui Pedido de Vendas
Author: Cleiton Costa
Since : 25/02/2025 
/*/
Static Function IncluiPV(oModel)
	Local lRet 		 := .T. 
	Local oModelZZH  := oModel:GetModel('PAI_SIMPLESPV')
	Local oModelZZI  := oModel:GetModel('FILHO_SIMPLESPV')
	Local cMVEst     := SuperGetMV("MV_ESTADO",.F.,"SP")
	Local nI         := 0

	//////////////////
	/// Inclui SC5 ///
	//////////////////

		RecLock("SC5",.T.)
			///Passado pelo Henrique
				SC5->C5_FILIAL	:= xFilial("SC5")
				SC5->C5_NUM		:= oModelZZH:GetValue("ZZH_NUM"   )
				SC5->C5_TIPO	:= oModelZZH:GetValue("ZZH_TIPO"  )
				SC5->C5_CLIENTE	:= oModelZZH:GetValue("ZZH_CLIENT")
				SC5->C5_LOJACLI	:= oModelZZH:GetValue("ZZH_LOJACL")
				SC5->C5_NATUREZ	:= oModelZZH:GetValue("ZZH_NATURE")
				SC5->C5_EMISSAO	:= oModelZZH:GetValue("ZZH_EMISSA")
				SC5->C5_TIPOCLI	:= oModelZZH:GetValue("ZZH_TIPOCL")
				SC5->C5_CONDPAG	:= oModelZZH:GetValue("ZZH_CONDPA")
				SC5->C5_ESTPRES	:= oModelZZH:GetValue("ZZH_ESTPRE")
				SC5->C5_MUNPRES	:= oModelZZH:GetValue("ZZH_MUNPRE")
				SC5->C5_RECISS	:= oModelZZH:GetValue("ZZH_RECISS")
				SC5->C5_ZZOBS	:= oModelZZH:GetValue("ZZH_ZZOBS" )

			///Demais campos 
				SC5->C5_CLIENT	:= oModelZZH:GetValue("ZZH_CLIENT")
				SC5->C5_LOJAENT	:= oModelZZH:GetValue("ZZH_LOJACL")
				SC5->C5_MSBLQL  := "2"
				SC5->C5_MOEDA   :=  1
				SC5->C5_TIPLIB  := "1"
				SC5->C5_TXMOEDA :=  1
				SC5->C5_TPCARGA := "2"
				SC5->C5_GERAWMS := "1"
				SC5->C5_SOLOPC  := "1"
				SC5->C5_DESCMUN := cMunic
				SC5->C5_SLENVT  := "2"
				SC5->C5_RET20G  := "N"
				SC5->C5_XROTINA := "1"
		SC5->(MsUnlock())

	//////////////////
	/// Inclui SC6 ///
	//////////////////

		For nI := 1 To oModelZZI:Length()
			oModelZZI:GoLine(nI)
			If !oModelZZI:IsDeleted()
				RecLock("SC6",.T.)
					///Passado pelo Henrique
						SC6->C6_FILIAL	:= xFilial("SC6")
						SC6->C6_NUM		:= oModelZZI:GetValue("ZZI_NUM"   )
						SC6->C6_ITEM 	:= oModelZZI:GetValue("ZZI_ITEM"  )
						SC6->C6_PRODUTO	:= oModelZZI:GetValue("ZZI_PRODUT")
						SC6->C6_DESCRI	:= oModelZZI:GetValue("ZZI_DESCRI")
						SC6->C6_UM		:= oModelZZI:GetValue("ZZI_UM"    )
						SC6->C6_QTDVEN	:= oModelZZI:GetValue("ZZI_QTDVEN")
						SC6->C6_PRCVEN	:= oModelZZI:GetValue("ZZI_PRCVEN") 
						SC6->C6_VALOR	:= oModelZZI:GetValue("ZZI_VALOR" )
						SC6->C6_QTDLIB	:= oModelZZI:GetValue("ZZI_QTDLIB")
						SC6->C6_TES		:= oModelZZI:GetValue("ZZI_TES"   )
						SC6->C6_CC		:= oModelZZI:GetValue("ZZI_CC"    )
						//SC6->C6_XDESCCC := oModelZZI:GetValue("ZZI_XDESCC")
						SC6->C6_ITEMCTA := oModelZZI:GetValue("ZZI_ITEMCT")
						SC6->C6_LOCAL	:= oModelZZI:GetValue("ZZI_LOCAL" )
						SC6->C6_CONTA	:= oModelZZI:GetValue("ZZI_CONTA" )
					
					///Demais campos 

						///Busca Dados da Tabela de TES
							SF4->(DbSetOrder(1))
							if SF4->(DbSeek( xFilial("SF4") + oModelZZI:GetValue("ZZI_TES") ))
								
								///Regra do MV_ESTADO - CFOP
									IF (cMVEst <> SA2->A2_EST)
										cCF := "6" + SubStr(SF4->F4_CF,2,4)
									Else
										cCF := "5" + SubStr(SF4->F4_CF,2,4) 
									Endif

								///Posiciona no Produto antes de trazer a Origem
									SB1->(DbSetOrder(1))
									SB1->(DbGoTop())
									SB1->(DbSeek(xFilial("SB1") + oModelZZI:GetValue("ZZI_PRODUT") ))
									cSitTrab :=	(SB1->B1_ORIGEM + CodSitTri())
							Endif

						SC6->C6_CF      := cCF
						SC6->C6_CLI     := oModelZZH:GetValue("ZZH_CLIENT")
						SC6->C6_LOJA    := oModelZZH:GetValue("ZZH_LOJACL")
						SC6->C6_ENTREG  := dDataBase
						SC6->C6_CLASFIS := cSitTrab
						SC6->C6_TPOP	:= "F"
						SC6->C6_SUGENTR := dDataBase
						SC6->C6_RATEIO  := "2"
						SC6->C6_TPPROD  := "1"
						SC6->C6_INTROT  := "1"
						SC6->C6_XDTIMPV := dDataBase
				SC6->(MsUnlock())
			Endif
		Next nI

	ConfirmSX8() //<== Confirma Numeração
	
Return lRet
