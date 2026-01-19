#Include "Protheus.ch"
#Include "TopConn.ch"
// #Include "MsObjects.ch"
#Include "RwMake.ch"
#INCLUDE "AP5MAIL.CH"

#Define COLUNA_1		540
#Define COLUNA_2		880
#Define COLUNA_3		1130
#Define COLUNA_4		1380
#Define COLUNA_5		1850
#Define ALTURA_CABEC	80
#Define ALTURA_CAMPOS	80
#Define ALTURA_SACADO	190
#Define LARG_PONT		20
#Define ESP_PONT		20
#Define ALIN_ESQ		0
#Define ALIN_DIR		1
#Define ALIN_CEN		2
#Define MARGEM_ESQ		50
#Define MARGEM_DIR		&("oPrint:nHorzRes()-30")
#Define PIC_DATAS		"dd/mm/yyyy"
 #Define PASTA_PADRAO	"\boletos_protheus\"  // MESG 16/08/21 -> Alterado por solicitacao do Andre Lay /Logithink
// #Define PASTA_PADRAO	"C:\boletos_protheus\"
#DEFINE CRLF 			CHR(13)+CHR(10)

/**
 * Classe		:	BoletosProtheus
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	12/10/2010
 * Descricao	:	Classe com Funcionalidades do Template de Boletos Bancarios
 */
//Atualização 2023.07.24. Eurai Rapelli - #104113 - GESTOR DE BOLETOS
//Atualização 2025.01.20. Eurai Rapelli - #122316 - CAMPO ASSUNTO DO E-MAIL AUTOMATICO - ACRESCENTAR NUMERO DA NOTA FISCAL + NOME DO CLIENTE (No 202501201829677
//Atualização 2025.02.03. Eurai Rapelli - #122785 - ajuste gestor de boletos para novo fator de vencimento # 122775
User Function _BoletosProtheus()
Local oBolets		:= BoletosProtheus():New()

If !oBolets:chkLicenca()
    Return( Nil )
EndIf

Return( Nil )


Class BoletosProtheus

    Data cBanco			as String			// Banco da Configuracao de Boletos
    Data cAgencia		as String			// Agencia da Configuracao de Boletos
    Data cConta			as String			// Conta da Configuracao de Boletos
    Data cSubConta		as String			// SubConta da Configuracao de Boletos
    Data aTitulos 		as Array			// Array com os Titulos a serem Impressos
    Data aTabPadroes	as Array			// Tabelas Posicionadas por Padrao
    Data aAreasPos		as Array			// Areas das Tabelas Posicionadas
    Data lImprimindo	as Boolean			// Indica se o Objeto esta Imprimindo os Boletos
    Data lCfgImp		as Boolean			// Indica se deve forçar a Configuração da Impressora antes da Impressão
    Data lProcBar		as Boolean			// Indica se deve exibir a Regua de Processamento ao Imprimir os Boletos

    Method new() Constructor				// Construtor do Objeto

    Method chkLicenca()						// Verifica a Licenca de uso da Ferramenta
    Method setConfiguracao()				// Seleciona a Configuracao de Boletos
    Method setTitulos()						// Configura os Titulos a serem Impressos
    Method geraPdf()						// Geração dos Boletos em PDF
    Method enviaEmail()						// Envia boletos por e-mail
    Method getEmail()						// Coleta o e-mail para dado Titulo
    Method getDigitoBanco()					// Coleta o Digito dos Codigos dos Bancos
    Method getNumeroBanco()					// Coleta o Numero fornecido pelo Banco para dado Titulo
    Method getStrCodBarras()				// Coleta a String do Codigo de Barras
    Method getStrLinDig()					// Coleta a String da Linha Digitavel do Codigo de Barras
    Method getInstrucoes()					// Coleta as Instrucoes de Cobranca
    Method getMod10()						// Coleta o Modulo 10 de dada String
    Method getMod11()						// Coleta o Modulo 11 de dada String
    Method getMod11_2()						// Coleta o Modulo 11 de dada String  BRADESCO
    Method vldImpressao()					// Valida a Impressao de Determinado Titulo
    Method posicionaTabelas()				// Posiciona todas as tabelas necessarias
    Method gravaBoleto()					// Gravacao dos Boletos Bancarios
    Method delBoleto()						// Apaga Boletos Bancários
    Method restBoleto()						// Restaura Boletos Bancários
    Method isBoletoOk()						// Verifica se um Boleto esta Ok
    Method isInUse()						// Verifica se o Template esta em uso
    Method getFilBordero()					// Coleta a Expressao de Filtro para a rotina padrão de Montagem de Borderos
    Method gravaBordero()					// Gravacao de Borderos dos Boletos
    Method temBoleto()						// Verifica se dado Titulo possui Boleto
    Method chkFaixaNN()						// Verifica a faixa de numeração do Nosso Número
    Method strAno()							// Retorna o ano atual em string
    Method getTxtRecibo()					// Coleta o texto do Recibo do Sacado
    Method getPastaPadrao()					// Coleta o Diretorio Padrão do Control de Boletos
    Method getDirPdf()						// Exibe Dialogo para escolha do Diretório para Geração dos Boletos
    Method getIdPdf()						// Coleta o ID dos PDFs a serem gerados
    Method getHashConfEmail()				// Coleta o Hash para o Link de Confirmação de Recebimento de E-mails
    Method confRecebimento()				// Confirmação do Recebimento de Boletos por E-mail

EndClass


/**
 * Metodo		:	chkLicenca
 * Autor		:	Victor Hugo
 * Data			:	24/10/2010
 * Descricao	:	Verifica a Licenca de uso da Ferramenta
 */
method chkLicenca() class BoletosProtheus
local lOk := GetMV('AM_LBOLATI',.F.,.F.)
local cCnpj	:= AllTrim(SM0->M0_CGC)

Begin Sequence
If !lOk
    MsgBox("Empresa com o CNPJ [" + cCnpj + "] não autorizada para uso dessa ferramenta. Entre em contato com o administrador do sistema. Ative o parâmetro [AM_LBOLATI]", "Atenção", "ALERT")
EndIf
End Sequence
Return( lOk )

