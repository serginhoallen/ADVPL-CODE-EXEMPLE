#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : CAR02                                                       ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 04/06/2020                                                  ±±
±± Alteração : 04/06/2020                                                  ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: MVC carregamento                                             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Carima geral                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/          
Static function MenuDef()
Local aRot := {}
//Adicionando opções
ADD OPTION aRot TITLE 'Visualizar' 				ACTION 	'VIEWDEF.ZX1MVC' 	OPERATION MODEL_OPERATION_VIEW   ACCESS 0 // OPERATION 1
ADD OPTION aRot TITLE 'Incluir'		            ACTION 	'VIEWDEF.ZX1MVC' 	OPERATION MODEL_OPERATION_INSERT ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Alterar'				    ACTION 	'VIEWDEF.ZX1MVC' 	OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Excluir'  				ACTION 	'VIEWDEF.ZX1MVC' 	OPERATION MODEL_OPERATION_DELETE ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Ler arquivos'			ACTION 	'u_PEDIQVIA()' 	    OPERATION MODEL_OPERATION_INSERT ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Aprovar'			        ACTION 	'u_APRIQVIA()' 	    OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Reprovar'			    ACTION 	'u_RPRIQVIA()' 	    OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5

ADD OPTION aRot TITLE 'Arquivo .RET manual'			        ACTION 	'u_nRETIQVIA()' 	    OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Arquivo .NOT LOTE'			        ACTION 	'u_mRETIQVIA()' 	    OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Arquivo .NOT Unico'			        ACTION 	'u_uRETIQVIA()' 	    OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5
ADD OPTION aRot TITLE 'Arquivo .NOL manual'			        ACTION 	'u_NOLIQVIA()' 	    OPERATION MODEL_OPERATION_INSERT ACCESS 0 // OPERATION 5

ADD OPTION aRot TITLE 'Arquivo .CAN manual'			        ACTION 	'u_CANIQVIA()' 	    OPERATION MODEL_OPERATION_UPDATE ACCESS 0 // OPERATION 5




Return aRot         

User Function mRETIQVIA()
Local aArea := GetArea()

    If Pergunte("DTIQVIA")

    //U_RETIQVIA(ZX1_ID)
    //u_ATUZX1()
    //RestArea(aArea)
    DbselectArea("ZX1")
    Dbgotop()
    While !Eof() 
        If  Alltrim(ZX1_DOC) <> "" .And. ZX1_DTFAT >= MV_PAR01 .And. ZX1_DTFAT <= MV_PAR02 
            DbSelectArea("SF2")
            DbSetOrder(1) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
            DbSeek(xFilial("SF2")+ZX1->ZX1_DOC+ZX1->ZX1_SERIE)
            DbSelectArea("ZX1")
            U_FATIQVIA(ZX1_DOC,ZX1_SERIE)
        Endif
        DbselectArea("ZX1")
        Dbskip()
    Enddo

    Endif
Restarea(aArea)
Return 

User Function uRETIQVIA()
Local aArea := GetArea()

        If  Alltrim(ZX1_DOC) <> "" 
            DbSelectArea("SF2")
            DbSetOrder(1) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
            DbSeek(xFilial("SF2")+ZX1->ZX1_DOC+ZX1->ZX1_SERIE)
            DbSelectArea("ZX1")
            U_FATIQVIA(ZX1_DOC,ZX1_SERIE)
        Endif
Restarea(aArea)    
Return 

User Function RPRIQVIA()
Local cID := ZX1_ID

    If !(Pergunte("RPRIQVIA")) 

        Aviso("Atenção","Operação cancelada pelo operador...",{"Ok"},2)
        Return

    Endif

    If Alltrim(MV_PAR01) == ""

        Aviso("Atenção","Deve ser informado um motivo. Operação cancelada pelo operador...",{"Ok"},2)
        Return

    Endif


    DbselectArea("ZX2")
    Dbsetorder(1)
    Dbgotop()
    If Dbseek(xFilial("ZX2")+cID)

        While !Eof() .And. ZX2_ID == cID

            // BLoqueia o registro para alteração    
            If RECLOCK("ZX2", .F.) 

               REPLACE ZX2_MOT  WITH MV_PAR01
               REPLACE ZX2_QTDATE WITH 0
            
            Endif

            Dbskip()

        Enddo

    Endif

    DbselectArea("ZX1")
    // BLoqueia o registro para alteração    
    If RECLOCK("ZX1", .F.) 

        REPLACE ZX1_STATUS  WITH "C"
            
    Endif

    
    // Gera arquivo retorno
    U_RETIQVIA(cID)

