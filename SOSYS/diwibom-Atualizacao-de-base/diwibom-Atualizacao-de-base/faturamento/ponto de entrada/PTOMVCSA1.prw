#include "protheus.ch"
#include 'FWMVCDEF.CH'
#include "parmtype.ch"
#include "Topconn.ch"
#include "tbiconn.ch"
#include "rwmake.ch"  
#include "totvs.ch"

User Function CRMA980()
*********************
    Local aParam := PARAMIXB
    Local xRet := .T.
    Local oObj := ""
    Local cIdPonto := ""
    Local cIdModel := ""
    Local lIsGrid := .F.
    Local cUser := upper(alltrim(substr(cUsername,1,15)))                             
    Local 	cAli:= GetNextAlias()    
	Local 	lAltera := .F. //20181003
	Private cCodCli := M->A1_COD //20181003
    if aParam <> NIL
        oObj := aParam[1]
        cIdPonto := aParam[2]
        cIdModel := aParam[3]
        lIsGrid := (Len(aParam) > 3)
        if cIdPonto == "FORMPOS"
            If alltrim(FwCodEmp()) == '01'
                //20200619 - Marchi - Inserida validação para não executar o gatilho se a inclusão estiver sendo feita pelo B2B 
                if alltrim(FunName()) == "RPC"
                    //Alert("Saiu do Ponto de Entrada")
                    Return(.T.)
                endif
                //Melhoria para atender restição de cadastro
                /*Rosa: acesso total, exceto alterar condição de pagamento; - VALIDA NO CAMPO
                Elano: acesso total, exceto alterar condição de pagamento;    VALIDA NO CAMPO
                Janete: alterar somente condição de pagamento;    NA CONFIRMAÇÃO, só poderá alterar o campo. Se o cmpo 
                Suelen: alterar somente condição de pagamento;
                Daiane: alterar somente longitude e latitude;
                Demais usuários: somente visualizar.*/
                //20180310 - Alteração para levar os dados dos clientes ao WebService da Way
                //If Inclui .and. !cUser $ GETMV("DW_ALTCLI") // incluir, somente 
                if Inclui 
                    if !alltrim(cUser) $ GETMV("DW_ALTCLI") // incluir, somente
                        Alert("Sem autorização para incluir clientes.","DW_ALTCLI")
                        Return .F.
                    endif
                    //20181003
                    SFBuscaCli(cCodCli,.F.)		
                endif                                            
                if Altera       
                    if !alltrim(cUser) $ Alltrim(GETMV("DW_ALTCLI")) //Não pode alterar
                        Alert("Sem autorização para alterar clientes.","DW_ALTCLI")
                        Return .F.	
                    endif   	
                    if SA1->A1_COD != M->A1_COD .OR. ;
                        SA1->A1_POSFREG != M->A1_POSFREG .OR. ;
                        SA1->A1_CGC != M->A1_CGC .OR. ;
                        SA1->A1_NREDUZ != M->A1_NREDUZ .OR. ;
                        SA1->A1_NOME != M->A1_NOME .OR. ;
                        SA1->A1_CODCAN != M->A1_CODCAN .OR. ;
                        SA1->A1_WTIPNEG != M->A1_WTIPNEG .OR. ;
                        SA1->A1_EST != M->A1_EST .OR. ;
                        SA1->A1_COD_MUN != M->A1_COD_MUN .OR. ;
                        SA1->A1_VEND != M->A1_VEND .OR. ;
                        SA1->A1_END != M->A1_END .OR. ;
                        SA1->A1_COMPLEM != M->A1_COMPLEM .OR. ;
                        SA1->A1_CEP != M->A1_CEP .OR. ;
                        SA1->A1_BAIRRO != M->A1_BAIRRO .OR. ;
                        SA1->A1_PESSOA != M->A1_PESSOA .OR. ;
                        SA1->A1_INSCR != M->A1_INSCR .OR. ;
                        SA1->A1_DESCFRE != M->A1_DESCFRE .OR. ;
                        SA1->A1_CODECO != M->A1_CODECO .OR. ;
                        SA1->A1_EXCLUSI != M->A1_EXCLUSI .OR. ;
                        SA1->A1_VALATE != M->A1_VALATE .OR. ;
                        SA1->A1_CANAL != M->A1_CANAL .OR. ;
                        SA1->A1_PRAZO != M->A1_PRAZO .OR. ;
                        SA1->A1_DMOTENC != M->A1_DMOTENC .OR. ;
                        SA1->A1_CONTATO != M->A1_CONTATO .OR. ;
                        SA1->A1_TEL != M->A1_TEL .OR. ;
                        SA1->A1_DDD != M->A1_DDD .OR. ;
                        SA1->A1_DTCAD != M->A1_DTCAD .OR. ;
                        SA1->A1_DTCANC != M->A1_DTCANC .OR. ;
                        SA1->A1_DLOCURB != M->A1_DLOCURB .OR. ;
                        SA1->A1_WCLASVI != M->A1_WCLASVI
                        dbSelectArea("ZZB")
                        TCQuery ChangeQuery("SELECT * FROM "+RetSqlName("ZZB")+" ZZB WHERE ZZB_ALIAS = 'SA1' AND ZZB_RECNO = "+cValToChar(SA1->(RECNO()))+" AND "+RetSqlCond("ZZB")) New Alias &(cAli)
                        if &(cAli)->(EOF())
                            RecLock("ZZB", .T.)
                            ZZB->ZZB_FILIAL:= xFilial("ZZB")
                            ZZB->ZZB_ALIAS:= "SA1"
                            ZZB->ZZB_RECNO:= SA1->(RECNO())
                            MsUnLock()
                        endif
                        &(cAli)->(dbCloseArea())
                    endif
                    //20160310 - verifica se o cliente foi bloqueado pelos campos, e remove ele da roteirizaão
                    if M->A1_CODCANC <> '01' .and. M->A1_POSFREG == 'N' .and. M->A1_MSBLQL == '1' //campos que são alterados quando o cliente é bloqueado
                        _cQuery := " select R_E_C_N_O_ RECNO, DA7_SEQUEN, DA7_SEQTMP , DA7_CLIENT, DA7_PERCUR , DA7_ROTA"
                        _cQuery += " From "+RetSqlName("DA7")+" DA7 "
                        _cQuery += " where DA7.D_E_L_E_T_ = ' ' "
                        _cQuery += " and DA7.DA7_CLIENT = '"+M->A1_COD+"' "
                        _cQuery += " and DA7.DA7_LOJA    = '"+M->A1_LOJA+"' "
                        _cQuery += " order by  DA7_SEQUEN "
                        DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), "_DA7C",.F.,.F.)
                        //Remove todos os registros da roteirização
                        While !_DA7C->(eof ())
                            DbSelectArea("DA7")
                            DbGoto(_DA7C->RECNO)
                            Reclock("DA7",.F.)
                            DA7->(DbDelete())
                            MsUnlock()
                            //Ajuste sequencia na roteirizacao	
                            U_AJSEQROTA(_DA7C->DA7_ROTA, _DA7C->DA7_PERCUR)
                            _DA7C->(DbSkip())
                        Enddo
                        _DA7C->(DbCloseArea())
                        //Limpa os campos de sequencia para garantir, pois o cliente foi totalmente removido da roteirização
                        M->A1_FREQUEN := "5"
                        M->A1_DFREQUE := ""
                        M->A1_DIASEM  := ""
                    Endif
                    Do Case
                        Case M->A1_NOME <> SA1->A1_NOME
                            lAltera := .T.
                        Case M->A1_NREDUZ <> SA1->A1_NREDUZ
                            lAltera := .T.
                        Case M->A1_END <> SA1->A1_END
                            lAltera := .T.
                        Case M->A1_COD_MUN <> SA1->A1_COD_MUN
                            lAltera := .T.
                        Case M->A1_DLATI <> SA1->A1_DLATI
                            lAltera := .T.
                        Case M->A1_DLONG <> SA1->A1_DLONG
                            lAltera := .T.
                        Case M->A1_VEND <> SA1->A1_VEND
                            lAltera := .T.																																				
                    EndCase
                    If lAltera
                        SFBuscaCli(cCodCli,.T.)
                    EndIf		
                    //20200928 - Marchi - Atualização de status de cliente e limite de crédito B2B;
                    /*********  INICIO B2B **********/
                    DbSelectArea("PA1")
                    DbSetOrder(1)
                    DbSeek(SA1->A1_FILIAL + SA1->A1_COD + SA1->A1_LOJA)
                    If Found()
                        If alltrim(cUser) $ GETMV("DW_B2BCAD")
                            If Upper(PA1->PA1_CADOK) <> "S"
                                If MsgYesNo("Confirma a CONFERÊNCIA do cadastro para o B2B?", "B2B - Conferência de Cadastro")
                                    Reclock("PA1",.F.)
                                    PA1->PA1_CADOK  := "S"

                                    // DWT Luciano Souza - 20230110
                                    If PA1->(FieldPos("PA1_ROTINA")) > 0

                                        PA1->PA1_ROTINA := ProcName()
                                    EndIf                                    
                                    MsUnlock()
                                    //Envia e-mail para financeiro informando que há novo cliente a ser conferido o valor do Limite de Crédito
                                    Processa({|| SendMail(SA1->A1_COD, SA1->A1_NOME)}, "Enviando e-mail...")
                                EndIf
                            Endif
                        EndIf
                        If Upper(cUser) $ Upper(GETMV("DW_B2BFIN"))
                            //If M->A1_LC <> SA1->A1_LC .Or. M->A1_MSBLQL <> SA1->A1_MSBLQL						
                                If M->A1_LC <= 1 .Or. M->A1_MSBLQL == "1"
                                    _sPerg := "REPROVADO"
                                Else
                                    _sPerg := "APROVADO"
                                Endif
                                If MsgYesNo("Cadastro do cliente será considerado "+_sPerg+" para o B2B. Confirma?", "B2B - Aprovação Financeira")
                                    Reclock("PA1",.F.)
                                    PA1->PA1_FINOK  := "S"
                                    MsUnlock()
                                    //Função para enviar status ao B2B
                                    U_DWPB2B07(M->A1_COD,M->A1_LOJA,M->A1_LC,M->A1_MSBLQL)
                                Else
                                    _lRet := .F.
                                EndIf
                            //EndIf
                        Endif
                    EndIf
                    PA1->(DbCloseArea())
                endif
            elseif FwCodEmp() == '03' //20210105 - Marchi - Envio de e-mail para financeiro após conferencia do cadastro
                if upper(cUser) $ "ADMINISTRADOR/ROSA"
                    if MsgYesNo("Enviar e-mail para o Setor Financeiro informando que o cadastro já foi conferido?", "Conferência de Cadastro")
                        //Envia e-mail para financeiro informando que há novo cliente a ser conferido o valor do Limite de Crédito
                        Processa({|| SendMail(SA1->A1_COD, SA1->A1_NOME)}, "Enviando e-mail...")
                    endif
                endif
            //20201209 - para fazer somente para a DIWIBOM
            endif
        elseif cIdPonto == "BUTTONBAR"
            if Inclui
                xRet := {{"Prospect", "DISCAGEM", {||U_Cons_SUS()}}} 
            endif
        endif
    endif
