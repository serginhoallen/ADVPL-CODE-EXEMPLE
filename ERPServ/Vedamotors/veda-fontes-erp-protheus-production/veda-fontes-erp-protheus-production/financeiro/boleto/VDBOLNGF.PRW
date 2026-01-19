#INCLUDE 'TOTVS.CH'
#INCLUDE "gfin.bills.email.CH"

#DEFINE CLRF Chr(13) + Chr(10)

User Function VDCOMBAN()
    
    Local nAttemptLock := 1 as Numeric
    Local nVD_NGF002 := SuperGetMv("VD_NGF002", .F., 5) as Numeric
    Local nVD_NGF003 := SuperGetMv("VD_NGF003", .F., 1500) as Numeric

    While nAttemptLock < nVD_NGF002 
		    nAttemptLock++
        lLock := LockByName(cEmpAnt + ' - FINA713', .T./*lEmpresa*/, .F./*lFilial*/ )
		    If lLock
            UnLockByName(cEmpAnt + ' - FINA713', .T./*lEmpresa*/, .F./*lFilial*/ ) //-- Remove o lock pois na FINA713 será lockado novamente
            FINA713('01') //-- Executar job de envio do boleto pra API dos Bancos
            Exit //-- Sair do loop se conseguiu executar
        Else
            Sleep(nVD_NGF003) //-- Aguardar X segundos e tentar executar novamente
        EndIf
    EndDo

Return 

User Function VDIMPBOL(aKeysSEA)

    Local oApiMsg := JsonObject():New() 
    Local cDataBol := "" as Char
    Local nX := 0 as Numeric
    Local aBoletos := {} as Array
    Local aBolErro := {} as Array
    Local cMsgErro := "" as Char

    For nX := 1 To Len(aKeysSEA)
        If SEA->(DbSeek(aKeysSEA[nX]))
            If SEA->EA_TRANSF == 'S'
              oApiMsg:FromJSON(SEA->EA_APIMSG)
              If !Empty(oApiMsg:ToJson()) .And. Len(oApiMsg:ToJson()) > 5
                  lRetForm := formatMail(oApiMsg, @cDataBol)
                  If lRetForm
                      AADD(aBoletos, {cDataBol, SEA->(RECNO())})
                  EndIf
              EndIf
            Else
                AADD(aBolErro, {SEA->EA_NUMBOR, SEA->EA_NUM, SEA->EA_PARCELA, SEA->(RECNO())})
            EndIf
        EndIf
    Next nX

    If Len(aBoletos) > 0 .And. Len(aBolErro) == 0
        cPDFName := oApiMsg['banco']
        //ITAU
        If oApiMsg['banco'] == '341'
            If oApiMsg['version'] == "v2"
                If oApiMsg['boleto']['data']['dado_boleto']['pagador']['pessoa']['tipo_pessoa']['codigo_tipo_pessoa'] == "F"
                    cPDFName += oApiMsg['boleto']['data']['dado_boleto']['pagador']['pessoa']['tipo_pessoa']['numero_cadastro_pessoa_fisica']
                Else
                    cPDFName += oApiMsg['boleto']['data']['dado_boleto']['pagador']['pessoa']['tipo_pessoa']['numero_cadastro_nacional_pessoa_juridica']
                EndIf
            Else
                cPDFName += oApiMsg['boleto']['pagador']['cpf_cnpj_pagador']
            EndIf
        //BB
        ElseIf oApiMsg['banco'] == '001'
            cPDFName += oApiMsg['boleto']['pagador']['numeroInscricao']
        EndIf
        cPDFName += StrTran(Time(), ':', '') + ".pdf"

        getBolPdf(aBoletos, @cPDFName)
        openFile(cPDFName)
    EndIf

    If Len(aBolErro) > 0
        For nX := 1 To Len(aBolErro)
          cMsgErro += AllTrim(aBolErro[nX][2]) + "/" + AllTrim(aBolErro[nX][3]) + CRLF
        Next nX
        FWAlertWarning("Houve erro no retorno do banco para o(s) Título(s)/Parcela(s): " + CRLF + CRLF + cMsgErro + CRLF + "Verifique os erros no Monitor de Pendencias da seção de Comunicação Online do Contas a Receber no Novo Gestor Financeiro.", "VDIMPBOL_W001")
    EndIf

Return Nil


Static Function OpenFile(cPDFName As Character)
	
    Local oFile := Nil
    Local cPathPDF := DirBol()

    If !Empty(cPathPDF)
      oFile := FwFileReader():New(cPathPDF+cPDFName) // Caminho abaixo do ROOTPATH//
      If oFile:Open()
        oFile:FullRead() // Efetua a leitura do arquivo
        oFile:Close()
      Else
        oFile:Close()
      EndIf
    EndIf

Return Nil


Static Function DirBol() As Character

  Local cDir          As Character
  Local cSeparator    As Character

  If IsSrvUnix()
    cSeparator := "/"
  Else
    cSeparator := "\"
  EndIf

  cDir := cSeparator + 'spool' + cSeparator + 'boletos' + cSeparator + Lower(cEmpAnt) + cSeparator

  If !ExistDir( cDir )
    // criar diretório \spool\boletos
    If !ExistDir(cSeparator + 'spool' + cSeparator + 'boletos')
      MakeDir( cSeparator + 'spool' + cSeparator + 'boletos' )
    EndIf
    // criar diretório \spool\boletos\'Empresa'
    If !ExistDir(cSeparator + 'spool' + cSeparator + 'boletos' + cSeparator + Lower(cEmpAnt))
      MakeDir( cSeparator + 'spool' + cSeparator + 'boletos' + cSeparator + Lower(cEmpAnt) )
    EndIf
  EndIf

Return cDir


Static Function getBolPdf(aBoletos As Array, cPDFName As Character) As Character
    
    Local cLocal      As Character
    Local cLogo64     As Character
    Local cFilePrint  As Character
    Local oPrint      As Object
    Local oData       As Object
    Local nBol        As Numeric
    Local lBolAPI     As Logical
    Local aGerBol     As Array
    Local aAuxPE      As Array

    nBol        := 0
    cFilePrint  := ''
    aAuxPE      := {}
    aGerBol     := {}
    cLocal      := DirBol()
    lBolAPI     := .F.

    If File(cLocal+cPDFName)
        FErase(cLocal+cPDFName)
    EndIf

    oPrint := FWMSPrinter():New(cPDFName, , .F., cLocal, .F., .F., , , .T., .T., , .F.)
    oPrint:cPathPDF := cLocal
    oPrint:lViewPDF := .F.
    oPrint:SetPortrait()

    //oPrint:Setup()

    //gera os logos
    cLogo64 := LogoBB()
    decode64(cLogo64, 'NGFBB.bmp')
    //gera os logos
    cLogo64 := LogoItau()
    decode64(cLogo64, 'NGFITAU.bmp')

    For nBol := 1 to Len(aBoletos)
        If !Empty(aBoletos[nBol][1])
            oData := JsonObject():new()
            oData:FromJSON(aBoletos[nBol][1])
            // carrega o logo conforme o banco
            Do Case
                // Boleto do Banco do Brasil
                Case oData['banco'] == '001'
                    bol001(aBoletos[nBol][1], @oPrint)
                // Boleto do Banco Itaú
                Case oData['banco'] == '341'
                    bol341(aBoletos[nBol][1], @oPrint)
            EndCase
        EndIf

        FreeObj(oData)
    Next

    
    cFilePrint := oPrint:cPathPrint + cPDFName
    oPrint:Print()

    //LIMPAR OBJETO
    FreeObj(oPrint)

Return cFilePrint


