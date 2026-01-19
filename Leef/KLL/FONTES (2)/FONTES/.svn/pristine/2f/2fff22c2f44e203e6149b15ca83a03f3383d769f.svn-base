#INCLUDE "TOTVS.ch"
#INCLUDE "FWMVCDef.ch"

/*/{Protheus.doc} KLLC001
Rotina que mostra os processamentos realizandos pela rotina de Exportação/Importação do Cadastro de Produtos ( ExImSB1 ).
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
User Function KLLC001()

    Local oBrowse

    oBrowse := FWMBrowse():New()
    oBrowse:SetAlias("CV8")
    oBrowse:SetDescription("Log de Processamento")
    oBrowse:SetFilterDefault( "LEFT( CV8->CV8_PROC, 7 ) == 'EXIMSB1' " )
    oBrowse:Activate()

Return


/*/{Protheus.doc} MenuDef
Monta as opões do menu
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
@return array, Opções do menu
/*/
Static Function MenuDef()
    
    Local aRot := {}
    ADD OPTION aRot TITLE "Visualizar"      ACTION "VIEWDEF.KLLC001"    OPERATION 2  ACCESS 0
    ADD OPTION aRot TITLE "Busca Produto"   ACTION "U_C1BUSPROD()"      OPERATION 2  ACCESS 0
						
Return( aRot )


/*/{Protheus.doc} ModelDef
Model da rotina
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
@return object, Objeto do Model
/*/
Static Function ModelDef()
    
    Local oModel := Nil
    Local oStCV8 := FWFormStruct(1, "CV8")

    oModel := MPFormModel():New("KLLC001MD", /*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/) 
    oModel:AddFields("FORMCV8",/*cOwner*/,oStCV8)
    oModel:SetPrimaryKey({'CV8_FILIAL', 'CV8_PROC', 'CV8_DATA', 'CV8_HORA'})
    oModel:SetDescription("Log de Processamento")
    oModel:GetModel("FORMCV8"):SetDescription("Log de Processamento")

Return( oModel )


