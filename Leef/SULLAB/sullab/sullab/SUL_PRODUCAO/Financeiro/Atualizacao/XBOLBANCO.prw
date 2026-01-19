#include 'protheus.ch'

/*/{Protheus.doc} XBOLBANCO
//Controle para selecao banco apra geracoes dos boleto automaticos - geracao danfe.
@author celso.junior
@since 07/06/2019
@version 1.0
@type function
/*/
User Function XBOLBANCO()

	Private _aRetun := {}
	Private oBrw
	Private aHead		:= {}
	Private cCadastro	:= "ZE8"
	Private aRotina     := { }
	Private cFiltro   := ""
	
	Private _cSX3 		:= GetNextAlias()


	AADD(aRotina, { "Pesquisar"	, "AxPesqui"  	    , 0, 1 })
	AADD(aRotina, { "Visualizar", "AxVisual"  	 	, 0, 2 })
	//AADD(aRotina, { "Incluir"   , "AxInclui"     	, 0, 3 }) 
	AADD(aRotina, { "Alterar"   , "axaltera"     , 0, 4 }) 
	//AADD(aRotina, { "Excluir"   , "AxDeleta"     , 0, 5 })


	oBrw := FWMBrowse():New()

	/*DbSelectArea("SX3")
	dbsetorder(1)
	DbSeek("ZE8")
	While SX3->(!Eof()).And.(SX3->X3_ARQUIVO == cCadastro)

		If X3USO(X3_USADO)
			Aadd(aHead,{ AllTrim(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO, X3_DECIMAL,"AllwaysTrue()",X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		Endif

		SX3->(dbSkip())

	EndDo*/
	
	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
	lOpen := Select(_cSX3) > 0
	If (lOpen)
		dbSelectArea(_cSX3)
		(_cSX3)->(dbSetOrder(1))
		(_cSX3)->(dbSeek(cCadastro))
		While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == cCadastro )
			if X3USO(&("(_cSX3)->X3_USADO"))
				Aadd(aHead,{ AllTrim(&("(_cSX3)->X3_TITULO")), &("(_cSX3)->X3_CAMPO"), &("(_cSX3)->X3_PICTURE"),&("(_cSX3)->X3_TAMANHO"), &("(_cSX3)->X3_DECIMAL"),;
				"AllwaysTrue()",&("(_cSX3)->X3_USADO"), &("(_cSX3)->X3_TIPO"), &("(_cSX3)->X3_ARQUIVO, X3_CONTEXT") } )
			endif
			(_cSX3)->(DBSkip())
		EndDo
	Endif

	(_cSX3)->(dbCloseArea())
	

	dbSelectArea("ZE8")
	dbgotop()

	oBrw:SetAlias("ZE8")
	oBrw:SetFields(aHead)
	oBrw:SetDescription("# Banco para gerações de boletos automáticos - DANFE")
	oBrw:Activate()


Return()


User Function xAltera()

	_nRet := AxAltera("ZE8" ,ZE8->(Recno()),4)  

	If _nRet == 1 // Usuario confirmou

		M->ZE8_DATA := dDataBase
		M->ZE8_USER := cUserName  
		M->ZE8_HORA := Left(Time(),5)

	Endif

Return()

