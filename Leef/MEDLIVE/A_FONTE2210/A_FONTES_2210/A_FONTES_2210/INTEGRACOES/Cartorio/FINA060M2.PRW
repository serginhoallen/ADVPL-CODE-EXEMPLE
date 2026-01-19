#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : FINA060M2                                                   ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Trnasferencia protesto                                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function FINA060M2
// Declaracao de variavel
Local cQuery        :=  ""
Private aCpoInfo    := {}
Private aCampos     := {}
Private aCpoData    := {}
Private oTable      := Nil
Private oMarkBrow   := Nil

If !Pergunte("FINA060F")

    Aviso("Atencao","Operacao cancelada pelo operador",{"Ok"},2)
    Return 

Endif

If TCSQLExec("UPDATE " + RetSqlName('SE1') + " SET E1_OK = '  '") < 0 

	Conout("ERRO AO LIMPAR FLAG DE MARCACAO - " +  TCSQLError())
	Return
	
Endif 

cQuery        :=  "SELECT * FROM " + RetSqlName('SE1') + " WHERE E1_CLIENTE >= '" + MV_PAR03 + "' AND E1_CLIENTE <= '" + MV_PAR04 + "' AND E1_SITUACA <> 'S' AND E1_SALDO > 0 AND E1_VENCREA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND E1_TIPO NOT IN ('NCC')  AND D_E_L_E_T_ <> '*'"


//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF
    
//crio o novo alias
cQuery  :=  ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSE1",.T.,.T.)
DbselectArea("TRBSE1")
TRBSE1->(dbGoTop())

If !Eof()
    While !Eof()
        DBSELECTAREA("SE1")
        Dbgoto(TRBSE1->R_E_C_N_O_)
        // Gravação de LOGS
        If Reclock("SE1",.F.)
            REPLACE E1_JUROS WITH (E1_SALDO*(DATE()-E1_VENCREA)*0.0333333)/100
            REPLACE E1_MULTA WITH (E1_SALDO*0.02)
            MSUNLOCK()
        Endif
        DbselectArea("TRBSE1")
        Dbskip()
    Enddo
Endif

oMarkBrow := FwMarkBrowse():New()
oMarkBrow:SetAlias('SE1')
oMarkBrow:SetFieldMark('E1_OK')
oMarkBrow:SetSemaphore(.T.)
oMarkBrow:SetMenuDef('FINA060M2')
oMarkBrow:SetDescription('Títulos para protesto')
oMarkBrow:AddFilter("Filtro","E1_CLIENTE >= '" + MV_PAR03 + "' .AND. E1_CLIENTE <= '" + MV_PAR04 + "' .AND. E1_SALDO > 0 .AND. E1_VENCREA>=STOD('"+DTOS(MV_PAR01)+"') .AND. E1_VENCREA<=STOD('"+DTOS(MV_PAR02)+"') .AND. (!E1_TIPO $ ('NCC'))" ,.T.,.F.,,.T.)
oMarkBrow:SetAllMark( { || fInvert() } )
oMarkBrow:SetValid( { || fValid() } )





oMarkBrow:Activate()




Return
Static Function fValid()
Local bRet := .T.
If !Empty(SE1->E1_PORTADO)
    Aviso("Atenção","Titulo vinculado a um PORTADOR. Não e possivel realizar a transferencia para cartorio.",{"Ok"},2)
    bRet := .F.
Endif
Return bRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : MenuDef                                                     ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Trnasferencia multipla menu                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   
Static Function MenuDef
Local aRotina := {}

    Add Option aRotina Title 'Envio'                            Action 'u_AutoTra()'         Operation 5 Access 0
    Add Option aRotina Title 'Retorno'                          Action 'u_AutoRet()'         Operation 5 Access 0
    Add Option aRotina Title 'Ajustar MULTA/Juros'              Action 'u_GetDIV()'         Operation 5 Access 0
    Add Option aRotina Title 'Totalizador'                      Action 'u_BTotal()'         Operation 5 Access 0
    

Return(aRotina)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : AUTOTRA                                                     ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Trnasferencia multipla execucao                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Carima geral                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 

User Function BTotal
Local cMarca        := oMark:Mark()
Local nTotal        :=  0
Local nQtdTi        :=  0
Local cQuery        :=  "SELECT * FROM " + RetSqlName('SE1') + " WHERE E1_OK = '" + cMarca + "' AND D_E_L_E_T_ <> '*'"


//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF
    