Return(xRet)

Static Function SFBuscaCli(cCodCli,lSubstitui)
************************
	Private oWs			:= Nil
    // Chamada do metodo e envio
	oWs:=DWSCliente():New()
	//oWS:_URL:= cURL
	oWS:CEMAIL:= "ti@diwibom.com.br"
	oWS:CSENHA:= SuperGetMv("DW_WAYPSW") //20190726"ti2018"
	oWS:NCODIGODOCLIENTE:=Val(cCodCli)
	oWs:BuscarCliente()
    If oWs:BuscarCliente()
		If Type("oWS:oWsBuscarClienteResult:cStatus") <> "U"
			If oWS:oWsBuscarClienteResult:cStatus == "Cliente Não Encontrado" 
				SFImpCli(cCodCli,lSubstitui)
			ElseIf lSubstitui		
				SFImpCli(cCodCli,lSubstitui)
			EndIf
		EndIf
	Endif
Return()

Static Function SFImpCli(cCodCli, lSubstitui)
************************
	Local oCliente	:= Nil
	Local aUF		:= {}
	Local cMSG		:= ""
	aadd(aUF,{"RO","11"})
	aadd(aUF,{"AC","12"})
	aadd(aUF,{"AM","13"})
	aadd(aUF,{"RR","14"})
	aadd(aUF,{"PA","15"})
	aadd(aUF,{"AP","16"})
	aadd(aUF,{"TO","17"})
	aadd(aUF,{"MA","21"})
	aadd(aUF,{"PI","22"})
	aadd(aUF,{"CE","23"})
	aadd(aUF,{"RN","24"})
	aadd(aUF,{"PB","25"})
	aadd(aUF,{"PE","26"})
	aadd(aUF,{"AL","27"})
	aadd(aUF,{"MG","31"})
	aadd(aUF,{"ES","32"})
	aadd(aUF,{"RJ","33"})
	aadd(aUF,{"SP","35"})
	aadd(aUF,{"PR","41"})
	aadd(aUF,{"SC","42"})
	aadd(aUF,{"RS","43"})
	aadd(aUF,{"MS","50"})
	aadd(aUF,{"MT","51"})
	aadd(aUF,{"GO","52"})
	aadd(aUF,{"DF","53"})
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})	
	nPosEst	:= aScan(aUF, {|x| AllTrim(x[1])== M->A1_EST})
	// Chamada do metodo e envio
	oWs:OWSLISTACLIENTESIBGE:ODWSCLIENTES := Cliente_ArrayOfClienteIBGE():New()
	oCliente := Cliente_ClienteIBGE():New()
	oCliente:CCODIGO 	:= CValToChar(Val(cCodCli))
	oCliente:CNOME		:= AllTrim(M->A1_NREDUZ)
	oCliente:CDDD		:= AllTrim(SubStr(M->A1_TEL,1,3))
	oCliente:CTELEFONE	:= AllTrim(SubStr(M->A1_TEL,5,9))
	oCliente:CLATITUDE	:= CValToChar(M->A1_DLATI) 
	oCliente:CLONGITUDE	:= CValToChar(M->A1_DLONG)
	oCliente:CCODIGOIBGE := aUF[nPosEst][2] + M->A1_COD_MUN
	If AllTrim(M->A1_VEND) == "999"
		oCliente:CCLASSIFICACAO := "45"
	elseif AllTrim(M->A1_VEND) == "B2B" //20211116 - Marchi - Ajuste no envio da Rota para Way para clientes B2B
		oCliente:CCLASSIFICACAO := "B"
	else
		oCliente:CCLASSIFICACAO := Substr(M->A1_VEND,2,2)
	EndIf	
	AAdd(oWs:OWSLISTACLIENTESIBGE:ODWSCLIENTES:ODWSCLIENTEIBGE, oCliente)
	If lSubstitui
		oWs:LFLAGSOBRESCREVER:= .T.
	Else
		oWs:LFLAGSOBRESCREVER:= .F.
	EndIf
	If oWs:ImportarClientesIBGE()
		If Type("oWS:oWsImportarClientesIBGEResult:ODWSCLIENTES:ODWSCLIENTEIBGE[1]:CSTATUS") <> "U"
			If oWS:oWsImportarClientesIBGEResult:ODWSCLIENTES:ODWSCLIENTEIBGE[1]:CSTATUS == "OK" 
				cMSG := "Cliente " + cCodCli + " - " + AllTrim(M->A1_NREDUZ) + " cadastrado na Way!"
			Else
				cMSG := "Cliente " + cCodCli + " - " + AllTrim(M->A1_NREDUZ) + " não cadastrado cadastrado na Way. Mensagem de retorno: " + oWS:oWsImportarClientesIBGEResult:ODWSCLIENTES:ODWSCLIENTEIBGE[1]:CSTATUS
			EndIf
			SFLog(cMSG)
		EndIf
	Endif