/*/{Protheus.doc} bol001
	Gera o boleto do Banco do Brasil
	@type function
	@version  12.1.33
	@author daniel.muniz
	@since 27/05/2021
	@param cData, Character, dados do boleto
	@param oPrint, Object, Objeto do FWMSPrinter
/*/
Static Function bol001(cData As Character, oPrint AS Object)
	Local aDados      := {} As Array
	Local nI          := 0 As Numeric
	Local nLinha      := 10 As Numeric
	Local nColuna     := 10 As Numeric
	Local nLinAux     := 0 As Numeric
	Local nMsg        := 54.1 As Numeric
	Local nOffset     := 0 As Numeric
	Local nNumMsg     := 0 As Numeric
    Local nMaxLinMsg  := 87 As Numeric
	Local oData   As Object
	Local oFont1  As Object
	Local oFont2  As Object
	Local oFont3  As Object

	oData := JsonObject():new()
	oData:fromJson(cData)

	// Definição das fontes
	oFont1 := TFont():New("Arial", 9, 10, .T., .F., 5, .T., 5, .T., .F.)
	oFont2 := TFont():New("Arial", 9, 12, .T., .T., 5, .T., 5, .T., .F.)
	oFont3 := TFont():New("Arial", 9, 16, .T., .T., 5, .T., 5, .T., .F.)

	//Beneficiario
	aAdd(aDados, oData['beneficiario']['banco'])      //1 - Numero do Banco
	aAdd(aDados, oData['beneficiario']['agencia'])    //2 - Agencia
	aAdd(aDados, oData['beneficiario']['conta'])      //3 - Conta
	aAdd(aDados, 'NGFBB.bmp')                         //4 - Imagem
	aAdd(aDados, oData['beneficiario']['nome'])       //5 - Beneficiario
	aAdd(aDados, oData['beneficiario']['cnpj'] )      //6 - CNPJ Benef.
	aAdd(aDados, oData['beneficiario']['endereco'] )  //7 - Endereço beneficiario.

	//Pagador
	aAdd(aDados, oData['pagador']['nome'])            //8  - Pagador
	aAdd(aDados, oData['pagador']['cnpj/cpf'])        //9  - CPF Pagador
	aAdd(aDados, oData['pagador']['endereco'])        //10 - End. Cob.

	//Dados do Boleto
	aAdd(aDados, oData['boleto']['nossoNumero'])      //11- Nosso Numero
	aAdd(aDados, oData['boleto']['numeroDocumento'])  //12- Numero documento
	aAdd(aDados, oData['boleto']['linhaDigitavel'])   //13- Linha Digitavel
	aAdd(aDados, oData['boleto']['vencimento'])       //14- Vencimento
	aAdd(aDados, oData['boleto']['emissao'])          //15- Emissao
	aAdd(aDados, oData['boleto']['processamento'])    //16- Processamento
	aAdd(aDados, oData['boleto']['valor'])            //17- Valor
	aAdd(aDados, oData['boleto']['especieDoc'])       //18- Tipo Doc.
	aAdd(aDados, oData['boleto']['especie'])          //19- Especie
	aAdd(aDados, oData['boleto']['carteira'])         //20- Carteira
	aAdd(aDados, oData['boleto']['mensagem'])         //21- Mensagem
	aAdd(aDados, oData['boleto']['codigoBarras'])     //22- Cod. Barras
	aAdd(aDados, oData['boleto']['localPagamento'])   //23- Local de pagamento
	aAdd(aDados, oData['boleto']['aceite'])           //24- Aceite

	aAdd(aDados, oData['boleto']['msgDesconto'])      //25- Desconto
	aAdd(aDados, oData['boleto']['msgJuros'])         //26- Juro Multa
	aAdd(aDados, oData['boleto']['msgMulta'])         //27- Juro Multa

	//Pagador
	aAdd(aDados, oData['pagador']['logradouro'])      //28 - logradouro pagador
	aAdd(aDados, oData['pagador']['bairro'])          //29 - bairro pagador

	//Beneficiario
	aAdd(aDados, oData['beneficiario']['logradouro'])       //30 - logradouro beneficiario
	aAdd(aDados, oData['beneficiario']['bairro'])           //31 - bairro beneficiario

	aAdd(aDados, oData['boleto']['qrCode'])           //32 - qrCode para impressão

	// Abatimento
	aAdd(aDados, oData['boleto']['msgAbatimento'])    //33 - Mensagem Abatimento
	aAdd(aDados, oData['boleto']['tpImpresAbat'])     //34 - Tipo de impressão dos valores de abatimento
	aAdd(aDados, oData['boleto']['valCobrado'])       //35 - Valor cobrado
	aAdd(aDados, oData['boleto']['valAbatimento'])    //36 - Valor abatimento

	oPrint:SetPortrait()
	oPrint:StartPage()

	//REFERENCIA - https://www.bb.com.br/docs/pub/emp/empl/dwn/Doc5175Bloqueto.pdf
	//RECIBO DO PAGADOR

	//Desenho LINE(A)
	oPrint:Line(nLinha * 2 , nColuna      , nLinha * 2 , 570         ) // Linha Horizontal
	oPrint:Line(nLinha * 5, nColuna * 15 , nLinha * 2 , nColuna * 15) // Divisor de Coluna
	oPrint:Line(nLinha * 5, nColuna * 19 , nLinha * 2 , nColuna * 19) // Divisor de campo
	oPrint:Line(nLinha * 5, nColuna      , nLinha * 5, 570         ) // Linha Horizontal
	//Dados LINE(A)
	oPrint:Say(nLinha * 2.7, nColuna * 50, STR0006, oFont1)            // "Recibo do pagador"
	oPrint:SayBitmap(nLinha * 2.7, nColuna * 2, 'NGFBB.bmp', 110, 15)       //Logo do banco
	oPrint:Say(nLinha * 4, nColuna * 15.5, aDados[1] , oFont3)         // Numero do Banco
	oPrint:Say(nLinha * 4, nColuna * 22  , aDados[13], oFont3)          // Linha Digitavel

	// LINE (B)
	oPrint:Say(nLinha * 6  , nColuna * 2, STR0007 + STR0008              , oFont1)  //"Nome do pagador: " "CPF/CNPJ/Endereço"
	oPrint:Say(nLinha * 7.2, nColuna * 2, SubStr(aDados[8],1,90) + ' - ' +  aDados[9], oFont2)

	oPrint:Say(nLinha * 8.3, nColuna * 2 ,SubStr(aDados[28],1,120)       , oFont1)  // Logradouro
	oPrint:Say(nLinha * 9.4, nColuna * 2 ,SubStr(aDados[29],1,120)       , oFont1)  // Bairro.
	oPrint:Say(nLinha * 10.5, nColuna * 2 ,SubStr(aDados[10],1,120)       , oFont1)  // CEP Cidade UF
	oPrint:Say(nLinha * 11.7, nColuna * 2, STR0009                        , oFont1)  // "Beneficiário Final"
	// Linha horizontal fechando a sessao
	oPrint:Line(nLinha * 12.2, nColuna, nLinha * 12.2, 570 )

	// Dados LINE (C)
	oPrint:Say(nLinha * 13.2, nColuna *  2, STR0010         , oFont1)  // "Nosso Número"
	oPrint:Say(nLinha * 14.5, nColuna *  2, aDados[11]      , oFont2)  // Nosso Numero
	oPrint:Say(nLinha * 13.2, nColuna * 18, STR0011         , oFont1)  // "Nr. do Documento"
	oPrint:Say(nLinha * 14.5, nColuna * 18, aDados[12]      , oFont2)  // Numero documento
	oPrint:Say(nLinha * 13.2, nColuna * 26, STR0012         , oFont1)  // "Data de Vencimento"
	oPrint:Say(nLinha * 14.5, nColuna * 27, aDados[14]      , oFont2)  // Vencimento
	oPrint:Say(nLinha * 13.2, nColuna * 36, STR0013         , oFont1)  // "Valor do Documento"
	oPrint:Say(nLinha * 14.5, nColuna * 36, aDados[17]      , oFont2)  // Valor
	oPrint:Say(nLinha * 13.2, nColuna * 46, '(=) ' + STR0014, oFont1)  // "Valor Pago"
	// Desenho LINE (C)

	oPrint:Line(nLinha * 12.2, nColuna * 17, nLinha * 15.2, nColuna * 17 )  // Divisor de campo
	oPrint:Line(nLinha * 12.2, nColuna * 25, nLinha * 15.2, nColuna * 25 )  // Divisor de campo
	oPrint:Line(nLinha * 12.2, nColuna * 35, nLinha * 15.2, nColuna * 35 )  // Divisor de campo
	oPrint:Line(nLinha * 12.2, nColuna * 45, nLinha * 15.2, nColuna * 45 )  // Divisor de campo

	// Linha horizontal fechando a sessao
	oPrint:Line(nLinha * 15.2, nColuna, nLinha * 15.2, 570 )

	// LINE (D)
	oPrint:Say(nLinha * 16.2  , nColuna * 2, STR0015 + STR0008            , oFont1) // "Nome do Beneficiário: " "CPF/CNPJ/Endereço"
	oPrint:Say(nLinha * 17.4  , nColuna * 2, SubStr(aDados[5],1,90) + ' - ' + aDados[6], oFont1)
	oPrint:Say(nLinha * 18.5, nColuna * 2, SubStr(aDados[30],1,120)       , oFont1)  //Logradouro beneficiario
	oPrint:Say(nLinha * 19.6, nColuna * 2, SubStr(aDados[31],1,120)       , oFont1)  //Bairro beneficiario
	oPrint:Say(nLinha * 20.7, nColuna * 2, SubStr(aDados[7],1,120)        , oFont1)  //CEP Cidade UF

	// Linha horizontal fechando a sessao
	oPrint:Line( nLinha * 21.5  , nColuna, nLinha * 21.5, 570 )

	// LINE (E)
	oPrint:Say( nLinha * 22.5, nColuna * 2 , STR0016, oFont1) // "Agência/Código do Beneficiário"
	oPrint:Say( nLinha * 22.5, nColuna * 30, STR0017, oFont1) // "Autenticação Mecânica"

	//Pontilhado separador
	For nI := 0 to 600 step 5
		oPrint:Line( nLinha * 28.4, nI, nLinha * 28.4, nI+2 )
	Next nI

	// BOLETO DE COBRANÇA
	// Dados LINE(A)
	oPrint:SayBitmap(nLinha * 35, nColuna * 2, 'NGFBB.bmp', 110, 15)  //Logo do banco
	oPrint:Say(nLinha * 36, nColuna * 15.5, aDados[1] , oFont3)   // Numero do Banco
	oPrint:Say(nLinha * 36, nColuna * 22  , aDados[13], oFont3)   // Linha Digitavel
	// Desenho LINE(A)
	oPrint:Line(nLinha * 34, nColuna     , nLinha * 34, 570 )          // Linha horizontal fechando a sessao
	oPrint:Line(nLinha * 34, nColuna * 15, nLinha * 37, nColuna * 15 ) // Divisor de Coluna
	oPrint:Line(nLinha * 34, nColuna * 19, nLinha * 37, nColuna * 19 ) // Divisor de campo
	oPrint:Line(nLinha * 37, nColuna     , nLinha * 37, 570 )          // Linha Horizontal

	// Dados LINE B
	oPrint:Say(nLinha * 38    , nColuna * 2 , STR0018   , oFont1)  // "Local de pagamento"
	oPrint:Say(nLinha * 39.2  , nColuna * 2 , aDados[23], oFont2)  // Local de pagamento
	oPrint:Say(nLinha * 38    , nColuna * 46, STR0012   , oFont1)
	oPrint:Say(nLinha * 39.2  , nColuna * 46, aDados[14], oFont2)  // Vencimento
	// Desenho LINE B
	oPrint:Line(nLinha * 37, nColuna * 45, nLinha * 40, nColuna * 45 )  // Divisor de Coluna
	oPrint:Line(nLinha * 40, nColuna     , nLinha * 40, 570          )  // Linha Horizontal
	// Dados LINE C
	oPrint:Say(nLinha * 41    , nColuna * 2 , STR0015 + STR0019                           , oFont1)  // "Nome do Beneficiário: ""CPF/CNPJ"
	oPrint:Say(nLinha * 42    , nColuna * 2 , SubStr(aDados[5],1,66) + ' - ' + aDados[6]  , oFont1)
	oPrint:Say(nLinha * 43.1  , nColuna * 2 , SubStr(aDados[30],1,76)                     , oFont1)  // Logradouro beneficiario
	oPrint:Say(nLinha * 44.2  , nColuna * 2 , SubStr(aDados[31],1,76)                      , oFont1)  // Bairro beneficiario
	oPrint:Say(nLinha * 45.3  , nColuna * 2 , SubStr(aDados[7],1,76)                      , oFont1)  // CEP Cidade UF beneficiario
	oPrint:Say(nLinha * 41    , nColuna * 46, STR0016                                     , oFont1)  // "Agência/Código do Beneficiário"
	oPrint:Say(nLinha * 42.2  , nColuna * 46, aDados[2] + "/" + aDados[3], oFont2)  // Agencia Conta
	// Desenho LINE C
	oPrint:Line( nLinha * 40, nColuna * 45, nLinha * 46.1, nColuna * 45 )   // Divisor de Coluna
	oPrint:Line( nLinha * 46.1, nColuna, nLinha * 46.1, 570 )                 // Linha Horizontal

	// Dados LINE D
	nLinAux := 47.1
	oPrint:Say(nLinha * nLinAux, nColuna * 2 , STR0020   , oFont1)  // "Data do Documento"
	oPrint:Say(nLinha * nLinAux, nColuna * 11, STR0011   , oFont1)  // "Nr. do Documento"
	oPrint:Say(nLinha * nLinAux, nColuna * 19, STR0021   , oFont1)  // "Espécie DOC"
	oPrint:Say(nLinha * nLinAux, nColuna * 27, STR0022   , oFont1)  // "Aceite"
	oPrint:Say(nLinha * nLinAux, nColuna * 35, STR0023   , oFont1)  // "Data Processamento"
	oPrint:Say(nLinha * nLinAux, nColuna * 46, STR0010   , oFont1)  // "Nosso Número"
	nLinAux := 48.3
	oPrint:Say(nLinha * nLinAux, nColuna * 2 , aDados[15], oFont2)  // Emissao
	oPrint:Say(nLinha * nLinAux, nColuna * 11, aDados[12], oFont2)  // Numero documento
	oPrint:Say(nLinha * nLinAux, nColuna * 19, aDados[18], oFont2)  // Tipo Doc
	oPrint:Say(nLinha * nLinAux, nColuna * 27, aDados[24], oFont2)  // Aceite
	oPrint:Say(nLinha * nLinAux, nColuna * 35, aDados[16], oFont2)  // Processamento
	oPrint:Say(nLinha * nLinAux, nColuna * 46, aDados[11], oFont2)  // Nosso Numero
	// Desenho LINE D
	nLinAux := 46.1
	oPrint:Line(nLinha * nLinAux, nColuna * 10, nLinha * 49.1, nColuna * 10)  // Divisor de Coluna
	oPrint:Line(nLinha * nLinAux, nColuna * 18, nLinha * 49.1, nColuna * 18)  // Divisor de Coluna
	oPrint:Line(nLinha * nLinAux, nColuna * 26, nLinha * 49.1, nColuna * 26)  // Divisor de Coluna
	oPrint:Line(nLinha * nLinAux, nColuna * 34, nLinha * 49.1, nColuna * 34)  // Divisor de Coluna
	oPrint:Line(nLinha * nLinAux, nColuna * 45, nLinha * 49.1, nColuna * 45)  // Divisor de Coluna
	oPrint:Line(nLinha * 49.1, nColuna     , nLinha * 49.1, 570         )  // Linha Horizontal

	// Dados LINE E
	nLinAux := 50.1
	oPrint:Say(nLinha * nLinAux, nColuna * 2 , STR0024         , oFont1)  // "Uso do Banco"
	oPrint:Say(nLinha * nLinAux, nColuna * 11, STR0025         , oFont1)  // "Carteira"
	oPrint:Say(nLinha * nLinAux, nColuna * 19, STR0026         , oFont1)  // "Espécie"
	oPrint:Say(nLinha * nLinAux, nColuna * 27, STR0027         , oFont1)  // "Quantidade"
	oPrint:Say(nLinha * nLinAux, nColuna * 35, '(x) ' + STR0028, oFont1)  // "Valor"
	oPrint:Say(nLinha * nLinAux, nColuna * 46, '(=) ' + STR0013, oFont1)  // "Valor do Documento"
	nLinAux := 51.3
	oPrint:Say(nLinha * nLinAux, nColuna * 11, aDados[20]      , oFont2)  // Carteira
	oPrint:Say(nLinha * nLinAux, nColuna * 19, aDados[19]      , oFont2)  // Especie
	oPrint:Say(nLinha * nLinAux, nColuna * 46, aDados[17]      , oFont2)  // Valor
	// Desenho LINE E
	oPrint:Line(nLinha * 49.1, nColuna * 10, nLinha * 52.1, nColuna * 10)  // Divisor de Coluna
	oPrint:Line(nLinha * 49.1, nColuna * 18, nLinha * 52.1, nColuna * 18)  // Divisor de Coluna
	oPrint:Line(nLinha * 49.1, nColuna * 26, nLinha * 52.1, nColuna * 26)  // Divisor de Coluna
	oPrint:Line(nLinha * 49.1, nColuna * 34, nLinha * 52.1, nColuna * 34)  // Divisor de Coluna
	oPrint:Line(nLinha * 49.1, nColuna * 45, nLinha * 52.1, nColuna * 45)  // Divisor de Coluna

	oPrint:Line(nLinha * 52.1, nColuna, nLinha * 52.1, 570)  // Linha Horizontal

	// LINE F
	oPrint:Say(nLinha * 53.1, nColuna * 2 , STR0029         , oFont1)  // "Informações de Responsabilidade do Beneficiário"

    //Boleto com PIX, devemos ajustar o tamanho maximo da linha para não conflitar com as mensagens
    If !Empty(aDados[32])
        nMaxLinMsg := 64
    Endif

	If(aDados[21] != Nil)
		formatMsgTicket("001", oPrint, nLinha, nColuna, @nMsg, aDados[21], oFont2, nMaxLinMsg) //Mensagem do boleto
		nNumMsg += 1
	EndIf

	If(!Empty(aDados[25]))
		formatMsgTicket("001", oPrint, nLinha, nColuna, @nMsg, aDados[25], oFont1, nMaxLinMsg + 28) // "Campo livre sobre desconto"
		nNumMsg += 1
	EndIf

	If(!Empty(aDados[26]))
		formatMsgTicket("001", oPrint, nLinha, nColuna, @nMsg, aDados[26], oFont1, nMaxLinMsg + 28) // "Msg livre juros"
		nNumMsg += 1
	EndIf

	If(!Empty(aDados[27]))
		formatMsgTicket("001", oPrint, nLinha, nColuna, @nMsg, aDados[27], oFont1, nMaxLinMsg + 28)  // "Msg livre multa"
		nNumMsg += 1
		If (nNumMsg > 3)
			nOffset += 8
		EndIf
	EndIf

	If(!Empty(aDados[34]) .And. aDados[34] == 1 .And. !Empty(aDados[33]))
		formatMsgTicket("001", oPrint, nLinha, nColuna, @nMsg, aDados[33], oFont1, nMaxLinMsg + 28)  // "Msg livre abatimento"
		nNumMsg += 1
		If (nNumMsg > 3)
			nOffset += 8
		EndIf
	EndIf

	oPrint:Say(nLinha * 53.1, nColuna * 46, '(-) ' + "Desconto/Abatimento", oFont1)  // "Desconto/Abatimento"
	If !Empty(aDados[34]) .And. aDados[34] == 2
		oPrint:Say(nLinha * 54.3, nColuna * 46, aDados[36]        , oFont2)  // Valor Desconto/Abatimento
	EndIf

	oPrint:Line(nLinha * 55.1, nColuna * 45, nLinha * 55.1, 570         )  // Linha Horizontal
	// LINE G
	oPrint:Say(nLinha * 56.1, nColuna * 46, '(+) ' + "Juros/Multa", oFont1)  //"Juros/Multa"
	oPrint:Line(nLinha * 58.1, nColuna * 45,  nLinha * 58.1, 570)        // Linha Horizontal
	// LINE H
	oPrint:Say(nLinha * 59.1, nColuna * 46, '(=) '+ "Valor Cobrado", oFont1)  // "Valor Cobrado"
	If !Empty(aDados[34]) .And. aDados[34] == 2
		oPrint:Say(nLinha * 60.3, nColuna * 46, aDados[35]        , oFont2)  // Valor Cobrado
	EndIf
	// QrCode
	If !Empty(aDados[32])
		nOffset := 50
		oPrint:Say(nLinha * 53.1   , nColuna * 33, 'Pague com Pix'   , oFont1)       // 'Pague com Pix'
		oPrint:QRCode(nLinha * 64.5, nColuna * 33, aDados[32], 110 )
	EndIf

	oPrint:Line((nLinha * 52.1), nColuna * 45, (nLinha * 61.1) + nOffset, nColuna * 45)      //F/G/H - VERTICAL
	oPrint:Line((nLinha * 61.1) + nOffset , nColuna     ,  (nLinha * 61.1) + nOffset, 570)  // Linha Horizontal

	// LINE I
	oPrint:Say((nLinha * 62.1) + nOffset, nColuna * 2 , "Nome do pagador: " + "CPF/CNPJ/Endereço"                            , oFont1)  // "Nome do pagador: " "CPF/CNPJ/Endereço"
	oPrint:Say((nLinha * 63.1) + nOffset, nColuna * 2 , SubStr(aDados[8],1,90) + ' - ' +  aDados[9]  , oFont1)  // pagador nome cpf/cnpj
	oPrint:Say((nLinha * 64.2) + nOffset, nColuna * 2 , SubStr(aDados[28],1,120)                     , oFont1)  // Logradouro. Cob.
	oPrint:Say((nLinha * 65.3) + nOffset, nColuna * 2 , SubStr(aDados[29],1,120)                     , oFont1)  // Bairro
	oPrint:Say((nLinha * 66.4) + nOffset, nColuna * 2 , SubStr(aDados[10],1,120)                     , oFont1)  // CEP Cidade UF
	oPrint:Say((nLinha * 67.5) + nOffset, nColuna * 35, "Código de Baixa"                                      , oFont1)  // "Código de Baixa"
	oPrint:Line((nLinha * 68 ) + nOffset, nColuna     ,  (nLinha * 68) + nOffset, 570 ) // Linha Horizontal

	// LINE J
	oPrint:Say( (nLinha * 69.2) + nOffset, nColuna * 2 , "Beneficiário Final", oFont1)  // "Beneficiário Final"
	oPrint:Say( (nLinha * 69.2) + nOffset, nColuna * 35, "Autenticação Mecânica", oFont1)  // "Autenticação Mecânica"
	oPrint:Say( (nLinha * 69.2) + nOffset, nColuna * 44, ' - '  , oFont1)
	oPrint:Say( (nLinha * 69.2) + nOffset, nColuna * 46, "Ficha de Compensação", oFont1)  // "Ficha de Compensação"
	// CÓDIGO DE BARRAS
	oPrint:FWMsBar("INT25", 60 + (nOffset / 10), 1.8, aDados[22], oPrint, .F., Nil, Nil, 0.025, 0.8, Nil, Nil, "A", .F.)  // Cod. Barras

	oPrint:EndPage()
	FreeObj(oData)
	FreeObj(oFont1)
	FreeObj(oFont2)
	FreeObj(oFont3)
	FwFreeArray(aDados)
