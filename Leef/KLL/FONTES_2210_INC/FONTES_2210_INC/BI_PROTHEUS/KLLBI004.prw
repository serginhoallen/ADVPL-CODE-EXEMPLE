#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLBI004
OPS FIRMES

@type function
@author Rafael Scheibler
@since 09/01/2021
@version P12.1.25

@return char
/*/

User function KLLBI004
    U_KLLBIOP(.f.)
Return

//Rotina usada para o processamento ou do JOB (lAuto = .t.) ou via Menu
User Function KLLBIOP(lAuto)

Local cPerg := PadR("KLLBI004",10)

Private aDados      := {}
Private cMailAdd    := ""


//Processa Reanalises Vencidas e do dia corrente
IF !IsBlind()

    If Pergunte(cPerg,.T.)
        Processa({|| xProcOPS(.f.)}, "Carregando dados ... " ) //passo falso pq não é Schedule
    ENDIF
	
ELSE
	xProcOPS(lAuto)
ENDIF

lAuto := .f.

//Efetua o envio se houver dados
IF LEN(aDados) > 0 .and. !lAuto

    IF MV_PAR05 == 1 //Envio de E-mail (anexo)
        ExpExcel(aDados,lAuto,.T.)
    ELSEIF MV_PAR05 == 2 //Gera XML Excel
        ExpExcel(aDados,lAuto,.F.)
    ENDIF
ELSEIF Len(aDados) > 0 .and. lAuto
    ExpExcel(aDados,lAuto,.T.)
ENDIF

Return

//Processamento 
Static Function xProcOPS(lSchedule)

Local cquery := ""
Local cAlias  := GetNextAlias()

//SETAR OS VALORES PARA MV_PAR
IF lSchedule

    MV_PAR01 := '              '
    MV_PAR02 := 'ZZZZZZZZZZZZZZ'

    MV_PAR03 := FirstDate(Date())
    MV_PAR04 := LastDate(Date())

ENDIF
    //Verifica se o campo existe
cQuery := "SELECT OP,PRODUTO,EMISSAO,ENTREGA,QUANTIDADE,SETOR,STATUS,TIPOOP,BASECALC,AUTOR,CLASSE_PRODUTO"
cQuery += " FROM "
//----------------------
cQuery += " (SELECT DISTINCT (C2_NUM||C2_ITEM||C2_SEQUEN) AS OP, C2_PRODUTO AS PRODUTO, C2_EMISSAO AS EMISSAO
cQuery += "  , C2_DATPRF AS ENTREGA, C2_QUANT - C2_QUJE AS QUANTIDADE, C2_CLASPRD AS CLASSE_PRODUTO "
cQuery += "  ,CASE "
cQuery += "   WHEN G2_RECURSO LIKE '10%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '11%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '12%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '13%' THEN 'SOLDA VIGA' "
cQuery += "   WHEN G2_RECURSO LIKE '14%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '15%' THEN 'SOLDA VIGA' "
cQuery += "   WHEN G2_RECURSO LIKE '16%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '17%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '18%' THEN 'SOLDA VIGA' "
cQuery += "   WHEN G2_RECURSO LIKE '19%' THEN 'SOLDA' "
cQuery += "   WHEN G2_RECURSO LIKE '20%' THEN 'CORTE' "
cQuery += "   WHEN G2_RECURSO LIKE '21%' THEN 'CORTE' "
cQuery += "   WHEN G2_RECURSO LIKE '28%' THEN 'CORTE' "
cQuery += "   WHEN G2_RECURSO LIKE '24%' THEN 'USINAGEM' "
cQuery += "   WHEN G2_RECURSO LIKE '25%' THEN 'SOLDA VIGA' "
cQuery += "   WHEN G2_RECURSO LIKE '26%' THEN 'DOBRA' "
cQuery += "   WHEN G2_RECURSO LIKE '4%' THEN 'MONTAGEM' "
cQuery += "   WHEN G2_RECURSO LIKE '5%' THEN 'USINAGEM' "
cQuery += "   WHEN G2_RECURSO LIKE '60%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '61%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '62%' THEN 'REBARBA' "
cQuery += "   WHEN G2_RECURSO LIKE '64%' THEN 'DOBRA' "
cQuery += "   WHEN G2_RECURSO LIKE '7%' AND G2_RECURSO NOT IN ('720.01','710','710.01','710.02') THEN 'DOBRA' "
cQuery += "   WHEN G2_RECURSO LIKE '71%' THEN 'EMBUCHAMENTO' "
cQuery += "   WHEN G2_RECURSO LIKE '720%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '82%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '83%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '84%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '85%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '84%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '86%' THEN 'PINTURA LIQUIDA' "
cQuery += "   WHEN G2_RECURSO LIKE '87%' THEN 'PINTURA' "
cQuery += "   WHEN G2_RECURSO LIKE '90%' THEN 'SERVICO EXTERNO' "
cQuery += "   WHEN G2_RECURSO LIKE '93%' THEN 'EXPEDICAO' "
cQuery += "   WHEN G2_RECURSO LIKE '95%' THEN 'FERRAMENTARIA'   "
cQuery += "  ELSE 'NAO CLASSIFICADO' END AS SETOR "
cQuery += "  ,CASE "
cQuery += "   WHEN C2_QUJE = '0' AND C2_DATRF = ' ' THEN 'EM ABERTO' "
cQuery += "   WHEN C2_QUJE <> '0' AND C2_QUJE < C2_QUANT AND C2_DATRF = ' ' THEN 'APONTADA PARCIALMENTE' "
cQuery += "   WHEN C2_QUJE <> '0' AND C2_QUJE < C2_QUANT AND C2_DATRF <> ' ' THEN 'ENCERRADA PARCIALMENTE' "
cQuery += "   WHEN C2_QUJE < C2_QUANT AND C2_DATRF <> ' ' THEN 'ENCERRADA PARCIALMENTE' "
cQuery += "   WHEN C2_QUJE = C2_QUANT AND C2_DATRF <> ' ' THEN 'ENCERRADA TOTALMENTE' "
cQuery += "  ELSE 'NAO CLASSIFICADO' END AS STATUS
cQuery += "  , C2_TPOP AS TIPOOP, TO_NUMBER ('1') AS BASECALC, C2_BATUSR AS AUTOR "
cQuery += "  FROM "+RetSqlName("SC2")+"  O "
cQuery += "  LEFT OUTER JOIN "+RetSqlName("SG2")+"  R ON (C2_PRODUTO = G2_PRODUTO) "
cQuery += "  WHERE O.D_E_L_E_T_ <> '*' AND R.D_E_L_E_T_ <> '*' AND R.G2_OPERAC = '05' AND O.C2_STATUS <> 'U') "
//----------------------
//cQuery += "WHERE (STATUS = 'APONTADA PARCIALMENTE' OR STATUS = 'EM ABERTO') " - AX 14/08/23
cQuery += "WHERE "
cQuery += " OP >= '"+MV_PAR01+"' AND OP <= '"+MV_PAR02+"' "  
cQuery += " AND EMISSAO >= '"+DTOS(MV_PAR03)+"' AND EMISSAO <= '"+DTOS(MV_PAR04)+"' "

cQuery += "ORDER BY OP "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

While (cAlias)->(!eof())
    aadd(aDados,{(cAlias)->OP,(cAlias)->PRODUTO,(cAlias)->EMISSAO,(cAlias)->ENTREGA,(cAlias)->QUANTIDADE,(cAlias)->SETOR,;
    (cAlias)->STATUS,(cAlias)->TIPOOP,(cAlias)->BASECALC,(cAlias)->AUTOR,(cAlias)->CLASSE_PRODUTO})
    (cAlias)->(DBSkip())
Enddo

(cAlias)->(DBCloseArea())

Return


//Gera a mensagem HTML
Static Function GeraHTML(aDados)

Local cHtml := ""
Local cEmissao := DTOC(DATE()) + " - " + TIME()

// CABECALHO E ESTILO DE TABELA
cHtml += ' <!DOCTYPE html>                                                                           '
cHtml += ' <html>                                                                                    '
cHtml += ' <head>                                                                                    '
cHtml += ' <style>                                                                                   '
cHtml += ' table {                                                                                   '
cHtml += '     width:100%;                                                                           '
cHtml += ' }                                                                                         '
cHtml += ' table, th, td {                                                                           '
cHtml += '     border: 1px solid black;                                                              '
cHtml += '     border-collapse: collapse;                                                            '
cHtml += ' }                                                                                         '
cHtml += ' th, td {                                                                                  '
cHtml += '     padding: 15px;                                                                        '
cHtml += '     text-align: left;                                                                     '
cHtml += ' }                                                                                         '
cHtml += ' table#t01 tr:nth-child(even) {                                                            '
cHtml += '     background-color: #eee;                                                               '
cHtml += ' }                                                                                         '
cHtml += ' table#t01 tr:nth-child(odd) {                                                             '
cHtml += '    background-color: #fff;                                                                '
cHtml += ' }                                                                                         '
cHtml += ' table#t01 th {                                                                            '
cHtml += '     background-color: DARKRED;                                                            '
cHtml += '     color: white;                                                                         '
cHtml += ' }                                                                                         '
cHtml += ' </style>                                                                                  '
cHtml += ' </head>                                                                                   '
cHtml += ' <body>                                                                                    '

// MENSAGEM PADRAO
cHtml += ' <p>Este e-mail foi gerado automaticamente pelo sistema ('+cEmissao+'). Qualquer necessidade, entrar em contato com o Administrador do Sistema TOTVS Protheus. </p> '
cHtml += ' <p>ARQUIVO EM FORMATO XML - ABRIR NO EXCEL</p>'

//Finalização Html
cHtml += ' </body>                                                                                   '
cHtml += ' </html>


Return cHtml


//Envia o e-mail
Static Function EnvMail(aDados,lSchedule)

Local oServer
Local oMessage
Local cPopAddr  := GETMV( "ES_POP3") 	// Endereco do servidor POP3
Local cSMTPAddr := GETMV( "ES_SMTP") 	// Endereco do servidor SMTP
Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
Local lSSL      := GETMV( "MV_RELTLS")  	// Usa SSL
Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio
Local cAssunto	:= "FATURAMENTO - CLIENTES"
Local cDestin	:= ""
Local cCopia	:= "rafael.scheibler@safholland.com.br"
Local cBcc		:= ""

Local aDestinatarios := StrTokArr( alltrim(GETMV("ES_USRBI1")), ";" )
Local cCorpoMsg := GeraHTML(aDados)

Local i 

    IF !lSchedule 
        IF MSGYESNO("Deseja enviar somente para você? (SIM)   Ou deseja enviar para todos? (NÃO)","Envio de mensagens")
            cDestin := Alltrim(UsrRetMail(RetCodUsr()))
        ELSE
            //Pega o email de todos os destinatários
            For i:=1 to len(aDestinatarios)
                cDestin += alltrim(UsrRetMail(aDestinatarios[i]))
                if i < len(aDestinatarios)
                    cDestin += ","
                endif
            Next i
        END
    ELSE
        //Pega o email de todos os destinatários
        For i:=1 to len(aDestinatarios)
            cDestin += alltrim(UsrRetMail(aDestinatarios[i]))
            if i < len(aDestinatarios)
                cDestin += ","
            endif
        Next i
    ENDIF

    cDestin := "rafael.scheibler@safholland.com.br"

    if EMPTY(cDestin) .and. !lSchedule
        MSGAlert("Verificar o paramentro ES_USRBI1 - Adicionar usuarios que receberao mensagens.","A T E N Ç Ã O")
        Return
    ENDIF

	oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )
    oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	If oServer:SetSMTPTimeout(nSMTPTime) != 0
        IIF( !Schedule, Alert( "Não foi possível setar o timeout" ), NIL )
	    Return( .F. )
	EndIf

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	If nErr <> 0
        IIF( !Schedule, Alert( "Erro na conexão no servidor" ), NIL )
	    oServer:smtpDisconnect()
	    Return( .F. )
	EndIf

	// Realiza autenticacao no servidor
    If lAuth
        nErr := oServer:smtpAuth(cUser, cPass)
        If nErr <> 0
            IIF( !Schedule, Alert( "Erro na Autenticação SMTP no servidor" ), NIL )
            oServer:smtpDisconnect()
            Return( .F. )
	    EndIf
	EndIf

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cCorpoMsg
    
    If oMessage:AttachFile( cArqAnexo ) < 0
        IIF( !lSchedule , Alert( "Não foi possível anexar o arquivo " + cArqAnexo ), NIL )
        //Return( .F. )
    EndIf

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	If nErr <> 0
	    IIF( !Schedule, Alert( "Não foi possível enviar o e-mail." ), NIL )
	    oServer:smtpDisconnect()
	    Return( .F. )
    Else
        Alert("E-mails enviados com sucesso!")
	EndIf

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return


//Rotina para exportar para Excel
Static Function ExpExcel(aDados,lSchedule,lEmail)

Local cArquivo  := CriaTrab(NIL,.F.)+".xml"
Local cPath     := IIF(!lSchedule,GetTempPath(),"\SYSTEM\")
Local cEmissao  := "De " + dTOC(MV_PAR03) + " ate " + dTOC(MV_PAR04) //DTOC(DATE()) + " - " + TIME()
Local cFilSB1   := xFilial("SB1")
Local cFilSB5   := xFilial("SB5")
Local cFilSX5   := xFilial("SX5")
Local cFamDescr := ""
Local oExcel
Local oExcelApp

Local i
Local _cDescri := ""

Private cArqAnexo := ""

aColunas := {}
aLocais := {} 
oBrush1 := TBrush():New(, RGB(193,205,205))
 
// Verifica se o Excel está instalado na máquina
If !ApOleClient("MSExcel") .and. !lSchedule
    MsgAlert("Microsoft Excel não instalado!")
    Return
EndIf

oExcel  := FWMSExcel():New()
cAba    := "OPs"
cTabela := "OPS FIRMES - " + cEmissao

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

//OP,PRODUTO,EMISSAO,ENTREGA,QUANTIDADE,SETOR,STATUS,TIPOOP,BASECALC,AUTOR

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"OP"         ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"PRODUTO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DESCRICAO"  ,1,1,.F.)
//---------------------------------
oExcel:AddColumn(cAba,cTabela,"CLASSIFICACAO DE OP"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"FAMILIA DE PRODUTO"  ,1,1,.F.)
//---------------------------------
oExcel:AddColumn(cAba,cTabela,"EMISSAO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ENTREGA"    ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"QUANTIDADE" ,3,2,.F.) 

oExcel:AddColumn(cAba,cTabela,"SETOR"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"STATUS"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"TIPOOP"    ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"BASECALC" ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"AUTOR"    ,1,1,.F.) 

DBSELECTAREA( "SB1" )
dbsetorder(1)
DBSELECTAREA( "SB5" )
dbsetorder(1)
DBSELECTAREA( "SX5" )
dbsetorder(1)

For i:=1 to len(aDados)
    //----------------
    sb1->(dbseek(cFilSB1+aDados[i,2]))
    _cDescri := sb1->b1_desc 
    sb5->(dbseek(cFilSB5+aDados[i,2]))
    cB5CodFam:=sb5->b5_codfam

    SX5->(dbseek(cFilSX5+"0B"+cB5CodFam))
    cFamDescr:=SX5->X5_DESCRI
    //----------------
    //                       1                 2              3                  4                5                    6
    //aadd(aDados,{(cAlias)->OP,(cAlias)->PRODUTO,(cAlias)->EMISSAO,(cAlias)->ENTREGA,(cAlias)->QUANTIDADE,(cAlias)->SETOR,;
    //(cAlias)->STATUS,(cAlias)->TIPOOP,(cAlias)->BASECALC,(cAlias)->AUTOR,(cAlias)->CLASSE_PRODUTO})
    //           7                8                  9                  10                 11
    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { aDados[i,1],;
                                  aDados[i,2],; 
                                  _cDescri,;
                                  aDados[i,11],;
                                  cFamDescr,;
                                  aDados[i,3],; 
                                  aDados[i,4],; 
                                  aDados[i,5],;
                                  aDados[i,6],;
                                  aDados[i,7],;
                                  aDados[i,8],;
                                  aDados[i,9],;
                                  IIF(!EMPTY(aDados[i,10]), PswChave(adados[i,10]), " ") })

Next i

If !Empty(oExcel:aWorkSheet)

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)

    IF !lSchedule
 
        CpyS2T("\SYSTEM\"+cArquivo, cPath)

        if lEmail
            cArqAnexo := "\SYSTEM\"+cArquivo
            Processa({|| EnvMail(aDados,lSchedule)}, "Enviando e-mail ... " ) 
        else
            oExcelApp := MsExcel():New()
            oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
            oExcelApp:SetVisible(.T.)
        endif

    ELSE
        cArqAnexo := "\SYSTEM\"+cArquivo
        EnvMail(aDados,lSchedule)

        //Apago o arquivo enviado
        FERASE(cArqAnexo)

    ENDIF

EndIf
