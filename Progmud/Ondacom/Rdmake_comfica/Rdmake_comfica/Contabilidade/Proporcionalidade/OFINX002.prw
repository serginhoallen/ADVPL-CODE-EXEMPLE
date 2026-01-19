#include 'Protheus.ch'
#include 'topConn.ch'

/*/OFINX002
Função que realiza os Lançamentos na 
    registros cadastrados na rotina de Re-calculo

@Author : Cleiton Costa   
@Since  : 11/03/2025
/*/
User Function OFINX002()
	Local aParamBox := {}
	Local aParamRet := {}
    Local lRet      := .T.
    Local nDiasAlt  := SuperGetMV("OC_DIASALT",.F.,90) 

    aAdd(aParamBox,{1,"Periodo De"       ,FirstDay(dDatabase) ,"@D","","","",50,.F.}) //Tipo data  - MV_PAR01
	aAdd(aParamBox,{1,"Periodo Até"      ,         dDatabase  ,"@D","","","",50,.F.}) //Tipo data  - MV_PAR02

    While .T.
        lRet := .T.

        if Parambox(aParambox,"Parametros",@aParamRet,,,,,,,,,.T.)

            ///Verifica se Data De está vazia
			if AllTrim(DToC(MV_PAR01)) == "/  /" 
				MsgAlert("A Data De está vazia! Favor informar Data De.","Atenção")
                lRet := .F.
            Else
                
                ///Verifica se Data Até está vazia
                if AllTrim(DToC(MV_PAR02)) == "/  /" 
                    MsgAlert("A Data Até está vazia! Favor informar Data Até.","Atenção")
                    lRet := .F.
                Else
                    
                    if DateDiffDay(MV_PAR01,Date()) > nDiasAlt .Or. ;
                       DateDiffDay(MV_PAR02,Date()) > nDiasAlt
                       
                       MsgAlert("Não é possivel gerar Lançamentos com mais de "+AllTrim(Str(nDiasAlt))+" Dias."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+;
                                "Favor verifique o periodo informado.","Atenção")
                       lRet := .F.      

                    Else

                        ///Verifica se Data De é Maior que Data Até
                        if MV_PAR01 > MV_PAR02
                            MsgAlert("A Data De é maior que Data Até! Favor verifique o valor informado.","Atenção")
                            lRet := .F.     
                        Endif
                    Endif
                Endif
			Endif

            ///Se tudo der certo
            if lRet
                Processa( { || PesqDados(MV_PAR01,MV_PAR02) }, 'Processando Itens...', 'Aguarde...') 
                Exit
            Endif
        Else
            MsgAlert("Parametros não informados.","Atenção")
            Exit
        Endif
    EndDo
Return



