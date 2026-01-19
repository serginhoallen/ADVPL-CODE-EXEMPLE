#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "FWEVENTVIEWCONSTS.CH"
#INCLUDE 'FWLIBVERSION.CH'
#INCLUDE "MATA130.CH"
#INCLUDE 'TOPCONN.ch'

User Function AVALCOT()
	Local nEvento := PARAMIXB[1]
	Local aArea   := GetArea()

	If nEvento == 4
		//dbSelectArea("SC7")
		//RecLock("SC7", .F.)
		//SC7->C7_CUSTOM := TableUsr->FieldCustom
		//MsUnlock()
	EndIf

	RestArea(aArea)
Return
User Function AVALCOPC()
	alert("entrei")
Return

User Function MA150BUT()

	aBotao := {}

	AAdd( aBotao, { "PRODUTO", { || MATA030() }, "Clientes" } )

Return( aBotao )

User Function EdicaoComp()
	Local cNumCotacao   := "000204"
	Local cCodFornec    := "000001"
	Local cLoja         := "00"
	Local cNomeFornec   := "TESTE IT"
	Local cNumProposta  := "01"
	Local oModel        := nil
	Local oGridSC8      := nil
	Local oFormDHU      := nil
	Local nFor          := 0
	Local cMsg          := ""

//Inicializando o ambiente
	RpcSetEnv( "T1", "D MG 01 ",,, "COM")

	DHU->( DbSetOrder(1) ) //DHU_FILIAL+DHU_NUM
	if ( DHU->( DbSeek(xFilial("DHU") + cNumCotacao) ) )

		oModel   := FwLoadModel("NFCA020")
		oFormDHU := oModel:GetModel("DHUMASTER")
		oGridSC8 := oModel:GetModel("SC8DETAIL")

    /*Chamar a seguinte função, informando número da cotação, código do fornecedor, nome do fornecedor e número da proposta, para que
    ocorra a inicialização correta dos objetos JSON da rotina. Se não fizer, ocorrerá erro, pois os objetos estarão vazios e é ESSENCIAL chamar a rotina.*/
    NF020SetSup(cNumCotacao, cCodFornec, cLoja, cNomeFornec, cNumProposta)
 
    oModel:SetOperation(MODEL_OPERATION_UPDATE)   
    oModel:Activate()
  
    //Editar o valor do  Seguro, Despesa e Contato na cotação
    oFormDHU:SetValue('DHU_SEGURO' , 95.79)
    oFormDHU:SetValue('DHU_DESPESA', 248.41)
    oFormDHU:SetValue('DHU_CONTATO', 'Antonio Moreira')
 
    //Editando os itens da cotação
    for nFor := 1 to oGridSC8:Length()
        oGridSC8:GoLine(nFor)
        oGridSC8:setValue("C8_PRECO", 47.56)
        oGridSC8:setValue("C8_QTDISP", 1)
        oGridSC8:LoadValue("C8_ALIIPI", 5.00)
    next nFor 
 
    //Valido se o form está com informações corretas e consistentes
    if ( oModel:VldData() )
        oModel:commitData()
        msgalert("Cotação editada!" )
    else
        cMsg := oModel:getErrorMessage()[6] + " - " + oModel:getErrorMessage()[4] + CRLF
        cMsg += oModel:getErrorMessage()[8] //https://tdn.totvs.com/display/public/framework/FWFormModel - GetErrorMessage
        msgalert("ERRO: " + cMsg)
    endif
  
endif
 
FWFreeObj(oModel)
FWFreeObj(oGridSC8)
FWFreeObj(oFormDHU)
  
return nil

 
USER FUNCTION PGCA020()
Local aParam     := PARAMIXB
Local xRet       := .T.
Local oObj       := ''
Local cIdPonto   := ''
Local cIdModel   := ''
Local lIsGrid    := .F.
Local nLinha     := 0
Local nQtdLinhas := 0
Local cMsg       := ''
 
