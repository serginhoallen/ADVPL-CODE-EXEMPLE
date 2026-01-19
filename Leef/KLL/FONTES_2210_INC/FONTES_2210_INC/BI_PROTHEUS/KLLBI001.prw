#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLBI001
Cubo BI

@type function
@author Rafael Scheibler
@since 09/01/2021
@version P12.1.25

@return char
/*/

User function KLLBI001()

Local lAuto := .T.

	Default aParam := {"02","0203"}
	Prepare Environment Empresa aParam[01] Filial aParam[02] Tables "SX2","SX3","SIX","SX6"

	U_KLLBICB( lAuto )

	Reset Environment

Return

//Rotina usada para o processamento ou do JOB (lAuto = .t.) ou via Menu
User Function KLLBICB(lAuto)

Local cPerg := PadR("KLLBI001",10)

Private aDados      := {}
Private cMailAdd    := ""


//Processa Reanalises Vencidas e do dia corrente
IF !IsBlind()

    If Pergunte(cPerg,.T.)
        Processa({|| ProcCubo(.f.)}, "Carregando dados ... " ) //passo falso pq não é Schedule
    ENDIF
	
ELSE
	ProcCubo(lAuto)
ENDIF

//Efetua o envio se houver dados
IF LEN(aDados) > 0 .and. !lAuto

    IF MV_PAR05 == 1 //Envio de E-mail (anexo)
        ExpExcel(aDados,lAuto,.T.)

    ELSEIF MV_PAR05 == 2 //Gera na tela
        Exibe(aDados)
        
    ELSEIF MV_PAR05 == 3 //Gera XML Excel
        ExpExcel(aDados,lAuto,.F.)

    ENDIF
ELSEIF Len(aDados) > 0 .and. lAuto
    ExpExcel(aDados,lAuto,.T.)
ENDIF

Return

//Processamento 
Static Function ProcCubo(lSchedule)

Local cquery1 := ""
Local cquery2 := ""
Local cAlias  := GetNextAlias()

Local cTabSX5 := RetSqlName("SX5")
Local cTabSC5 := RetSqlName("SC5")
Local cTabSD2 := RetSqlName("SD2")
Local cTabSD1 := RetSqlName("SD1")

//SETAR OS VALORES PARA MV_PAR
IF lSchedule
    MV_PAR01 := '0201'
    MV_PAR02 := '0203'

    MV_PAR03 := FirstDate(Date())
    MV_PAR04 := Date()
ENDIF


//PARTE 1 QUERY
cQuery1 := "SELECT SEGMENTO,FILIAL,SUM(VBRUTO) AS VBRUTO,SUM(VBRUTSIPI) AS VBRUTSIPI,SUM(VLIQUIDO) AS VLIQUIDO,SUM(VBRUTD) AS VBRUTD, "
cQuery1 += "SUM(VBSIPID) AS VBSIPID,SUM(VLIQUIDOD) AS VLIQUIDOD "
cquery1 += "FROM ( "
cquery1 += "SELECT FILIAL,DOC,ITEM,COD,QUANT,D2_TOTAL_1,D2_ICMSRET_1,D2_VALIPI_1,D2_VALFRE_1,VBRUTO,D2_TOTAL_2,D2_ICMSRET_2,D2_VALFRE_2,VBRUTSIPI, "
cquery1 += "D2_TOTAL_3,D2_VALICM_3,D2_VALIMP5_3,D2_VALIMP6_3,D2_VALFRE_3,VLIQUIDO,D1_TOTAL_1,D1_ICMSRET_1,D1_VALIPI_1,D1_VALDESC_1,VBRUTD, "
cquery1 += "D1_TOTAL_2,D1_VALDESC_2,VBSIPID,D1_TOTAL_3,D1_VALICM_3,D1_VALIMP5_3,D1_VALIMP6_3,D1_VALDESC_3,VLIQUIDOD, "
cquery1 += "TES,CF,EMISSAO,PEDIDO,CLIENTE_FORN,DESCRICAO,SEGMENTO "
cquery1 += "FROM "
cquery1 += "( "
cquery1 += "(SELECT FILIAL, DOC, ITEM, COD, QUANT,D2_TOTAL_1,D2_ICMSRET_1,D2_VALIPI_1,D2_VALFRE_1,VBRUTO,D2_TOTAL_2,D2_ICMSRET_2,D2_VALFRE_2,VBRUTSIPI, "
cquery1 += "D2_TOTAL_3,D2_VALICM_3,D2_VALIMP5_3,D2_VALIMP6_3,D2_VALFRE_3,VLIQUIDO,D1_TOTAL_1,D1_ICMSRET_1,D1_VALIPI_1,D1_VALDESC_1,VBRUTD, "
cquery1 += "D1_TOTAL_2,D1_VALDESC_2,VBSIPID,D1_TOTAL_3,D1_VALICM_3,D1_VALIMP5_3,D1_VALIMP6_3,D1_VALDESC_3,VLIQUIDOD, "
cquery1 += "TES, CF, EMISSAO, PEDIDO, CLIENTE_FORN, DESCRICAO, "
cquery1 += "CASE "
cquery1 += "    WHEN TES = '506' THEN 'WASTE' "
cquery1 += "    WHEN SEGMENTO LIKE ('%AFTERMARKET%') THEN 'AFTERMARKET' "
cquery1 += "    WHEN SEGMENTO IS NULL THEN 'UNKNOWN' "
cquery1 += "    ELSE SEGMENTO "
cquery1 += "END AS SEGMENTO "
cquery1 += "FROM "
cquery1 += "(SELECT DISTINCT D2_FILIAL AS FILIAL,D2_DOC AS DOC,D2_ITEM AS ITEM,D2_COD AS COD,D2_QUANT AS QUANT,D2_TOTAL AS D2_TOTAL_1,D2_ICMSRET AS D2_ICMSRET_1, "
cquery1 += "D2_VALIPI AS D2_VALIPI_1,D2_VALFRE AS D2_VALFRE_1,(D2_TOTAL + D2_ICMSRET + D2_VALIPI + D2_VALFRE) AS VBRUTO,D2_TOTAL AS D2_TOTAL_2,D2_ICMSRET AS D2_ICMSRET_2, "
cquery1 += "D2_VALFRE AS D2_VALFRE_2,D2_TOTAL + D2_ICMSRET + D2_VALFRE AS VBRUTSIPI,D2_TOTAL AS D2_TOTAL_3,D2_VALICM AS D2_VALICM_3,D2_VALIMP5 AS D2_VALIMP5_3, "
cquery1 += "D2_VALIMP6 AS D2_VALIMP6_3,D2_VALFRE AS D2_VALFRE_3,(D2_TOTAL - D2_VALICM - D2_VALIMP5 - D2_VALIMP6 + D2_VALFRE) AS VLIQUIDO, "
cquery1 += "0 AS D1_TOTAL_1,0 AS D1_ICMSRET_1,0 AS D1_VALIPI_1,0 AS D1_VALDESC_1,0 AS VBRUTD,0 AS D1_TOTAL_2,0 AS D1_VALDESC_2,0 AS VBSIPID, "
cquery1 += "0 AS D1_TOTAL_3,0 AS D1_VALICM_3,0 AS D1_VALIMP5_3,0 AS D1_VALIMP6_3,0 AS D1_VALDESC_3,0 AS VLIQUIDOD, "
cquery1 += "D2_TES AS TES,D2_CF AS CF,D2_EMISSAO AS EMISSAO,D2_PEDIDO AS PEDIDO,D2_CLIENTE AS CLIENTE_FORN, "
cquery1 += "(SELECT SUBSA1.A1_NOME FROM SA1010 SUBSA1 WHERE SUBSA1.A1_FILIAL = '01' AND D2_CLIENTE = SUBSA1.A1_COD AND D2_LOJA = SUBSA1.A1_LOJA) AS DESCRICAO, "
cquery1 += "TRIM((SELECT DISTINCT X5_DESCRI FROM "+cTabSX5+" "
cquery1 += "    WHERE "+cTabSX5+".D_E_L_E_T_ <> '*' "
cquery1 += "    AND (SELECT DISTINCT C5_SEGMENT FROM "+cTabSC5+"  "
cquery1 += "            WHERE C5_NUM = D2_PEDIDO AND C5_FILIAL = D2_FILIAL AND "+cTabSC5+".D_E_L_E_T_ <> '*') = X5_CHAVE "
cquery1 += "AND X5_TABELA = 'ZB')) AS SEGMENTO "
cquery1 += "FROM "+cTabSD2+" "
cquery1 += "WHERE "+cTabSD2+".D_E_L_E_T_ <> '*' AND D2_TES <> '506' "
cquery1 += "  AND D2_CF IN ('5101','5102','5103','5104','5105','5106','5109','5110','5111','5112','5113','5114','5115','5116','5117','5118','5119', "
cquery1 += "                '5120','5122','5123','5124','5125','5401','5402','5403','5405','5933','6101','6102','6103','6104','6105','6106','6107', "
cquery1 += "                '6108','6109','6110','6111','6112','6113','6114','6115','6116','6117','6118','6119','6120','6122','6123','6124','6125', "
cquery1 += "                '6401','6402','6403','6404','6501','6933','7101','7102','7105','7106','7127') "
cquery1 += "))"


//PARTE 2 QUERY

cquery2:= "UNION "
cquery2 += "SELECT DISTINCT D1_FILIAL AS FILIAL,D1_DOC AS DOC,D1_ITEM AS ITEM,D1_COD AS COD,D1_QUANT AS QUANT,0 AS D2_TOTAL_1,0 AS D2_ICMSRET_1, "
cquery2 += "0 AS D2_VALIPI_1,0 AS D2_VALFRE_1,0 AS VBRUTO,0 AS D2_TOTAL_2,0 AS D2_ICMSRET_2,0 AS D2_VALFRE_2,0 AS VBRUTSIPI,0 AS D2_TOTAL_3, "
cquery2 += "0 AS D2_VALICM_3,0 AS D2_VALIMP5_3,0 AS D2_VALIMP6_3,0 AS D2_VALFRE_3,0 AS VLIQUIDO, "
cquery2 += "D1_TOTAL  AS D1_TOTAL_1,D1_ICMSRET AS D1_ICMSRET_1,D1_VALIPI AS D1_VALIPI_1,D1_VALDESC AS D1_VALDESC_1,(D1_TOTAL + D1_ICMSRET + D1_VALIPI - D1_VALDESC) AS VBRUTD, "
cquery2 += "D1_TOTAL AS D1_TOTAL_2,D1_VALDESC AS D1_VALDESC_2,(D1_TOTAL - D1_VALDESC) AS VBSIPID,D1_TOTAL AS D1_TOTAL_3,D1_VALICM AS D1_VALICM_3,D1_VALIMP5 AS D1_VALIMP5_3, "
cquery2 += "D1_VALIMP6 AS D1_VALIMP6_3,D1_VALDESC AS D1_VALDESC_3,(D1_TOTAL - D1_VALICM - D1_VALIMP5 - D1_VALIMP6 - D1_VALDESC) AS VLIQUIDOD,D1_TES AS TES,D1_CF AS CF, "
cquery2 += "D1_DTDIGIT AS EMISSAO,' ' AS PEDIDO,D1_FORNECE AS CLIENTE_FORN,( "
cquery2 += "    SELECT SUBSA2.A2_NOME FROM SA2010 SUBSA2 WHERE SUBSA2.A2_FILIAL = '01' AND D1_FORNECE = SUBSA2.A2_COD AND D1_LOJA = SUBSA2.A2_LOJA ) AS DESCRICAO, 'DEVOLUCAO' AS SEGMENTO "
cquery2 += "FROM "+cTabSD1+" "
cquery2 += "WHERE "+cTabSD1+".D_E_L_E_T_ <> '*' AND D1_CF IN ('1201''1202','1203','1204','1410','1411','2201','2202','2203','2204','2410','2411','3201','3202','3211') "
cquery2 += ") "

//CLAUSULAS DE PESQUISA
//cquery2 += "WHERE SUBSTR(EMISSAO,5,2)||SUBSTR(EMISSAO,3,2) = SUBSTR(SYSDATE,4,2)||SUBSTR(SYSDATE,7,2) "

cQuery2 += " WHERE FILIAL >= '"+MV_PAR01+"' AND FILIAL <= '"+MV_PAR02+"' "
cQuery2 += "   AND EMISSAO >= '"+DTOS(MV_PAR03)+"' AND EMISSAO <= '"+DTOS(MV_PAR04)+"' "

cquery2 += "ORDER BY DOC, ITEM) "
cquery2 += "GROUP BY SEGMENTO,FILIAL "
cquery2 += "ORDER BY FILIAL,SEGMENTO "

cQuery := ChangeQuery(cquery1+cquery2)

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

While (cAlias)->(!eof())
    aadd(aDados,{(cAlias)->SEGMENTO,(cAlias)->FILIAL,(cAlias)->VBRUTO,(cAlias)->VBRUTSIPI,(cAlias)->VLIQUIDO,(cAlias)->VBRUTD,(cAlias)->VBSIPID,(cAlias)->VLIQUIDOD})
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
/*
cHtml += ' <p>CUBO DE VENDAS - De ' +DTOC(MV_PAR03)+ ' ate ' +DTOC(MV_PAR04)+ ' </p>                 '
cHtml += ' <table id="t01">                                                                          '
cHtml += '   <tr>                                                                                    '
cHtml += '     <th>Segmento</th>                                                                     '
cHtml += '     <th>Filial</th>                                                                       '
cHtml += '     <th>VBRUTO</th>                                                                       '
cHtml += '     <th>VBRUTO_SIPI</th>                                                                  '
cHtml += '     <th>VLIQUIDO</th>                                                                     '
cHtml += '     <th>VBRUTO_DEVOLUCAO</th>                                                             '
cHtml += '     <th>VBRUTO_SIPI_DEVOLUCAO</th>                                                        '
cHtml += '     <th>VLIQUIDO_DEVOLUCAO</th>                                                           '
cHtml += '   </tr>

nTot3  := 0
nTot4  := 0
nTot5  := 0
nTot6  := 0
nTot7  := 0
nTot8  := 0

For nI := 1 To Len(aDados)
    cHtml += '   <tr>                                                                               '
    cHtml += '     <td>' + aDados[nI, 01] + '</td>                                                 	'
    cHtml += '     <td>' + aDados[nI, 02] + '</td>                                                 	'
    cHtml += '     <td>' + TRANSFORM(aDados[nI, 03],"@E 99,999,999,999.99") + '</td>                                 	'
    cHtml += '     <td>' + TRANSFORM(aDados[nI, 04],"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(aDados[nI, 05],"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(aDados[nI, 06],"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(aDados[nI, 07],"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(aDados[nI, 08],"@E 99,999,999,999.99") + '</td>              '
    cHtml += '   </tr>                                                                              '

    nTot3  += aDados[nI, 03]
    nTot4  += aDados[nI, 04]
    nTot5  += aDados[nI, 05]
    nTot6  += aDados[nI, 06]
    nTot7  += aDados[nI, 07]
    nTot8  += aDados[nI, 08]

Next nI

    //Adiciona o totalizador
    cHtml += '   <tr>                                                                               '
    cHtml += '     <td> </td>                                                 	'
    cHtml += '     <td> TOTAL </td>                                                 	'
    cHtml += '     <td>' + TRANSFORM(nTot3,"@E 99,999,999,999.99") + '</td>                                 	'
    cHtml += '     <td>' + TRANSFORM(nTot4,"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(nTot5,"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(nTot6,"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(nTot7,"@E 99,999,999,999.99") + '</td>              '
    cHtml += '     <td>' + TRANSFORM(nTot8,"@E 99,999,999,999.99") + '</td>              '
    cHtml += '   </tr>    

cHtml += ' </table>
*/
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
Local cAssunto	:= "CUBO FATURAMENTO"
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
Local cEmissao := "De " + dTOC(MV_PAR03) + " ate " + dTOC(MV_PAR04) //DTOC(DATE()) + " - " + TIME()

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
cAba    := "CUBO"
cTabela := "FATURAMENTO " + cEmissao

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"Segmento"    ,1,4,.F.) 
oExcel:AddColumn(cAba,cTabela,"Filial"      ,2,1,.F.)