/*/OFINX002
Função que Pesquisa os dados de acordo com a competencia informada
    E cadastra na tabela da rotina de Recalculo de Impostos
@Author : Cleiton Costa
@Since  : 11/03/2025
/*/
Static Function PesqDados(dDataDe,dDataAte)
    
    ////////////////////////
    /// Variaveis Gerais ///
    ////////////////////////

        Local cQryZZJ       := ""
        Local lRet          := .F.

    /////////////////////
    /// Variaveis Log ///
    /////////////////////

        Local cLog          := ""
        Local cUserName 	:= LogUserName()
	    Local cTime 		:= Time()
	    Local cData 		:= DATE()
	    Local cNome 		:= UsrFullName(__cUserID )

        ///Inicio do Log 
            cLog += "--------------------------------------------------------------------------------------------------------------------------------"+CHR(13)+CHR(10)
            cLog += "INICIO DE LOG RE-CALCULO CUMULATIVO"          +      CHR(13)+CHR(10)
            cLog += "--------------------------------------------------------------------------------------------------------------------------------"+CHR(13)+CHR(10)
            cLog += " Usuario  =>  : " + cUserName 	+                     CHR(13)+CHR(10)
            cLog += " Nome    =>  : "  + cNome 	    +                     CHR(13)+CHR(10)
            cLog += OemToAnsi(" Horario  =>  : ")   + cTime 	   +      CHR(13)+CHR(10)
            cLog += OemToAnsi(" Data     =>  : ")   + DTOC(cData)  +      CHR(13)+CHR(10)
            cLog += "--------------------------------------------------------------------------------------------------------------------------------"+CHR(13)+CHR(10)+CHR(13)+CHR(10)

    //////////////////////////////////////////
    /// Busca os Dados para serem Lançados ///
    //////////////////////////////////////////
    
        ///Se tabela aberta, Fecha tabela   
        if Select("QRYZZJ") > 0
            QRYZZJ->(DbCloseArea())
        Endif

        ///Query buscando os dados
        cQryZZJ := " SELECT R_E_C_N_O_ AS RecZZJ, * FROM "+RetSQLName("ZZJ")+" AS ZZJ "
        cQryZZJ += " WHERE ZZJ_DATA BETWEEN '"+DToS(dDataDe)+"' AND '"+DToS(dDataAte)+"' "
        cQryZZJ += " AND ZZJ.D_E_L_E_T_ <> '*' "
        cQryZZJ := ChangeQuery(cQryZZJ)

        TcQuery cQryZZJ New Alias "QRYZZJ"

        While QRYZZJ->(!EOF()) 

            ///Se ainda não foi lançado      
            if QRYZZJ->ZZJ_STATUS == "0"
                
                lRet := ExecAuto("QRYZZJ",3)

                ///Monta Log do Processo
                    if lRet 
                        cLog   += OemToAnsi("==     OK     == | ")
                        cLog   += OemToAnsi("== REGISTRO: "+QRYZZJ->ZZJ_COD+" INCLUIDO: CONTABILIZADO COM SUCESSO.") + CHR(13) + CHR(10)

                        ///Atualiza Status do Registro na ZZJ
                            ZZJ->(DbGoTo(QRYZZJ->RecZZJ)) //<== Posiciona no Registro
                            Reclock("ZZJ",.F.)
                                ZZJ->ZZJ_DATA   := dDataBase  //<== Atualiza a Data de Lançamento
                                ZZJ->ZZJ_STATUS := "1"        //<== Contabilizado
                            ZZJ->(MsUnlock())

                    Else
                        cLog   += OemToAnsi("==    ERRO    == | ")
                        cLog   += OemToAnsi("== REGISTRO: "+QRYZZJ->ZZJ_COD+" INCLUIDO: FALHA NA CONTABILIZACAO.") + CHR(13) + CHR(10)
                        cLog   += OemToAnsi(ErrorLog()) + CHR(13) + CHR(10)
                    Endif
            Endif

            QRYZZJ->(DbSkip())
        EndDo
        QRYZZJ->(DbCloseArea())

        ///Final do Log 
            cLog += CHR(13)+CHR(10) + "--------------------------------------------------------------------------------------------------------------------------------"+CHR(13)+CHR(10)
            cLog += "FINAL DE LOG RE-CALCULO CUMULATIVO"           +     CHR(13)+CHR(10)
            cLog += "--------------------------------------------------------------------------------------------------------------------------------"+CHR(13)+CHR(10)
            cLog += " Usuario  =>  : " + cUserName 	+                    CHR(13)+CHR(10)
            cLog += " Nome    =>  : "  + cNome 	    +                    CHR(13)+CHR(10)
            cLog += OemToAnsi(" Horario  =>  : ")   + Time() 	   +     CHR(13)+CHR(10)
            cLog += OemToAnsi(" Data     =>  : ")   + DTOC(DATE()) +     CHR(13)+CHR(10)
            cLog += "--------------------------------------------------------------------------------------------------------------------------------"+CHR(13)+CHR(10)
        
        ///Constroe tela e arquivo de Log
        zMsgLog(cLog,"Log Re-Calculo Cumulativo",2,.F.)

    FWAlertSuccess("Fim do Processo de Re-Calculo.","Sucesso")
Return



