#include "rwmake.ch"
#include "totvs.ch"
#include "protheus.ch"                     
#include "topconn.ch"
#Include "TOTVS.ch"
 

 //Posições do Array - Colunas no Excel
Static nPosCodPro := 1 //Coluna A 
Static nPosCodFor := 2 //Coluna B 
Static nPosLojFor := 3 //Coluna C 
Static nPosCodFabr:= 4 //Coluna D 
Static nPosLojFabr:= 5 //Coluna E 
Static nPosMoedaUS:= 6 //Coluna F 
Static nPosUprc   := 7 //Coluna G 
Static nPosValcota:= 8 //Coluna H 

/*/{Protheus.doc} IMPSA5 - VEDAMOTORS
Função para importar informações do produdo x fornecedor via csv
@author Valtenio Oliveira
@since 20/10/2025
@version 1.0
@type function
/*/
 
User Function IMPSA5()
    Local aArea     := FWGetArea()
    Private cArqSel := "c:\temp\importa_SA5.XLSX" 
    Private cArqCSV := ""
  
    msgAlert("Será iniciado o processamento do arquivo : " + cArqSel)
    //Se não estiver sendo executado via job
    If ! IsBlind()
       
        //Se tiver o arquivo selecionado e ele existir
        If ! Empty(cArqSel) .And. File(cArqSel)
            //Faz a conversão de XLS para CSV
            cArqCSV := fXLStoCSV(cArqSel)
            //Se o arquivo XLS existir
            If File(cArqCSV)
                Processa({|| fImporta(cArqCSV) }, 'Importando...')
            EndIf
        EndIf
    EndIf
     
    FWRestArea(aArea)
Return
     
/*/{Protheus.doc} fImporta
Função que processa o arquivo e realiza a importação para o sistema
@author Valtenio Oliveira
@since 20/10/2025
@version 1.0
@type function
/*/
 
