#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLBI002
Status de Pedidos BI

@type function
@author Rafael Scheibler
@since 09/01/2021
@version P12.1.25

@return char
/*/

User function KLLBI002()

    Local lAuto := isBlind()   //   era   .T.  machado 19/09/23
    Private lAuth:= .f.
    
	Default aParam := {"01","0101"}
    if lAuto
	   Prepare Environment Empresa aParam[01] Filial aParam[02] Tables "SX2","SX3","SIX","SX6"
    endif    

	U_KLLBISP( lAuto ) //Status dos pedidos

    if lAuto
	   Reset Environment
    endif   

Return

//Rotina usada para o processamento ou do JOB (lAuto = .t.) ou via Menu
User Function KLLBISP(lAuto)

Local cPerg := PadR("KLLBI002",10)

Private aDados      := {}
Private cMailAdd    := ""


//Processa Reanalises Vencidas e do dia corrente
IF !IsBlind()

    If Pergunte(cPerg,.T.)
        Processa({|| StatusPed(.f.)}, "Carregando dados ... " ) //passo falso pq não é Schedule
    ENDIF
	
ELSE
	StatusPed(lAuto)
ENDIF

//Efetua o envio se houver dados
IF LEN(aDados) > 0 .and. !lAuto
    IF MV_PAR05 == 1 //Envio de E-mail
        ExpExcel(aDados,lAuto,.T.)
    ELSEIF MV_PAR05 == 2 //Gera Excel
        ExpExcel(aDados,lAuto,.F.)
    ENDIF
ELSEIF Len(aDados) > 0 .and. lAuto
    ExpExcel(aDados,lAuto,.T.)
ENDIF

Return

//Processamento 
Static Function StatusPed(lSchedule)

Local cquery1 := ""
Local cquery2 := ""
Local cquery3 := ""
Local cquery4 := ""
Local cAlias  := GetNextAlias()

//SETAR OS VALORES PARA MV_PAR
IF lSchedule

    MV_PAR01 := FirstDate(Date())
    MV_PAR02 := LastDate(Date())

    MV_PAR03 := "      "
    MV_PAR04 := "ZZZZZZ"

ENDIF

cquery1 := "(SELECT DISTINCT C6_PRODUTO,C6_DESCRI,C6_NUM,C6_CLI,NOMECLI,SEGMENTO,DTENTREG,DTFATURAD,C6_QTDENT, VLRFATUR,C6_NOTA,C6_SERIE,STATUS,STATUS2,MES,ANO, '1' AS AUX "
cquery1 += "FROM  (SELECT C6_PRODUTO, C6_DESCRI, C6_NUM,C6_CLI,NOMECLI, SEGMENTO, C6_ENTREG AS DTENTREG, C6_DATFAT AS DTFATURAD, C6_QTDENT, VLRFATUR, C6_NOTA, C6_SERIE, STATUS, STATUS2, MES, ANO "
cquery1 += "FROM  (SELECT C6_PRODUTO, C6_DESCRI, C6_NUM, C6_CLI,B.A1_NOME AS NOMECLI, TRIM((SELECT DISTINCT X5_DESCRI "

cquery1 += "FROM "+RetSqlName("SX5")+" "
cquery1 += "WHERE "+RetSqlName("SX5")+".D_E_L_E_T_ <> '*' "
cquery1 += "AND (SELECT DISTINCT C5_SEGMENT FROM "+RetSqlName("SC5")+" WHERE C5_NUM = C6_NUM AND C5_FILIAL = C6_FILIAL AND "+RetSqlName("SC5")+".D_E_L_E_T_ <> '*') = X5_CHAVE "
cquery1 += "AND X5_TABELA = 'ZB')) AS SEGMENTO, C6_ENTREG,C6_DATFAT,C6_QTDENT,(C6_PRCVEN*C6_QTDENT) AS VLRFATUR,C6_NOTA,C6_SERIE, "

cquery2 := "CASE "
cquery2 += "   WHEN C6_ENTREG = C6_DATFAT THEN 'FATURADO NO PRAZO'  "
cquery2 += "   WHEN C6_ENTREG + 1 = C6_DATFAT THEN 'FATURADO NO PRAZO'  "
cquery2 += "   WHEN C6_ENTREG - 1 = C6_DATFAT THEN 'FATURADO NO PRAZO'  "
cquery2 += "   WHEN C6_ENTREG > C6_DATFAT THEN 'FATURADO ADIANTADO'   " 
cquery2 += "   ELSE 'ATRASADO' END AS STATUS,  "
cquery2 += " CASE  "
cquery2 += "   WHEN C6_QTDENT = C6_QTDVEN THEN 'FATURADO TOTAL'  "
cquery2 += "   WHEN C6_QTDENT <> C6_QTDVEN THEN 'FATURADO PARCIAL'  "  
cquery2 += "   ELSE 'ZZ' END AS STATUS2, " 

cquery3 := " CASE "   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '01' THEN '01-JANEIRO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '02' THEN '02-FEVEREIRO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '03' THEN '03-MARCO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '04' THEN '04-ABRIL'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '05' THEN '05-MAIO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '06' THEN '06-JUNHO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '07' THEN '07-JULHO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '08' THEN '08-AGOSTO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '09' THEN '09-SETEMBRO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '10' THEN '10-OUTUBRO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '11' THEN '11-NOVEMBRO'   
cquery3 += "   WHEN SUBSTRING(C6_DATFAT, 5,2) = '12' THEN '12-DEZEMBRO'   
cquery3 += "   ELSE 'OUTROS' END AS MES, "

cquery4 := " SUBSTRING(C6_DATFAT, 1,4) AS ANO, C6_CF, A.D_E_L_E_T_ AS DEL1, B.D_E_L_E_T_ AS DEL2 " 

cquery4 += " FROM "+RetSqlName("SC6")+" A LEFT OUTER JOIN "+RetSqlName("SA1")+" B ON A.C6_CLI = B.A1_COD  "
cquery4 += " WHERE C6_CF IN ('5101','5102','5118','5122','5124','5401','6101','6102','6107','6109','6111','6116','6118','6119','6122','6124','6401','6501','6933','7101','7127','1201','1410','2201','2202','2410','3201','3211') ) I  "

cquery4 += " WHERE C6_DATFAT LIKE '2%' AND DEL1 <> '*' AND DEL2 <> '*' ) E "
cquery4 += " WHERE DTFATURAD >= '"+DTOS(MV_PAR01)+"' AND DTFATURAD <= '"+DTOS(MV_PAR02)+"' "
cquery4 += " AND C6_NUM >= '"+MV_PAR03+"' AND C6_NUM <= '"+MV_PAR04+"') "

cquery4 += " ORDER BY DTFATURAD,C6_NUM "

cQuery := (cquery1+cquery2+cquery3+cquery4)

memowrite("c:\temp\kllbi002.txt", cquery)

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

While (cAlias)->(!eof())
    aadd(aDados,{(cAlias)->C6_PRODUTO,;
                 (cAlias)->C6_DESCRI,;
                 (cAlias)->C6_NUM,;
                 (cAlias)->C6_CLI,;
                 (cAlias)->NOMECLI,;
                 (cAlias)->SEGMENTO,;
                 (cAlias)->DTENTREG,;
                 (cAlias)->DTFATURAD,;
                 (cAlias)->C6_QTDENT,;
                 (cAlias)->VLRFATUR,;
                 (cAlias)->C6_NOTA,;
                 (cAlias)->C6_SERIE,;
                 (cAlias)->STATUS,;
                 (cAlias)->STATUS2})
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
Local cAssunto	:= "STATUS DOS PEDIDOS"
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
        IIF( !lschedule, Alert( "Não foi possível setar o timeout" ), NIL )
	    Return( .F. )
	EndIf

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	If nErr <> 0
        IIF( !lschedule, Alert( "Erro na conexão no servidor" ), NIL )
	    oServer:smtpDisconnect()
	    Return( .F. )
	EndIf

	// Realiza autenticacao no servidor
    If lAuth
        nErr := oServer:smtpAuth(cUser, cPass)
        If nErr <> 0
            IIF( !lschedule, Alert( "Erro na Autenticação SMTP no servidor" ), NIL )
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
	    IIF( !lschedule, Alert( "Não foi possível enviar o e-mail." ), NIL )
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
Local cEmissao := "De " + dTOC(MV_PAR01) + " ate " + dTOC(MV_PAR02) //DTOC(DATE()) + " - " + TIME()

Local oExcel
Local oExcelApp

Local i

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
cAba    := "Pedidos"
cTabela := "STATUS DOS PEDIDOS " + cEmissao

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"Produto"         ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"Descricao"       ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Pedido"          ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Cod. Cliente"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Nome Cliente"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Segmento"        ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"Data Ent."  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Data Fat."  ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"Quantidade"  ,1,2,.F.)
oExcel:AddColumn(cAba,cTabela,"Valor Fat."  ,1,2,.F.)

oExcel:AddColumn(cAba,cTabela,"Nota"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Serie"  ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"Status"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"Status2"  ,1,1,.F.)

nTotal := len(aDados)
nNoPrazo := 0
nAdiant  := 0
nAtrasa  := 0

For i:=1 to len(aDados)
    oExcel:AddRow(cAba,cTabela,{aDados[i,1],aDados[i,2],aDados[i,3],aDados[i,4],aDados[i,5],aDados[i,6],DTOC(STOD(aDados[i,7])),DTOC(STOD(aDados[i,8])),;
                                aDados[i,9],aDados[i,10],aDados[i,11],aDados[i,12],aDados[i,13],aDados[i,14]})

    nNoPrazo := IIF('NO PRAZO'  $ aDados[i,13],nNoPrazo + 1,nNoPrazo + 0)
    nAdiant  := IIF('ADIANTADO' $ aDados[i,13],nAdiant  + 1,nAdiant  + 0)
    nAtrasa  := IIF('ATRASADO'  $ aDados[i,13],nAtrasa  + 1,nAtrasa  + 0)
    
Next i

//Cria Aba Extra
cAba1    := "Resultado"
cTabela1 := "PERCENTUAL DE PEDIDOS " + cEmissao

// Criação de nova aba 
oExcel:AddworkSheet(cAba1)

// Criação de tabela
oExcel:AddTable (cAba1,cTabela1)

// Criação de colunas 
oExcel:AddColumn(cAba1,cTabela1,"STATUS"        ,1,1,.F.)
oExcel:AddColumn(cAba1,cTabela1,"QUANTIDADE"    ,1,2,.F.) 
oExcel:AddColumn(cAba1,cTabela1,"%"             ,1,1,.F.) 

oExcel:AddRow(cAba1,cTabela1,{"NO PRAZO" ,nNoPrazo  ,(nNoPrazo/nTotal)*100 })
oExcel:AddRow(cAba1,cTabela1,{"ADIANTADO",nAdiant   ,(nAdiant/nTotal) *100 })
oExcel:AddRow(cAba1,cTabela1,{"ATRASADO" ,nAtrasa   ,(nAtrasa/nTotal) *100 })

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

Return