/*/ExecAuto
Rotina que Executa ExecAuto da rotina CTBA102.  
@Author : Cleiton Costa
@Since  : 11/03/2025
/*/
Static Function ExecAuto(cAlias,nOpc)

    Local aArea         := GetArea()
    Local aCab          := {}
    Local aItens        := {}
    Local lRet          := .T.

    Private lMsErroAuto := .F.
    Private lMsHelpAuto := .T.
    Private CTF_LOCK    :=  0
    Private lSubLote    := .T.

    ///////////////////////  
    /// Se for Inclusão ///
    ///////////////////////

        if nOpc == 3

            ///Cabeçalho 
                aAdd(aCab, {'DDATALANC'  , dDataBase            ,NIL} )
                aAdd(aCab, {'CLOTE'      , (cAlias)->ZZJ_LOTE   ,NIL} )
                aAdd(aCab, {'CSUBLOTE'   , (cAlias)->ZZJ_SBLOTE ,NIL} )
                aAdd(aCab, {'CPADRAO'    , ''                   ,NIL} )
                aAdd(aCab, {'NTOTINF'    , 0                    ,NIL} )
                aAdd(aCab, {'NTOTINFLOT' , 0                    ,NIL} )
            
            ///Itens
                aAdd(aItens,{ {'CT2_FILIAL'  , (cAlias)->ZZJ_FILIAL   , NIL},;
                              {'CT2_DOC'     , (cAlias)->ZZJ_DOC      , NIL},; 
                              {'CT2_LINHA'   , (cAlias)->ZZJ_LINHA    , NIL},; 
                              {'CT2_MOEDLC'  , (cAlias)->ZZJ_MOEDLC   , NIL},;
                              {'CT2_DC'      , (cAlias)->ZZJ_DC       , NIL},;
                              {'CT2_DEBITO'  , (cAlias)->ZZJ_DEBITO   , NIL},;
                              {'CT2_CREDIT'  , (cAlias)->ZZJ_CREDIT   , NIL},;
                              {'CT2_VALOR'   , (cAlias)->ZZJ_VALOR    , NIL},;
                              {'CT2_ORIGEM'  , (cAlias)->ZZJ_ORIGEM   , NIL},;
                              {'CT2_HP'      , (cAlias)->ZZJ_HP       , NIL},;
                              {'CT2_CONVER'  , (cAlias)->ZZJ_CONVER   , NIL},;
                              {'CT2_HIST'    , (cAlias)->ZZJ_HIST     , NIL},;
                              {'CT2_CCD'     , (cAlias)->ZZJ_CCD      , NIL},;
                              {'CT2_ITEMD'   , (cAlias)->ZZJ_ITEMD    , NIL},;
                              {'CT2_EMPORI'  , (cAlias)->ZZJ_EMPORI   , NIL},;
                              {'CT2_FILORI'  , (cAlias)->ZZJ_FILORI   , NIL},;
                              {'CT2_TPSALD'  , (cAlias)->ZZJ_TPSALD   , NIL},;
                              {'CT2_SEQUEN'  , (cAlias)->ZZJ_SEQUEN   , NIL},;
                              {'CT2_MANUAL'  , (cAlias)->ZZJ_MANUAL   , NIL},;
                              {'CT2_ROTINA'  , (cAlias)->ZZJ_ROTINA   , NIL},;
                              {'CT2_AGLUT'   , (cAlias)->ZZJ_AGLUT    , NIL},;
                              {'CT2_LP'      , (cAlias)->ZZJ_LP       , NIL},;
                              {'CT2_SEQHIS'  , (cAlias)->ZZJ_SEQHIS   , NIL},;
                              {'CT2_SEQLAN'  , (cAlias)->ZZJ_SEQLAN   , NIL},;
                              {'CT2_VLR01'   , (cAlias)->ZZJ_VLR01    , NIL},;
                              {'CT2_CRCONV'  , (cAlias)->ZZJ_CRCONV   , NIL},;
                              {'CT2_KEY'     , (cAlias)->ZZJ_KEY      , NIL},;
                              {'CT2_DTCV3'   , dDataBase              , NIL},;
                              {'CT2_INCOS'   , (cAlias)->ZZJ_INCONS   , NIL},;
                              {'CT2_XZZJNO'  , (cAlias)->ZZJ_COD      , NIL} ;
                            }) 
        Endif

    ///ExecAuto 
        MSExecAuto({|x, y,z| CTBA102(x,y,z)}, aCab ,aItens, nOpc)

        If lMsErroAuto
            lRet := .F.
        Else
            lRet := .T.
        Endif

    RestArea(aArea)

Return lRet

//=========================================================================
/*/ ErrorLog
Prepara Error Log
@Autor Rodrigo Salomão
@Data 22/08/2024
/*/
//=========================================================================
Static Function ErrorLog()

    Local cErrorLog := ""

    cErrorLog := MostraErro(GetSrvProfString("Startpath",""),"ZZERRORLOG")

    FErase(GetSrvProfString("Startpath","")+"ZZERRORLOG.txt")

Return cErrorLog


