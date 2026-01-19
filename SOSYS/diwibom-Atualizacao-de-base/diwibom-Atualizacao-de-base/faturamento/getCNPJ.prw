#include 'totvs.ch'

user function getCNPJ(cTab,cCNPJ)
    local aArea:= getArea()
    local cRet := ''

    default cTab := 'SA1'
    default cCNPJ:= ''

    cCNPJ:= allTrim(cCNPJ)

    if !empty(cTab) .and. len(cCNPJ) == 14
        if isBlind()
            cRet:= consulta(cTab,cCNPJ)
        else
            FWMsgRun(,{||cRet:= consulta(cTab,cCNPJ)},'CNPJ.ws','Consultando...')
        endif
    endif

    restArea(aArea)

return cRet

static function consulta(cTab,cCNPJ)
    local oCNPJws:= CNPJws():new()
    local oJSON  := nil
    local nX     := 1
    local cRet   := ''
    local lJob   := isBlind()
    local oModel := nil

    default cTab := 'SA1'
    default cCNPJ:= ''

    if oCNPJws:consultarCNPJ(cCNPJ)
        oJSON:= oCNPJws:getResponse()

        cRet:= oJSON['razao_social']

        if oJSON['estabelecimento']['situacao_cadastral'] <> 'Ativa'
            if lJob
                conout(cCNPJ + ': A situação cadastral da empresa junto a SEFAZ é ' + oJSON['estabelecimento']['situacao_cadastral'])
            else
                alert('A situação cadastral da empresa junto a SEFAZ é ' + oJSON['estabelecimento']['situacao_cadastral'])
            endif
        endif

        if cTab == 'SA1'

            oModel := FWModelActive()

            oModel:SetValue('SA1MASTER','A1_MSBLQL' ,if(oJSON['estabelecimento']['situacao_cadastral'] == 'Ativa','2','1'))

            If ExistTrigger('A1_MSBLQL')
                RunTrigger(1,Nil,Nil,,'A1_MSBLQL')
            Endif

            oModel:SetValue('SA1MASTER','A1_CNAE',oJSON['estabelecimento']['atividade_principal']['id'])            

            CC3->(dbSetOrder(1))
            if !CC3->(dbSeek(xFilial('CC3')+M->A1_CNAE))
                reclock('CC3',.t.)
                CC3->CC3_FILIAL := xFilial('CC3')
                CC3->CC3_COD        := oJSON['estabelecimento']['atividade_principal']['id']
                CC3->CC3_DESC       := upper(oJSON['estabelecimento']['atividade_principal']['descricao'])
                CC3->CC3_CSECAO := oJSON['estabelecimento']['atividade_principal']['secao']
                CC3->CC3_CDIVIS := oJSON['estabelecimento']['atividade_principal']['divisao']
                CC3->CC3_CGRUPO := strTran(oJSON['estabelecimento']['atividade_principal']['grupo'],'.')
                CC3->CC3_CCLASS := strTran(strTran(oJSON['estabelecimento']['atividade_principal']['classe'],'.'),'-')
                CC3->(msUnlock())
            endif

            oModel:SetValue('SA1MASTER','A1_TIPO', 'J')
            if !empty(oJSON['estabelecimento']['pais']['id'])
                CCH->(dbSetOrder(1))
                if CCH->(dbSeek(xFilial('CCH') + '0' + oJSON['estabelecimento']['pais']['id']))
                    oModel:SetValue('SA1MASTER','A1_CODPAIS', allTrim(CCH->CCH_CODIGO))
                endif

                SYA->(dbSetOrder(2))
                if SYA->(dbSeek(xFilial('SYA')+ upper(oJSON['estabelecimento']['pais']['nome'])))
                    oModel:SetValue('SA1MASTER','A1_PAIS', allTrim(SYA->YA_CODGI))
                endif
            endif

            if !empty(oJSON['estabelecimento']['nome_fantasia'])
                oModel:SetValue('SA1MASTER','A1_NREDUZ',oJSON['estabelecimento']['nome_fantasia'])
            else
                oModel:SetValue('SA1MASTER','A1_NREDUZ',avKey(cRet, 'A2_NREDUZ'))
            endif
            
            oModel:SetValue('SA1MASTER','A1_CEP', oJSON['estabelecimento']['cep'])

            oModel:SetValue('SA1MASTER','A1_EST', oJSON['estabelecimento']['estado']['sigla'])

            oModel:SetValue('SA1MASTER','A1_COD_MUN', substring(cValToChar(oJSON['estabelecimento']['cidade']['ibge_id']),3,5))

            oModel:SetValue('SA1MASTER','A1_BAIRRO', oJSON['estabelecimento']['bairro'])

            oModel:SetValue('SA1MASTER','A1_END',oJSON['estabelecimento']['logradouro'] + ', ' + oJSON['estabelecimento']['numero'])

            oModel:SetValue('SA1MASTER','A1_COMPLEM', oJSON['estabelecimento']['complemento'])

            oModel:SetValue('SA1MASTER','A1_DDD', oJSON['estabelecimento']['ddd1'])

            oModel:SetValue('SA1MASTER','A1_TEL', oJSON['estabelecimento']['telefone1'])

            oModel:SetValue('SA1MASTER','A1_FAX', oJSON['estabelecimento']['ddd_fax']+oJSON['estabelecimento']['fax'])

            oModel:SetValue('SA1MASTER','A1_EMAIL', oJSON['estabelecimento']['email'])

            if valType(oJSON['simples']) == 'J'
                oModel:SetValue('SA1MASTER','A1_SIMPNAC', if(oJSON['simples']['simples'] == 'Sim', '1', '2'))
            else
                oModel:SetValue('SA1MASTER','A1_SIMPNAC', '2')
            endif

            for nX:=1 to len(oJSON['estabelecimento']['inscricoes_estaduais'])
                if oJSON['estabelecimento']['estado']['id'] == oJSON['estabelecimento']['inscricoes_estaduais'][nX]['estado']['id']
                    oModel:SetValue('SA1MASTER','A1_INSCR', oJSON['estabelecimento']['inscricoes_estaduais'][nX]['inscricao_estadual'])
                    EXIT
                endif
            next

        elseIf cTab == 'SA2'

            //MATA020 está em MVC
            oModel := FWModelActive()

            oModel:SetValue('SA2MASTER','A2_MSBLQL' ,if(oJSON['estabelecimento']['situacao_cadastral'] == 'Ativa','2','1'))


            CC3->(dbSetOrder(1))
            if !CC3->(dbSeek(xFilial('CC3')+oJSON['estabelecimento']['atividade_principal']['id']))
                reclock('CC3',.t.)
                CC3->CC3_FILIAL := xFilial('CC3')
                CC3->CC3_COD        := oJSON['estabelecimento']['atividade_principal']['id']
                CC3->CC3_DESC       := upper(oJSON['estabelecimento']['atividade_principal']['descricao'])
                CC3->CC3_CSECAO := oJSON['estabelecimento']['atividade_principal']['secao']
                CC3->CC3_CDIVIS := oJSON['estabelecimento']['atividade_principal']['divisao']
                CC3->CC3_CGRUPO := strTran(oJSON['estabelecimento']['atividade_principal']['grupo'],'.')
                CC3->CC3_CCLASS := strTran(strTran(oJSON['estabelecimento']['atividade_principal']['classe'],'.'),'-')
                CC3->(msUnlock())
            endif

            oModel:SetValue('SA2MASTER','A2_CNAE',oJSON['estabelecimento']['atividade_principal']['id'])

            oModel:SetValue('SA2MASTER','A2_TIPO', 'J')

            if !empty(oJSON['estabelecimento']['pais']['id'])
                CCH->(dbSetOrder(1))
                if CCH->(dbSeek(xFilial('CCH') + '0' + oJSON['estabelecimento']['pais']['id']))
                    oModel:SetValue('SA2MASTER','A2_CODPAIS', allTrim(CCH->CCH_CODIGO))
                endif

                SYA->(dbSetOrder(2))
                if SYA->(dbSeek(xFilial('SYA')+ upper(oJSON['estabelecimento']['pais']['nome'])))
                    oModel:SetValue('SA2MASTER','A2_PAIS', allTrim(SYA->YA_CODGI))
                endif
            endif

            if !empty(oJSON['estabelecimento']['nome_fantasia'])
                oModel:SetValue('SA2MASTER','A2_NREDUZ',oJSON['estabelecimento']['nome_fantasia'])
            else
                oModel:SetValue('SA2MASTER','A2_NREDUZ',avKey(cRet, 'A2_NREDUZ'))
            endif

            oModel:SetValue('SA2MASTER','A2_CEP', oJSON['estabelecimento']['cep'])

            oModel:SetValue('SA2MASTER','A2_EST', oJSON['estabelecimento']['estado']['sigla'])

            oModel:SetValue('SA2MASTER','A2_COD_MUN', substring(cValToChar(oJSON['estabelecimento']['cidade']['ibge_id']),3,5))

            oModel:SetValue('SA2MASTER','A2_BAIRRO', oJSON['estabelecimento']['bairro'])

            oModel:SetValue('SA2MASTER','A2_END',oJSON['estabelecimento']['logradouro'] + ', ' + oJSON['estabelecimento']['numero'])

            oModel:SetValue('SA2MASTER','A2_COMPLEM', oJSON['estabelecimento']['complemento'])

            oModel:SetValue('SA2MASTER','A2_DDD', oJSON['estabelecimento']['ddd1'])

            oModel:SetValue('SA2MASTER','A2_TEL', oJSON['estabelecimento']['telefone1'])

            oModel:SetValue('SA2MASTER','A2_FAX', oJSON['estabelecimento']['ddd_fax']+oJSON['estabelecimento']['fax'])

            oModel:SetValue('SA2MASTER','A2_EMAIL', oJSON['estabelecimento']['email'])

            if valType(oJSON['simples']) == 'J'
                oModel:SetValue('SA2MASTER','A2_SIMPNAC', if(oJSON['simples']['simples'] == 'Sim', '1', '2'))
            else
                oModel:SetValue('SA2MASTER','A2_SIMPNAC', '2')
            endif

            for nX:=1 to len(oJSON['estabelecimento']['inscricoes_estaduais'])
                if oJSON['estabelecimento']['estado']['id'] == oJSON['estabelecimento']['inscricoes_estaduais'][nX]['estado']['id']
                    oModel:SetValue('SA2MASTER','A2_INSCR', oJSON['estabelecimento']['inscricoes_estaduais'][nX]['inscricao_estadual'])
                    EXIT
                endif
            next
        endif

    else
        if lJob
            conout('Erro ao consultar CNPJ: ' + oCNPJws:getError())
        else
            alert('Erro ao consultar CNPJ: ' + oCNPJws:getError())
        endif
    endif

return cRet