/*/{Protheus.doc} ViewDef
View da rotina
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
Static Function ViewDef()

    Local oModel := FWLoadModel("KLLC001")
    Local oStCV8 := FWFormStruct(2, "CV8")
    Local oView := Nil
 
    oView := FWFormView():New()
    oView:SetModel(oModel)
    oView:AddField("VIEW_CV8", oStCV8, "FORMCV8")
    oView:CreateHorizontalBox("TELA",100)
    oView:SetCloseOnOk({||.T.})
    oView:SetOwnerView("VIEW_CV8","TELA")
    oView:AddUserButton( "Abrir Arquivo", "OPEN", { || C01AbreArq() })

Return( oView )


/*/{Protheus.doc} C01AbreArq
Realiza a abertura do arquivo texto do log realizado
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/03/2021
/*/
Static Function C01AbreArq()

    Local cArq := ""
    Local cDir := ""

    If !Empty( CV8->CV8_DET )
        If File( CV8->CV8_DET )

            // Arquivo está no Servidor
            //If Left( CV8->CV8_DET, 1 ) == "\""

                cDir := AllTrim( Left( CV8->CV8_DET, Rat( "\", CV8->CV8_DET ) ) )

                // Pego somente o nome e a extensão do arquivo
                cArq := AllTrim( SubStr( CV8->CV8_DET, Rat( "\", CV8->CV8_DET )+1 ) )
            
            // Else // Arquivo está na máquina do usuário ou na rede
            //     cArq := CV8->CV8_DET
            // EndIf

            MsgRun( "Copiando e abrindo arquivo...  aguarde...", "Busca Produto", {|| AbreArq( cDir, cArq ) } )
        Else
            MsgInfo( "Arquivo não localizado")
        EndIf
    EndIf

Return


User Function C1BusProd()

    Local oDlg
    Local oGetDir
    Local oListBox
    Local cDir   := AllTrim( SuperGetMV("ES_EXIMSB1",,"\ExImSB1\") )
    Local cProd  := Space( TamSX3("B1_COD")[1] )

    oDlg := MSDialog():New( 092,232,674,817,"Busca Produto",,,.F.,,,,,,.T.,,,.T. )
        
        tSay():New( 008, 12, {||"Diretório"}, oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,009 )
        oGetDir    := TGet():New( 007,047,{|u| If(PCount()>0,cDir:=u,cDir)},oDlg,061,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cDir",,)
        oGetDir:Disable()

        tSay():New( 028, 12, {||"Produto"  }, oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,009 )
        TGet():New( 026,048,{|u| If(PCount()>0,cProd:=u,cProd)},oDlg,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cProd",,)
        TButton():New( 025,123,"Consultar",oDlg,{|| MsgRun( "Lendo arquivos e buscando pelo Produto...  aguarde...", "Busca Produto", {|| LeArq( cDir, AllTrim(cProd), @oListBox ) } ) },037,012,,,,.T.,,"",,,,.F. )

        @ 048,03 LISTBOX oListBox Fields HEADER "Usuário", "Data - Hora", "Arquivo"  SIZE 277,180 ON DBLCLICK MsgRun( "Copiando e abrindo arquivo...  aguarde...", "Busca Produto", {|| AbreArq( cDir, oListBox:aArray[oListBox:nAt,3]) } ) OF oDlg PIXEL

        oListBox:setArray( {} )
        oListBox:bLine :={|| {'','',''} }
        
        tSay():New( 233, 08, {||"Dica: Duplo clique ou enter na linha irá abrir o arquivo."}, oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,256,009 )
        TButton():New( 257,117,"Voltar",oDlg,{|| oDlg:End() },037,012,,,,.T.,,"",,,,.F. )

    oDlg:Activate(,,,.T.)

Return


/*/{Protheus.doc} LeArq
Faz a leitura dos arquivos no diretório e procura o Produto em cada um dos arquivos
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 08/04/2021
@param cDir, character, Diretório
@param cProd, character, Produto
/*/
Static Function LeArq( cDir, cProd, oListBox )

    Local aArea    := GetArea()
    Local aDados   := {}
    Local nPos     := 0
    Local nAtual   := 0
    Local cLinAtu  := ""
    Local cUsr     := ""
    Local cDtHr    := ""
    Local oFile
     
    aArquivos := Directory( cDir + "*.txt" )
        
    For nAtual := 1 To Len(aArquivos)
            
        oFile := FWFileReader():New( cDir + aArquivos[nAtual][1] )
        cUsr  := ""
        cDtHr := ""

        If (oFile:Open())
            If ! (oFile:EoF())

                While (oFile:HasLine())
                        
                    //Buscando o texto da linha atual
                    cLinAtu := oFile:GetLine()
                    
                    // na primeira linha terá o nome do usuário, data e hora do processamento
                    If Empty( cUsr )
                        nPos := at( "-", cLinAtu )
                        cUsr  := Left( cLinAtu, nPos-1 )
                        cDtHr := AllTrim( SubStr( cLinAtu, nPos+2 ) )
                    EndIf
                    
                    If At( cProd, cLinAtu ) > 0
                        AADD( aDados, { cUsr, cDtHr, AllTrim( aArquivos[nAtual][1] ) } )
                        Exit
                    EndIf
                EndDo
            EndIf
        EndIf

        oFile:Close()
        FreeObj( oFile )
        oFile := NIL
    Next

    If Len( aDados )
        oListBox:setArray( aDados )
        oListBox:bLine :={|| { aDados[oListBox:nAt,1],;
                                aDados[oListBox:nAt,2],;
                                aDados[oListBox:nAt,3] } }
    Else
        oListBox:setArray( {} )
        oListBox:bLine :={|| {'','',''} }
    EndIf          

    oListBox:nAt := 1
    oListBox:Refresh()

    RestArea( aArea )
Return()


/*/{Protheus.doc} AbreArq
Abre o arquivo conforme os parâmetros informados. Se o arquivo está no Servidor, copia para o diretório temp da máquina local
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 08/04/2021
@param cDir, character, Diretório de origem do arquivo, pode ser no Servidor ou Local.
@param cArq, character, Nome do arquivo com ou sem extensão.
/*/
Static Function AbreArq( cDir, cArq )

    Local cDirLocal := AllTrim( GetTempPath() )

    If Right( AllTrim( cDir ), 1 ) <> "\"
        cDir := AllTrim( cDir ) + "\"
    EndIf

    If File( cDir + cArq )

        If Left( cDir, 1 ) == "\"
            CpyS2T( cDir + cArq, cDirLocal, .T. ) //copia para o temp do user
        Else
            cDirLocal := cDir
        EndIf

    Else
        MsgInfo( "Arquivo não localizado !" )
        Return
    EndIf

    ShellExecute ( "open", cDirLocal + cArq, "/open", "", 1 )
Return