//crio o novo alias
cQuery  :=  ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSE1",.T.,.T.)
DbselectArea("TRBSE1")
TRBSE1->(dbGoTop())

If !Eof()

    While !Eof()

        nTotal += E1_SALDO
        nQtdTi += 1
        
        Dbskip()

    Enddo

Endif

//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF


Alert("Foram selecionados " + Alltrim(Str(nQtdTi)) + " totalizando R$" + Alltrim(TRANSFORM(nTotal,"@E 999,999,999,999.99")))

Return


User Function AutoTra
// Declaracao de variavel
Local aTit          :=  {}
Local cBanco        :=  ""
Local cAgencia      :=  ""
Local cConta        :=  ""
Local cSituaca      :=  "S" // informar para qual carteira devera ser enviado o titulo 
Local dDataMov      :=  Date()
Local cMarca        := oMark:Mark()
Local oXML
Local cQuery        :=  "SELECT * FROM " + RetSqlName('SE1') + " WHERE E1_OK = '" + cMarca + "' AND D_E_L_E_T_ <> '*'"
Local aArea         := {} 
Local ARET          := {}
//-- Variáveis utilizadas para o controle de erro da rotina automática
Local aErroAuto     := {}
Local cErroRet      := ""
Local nCntErr       := 0
 
Private lMsErroAuto     := .F.
Private lMsHelpAuto     := .T.
Private lAutoErrNoFile  := .T.

AADD(ARET,{"WS_ERR_001","Erro Inesperado, Contate suporte Técnico!"})
AADD(ARET,{"WS_ERR_002","Token de Autenticação Inválido, refaça sua Autenticação!"})
AADD(ARET,{"WS_ERR_101","Erro ao Autenticar Usuario: User ou Senha Inválido!"})
AADD(ARET,{"WS_ERR_102","Erro ao Autenticar Usuário: Host de Origem não Permitido!"})
AADD(ARET,{"WS_ERR_103","Erro ao Autenticar Usuario: Função não Autorizada!"})
AADD(ARET,{"WS_ERR_104","Erro ao Autenticar Usuario: User Bloqueado, Contate suporte Técnico!"})
AADD(ARET,{"WS_ERR_300","Título já estava Cadastrado!"})
AADD(ARET,{"WS_ERR_301","Campo com Informações Incorretas ou Nula"})
AADD(ARET,{"WS_ERR_302","Campo com Informações Preenchidas de Forma Incorretas"})
AADD(ARET,{"WS_ERR_303","Operação Inexistente"})
AADD(ARET,{"WS_ERR_304","Campo com Tamanho Incorreto verifique o Manual"})
AADD(ARET,{"WS_ERR_305","Erro ao Consultar Protesto"})
AADD(ARET,{"WS_ERR_306","Falha de Comunicação com a CENPROT, Por favor tente mais tarde!"})
AADD(ARET,{"WS_ERR_307","Título não pode ser alterado no status: {0}!"})
AADD(ARET,{"WS_ERR_308","Titulo excede tamanho máximo de 16MB"})
AADD(ARET,{"WS_ERR_309","Título não pode ser removido (Está em remessa / Status não permitido)"})
AADD(ARET,{"WS_ERR_310","Erro ao Processar Solicitação com a Central"})
AADD(ARET,{"WS_ERR_311","Não há Títulos, para consultar em sua requisição!"})
AADD(ARET,{"WS_ERR_312","Erro ao Selecionar Apresentante ou sem Acesso: use a tag credenciais->apresentante"})
AADD(ARET,{"WS_ERR_2016","O título já possui {0}"})
AADD(ARET,{"WS_ERR_2017","O título já possui autorização de {0}"})
AADD(ARET,{"WS_SUC_200","Concluído com Sucesso"})
AADD(ARET,{"WS_SUC_201","Titulo Coletado com Sucesso"})
AADD(ARET,{"WS_SUC_101","Autenticado com Sucesso"})
AADD(ARET,{"WS_SUC_102","Aceito Para Operação"})
AADD(ARET,{"WS_SUC_103","Titulo Removido com Sucesso"})
AADD(ARET,{"WS_SUC_202","Protesto Encontrado"})
AADD(ARET,{"WS_SUC_204","Protesto Não Encontrado"})
AADD(ARET,{"WS_SUC_205","Titulo Alterado com Sucesso"})
AADD(ARET,{"WS_INF_201","O Título Não Pode ser Cancelado no Status"})
AADD(ARET,{"WS_INF_202","O Título Não Pode ser Desistido no Status"})
AADD(ARET,{"WS_INF_204","O Título Não Pode ser Removido no Status"})
AADD(ARET,{"WS_INF_203","O Título já foi solicitado para esta Operação"})
AADD(ARET,{"WS_INF_205","O Título Encontra-se COLETADO e não Pode realizar esta Operação Tente (REMOCAO)"})
AADD(ARET,{"WS_INF_206","O Título não pode realizar esta Operação, pois faltam informações do Cartório"})
AADD(ARET,{"INEXISTENTE","Status Integrador"})
AADD(ARET,{"COLETADO","Status Integrador"})
AADD(ARET,{"GERADO","Status Integrador"})
AADD(ARET,{"AGENDADO","Status Integrador"})
AADD(ARET,{"ENVIADO","Status Integrador"})
AADD(ARET,{"CONFIRMADO","Status CRA"})
AADD(ARET,{"DEVOLVIDO","Status CRA"})
AADD(ARET,{"CANCELADO","Status CRA"})
AADD(ARET,{"PAGO","Status CRA"})
AADD(ARET,{"PROTESTADO","Status CRA"})
AADD(ARET,{"RETIRADO","Status CRA"})
AADD(ARET,{"SUSTADO","Status CRA"})
AADD(ARET,{"SUSPENSO","Status CRA"})