If ( aParam <> NIL )
    oObj       := aParam[1]
    cIdPonto   := aParam[2]
    cIdModel   := aParam[3]
    lIsGrid    := iif(aParam[3] == "SC8DETAIL", .t., .f.)
 
    If ( lIsGrid )
        nQtdLinhas := oObj:GetQtdLine()
        nLinha     := oObj:nLine
    EndIf
 
    If ( cIdPonto == 'MODELPOS' )
        cMsg := 'Chamada na validação total do modelo (MODELPOS).' + CRLF
        cMsg += 'ID ' + cIdModel + CRLF
         
        Help( ,, 'Help',, 'O MODELPOS retornou .F.', 1, 0 )
         
        ElseIf ( cIdPonto == 'FORMPOS' )
            cMsg := 'Chamada na validação total do formulário (FORMPOS).' + CRLF
            cMsg += 'ID ' + cIdModel + CRLF
             
            Help( ,, 'Help',, 'O FORMPOS retornou .F.', 1, 0 )
 
        ElseIf ( cIdPonto == 'FORMLINEPRE' )
             
            Help( ,, 'Help',, 'O FORMLINEPRE retornou .F.', 1, 0 )        
 
        ElseIf ( cIdPonto == 'FORMLINEPOS' )
            cMsg := 'Chamada na validação da linha do formulário (FORMLINEPOS).' + CRLF
            cMsg += 'ID ' + cIdModel + CRLF
            cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
            cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
 
            Help( ,, 'Help',, 'O FORMLINEPOS retornou .F.', 1, 0 )
             
    EndIf
EndIf
 
Return xRet


USER FUNCTION NFCA020()
Local aParam     := PARAMIXB
Local xRet       := .T.
Local oObj       := ''
Local cIdPonto   := ''
Local cIdModel   := ''
Local lIsGrid    := .F.
Local nLinha     := 0
Local nQtdLinhas := 0
Local cMsg       := ''
Local cClasse    := ''
 
If ( aParam <> NIL )
    oObj       := aParam[1]
    cIdPonto   := aParam[2]
    cIdModel   := aParam[3]
    lIsGrid    := iif(aParam[3] == "SC8DETAIL", .t., .f.)
    cClasse    := oObj:ClassName()
 
    If ( lIsGrid )
        nQtdLinhas := oObj:GetQtdLine()
        nLinha     := oObj:nLine
    EndIf
 
    If ( cIdPonto == 'MODELPOS' )
        cMsg := 'Chamada na validação total do modelo (MODELPOS).' + CRLF
        cMsg += 'ID ' + cIdModel + CRLF
         
        If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
             Help( ,, 'Help',, 'O MODELPOS retornou .F.', 1, 0 )
        EndIf
 
        ElseIf ( cIdPonto == 'FORMPOS' )
            cMsg := 'Chamada na validação total do formulário (FORMPOS).' + CRLF
            cMsg += 'ID ' + cIdModel + CRLF
             
            If ( cClasse == 'FWFORMGRID' )
                cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
                cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
             
            ElseIf ( cClasse == 'FWFORMFIELD' )
                cMsg += 'É um FORMFIELD' + CRLF
            EndIf
 
            If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
                Help( ,, 'Help',, 'O FORMPOS retornou .F.', 1, 0 )
            EndIf
 
             
        ElseIf ( cIdPonto == 'FORMLINEPRE' )
            If ( aParam[5] == 'DELETE' )
                cMsg := 'Chamada na pre validação da linha do formulário (FORMLINEPRE).' + CRLF
                cMsg += 'Onde esta se tentando deletar uma linha' + CRLF
                cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
                cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
                cMsg += 'ID ' + cIdModel + CRLF
             
                If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
                    Help( ,, 'Help',, 'O FORMLINEPRE retornou .F.', 1, 0 )
                EndIf
 
             EndIf
 
       ElseIf ( cIdPonto == 'FORMLINEPOS' )
            cMsg := 'Chamada na validação da linha do formulário (FORMLINEPOS).' + CRLF
            cMsg += 'ID ' + cIdModel + CRLF
            cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
            cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
 
            If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
                Help( ,, 'Help',, 'O FORMLINEPOS retornou .F.', 1, 0 )
            EndIf
 
        ElseIf ( cIdPonto == 'MODELCOMMITTTS' )
            ApMsgInfo('Chamada apos a gravação total do modelo e dentro da transação (MODELCOMMITTTS).' + CRLF + 'ID ' + cIdModel )
 
        ElseIf ( cIdPonto == 'MODELCOMMITNTTS' )
            ApMsgInfo('Chamada apos a gravação total do modelo e fora da transação (MODELCOMMITNTTS).' + CRLF + 'ID ' + cIdModel)
 
        ElseIf ( cIdPonto == 'FORMCOMMITTTSPOS' )
            ApMsgInfo('Chamada apos a gravação da tabela do formulário (FORMCOMMITTTSPOS).' + CRLF + 'ID ' + cIdModel)
 
        ElseIf ( cIdPonto == 'MODELCANCEL' )
            cMsg := 'Chamada no Botão Cancelar (MODELCANCEL).' + CRLF + 'Deseja Realmente Sair ?'
 
            If !( xRet := ApMsgYesNo( cMsg ) )
                Help( ,, 'Help',, 'O MODELCANCEL retornou .F.', 1, 0 )
            EndIf
 
        ElseIf cIdPonto == 'BUTTONBAR'
            ApMsgInfo('Adicionando Botao na Barra de Botoes (BUTTONBAR).' + CRLF + 'ID ' + cIdModel )
            xRet := { {'Salvar', 'SALVAR', { || Alert( 'Salvou' ) }, 'Este botao Salva' } }
        EndIf
 