/*
local lOk	     := .T.
local aCnpjs     := {}
local cCodEmp    := AllTrim(SM0->M0_CODIGO)
local cCnpj	     := AllTrim(SM0->M0_CGC)

aAdd(aCnpjs, { "46125175000126", '31/12/2049' } ) // AAPP - PONTE PRETA

aAdd(aCnpjs, { "00679427000168", '31/12/2049' } ) // AMBIPAR - AMBITEC PUBLICOS
aAdd(aCnpjs, { "01515810000143", '31/12/2049' } ) // AMBIPAR - MULTIAMBIENTAL
aAdd(aCnpjs, { "01179445000143", '31/12/2049' } ) // AMBIPAR - GETEL MOOCA
aAdd(aCnpjs, { "07504816000100", '31/12/2049' } ) // AMBIPAR - BRASIL ARACRUZ
aAdd(aCnpjs, { "11543312000168", '31/12/2049' } ) // AMBIPAR - AVANGARD
aAdd(aCnpjs, { "10711268000195", '31/12/2049' } ) // AMBIPAR - DESCARTE CERTO
aAdd(aCnpjs, { "01814778000105", '31/12/2049' } ) // AMBIPAR - BIOLAND
aAdd(aCnpjs, { "00679427000249", '31/12/2049' } ) // AMBIPAR - AMBITEC ARACRUZ
aAdd(aCnpjs, { "00679427000915", '31/12/2049' } ) // AMBIPAR - AMBITEC IP LUIS ANTONIO
aAdd(aCnpjs, { "00679427001059", '31/12/2049' } ) // AMBIPAR - AMBITEC IP MOGI
aAdd(aCnpjs, { "00679427000320", '31/12/2049' } ) // AMBIPAR - AMBITEC NOVA ODESSA
aAdd(aCnpjs, { "00679427000834", '31/12/2049' } ) // AMBIPAR - AMBITEC SERVICOS
aAdd(aCnpjs, { "00679427000591", '31/12/2049' } ) // AMBIPAR - AMBITEC INDUSTRIA
aAdd(aCnpjs, { "00679427000400", '31/12/2049' } ) // AMBIPAR - AMBITEC CSC
aAdd(aCnpjs, { "00679427001210", '31/12/2049' } ) // AMBIPAR - AMBITEC GG ATIBAIA
aAdd(aCnpjs, { "00679427001563", '31/12/2049' } ) // AMBIPAR - AMBITEC GG SOROCABA
aAdd(aCnpjs, { "00679427001644", '31/12/2049' } ) // AMBIPAR - AMBITEC GG SAO PAULO
aAdd(aCnpjs, { "01179445000810", '31/12/2049' } ) // AMBIPAR - GETEL NOVA ODESSA
aAdd(aCnpjs, { "11543312000320", '31/12/2049' } ) // AMBIPAR - AVANGARD TREMEMBE
aAdd(aCnpjs, { "01179445001034", '31/12/2049' } ) // AMBIPAR - GETEL RIO DE JANEIRO
aAdd(aCnpjs, { "01179445000658", '31/12/2049' } ) // AMBIPAR - GETEL DIAS D AVILA
aAdd(aCnpjs, { "07504816000363", '31/12/2049' } ) // AMBIPAR - BRASIL GUARA
aAdd(aCnpjs, { "10500699000102", '31/12/2049' } ) // AMBIPAR - DESCARTE CERTO SUL
aAdd(aCnpjs, { "18283566000133", '31/12/2049' } ) // AMBIPAR - DESCARTE CERTO ARMAZENS
aAdd(aCnpjs, { "01179445000143", '31/12/2049' } ) // AMBIPAR - GETEL APOIO ARGENTINA
aAdd(aCnpjs, { "09527023000123", '31/12/2049' } ) // AMBIPAR - PLANETA CSC
aAdd(aCnpjs, { "01179445000224", '31/12/2049' } ) // AMBIPAR - GETEL JACAREI
aAdd(aCnpjs, { "00679427001482", '31/12/2049' } ) // AMBIPAR - AMBITEC ANHEMBI
aAdd(aCnpjs, { "11543312000400", '31/12/2049' } ) // AMBIPAR - AVANGARD SOROCABA
aAdd(aCnpjs, { "00679427001725", '31/12/2049' } ) // AMBIPAR - AMBITEC RIO DE JANEIRO
aAdd(aCnpjs, { "15578888000111", '31/12/2049' } ) // AMBIPAR - DESCARTE CERTO MANUFATURA REVERSA LTDA
aAdd(aCnpjs, { "05316350000185", '31/12/2049' } ) // AMBIPAR - WGRA GERENCIAMENTO DE RISCOS AMBIENTAIS
aAdd(aCnpjs, { "00726861000151", '31/12/2049' } ) // AMBIPAR - SUPPLY SERVICOS GERAIS
aAdd(aCnpjs, { "86450624000126", '31/12/2049' } ) // AMBIPAR - AMBITO NEGOCIOS SUSTENTAVEIS
aAdd(aCnpjs, { "13244668000126", '31/12/2049' } ) // AMBIPAR - REVALORE GESTAO
aAdd(aCnpjs, { "13244668000207", '31/12/2049' } ) // AMBIPAR - REVALORE ENGENHARIA
aAdd(aCnpjs, { "03175428000163", '31/12/2049' } ) // AMBIPAR - GREEN TECH
aAdd(aCnpjs, { "12648266000124", '31/12/2049' } ) // AMBIPAR - PARTICIPACOES
aAdd(aCnpjs, { "00679427002705", '31/12/2049' } ) // AMBIPAR - ENVIRONMENTAL
aAdd(aCnpjs, { "00679427002535", '31/12/2049' } ) // AMBIPAR - AMBITEC BETIM
aAdd(aCnpjs, { "00679427002101", '31/12/2049' } ) // AMBIPAR - AMITEC MONTENEGRO

aAdd(aCnpjs, { "11692078000130", '31/12/2049' } ) // EXXEMPLO TECNOLOGIA DA INFORMACAO LTDA - EPP
aAdd(aCnpjs, { "04158399000194", '31/12/2049' } ) // EXXEMPLO SERVICOS DE INFORMATICA LTDA - EPP
aAdd(aCnpjs, { "03810113000140", '31/12/2049' } ) // EXXEMPLO TI LTDA - EPP

aAdd(aCnpjs, { "13330595000195", '31/12/2049' } ) // B2F CONSULTORIA
aAdd(aCnpjs, { "17989050000146", '31/12/2049' } ) // B2F TECNOLOGIA
aAdd(aCnpjs, { "67139899000107", '31/12/2049' } ) // B2F ACCOUNT
aAdd(aCnpjs, { "07806439000155", '31/12/2049' } ) // B2F INOVA SOLUTION
aAdd(aCnpjs, { "07806439000236", '31/12/2049' } ) // B2F INOVA FILIAL
aAdd(aCnpjs, { "13654345000100", '31/12/2049' } ) // B2F INOVA INFRA
aAdd(aCnpjs, { "15809686000133", '31/12/2049' } ) // B2F KRESTON CONTABILIDDE
aAdd(aCnpjs, { "21958380000141", '31/12/2049' } ) // B2F SOROCABA
aAdd(aCnpjs, { "16963444000162", '31/12/2049' } ) // B2F UNKNOWN...

//B2F - Demais CNPJs
aAdd(aCnpjs, { "23304865000147", '31/12/2049' } )
aAdd(aCnpjs, { "20297427000100", '31/12/2049' } )
aAdd(aCnpjs, { "16384888000143", '31/12/2049' } )
aAdd(aCnpjs, { "18763013000188", '31/12/2049' } )
aAdd(aCnpjs, { "16963444000162", '31/12/2049' } )
aAdd(aCnpjs, { "04158399000194", '31/12/2049' } )
aAdd(aCnpjs, { "11692078000130", '31/12/2049' } )
aAdd(aCnpjs, { "03810113000140", '31/12/2049' } )

aAdd(aCnpjs, { "03855423000181", '31/12/2049' } ) // TAGMA BRASIL INDUSTRIA E COMERCIO DE PRODUTOS QUIMICOS LTDA

aAdd(aCnpjs, { "51476109000130", '31/12/2049' } ) // MASTRA MATRIZ
aAdd(aCnpjs, { "51476109000998", '31/12/2049' } ) // MASTRA BLANKS
aAdd(aCnpjs, { "08303668000110", '31/12/2049' } ) // MASTRA MASTER - RIBEIRAO PRETO
aAdd(aCnpjs, { "08303668000209", '31/12/2049' } ) // MASTRA MASTER - SAO PAULO

aAdd(aCnpjs, { "67664797000100", '31/12/2049' } ) // WQS DO BRASIL LTDA

aAdd(aCnpjs, { "00158635000111", '31/12/2049' } ) // FRUTAP

aAdd(aCnpjs, { "96366174000141", '31/12/2049' } ) // GERMANIA - MATRIZ

aAdd(aCnpjs, { "11450358000132", '31/12/2049' } ) // AVANTO - AVIATION MANAGEMENT SERVICES SERVICOS AERONAUTICOS LTDA
aAdd(aCnpjs, { "11450358000213", '31/12/2049' } ) // AVANTO - AVIATION MANAGEMENT SERVICES SERVICOS AERONAUTICOS LTDA
aAdd(aCnpjs, { "11779878000193", '31/12/2049' } ) // VOAR COOPERATIVA DE USUARIOS DE AEORNAVES EM REGIME DE PROPR
aAdd(aCnpjs, { "04438286000142", '31/12/2049' } ) // COOPERATIVA DE TRABALHO COOPERPILOTS
aAdd(aCnpjs, { "3110043000118", '31/12/2049' } )  // HELISERVICOS ADMINISTRACAO AERONAUTICA LTDA. 
aAdd(aCnpjs, { "03778409000121", '31/12/2049' } ) // COOPERFLY COOP USUARIOS AERONAVE REGIME PROPRIEDADE COMPARTI
aAdd(aCnpjs, { "11399696000197", '31/12/2049' } ) // TOLOWA SERVICOS DE FOMENTO MERCANTIL LTDA 

aAdd(aCnpjs, { "58954868000100", '31/12/2049' } ) // PLUSOFT - SAO PAULO
aAdd(aCnpjs, { "05061316000107", '31/12/2049' } ) // PLURIS - SAO PAULO
aAdd(aCnpjs, { "13092510000188", '31/12/2049' } ) // ICUSTUMER - SAO PAULO
aAdd(aCnpjs, { "19609571000156", '31/12/2049' } ) // VIRTUAL - SAO PAULO
aAdd(aCnpjs, { "04907526000100", '31/12/2049' } ) // TRD - SAO PAULO
aAdd(aCnpjs, { "19895230000194", '31/12/2049' } ) // INPAAS - SAO PAULO
aAdd(aCnpjs, { "27655779000130", '31/12/2049' } ) // APPX - SAO PAULO
aAdd(aCnpjs, { "58954868000453", '31/12/2049' } ) // PLUSOFT - SOROCABA
aAdd(aCnpjs, { "19609571000237", '31/12/2049' } ) // VIRTUAL - RIO DE JANEIRO
aAdd(aCnpjs, { "05061316000379", '31/12/2049' } ) // PLURIS - CENESP
aAdd(aCnpjs, { "58954868000372", '31/12/2049' } ) // PLUSOFT - RIO DE JANEIRO

aAdd(aCnpjs, { "22517538000100", '31/12/2049' } ) // FRUTAS NATIVAS DO BRASIL - BELEM
aAdd(aCnpjs, { "22517538000291", '31/12/2049' } ) // FRUTAS NATIVAS DO BRASIL - BARUERI

aAdd(aCnpjs, { "04937243000101", '31/12/2049' } ) // OLYMPUS - MATRIZ
aAdd(aCnpjs, { "04937243000705", '31/12/2049' } ) // OLYMPUS - FILIAL ITAPEVI

aAdd(aCnpjs, { "05917486000140", '31/12/2049' } ) // WDC - Matriz
aAdd(aCnpjs, { "05917486000302", '31/12/2049' } ) // WDC - Filial SP
aAdd(aCnpjs, { "05917486000574", '31/12/2049' } ) // WDC - GALAPO MAUA
aAdd(aCnpjs, { "05917486000655", '31/12/2049' } ) // WDC - Santa Efigenia

aAdd(aCnpjs, { "64602097000195", '31/12/2020' } ) //ADITEK DO BRASIL LTDA

aAdd(aCnpjs, { "49034010000137", '31/12/2049' } ) //PauPedra MATRIZ
aAdd(aCnpjs, { "49034010000218", '31/12/2049' } ) //PauPedra FILIAL

aAdd(aCnpjs, { "72770878000117", '31/12/2020' } ) //Brasilux
aAdd(aCnpjs, { "59599555000144", '31/12/2020' } ) //Brasilux

aAdd(aCnpjs, { "07057944000306", '31/12/2021' } ) // BRA DEFENSIVOS AGRICOLAS LTDA



Begin Sequence
if cCodEmp $ "99,ZZ"
    Break
Endif

nPos := aScan(aCnpjs, { |XAXA| XAXA[01] == cCnpj } )
If nPos == 0
    MsgBox("Empresa com o CNPJ [" + cCnpj + "] não autorizada para uso dessa ferramenta. Entre em contato com o administrador do sistema.", "Atenção", "ALERT")
    lOk := .F.; Break
Else
    If( Date() >= Ctod(aCnpjs[nPos,2]) )//Para teste. Valida data de expiração.
        MsgInfo( 'Rotina expirou a data de teste!!!', "B2FINANCE/Boleto" )
        lOk := .F.; Break
    Endif
EndIf
End Sequence

return lOk


/**
 * Metodo		:	New
 * Autor		:	Victor Hugo
 * Data			:	24/10/2010
 * Descricao	:	Construtor
 */
Method new() Class BoletosProtheus

    local lInJob := (Type("oMainWnd") != "O")

    // Tabelas Posicionadas por Padrao
    ::aTabPadroes := {"SA6","SE1","SEE","SA1","ZB1","ZB2","ZB3","ZB4"}

    // Areas das Tabelas Posicionadas
    ::aAreasPos := {}

    // Indica se o Objeto esta Imprimindo os Boletos
    ::lImprimindo := .F.

    // Indica se deve forçar a Configuração da Impressora antes da Impressão
    ::lCfgImp := .F.

    // Indica se deve exibir a Regua de Processamento ao Imprimir os Boletos
    ::lProcBar := !lInJob

Return


/**
 * Metodo		:	setConfiguracao
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Seleciona a Configuracao de Boletos
 */