Return

User Function nRETIQVIA()

    U_RETIQVIA(ZX1_ID)

Return 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : ModelDef											           ±±
±± Autor 	: Leandro Souza Santos										   ±±
±± Data 	: 29/01/2018                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina que cria o modelo de dad   	                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso      : Portal Protheus                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruZX1 	:= FWFormStruct( 1, 'ZX1' )	    // Cria as estruturas a serem usadas na View
Local oStruZX2 	:= FWFormStruct( 1, 'ZX2' ) 	// Cria as estruturas a serem usadas na View
Local oStruZX5 	:= FWFormStruct( 1, 'ZX5' ) 	// Cria as estruturas a serem usadas na View
Local oModel	:= Nil 							// Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('ZX1MVC')

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'ZX1MASTER', /*cOwner*/, oStruZX1 )
oModel:SetPrimaryKey({ 'ZX1_FILIAL', 'ZX1_ID' })
                                                                       
// Adiciona ao modelo componentes de grid
oModel:AddGrid('ZX2DETAIL','ZX1MASTER',oStruZX2,,)
oModel:AddFields('ZX5DETAIL','ZX1MASTER',oStruZX5)

//Linhas unicas dos grids
oModel:GetModel( 'ZX2DETAIL' ):SetUseOldGrid(.T.)

//Deixa opcional adicionar itens
oModel:GetModel( 'ZX2DETAIL'):SetOptional( .F. )


// Faz relacionamento entre os componentes do model
oModel:SetRelation('ZX2DETAIL', { { 'ZX2_FILIAL', 'ZX1_FILIAL' }, { 'ZX2_ID', 'ZX1_ID' }}, ZX2->(IndexKey(1)) )
oModel:SetRelation('ZX5DETAIL', { { 'ZX5_FILIAL', 'ZX1_FILIAL' }, { 'ZX5_ID', 'ZX1_ID' }}, ZX5->(IndexKey(1)) )

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Pedido IQVIA' ) //Item pedido

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'ZX1MASTER' ):SetDescription( "Pedido" ) 	//Item pedido
oModel:GetModel( 'ZX2DETAIL' ):SetDescription( "Itens" )    //Produtos
oModel:GetModel( 'ZX5DETAIL' ):SetDescription( "Cliente" )  //Produtos

// Retorna o Modelo de dados                               
Return oModel                                               
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : ViewDef											           ±±
±± Autor 	: Leandro Souza Santos										   ±±
±± Data 	: 29/01/2018                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina que cria o VIEW				                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso      : Portal Protheus                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                                                          
Static Function ViewDef()
// Declaração de variavel
Local oModel	:= 	ModelDef()		            // Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruZX1	:= 	FWFormStruct( 2, 'ZX1' )	// Cria as estruturas a serem usadas na View
Local oStruZX2 	:= 	FWFormStruct( 2, 'ZX2' )	// Cria as estruturas a serem usadas na View
Local oStruZX5 	:= 	FWFormStruct( 2, 'ZX5' )	// Cria as estruturas a serem usadas na View
Local oView		:=  Nil							// Interface de visualização construída

oView := FWFormView():New()	// Cria o objeto de View
oView:SetModel(oModel)		// Define qual Modelo de dados será utilizado				

oView:AddField('VIEW_ZX1', oStruZX1, 'ZX1MASTER' )	// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddGrid('VIEW_ZX2' , oStruZX2, 'ZX2DETAIL' )	// Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddField('VIEW_ZX5' , oStruZX5, 'ZX5DETAIL' )	// Adiciona no nosso View um controle do tipo Grid (antiga Getdados)

oView:CreateHorizontalBox( 'SUPERIOR'  , 50 )
oView:CreateHorizontalBox( 'INFERIOR'  , 50 )

//Cria pastas
oView:CreateFolder('PASTAS','INFERIOR')
oView:AddSheet( 'PASTAS', 'ABA01', "Itens") //Filial
oView:AddSheet( 'PASTAS', 'ABA02', "Cliente") //Filial


// Cria um "box" horizontal para receber cada elemento da view			
oView:CreateHorizontalBox( 'ABAS1'  , 100,,, 'PASTAS', 'ABA01' )	//Filial
oView:CreateHorizontalBox( 'ABAS2'  , 100,,, 'PASTAS', 'ABA02' )	//Filial

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_ZX1', 'SUPERIOR' )		
oView:SetOwnerView( 'VIEW_ZX2', 'ABAS1' )       
oView:SetOwnerView( 'VIEW_ZX5', 'ABAS2' )       
// DEFINE AUTO-INCREMENTO AO CAMPO