Return

/*/{Protheus.doc} bol341
  Gera o boleto do Banco do Itaú
  @type function
  @version  12.1.33
  @author daniel.muniz
  @since 27/05/2021
  @param cData, Character, dados do boleto
  @param oPrint, Object, Objeto do FWMSPrinter
/*/
Static Function bol341(cData As Character, oPrint AS Object)
  Local aDados      As Array
  Local nI          As Numeric
  Local nLocal      as Numeric
  Local nOffset     As Numeric
  Local nOffsetLine As Numeric
  Local nOffsetRec  As Numeric
  Local nOffsetBol  As Numeric
  Local nLinha      As Numeric
  Local nColuna     As Numeric
  Local nMsg        As Numeric
  Local cAuxMsg     As Character
  Local oData       As Object
  Local oFont7      As Object
  Local oFont8      As Object
  Local oFont10     As Object
  Local oFont11     As Object
  Local oFont15     As Object
  Local oFont14n    As Object

  oData := JsonObject():new()
  oData:fromJson(cData)

  oFont7     := TFont():New("Arial"      ,9,7,.T.,.T.,5,.T.,5,.T.,.F.)
  oFont8     := TFont():New("Arial"      ,9,8,.T.,.F.,5,.T.,5,.T.,.F.)
  oFont10    := TFont():New("Arial"      ,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
  oFont11    := TFont():New("Arial"      ,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
  oFont15    := TFont():New("Arial"      ,9,17,.T.,.T.,5,.T.,5,.T.,.F.)
  oFont14n   := TFont():New("Arial"      ,9,16,.T.,.F.,5,.T.,5,.T.,.F.)

  nLinha      := 10
  nColuna     := 10
  nOffsetBol  := 0
  nOffsetRec  := 0
  nOffsetLine := 0
  aDados      := {}

  // Beneficiario
  aAdd(aDados, oData['beneficiario']['banco'])     // 1 - Numero do Banco
  aAdd(aDados, oData['beneficiario']['agencia'])   // 2 - Agencia/Conta Beneficiário
  aAdd(aDados, oData['beneficiario']['nome'])      // 3 - Nome Benef.
  aAdd(aDados, oData['beneficiario']['cnpj'])      // 4 - CNPJ Benef.
  aAdd(aDados, oData['beneficiario']['endereco'])  // 5 - Endereço Benef.

  // Pagador
  aAdd(aDados, oData['pagador']['nome'])           // 6 - Pagador
  aAdd(aDados, oData['pagador']['cnpj/cpf'])       // 7 - CPF Pagador
  aAdd(aDados, oData['pagador']['endereco'])       // 8 - End. Cob.

  // Dados do Boleto
  aAdd(aDados, oData['boleto']['nossoNumero'])     // 9 - Nosso Numero
  aAdd(aDados, oData['boleto']['numeroDocumento']) // 10 - Numero documento
  aAdd(aDados, oData['boleto']['linhaDigitavel'])  // 11 - Linha Digitavel
  aAdd(aDados, oData['boleto']['codigoBarras'])    // 12 - Cod. Barras
  aAdd(aDados, oData['boleto']['localPagamento'])  // 13 - Local Pagamento
  aAdd(aDados, oData['boleto']['usoBanco'])        // 14 - Uso Banco
  aAdd(aDados, oData['boleto']['mensagem'])        // 15 - Mensagem
  aAdd(aDados, oData['boleto']['vencimento'])      // 16 - Vencimento
  aAdd(aDados, oData['boleto']['emissao'])         // 17 - Emissao
  aAdd(aDados, oData['boleto']['processamento'])   // 18 - Processamento
  aAdd(aDados, oData['boleto']['especieDoc'])      // 19 - Especie Documento
  aAdd(aDados, oData['boleto']['especie'])         // 20 - Especie Moeda
  aAdd(aDados, oData['boleto']['aceite'])          // 21 - Aceite
  aAdd(aDados, oData['boleto']['carteira'])        // 22 - Carteira
  aAdd(aDados, oData['boleto']['valor'])           // 23 - Valor
  aAdd(aDados, oData['boleto']['desconto'])        // 24 - Desconto
  aAdd(aDados, oData['boleto']['juroMulta'])       // 25 - Juros/Multa
  aAdd(aDados, oData['boleto']['totalCobrado'])    // 26 - Valor Cobrado

  aAdd(aDados, oData['boleto']['msgDesconto'])     //27 - Desconto
  aAdd(aDados, oData['boleto']['msgJuros'])        //28 - Juro Multa
  aAdd(aDados, oData['boleto']['msgMulta'])        //29 - Juro Multa

  aAdd(aDados, oData['boleto']['instr_msg1'])      //30 - Mensagem 1
  aAdd(aDados, oData['boleto']['instr_msg2'])      //31 - Mensagem 2
  aAdd(aDados, oData['boleto']['instr_msg3'])      //32 - Mensagem 3

  // Beneficiario
  aAdd(aDados, oData['beneficiario']['logradouro'])   // 33 - logradouro Benef.
  aAdd(aDados, oData['beneficiario']['bairro'])       // 34 - bairro Benef.

  // Pagador
  aAdd(aDados, oData['pagador']['logradouro'])       // 35 - logradouro
  aAdd(aDados, oData['pagador']['bairro'])           // 36 - End. Cob.
  aAdd(aDados, oData['boleto']['qrCode'])            // 37 - QRCode


  oPrint:SetPortrait()
  oPrint:StartPage()

  //RECIBO DO PAGADOR
  nOffset := nOffsetRec
  //Desenho LINE(A)
  oPrint:Say      ( nLinha * 6   + nOffset, nColuna * 25, STR0017, oFont8 )
  oPrint:SayAlign ( nLinha * 6.5 + nOffset, nColuna * 46, STR0006, oFont11, nColuna * 11, nLinha,, 1, 0 )
  oPrint:Line     ( nLinha * 8   + nOffset, nColuna * 22.5, nLinha * 8 + nOffset, 570, CLR_BLACK )  // Linha Horizontal
  //Dados LINE(A)
  oPrint:SayBitmap( nLinha * 8    + nOffset, nColuna * 1.5, 'NGFITAU.bmp', 110, 20)       //Logo do banco
  oPrint:Line     ( nLinha * 10.5 + nOffset, nColuna * 22.5, nLinha * 8 + nOffset, nColuna * 22.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Say      ( nLinha * 9    + nOffset, nColuna * 23  , STR0035             , oFont8  )
  oPrint:Say      ( nLinha * 10   + nOffset, nColuna * 23.5, aDados[16]          , oFont10 )  // Vencimento
  oPrint:Line     ( nLinha * 10.5 + nOffset, nColuna * 35.5, nLinha * 8 + nOffset, nColuna * 35.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Say      ( nLinha * 9    + nOffset, nColuna * 36  , STR0013             , oFont8  )
  oPrint:SayAlign ( nLinha * 9    + nOffset, nColuna * 36.5, aDados[23]          , oFont10, nColuna * 20, nLinha,, 1, 0)   // Valor do Documento
  oPrint:Line     ( nLinha * 10.5 + nOffset, nColuna       , nLinha * 10.5 + nOffset, 570, CLR_BLACK )                // Linha Horizontal
  // LINE (B)
  oPrint:Say  ( nLinha * 11.5 + nOffset, nColuna * 2   , STR0036                , oFont8 ) // "Pagador"
  oPrint:Say  ( nLinha * 12.5 + nOffset, nColuna * 2.5 , SubStr(aDados[6],1,50)              , oFont10)
  oPrint:Line ( nLinha * 13   + nOffset, nColuna * 29.5, nLinha * 10.5 + nOffset, nColuna * 29.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Say  ( nLinha * 11.5 + nOffset, nColuna * 30  , STR0037                , oFont8 ) // "Beneficiario"
  oPrint:Say  ( nLinha * 12.5 + nOffset, nColuna * 30.5, SubStr(aDados[3],1,45)              , oFont10)
  oPrint:Line ( nLinha * 13   + nOffset, nColuna       , nLinha * 13 + nOffset  , 570, CLR_BLACK )              // Linha horizontal fechando a sessao
  // LINE (C)
  oPrint:Say  ( nLinha * 14   + nOffset, nColuna * 2  , STR0038                , oFont8 ) //Endereço Beneficiário/Beneficiário Final
  oPrint:Say  ( nLinha * 15   + nOffset, nColuna * 2.5, SubStr(aDados[33],1,100)              , oFont10)
  oPrint:Say  ( nLinha * 16   + nOffset, nColuna * 2.5, SubStr(aDados[34],1,100)              , oFont10)
  oPrint:Say  ( nLinha * 17   + nOffset, nColuna * 2.5, SubStr(aDados[5],1,100)              , oFont10)


  oPrint:Line ( nLinha * 17.5 + nOffset, nColuna      , nLinha * 17.5 + nOffset, 570, CLR_BLACK ) // Linha horizontal fechando a sessao

  // LINE (D)
  oPrint:Say  ( nLinha * 18.5 + nOffset, nColuna * 2   , STR0016                 , oFont8  ) // Agencia/ Conta Beneficiário
  oPrint:Say  ( nLinha * 19.5 + nOffset, nColuna * 2.5 , aDados[2]               , oFont10 )
  oPrint:Line ( nLinha * 20   + nOffset, nColuna * 19.5, nLinha * 17.5 + nOffset , nColuna * 19.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Say  ( nLinha * 18.5 + nOffset, nColuna * 20  , STR0010                 , oFont8  ) // Nosso Numero
  oPrint:Say  ( nLinha * 19.5 + nOffset, nColuna * 20.5, aDados[9]               , oFont10 )
  oPrint:Line ( nLinha * 20   + nOffset, nColuna * 33.5, nLinha * 17.5 + nOffset , nColuna * 33.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Say  ( nLinha * 18.5 + nOffset, nColuna * 34  , STR0039                 , oFont8  )  // Numero documento
  oPrint:Say  ( nLinha * 19.5 + nOffset, nColuna * 34.5, aDados[10]              , oFont10 )
  oPrint:Line ( nLinha * 20   + nOffset, nColuna * 43.5, nLinha * 17.5 + nOffset , nColuna * 43.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Say  ( nLinha * 18.5 + nOffset, nColuna * 44  , STR0040                 , oFont8  ) // CNPJ
  oPrint:Say  ( nLinha * 19.5 + nOffset, nColuna * 44.5, aDados[4]               , oFont10 )
  oPrint:Line ( nLinha * 20   + nOffset, nColuna       , nLinha * 20 + nOffset   , 570, CLR_BLACK ) // Linha horizontal fechando a sessao

  nOffset += nOffsetLine
  //Pontilhado separador
  For nI := 0 to 600 step 5
    oPrint:Line( nLinha * 22 + nOffset, nI, nLinha * 22 + nOffset, nI+2, CLR_BLACK )
  Next nI

  nOffset += nOffsetBol

  // BOLETO DE COBRANÇA
  // Dados LINE(A)
  oPrint:SayBitmap( nLinha * 22.5 + nOffset, nColuna * 1.5 , 'NGFITAU.bmp', 110, 20)       //Logo do banco
  oPrint:Say      ( nLinha * 24.5 + nOffset, nColuna * 14.5, aDados[1] , oFont15 )   // Numero do Banco
  oPrint:Say      ( nLinha * 24.5 + nOffset, nColuna * 20.5, aDados[11], oFont14n )   // Linha Digitavel
  // Desenho LINE(A)
  oPrint:Line ( nLinha * 23 + nOffset, nColuna * 13, nLinha * 25 + nOffset, nColuna * 13, CLR_BLACK ) // Divisor de Coluna
  oPrint:Line ( nLinha * 23 + nOffset, nColuna * 19, nLinha * 25 + nOffset, nColuna * 19, CLR_BLACK ) // Divisor de campo
  oPrint:Line ( nLinha * 25 + nOffset, nColuna     , nLinha * 25 + nOffset, 570         , CLR_BLACK ) // Linha Horizontal

  // Dados LINE B
  oPrint:Say      ( nLinha * 26 + nOffset, nColuna * 2   , STR0018      , oFont8 ) // Local Pagamento
  For nLocal := 1 to Len(aDados[13])
    oPrint:Say      ( nLinha * (26 + nLocal) + nOffset, nColuna * 2.5 , AllTrim(aDados[13][nLocal]) + IIF(nLocal == 1, ".", ""), oFont7)  // Local Pagamento
  Next nLocal
  oPrint:Say      ( nLinha * 26 + nOffset, nColuna * 44  , STR0035    , oFont8 )
  oPrint:SayAlign ( nLinha * 27 + nOffset, nColuna * 44.5, aDados[16] , oFont10, nColuna * 12, nLinha,, 1, 0) // Vencimento
  // Desenho LINE B
  oPrint:Line ( nLinha * 25   + nOffset, nColuna * 43.5, nLinha * 28.5 + nOffset, nColuna * 43.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Line ( nLinha * 28.5 + nOffset, nColuna       , nLinha * 28.5 + nOffset, 570           , CLR_BLACK ) // Linha Horizontal
  // Dados LINE C
  oPrint:Say      ( nLinha * 29.5 + nOffset, nColuna * 2   , STR0037    , oFont8) // "Beneficiario"
  oPrint:Say      ( nLinha * 30.5 + nOffset, nColuna * 2.5 , SubStr(aDados[3],1,45)   , oFont10)
  oPrint:Say      ( nLinha * 29.5 + nOffset, nColuna * 44  , STR0016    , oFont8 )
  oPrint:SayAlign ( nLinha * 29.5 + nOffset, nColuna * 44.5, aDados[2]  , oFont10, nColuna * 12, nLinha,, 1, 0) // Agencia Conta
  // Desenho LINE C
  oPrint:Line ( nLinha * 28.5 + nOffset, nColuna * 43.5, nLinha * 31 + nOffset, nColuna * 43.5, CLR_BLACK ) // Divisor de Coluna
  oPrint:Line ( nLinha * 31   + nOffset, nColuna       , nLinha * 31 + nOffset, 570           , CLR_BLACK ) // Linha Horizontal

  // Dados LINE D
  oPrint:Say      ( nLinha * 32 + nOffset, nColuna * 2   , STR0020    , oFont8  ) // Data do Documento
  oPrint:Say      ( nLinha * 33 + nOffset, nColuna * 2.5 , aDados[17] , oFont10 )
  oPrint:Say      ( nLinha * 32 + nOffset, nColuna * 11  , STR0041    , oFont8  ) // Numero documento
  oPrint:Say      ( nLinha * 33 + nOffset, nColuna * 11.5, aDados[10] , oFont10 )
  oPrint:Say      ( nLinha * 32 + nOffset, nColuna * 23  , STR0042    , oFont8  ) // Especie doc.
  oPrint:Say      ( nLinha * 33 + nOffset, nColuna * 23.5, aDados[19] , oFont10 )
  oPrint:Say      ( nLinha * 32 + nOffset, nColuna * 30  , STR0022    , oFont8  ) // Aceite
  oPrint:Say      ( nLinha * 33 + nOffset, nColuna * 30.5, aDados[21] , oFont10 )
  oPrint:Say      ( nLinha * 32 + nOffset, nColuna * 35  , STR0043    , oFont8  ) // Processamento
  oPrint:Say      ( nLinha * 33 + nOffset, nColuna * 35.5, aDados[18] , oFont10 )
  oPrint:Say      ( nLinha * 32 + nOffset, nColuna * 44  , STR0010    , oFont8  ) // Nosso Numero
  oPrint:SayAlign ( nLinha * 32 + nOffset, nColuna * 44.5, aDados[9]  , oFont10 , nColuna * 12, nLinha,, 1, 0) // Nosso Número

  // Desenho LINE D
  oPrint:Line ( nLinha * 31   + nOffset, nColuna * 10.5, nLinha * 33.5 + nOffset, nColuna * 10.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 31   + nOffset, nColuna * 22.5, nLinha * 33.5 + nOffset, nColuna * 22.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 31   + nOffset, nColuna * 29.5, nLinha * 33.5 + nOffset, nColuna * 29.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 31   + nOffset, nColuna * 34.5, nLinha * 33.5 + nOffset, nColuna * 34.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 31   + nOffset, nColuna * 43.5, nLinha * 33.5 + nOffset, nColuna * 43.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 33.5 + nOffset, nColuna       , nLinha * 33.5 + nOffset, 570           , CLR_BLACK )  // Linha Horizontal

  // Dados LINE E
  oPrint:Say      ( nLinha * 34.5 + nOffset, nColuna * 2   , STR0024         , oFont8  ) // Uso do Banco
  oPrint:Say      ( nLinha * 35.5 + nOffset, nColuna * 2.5 , aDados[14]      , oFont10 )
  oPrint:Say      ( nLinha * 34.5 + nOffset, nColuna * 11  , STR0025         , oFont8  ) // Carteira
  oPrint:Say      ( nLinha * 35.5 + nOffset, nColuna * 11.5, aDados[22]      , oFont10 )
  oPrint:Say      ( nLinha * 34.5 + nOffset, nColuna * 17  , STR0026         , oFont8  ) // Especie
  oPrint:Say      ( nLinha * 35.5 + nOffset, nColuna * 17.5, aDados[20]      , oFont10 )
  oPrint:Say      ( nLinha * 34.5 + nOffset, nColuna * 23  , STR0027         , oFont8  ) // Quantidade
  oPrint:Say      ( nLinha * 35.5 + nOffset, nColuna * 23.5, ''              , oFont10 )
  oPrint:Say      ( nLinha * 34.5 + nOffset, nColuna * 35  , STR0028         , oFont8  ) // Valor
  oPrint:Say      ( nLinha * 35.5 + nOffset, nColuna * 35.5, ''              , oFont10 )
  oPrint:Say      ( nLinha * 34.5 + nOffset, nColuna * 44  , '(=) ' + STR0013, oFont8  ) // Valor Documento
  oPrint:SayAlign ( nLinha * 34.5 + nOffset, nColuna * 44.5, aDados[23]           , oFont10 , nColuna * 12, nLinha,, 1, 0) // Valor Documento
  // Desenho LINE E
  oPrint:Line ( nLinha * 33.5 + nOffset, nColuna * 10.5, nLinha * 36 + nOffset, nColuna * 10.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 33.5 + nOffset, nColuna * 16.5, nLinha * 36 + nOffset, nColuna * 16.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 33.5 + nOffset, nColuna * 22.5, nLinha * 36 + nOffset, nColuna * 22.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 33.5 + nOffset, nColuna * 34.5, nLinha * 36 + nOffset, nColuna * 34.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 33.5 + nOffset, nColuna * 43.5, nLinha * 36 + nOffset, nColuna * 43.5, CLR_BLACK )  // Divisor de Coluna
  oPrint:Line ( nLinha * 36   + nOffset, nColuna       , nLinha * 36 + nOffset, 570           , CLR_BLACK )   // Linha Horizontal

  // LINE F G H
  oPrint:Say      ( nLinha * 37 + nOffset, nColuna * 2   , STR0044, oFont8 ) // Informações - # "Instruções de Responsabilidade do Beneficiário. Qualquer dúvida sobre este boleto contate o beneficiário."

  /* Bloco de mensagem - início */
  nMsg := 39

  If(!Empty(aDados[27]))
    oPrint:Say(nLinha * nMsg, nColuna * 2 , aDados[27] , oFont8)  // "Campo livre sobre desconto"
    nMsg += 1.5
  EndIf

  If(!Empty(aDados[28]))
    oPrint:Say(nLinha * nMsg, nColuna * 2 , aDados[28] , oFont8)  // "Msg livre juros"
    nMsg += 1.5
  EndIf

  If(!Empty(aDados[29]))
    oPrint:Say(nLinha * nMsg, nColuna * 2 , aDados[29] , oFont8)  // "Msg livre multa"
    nMsg += 1.5
  EndIf


  If(!Empty(aDados[30]) .Or. (Len(aDados[15]) > 0 .And. !Empty(aDados[15][1])))
    cAuxMsg := aDados[30]
    If Empty(cAuxMsg)
      cAuxMsg := aDados[15][1]
    EndIf

    oPrint:Say(nLinha * nMsg, nColuna * 2 , cAuxMsg , oFont8)  // "Msg 1 Cadastro Mensagem da SEE"
    nMsg += 1.5
  EndIf

  If(!Empty(aDados[31]) .Or. (Len(aDados[15]) > 1 .And. !Empty(aDados[15][2])))
    cAuxMsg := aDados[31]
    If Empty(cAuxMsg)
      cAuxMsg := aDados[15][2]
    EndIf

    oPrint:Say(nLinha * nMsg, nColuna * 2 , cAuxMsg , oFont8)  // "Msg 2 Cadastro Mensagem da SEE"
    nMsg += 1.5
  EndIf

  If(!Empty(aDados[32]) .Or. (Len(aDados[15]) > 2 .And. !Empty(aDados[15][3])))
    cAuxMsg := aDados[32]
    If Empty(cAuxMsg)
      cAuxMsg := aDados[15][3]
    EndIf

    oPrint:Say(nLinha * nMsg, nColuna * 2 , cAuxMsg , oFont8)  // "Msg 3 Cadastro Mensagem da SEE"
    nMsg += 1.5
  EndIf

  /* Bloco de mensagem - Final */

  oPrint:Say      ( nLinha * 37 + nOffset, nColuna * 44  , '(-) ' + STR0030 , oFont8 ) // Desconto/Abatimento
  oPrint:SayAlign ( nLinha * 37 + nOffset, nColuna * 44.5, ""               , oFont10 , nColuna * 12, nLinha,, 1, 0) // Desconto
  oPrint:Say      ( nLinha * 42 + nOffset, nColuna * 44  , '(+) ' + STR0031 , oFont8 ) // Juros/Multa
  oPrint:SayAlign ( nLinha * 42 + nOffset, nColuna * 44.5, ""               , oFont10 , nColuna * 12, nLinha,, 1, 0) // Juros
  oPrint:Say      ( nLinha * 47 + nOffset, nColuna * 44  , '(=) ' + STR0032 , oFont8 ) // Valor Cobrado
  oPrint:SayAlign ( nLinha * 47 + nOffset, nColuna * 44.5, ""               , oFont10 , nColuna * 12, nLinha,, 1, 0) // Valor Cobrado
  // DESENHO F G H
  oPrint:Line ( nLinha * 36   + nOffset, nColuna * 43.5, nLinha * 48.5 + nOffset, nColuna * 43.5, CLR_BLACK ) // Linha Vertical
  oPrint:Line ( nLinha * 38.5 + nOffset, nColuna * 43.5, nLinha * 38.5 + nOffset, 570           , CLR_BLACK ) // Linha Horizontal
  oPrint:Line ( nLinha * 41   + nOffset, nColuna * 43.5, nLinha * 41   + nOffset, 570           , CLR_BLACK ) // Linha Horizontal
  oPrint:Line ( nLinha * 43.5 + nOffset, nColuna * 43.5, nLinha * 43.5 + nOffset, 570           , CLR_BLACK ) // Linha Horizontal
  oPrint:Line ( nLinha * 46   + nOffset, nColuna * 43.5, nLinha * 46   + nOffset, 570           , CLR_BLACK ) // Linha Horizontal
  oPrint:Line ( nLinha * 48.5 + nOffset, nColuna       , nLinha * 48.5 + nOffset, 570           , CLR_BLACK ) // Linha Horizontal

  // LINE I
  oPrint:Say  ( nLinha * 49.5 + nOffset, nColuna * 2 , STR0036    , oFont8 ) // Pagador
  oPrint:Say  ( nLinha * 49.5 + nOffset, nColuna * 8 , SubStr(aDados[6],1,50)  , oFont10)
  oPrint:Say  ( nLinha * 49.5 + nOffset, nColuna * 38, STR0019    , oFont8 ) // CPF/CNPJ
  oPrint:Say  ( nLinha * 49.5 + nOffset, nColuna * 42, aDados[7]  , oFont10)
  oPrint:Say  ( nLinha * 50.5 + nOffset, nColuna * 2 , STR0045    , oFont8 ) // Endereço
  oPrint:Say  ( nLinha * 50.5 + nOffset, nColuna * 8 , SubStr(aDados[35],1,100)  , oFont10)
  oPrint:Say  ( nLinha * 51.5 + nOffset, nColuna * 8 , SubStr(aDados[36],1,100)  , oFont10)
  oPrint:Say  ( nLinha * 52.5 + nOffset, nColuna * 8 , SubStr(aDados[8],1,100)  , oFont10)
  oPrint:Say  ( nLinha * 53.5 + nOffset, nColuna * 2 , STR0009    , oFont8 ) // Beneficiário Final
  oPrint:Say  ( nLinha * 53.5 + nOffset, nColuna * 38, STR0019    , oFont8 ) // CPF/CNPJ

  oPrint:Line ( nLinha * 54 + nOffset, nColuna    , nLinha * 54 + nOffset, 570, CLR_BLACK ) // Linha Horizontal
  // LINE J
  oPrint:SayAlign ( nLinha * 54 + nOffset, nColuna * 44.5, STR0034, oFont11, nColuna * 12, nLinha,, 1, 0) // Ficha de Compensação
  oPrint:SayAlign ( nLinha * 55 + nOffset, nColuna * 44.5, STR0017, oFont8 , nColuna * 12, nLinha,, 1, 0) // Autenticação Mecânica

  // CÓDIGO DE BARRAS
  oPrint:FWMsBar("INT25", (46 + (nOffset * (42/500))), 2,aDados[12],oPrint,.F.,CLR_BLACK,.T.,0.025,0.8,.F.,,,.F.,,,.F.)
  If !Empty(aDados[37])
    oPrint:Say( nLinha * 57 + nOffset, nColuna * 46, STR0050, oFont8)  // 'Pague com Pix'
    oPrint:QRCode(nLinha * 68.5 + nOffset  , nColuna * 46 ,aDados[37], 110 )
  EndIf
  oPrint:EndPage()

  FreeObj(oData)
  FreeObj(oFont8)
  FreeObj(oFont10)
  FreeObj(oFont11)
  FreeObj(oFont15)
  FreeObj(oFont14n)
  FwFreeArray(aDados)

Return

Static Function formatMsgTicket(cFebraban As Character,;
                          oPrint As Object,;
                          nLinha As Numeric,;
                          nColuna As Numeric,;
                          nCoord As Numeric,;
                          cMsg As Character,;
                          oFont As Object,;
                          nSizeMax As Numeric)
  Local nLimit := 0 As Numeric
  Local nX := 0 As Numeric
  Local nDiff := 0 As Numeric
  Local nSizeIni := 1 As Numeric

  Default cFebraban := ""
  Default oPrint := NIL
  Default nLinha := 0
  Default nColuna := 0
  Default nCoord := 0
  Default cMsg := ""
  Default oFont := NIL
  Default nSizeMax := 0

  if !Empty(AllTrim(cMsg))
    //Limite da mensagem seguindo as documentações dos bancos
    Do Case
      Case cFebraban == "001"
        nLimit := 165
    End Case

    If Len(cMsg) > nSizeMax // Verifica se o tamanho da mensagem é maior que o tamanho maximo permitido na linha
      nDiff := Round(nLimit / nSizeMax, 0)
      For nX := 1 to nDiff
        oPrint:Say(nLinha * nCoord, nColuna * 2 , LTrim(Substr(cMsg, nSizeIni, nSizeMax)), oFont)
        nSizeIni += nSizeMax
        nCoord += 1

        If nX == nDiff //Pula linha caso tenha terminado de quebrar a mensagem
          nCoord += 1
          Exit
        Endif
      Next nX
    Else
      oPrint:Say(nLinha * nCoord, nColuna * 2 , Substr(cMsg, 1, nSizeMax), oFont)
      nCoord += 1.5
    Endif
  Else
    nCoord += 1
  Endif

Return

Static Function LogoBB() As Character
  Local clogoBase64 As Character
  clogoBase64 := "Qk2OCgAAAAAAAD4AAAAoAAAAdAEAADcAAAABAAEAAAAAAFAKAAATCwAAEwsAAAAAAAAAAAAAAAAAAP///wD/////////////////////////////////////////////////////////////8AD////////////////////////////////////////////////////"
  clogoBase64 += "/////////8AD/////////////////////////////////////////////////////////////8AD+///8f///////////////////////////////////////////////////////8AD+P//wH/////////////////////////////////////////////////////"
  clogoBase64 += "//8AD+H//gD///////////////////////////////////////////////////////8AD+B/+AA///////////////////////////////////////////////////////8AD+A/8AAf//////////////////////////////////////////////////////8AD+A"
  clogoBase64 += "PwAAH//////////////////////////////////////////////////////8AD+APgAAD//////////////////////////////////////////////////////8AD/geABgA/////////////////wB//AH//////4Af//////////////////////8AD/x8AH4Af/"
  clogoBase64 += "/8AAA/A/+Awf4B+AAf8AB/+AAP/gAH/wAAH+A/gAf/AAAD8B4AA/8AD//wAf+AH//8AAAPAf8AwfwB8AAPwAAf+AAH/AAD/wAAB+A/gAP+AAAB8B4AA/8AD//gA//AD//8AAAHAf8BwfwB8AAHwAAf+AAB+AAB/wAAAeA/gAP+AAAA8B4AA/8AD/+AD//AA//8AAADg"
  clogoBase64 += "f8BwfwB4DwHgHAP+AAB+A8B/wAAAeA/AgP+AAAAcB4AB/8AD/8AH/+AAf/8AAADgP8BwfgB4D4HgPgP+B8A8A+A/wAAAOA/AwP8B/+AcB4D//8AD/wAfP4AAH/8AfgBgP4DwfgB4H4DgfwP+B+A8B+A/wD+AOA+BwH8B//AcB4D//8AD/gA8HwAAD/8AfwBwAADwfAB"
  clogoBase64 += "wH4DAfwH+B/A8B+A/wD/AGA+BwAAB//AcB4D//8AD+AB4B4AAA/8Af4BwAADwfABwH4DAfwH+B/AcB/A/wD/AGA8D4AAB//AcB4D//8AD/ADwA+AAB/8Af4BwAAHwfABwH//AfwH+B/AcB/AfwD/AGA8D4AAD/+AcB4D//8AD/gB8APAAD/8Af4BwAAHweABwH//Afw"
  clogoBase64 += "H+B/AcB/AfwD/AGA4D4AAD/8AcB4D//8AD/4AeAHwAP/8Af4B4HwHweABwH//AfwH+B/AcB/AfwD/AGA4H8D4D/wA8B4D//8AD/8APgB4Af/8AfwB4HwHwcDBwH//AfwH+B/AcB/AfwD/AOA4H8D4H/AA8B4D//8AD//ADwA+B//8AfwB4HwPwcDBwH//AfwH+B/AcB"
  clogoBase64 += "/AfwD/AOAwP8DwH8AB8B4D//8AD//gB8APD//8AfgD8DgPwYDBwH//AfwH+B/AcB/AfwD+AOAwD8BwHwAH8B4D//8AD//4AeAH///8AAAH8DgPwYHBwH//AfwH+B/AcB/AfwAAAeA8A+BwPgAP8B4D//8AD//8APgB///8AAAP8DgfwYHBwH//AfwH+B/AcB/AfwAAA"
  clogoBase64 += "+A+A+BwPAB/8B4D//8AD///ADwA///8AAA/+DgfwAPBwH//AfwH+B/AcB/AfwAAH+A/AeBgPAD/8B4D//8AD///gB8AP//8AAA/+BAfwAPBwH//AfwH+B/AcB/AfwAAD+A/AfBgOAP/8B4D//8AD//z4AeAH//8AAAP+BA/wAPBwH4DAfwH+B/AcB/A/wAAA+A/AfAg"
  clogoBase64 += "eAP/8B4D//8AD//A8APgB//8AfAH/BA/wAfBwH4DAfwH+B/AcB+A/wD8AeA/AfAgeAP/8B4D//8AD/+AfADwA//8AfgD/AA/wAfB4D4DgfwH+B+A8B+A/wD+AeA/AfgAeAP/8B4D//8AD/4AHgB8AP/8AfwD/AA/wA/B4D4HgPgP+B+A8A+A/wD/AOA+AfgA+AP/8B4"
  clogoBase64 += "D//8AD/wAD4AeAH/8AfwD/gB/wA/B4DwHgHgP+A4A+A8A/wD/AOA4AfgA/AH/8B4D//8AD/AAA8APgB/8AfwB/gB/wB/B8AAHwAAf+AAB+AAB/wD/AOAAA/wA/AAB8B4D//8AD+AAAfAHgA/8AfwB/gB/wB/B8AAPwAAf+AAD/AAD/wD/AOAAB/wB/gAB8B4D//8AD/"
  clogoBase64 += "AAAHgeAB/8AfwD/gD/wB/B+AAf4AA/+AAH/gAH/wD/AOAAD/wB/wAB8B4D//8AD/wAAP48AH/8AfgD/wD/wD/B/gB/+AD/+AA//4Af/wD+AOAAP/4B/+AB8B4D//8AD/4AAf/4AP/8AeAD/////////////////////////wD8AP////////////////8AD/+AB//gA"
  clogoBase64 += "//8AAAD/////////////////////////wAAAf////////////////8AD//AB//AB//8AAAH/////////////////////////wAAAf////////////////8AD//wA/8AH//8AAAP/////////////////////////wAAA/////////////////8AD//4APwAPP/8AAAf"
  clogoBase64 += "/////////////////////////wAAD/////////////////8AD//+AHgA+D/+AAH//////////////////////////wAA//////////////////8AD///AAAB4B////////////////////////////////////////////////////8AD///wAAH4A/////////////"
  clogoBase64 += "///////////////////////////////////////8AD///4AAP8A////////////////////////////////////////////////////8AD///+AA//A////////////////////////////////////////////////////8AD////AB//g////////////////////"
  clogoBase64 += "////////////////////////////////8AD////wH//4////////////////////////////////////////////////////8AD////4P//8////////////////////////////////////////////////////8AD////+///////////////////////////////"
  clogoBase64 += "/////////////////////////8AD/////////////////////////////////////////////////////////////8AD/////////////////////////////////////////////////////////////8AD///////////////////////////////////////////"
  clogoBase64 += "//////////////////8AA="

Return clogoBase64

/*/{Protheus.doc }Itau
  Logo do banco do itau em base64
  @type function
  @version  12.1.33
  @author daniel.muniz
  @since 13/05/2021
  @return character, base64 do logo em bmp
/*/
Static Function LogoItau() As Character
  Local clogoBase64 as Character

  clogoBase64 := "Qk3+GwAAAAAAAD4AAAAoAAAA5gEAAG8AAAABAAEAAAAAAMAbAAATCwAAEwsAAAAAAAAAAAAAAAAAAP///wD////////////////////////////////////////////////////////////////////////////////8AAAA/////gAAAAAAAAAAAAf//////////////////////////////"
  clogoBase64 += "////////////////////////////////AAAAP////AAAAAAAAAAAAAA//////////////////////////////////////////////////////////////wAAAD///+AAAAAAAAAAAAAAD/////////////////////////////////////////////////////////////8AAAA////AAAAAA"
  clogoBase64 += "AAAAAAAAAP/////////////////////////////////////////////////////////////AAAAP///AAAAAAAAAAAAAAAB/////////////////////////////////////////////////////////////wAAAD///gAAAAAAAAAAAAAAAP////////////////////////////////////"
  clogoBase64 += "////////////////////////8AAAA///wAAAAAAAAAAAAAAAB/////////////////////////////////////////////////////////////AAAAP//8AAAAAAAAAAAAAAAAP////////////////////////////////////////////////////////////wAAAD//+AAAAAAAAAAAAAA"
  clogoBase64 += "AAB////////////////////////////////////////////////////////////8AAAA///AAAAAAAAAAAAAAAAAf////////////////////////////////////////////////////////////AAAAP//wAAAAAAAAAAAAAAAAD///////////////////////////////////////////"
  clogoBase64 += "/////////////////wAAAD//8AAAAAAAAAAAAAAAAA////////////////////////////////////////////////////////////8AAAA//+AAAAAAAAAAAAAAAAAP////////////////////////////////////////////////////////////AAAAP//gAAAAAAAAAAAAAAAAD////"
  clogoBase64 += "////////////////////////////////////////////////////////wAAAD//4AAAAAAAAAAAAAAAAAf///////////////////////////////////////////////////////////8AAAA//+AAAAAAAAAAAAAAAAAH//////////////////////////////////////////////////"
  clogoBase64 += "//////////AAAAP//gAAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////wAAAD//4AAAAH8AP4AAAH4AAAf///////////////////////////////////////////////////////////8AAAA//8Af4AH/AP/j+AH/w/gH/gAB//8AEB+"
  clogoBase64 += "A/4B/8AB/8AD////AP/gB/ABAf8AGA///gAA//A8Af/8AfA//AAAAP//AH+AH/wP/8/gH/+P4B/4AAB/+AAAfgP+Af8AAP8AAf///wD/wAPgAAH+AAAP//wAAD/gHAH//AHgH/wAAAD//wB/gB/8H///4B//z+Af+AAAH/AAAH4D/gH+AAD+AAB///8A/4ADwAAB/AAAD//8AAAfwA4A//wBw"
  clogoBase64 += "A/8AAAA//8Af4A//B///+A////gH/gAAAfgAAB+A/4B/AAA/AAAP///AP+AA4AAAfgAAA///AAAD8AOAP/4AcAP/AAAAP//AH+AP/w/4P/gf///4B/4AAAD4AAAfgP+AfgAAPgAAB///wD/AAOAAAH4AAAP//4AAAfADgD/+AHAD/wAAAD//wB/gD/gP8A/4H/h/+Af+AMAA+AfAH4D/gH4AG"
  clogoBase64 += "DwAcAP//8A/wB/gHwB+AAAD//+AAAHwA8A//gDwA/8AAAA//8Af4B/wD/AH+B/wH/gH/gH+AHgH4B+A/4B8AP/8AfgD///AP8A/4B+AfgD8A///g/wA8APAH/4A8AP/AAAAP//AH+Af4A/wB/gf4A/4B/4B/wB4D+AfgP+AfAH/+AP8Af//wD/AP+A/gH4B/AP/////APgDwB/8APgD/wAAAD"
  clogoBase64 += "//wB/gH+AP8AP4P8AP+Af+Af+AeA/gH4D/gHgD//gD/gH//8A/wH/gP4B+AfwD/////wD4B+Af/AH4B/8AAAA//8Af4B/gD/AD+D/AB/gH/gH/gHgH4B+A/4B4A//4B/4B///AP8B/4B+AfgP8A/////8A/g/gD/wB/g//AAAAP//AH+Af4Af4A/g/wAf4B/4B/4B8A+AfgP+AeAf/+Af+Af/"
  clogoBase64 += "/wD/Af/APgH4D/AP/////AP//4AAAAf///wAAAD//wB/gH+AH/gP4P8AH+Af+Af+AfABgH4D/gHgH//gH/gH//8A/wH/wAYB+A/wD/////gD///AAAAP///8AAAA//8Af4B/gA//n+D/AB/gH/gH/AH4AAB+A/4B4B//4B/8B///AP8B/+AAAfgP8A/////wA///wAAAD////AAAAP//AH+"
  clogoBase64 += "Af4AH///g/wAf4B/4B/gB/AAAfgP+AeAf/+Af/Af//wD/Af/wAAH4D/AP////wAP//+AAAA////wAAAD//wB/gH+AA///4P8AH+Af+AfgAf8AAH4D/gHgH//gH/gH//8A/wH//AAB+A/wD////wAH///gAAAf///8AAAA//8Af4B/gAD//+D/AB/gH/gAAAP/4AB+A/4B4B//4B/4B///AP"
  clogoBase64 += "8B//+AAfgP8A////wAB///4A/AH////AAAAP//AH+Af4AAH//g/wAf4B/4AAAD//+AfgP+AeAf/+Af+Af//wD/Af///gH4D/AP///wAA////AfwB////wAAAD//wB/gH+AAAAf4P8AH+Af+AAAD///gH4D/gHgD//gD/AH//8A/wH///4B+A/wD///4AAf///wD8A////8AAAA//8Af4B/g"
  clogoBase64 += "AAAD+D/AB/gH/gAAB///4B+AfwB8Af/8A/wB///AP8B///+AfgP8A///4AAP///8A+AP////AAAAP//AH+Af4AAAB/g/wAf4B/4AAB///+AfgD8AfAD//AH4A///wD/Af///gHwD/AP//+AAH////gPgD////wAAAD//wB/gH+ABgA/wP8AH+Af+AYAH/H+AH4AAAH4AIP4A8AP//8A8AAH"
  clogoBase64 += "x/gB8A/wD///AAH////4B4B////8AAAA//8Af4f//AfA/8D/AB/gH/gH4A/wAAD8AAAD/AAB+AAAH///APAAB8AAA/AP8A///gAH/////AcAf////AAAAP//AH+H//wH//+A/wAf4B/4B/AH8AAA/AAAA/wAAfwAAB///wDwAAfAAAPwD/AP//4AH/////wHAH////wAAAD//wB/h//8D//"
  clogoBase64 += "/AP8AH+Af+Af4B/AAAfwAAAP+AAH+AAA///8A8AAHwAAH8A/wD//+AH/////8AwD////8AAAA//8Af4f//A///gD/AB/gH/gH+AfwAAP8AAAH/4AB/4AA////APgAB8AAD/AP8A///gD//////gIA/////AAAAP//AH+H//wD//wA/wAf4B/4B/gD+AAH/AMAH//gAf/gA////wD/Af/gAB"
  clogoBase64 += "/+D/4P//4B//////4CAP////wAAAD//wB/gH+AAH/gAAAAAAAf+Af4A/////////////////////8A/wH////////////+Af/////+AAH////8AAAA//8Af4B/gAAAAAAAAAAAH/gP8AP/////////////////////AP8B/////////////gH//////wAB/////AAAAP//AH+Af4AAAAAAA"
  clogoBase64 += "BgAAB/4D+AD/////////////////////wD/Af//////+B////4A/5////8AAf////wAAAD//wB/gH+AAAAAAAAfgAAf+AAAB/////////////////////8A/wH///////gf///+ABgP////AAP////8AAAA//8Af4B/gAAAAAAAD8AAH/gAAAf/////////////////////AP8B///////4D//"
  clogoBase64 += "//wAAD////4AD/////AAAAP//AH+Af4AAAAAAAAfgAB/4AAAP/////////////////////wD/Af///////Af///8AAA////+AA/////wAAAD//wB/gH+AAAAAAAAD8AAf+AAAH/////////////////////8A/4H///////4D////gAAP////gAf////8AAAA//8Af4B/gAAAAAAAA/gAH/gAA"
  clogoBase64 += "D//////////////////////AP/////////+Af///+AAD////8AH/////AAAAP//AH+Af4AAAAAAAAH8AB//4AP//////////////////////wD//////////wD////4AA/////AB/////wAAAD//wAAAAAAAAAAAAAAAAAf//////////////////////////////////////8Af//////////"
  clogoBase64 += "////////8AAAA//8AAAAAAAAAAAAAAAAAH///////////////////////////////////////gH///////////////////AAAAP//AAAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAAf/////////////"
  clogoBase64 += "//////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////w"
  clogoBase64 += "AAAD//wAAAAAAAAAAAAAAAAAf///////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB///////////////////////"
  clogoBase64 += "/////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAAf///////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////AAAAP//AAA"
  clogoBase64 += "AAAAAAAAAAAAAAB////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAAf///////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////"
  clogoBase64 += "////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAAf///////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAA"
  clogoBase64 += "AAAAAH////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAAf/////////////////////////////////////////"
  clogoBase64 += "//////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAAf///"
  clogoBase64 += "////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB///////////////////////////////////////////////////"
  clogoBase64 += "/////////wAAAD//wAAAAAAAAAAAAAAAAAf///////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAB/////////////"
  clogoBase64 += "///////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAA////////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAP////////////////////////////////////////////////////////////"
  clogoBase64 += "AAAAP//AAAAAAAAAAAAAAAAAD////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAA////////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAP"
  clogoBase64 += "////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAD////////////////////////////////////////////////////////////wAAAD//wAAAAAAAAAAAAAAAAA//////////////////////////"
  clogoBase64 += "//////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAP////////////////////////////////////////////////////////////AAAAP//AAAAAAAAAAAAAAAAAD///////////////////////////////////////////////////"
  clogoBase64 += "/////////wAAAD//wAAAAAAAAAAAAAAAAA////////////////////////////////////////////////////////////8AAAA//8AAAAAAAAAAAAAAAAAP////////////////////////////////////////////////////////////AAAAP//AAAAAAAAA"
  clogoBase64 += "AAAAAAAAD////////////////////////////////////////////////////////////wAAAD//4AAAAAAAAAAAAAAAAA////////////////////////////////////////////////////////////8AAAA//+AAAAAAAAAAAAAAAAAf///////////////////////////////////////"
  clogoBase64 += "/////////////////////AAAAP//gAAAAAAAAAAAAAAAAH////////////////////////////////////////////////////////////wAAAD//4AAAAAAAAAAAAAAAAB////////////////////////////////////////////////////////////8AAAA///IAAAAAAAAAAAAAAAA///"
  clogoBase64 += "//////////////////////////////////////////////////////////AAAAP//zAAAAAAAAAAAAAAAAP////////////////////////////////////////////////////////////wAAAD//+YAAAAAAAAAAAAAAAH///////////////////////////////////////////////////"
  clogoBase64 += "/////////8AAAA///ngAAAAAAAAAAAAAAB/////////////////////////////////////////////////////////////AAAAP//8+AAAAAAAAAAAAAAA/////////////////////////////////////////////////////////////wAAAD///n4AAAAAAAP//AAAAf//////////////"
  clogoBase64 += "//////////////////////////////////////////////8AAAA///8/////////////z/P/////////////////////////////////////////////////////////////AAAAP///j//////////////j/////////////////////////////////////////////////////////////wA"
  clogoBase64 += "AAD///+P/////////////h/////////////////////////////////////////////////////////////8AAAA////4P///////////+B//////////////////////////////////////////////////////////////AAAAP////wAAAAAAAAAAAAD///////////////////////////"
  clogoBase64 += "///////////////////////////////////wAAAD////////////////////////////////////////////////////////////////////////////////8AAAA/////////////////////////////////////////////////////////////////////////////////AAAAP////////"
  clogoBase64 += "////////////////////////////////////////////////////////////////////////wAAAA="
  
return clogoBase64