//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF
    
//crio o novo alias
cQuery  :=  ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSE1",.T.,.T.)
DbselectArea("TRBSE1")
TRBSE1->(dbGoTop())

If !Eof()

    While !Eof()


DbselectArea("SE1")
Dbgoto(TRBSE1->R_E_C_N_O_)

        If oMark:IsMark(cMarca)
    
            cBanco        :=  E1_PORTADO
            cAgencia      :=  E1_AGEDEP
            cConta        :=  E1_CONTA
                    
            //Chave do título    
            AAdd(aTit, {"E1_PREFIXO",   PadR(E1_PREFIXO,   TamSX3("E1_PREFIXO")[1]),   Nil})
            AAdd(aTit, {"E1_NUM",       PadR(E1_NUM,       TamSX3("E1_NUM")[1]),       Nil})
            AAdd(aTit, {"E1_PARCELA",   PadR(E1_PARCELA,   TamSX3("E1_PARCELA")[1]),   Nil})
            AAdd(aTit, {"E1_TIPO",      PadR(E1_TIPO,      TamSX3("E1_TIPO")[1]),      Nil})
        
            //Informações bancárias        
            AAdd(aTit, {"AUTDATAMOV",   dDataMov,               Nil})
            AAdd(aTit, {"AUTBANCO",     PadR(cBanco,            TamSX3("A6_COD")[1]),       Nil})
            AAdd(aTit, {"AUTAGENCIA",   PadR(cAgencia,          TamSX3("A6_AGENCIA")[1]),   Nil})
            AAdd(aTit, {"AUTCONTA",     PadR(cConta,            TamSX3("A6_NUMCON")[1]),    Nil})
            AAdd(aTit, {"AUTSITUACA",   PadR(cSituaca,          TamSX3("E1_SITUACA")[1]),   Nil})
            AAdd(aTit, {"AUTNUMBCO",    PadR(E1_NUMBCO,         TamSX3("E1_NUMBCO")[1]),    Nil})
            AAdd(aTit, {"AUTGRVFI2",    .T.,                    Nil})
        
            //Carteira descontada deve ser encaminhado o valor de crédito, desconto e IOF já calculados
            //If cSituaca $ "2|7"
            //    AAdd(aTit, {"AUTDESCONT",   000,                Nil})
            //    AAdd(aTit, {"AUTCREDIT",    E1_SALDO,           Nil})
            //    AAdd(aTit, {"AUTIOF",       0,                  Nil})
            //EndIf

            aArea := GetArea()
        
            MsExecAuto({|operacao, titulo| FINA060(operacao, titulo)}, 2, aTit)
        
            If lMsErroAuto

                aErroAuto := GetAutoGRLog()
                
                For nCntErr := 1 To Len(aErroAuto)
                    cErroRet += aErroAuto[nCntErr]
                Next nCntErr
        
                Conout(cErroRet)

            Else
            
                RestArea(aArea)

                // chamada de API para enviar ao CARTORIO 
                oXML := U_ENVIART()

                cRET := Alltrim(oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_ENVIARTITULORESPONSE:_TITULO:_RESPOSTA:_CODIGO:TEXT)

                // Gravação de LOGS
                If Reclock("SE1",.F.)
                    
                    REPLACE E1_CENPRO   WITH oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_ENVIARTITULORESPONSE:_TITULO:_RESPOSTA:_CODIGO:TEXT
                    REPLACE E1_MCENPRO  WITH oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_ENVIARTITULORESPONSE:_TITULO:_RESPOSTA:_MENSAGEM:TEXT
                    REPLACE E1_DTCENPR  WITH DATE()
                    REPLACE E1_HRCENPR  WITH TIME()
                    REPLACE E1_USCENPR  WITH RETCODUSR()
                    REPLACE E1_UNCENPR  WITH USRRETNAME( RETCODUSR() ) 
                    
                    MSUNLOCK()

                Endif

                If aScan(ARET,{|x| x[01] == cRET}) == 0
                    cDESC := "NAO CATALOGADO"
                Else
                    cDESC := ARET[aScan(ARET,{|x| x[01] == cRET})][2]
                Endif

                //Acessa cadastro de cliente
                DbselectArea("SA1")
                Dbsetorder(1)
                Dbgotop()
                Dbseek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)

                If Reclock("ZZ9",.T.)

                    REPLACE ZZ9_FILIAL  WITH    xFilial("ZZ9")
                    REPLACE ZZ9_PREFIX  WITH    SE1->E1_PREFIXO
                    REPLACE ZZ9_NUM     WITH    SE1->E1_NUM
                    REPLACE ZZ9_PARCEL  WITH    SE1->E1_PARCELA
                    REPLACE ZZ9_CLIENT  WITH    SE1->E1_CLIENTE
                    REPLACE ZZ9_LOJA    WITH    SE1->E1_LOJA
                    REPLACE ZZ9_NOME    WITH    SA1->A1_NOME
                    REPLACE ZZ9_ACAO    WITH    "E" 
                    REPLACE ZZ9_DATA    WITH    DATE()
                    REPLACE ZZ9_HORA    WITH    TIME()
                    REPLACE ZZ9_RETORN  WITH    cRET
                    REPLACE ZZ9_DESCRI  WITH    cDESC
                    REPLACE ZZ9_MENSAG  WITH    oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_ENVIARTITULORESPONSE:_TITULO:_RESPOSTA:_MENSAGEM:TEXT
                    REPLACE ZZ9_USUARI  WITH    RETCODUSR() 
                    REPLACE ZZ9_NUSER   WITH    USRRETNAME( RETCODUSR() ) 

                    //REPLACE ZZ9_STATUS  with     IIF(cRET=="WS_SUC_201","I","E")

                Endif

                aTit    := {}
                
            
            EndIf

        EndIf
        
       DbselectArea("TRBSE1")
        Dbskip()

    Enddo