oView:EnableTitleView('VIEW_ZX1','Pedido')
oView:EnableTitleView('VIEW_ZX2','Itens')
oView:EnableTitleView('VIEW_ZX5','Cliente')

Return oView      
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : ViewDef											           ±±
±± Autor 	: Leandro Souza Santos										   ±±
±± Data 	: 29/01/2018                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina que cria o VIEW				                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso      : Portal Protheus                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                          
User Function ZX1MVC()
//Declaracao de variavel
Local aParam        :=  PARAMIXB
Local xRet          :=  .T.
Local oObj          :=  Nil
Local cIdPonto      :=  ''
Local cIdModel      :=  ''
Local lIsGrid       :=  .T. 

 
//Se tiver parÃ¢metros
If aParam <> NIL

    ConOut("> "+aParam[2])
         
    //Pega informaÃ§Ãµes dos parÃ¢metros
    oObj        := aParam[1]
    cIdPonto    := aParam[2]
    cIdModel    := aParam[3]
    lIsGrid     := ( Len( aParam ) > 3 )
         
    //Valida a abertura da tela
    If cIdPonto == "MODELVLDACTIVE"

    //PrÃ© configuraÃ§Ãµes do Modelo de Dados
    ElseIf cIdPonto == "MODELPRE"

    //PrÃ© configuraÃ§Ãµes do FormulÃ¡rio de Dados
    ElseIf cIdPonto == "FORMPRE"
        
    //AdiÃ§Ã£o de opÃ§Ãµes no AÃ§Ãµes Relacionadas dentro da tela
    ElseIf cIdPonto == 'BUTTONBAR'
        
    //PÃ³s configuraÃ§Ãµes do FormulÃ¡rio
    ElseIf cIdPonto == 'FORMPOS'
    //ValidaÃ§Ã£o ao clicar no BotÃ£o Confirmar
    ElseIf cIdPonto == 'MODELPOS'

    //PrÃ© validaÃ§Ãµes do Commit
    ElseIf cIdPonto == 'FORMCOMMITTTSPRE'

    //PÃ³s validaÃ§Ãµes do Commit
    ElseIf cIdPonto == 'FORMCOMMITTTSPOS'
             
    //Commit das operaÃ§Ãµes (antes da gravaÃ§Ã£o)
    ElseIf cIdPonto == 'MODELCOMMITTTS'

    //Commit das operaÃ§Ãµes (apÃ³s a gravaÃ§Ã£o)
    ElseIf cIdPonto == 'MODELCOMMITNTTS'

        // Verifica advertencias apos alteração
        //If ALTERA

            cDV := ""

            DBSELECTAREA("ZX2")
            Dbsetorder(1)
            Dbgotop()
            If Dbseek(xFilial("ZX2")+ZX1->ZX1_ID)
                While !Eof() .And. ZX1->ZX1_ID == ZX2_ID
                    If Alltrim(ZX2_CODSB1) == ""
                        cDV +=  "Produto EAN " + aItens[nCont][1] + "  não localizada na tabela de dados do sistema (SB1) ou ainda sem vonculo manual"
                    Endif    
                    Dbskip()
                Enddo
            Endif
            
            DBSELECTAREA("ZX5")
            Dbsetorder(1)
            Dbgotop()
            If Dbseek(xFilial("ZX5")+ZX1->ZX1_ID)
                If Alltrim(ZX5_CODSA1) == ""
                    aCliente    :=  u_SA1IQVIA(ZX1->ZX1_CNPJ,{})
                    If Len(aCliente) <> 0
                        If RECLOCK("ZX5", .F.) 
                            REPLACE ZX5_CODSA1  WITH    aCliente[1][1]
                            REPLACE ZX5_LOJSA1  WITH    aCliente[1][2]    
                            // Destrava o registro
                            MSUNLOCK() 
                        Endif
                    Else
                        cDV += "Cliente não localizada na tabela de dados do sistema (SA1)" + CHR(13)
                    Endif
                Endif   
            Endif

            // BLoqueia o registro para alteração    
            If RECLOCK("ZX1", .F.) 

                REPLACE ZX1_STATUS WITH IIF(Alltrim(cDV)<>"","M","A")
                REPLACE ZX1_ADV WITH cDV

                // Destrava o registro
                MSUNLOCK() 

            Endif


        //Endif

    EndIf

EndIf

Return xRet