Method setConfiguracao(cBanco, cAgencia, cConta, cSubConta) Class BoletosProtheus

    Local lOk 		:= .F.
    Local aAreaZB1  := ZB1->(getArea())

    ZB1->(dbSetOrder(1))
    If ZB1->(dbSeek(xFilial("ZB1")+cBanco+cAgencia+cConta+cSubConta))
        lOk 		:= .T.
        ::cBanco 	:= cBanco
        ::cAgencia	:= cAgencia
        ::cConta	:= cConta
        ::cSubConta	:= cSubConta
    EndIf

    RestArea(aAreaZB1)

Return lOk


/**
 * Metodo		:	setTitulos
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Configura os Titulos a serem Impressos
 *
 * Parametros	:	aTitulos - Array contendo os Titulos a serem Impressos
 *						aTitulos[x,1] - Prefixo
 *						aTitulos[x,2] - Numero
 *						aTitulos[x,3] - Parcela
 *						aTitulos[x,4] - Tipo
 */
Method setTitulos(aTitulos) Class BoletosProtheus

    ::aTitulos := aClone(aTitulos)

Return


/**
 * Metodo		:	geraPDF
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Geração dos Boletos em PDF
 */
Method geraPDF(cDir) Class BoletosProtheus

    local aPdfs		:= {}
    local bGeraPdf 	:= {||}

    if Empty(cDir) .or. !ExistDir(cDir)
        Alert("Diretório "+cDir+" inválido para o método geraPdf() da classe BoletosProtheus")
        return
    endIf

    ::lImprimindo := .T.

    ::chkFaixaNN()

    bGeraPdf := {|| aPdfs := u_GeraBolPdf(@self, cDir) }

    if ::lProcBar
        Processa(bGeraPdf, "Gerando Boletos")
    else
        Eval(bGeraPdf)
    endIf

    ::lImprimindo := .F.

    RstMvBuff()

return aPdfs


/**
 * Metodo		:	enviaEmail
 * Autor		:	Victor Hugo
 * Data			:	28/08/2013
 * Descricao	:	Envio dos boletos por e-mail
 */
Method enviaEmail(lMsg) Class BoletosProtheus

    local lOk			:= .F.
    local nI			:= 0
    local nEnviados		:= 0
    local cEmail		:= ""
    local aEmails		:= agrupaEmails(self)
    default lMsg		:= .T.

    ::lImprimindo := .T.

    ::chkFaixaNN()

    for nI := 1 to Len(aEmails)
        //AEMAILS[nI][1] := "anderson.fernandes@logithink.it ; michel.novelo@logithink.it ; juliano.bariceli@ambipar.com"
        cEmail := aEmails[nI,1]
        ::setTitulos(aClone(aEmails[nI,2]))
        if enviaEmail(self, cEmail)
            nEnviados++
        endIf
    next nI

    ::lImprimindo := .F.

    RstMvBuff()

    if (nEnviados > 0)
        lOk := .T.
        if lMsg
            //MsgBox(AllTrim(Str(nEnviados))+" e-mail(s) enviado(s) com sucesso!", "Concluído", "INFO")
        endIf
    else
        if lMsg
            MsgBox("Nenhum e-mail enviado. Verifique as Configuração de E-mail/Proxy via Configurador.", "Falha no envio de e-mails", "ALERT")
        endIf
    endIf

Return lOk


/**
 * Agrupa os boletos por e-mail
 */
static Function agrupaEmails(oBol)

    local nI	 	:= 0
    local cPrefixo	:= ""
    local cNumero	:= ""
    local cParcela	:= ""
    local cTipo		:= ""
    local cEmail	:= ""
    local aMails 	:= {}
    local aTits  	:= oBol:aTitulos

    for nI := 1 to Len(aTits)
        cPrefixo:= aTits[nI,1]
        cNumero	:= aTits[nI,2]
        cParcela:= aTits[nI,3]
        cTipo	:= aTits[nI,4]
        cEmail 	:= oBol:getEmail(cPrefixo, cNumero, cParcela, cTipo)
        nScan  	:= aScan(aMails, {|x| x[1] == cEmail })
        if (nScan == 0)
            aAdd(aMails, {cEmail,{aTits[nI]}})
        else
            aAdd(aMails[nScan,2], aTits[nI])
        endIf
    next nI

return aMails


/**
 * Envia os boletos para um e-mail
 */
static Function enviaEmail(oObj, cEmail)
    local nI			:= 0
    local lOk			:= .F.
    local aAnexos		:= {}
    local aPdfs			:= {}
    local cDirBol		:= PASTA_PADRAO
    local cDirMail		:= cDirBol+"email\"
//	local cDirMail		:= cDirBol
//	local cDirLay		:= "\boletos_protheus\email\"
//	local cLayout		:="\boletos_protheus\email\email_boletos.html"
    local cLayout		:= cDirMail+"email_boletos2.html"
    local cNomeEmp		:= AllTrim(Capital(SM0->M0_NOMECOM))
    local cAssunto		:= cNomeEmp+" - Boletos Bancários"
    local oMail, bGeraPdf
    Local lImpNFSE  	:= GetMV("GB_IMPNFSE",,.F.)  								// EOB - Logithink - 23/09/2020 - tratamento para impressão/envio de NFS-e
    Local cFilNFSE  	:= GetMV("GB_FILNFSE",,"")									// EOB - Logithink - 23/09/2020 - tratamento para impressão/envio de NFS-e
    Local cFilGPS   	:= GetMV("GB_FILGPS",,"")									// EOB - Logithink - 30/09/2020 - tratamento para impressão de GPS
    Local cFilDrfIR 	:= GetMV("GB_FDRFIR",,"")									// EOB - Logithink - 05/10/2020 - tratamento para impressão da Darf - IR
    Local cFilDrfPCC 	:= GetMV("GB_FDRFPCC",,"")	  								// EOB - Logithink - 05/10/2020 - tratamento para impressão da Darf - PCC
    Local cMailOc   	:= alltrim(GetMV("GB_MAILOC",,""))						  	// EOB - Logithink - 30/11/2020 - tratamento para impressão da Darf - PCC



    Local cAddText  := ''
    Local cAddText2 := ''
    Local cPrefixo  := ''
    Local cNumero  := ''
    Local cParcela  := ''
    Local cTipo  := ''



    private cBolPdf		:= ""
    private lAbrirPdf	:= .F.
    private oBol		:= oObj

    if Empty(cEmail)
        return .F.
    endIf

    If Empty(cMailOc)
        cMailOc	:= alltrim(MV_PAR24)
    Else
        cMailOc	:= alltrim(cMailOc)+";"+alltrim(MV_PAR24)
    Endif

    if !ExistDir(cDirBol)
        MakeDir(cDirBol)
    endIf

    if !ExistDir(cDirMail)
        MakeDir(cDirMail)
    endIf

    bGeraPdf := {|| aPdfs := u_GeraBolPdf(@oObj, cDirMail)}

    if oBol:lProcBar
        Processa(bGeraPdf, "Aguarde")
    else
        Eval(bGeraPdf)
    endIf

    // EOB - 23/09/2020 - Tratamento para envio de NFS-e
    If (lImpNFSE .AND. ALLTRIM(cFilAnt) $ cFilNFSE) .OR.;
        ALLTRIM(cFilAnt) $ cFilGPS .OR. ALLTRIM(cFilAnt) $ cFilDrfIR .OR.;
        ALLTRIM(cFilAnt) $ cFilDrfPCC
        lNFSE := .F.
        lGuia := .F.
        AEVAL(aPdfs, {|x| IIF(AT('NFSE_',x)>0, lNFSE := .T.,)} )
        AEVAL(aPdfs, {|x| IIF(AT('GPS_',x)>0 .OR. AT('DARF_',x)>0, lGuia := .T.,)} )

        If lNFSE .OR. lGuia
            cLayout	 := cDirMail+"email_bol_nfse2.html"
//			cLayout	 := cDirLay+"email_bol_nfse.html"
            cAssunto := cNomeEmp+" - Arquivo(s) ref. a(s) nota(s) de serviço gerada(s)"

            

        EndIf

        For nI := 1 to Len(oObj:aTitulos)

            cPrefixo	:= oObj:aTitulos[nI,1]
            cNumero 	:= oObj:aTitulos[nI,2]
            cParcela 	:= oObj:aTitulos[nI,3]
            cTipo	 	:= oObj:aTitulos[nI,4]

            If ALLTRIM(cTipo) == "NF"
                SF2->( dbsetOrder(01) )
                If SF2->(dbSeek(xFilial("SF2") + cNumero + cPrefixo))
                    SE1->( dbsetOrder(01) )
                    SA1->( dbsetOrder(01) )
                    SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))
                    SA1->(dbSeek(xFilial("SA1")+SE1->(E1_CLIENTE + E1_LOJA)))

                    If nI == 1
                        cAssunto += ' ' + cNumero + ' ' + AllTrim(SA1->A1_NOME)
                    Endif
                    //cAddText    += cNumero + '-' + cPrefixo + AllTrim(SA1->A1_NOME) + '<br>'
                    cAddText    += cNumero + '-' + cPrefixo + '<br>'
                    cAddText2   := AllTrim(SA1->A1_NOME)
                Endif
            Endif

        Next nI
        
    EndIf
    oMail := HtmlMail():newHtmlMail(cLayout)

    for nI := 1 to Len(aPdfs)
        if File(aPdfs[nI])
            oMail:attachFile(aPdfs[nI])
            aAdd(aAnexos, aPdfs[nI])
        endIf
    next nI


    if FindFunction("u_BOLPELAYOUT")
        u_BolPeLayout(@oMail, oObj:aTitulos)
    else
        oAMGENC01	:= AMGENC01():New()
        cM0TEL		:= oAMGENC01:FormatTel(SM0->M0_TEL)
        oMail:setValue("nomeEmpresa", cNomeEmp + ' - ' + cM0TEL)
        oMail:setValue("numeroRps", cAddText)
        oMail:setValue("linkConfirmacao", getLinkConfirmacao(oObj, oObj:aTitulos))
        oMail:setValue("nomeCliente", cAddText2)
    endIf

    if Len(aAnexos) > 0
        // cEmail	:= 'eurai.rapelli@logithink.it;jessica.caballero@logithink.it'
        lOk 	:= oMail:sendMail(cEmail, AllTrim(cMailOC), cAssunto)
    else
