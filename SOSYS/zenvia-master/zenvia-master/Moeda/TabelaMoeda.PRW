#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: TabelaMoeda.PRW                                                                 ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Bruno Sperb & Guilherme Barrios - Sosys Business Insight       		      ##
// Data......: 03/11/2020                                                                 ##
// Objetivo..: Busca preço de uma moeda em tabela do BCB e retorna o valor                ##
// 			   Recebe abreviação da moeda e data da cotação a ser buscada			      ##
//                                                                                        ##
// #########################################################################################

Class TabelaMoedas

    Data cTipo AS STRING
    Data cData AS STRING

    Method new() CONSTRUCTOR
    Method BuscarMoeda()

EndClass

Method new(cTipMoeda,cDataAtu) class TabelaMoedas 

    ::cTipo := cTipMoeda // Recebe a abreviação de uma moeda
    ::cData := cDataAtu  // Recebe a data de atualização da moeda

Return Self

Method BuscarMoeda() class TabelaMoedas

    Local cTexto                          // Recebe o arquivo baixado
    Local cArqImpor := "\system\moedasbcb.csv" // Local e nome do arquivo baixado
    Local cLinha    := ""                      // Recebe as linhas do arquivo escrito
    Local nArquivo  := 0                       // Retorno da criação do arquivo txt
    Local nVal      := 0                       // Retorno de erro na criação de arquivo txt
    Local nValor    := 0                       // Recebe o valor da moeda passada
    Local aDados    := {}                      // Recebe os dados da linha atual

    cTexto  := HttpGet('https://www4.bcb.gov.br/Download/fechamento/'+Self:cData,,120,,) // Baixa o arquivo do BCB

    If At("Informa&ccedil;&atilde;o n&atilde;o encontrada",cTexto) > 0
        cNewData := Self:cData
        While At("Informa&ccedil;&atilde;o n&atilde;o encontrada",cTexto) > 0
            dNewData := STOD(STRTRAN(cNewData,".csv","")) - 1
            cTexto  := HttpGet('https://www4.bcb.gov.br/Download/fechamento/'+DTOS(dNewData)+".csv",,120,,)
            cNewData := DTOS(dNewData)
        END
    Endif

    nArquivo := FCreate( cArqImpor, 0 ) // Cria um arquivo .txt na system    
    FWrite( nArquivo , cTexto)          // Escreve a cotação das moedas 
    fClose( nArquivo )                  // Fecha o arquivo criado

    ConOut('Arquivo BCB de '+Self:cData+' salvo.')

    nVal := fOpen(cArqImpor) //  Abertura do arquivo texto
    If nVal == -1 
        IF FERROR()== 516 
            ConOut("Feche a planilha que gerou o arquivo.")
        EndIf
    EndIf 

    If nVal == -1 // Verifica se foi possível abrir o arquivo
        cMsg := "O arquivo de nome "+cArqImpor+" nao pode ser aberto! Verifique os parametros."
        ConOut(cMsg)
        Return
    Endif
    
    FSEEK(nVal,0,0)                // Posiciona no Inicio do Arquivo
    nTamArq:=FSEEK(nVal,0,2)       // Traz o Tamanho do Arquivo TXT    
    FSEEK(nVal,0,0)                // Posicona novamemte no Inicio  
    fClose(nVal)                   // Fecha o Arquivo
    FT_FUse(cArqImpor)             // abre o arquivo 
    FT_FGOTOP()                    // posiciona na primeira linha do arquivo      
    nTamLinha := Len(FT_FREADLN()) // Ve o tamanho da linha
    FT_FGOTOP()                    // Volta ao início
                                                                
    aDados:={}          
    While !FT_FEOF()

        cLinha := FT_FREADLN() // Recebe a linha atual
        
        if(At("<!",cLinha)>0)
            MsgStop("Não foi encontrado no Banco Central o arquivo correspondente ("+::cData+")")
            Return
        Endif
        
        aDados  := Separa(cLinha,";",.T.)             
        cMoeda  := aDados[4]                
        cVenda  := aDados[5] 
  
        If ( ::cTipo == cMoeda )
            nValor := Val(StrTran(cVenda,",","."))
        EndIf   
        FT_FSKIP()
    EndDo

    FT_FUse()
    fClose(nVal)
Return (nValor)
