#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : PEDIQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Importação de pedido IQVIA                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function PEDIQVIA()
Local cFile := "C:\IQVIA\PEDSDZ_07752236000123_000000000008976.TXT"

EXEARQ(cFile)

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : PEDIQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Importação de pedido IQVIA                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/  
Static Function EXEARQ(cArquivo)
// Declaração de variavel
Local oFile
Local cLinAtu
Local aLinhas   :=  {}
Local nCont     :=  1
Local nContA    :=  1
Local aItens    :=  {}   
Local aCli      :=  {}

Local nOpr    := 3  // NÚMERO DA OPERAÇÃO (INCLUSÃO)
Local aHeader := {} // INFORMAÇÕES DO CABEÇALHO
Local aLine   := {} // INFORMAÇÕES DA LINHA
Local aItems  := {} // CONJUNTO DE LINHAS

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.

//Definindo o arquivo a ser lido
oFile := FWFileReader():New(cArquivo)
 
//Se o arquivo pode ser aberto
If (oFile:Open())
 
    //Se não for fim do arquivo
    If ! (oFile:EoF())
        
        //Enquanto houver linhas a serem lidas
        While (oFile:HasLine())
                 
            //Buscando o texto da linha atual
            cLinAtu := oFile:GetLine()
             
            //Mostrando a linha
            AADD(aLinhas,cLinAtu)

        EndDo

    EndIf
     
    //Fecha o arquivo e finaliza o processamento
    oFile:Close()

EndIf

// Montagem do pedido de vendas
// Registro identificador de arquivo cabecalho
cCTipoREG := SUBSTR(aLinhas[1],01,01) // Tipo de registro
cCCNPJCli := SUBSTR(aLinhas[1],02,14) // CNPJ Cliente
cCTipoFAT := SUBSTR(aLinhas[1],16,01) // Tipo de faturamento
cCAponPRO := SUBSTR(aLinhas[1],17,13) // Apontador da promoção
cCTipoCli := SUBSTR(aLinhas[1],30,02) // Tipo Cliente

// Dados do pedido 1
cDTipoREG := SUBSTR(aLinhas[2],01,01) // Tipo de registro
cDCodProj := SUBSTR(aLinhas[2],02,01) // Codigo interno IQVIA
cDSeqPedi := SUBSTR(aLinhas[2],03,15) // Numero pedido IQVIA PDV
cDCNPJCD  := SUBSTR(aLinhas[2],18,14) // Numero do CNPJ do operador de Destino
cDFiller  := SUBSTR(aLinhas[2],32,08) // Preencher com zeros

//Faturamento
cFTipoREG  := SUBSTR(aLinhas[3],01,01) // Tipo de registro
cFTipoPGTO := SUBSTR(aLinhas[3],02,01) // Tipo de pagamento
cFCodPrazo := SUBSTR(aLinhas[3],04,04) // Codigo prazo determinado
cFNDiasPra := SUBSTR(aLinhas[3],07,03) // Numero de dias prazo
cFNPedPrin := SUBSTR(aLinhas[3],10,15) // Numero do pedido principal
cFFiller   := SUBSTR(aLinhas[3],25,15) // Preencher com zeros

// Dados do pedido 2
cD2TipoREG  :=  SUBSTR(aLinhas[4],01,01) // Tipo de registro  
cD2NumPedC  :=  SUBSTR(aLinhas[4],02,15) // Numero do pedido cliente*
cD2Filler   :=  SUBSTR(aLinhas[4],17,15) // Prrencher com zeros

// Data do pedido
cDTTipoREG  :=  SUBSTR(aLinhas[5],01,01) // Tipo de registro  
cDTData     :=  SUBSTR(aLinhas[5],02,08) // Data de geração do pedido  
cDTFiller   :=  SUBSTR(aLinhas[5],10,22) // Prrencher com zeros

// Hora do pedido
cHRTipoREG  :=  SUBSTR(aLinhas[6],01,01) // Tipo de registro  
cHRHora     :=  SUBSTR(aLinhas[6],02,06) // Hora da geraçãp do arquivo
cHRFiller   :=  SUBSTR(aLinhas[6],08,24) // Reserva IQVIA

// Itens do pedido
For nCont := 7 To Len(aLinhas)

    If SUBSTR(aLinhas[nCont],01,01) == "7"

        nContA := nCont

        AADD(aItens,{   SUBSTR(aLinhas[nCont],02,13),; //Codigo EAN do produto
                        SUBSTR(aLinhas[nCont],15,08),; //Quatidade solicitada
                        SUBSTR(aLinhas[nCont],23,02),; // Reservado IQVIA
                        SUBSTR(aLinhas[nCont],25,07),; // Codigo do produto no IQVIA PDV
                        SUBSTR(aLinhas[nCont],32,04),; // Desconto porcentagem para ser aplicada ao item
                        SUBSTR(aLinhas[nCont],36,10)}) // Preço liquido do item para faturamento

    Endif