EndIf
 
Return xRet

User Function NFCGERDOC()
 
Local cOpc      := PARAMIXB[1]
Local aDados    := PARAMIXB[2]
Local aItVenc   := {}
Local aContr    := {}
Local cCotCod   := ""
Local cFornCod  := ""
Local cLoja     := ""
Local cProp     := ""
Local cTpDoc    := ""
Local cProdCod  := ""
Local nQtdSel   := 0
Local nVlrTot   := 0
Local nVlrUnit  := 0
Local lRet      := .T.
Local cMsg      := ""
Local aRet      := {}
 
if cOpc == "1" // Geração documento por proposta
 
    cCotCod   := aDados[1] // -- Número da cotação
    cFornCod  := aDados[2] // -- Código do fornecedor
    cLoja     := aDados[3] // -- Loja
    cProp     := aDados[4] // -- Proposta vigente.
    cTpDoc    := aDados[5] // -- 1 = Pedido de Compra, 2 = Contrato(GCT)
 
    // -- Customização
 
    lRet := .F.
    cMsg := "Não foi permitido gerar a cotação - PE NFCGERDOC"
 
elseif cOpc == "2" //Geração documento por item
 
    aItVenc := aDados[2] // -- Itens selecionados na proposta por item.
    aContr  := aDados[3] // -- Dados complementares ao selecionar contrato(Virá em branco se não houver contrato selecionado).
 
    cCotCod   := aItVenc[1]['quotationcode'] // -- Número da cotação
    cFornCod  := aItVenc[1]['supplier'] // -- Código do fornecedor
    cLoja     := aItVenc[1]['store'] // -- Loja
    cProp     := aItVenc[1]['proposal'] // -- Proposta vigente.
    cTpDoc    := aItVenc[1]['documenttype'] // -- 1 = Pedido de Compra, 2 = Contrato(GCT)
    cProdCod  := aItVenc[1]['productcode'] // -- Código do produto
    nQtdSel   := aItVenc[1]['quantityOrder'] // -- Quantidade a ser gerada
    nVlrUnit  := aItVenc[1]['unityvalue'] // -- Valor unitário
    nVlrTot   := aItVenc[1]['totalvalue'] // -- Valor total
 
 
    // -- Customização
 
    lRet := .F.
    cMsg := "Não foi permitido gerar a cotação - PE NFCGERDOC"
endif
 
aRet := {lRet,cMsg}
 
Return aRet