/*/{Protheus.doc} zMsgLog
Função que mostra uma mensagem de Log com a opção de salvar em txt
@type function
@author Atilio 
@since 14/04/2017
@version 1.0
@param cMsg, character, Mensagem de Log
@param cTitulo, character, Título da Janela
@param nTipo, numérico, Tipo da Janela (1 = Ok; 2 = Confirmar e Cancelar)
@param lEdit, lógico, Define se o Log pode ser editado pelo usuário
@return lRetMens, Define se a janela foi confirmada
@example
    u_zMsgLog("Daniel Teste 123", "Título", 1, .T.)
    u_zMsgLog("Daniel Teste 123", "Título", 2, .F.)
/*/
Static Function zMsgLog(cMsg, cTitulo, nTipo, lEdit)
    Local lRetMens := .F.
    Local oDlgMens
    Local oBtnOk, cTxtConf := ""
    Local oBtnCnc, cTxtCancel := ""
    Local oBtnSlv
    Local oFntTxt := TFont():New("Tahoma",,-012,,.F.,,,,,.F.,.F.)
    Local oMsg   
    Default cMsg    := "..."
    Default cTitulo := "zMsgLog"
    Default nTipo   := 1 // 1=Ok; 2= Confirmar e Cancelar
    Default lEdit   := .F.
     
    //Definindo os textos dos botões
    If(nTipo == 1)
        cTxtConf:='&Ok'
    Else
        cTxtConf:='&Confirmar'
        cTxtCancel:='C&ancelar'
    EndIf
 
    //Criando a janela centralizada com os botões
    DEFINE MSDIALOG oDlgMens TITLE cTitulo FROM 000, 000  TO 400, 600 COLORS 0, 16777215 PIXEL
        //Get com o Log
        @ 002, 004 GET oMsg VAR cMsg OF oDlgMens MULTILINE SIZE 294, 169 FONT oFntTxt COLORS 0, 16777215 HSCROLL PIXEL
        If !lEdit                                              
            oMsg:lReadOnly := .T.                               
        EndIf
         
        //Se for Tipo 1, cria somente o botão OK
        If (nTipo==1)
            @ 177, 246 BUTTON oBtnOk  PROMPT cTxtConf   SIZE 051, 019 ACTION (lRetMens:=.T., oDlgMens:End()) OF oDlgMens PIXEL
         
        //Senão, cria os botões OK e Cancelar
        ElseIf(nTipo==2)
            @ 177, 246 BUTTON oBtnOk  PROMPT cTxtConf   SIZE 051, 009 ACTION (lRetMens:=.T., oDlgMens:End()) OF oDlgMens PIXEL
            @ 187, 246 BUTTON oBtnCnc PROMPT cTxtCancel SIZE 051, 009 ACTION (lRetMens:=.F., oDlgMens:End()) OF oDlgMens PIXEL
        EndIf
         
        //Botão de Salvar em Txt
        @ 177, 004 BUTTON oBtnSlv PROMPT "&Salvar em .txt" SIZE 051, 019 ACTION (fSalvArq(cMsg, cTitulo)) OF oDlgMens PIXEL
    ACTIVATE MSDIALOG oDlgMens CENTERED
 
Return lRetMens
 
/*-----------------------------------------------*
 | Função: fSalvArq                              |
 | Descr.: Função para gerar um arquivo texto    |
 *-----------------------------------------------*/
 
Static Function fSalvArq(cMsg, cTitulo)
    Local cFileNom :='\x_arq_'+dToS(Date())+StrTran(Time(),":")+".txt"
    Local lOk      := .T.
    Local cTexto   := ""
     
    //Pegando o caminho do arquivo
    cFileNom := cGetFile( "Arquivo TXT *.txt | *.txt", "Arquivo .txt...",,'',.T., GETF_LOCALHARD)
 
    //Se o nome não estiver em branco    
    If !Empty(cFileNom)
        //Teste de existência do diretório
        If !ExistDir(SubStr(cFileNom,1,RAt('\',cFileNom)))
            Alert("Diretório não existe:" + CRLF + SubStr(cFileNom, 1, RAt('\',cFileNom)) + "!")
            Return
        EndIf
         
        //Montando a mensagem
        cTexto :=  cMsg 
         
        //Testando se o arquivo já existe
        If File(cFileNom)
            lOk := MsgYesNo("Arquivo já existe, deseja substituir?", "Atenção")
        EndIf
         
        If lOk
            MemoWrite(cFileNom, cTexto)
            MsgInfo("Arquivo Gerado com Sucesso:"+CRLF+cFileNom,"Atenção")
        EndIf
    EndIf
Return