oExcel:AddColumn(cAba,cTabela,"VBRUTO"      ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"VBRUTO_SIPI" ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"VLIQUIDO"    ,3,2,.F.) 

oExcel:AddColumn(cAba,cTabela,"VBRUTO_DEVOLUCAO"      ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"VBRUTO_SIPI_DEVOLUCAO" ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"VLIQUIDO_DEVOLUCAO"    ,3,2,.F.) 

nTot3  := 0
nTot4  := 0
nTot5  := 0
nTot6  := 0
nTot7  := 0
nTot8  := 0

For i:=1 to len(aDados)
 
    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { aDados[i,1] ,;
                                  aDados[i,2] ,; 
                                  aDados[i,3] ,; 
                                  aDados[i,4] ,; 
                                  aDados[i,5],;
                                  aDados[i,6],;
                                  aDados[i,7],;
                                  aDados[i,8] })

    nTot3  += aDados[i,3]
    nTot4  += aDados[i,4]
    nTot5  += aDados[i,5]
    nTot6  += aDados[i,6]
    nTot7  += aDados[i,7]
    nTot8  += aDados[i,8]

Next i

//Cria totalizadores
oExcel:AddRow(cAba,cTabela,{"","TOTAL",nTot3,nTot4,nTot5,nTot6,nTot7,nTot8})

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