//		MsgBox("Não foi possível gerar os arquivos em PDF. Entre em contato com o Administrador do sistema.", "Falha ao enviar arquivos por e-mail", "ALERT")
    endIf

    if lOk
        grvEnvioEmail(oObj:aTitulos)
        if FindFunction("u_BOLPEENVOK")
            u_BolPeEnvOk(oObj:aTitulos)
        endIf
    endIf

    for nI := 1 to Len(aAnexos)
        FErase(aAnexos[nI])
    next nI

return lOk

/*-------------------------------------------------------------------------------------
Nome		: PLANLOG						ESPECIE.:Relatorio
Finalidade	: Exibir um log dos documentos enviados para Clientes
Solicitante	: Ambipar/Faturamento			Data: Jul/21
Autor		: Moises Gomes - LOGITHINK
OBS: 2021.09.03. Alteração Anderson Fernandes - Logithink - Alteração de abas de erro no Excel
                                                            Envio de E-mail caso haja erros de envio no log

---------------------------------------------------------------------------------------*/

User Function PLANLOG(aTitsxls)

//local cTmpPath		:= "V:\Protheus12_projetos\Protheus_Data\boletos_protheus\email\"
local cTmpPath		:= aPastalog
Local cFile    		:= ""
Local cNmfile   	:= ""
Local oExcel
Local cFlcod		:=	xFilial("SE1")

Private lErro		:= .F.

    cFile    	:= "Log_BOLETOS_fl_"+cFlcod+"_"+DTOS(dDatabase)+"_as_"+substr(time(),1,2)+substr(time(),4,2)+".XLS"

    oExcel	:= FWMSEXCEL():New()

    cNmfile   := cFile
//	For nNx = 1 to len(aTitsxls)
    ///	dbSelectArea("CN9")
    //	dbSetOrder(1)
//		If  DbSeek(aRegs[_i,1]+aRegs[_i,2])

    oExcel 	:= geraLogxls(oExcel, aTitsxls, cNmfile, cTmpPath)

    oExcel:Activate()

    If FILE (cNmfile)

           FERASE(cNmfile)

      EndIf

    cNmfile	:=	cTmpPath + REPLACE(cNmfile,"/","_")

    oExcel:GetXMLFile(cNmfile)

    If FILE (cNmfile)
        If lErro
            cMailConta	:= GETMV("MV_RELACNT")
            cMailServer	:= GETMV("MV_RELSERV")
            cMailSenha	:= GETMV("MV_RELPSW")
            lAuth 		:= GetMv("MV_RELAUTH",,.F.)
            cTo 		:= "anderson.fernandes@logithink.it ; michel.novelo@logithink.it ; juliano.bariceli@ambipar.com"
            cAssunto    := "Erro envio de boletos"
            cCC			:= ""

            cMensagem := '<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">'
            cMensagem += '<HTML><HEAD>'
            cMensagem += '<META content="text/html; charset=iso-8859-1" http-equiv=Content-Type>'
            cMensagem += '<META content="MSHTML 5.00.2920.0" name=GENERATOR></HEAD>'
            cMensagem += '<BODY aLink=#ff0000 bgColor=#ffffff link=#0000ee text=#000000 '
            cMensagem += 'vLink=#551a8b>'

            cMensagem += "<br><b>" + "Erro no envio de boletos, verificar! </b> </br>"
            cMensagem += '</body></HTML>'

            If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
                CONNECT SMTP SERVER Alltrim(cMailServer) ACCOUNT Alltrim(cMailConta) PASSWORD Alltrim(cMailSenha) RESULT lOk
                // Autentica Conta De E-Mail Caso Necessario
                If lAuth
                    lOk := MailAuth(cMailConta,cMailSenha)
                EndIf

                   SEND MAIL FROM cMailConta to cTo BCC cCC  SUBJECT cAssunto BODY cMensagem  ATTACHMENT cNmfile RESULT lSendOk
            EndIf

        EndIf

        ShellExecute("open", cNmfile,"","",1)
    Else

        HELP(,, 'HELP',, "Falha na geração do relatório. Tente novamente.", 1, 0)

    EndIf

Return

//---------------------------------------------------------------------------
//---------------------------------------------------------------------------

STATIC Function geraLogxls(oExcel, aTitsxls, cFile, cTmpPath)
//------------ABA 01-------------------------
Local nAlign 		:= 1
Local nFormat		:= 1
Local cTitulo		:= ""
Local nXbol			:=	1
Local xTotParam		:= Len(aPARAMBOX)
Local cContPar		:= ""

Default oExcel 	:= FWMSEXCEL():New()

        cPlanilha	:= "ERRO - LOG DE ENVIO DE BOLETOS"
        cTitulo 	:= "ERRO - LOG DE ENVIO DE BOLETOS"

        oExcel:AddworkSheet(cPlanilha)
        oExcel:AddTable (cPlanilha, cTitulo)

            oExcel:AddColumn(cPlanilha, cTitulo,	"Cliente", 			nAlign, nFormat)		// 01
            oExcel:AddColumn(cPlanilha, cTitulo,	"Loja", 			nAlign, nFormat)		// 02
            oExcel:AddColumn(cPlanilha, cTitulo,	"Razão Social",		nAlign, nFormat)	 	// 03
            oExcel:AddColumn(cPlanilha, cTitulo,	"Tp Pgto Contrato", nAlign, nFormat)		// 04
            oExcel:AddColumn(cPlanilha, cTitulo,	"Documento", 		nAlign, nFormat)		// 05
            oExcel:AddColumn(cPlanilha, cTitulo,	"Série", 			nAlign, nFormat)		// 06
            oExcel:AddColumn(cPlanilha, cTitulo,	"Tipo Documento", 	nAlign, nFormat)		// 07
            oExcel:AddColumn(cPlanilha, cTitulo,	"PDF BOL Gerado",	nAlign, nFormat)		// 08
            oExcel:AddColumn(cPlanilha, cTitulo,	"PDF NF  Gerado",	nAlign, nFormat)		// 09
            oExcel:AddColumn(cPlanilha, cTitulo,	"PDF Enviado",		nAlign, nFormat)		// 10
            oExcel:AddColumn(cPlanilha, cTitulo,	"Nome Arquivo",		nAlign, nFormat)		// 11
            oExcel:AddColumn(cPlanilha, cTitulo,	"Email Enviado", 	nAlign, nFormat)		// 12
            oExcel:AddColumn(cPlanilha, cTitulo,	"Data", 			nAlign, nFormat)		// 13
            oExcel:AddColumn(cPlanilha, cTitulo,	"Hora", 			nAlign, nFormat)		// 14

                                                                                    /*/< cWorkSheet >, < cTable >, < cColumn >, < nAlign >
                                                                                    //1-Left,2-Center,3-Right, < nFormat >
                                                                                    //1-General,2-Number,3-Monetário,4-DateTime, < lTotal >*/
        For nXbol:=1 to Len(aTitsxls)

            IF aTitsxls[nXbol][01] == .T.
                IF (aTitsxls[nXbol][22] == "NAO" .and. aTitsxls[nXbol][20] == "BOL")  .or. aTitsxls[nXbol][29] == "NAO"
                    lErro := .T.
                    oExcel:AddRow(cPlanilha, cTitulo, {	aTitsxls[nXbol][07],; 			// Cliente                                     	// 01
                                                        aTitsxls[nXbol][08],; 			// Loja											// 02
                                                        aTitsxls[nXbol][09],; 			// Razão Social									// 03
                                                        aTitsxls[nXbol][20],;			// Tp Pgto Contrato				// 04
                                                        aTitsxls[nXbol][03],; 			// Documento									// 05
                                                        aTitsxls[nXbol][02],; 			// Série										// 06
                                                        aTitsxls[nXbol][21],; 			// Tipo Documento					// 07
                                                        aTitsxls[nXbol][22],;			// PDF Doc. Gerado	// 08
                                                        aTitsxls[nXbol][29],;			// PDF NF Gerado
                                                        aTitsxls[nXbol][23],;			// PDF Doc. Enviado
                                                        aTitsxls[nXbol][24],; 			// Nome Arquivo Boleto					// 10
                                                        aTitsxls[nXbol][11],; 			// Endereço de Email Enviado					// 11
                                                        aTitsxls[nXbol][26],; 			// Data							// 12
                                                        aTitsxls[nXbol][27]}) 			// Hora							// 13
                EndIf
            Endif

        Next

        cPlanilha	:= "OK - LOG DE ENVIO DE BOLETOS"
        cTitulo 	:= "OK - LOG DE ENVIO DE BOLETOS"

        oExcel:AddworkSheet(cPlanilha)
        oExcel:AddTable (cPlanilha, cTitulo)

            oExcel:AddColumn(cPlanilha, cTitulo,	"Cliente", 			nAlign, nFormat)		// 01
            oExcel:AddColumn(cPlanilha, cTitulo,	"Loja", 			nAlign, nFormat)		// 02
            oExcel:AddColumn(cPlanilha, cTitulo,	"Razão Social",		nAlign, nFormat)	 	// 03
            oExcel:AddColumn(cPlanilha, cTitulo,	"Tp Pgto Contrato", nAlign, nFormat)		// 04
            oExcel:AddColumn(cPlanilha, cTitulo,	"Documento", 		nAlign, nFormat)		// 05
            oExcel:AddColumn(cPlanilha, cTitulo,	"Série", 			nAlign, nFormat)		// 06
            oExcel:AddColumn(cPlanilha, cTitulo,	"Tipo Documento", 	nAlign, nFormat)		// 07
            oExcel:AddColumn(cPlanilha, cTitulo,	"PDF Gerado",		nAlign, nFormat)		// 08
            oExcel:AddColumn(cPlanilha, cTitulo,	"PDF NF  Gerado",	nAlign, nFormat)
            oExcel:AddColumn(cPlanilha, cTitulo,	"PDF Enviado",		nAlign, nFormat)		// 09
            oExcel:AddColumn(cPlanilha, cTitulo,	"Nome Arquivo",		nAlign, nFormat)		// 10
            oExcel:AddColumn(cPlanilha, cTitulo,	"Email Enviado", 	nAlign, nFormat)		// 11
            oExcel:AddColumn(cPlanilha, cTitulo,	"Data", 			nAlign, nFormat)		// 12
            oExcel:AddColumn(cPlanilha, cTitulo,	"Hora", 			nAlign, nFormat)		// 13

                                                                                    /*/< cWorkSheet >, < cTable >, < cColumn >, < nAlign >
                                                                                    //1-Left,2-Center,3-Right, < nFormat >
                                                                                    //1-General,2-Number,3-Monetário,4-DateTime, < lTotal >*/
        For nXbol:=1 to Len(aTitsxls)

            IF aTitsxls[nXbol][01] == .T.
                IF aTitsxls[nXbol][22] = "SIM" .AND. aTitsxls[nXbol][29] == "SIM" .OR. (aTitsxls[nXbol][22] = "NAO" .AND. aTitsxls[nXbol][20] <> "BOL")
                    oExcel:AddRow(cPlanilha, cTitulo, {	aTitsxls[nXbol][07],; 			// Cliente                                     	// 01
                                                        aTitsxls[nXbol][08],; 			// Loja											// 02
                                                        aTitsxls[nXbol][09],; 			// Razão Social									// 03
                                                        aTitsxls[nXbol][20],;			// Tp Pgto Contrato				// 04
                                                        aTitsxls[nXbol][03],; 			// Documento									// 05
                                                        aTitsxls[nXbol][02],; 			// Série										// 06
                                                        aTitsxls[nXbol][21],; 			// Tipo Documento					// 07
                                                        aTitsxls[nXbol][22],;			// PDF Doc. Gerado	// 08
                                                        aTitsxls[nXbol][29],;			// PDF NF Gerado
                                                        aTitsxls[nXbol][23],;			// PDF Doc. Enviado
                                                        aTitsxls[nXbol][24],; 			// Nome Arquivo Boleto					// 10
                                                        aTitsxls[nXbol][11],; 			// Endereço de Email Enviado					// 11
                                                        aTitsxls[nXbol][26],; 			// Data							// 12
                                                        aTitsxls[nXbol][27]}) 			// Hora							// 13
                EndIf
            Endif

        Next


        cTitulo 	:= "PARAMETROS"
        cPlanilha	:= "PARAMETROS"
        oExcel:AddworkSheet(cPlanilha)
        oExcel:AddTable (cPlanilha, cTitulo)
        oExcel:AddColumn(cPlanilha, cTitulo,	"PERGUNTAS", 			nAlign, nFormat)		// 01
        oExcel:AddColumn(cPlanilha, cTitulo,	"RESPOSTAS", 			nAlign, nFormat)		// 02

        FOR nXbol := 1 to xTotParam
            cContPar	:= "MV_PAR" + strzero(nXbol,2)
            cContPar	:= &cContPar

            oExcel:AddRow(cPlanilha, cTitulo, {STRZERO(nXbol,2)+" - " +	aPARAMBOX[nXbol][02],cContPar})

        NEXT