Static Function fImporta(cArqCSV)
    Local cDirTmp    := "C:\temp\"//GetTempPath()
    Local cArqLog    := 'importacao_' + dToS(Date()) + '_' + StrTran(Time(), ':', '-') + '.log'
    Local nTotLinhas := 0
    Local cLinAtu    := ''
    Local nLinhaAtu  := 0
    Local aLinha     := {}
    Local oArquivo
    Local cLog       := ''
    Local aLinhas
    Local cCodPro    := ""
    Local cCodForn   := ""
    Local cLojForn   := ""
    Local cCodFabr   := ""
    Local cLojFabr   := ""
    Local cMoedaUS   := ""
    Local nUprc      := 0
    Local nValcota   := 0
    Local _cQry :=  ""

    //Variáveis do ExecAuto
    Private aDados         := {}
    Private lMSHelpAuto    := .T.
    Private lAutoErrNoFile := .T.
    Private lMsErroAuto    := .F.
    //Variáveis da Importação
    Private cAliasImp  := "SA5"
    Private cSeparador := ','
 
    //Definindo o arquivo a ser lido
    oArquivo := FWFileReader():New(cArqCSV)
 
    //Se o arquivo pode ser aberto
    If (oArquivo:Open())
 
        //Se não for fim do arquivo
        If ! (oArquivo:EoF())
 
            //Definindo o tamanho da régua
            aLinhas := oArquivo:GetAllLines()
            nTotLinhas := Len(aLinhas)
            ProcRegua(nTotLinhas)
 
            //Método GoTop não funciona (dependendo da versão da LIB), deve fechar e abrir novamente o arquivo
            oArquivo:Close()
            oArquivo := FWFileReader():New(cArqCSV)
            oArquivo:Open()
 
            //Iniciando controle de transação
            Begin Transaction
 
                //Enquanto tiver linhas
                While (oArquivo:HasLine())
 
                    //Incrementa na tela a mensagem
                    nLinhaAtu++
                    IncProc('Analisando linha ' + cValToChar(nLinhaAtu) + ' de ' + cValToChar(nTotLinhas) + '...')
 
                    //Pegando a linha atual e transformando em array
                    cLinAtu := oArquivo:GetLine()
                    aLinha:= Separa(cLinAtu, ",")
                    
                    //Se não for o cabeçalho (encontrar o texto "Código" na linha atual)
                    If  Substr(cLinAtu,1,11) <> "Cod Produto" 
    
                        //Zera as variaveis
                        cCodPro    := aLinha[nPosCodPro]
                        cCodForn   := aLinha[nPosCodFor]
                        cLojForn   := aLinha[nPosLojFor]
                        cCodFabr   := aLinha[nPosCodFabr]
                        cLojFabr   := aLinha[nPosLojFabr]
                        cMoedaUS   := aLinha[nPosMoedaUS]
                        nUprc      := val(aLinha[nPosUprc])
                        nValcota   := val(aLinha[nPosValcota])


                         _cQry := "SELECT * " 
                        _cQry += "FROM "
                        _cQry += RetSQLName("SA5")+" SA5 "
                        _cQry += "WHERE "
                        _cQry += "      SA5.D_E_L_E_T_ <> '*'  AND "
                        _cQry += "      SA5.A5_FILIAL = '"+xFilial("SA5")+"' AND "
                        _cQry += "      SA5.A5_FORNECE = '"+cCodForn+"' AND "
                        _cQry += "      SA5.A5_LOJA = '"+cLojForn+"' AND "
                        _cQry += "      SA5.A5_PRODUTO = '"+cCodPro+"' "
                        
                        TCQuery _cQry New Alias "TMP"

                        DbSelectArea("TMP")
                        dbGoTop()
                        If TMP->A5_PRODUTO <> ""                 
                        // Verifica se existe uma amarracao para o produto encontrado
                        //Abre as tabelas que serão usadas
                        DBSELECTAREA("SA5")
                        dbGotop()
                        SA5->(DbSetOrder(2)) 
                            If DBSeek(xFilial("SA5")+TMP->A5_PRODUTO+TMP->A5_FORNECE+TMP->A5_LOJA)
                                    //Caso encontre o registro ira sobrepor os dados importados                                
                                    RecLock("SA5",.F.)
                                    //A5_FILIAL     := ""//cFilAnt
                                    A5_FORNECE    := cCodForn
                                    A5_LOJA       := cLojForn
                                    A5_NOMEFOR    := Posicione("SA2", 1, xFilial("SA2") + cCodForn + cLojForn,"A2_NOME")//SA2->A2_NOME
                                    A5_PRODUTO    := cCodPro
                                    A5_NOMPROD    := Posicione("SB1", 1, xFilial("SB1") + cCodPro,"B1_DESC")//SB1->B1_DESC
                                    A5_CODPRF     := cCodPro
                                    A5_FABR       := cCodFabr  // FABRICANTE
                                    A5_FALOJA     := cLojFabr  //Loja Fabricante
                                    A5_MOE_US     := cMoedaUS  //Moeda Utilizada pelo Fornecedor
                                    A5_UPRC       := nUprc     //Valor da mercadoria (Preço Mercadoria)
                                    A5_VLCOTUS    := nValcota  //Valor Cotação
                                    MSUnLock()
                                    //U_Geralog("-> Produto com amarracao : "+cCodPro+" -> Fornecedor"+cCodForn+" -> Incluido",cArqlog)
                                    cLog += "- Lin" + cValToChar(nLinhaAtu) + ", -> Produto feito update de dados: "+cCodForn+" -> "+cCodPro+" -> Update;" + CRLF
                            Else
                                    DBSELECTAREA("SA5")
                                    dbGotop()
                                    // Inclui a amarracao do produto X Fornecedor
                                    RecLock("SA5",.T.)
                                    A5_FILIAL     := xFilial(cAliasImp)
                                    A5_FORNECE    := cCodForn
                                    A5_LOJA       := cLojForn
                                    A5_NOMEFOR    := Posicione("SA2", 1, xFilial("SA2") + cCodForn + cLojForn,"A2_NOME")//SA2->A2_NOME
                                    A5_PRODUTO    := cCodPro
                                    A5_NOMPROD    := Posicione("SB1", 1, xFilial("SB1") + cCodPro,"B1_DESC")//SB1->B1_DESC
                                    A5_CODPRF     := cCodPro
                                    A5_FABR       := cCodFabr  // FABRICANTE
                                    A5_FALOJA     := cLojFabr  //Loja Fabricante
                                    A5_MOE_US     := cMoedaUS  //Moeda Utilizada pelo Fornecedor
                                    A5_UPRC       := nUprc     //Valor da mercadoria (Preço Mercadoria)
                                    A5_VLCOTUS    := nValcota  //Valor Cotação
                                    MSUnLock()
                                    cLog += "- Lin" + cValToChar(nLinhaAtu) + ", -> Produto x Foncedor importado com amarracao : "+cCodForn+" -> "+cCodPro+" -> Incluido;" + CRLF
                            EndIf
                        Endif
                        SA5->(dbCloseArea()) 
                        TMP->(dbCloseArea())
                    Endif
 
                EndDo
            End Transaction
 
            //Se tiver log, mostra ele
            If ! Empty(cLog)
                MemoWrite(cDirTmp + cArqLog, cLog)
                ShellExecute('OPEN', cArqLog, '', cDirTmp, 1)
            EndIf
 
        Else
            MsgStop('Arquivo não tem conteúdo!', 'Atenção')
        EndIf
 
        //Fecha o arquivo
        oArquivo:Close()
    Else
        MsgStop('Arquivo não pode ser aberto!', 'Atenção')
    EndIf
    MsgStop('Importacao Finalizada!', 'Atenção') 