Endif

u_AutoRet()

If TCSQLExec("UPDATE " + RetSqlName('SE1') + " SET E1_OK = '  '") < 0 

	Conout("ERRO AO LIMPAR FLAG DE MARCACAO - " +  TCSQLError())
	Return
	
Endif 

Return Nil

User Function AutoRet
// Declaracao de variavel
Local aTit          :=  {}

Local cMarca        := oMark:Mark()
Local oXML
Local cQuery        :=  "SELECT * FROM " + RetSqlName('SE1') + " WHERE E1_OK = '" + cMarca + "' AND D_E_L_E_T_ <> '*'"
Local aArea         := {} 
Local ARET          := {}
//-- Variáveis utilizadas para o controle de erro da rotina automática

 
Private lMsErroAuto     := .F.
Private lMsHelpAuto     := .T.
Private lAutoErrNoFile  := .T.

AADD(ARET,{"WS_ERR_001","Erro Inesperado, Contate suporte Técnico!"})
AADD(ARET,{"WS_ERR_002","Token de Autenticação Inválido, refaça sua Autenticação!"})
AADD(ARET,{"WS_ERR_101","Erro ao Autenticar Usuario: User ou Senha Inválido!"})
AADD(ARET,{"WS_ERR_102","Erro ao Autenticar Usuário: Host de Origem não Permitido!"})
AADD(ARET,{"WS_ERR_103","Erro ao Autenticar Usuario: Função não Autorizada!"})
AADD(ARET,{"WS_ERR_104","Erro ao Autenticar Usuario: User Bloqueado, Contate suporte Técnico!"})
AADD(ARET,{"WS_ERR_300","Título já estava Cadastrado!"})
AADD(ARET,{"WS_ERR_301","Campo com Informações Incorretas ou Nula"})
AADD(ARET,{"WS_ERR_302","Campo com Informações Preenchidas de Forma Incorretas"})
AADD(ARET,{"WS_ERR_303","Operação Inexistente"})
AADD(ARET,{"WS_ERR_304","Campo com Tamanho Incorreto verifique o Manual"})
AADD(ARET,{"WS_ERR_305","Erro ao Consultar Protesto"})
AADD(ARET,{"WS_ERR_306","Falha de Comunicação com a CENPROT, Por favor tente mais tarde!"})
AADD(ARET,{"WS_ERR_307","Título não pode ser alterado no status: {0}!"})
AADD(ARET,{"WS_ERR_308","Titulo excede tamanho máximo de 16MB"})
AADD(ARET,{"WS_ERR_309","Título não pode ser removido (Está em remessa / Status não permitido)"})
AADD(ARET,{"WS_ERR_310","Erro ao Processar Solicitação com a Central"})
AADD(ARET,{"WS_ERR_311","Não há Títulos, para consultar em sua requisição!"})
AADD(ARET,{"WS_ERR_312","Erro ao Selecionar Apresentante ou sem Acesso: use a tag credenciais->apresentante"})
AADD(ARET,{"WS_ERR_2016","O título já possui {0}"})
AADD(ARET,{"WS_ERR_2017","O título já possui autorização de {0}"})
AADD(ARET,{"WS_SUC_200","Concluído com Sucesso"})
AADD(ARET,{"WS_SUC_201","Titulo Coletado com Sucesso"})
AADD(ARET,{"WS_SUC_101","Autenticado com Sucesso"})
AADD(ARET,{"WS_SUC_102","Aceito Para Operação"})
AADD(ARET,{"WS_SUC_103","Titulo Removido com Sucesso"})
AADD(ARET,{"WS_SUC_202","Protesto Encontrado"})
AADD(ARET,{"WS_SUC_204","Protesto Não Encontrado"})
AADD(ARET,{"WS_SUC_205","Titulo Alterado com Sucesso"})
AADD(ARET,{"WS_INF_201","O Título Não Pode ser Cancelado no Status"})
AADD(ARET,{"WS_INF_202","O Título Não Pode ser Desistido no Status"})
AADD(ARET,{"WS_INF_204","O Título Não Pode ser Removido no Status"})
AADD(ARET,{"WS_INF_203","O Título já foi solicitado para esta Operação"})
AADD(ARET,{"WS_INF_205","O Título Encontra-se COLETADO e não Pode realizar esta Operação Tente (REMOCAO)"})
AADD(ARET,{"WS_INF_206","O Título não pode realizar esta Operação, pois faltam informações do Cartório"})
AADD(ARET,{"INEXISTENTE","Status Integrador"})
AADD(ARET,{"COLETADO","Status Integrador"})
AADD(ARET,{"GERADO","Status Integrador"})
AADD(ARET,{"AGENDADO","Status Integrador"})
AADD(ARET,{"ENVIADO","Status Integrador"})
AADD(ARET,{"CONFIRMADO","Status CRA"})
AADD(ARET,{"DEVOLVIDO","Status CRA"})
AADD(ARET,{"CANCELADO","Status CRA"})
AADD(ARET,{"PAGO","Status CRA"})
AADD(ARET,{"PROTESTADO","Status CRA"})
AADD(ARET,{"RETIRADO","Status CRA"})
AADD(ARET,{"SUSTADO","Status CRA"})
AADD(ARET,{"SUSPENSO","Status CRA"})