Return oExcel

/**
 * Coleta o Link de Confirmação de Recebimento dos Boletos
 */
static Function getLinkConfirmacao(oObj, aTits)

    local nI	:= ""
    local cIds	:= ""
    local cUrl	:= AllTrim(GetNewPar("ZZ_BOLURL", ""))

    if Empty(cUrl)
        return "#"
    endIf

    for nI := 1 to Len(aTits)
        cIds += if(Empty(cIds), "", ",")
        cIds += getIdConfEmail(aTits[nI,1], aTits[nI,2], aTits[nI,3], aTits[nI,4])
    next nI

    cUrl += "?hash="+oObj:getHashConfEmail(cIds)+"&codEmp="+AllTrim(cEmpAnt)
    cUrl += "&codFil="+AllTrim(cFilAnt)+"&ids="+cIds

return cUrl

/**
 * Atualiza os campos referentes ao Envio dos Boletos
 */
static Function grvEnvioEmail(aTits)

    local nI   			:= 0
    local cPrefixo		:= ""
    local cNumero		:= ""
    local cParcela		:= ""
    local cTipo			:= ""
    local oSql 			:= LibSqlObj():newLibSqlObj()
    local nScan			:= 0

    for nI := 1 to Len(aTits)
        cPrefixo:= aTits[nI,1]
        cNumero	:= aTits[nI,2]
        cParcela:= aTits[nI,3]
        cTipo	:= aTits[nI,4]

        oSql:update("ZB6", "ZB6_DTENV = '"+DtoS(dDataBase)+"', ZB6_HRENV = '"+Left(Time(), 5)+"', "+;
                            "ZB6_USRENV = '"+__cUserId+"', ZB6_IDCONF = '"+getIdConfEmail(cPrefixo, cNumero, cParcela, cTipo)+"'",;
                    "%ZB6.XFILIAL% AND ZB6_PREFIX = '"+cPrefixo+"' AND ZB6_NUM = '"+cNumero+"' AND ZB6_PARC = '"+cParcela+"' AND ZB6_TIPO = '"+cTipo+"'")

        nScan  	:= aScan(aLogbol, {|x| x[28] == AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
                                                AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo) })

        If 	nScan > 0

                aLogbol[nScan][23]	:= "SIM"

                nScan := 0

        Endif


    next nI

return

/**
 * Coleta o ID do Titulo para Confirmação do E-mail
 */
static Function getIdConfEmail(cPrefixo, cNumero, cParcela, cTipo)

    local cId := AllTrim(cEmpAnt)+AllTrim(cFilAnt)+AllTrim(cPrefixo)+;
                 AllTrim(cNumero)+AllTrim(cParcela)+AllTrim(cTipo)

return cId


/**
 * Metodo		:	GetEmail
 * Autor		:	Victor Hugo
 * Data			:	28/08/2013
 * Descricao	:	Coleta o e-mail para dado Titulo
 */
Method getEmail(cPrefixo, cNumero, cParcela, cTipo) Class BoletosProtheus

    local cEmail   := ""
    local aAreaSA1 := SA1->(GetArea())
    local aAreaSE1 := SE1->(GetArea())
    local lPeMail  := FindFunction("u_BOLPEMAIL")

    SE1->(dbSetOrder(1))
    SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))

    SA1->(dbSetOrder(1))
    SA1->(dbSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))

    cEmail := SA1->A1_EMAIL

    if lPeMail
        cEmail := u_BolPeMail(cEmail)
    endIf

    RestArea(aAreaSA1)
    RestArea(aAreaSE1)

Return cEmail


/**
 * Metodo		:	getDigitoBanco
 * Autor		:	Victor Hugo
 * Data			:	24/10/2010
 * Descricao	:	Coleta o Digito dos Codigos dos Bancos
 *
 * Retorno		:	cDigito - Digito do Codigo do Banco Informado
 */
Method getDigitoBanco(cBanco) Class BoletosProtheus

    Local cDigito	  := ""
    Local cArqBancos  := "\boletos_protheus\configuracoes\ConfigBancos.ini"

    // Consiste a Existencia do Arquivo
    If !(File(cArqBancos) .AND. FT_FUse(cArqBancos) != -1)
        Return ""
    EndIf

    cBanco := Upper(AllTrim(cBanco))

    // Leitura do Arquivo
    FT_FGoTop()
    While !FT_FEof()

        // Leitura da Linha
        cLinha := Upper(AllTrim(FT_FReadLn()))

        // Verifica se eh a Linha do Banco
        If (Left(cLinha, Len(cBanco)) == cBanco)

            // Coleta o Digito e Aborta o Loop
            cDigito := SubStr(cLinha, 5, 1)
            Exit

        EndIf

        FT_FSkip()
    EndDo

    // Fecha o Arquivo
    FT_FUse()

Return cDigito


/**
 * Funcao		:	fPosicionaTabelas
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Posiciona as Tabelas da Configuracao de Boletos
 */
Static Function fPosicionaTabelas(oBol)

    Local nOrdem	:= 0
    Local cAlias	:= ""
    Local cChave	:= ""
    Local cChaveZB4 := xFilial("ZB4")+oBol:cBanco+oBol:cAgencia+oBol:cConta+oBol:cSubConta
    Local aAreaZB4 	:= ZB4->(getArea())

    oBol:aAreasPos := {}

    ZB4->(dbSetOrder(1))
    ZB4->(dbSeek(cChaveZB4))

    While !ZB4->(Eof()) .AND. ZB4->(ZB4_FILIAL+ZB4_BANCO+ZB4_AGENCI+ZB4_CONTA+ZB4_SUBCON) == cChaveZB4

        cAlias := ZB4->ZB4_ALIAS
        nOrdem := fgetValOrdem(ZB4->ZB4_ORDEM)
        cChave := &(ZB4->ZB4_CHAVE)

        aAdd(oBol:aAreasPos, (cAlias)->(getArea()))

        (cAlias)->(dbSetOrder(nOrdem))
        (cAlias)->(dbSeek(cChave))

        ZB4->(dbSkip())
    EndDo

    RestArea(aAreaZB4)

Return


/**
 * Funcao		:	fgetValOrdem
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Retorna o Indice em Numero Inteiro
 */
Static Function fgetValOrdem(cOrdem)

    Local nI		:= 0
    Local cAux		:= "1"
    Local aOrdens   := {}

    For nI := 1 To 26
        aAdd(aOrdens, cAux)
        cAux := Soma1(cAux)
    Next nI

Return aScan(aOrdens, cOrdem)


/**
 * Funcao		:	fRestAreasTabPos
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Restaura as Areas das Tabelas Posicionadas
 */
Static Function fRestAreasTabPos(oBol)

    Local nI := 0

    For nI := 1 To Len(oBol:aAreasPos)
        RestArea(oBol:aAreasPos[nI])
    Next nI

Return


/**
 * Metodo		:	getInstrucoes
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Coleta as Instrucoes de Cobranca da Configuracao de Boletos
 *
 * Retorno		:	aInstrucoes - Vetor contendo as Instrucoes de Cobranca
 */
Method getInstrucoes() Class BoletosProtheus

    Local oBol		  	:= self
    Local cInstrucao	:= ""
    Local aInstrucoes 	:= {}
    Local cChaveZB2 	:= xFilial("ZB2")+oBol:cBanco+oBol:cAgencia+oBol:cConta+oBol:cSubConta
    Local aAreaZB2 		:= ZB2->(getArea())

    fPosicionaTabelas(oBol)

    ZB2->(dbSetOrder(1))
    ZB2->(dbSeek(cChaveZB2))

    While !ZB2->(Eof()) .AND. ZB2->(ZB2_FILIAL+ZB2_BANCO+ZB2_AGENCI+ZB2_CONTA+ZB2_SUBCON) == cChaveZB2

        cInstrucao := &(ZB2->ZB2_FORMUL)

        if !Empty(cInstrucao)
            aAdd(aInstrucoes, cInstrucao)
        endIf

        ZB2->(dbSkip())
    EndDo

    fRestAreasTabPos(oBol)

    RestArea(aAreaZB2)

