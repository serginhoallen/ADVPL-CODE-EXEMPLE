//Irei incluir algumas bibliotecas
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'TOPCONN.CH'

User Function UTC102EST()
	f_TRB()
Return(.T.)

Static Function f_TRB()
	//Declarar variáveis locais
	Local oColumn
	Local aCampos  := {}
	Local aColumns  := {}
	Local cArqTrb
	Local cIndice1, cIndice2, cIndice3,cIndice4 := ""
	Local nX
	Local nCont:=0

	Local lMarcar    := .F.
	Local aSeek   := {}
	Local aFieFilter:={}
	Local cQuery:=""

	Local cEmp:=FWCodEmp()
	Local _cFilial:=FWCodFil()
	//Declarar variáveis privadas
	Private oBrowse   := Nil
	Private cCadastro   := ""
	Private aRotina     := Menudef() //Se for criar menus via MenuDef
	Private _cServInt:=""
	//Criar a tabela temporária
	AAdd(aCampos,{"TR_OK"    ,"C",002,0}) //Este campo será usado para marcar/desmarcar
	AAdd(aCampos,{"TR_ST"    ,"C",001,0})
	AAdd(aCampos,{"TR_FILIAL"    ,"C",004,0})
	AAdd(aCampos,{"TR_DOC"    ,"C",009,0})
	AAdd(aCampos,{"TR_PRODORI"   ,"C",009,0})
	AAdd(aCampos,{"TR_AMRZORI", "C" , 002 , 0})
	AAdd(aCampos,{"TR_PRODEST", "C" , 009 , 0})
	AAdd(aCampos,{"TR_ADEST", "C" , 002 , 0})
	AAdd(aCampos,{"TR_QUANT", "N" ,12, 0})
	AAdd(aCampos,{"TR_IMPORT", "C" ,  01 , 0})
	AAdd(aCampos,{"TR_TIDVIRT"  , "C" , 09 , 0})
	AAdd(aCampos,{"TR_MSGERRO"  , "C" ,2000, 0})
	AAdd(aCampos,{"TR_POS"  ,"N",012,0})

	//Se o alias estiver aberto, fechar para evitar erros com alias aberto

	//A função CriaTrab() retorna o nome de um arquivo de trabalho que ainda não existe e dependendo dos parâmetros passados, pode criar um novo arquivo de trabalho.
	cArqTrb   := CriaTrab(aCampos,.T.)

	If (Select("D3_TRB") <> 0)
		D3_TRB->(DbGoTop())
	Else
		dbUseArea(.T.,,cArqTrb,"D3_TRB",Nil,.F.)

	Endif
	//A função dbUseArea abre uma tabela de dados na área de trabalho atual ou na primeira área de trabalho disponível

	//A função IndRegua cria um índice temporário para o alias especificado, podendo ou não ter um filtro
	//IndRegua("D3_TRB", cIndice1, "TR_OK"  ,,, "Indice Nome...")
	/*	IndRegua("D3_TRB", cIndice2, "TR_FILIAL",,, "Indice Login...")
	IndRegua("TRB", cIndice3, "TR_DOC",,, "Indice E-mail...")
	IndRegua("TRB", cIndice4, "TR_SERIE"  ,,, "Indice ID...")
	IndRegua("TRB", cIndice3, "TR_FORNECE",,, "Indice E-mail...")
	IndRegua("TRB", cIndice4, "TR_LOJA"  ,,, "Indice ID...")
	IndRegua("TRB", cIndice4, "TR_EMISSAO"  ,,, "Indice ID...")*/
	//Fecha todos os índices da área de trabalho corrente.
	//dbClearIndex()
	//dbSetIndex(cIndice1+OrdBagExt())
	/* dbClearIndex()
	//Acrescenta uma ou mais ordens de determinado índice de ordens ativas da área de trabalho.

	dbSetIndex(cIndice2+OrdBagExt())
	dbSetIndex(cIndice3+OrdBagExt())
	dbSetIndex(cIndice4+OrdBagExt())*/


	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	cCadastro:="Importação TRANSEST   "+fRetDH()
	cQuery := "SELECT * FROM [SERVER4]." + _cServInt + "TRANSEST WHERE IMPORT<>'S'  ORDER BY DATA,TRANSEST.FILIAL,DOCUMENTO"

	TCQUERY cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo
		If RecLock("D3_TRB",.t.)
			D3_TRB->TR_OK    :=  ' '

			D3_TRB->TR_ST        :=  QRY->IMPORT
			D3_TRB->TR_FILIAL    := QRY->FILIAL //situação
			D3_TRB->TR_DOC        := QRY->DOCUMENTO //situação
			D3_TRB->TR_PRODORI      := QRY->PRODORI
			D3_TRB->TR_AMRZORI      := QRY->AMRZORI
			D3_TRB->TR_PRODEST      := QRY->PRODEST
			D3_TRB->TR_ADEST     := QRY->ARMZDEST
			D3_TRB->TR_QUANT   := QRY->QUANTIDADE
			D3_TRB->TR_TIDVIRT:= STR(QRY->id_virtuallis)
			D3_TRB->TR_MSGERRO     := QRY->MSGERRO
			D3_TRB->TR_POS       := nCont++
			MsUnLock()
		Endif
		QRY->(dbSkip()) //Anda 1 registro pra frente
	EndDo
	QRY->(dbCloseArea()) //Fecha a área de trabalho
	//Popular tabela temporária, irei colocar apenas um unico registro
	D3_TRB->(DbGoTop())
	If D3_TRB->(!Eof())
		//Irei criar a pesquisa que será apresentada na tela
		/*	aAdd(aSeek,{"Filial"  ,{{"","C",004,0,"Filial"  ,"@!"}} } )
		aAdd(aSeek,{"Numero"  ,{{"","C",009,0,"Numero"  ,"@!"}} } )
		aAdd(aSeek,{"Serie",{{"","C",003,0,"Serie",""}} } )
		aAdd(aSeek,{"Fornecedor"  ,{{"","C",006,0,"Fornecedor"  ,"@!"}} } )
		aAdd(aSeek,{"Loja"  ,{{"","C",002,0,"Loja"  ,"@!"}} } )
		aAdd(aSeek,{"Emissão"  ,{{"","C",008,0,"Emissão"  ,"@!"}} } )
		//Campos que irão compor a tela de filtro
		Aadd(aFieFilter,{"TR_FILIAL"  , "Filial"         , "C",004, 0,"@!"})
		Aadd(aFieFilter,{"TR_DOC"  , "Numero"      , "C",009, 0,"@!"})
		Aadd(aFieFilter,{"TR_SERIE"  , "Serie"       , "C",003, 0,"@!"})
		Aadd(aFieFilter,{"TR_FORNECE"  , "Fornecedor"     , "C",006, 0,""})
		Aadd(aFieFilter,{"TR_LOJA"  , "Loja"     , "C",002, 0,"@!"})
		Aadd(aFieFilter,{"TR_EMISSAO"  , "Emissão"     , "C",008, 0,"@!"})*/
		//Agora iremos usar a classe FWMarkBrowse
		oBrowse:= FWMarkBrowse():New()
		oBrowse:SetDescription(cCadastro) //Titulo da Janela
		oBrowse:SetAlias("D3_TRB") //Indica o alias da tabela que será utilizada no Browse
		oBrowse:SetFieldMark("TR_OK") //Indica o campo que deverá ser atualizado com a marca no registro
		//oBrowse:oBrowse:SetDBFFilter(.T.)
		//oBrowse:oBrowse:SetUseFilter(.T.) //Habilita a utilização doSQLSQL filtro no Browse
		//oBrowse:oBrowse:SetFixedBrowse(.T.)
		oBrowse:SetWalkThru(.F.) //Habilita a utilização da funcionalidade Walk-Thru no Browse
		oBrowse:SetAmbiente(.T.) //Habilita a utilização da funcionalidade Ambiente no Browse
		oBrowse:SetTemporary() //Indica que o Browse utiliza tabela temporária
		//oBrowse:oBrowse:SetSeek(.T.,aSeek) //Habilita a utilização da pesquisa de registros no Browse
		//oBrowse:oBrowse:SetFilterDefault("") //Indica o filtro padrão do Browse
		//oBrowse:oBrowse:SetFieldFilter(aFieFilter)
		oBrowse:DisableDetails()
		//Permite adicionar legendas no Browse
		oBrowse:AddLegend("TR_ST=='N'","GREEN"   ,"Aguardando importação")
		oBrowse:AddLegend("TR_ST=='E'","RED"     ,"Erro na importação")
		//Adiciona uma coluna no Browse em tempo de execução
		oBrowse:SetColumns(MCFG006TIT("TR_FILIAL"  ,"Filial"           ,03,"@!",0,002,0))
		oBrowse:SetColumns(MCFG006TIT("TR_DOC  "  ,"Documento"           ,04,"@!",0,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_PRODORI" ,"Prod. Origem"     ,05,"@!",1,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_AMRZORI" ,"Arm. Origem"     ,06,"@!",1,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_PRODEST" ,"Prod. Destino"    ,07,"@!",1,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_ADEST"   ,"Arm. Destino"     ,08,"@!",1,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_QUANT"   ,"Quantidade"       ,09,"@!",1,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_TIDVIRT","Id Virtualis"   ,10,"",1,004,0))
		oBrowse:SetColumns(MCFG006TIT("TR_MSGERRO ","Erro"                ,11,"@!",1,020,0))

		//Adiciona botoes na janela
		oBrowse:AddButton("Reenviar Documento"  , { || UTC102ESTM("N")},,,, .F., 2 ) //1111111
		oBrowse:AddButton("Ajuste Manual Doc."  , 	{||  UTC102ESTM("S"),oBrowse:SetInvert(.F.),oBrowse:Refresh(),oBrowse:GoTop(.T.) } ,,,, .F., 2 ) //1111111

		//oBrowse:AddButton('Ult. Int. '+fRetDH()    ,,,,, .F., 2 )
		//oBrowse:AddButton("Legenda"      , { || MCFG006LEG()},,,, .F., 2 )

		//Indica o Code-Block executado no clique do header da coluna de marca/desmarca
		oBrowse:bAllMark := { || MCFG6Invert(oBrowse:Mark(),lMarcar := !lMarcar ), oBrowse:Refresh(.T.)  }
		//Método de ativação da classe
		oBrowse:Activate()

		oBrowse:oBrowse:Setfocus() //Seta o foco na grade
	Else
		MsgInfo("Não existem notas pendentes na integração."," SUCESSO ")
		Return
	EndIf

	//Limpar o arquivo temporário
	If !Empty(cArqTrb)
		Ferase(cArqTrb+GetDBExtension())
		Ferase(cArqTrb+OrdBagExt())
		cArqTrb := ""
		D3_TRB->(DbCloseArea())
	Endif
