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
//Local cEndereco :=  "ftp.imse-commerce.com" 
//Local cUsr      :=  "Medilar_OL_T"
//Local cPass     :=  "MeDiL@r9T"

Local cEndereco :=  "ftp.imse-commerce.com" 
Local cUsr      :=  "Medilar_OL"
Local cPass     :=  "ME&dL@ar1P"
Local cOrigem   :=  "Saida"
Local aArqs     :=  {}
Local nCont     :=  {}
Local nRet
Local sRet
Private oFTPHandle

BEGIN TRANSACTION

oFTPHandle := tFtpClient():New()
nRet := oFTPHandle:FTPConnect(cEndereco,,cUsr,cPass)
sRet := oFTPHandle:GetLastResponse()
   
If (nRet != 0)
    Conout( "Falha ao conectar" )
    Return .F.
EndIf

nRet := oFTPHandle:ChDir(cOrigem)
//varinfo("Chdir ret",nRet)
sRet := oFTPHandle:GetLastResponse()
Conout(sRet)

aArqs := oFTPHandle:Directory("*")
//varinfo("Directory ret",aArqs)
sRet := oFTPHandle:GetLastResponse()
Conout(sRet)

For nCont := 1 To Len(aArqs)

    cQy := "SELECT * FROM " + RETSQLNAME("ZX1") + " WHERE ZX1_ARQ = '" + aArqs[nCont][1] + "' AND D_E_L_E_T_ <> '*'"

	If SELECT("TMPB2") > 0
		TMPB2->(DbCloseArea())
	Endif

    TcQuery cQy new Alias TMPB2

    If Eof()

	//TcQuery cQy new Alias TMPB2

    nRet := oFTPHandle:ReceiveFile(aArqs[nCont][1], "/FTPIQVIA/Saida/" + aArqs[nCont][1])
    //varinfo("Receive ret",nRet)
    sRet := oFTPHandle:GetLastResponse()
    Conout(sRet)
    EXEARQ("/FTPIQVIA/Saida/" + aArqs[nCont][1],aArqs[nCont][1])

    Endif

Next 

END TRANSACTION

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
Static Function EXEARQ(cArquivo,cNomeAr)
// Declaração de variavel
Local oFile
Local cLinAtu
Local aLinhas   :=  {}
Local nCont     :=  1
Local nContA    :=  1
Local aItens    :=  {}   
Local cDV       :=  ""
Local aFieldSM0 := { ;
                        "M0_CODIGO",;    //Posição [1]
                        "M0_CODFIL",;    //Posição [2]
                        "M0_NOMECOM",;   //Posição [3]
                        "M0_CGC",;       //Posição [4]
                        "M0_INSCM",;     //Posição [5]
                        "M0_CIDENT",;    //Posição [6]
                        "M0_ESTENT",;    //Posição [7]
                        "M0_ENDENT",;    //Posição [8]
                        "M0_BAIRENT",;   //Posição [9]
                        "M0_CEPENT",;    //Posição [10]
                        "M0_COMPENT",;   //Posição [11]
                        "M0_TEL";        //Posição [12]
                    }
Local aSM0Data2 := FWSM0Util():GetSM0Data(, cFILANT, aFieldSM0)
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

If Alltrim(cDCNPJCD) == Alltrim(aSM0Data2[4][2])

// Grava os dados 
// Grava cabecalho
// BLoqueia o registro para alteração    
    bBusca := .T.
    cID := GETSX8NUM("ZX1","ZX1_ID")

    While bBusca

        DbselectArea("ZX1")
        Dbsetorder(1)
        Dbgotop()
        If Dbseek(xFilial("ZX1")+cID)

            ConfirmSX8()    
            cID := GETSX8NUM("ZX1","ZX1_ID")

        Else

            bBusca := .F.

        Endif

    Enddo