Return aInstrucoes


/**
 * Metodo		:	getStrCodBarras
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Coleta a String do Codigo de Barras da Configuracao de Boletos
 *
 * Retorno		:	cCodBarras - Codigo de Barras
 */
Method getStrCodBarras() Class BoletosProtheus

    Local oBol			:= Self

    Local nDiasVenc		:= 0
    Local cFatorVenc	:= ""
    Local cValor		:= ""
    Local cCodBarras    := ""
    Local cCampoLivre	:= ""
    Local cChaveZB3 	:= xFilial("ZB3")+oBol:cBanco+oBol:cAgencia+oBol:cConta+oBol:cSubConta
    Local aAreaZB3 		:= ZB3->(getArea())

    // Posiciona as Tabelas Configuradas
    fPosicionaTabelas(oBol)

    // Codigo do Banco + Moeda
    cCodBanco := ZB1->ZB1_BANCO
    if ZB1->(FieldPos("ZB1_IMPBCO") > 0) .and. !Empty(ZB1->ZB1_IMPBCO)
        cCodBanco := Left(ZB1->ZB1_IMPBCO, 3)
    endIf
    cCodBanco += "9"

    // Calculo do Fator de Vencimento
    // nDiasVenc  := &(ZB1->ZB1_VENCTO) - CtoD("07/10/97")
    // cFatorVenc := AllTrim(Str(nDiasVenc))
    nDiasVenc  := &(ZB1->ZB1_VENCTO) - CtoD("07/10/97")
    If nDiasVenc > 9999
        nDiasVenc := nDiasVenc - 9000
    Endif
    cFatorVenc := AllTrim(Str(nDiasVenc))




    // String com o Valor do Titulo
    cValor := StrZero(&(ZB1->ZB1_VLDOC) * 100, 10)

    // Coleta o Campo Livre do Codigo de Barras
    ZB3->(dbSetOrder(1))
    ZB3->(dbSeek(cChaveZB3))

    While !ZB3->(Eof()) .AND. ZB3->(ZB3_FILIAL+ZB3_BANCO+ZB3_AGENCI+ZB3_CONTA+ZB3_SUBCON) == cChaveZB3

        cCampoLivre += AllTrim(&(ZB3->ZB3_FORMUL))

        ZB3->(dbSkip())
    EndDo

    // Montagem do Codigo de Barras
    cCodBarras := cCodBanco+cFatorVenc+cValor+cCampoLivre
    cDV		   := oBol:getMod11(cCodBarras)
    cCodBarras := cCodBanco+cDV+cFatorVenc+cValor+cCampoLivre

    fRestAreasTabPos(oBol)
    RestArea(aAreaZB3)

Return cCodBarras


/**
 * Metodo		:	getStrLinDig
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Coleta a Linha Digitavel do Codigo de Barras
 *
 * Parametros	:	cCodBarras - String do Codigo de Barras
 *
 * Retorno		:	cLinDig - Linha Digitavel
 */
Method getStrLinDig(cCodBarras) Class BoletosProtheus

    Local oBol		:= self

    Local nEspacos  := 2
    Local cLinDig 	:= ""
    Local cCampo1 	:= ""
    Local cCampo2 	:= ""
    Local cCampo3 	:= ""
    Local cCampo4 	:= ""
    Local cCampo5 	:= ""

    // Campos da Linha Digitavel
    cCampo1 := SubStr(cCodBarras, 1, 4)
    cCampo1 += SubStr(cCodBarras, 20, 5)
    cCampo1 += oBol:getMod10(cCampo1)

    cCampo2 := SubStr(cCodBarras, 25, 10)
    cCampo2 += oBol:getMod10(cCampo2)

    cCampo3 := SubStr(cCodBarras, 35, 10)
    cCampo3 += oBol:getMod10(cCampo3)

    cCampo4 := SubStr(cCodBarras, 5, 1)

    cCampo5 := SubStr(cCodBarras, 6, 14)

    // Montagem da Linha Digitavel
    cLinDig := SubStr(cCampo1, 1, 5)+"."+SubStr(cCampo1, 6, 5)
    cLinDig += Space(nEspacos)
    cLinDig += SubStr(cCampo2, 1, 5)+"."+SubStr(cCampo2, 6, 6)
    cLinDig += Space(nEspacos)
    cLinDig += SubStr(cCampo3, 1, 5)+"."+SubStr(cCampo3, 6, 6)
    cLinDig += Space(nEspacos)
    cLinDig += cCampo4
    cLinDig += Space(nEspacos)
    cLinDig += cCampo5

Return cLinDig


/**
 * Metodo		:	getNumeroBanco
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Coleta o Numero fornecido pelo Banco para o Titulo Posicionado
 *
 * Parametros	:	nRecSE1 - Recno do Titulo a Receber ( por padrao assume o Titulo Posicionado )
 *
 * Retorno		:	cNumBanco - Numero fornecido pelo Banco
Atualização 2021.04.13 - Eurai Rapelli - NUMBCO gerando com muito 0
Atualização 2021.09.02 - Eurai Rapelli - #72391 - Nosso Número Boletos Ambipar ==> getNumeroBanco(0,2,Right(SE1->E1_NUM,12))
 */
Method getNumeroBanco(nRecSE1,nType,cValue) Class BoletosProtheus
    Local aAreaSE1	:= SE1->(getArea())
    Local nTam 		:= TamSx3("EE_FAXATU")[1]


    Default nRecSE1	:= 0
    Default nType	:= 1
    Default cValue	:= Right(SE1->E1_NUM,12)



    If (nRecSE1 > 0)
        SE1->(dbGoTo(nRecSE1))
    EndIf

    If !Empty(SE1->E1_NUMBCO)
        cNumBanco := SE1->E1_NUMBCO
    Else
        If ::lImprimindo
            If nType == 01
                cNumBanco := StrZero(Val(SEE->EE_FAXATU),nTam)
                SE1->(RecLock("SE1", .F.))
                    SE1->E1_NUMBCO := cNumBanco
                SE1->(MsUnlock())
                SEE->(RecLock("SEE", .F.))
                    SEE->EE_FAXATU := Soma1(cNumBanco, nTam)
                SEE->(MsUnlock())
            ElseIf nType == 02
                cValue	:= StrZero(Val(cValue),nTam)
                RecLock("SE1", .F.)
                    SE1->E1_NUMBCO := cValue
                SE1->( MsUnlock() )

                cNumBanco		:= cValue
            EndIf
        EndIf
    EndIf
    cNumBanco	:= AllTrim(cNumBanco)

    If (nRecSE1 > 0)
        RestArea(aAreaSE1)
    EndIf

Return cNumBanco


/**
 * Metodo		:	getMod10
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Coleta o Modulo 10 de dada String
 *
 * Parametros	:	cString - String para Calculo do Modulo 10
 *
 * Retorno		:	cMod10 - Modulo 10 da String
 */
Method getMod10(cString) Class BoletosProtheus

    Local nI	 := 0
    Local nSoma	 := 0
    Local nMult	 := 2
    Local cMod10 := ""
    Local nY	 := 0

    cString := AllTrim(cString)

    For nI := Len(cString) To 1 Step -1
        nAlg 	:= (Val(SubStr(cString, nI, 1)) * nMult)
        cStrAlg	:= AllTrim(Str(nAlg))
        For nY := 1 To Len(cStrAlg)
            nSoma += Val(SubStr(cStrAlg, nY, 1))
        Next nY
        nMult := If(nMult == 2, 1, 2)
    Next nI

    cMod10 := AllTrim(Str(10 - Mod(nSoma, 10)))

    If cMod10 == "10"
        cMod10 := "0"
    EndIf

Return cMod10

/*/{Protheus.doc} getMod11
Coleta o Modulo 11 de dada String

@type		Function
@author		Victor Hugo
@since 		12/10/2010

Parametros	cString 	- String para Calculo do Modulo 11
            nBase   	- Base de Calculo do Modulo 11 ( por padrao assume 9 )
            nMultIni	- Multiplicador Inicial ( por padrao asume 2 )
            lIncrem 	- Indica se Incrementa ou Decrementa os Multiplicadores ( por Padrao Incrementa )
            lResto  	- Indica se apenas o resto da divisao sera considerado como DV ( por padrao assume .F. )
            aResSub 	- Vetor com os Resultados a serem Substituidos ( por padrao assume {0,1,10,11} )
            xChrSub 	- Caracter ou Array a Substituir possiveis Resultados ( por padrao assume '1' ),


Retorno		cMod11 - Modulo 11 da String

@obs		Atualização 2021.04.15. Eurai Rapelli - Correção NUMBCO
/*/
Method getMod11(cString, nBase, nMultIni, lIncrem, lResto, aResSub, xChrSub) Class BoletosProtheus

    Local nI	 		:= 0
    Local nSoma	 		:= 0
    Local nResto 		:= 0
    Local nMult	 		:= 0
    Local nMod11		:= 0
    Local nScanRes		:= 0
    Local cMod11 		:= ""

    Default nBase		:= 9
    Default nMultIni	:= 2
    Default lIncrem 	:= .T.
    Default lResto		:= .F.
    Default aResSub 	:= {0,1,10,11}
    Default xChrSub		:= "1"

    cString := AllTrim(cString)
    nMult   := nMultIni

    For nI := Len(cString) To 1 Step -1
        nSoma += (Val(SubStr(cString, nI, 1)) * nMult)
        If lIncrem
            If (nMult == nBase)
                nMult := 2
            Else
                nMult++
            EndIf
        Else
            If (nMult == 2)
                nMult := nMultIni
            Else
                nMult--
            EndIf
        EndIf
    Next nI

    nResto 	:= Mod(nSoma, 11)
    nMod11 	:= If(lResto, nResto, (11 - nResto))
    cMod11  := AllTrim(Str(nMod11))
    nScanRes:= aScan(aResSub, nMod11)

    If nScanRes > 0
        If ValType(xChrSub) == "C"
            cMod11 := xChrSub
        ElseIf ValType(xChrSub) == "A" .and. Len(xChrSub) >= nScanRes
            cMod11 := xChrSub[nScanRes]
        EndIf
    EndIf

Return cMod11