Return





//Função para marcar/desmarcar todos os registros do grid
Static Function MCFG6Invert(cMarca,lMarcar)
	Local cAliasSD1 := 'D3_TRB'
	Local aAreaSD1  := (cAliasSD1)->( GetArea() )
	dbSelectArea(cAliasSD1)
	(cAliasSD1)->( dbGoTop() )
	While !(cAliasSD1)->( Eof() )
		RecLock( (cAliasSD1), .F. )
		(cAliasSD1)->TR_OK := IIf( lMarcar, cMarca, '  ' )
		MsUnlock()
		(cAliasSD1)->( dbSkip() )
	EndDo
	RestArea( aAreaSD1 )
Return .T.


//Caso crie os botões por função, abaixo seque um exemplo
Static Function MenuDef()
	Local aRot := {}


	//ADD OPTION aRot TITLE "Enviar Mensagem" ACTION "U_MCFG006M()"  OPERATION 6 ACCESS 0
	//ADD OPTION aRot TITLE "Reenviar Integração" ACTION "UTC_INT003R()"  OPERATION 6 ACCESS 0



	//ADD OPTION aRot TITLE "Detalhes"       ACTION "MsgRun('Coletando dados de usuário(s)','Relatório',{|| U_RCFG0005() })"  OPERATION 6 ACCESS 0
	//ADD OPTION aRot TITLE "Legenda"       ACTION ""  OPERATION 6 ACCESS 0