Return

Static Function SFLog(_sTexto)
*********************
	Local _nHdl    := 0
	Local _sArqLog := "waydata\way.log"
	If file (_sArqLog)
		_nHdl = fOpen(_sArqLog, 1)
	Else
		_nHdl = fCreate(_sArqLog, 0)
	Endif
	fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
	fWrite(_nHdl, DTOS(Date())+" - "+Time()+" - " +_sTexto + chr (13) + chr (10))
	fClose(_nHdl)
Return()

Static Function SendMail(_sCodCli, _sNomeCli)
************************
	Local _sNomeFrom := ""
	Local _sFrom := SuperGetMv("DW_MEDIFRO")
	Local _sDest := ""
	Local oProcess := Nil
    if FwCodEmp() == '01'
		_sNomeFrom := "Diwibom - Integração B2B Unilever."		
		_sDest     := "financeiro@diwibom.com.br;janete@diwibom.com.br"
		_sSubject  :=  "B2B Unilever - Novo cliente cadastrado!!!! "
		oProcess := TWFProcess():New( "B2B", "Integração de Clientes" )
		oProcess:NewTask("B2B", "\workflow\fontes\b2bimpcliente.html") 
		oHtml := oProcess:oHTML
		AAdd( (oHtml:ValByName( "p.codcli"  )), Alltrim(_sCodCli))
		AAdd( (oHtml:ValByName( "p.nomecli" )), Alltrim(_sNomeCli))
	elseIf FwCodEmp() == '03'
		_sNomeFrom := "WB Congelados - Clientes Novos."
		_sDest     := "financeiro@diwibom.com.br;janete@diwibom.com.br" //"valmor.marchi@dwtti.com.br"
		_sSubject  :=  "WB Congelados - Novo cliente cadastrado!!! "
		oProcess := TWFProcess():New( "WB", "Clientes Novos" )
		oProcess:NewTask("WB", "\workflow\fontes\wbnovoclientefinanceiro.html") 
		oHtml := oProcess:oHTML
		AAdd( (oHtml:ValByName( "p.codcli"  )), Alltrim(_sCodCli))
		AAdd( (oHtml:ValByName( "p.nomecli" )), Alltrim(_sNomeCli))
	endIf
	oProcess:cSubject := _sSubject
	oProcess:cFromName:= _sNomeFrom
	oProcess:cFromAddr:= _sFrom
	oProcess:cTo      := _sDest
	oProcess:Start()
	oProcess:Free()  	
Return()