Next

// Rodape
nContA      :=  nContA+1
cRTipoREG   :=  SUBSTR(aLinhas[nContA],01,01) // Tipo de registro  
cRQtdItens  :=  SUBSTR(aLinhas[nContA],01,01) // Quantidade de registro 7
cRFiller    :=  SUBSTR(aLinhas[nContA],01,01) // Prrencher com zeros

// Dados do cliente 
nContA      :=  nContA+1
cDCNomeFan  :=  SUBSTR(aLinhas[nContA],003,50) // Nome fantasia
cDCRazaoSo  :=  SUBSTR(aLinhas[nContA],053,50) // Razao social
cDCEmail    :=  SUBSTR(aLinhas[nContA],103,50) // Email

nContA      :=  nContA+1
cDCBandeir :=   SUBSTR(aLinhas[nContA],003,50) // Bandeira para agrupamento CNPJ
cDCCEP     :=   SUBSTR(aLinhas[nContA],053,08) // CEP
cDCUF      :=   SUBSTR(aLinhas[nContA],061,02) // Estado
cDCCidade  :=   SUBSTR(aLinhas[nContA],063,50) // Cidade

nContA      :=  nContA+1
cDCBairro   :=  SUBSTR(aLinhas[nContA],003,050) // Bairro   
cDCTipo     :=  SUBSTR(aLinhas[nContA],053,010) // Tipo de endereco
cDCLograd   :=  SUBSTR(aLinhas[nContA],063,100) // Logradouro  
cDCNumero   :=  SUBSTR(aLinhas[nContA],163,005) // CNPJ de cadastro

AADD(aCli,{ cDCNomeFan,;
            cDCRazaoSo,;
            cDCEmail,;
            cDCCEP,;
            cDCUF,;
            cDCCidade,;
            cDCBairro,;
            cDCTipo,;
            cDCLograd,;
            cDCNumero})

// Busca o cliente 
aCliente    :=  u_SA1IQVIA(cCCNPJCli,aCli)

// cNum := GetSXENum("SC5", "C5_NUM") // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
// DADOS DO CABEÇALHO
// AAdd(aHeader, {"C5_NUM", cNum, NIL}) // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
AAdd(aHeader, {"C5_TIPO"        , "N",              NIL})
AAdd(aHeader, {"C5_CLIENTE"     , aCliente[1][1],   NIL})
AAdd(aHeader, {"C5_LOJACLI"     , aCliente[1][2],   NIL})
AAdd(aHeader, {"C5_LOJAENT"     , aCliente[1][2],   NIL})
AAdd(aHeader, {"C5_CONDPAG"     , "001",    NIL})
//AAdd(aHeader, {"C5_TRANSP"      , "TRP001", NIL})
//AAdd(aHeader, {"C5_TPFRETE"     , "R",      NIL})

For nCont := 1 To Len(aItens)

    // Busca o produto internamente
    cProduto := u_SB1IQVIA(aItens[nCont][1],aItens[nCont][4])

    // DADOS DOS ITENS
    AAdd(aLine, {"C6_PRODUTO"   , cProduto                                      , NIL})
    AAdd(aLine, {"C6_QTDVEN"    , Val(aItens[nCont][2])                         , NIL})
    AAdd(aLine, {"C6_PRUNIT"    , Val(aItens[nCont][7])                         , NIL})
    AAdd(aLine, {"C6_PRCVEN"    , Val(aItens[nCont][7])                         , NIL})
    AAdd(aLine, {"C6_VALOR"     , Val(aItens[nCont][2])*Val(aItens[nCont][7])   , NIL})
    AAdd(aLine, {"C6_TES"       , "501"                                         , NIL})
    AAdd(aItems, aLine)
    aLine := {}

Next

MsExecAuto({|x, y, z| MATA410(x, y, z)}, aHeader, aItems, nOpr)

// VALIDAÇÃO DE ERRO
If (lMsErroAuto)

    MostraErro()

    // RollbackSX8() // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
    ConOut(Repl("-", 80))
    ConOut(PadC("MATA410 automatic routine ended with error", 80))
    ConOut(PadC("Ended at: " + Time(), 80))
    ConOut(Repl("-", 80))

Else

    // ConfirmSX8() // REMOVER PARA GERAÇÃO DE NUMERAÇÃO AUTOMÁTICA PELA ROTINA
    ConOut(Repl("-", 80))
    ConOut(PadC("MATA410 automatic routine successfully ended", 80))
    ConOut(PadC("Ended at: " + Time(), 80))
    ConOut(Repl("-", 80))

EndIf

Return 