Return(Aclone(aRot))


//Função para criar as colunas do grid
Static Function MCFG006TIT(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
	Local aColumn
	Local bData   := {||}
	Default nAlign   := 1
	Default nSize   := 20
	Default nDecimal:= 0
	Default nArrData:= 0

	If nArrData > 0
		bData := &("{||" + cCampo +"}") //&("{||oBrowse:DataArray[oBrowse:At(),"+STR(nArrData)+"]}")
	EndIf

	/* Array da coluna
	[n][01] Título da coluna
	[n][02] Code-Block de carga dos dados
	[n][03] Tipo de dados
	[n][04] Máscara
	[n][05] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
	[n][06] Tamanho
	[n][07] Decimal
	[n][08] Indica se permite a edição
	[n][09] Code-Block de validação da coluna após a edição
	[n][10] Indica se exibe imagem
	[n][11] Code-Block de execução do duplo clique
	[n][12] Variável a ser utilizada na edição (ReadVar)
	[n][13] Code-Block de execução do clique no header
	[n][14] Indica se a coluna está deletada
	[n][15] Indica se a coluna será exibida nos detalhes do Browse
	[n][16] Opções de carga dos dados (Ex: 1=Sim, 2=Não)
	*/
	aColumn := {cTitulo,bData,,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return {aColumn}

//Função para criar a tela de legenda
Static Function MCFG006LEG()
	Local oLegenda  :=  FWLegend():New()
	oLegenda:Add( '', 'BR_VERDE'   , "Aguardando Importação" )
	oLegenda:Add( '', 'BR_VERMELHO', "Erro na Importação")
	oLegenda:Add( '', 'BR_AMARELO', "Aguardando Geração Pré Nota")
	oLegenda:Activate()
	oLegenda:View()
	oLegenda:DeActivate()
Return Nil

Static Function UTC102ESTM(cIMPORT)

	Local bRet := .F.
	Local nStatus:=0
	Local nCont:=0
	Local ncont2:=0
	Local nI
	//D3_TRB->( DbSetOrder(1) )
	D3_TRB->( DbGoTop() )
	nCont:=0
	While !D3_TRB->(Eof())

		If !Empty(D3_TRB->TR_OK) //Se diferente de vazio, é porque foi marcado
			MsgRun("Aguarde o processamento do documento "+ D3_TRB->TR_DOC, "TRANSEST",{|| CursorWait(), D3_TRB->TR_DOC ,CursorArrow()})
			cQuery:= "UPDATE [SERVER4]." + _cServInt + "TRANSEST  SET IMPORT = '"+ cIMPORT + "' WHERE FILIAL = '"+D3_TRB->TR_FILIAL+"' AND "+;
			"DOCUMENTO = '"+D3_TRB->TR_DOC+"' AND PRODORI = '"+D3_TRB->TR_PRODORI+"' AND  AMRZORI = '"+D3_TRB->TR_AMRZORI+"' AND "+;
			"PRODEST = '"+D3_TRB->TR_PRODEST+"'  AND ARMZDEST = '"+D3_TRB->TR_ADEST+"'"
			nStatus :=  TCSQLExec(cQuery)
			If (nStatus < 0)
				for nI := 1 to 3
					MsgRun("Erro no processamento do documento "+ D3_TRB->TR_DOC, "TRANSEST",{|| CursorWait(), D3_TRB->TR_DOC ,CursorArrow()})
					conout( nI )
					Sleep( 1000 ) // Para o processamento por 1 segundo
				next nI
			Endif
			nCont++

		Endif
		D3_TRB->( dbSkip())
	EndDo
	If nCont == 0
		Alert("Selecione pelo menos um documento!")
		return
	Else
		MsgRun("Processando Notas","Aguarde...",{|| CursorWait(), U_FB102EST(), CursorArrow()})
		MsgInfo("Os itens selecionados foram ajutados com sucesso, a tela sera fechada."," SUCESSO ")
		CloseBrowse()

	Endif


Return Nil

Static Function fRetDH()
	Local strData:=""

	//cQuery := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1  WHERE SF1.IMPORT <>'S'"
	cQuery := "SELECT max(substring(D.IMPDATA, 7, 4) + substring(D.IMPDATA, 4, 2) + substring(D.IMPDATA, 1, 2)) AS DT,
	cQuery += " (SELECT max(H.IMPHORA) FROM [SERVER4]." + _cServInt + "TRANSEST AS H WHERE "
	cQuery += "  max(substring(D.IMPDATA, 7, 4) + substring(D.IMPDATA, 4, 2) + substring(D.IMPDATA, 1, 2)) = substring(H.IMPDATA, 7, 4) + substring(H.IMPDATA, 4, 2) + substring(H.IMPDATA, 1, 2) ) AS HR FROM  [SERVER4]." + _cServInt + "NOTACABEC  as D"

	TcQuery cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo

		strData:=SUBSTR(QRY->DT,7,2) + '/' + SUBSTR(QRY->DT,5,2) + '/' + SUBSTR(QRY->DT,1,4) +  ' ' + QRY->HR

		QRY->(dbSkip()) //Anda 1 registro pra frente
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho

Return strData