/*/{Protheus.doc} getMod11_2
Coleta o Modulo 11 de dada String. COPIA DA FUNCAO U_BRAMOD11

cMod11 - Modulo 11 da String

@type		Function
@author		Eurai Rapelli
@since 		2021.04.13

@obs		Atualização 2021.04.15. Eurai Rapelli - Correção NUMBCO
/*/
Method getMod11_2() Class BoletosProtheus
Local cRet := ''


    SA6->( dbSetOrder(01) )
    SA6->( dbSeek( xFilial('SA6') + SE1->E1_PORTADO  + SE1->E1_AGEDEP + SE1->E1_CONTA ) )
    // cRet 	:= cValtoChar( U_BRAMOD11() )


    _cNossoNum := Right(SA6->A6_CARTEIR,2) + Substr(SE1->E1_NUMBCO,2,11)

    nSoma1 := val(subs(_cNossoNum,1,1))*2
    nSoma2 := val(subs(_cNossoNum,2,1))*7
    nSoma3 := val(subs(_cNossoNum,3,1))*6
    nSoma4 := val(subs(_cNossoNum,4,1))*5
    nSoma5 := val(subs(_cNossoNum,5,1))*4
    nSoma6 := val(subs(_cNossoNum,6,1))*3
    nSoma7 := val(subs(_cNossoNum,7,1))*2
    nSoma8 := val(subs(_cNossoNum,8,1))*7
    nSoma9 := val(subs(_cNossoNum,9,1))*6
    nSomaA := val(subs(_cNossoNum,10,1))*5
    nSomaB := val(subs(_cNossoNum,11,1))*4
    nSomaC := val(subs(_cNossoNum,12,1))*3
    nSomaD := val(subs(_cNossoNum,13,1))*2

    cDigito := mod((nSoma1+nSoma2+nSoma3+nSoma4+nSoma5+nSoma6+nSoma7+nSoma8+nSoma9+nSomaA+nSomaB+nSomaC+nSomaD),11)

    nCont 	:= iif(cDigito == 1, "P", iif(cDigito == 0 , "0", strzero(11-cDigito,1)))
    cRet 	:= cValtoChar( nCont )

Return cRet

/**
 * Metodo		:	vldImpressao
 * Autor		:	Victor Hugo
 * Data			:	12/10/2010
 * Descricao	:	Valida a Impressao de determinado Titulo
 *
 * Parametros	:	cPrefixo - Prefixo
 *					cNumero  - Numero
 *					cParcela - Parcela
 *					cTipo    - Tipo
 *
 * Retorno		:	Logico - Indica se o Titulo deve ser Impresso
 */
Method vldImpressao(cPrefixo, cNumero, cParcela, cTipo) Class BoletosProtheus

    Local lImprime  := .T.
    Local cRegra    := ""
    Local aAreaZB1  := ZB1->(getArea())
    Local aAreaSE1  := SE1->(getArea())

    ZB1->(dbSetOrder(1))
    ZB1->(dbSeek(xFilial("ZB1")+::cBanco+::cAgencia+::cConta+::cSubConta))
    cRegra := ZB1->ZB1_IMPTIT

    If !Empty(cRegra)
        ::posicionaTabelas(cPrefixo, cNumero, cParcela, cTipo)
        lImprime := &(cRegra)
    EndIf

    RestArea(aAreaZB1)
    RestArea(aAreaSE1)

Return lImprime


/**
 * metodo		:	posicionaTabelas
 * autor		:	Victor Hugo
 * data			:	09/12/2011
 * descricao	:	Posiciona todas as tabelas necessarias
 */
Method posicionaTabelas(cPrefixo, cNumero, cParcela, cTipo) Class BoletosProtheus

    SA6->(dbSetOrder(1))
    SA6->(dbSeek(xFilial("SA6")+::cBanco+::cAgencia+::cConta))

    SEE->(dbSetOrder(1))
    SEE->(dbSeek(xFilial("SEE")+::cBanco+::cAgencia+::cConta+::cSubConta))

    SE1->(dbSetOrder(1))
    SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))

    SA1->(dbSetOrder(1))
    SA1->(dbSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))

    ZB1->(dbSetOrder(1))
    ZB1->(dbSeek(xFilial("ZB1")+::cBanco+::cAgencia+::cConta+::cSubConta))

return


/**
 * Gravação dos Boletos
 */
method gravaBoleto(nRecnoSE1) class BoletosProtheus

    local 	lRecLock 	:= .F.
    local 	aAreaSE1 	:= SE1->(GetArea())
    local 	aAreaZB6 	:= ZB6->(GetArea())
    default	nRecnoSE1	:= SE1->(Recno())

    SE1->(dbGoTo(nRecnoSE1))

    ZB6->(dbSetOrder(1))
    lRecLock := !ZB6->(dbSeek(xFilial("ZB6")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))

    ZB6->(RecLock("ZB6", lRecLock))
        ZB6->ZB6_FILIAL := xFilial("ZB6")
        ZB6->ZB6_PREFIX	:= SE1->E1_PREFIXO
        ZB6->ZB6_NUM	:= SE1->E1_NUM
        ZB6->ZB6_PARC	:= SE1->E1_PARCELA
        ZB6->ZB6_TIPO	:= SE1->E1_TIPO
        ZB6->ZB6_BANCO	:= SE1->E1_PORTADO
        ZB6->ZB6_AGEN	:= SE1->E1_AGEDEP
        ZB6->ZB6_CONTA	:= SE1->E1_CONTA
        ZB6->ZB6_SUBCON	:= SE1->E1_ZZSUBCO
        ZB6->ZB6_NUMBCO	:= SE1->E1_NUMBCO
        ZB6->ZB6_DVNN	:= SE1->E1_ZZDVNN
        ZB6->ZB6_NUMBOR	:= SE1->E1_NUMBOR
        ZB6->ZB6_DATA	:= dDataBase
        ZB6->ZB6_HORA	:= Left(Time(), 5)
        ZB6->ZB6_USER	:= __cUserId
        ZB6->ZB6_FILORI	:= cFilAnt
    ZB6->(MsUnlock())

    RestArea(aAreaSE1)
    RestArea(aAreaZB6)

return


/**
 * Exclusão dos Boletos
 */