//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF
    
//crio o novo alias
cQuery  :=  ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSE1",.T.,.T.)
DbselectArea("TRBSE1")
TRBSE1->(dbGoTop())

If !Eof()

    While !Eof()


        DbselectArea("SE1")
        Dbgoto(TRBSE1->R_E_C_N_O_)

        If oMark:IsMark(cMarca)
            
            RestArea(aArea)

            // chamada de API para enviar ao CARTORIO 
            oXML := U_RETART()

            cRET := Alltrim(oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_CONSULTARTITULORESPONSE:_TITULO:_RESPOSTA:_CODIGO:TEXT)

            // Gravação de LOGS
            If Reclock("SE1",.F.)
                    
                REPLACE E1_CENPRO   WITH oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_CONSULTARTITULORESPONSE:_TITULO:_RESPOSTA:_CODIGO:TEXT
                REPLACE E1_MCENPRO  WITH oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_CONSULTARTITULORESPONSE:_TITULO:_RESPOSTA:_MENSAGEM:TEXT
                REPLACE E1_DTCENPR  WITH DATE()
                REPLACE E1_HRCENPR  WITH TIME()
                REPLACE E1_USCENPR  WITH RETCODUSR()
                REPLACE E1_UNCENPR  WITH USRRETNAME( RETCODUSR() ) 
                    
                MSUNLOCK()

            Endif

            If aScan(ARET,{|x| x[01] == cRET}) == 0
                cDESC := "NAO CATALOGADO"
            Else
                cDESC := ARET[aScan(ARET,{|x| x[01] == cRET})][2]
            Endif

            //Acessa cadastro de cliente
            DbselectArea("SA1")
            Dbsetorder(1)
            Dbgotop()
            Dbseek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)

            If Reclock("ZZ9",.T.)

                REPLACE ZZ9_FILIAL  WITH    xFilial("ZZ9")
                REPLACE ZZ9_PREFIX  WITH    SE1->E1_PREFIXO
                REPLACE ZZ9_NUM     WITH    SE1->E1_NUM
                REPLACE ZZ9_PARCEL  WITH    SE1->E1_PARCELA
                REPLACE ZZ9_CLIENT  WITH    SE1->E1_CLIENTE
                REPLACE ZZ9_LOJA    WITH    SE1->E1_LOJA
                REPLACE ZZ9_NOME    WITH    SA1->A1_NOME
                REPLACE ZZ9_ACAO    WITH    "R" 
                REPLACE ZZ9_DATA    WITH    DATE()
                REPLACE ZZ9_HORA    WITH    TIME()
                REPLACE ZZ9_RETORN  WITH    cRET
                REPLACE ZZ9_DESCRI  WITH    cDESC
                REPLACE ZZ9_MENSAG  WITH    oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_CONSULTARTITULORESPONSE:_TITULO:_RESPOSTA:_MENSAGEM:TEXT
                REPLACE ZZ9_USUARI  WITH    RETCODUSR() 
                REPLACE ZZ9_NUSER   WITH    USRRETNAME( RETCODUSR() ) 

                //REPLACE ZZ9_STATUS  with     IIF(cRET=="WS_SUC_201","I","E")

            Endif

            // Verifica se o retorno foi PAGO 
            // Se foi realiza a baixa do titulo
            If Alltrim(cRET) == "PAGO"
                            
                aBaixa := {}

                aBaixa := {	{"E1_PREFIXO"  ,SE1->E1_PREFIXO             ,Nil    },;
                            {"E1_NUM"      ,SE1->E1_NUM            		,Nil    },;
                            {"E1_TIPO"     ,SE1->E1_TIPO                ,Nil    },;
                            {"AUTMOTBX"    ,"NOR"                  		,Nil    },;
                            {"AUTBANCO"    ,"CX1"                  		,Nil    },;
                            {"AUTAGENCIA"  ,"00001"                		,Nil    },;
                            {"AUTCONTA"    ,"0000000001"           		,Nil    },;
                            {"AUTDTBAIXA"  ,Date()                      ,Nil    },;
                            {"AUTDTCREDITO",Date()                      ,Nil    },;
                            {"AUTHIST"     ,"BAIXA API CARTORIO"        ,Nil    },;
                            {"AUTDESCONT"  ,0  			                ,Nil    },;
                            {"AUTJUROS"    ,0                      		,Nil,.T.},;
                            {"AUTVALREC"   ,SE1->E1_SALDO               ,Nil    }}

                MSExecAuto({|x,y| FINA070(x,y)},aBaixa,3) 

                If (lMsErroAuto == .T.)
                    MostraErro()
                    ConOut(Repl("-", 80))
                    ConOut(PadC("Teste FINA070 finalizado com erro!", 80))
                    ConOut(PadC("Fim: " + Time(), 80))
                    ConOut(Repl("-", 80))
                Else
                    ConOut(Repl("-", 80))
                    ConOut(PadC("Teste FINA070 finalizado com sucesso!", 80))
                    ConOut(PadC("Fim: " + Time(), 80))
                    ConOut(Repl("-", 80))
                EndIf

            Endif

        EndIf
        
        DbselectArea("TRBSE1")
        Dbskip()

    Enddo

Endif

Aviso("Atenção","Processo finalizado verifique os LOGs",{"Ok"},2)

If TCSQLExec("UPDATE " + RetSqlName('SE1') + " SET E1_OK = '  '") < 0 

	Conout("ERRO AO LIMPAR FLAG DE MARCACAO - " +  TCSQLError())
	Return
	
Endif 

Return Nil