//Rotina para mostrar os dados de Faturamento
Static Function Exibe(aDados)

Local aArea    := GetArea()
Local cEmissao := "De " + dTOC(MV_PAR03) + " ate " + dTOC(MV_PAR04)

Private oDlgPvt
Private oMsGet
Private aHeader := {}
Private aCols := {}
Private oBtnFech

Private    nJanLarg    := 800
Private    nJanAltu    := 400

Private    cFontUti   := "Tahoma"
Private    oFontAno   := TFont():New(cFontUti,,-38)
Private    oFontSub   := TFont():New(cFontUti,,-20)
Private    oFontSubN  := TFont():New(cFontUti,,-20,,.T.)
Private    oFontBtn   := TFont():New(cFontUti,,-14)

    //Criando o cabeçalho da Grid
    //              Título      Campo      Máscara   Tamanho               Decimal  Valid         Usado  Tipo F3     Combo
    aAdd(aHeader, {"Segmento"   ,"SEGMENTO",""      ,020 ,   0    ,".T.",       ".T.", "C", "",    ""} )
    aAdd(aHeader, {"Filial"     ,"FILIAL"  ,""      ,005 ,   0    ,".T.",       ".T.", "C", "",    ""} )
    
    aAdd(aHeader, {"VBRUTO"     ,"VBRUTO"       ,  "@E 999,999,999.99",  014,2,                        ".T.",              ".T.", "N", "",    ""} )
    aAdd(aHeader, {"VBRUTO_SIPI","VBRUTOSIPI"   ,  "@E 999,999,999.99",  014,2,                        ".T.",              ".T.", "N", "",    ""} )
    aAdd(aHeader, {"VLIQUIDO"   ,"VLIQUIDO"     ,  "@E 999,999,999.99",  014,2,                        ".T.",              ".T.", "N", "",    ""} )

    aAdd(aHeader, {"VBRUTO_DEVOLUCAO"     ,"VBDEVOLUCAO"    ,  "@E 999,999,999.99",  014,2,                        ".T.",              ".T.", "N", "",    ""} )
    aAdd(aHeader, {"VBRUTO_SIPI_DEVOLUCAO","VBSIPIDEV"      ,  "@E 999,999,999.99",  014,2,                        ".T.",              ".T.", "N", "",    ""} )
    aAdd(aHeader, {"VLIQUIDO_DEVOLUCAO"   ,"VLIQUIDOD"      ,  "@E 999,999,999.99",  014,2,                        ".T.",              ".T.", "N", "",    ""} )

    Processa({|| fCarAcols(aDados)}, "Processando")
 
    //Criação da tela com os dados que serão informados
    DEFINE MSDIALOG oDlgPvt TITLE "Grupos de Produto" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
       
        //Labels gerais
        @ 004, 003 SAY "KLL"                SIZE 200, 030 FONT oFontAno  OF oDlgPvt COLORS RGB(149,179,215) PIXEL
        @ 004, 050 SAY "FATURAMENTO"        SIZE 200, 030 FONT oFontSub  OF oDlgPvt COLORS RGB(031,073,125) PIXEL
        @ 014, 050 SAY cEmissao             SIZE 200, 030 FONT oFontSub  OF oDlgPvt COLORS RGB(031,073,125) PIXEL
         
        //Botões
        @ 006, (nJanLarg/2-001)-(0067*01) BUTTON oBtnFech  PROMPT "Fechar"        SIZE 065, 018 OF oDlgPvt ACTION (oDlgPvt:End())                               FONT oFontBtn PIXEL
         
        //Grid dos grupos
        oMsGet := MsNewGetDados():New(    029,;                //nTop      - Linha Inicial
                                            003,;                //nLeft     - Coluna Inicial
                                            (nJanAltu/2)-3,;     //nBottom   - Linha Final
                                            (nJanLarg/2)-3,;     //nRight    - Coluna Final
                                            ,;                   //nStyle    - Estilos para edição da Grid (GD_INSERT = Inclusão de Linha; GD_UPDATE = Alteração de Linhas; GD_DELETE = Exclusão de Linhas)
                                            "AllwaysTrue()",;    //cLinhaOk  - Validação da linha
                                            ,;                   //cTudoOk   - Validação de todas as linhas
                                            "",;                 //cIniCpos  - Função para inicialização de campos
                                            {},;                 //aAlter    - Colunas que podem ser alteradas
                                            ,;                   //nFreeze   - Número da coluna que será congelada
                                            9999,;               //nMax      - Máximo de Linhas
                                            ,;                   //cFieldOK  - Validação da coluna
                                            ,;                   //cSuperDel - Validação ao apertar '+'
                                            ,;                   //cDelOk    - Validação na exclusão da linha
                                            oDlgPvt,;            //oWnd      - Janela que é a dona da grid
                                            aHeader,;           //aHeader   - Cabeçalho da Grid
                                            aCols)            //aCols     - Dados da Grid
                                             
        //Desativa as manipulações
        oMsGet:lActive := .F.
         
    ACTIVATE MSDIALOG oDlgPvt CENTERED
     
    RestArea(aArea)