method delBoleto(cPrefixo, cNumero, cParcela, cTipo, lShowMsg) class BoletosProtheus

    local lExclui		:= .F.
    local cNumBanco		:= ""
    local cNumBor		:= ""
    local cDvNN			:= ""
    local cSituacao 	:= ""
    local aAreaSE1 		:= SE1->(GetArea())
    local aAreaZB6 		:= ZB6->(GetArea())
    default lShowMsg	:= .T.

    SE1->(dbSetOrder(1))
    SE1->(dbSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))

    cNumBanco	:= SE1->E1_NUMBCO
    cNumBor		:= SE1->E1_NUMBOR
    cDvNN		:= SE1->E1_ZZDVNN
    cSituacao 	:= SE1->E1_SITUACA

    begin sequence

        if !::isBoletoOk(cPrefixo, cNumero, cParcela, cTipo)
            break
        endIf

        if Empty(cNumBanco)
            if lShowMsg
                AdvplFun():showHelp(FunDesc(), "O Título não possui Boleto Bancário", "Selecione um Título que esteja vinculado a um Boleto")
            endIf
            break
        endIf

        if !Empty(cNumBor)
            if lShowMsg
                AdvplFun():showHelp(FunDesc(), "O Título está vinculado ao Borderô "+AllTrim(cNumBor), "Selecione um Título que não esteja vinculado a um Borderô")
            endIf
            break
        endIf

        if (cSituacao <> "0")
            if lShowMsg
                AdvplFun():showHelp(FunDesc(), "O Título não está em Carteira", "Selecione um Título que esteja em Carteira")
            endIf
            break
        endIf

        if Empty(cDvNN)
            if lShowMsg
                AdvplFun():showHelp(FunDesc(), "O Boleto do Título não foi gerado por esse Template", "Selecione um Título que tenha sido gerado pelo Template de Boletos")
            endIf
            break
        endIf

        lExclui := .T.

    end sequence

    if lExclui
        if lShowMsg
            lExclui := MsgBox("Confirma Exclusão do Boleto do seguinte Título ? "+CRLF+cPrefixo+cNumero+cParcela+cTipo, "Atenção", "YESNO")
        endIf

        if lExclui
            SE1->(RecLock("SE1", .F.))
                SE1->E1_PORTADO := ""
                SE1->E1_AGEDEP  := ""
                SE1->E1_CONTA 	:= ""
                SE1->E1_NUMBCO  := ""
                SE1->E1_ZZSUBCO := ""
                SE1->E1_ZZDVNN  := ""
            SE1->(MsUnlock())

            ZB6->(dbSetOrder(1))
            if ZB6->(dbSeek(xFilial("ZB6")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
                ZB6->(RecLock("ZB6", .F.))
                    ZB6->(dbDelete())
                ZB6->(MsUnlock())
            endIf
        endIf
    endIf

    RestArea(aAreaSE1)
    RestArea(aAreaZB6)

return lExclui


/**
 * Restauracao de Boletos
 */
method restBoleto(cPrefixo, cNumero, cParcela, cTipo, lShowMsg) class BoletosProtheus

    local lRestaura		:= .F.
    local lRestOk		:= .F.
    local cMsg			:= ""
    local cChvSeek		:= cPrefixo+cNumero+cParcela+cTipo
    local aAreaSE1 		:= SE1->(GetArea())
    local aAreaZB6 		:= ZB6->(GetArea())
    default lShowMsg	:= .T.

    begin sequence

        SE1->(dbSetOrder(1))
        if !SE1->(dbSeek(xFilial("SE1")+cChvSeek))
            cMsg := "Título "+cChvSeek+" não encontrado na tabela SE1"
            break
        endIf

        ZB6->(dbSetOrder(1))
        if !ZB6->(dbSeek(xFilial("ZB6")+cChvSeek))
            cMsg := "Título "+cChvSeek+" não encontrado na tabela ZB6"
            break
        endIf

        if ((SE1->E1_PORTADO <> ZB6->ZB6_BANCO) .or. (SE1->E1_AGEDEP <> ZB6->ZB6_AGEN) .or. (SE1->E1_CONTA <> ZB6->ZB6_CONTA)) .and. !Empty(SE1->E1_PORTADO)
            cMsg := "O Título "+AllTrim(cChvSeek)+" está vinculado a outro Portador no SE1"
            break
        endIf

        lRestaura := .T.

    end sequence

    if !Empty(cMsg) .and. lShowMsg
        MsgBox(cMsg, "Atenção", "ALERT")
    endIf

    if lRestaura
        if lShowMsg .and. !MsgBox("Confirma restauração do Boleto do Título "+AllTrim(cChvSeek)+" ?", "Atenção", "YESNO")
            return
        endIf

        SE1->(RecLock("SE1", .F.))
            SE1->E1_PORTADO := ZB6->ZB6_BANCO
            SE1->E1_AGEDEP 	:= ZB6->ZB6_AGEN
            SE1->E1_CONTA 	:= ZB6->ZB6_CONTA
            SE1->E1_NUMBCO  := ZB6->ZB6_NUMBCO
            SE1->E1_ZZSUBCO := ZB6->ZB6_SUBCON
            SE1->E1_ZZDVNN  := ZB6->ZB6_DVNN
        SE1->(MsUnlock())

        lRestOk := .T.
    endIf

    RestArea(aAreaSE1)
    RestArea(aAreaZB6)

return lRestOk


/**
 * Verifica se um Boleto esta Ok
 */
method isBoletoOk(cPrefixo, cNumero, cParcela, cTipo, lShowMsg) class BoletosProtheus

    local lOk		:= .F.
    local cMsg		:= ""
    local cCpoVazio	:= ""
    local cChvSeek	:= cPrefixo+cNumero+cParcela+cTipo
    local aAreaSE1	:= SE1->(GetArea())
    local aAreaZB6	:= ZB6->(GetArea())
    default lShowMsg:= .T.

    begin sequence

        SE1->(dbSetOrder(1))
        if !SE1->(dbSeek(xFilial("SE1")+cChvSeek))
            cMsg := "Título "+cChvSeek+" não encontrado na tabela SE1"
            break
        endIf

        ZB6->(dbSetOrder(1))
        if !ZB6->(dbSeek(xFilial("ZB6")+cChvSeek))
            cMsg := "Título "+cChvSeek+" não encontrado na tabela ZB6"
            break
        endIf

        if Empty(SE1->E1_NUMBCO)
            cCpoVazio := "Nosso Número"
        elseIf Empty(SE1->E1_ZZDVNN)
            cCpoVazio := "DV do Nosso Número"
        elseIf !( !Empty(SE1->E1_PORTADO) .and. !Empty(SE1->E1_AGEDEP) .and. !Empty(SE1->E1_CONTA) .and. !Empty(SE1->E1_ZZSUBCO) )
            cCpoVazio := "Portador"
        endIf

        if !Empty(cCpoVazio)
            cMsg := "Título "+cChvSeek+" sem "+cCpoVazio
            break
        endIf

        if (SE1->E1_PORTADO <> ZB6->ZB6_BANCO) .or. (SE1->E1_AGEDEP <> ZB6->ZB6_AGEN) .or. (SE1->E1_CONTA <> ZB6->ZB6_CONTA) .or.;
           (SE1->E1_ZZSUBCO <> ZB6->ZB6_SUBCON) .or. (SE1->E1_NUMBCO <> ZB6->ZB6_NUMBCO) .or. (SE1->E1_ZZDVNN <> ZB6->ZB6_DVNN)
           cMsg := "Divergência entre as tabelas SE1 e ZB6 para o Título "+cChvSeek
           break
        endIf

        lOk := .T.

    end sequence

    if !lOk .and. lShowMsg
        MsgBox(cMsg, "Boleto inconsistente", "STOP")
    endIf

    RestArea(aAreaSE1)
    RestArea(aAreaZB6)

return lOk


/**
 * Verifica se um Boleto esta Ok
 */
method isInUse() class BoletosProtheus

    local lInUse := SE1->(FieldPos("E1_ZZDVNN") > 0 .and. FieldPos("E1_ZZSUBCO") > 0)

return lInUse


/**
 * Coleta a Expressao de Filtro para a rotina padrão de Montagem de Borderos
 */
method getFilBordero(cBanco, cAgencia, cConta) class BoletosProtheus

    local cFiltro := ""

    cFiltro += " ((Empty(SE1->E1_PORTADO) .and. Empty(SE1->E1_AGEDEP) .and. Empty(SE1->E1_CONTA)) .or. "
    cFiltro += " (AllTrim(SE1->E1_PORTADO) == '"+AllTrim(cBanco)+"' .and. AllTrim(SE1->E1_AGEDEP) == '"+AllTrim(cAgencia)+"' .and. "
    cFiltro += "  AllTrim(SE1->E1_CONTA) == '"+AllTrim(cConta)+"' )) "

return cFiltro


/**
 * Gravacao dos Borderos dos Boletos
 */
method gravaBordero(cPrefixo, cNumero, cParcela, cTipo, cBordero) class BoletosProtheus

    AdvplFun():procQuery("UPDATE "+RetSqlName("ZB6")+" SET ZB6_NUMBOR = '"+cBordero+"' "+;
                         "WHERE ZB6_FILIAL = '"+xFilial("ZB6")+"' AND ZB6_PREFIX = '"+cPrefixo+"' AND "+;
                         "		ZB6_NUM = '"+cNumero+"' AND ZB6_PARC = '"+cParcela+"' AND "+;
                         "		ZB6_TIPO = '"+cTipo+"' AND D_E_L_E_T_ = ' ' ", 2)

return


/**
 * Verifica se dado Titulo possui Boleto
 */
method temBoleto(cPrefixo, cNumero, cParcela, cTipo) class BoletosProtheus

    local lTemBoleto:= .F.
    local aAreaZB6 	:= ZB6->(GetArea())

    ZB6->(dbSetOrder(1))
    lTemBoleto := ZB6->(dbSeek(xFilial("ZB6")+cPrefixo+cNumero+cParcela+cTipo))

    RestArea(aAreaZB6)

return lTemBoleto


/**
 * Verifica a faixa de Numeração do Nosso Numero
 */
method chkFaixaNN() class BoletosProtheus

    local nNumRestantes	:= 0
    local aAreaSEE  	:= SEE->(GetArea())

    if Empty(::cBanco) .or. Empty(::cAgencia) .or. Empty(::cConta)
        return
    endIf

    SEE->(dbSetOrder(1))
    if SEE->(dbSeek(xFilial("SEE")+::cBanco+::cAgencia+::cConta+::cSubConta))
        nNumRestantes := SEE->(Val(EE_FAXFIM) - Val(EE_FAXATU))
        if (nNumRestantes <= 500)
            MsgBox("Faltam "+AllTrim(Str(nNumRestantes))+" números para término da faixa atual do Nosso Número. "+;
                   "Verifique os dados do seguinte Parâmetro Bancário: "+CRLF+CRLF+;
                   "Banco: "+::cBanco+CRLF+"Agência: "+::cAgencia+CRLF+;
                   "Conta: "+::cConta+CRLF+"SubConta: "+::cSubConta, "Atenção", "ALERT")
        endIf
    endIf

    RestArea(aAreaSEE)

return


/**
 * Retorna o ano atual em string
 */
method strAno() class BoletosProtheus

    local dData := if(Type("dDataBase") == "D", dDataBase, Date())

return AllTrim(Str(Year(dData)))


/**
 * Coleta o texto do Recibo do Sacado
 */
method getTxtRecibo(nMaxCol) class BoletosProtheus

    local oFun		:= AdvplFun():new()
    local cTxt		:= if(ZB1->(FieldPos("ZB1_TXTREC") > 0), AllTrim(ZB1->ZB1_TXTREC), "")
    default nMaxCol	:= 100

return oFun:strToArray(&cTxt, nMaxCol)


/**
 * Coleta o Diretorio Padrão do Objeto
 */
method getPastaPadrao() class BoletosProtheus
return PASTA_PADRAO


/**
 * Exibe Dialogo para escolha do Diretório para Geração dos Boletos
 */
method getDirPdf() class BoletosProtheus

    local cDir 		:= ""
    local cMsg		:= ""
    local oParam 	:= nil
    local oParamBox := LibParamBoxObj():newLibParamBoxObj("DirPdfBoleto", "Diretório para Geração dos Boletos")

    oParam := LibParamObj():newLibParamObj("diretorio", "file", "Diretório", "C", 80)
    oParam:setRequired(.T.)
    oParam:setFileParams(GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY)
    oParamBox:addParam(oParam)

    if oParamBox:show()
        cDir := oParamBox:getValue("diretorio")
    endIf

    if Empty(cDir)
        cMsg := "Nenhum diretório informado"
    elseIf !ExistDir(cDir)
        cDir := ""
        cMsg := "Diretório não encontrado"
    endIf

    if !Empty(cMsg)
        AdvplFun():showHelp("Atenção", cMsg, "Informe um diretório para gerar os boletos em PDF")
    endIf

return cDir


/**
 * Coleta o ID dos PDFs a serem gerados
 */
method getIdPdf(cPrefixo, cNumero, cParcela, cTipo) class BoletosProtheus

    local cIdTitulo := AllTrim(cNumero)+if(Empty(cParcela), "", "_"+AllTrim(cParcela))
    local cIdPdf    := "boleto_"+cIdTitulo+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf"

    // *** Execblock para Personalizar o nome do Boleto - Atualização 30.06.2020 - Vagner Azanha - Logithink
    if ExistBlock("USRIDBOL")
       cIdTitulo := U_USRIDBOL(cPrefixo,cNumero,cParcela,cTipo)
       cIdPdf    := cIdTitulo
    endif
    // ************************************************

return cIdPdf

/**
 * Coleta o Hash para o Link de Confirmação de Recebimento de E-mails
 */
method getHashConfEmail(cIds) class BoletosProtheus
    local cHash	  := ""
    local aIds	  := StrTokArr(cIds, ",")

    if (Len(aIds) > 0)
        cHash := MD5(aIds[1], 2)
    endIf

return cHash


/**
 * Confirmação do Recebimento de Boletos por E-mail
 */
method confRecebimento(cId, dDataConf, cHoraConf) class BoletosProtheus

    local oSql := LibSqlObj():newLibSqlObj()

    dDataConf := dDataBase
    cHoraConf := Left(Time(), 5)

    oSql:update("ZB6", "ZB6_DTCONF = '"+DtoS(dDataConf)+"', ZB6_HRCONF = '"+cHoraConf+"'", "%ZB6.XFILIAL% AND ZB6_IDCONF = '"+cId+"'")

return