Return
 
//Essa função foi baseada como referência no seguinte link: https://stackoverflow.com/questions/1858195/convert-xls-to-csv-on-command-line
Static Function fXLStoCSV(cArqXLS)
    Local cArqCSV    := ""
    Local cDirTemp   := GetTempPath()
    Local cArqScript := cDirTemp + "XlsToCsv.vbs"
    Local cScript    := ""
    Local cDrive     := ""
    Local cDiretorio := ""
    Local cNome      := ""
    Local cExtensao  := ""
 
    //Monta o Script para converter
    cScript := 'if WScript.Arguments.Count < 2 Then' + CRLF
    cScript += '    WScript.Echo "Error! Please specify the source path and the destination. Usage: XlsToCsv SourcePath.xls Destination.csv"' + CRLF
    cScript += '    Wscript.Quit' + CRLF
    cScript += 'End If' + CRLF
    cScript += 'Dim oExcel' + CRLF
    cScript += 'Set oExcel = CreateObject("Excel.Application")' + CRLF
    cScript += 'Dim oBook' + CRLF
    cScript += 'Set oBook = oExcel.Workbooks.Open(Wscript.Arguments.Item(0))' + CRLF
    cScript += 'oBook.SaveAs WScript.Arguments.Item(1), 6' + CRLF
    cScript += 'oBook.Close False' + CRLF
    cScript += 'oExcel.Quit' + CRLF
    MemoWrite(cArqScript, cScript)
 
    //Pega os detalhes do arquivo original em XLS
    SplitPath(cArqXLS, @cDrive, @cDiretorio, @cNome, @cExtensao)
 
    //Monta o nome do CSV, conforme os detalhes do XLS
    cArqCSV := cDrive + cDiretorio + cNome + ".csv"
 
    //Executa a conversão, exemplo: 
    //   c:\totvs\Testes\XlsToCsv.vbs "C:\Users\danat\Downloads\tste2.xls" "C:\Users\danat\Downloads\tst2_csv.csv"
    ShellExecute("OPEN", cArqScript, ' "' + cArqXLS + '" "' + cArqCSV + '"', cDirTemp, 0 )
 
Return cArqCSV