Return
 
/*------------------------------------------------*
 | Func.: fCarAcols                               |
 | Desc.: Função que carrega o aCols              |
 *------------------------------------------------*/
 
Static Function fCarAcols(aDados)

Local nAtual := 0
Local nTotal := Len(aDados)
Local i
    
ProcRegua(nTotal)

nTot3  := 0
nTot4  := 0
nTot5  := 0
nTot6  := 0
nTot7  := 0
nTot8  := 0
    
For i:=1 to len(aDados)
    nAtual++
    IncProc("Processando")//IncProc("Adicionando " + Alltrim(QRY_SBM->BM_GRUPO) + " (" + cValToChar(nAtual) + " de " + cValToChar(nTotal) + ")...")
    aAdd(aCols, { aDados[i,1],aDados[i,2],aDados[i,3],aDados[i,4],aDados[i,5],aDados[i,6],aDados[i,7],aDados[i,8],.f.})

    nTot3  += aDados[i,3]
    nTot4  += aDados[i,4]
    nTot5  += aDados[i,5]
    nTot6  += aDados[i,6]
    nTot7  += aDados[i,7]
    nTot8  += aDados[i,8]

Next i

aAdd(aCols, {" ","TOTAL",nTot3,nTot4,nTot5,nTot6,nTot7,nTot8,.t.})

Return
