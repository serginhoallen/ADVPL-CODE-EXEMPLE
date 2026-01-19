#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLA002
Rotina de Exportação dados Excel - Vendas Faturamento
Solic: Edson Monteiro

@type function
@author Rafael Scheibler
@since 08/06/2021
@version P12.1.25

@return char
/*/

User Function KLLA002

Local cPerg := PadR("KLLA002",10)

Private aDados      := {}
Private cMailAdd    := ""

If Pergunte(cPerg,.T.)
    Processa({|| ProcFat()}, "Carregando dados ... " )
Else
    Return
ENDIF
	
//Efetua o envio se houver dados
IF LEN(aDados) > 0
    IF MV_PAR05 == 1 //TELA
        ExpExcel(aDados,.F.)
    ELSEIF MV_PAR05 == 2 //EMAIL
        ExpExcel(aDados,.T.)
    ENDIF
ELSE
    MSGAlert("Não há dados para exibir ou enviar!","A T E N Ç Ã O")
ENDIF

Return

//Processamento 
Static Function ProcFat

Local cQuery := ""
Local cAlias  := GetNextAlias()

Local cTabSX5 := RetSqlName("SX5")
Local cTabSA1 := RetSqlName("SA1")
Local cTabSC5 := RetSqlName("SC5")
Local cTabSC6 := RetSqlName("SC6")

Local cCFOP := "'" + (StrTran(GETMV("ES_CFOPFAT"),";","','")) + "'" //Busca CFOPs do Faturamento

cQuery := "SELECT DISTINCT C6_FILIAL FILIAL,C6_PRODUTO PRODUTO,C6_DESCRI DESCRICAO,C6_NUM PEDIDO,C6_CLI CLIENTE ,NOME_CLIENTE,SEGMENTO,DATA_ENTREGA,DATA_FAT,C6_QTDENT QTD_ENTREGA,VALOR_FATURADO,C6_NOTA NOTA,C6_SERIE SERIE "
cQuery += "FROM ( "
cQuery += "    SELECT C6_FILIAL,C6_PRODUTO, C6_DESCRI, C6_NUM,C6_CLI,NOME_CLIENTE, SEGMENTO, C6_ENTREG AS DATA_ENTREGA, C6_DATFAT AS DATA_FAT,C6_QTDENT, VALOR_FATURADO, C6_NOTA, C6_SERIE, STATUS, STATUS_2, MES, ANO "
cQuery += "    FROM ( "
cQuery += "        SELECT C6_FILIAL,C6_PRODUTO, "
cQuery += "        C6_DESCRI, "
cQuery += "        C6_NUM, "
cQuery += "        C6_CLI, "
cQuery += "        B.A1_NOME AS NOME_CLIENTE, "
cQuery += "        TRIM((SELECT DISTINCT X5_DESCRI FROM "+cTabSX5+" SX5"
cQuery += "              WHERE SX5.D_E_L_E_T_ <> '*' "
cQuery += "              AND (SELECT DISTINCT C5_SEGMENT FROM "+cTabSC5+" SC5 "
cQuery += "                   WHERE C5_NUM = C6_NUM AND C5_FILIAL = C6_FILIAL AND SC5.D_E_L_E_T_ <> '*') = X5_CHAVE "
cQuery += "        AND X5_TABELA = 'ZB')) AS SEGMENTO, "
cQuery += "        C6_ENTREG, "
cQuery += "        C6_DATFAT, "
cQuery += "        C6_QTDENT, "
cQuery += "        (C6_PRCVEN*C6_QTDENT) AS VALOR_FATURADO, "
cQuery += "        C6_NOTA, "
cQuery += "        C6_SERIE, "
cQuery += "        CASE  "
cQuery += "          WHEN C6_ENTREG = C6_DATFAT THEN 'NO PRAZO' "
cQuery += "          WHEN C6_ENTREG + 1 = C6_DATFAT THEN 'NO PRAZO' "
cQuery += "          WHEN C6_ENTREG - 1 = C6_DATFAT THEN 'NO PRAZO' "
cQuery += "          WHEN C6_ENTREG > C6_DATFAT THEN 'ADIANTADO' "
cQuery += "          ELSE 'ATRASADO' "
cQuery += "        END AS STATUS, "
cQuery += "        CASE  "
cQuery += "          WHEN C6_QTDENT = C6_QTDVEN THEN 'FAT TOTAL' "
cQuery += "          WHEN C6_QTDENT <> C6_QTDVEN THEN 'FAT PARCIAL' "
cQuery += "          ELSE 'ZZ' "
cQuery += "        END AS STATUS_2, "
cQuery += "        CASE "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '01' THEN '01-JAN' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '02' THEN '02-FEV' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '03' THEN '03-MAR' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '04' THEN '04-ABR' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '05' THEN '05-MAI' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '06' THEN '06-JUN' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '07' THEN '07-JUL' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '08' THEN '08-AGO' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '09' THEN '09-SET' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '10' THEN '10-OUT' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '11' THEN '11-NOV' "
cQuery += "          WHEN SUBSTR (C6_DATFAT, 5,2) = '12' THEN '12-DEZ' "
cQuery += "          ELSE 'OUTROS' "
cQuery += "        END AS MES, "
cQuery += "        SUBSTR (C6_DATFAT, 1,4) AS ANO, "
cQuery += "        C6_CF, "
cQuery += "        A.D_E_L_E_T_ AS DEL1, "
cQuery += "        B.D_E_L_E_T_ AS DEL2 "
        
cQuery += "        FROM "+cTabSC6+" A "
cQuery += "        LEFT OUTER JOIN "+cTabSA1+" B ON A.C6_CLI = B.A1_COD "
        
cQuery += "        WHERE C6_CF IN ("+cCFOP+") "
        
cQuery += "        ) I "
        
cQuery += "        WHERE C6_DATFAT LIKE '2%' "
cQuery += "        AND DEL1 <> '*' "
cQuery += "        AND DEL2 <> '*' "
         
cQuery += "        ) E "
cQuery += "WHERE DATA_FAT >= '"+DTOS(MV_PAR01)+"' AND DATA_FAT <= '"+DTOS(MV_PAR02)+"' "
cQuery += "AND C6_FILIAL >= '"+MV_PAR03+"' AND C6_FILIAL <= '"+MV_PAR04+"' "

cQuery += "ORDER BY C6_FILIAL,DATA_FAT,C6_NUM "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

While (cAlias)->(!eof())
    aadd(aDados,{(cAlias)->FILIAL,(cAlias)->PRODUTO,(cAlias)->DESCRICAO,(cAlias)->PEDIDO,(cAlias)->CLIENTE,(cAlias)->NOME_CLIENTE,(cAlias)->SEGMENTO,STOD((cAlias)->DATA_ENTREGA),STOD((cAlias)->DATA_FAT),(cAlias)->QTD_ENTREGA,(cAlias)->VALOR_FATURADO,(cAlias)->NOTA,(cAlias)->SERIE})
    (cAlias)->(DBSkip())
Enddo

(cAlias)->(DBCloseArea())

Return


//Gera a mensagem HTML
Static Function GeraHTML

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
Static Function EnvMail(aDados)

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

Local lAuth     := .t.

Local cAssunto	:= "FATURAMENTO"
Local cDestin	:= ""
Local cCopia	:= ""
Local cBcc		:= ""

Local cCorpoMsg := GeraHTML()
     
    IF MSGYESNO("Deseja enviar somente para você? (SIM) Ou para outros? (NÃO)","Envio de mensagens")
        cDestin := Alltrim(UsrRetMail(RetCodUsr()))
    ELSE
        lValida := .f.

        While !lValida
            cDestin := FwInputBox("Digite os endereços (separe por ponto e vígula[;] )?", cCopia)

            aValida := STRTOKARR( cDestin , ";" )
            lValida := xValEml(aValida)

            if !lValida
                MsgAlert("Verifique os endereços de e-mail!","E R R O")
                cDestin := ""
            else
                cCopia := Alltrim(UsrRetMail(RetCodUsr()))
            endif

        EndDo
    END

	oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )
    oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	If oServer:SetSMTPTimeout(nSMTPTime) != 0
        Alert( "Não foi possível setar o timeout" )
	    Return( .F. )
	EndIf

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	If nErr <> 0
        Alert( "Erro na conexão no servidor" )
	    oServer:smtpDisconnect()
	    Return( .F. )
	EndIf

	// Realiza autenticacao no servidor
    If lAuth
        nErr := oServer:smtpAuth(cUser, cPass)
        If nErr <> 0
            Alert( "Erro na Autenticação SMTP no servidor" )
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
        Alert( "Não foi possível anexar o arquivo " + cArqAnexo )
        Return( .F. )
    EndIf

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	If nErr <> 0
	    Alert( "Não foi possível enviar o e-mail." )
	    oServer:smtpDisconnect()
	    Return( .F. )
    Else
        Alert("E-mails enviados com sucesso!")
	EndIf

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return


//Rotina para exportar para Excel
Static Function ExpExcel(aDados,lEmail)

Local cArquivo  := CriaTrab(NIL,.F.)+".xml"
Local cPath     := GetTempPath() //IIF(!lSchedule,GetTempPath(),"\SYSTEM\")
Local cEmissao := "De " + dTOC(MV_PAR01) + " ate " + dTOC(MV_PAR02) //DTOC(DATE()) + " - " + TIME()

Local oExcel
Local oExcelApp

Local i

Private cArqAnexo := ""

aColunas := {}
aLocais := {} 
oBrush1 := TBrush():New(, RGB(193,205,205))
 
// Verifica se o Excel está instalado na máquina
If !ApOleClient("MSExcel") .and. !lEmail
    MsgAlert("Microsoft Excel não instalado!")
    Return
EndIf

oExcel  := FWMSExcel():New()
cAba    := "RESUMO"
cTabela := "FATURAMENTO " + cEmissao

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"FILIAL"       ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"PRODUTO"      ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DESCRICAO"    ,2,1,.F.)

oExcel:AddColumn(cAba,cTabela,"PEDIDO"       ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"CLIENTE"      ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"NOME_CLIENTE" ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"SEGMENTO"     ,2,1,.F.)

oExcel:AddColumn(cAba,cTabela,"DATA_ENTREGA" ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DATA_FATURAM" ,2,1,.F.)

oExcel:AddColumn(cAba,cTabela,"QUANT_ENTREG" ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"VALOR_FATURADO" ,3,2,.F.) 

oExcel:AddColumn(cAba,cTabela,"NOTA"     ,2,1,.F.)
oExcel:AddColumn(cAba,cTabela,"SERIE"    ,2,1,.F.)

For i:=1 to len(aDados)
 
    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { aDados[i,1] ,;
                                  aDados[i,2] ,; 
                                  aDados[i,3] ,; 
                                  aDados[i,4] ,; 
                                  aDados[i,5],;
                                  aDados[i,6],;
                                  aDados[i,7],;
                                  aDados[i,8],;
                                  aDados[i,9],;
                                  aDados[i,10],;
                                  aDados[i,11],;
                                  aDados[i,12],;
                                  aDados[i,13] })

Next i

If !Empty(oExcel:aWorkSheet)

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)

        CpyS2T("\SYSTEM\"+cArquivo, cPath)

        if lEmail
            cArqAnexo := "\SYSTEM\"+cArquivo
            Processa({|| EnvMail(aDados)}, "Enviando e-mail ... " ) 
        else
            oExcelApp := MsExcel():New()
            oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
            oExcelApp:SetVisible(.T.)
        endif

EndIf

//Rotina para validar todos os e-mails enviados para um array
Static Function xValEml(aEmails)

Local lRet := .t.
Local i

    For i:=1 to Len(aEmails)

        if !IsEmail( aEmails[i] )
            lRet := .t.
            Exit
        endif

    Next i 


Return lRet