If RECLOCK("ZX1", .T.) 

    REPLACE ZX1_FILIAL      WITH    xFILIAL("ZX1")
    REPLACE ZX1_ID          WITH    cID
    REPLACE ZX1_CNPJ        WITH    cCCNPJCli
    REPLACE ZX1_TPFAT       WITH    cCTipoFAT
    REPLACE ZX1_CODAPO      WITH    cCAponPRO
    REPLACE ZX1_TPCLIE      WITH    cCTipoCli
    REPLACE ZX1_CODPJ       WITH    cDCodProj
    REPLACE ZX1_PEDIQV      WITH    cDSeqPedi
    REPLACE ZX1_CNPJCD      WITH    cDCNPJCD
    REPLACE ZX1_TPPGTO      WITH    cFTipoPGTO
    REPLACE ZX1_CPGTO       WITH    cFCodPrazo
    REPLACE ZX1_NDIAS       WITH    Val(cFNDiasPra)
    REPLACE ZX1_NPRINC      WITH    cFNPedPrin
    REPLACE ZX1_PEDCLI      WITH    cD2NumPedC
    REPLACE ZX1_DATA        WITH    STOD(cDTData)
    REPLACE ZX1_HORA        WITH    cHRHora
    REPLACE ZX1_STATUS      WITH    ""
    REPLACE ZX1_QTDIT       WITH    Val(cRQtdItens)
    REPLACE ZX1_OBS         WITH    ""
    REPLACE ZX1_ARQ         WITH    cNomeAr 
    REPLACE ZX1_LAB         With    IIF(SUBSTR(cNomeAr,4,3)=="SDZ","Sandoz ",IIF(SUBSTR(cNomeAr,4,3)=="TEV","TEVA",IIF(SUBSTR(cNomeAr,4,3)=="CHS","Chiesi","Outros"))) 

    // Destrava o registro
    MSUNLOCK() 

    ConfirmSX8()

Endif

// Grava cliente

// Busca cliente 
aCliente    :=  u_SA1IQVIA(cCCNPJCli,{})

// BLoqueia o registro para alteração    
If RECLOCK("ZX5", .T.) 

    REPLACE ZX5_FILIAL  WITH    xFILIAL("ZX5")
    REPLACE ZX5_ID      WITH    cID
    REPLACE ZX5_NOME    WITH    cDCNomeFan
    REPLACE ZX5_RAZAO   WITH    cDCRazaoSo
    REPLACE ZX5_EMAIL   WITH    cDCEmail
    REPLACE ZX5_BANDEI  WITH    cDCBandeir
    REPLACE ZX5_CEP     WITH    cDCCEP
    REPLACE ZX5_UF      WITH    cDCUF
    REPLACE ZX5_CIDADE  WITH    cDCCidade
    REPLACE ZX5_BAIRRO  WITH    cDCBairro
    REPLACE ZX5_TIPO    WITH    cDCTipo
    REPLACE ZX5_LOGRA   WITH    cDCLograd
    REPLACE ZX5_NUMERO  WITH    cDCNumero
    If Len(aCliente) <> 0
        REPLACE ZX5_CODSA1  WITH    aCliente[1][1]
        REPLACE ZX5_LOJSA1  WITH    aCliente[1][2]    
    Else
        cDV += "Cliente não localizada na tabela de dados do sistema (SA1)" + CHR(13)
    Endif

    // Destrava o registro
    MSUNLOCK() 

Endif

// Grava itens

// Percorre os itens gravando as informações   

For nCont := 1 To Len(aItens)

    // Busca o produto internamente
    aProduto := u_SB1IQVIA(aItens[nCont][1],SUBSTR(cNomeAr,4,3))

    // BLoqueia o registro para alteração    
    If RECLOCK("ZX2", .T.) 

        REPLACE ZX2_FILIAL  WITH    xFILIAL("ZX2")
        REPLACE ZX2_ID      WITH    cID
        REPLACE ZX2_CODEAN  WITH    aItens[nCont][1]
        REPLACE ZX2_CODPDV  WITH    aItens[nCont][4]

        If Len(aProduto) == 0
            cDV +=  "Produto EAN " + aItens[nCont][1] + "  não localizada na tabela de dados do sistema (SB1)"
        Else
            REPLACE ZX2_CODSB1  WITH    aProduto[1][1]
            REPLACE ZX2_DESC    WITH    aProduto[1][2]
        Endif

        REPLACE ZX2_QTDSOL  WITH    Val(aItens[nCont][2])
        REPLACE ZX2_QTDATE  WITH    Val(aItens[nCont][2])
        //REPLACE ZX2_DESCON  WITH    Val(aItens[nCont][5])
        REPLACE ZX2_PRECO   WITH    Val(substr(aItens[nCont][6],1,8)+"."+substr(aItens[nCont][6],9,2)) 

    // Destrava o registro
    MSUNLOCK() 

    Endif

Next

// BLoqueia o registro para alteração    
If RECLOCK("ZX1", .F.) 

    REPLACE ZX1_STATUS WITH IIF(Alltrim(cDV)<>"","M","A")
    REPLACE ZX1_ADV WITH cDV

    // Destrava o registro
    MSUNLOCK() 

Endif
Endif
/*            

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
*/
Return 
