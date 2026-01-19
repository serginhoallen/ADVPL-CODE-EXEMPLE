#include "totvs.ch"
#include "Protheus.ch"

User function Myxml1
	Local oObjXml
	Local cTexto : = GeraXml()
    Local cXsD   := U_TXPrs()
	oObjXml := xmLeef():new(cTexto)
	if oObjXml:nRetErr <> 0  .or. !(oObjXml:lRetxmLF)
		Alert(oObjXml:cMsgErr)
		return
	endif
    if !(oObjXml:PrsSch(cXSD))

return


user function TXPrS()
  Local cXSD := ""
  Local oXML
   
  cXSD := '<?xml version="1.0"?>' + CRLF
  cXSD += '<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">' + CRLF
  cXSD += '<xs:complexType name="bookInfo">' + CRLF
  cXSD += '  <xs:sequence>' + CRLF
  cXSD += '    <xs:element name="title" type="xs:string"/>' + CRLF
  cXSD += '    <xs:element name="author" type="xs:string"/>' + CRLF
  cXSD += '    <xs:element name="price" type="xs:decimal"/>' + CRLF
  cXSD += '  </xs:sequence>' + CRLF
  cXSD += '</xs:complexType>' + CRLF
  cXSD += CRLF
  cXSD += '<xs:element name="book" type="bookInfo"/>' + CRLF
  cXSD += CRLF
  cXSD += '</xs:schema>' + CRLF
return(cXSD)



//Montando o XML que sera enviado
static function GeraXml
	Local cStringRet := ''
	cStringRet += "<soapenv:Envelope xmlns:soapenv='http://schemas.xmlsoap.org/soap/envelope/' " + CRLF
	cStringRet += "xmlns:core='http://localhost.integracao.tst.com.br'>"  + CRLF
	cStringRet += "<soapenv:Header/>" + CRLF
	cStringRet += "<soapenv:Body>" + CRLF
	cStringRet += "<core:mensagem><![CDATA[<Mensagem>" + CRLF
	cStringRet +=     "<Cabecalho>" + CRLF
	cStringRet +=         "<mensagemID>1</mensagemID>"+ CRLF
	cStringRet +=         "<versaoXML>1</versaoXML>"+ CRLF
	cStringRet +=         "<identificacaoCliente>" + SM0->M0_CGC + "</identificacaoCliente>"+ CRLF
	cStringRet +=         "<servico>CADASTRO_FORNECEDOR</servico>"+ CRLF
	cStringRet +=         "<dataHora>" + cData + " " + Alltrim(cHora) + " </dataHora>"+ CRLF
	cStringRet +=         "<empresaOrigem>1</empresaOrigem>"+ CRLF
	cStringRet +=         "<sistemaOrigem>PROTHEUS</sistemaOrigem>"+ CRLF
	cStringRet +=         "<empresaDestino>1</empresaDestino>"+ CRLF
	cStringRet +=         "<sistemaDestino>MV</sistemaDestino>"+ CRLF
	cStringRet +=         "<usuario></usuario>"+ CRLF
	cStringRet +=         "<senha></senha>"+ CRLF
	cStringRet +=     "</Cabecalho>" + CRLF
	cStringRet +=     "<CadastroFornecedor>" + CRLF
	cStringRet +=         "<identificador></identificador>" + CRLF
	cStringRet +=         "<idIntegracao></idIntegracao>" + CRLF
	cStringRet +=         "<operacao>" + cOperacao + "</operacao>" + CRLF
	cStringRet +=         "<empresaOrigem></empresaOrigem>" + CRLF
	cStringRet +=         "<codigoFornecedor></codigoFornecedor>" + CRLF
	cStringRet +=         "<codigoFornecedorDePara>" + M->A2_COD + M->A2_LOJA + "</codigoFornecedorDePara>" + CRLF
	cStringRet +=         "<descFornecedor>FORNECEDOR " + Alltrim(M->A2_NOME) + "</descFornecedor>" + CRLF
	cStringRet +=         "<nomeFantasia>" + Alltrim(M->A2_NREDUZ) + "</nomeFantasia>" + CRLF
	cStringRet +=         "<tipoClienteFornecedor>" + Alltrim(M->A2_TIPO) + "</tipoClienteFornecedor>" + CRLF
	cStringRet +=         "<tipoPessoa>F</tipoPessoa>" + CRLF
	cStringRet +=         "<codigoTipoConstEmpresa></codigoTipoConstEmpresa>" + CRLF
	cStringRet +=         "<descTipoConstEmpresa></descTipoConstEmpresa>" + CRLF
	cStringRet +=         "<cgcCpf>" + Alltrim(M->A2_CGC) + "</cgcCpf>" + CRLF
	cStringRet +=         "<inscricaoEstadual>" + Alltrim(M->A2_INSCR) + "</inscricaoEstadual>" + CRLF
	cStringRet +=         "<inscricaoMunicipal>" + Alltrim(M->A2_INSCRM) + "</inscricaoMunicipal>" + CRLF
	cStringRet +=         "<numeroInss></numeroInss>" + CRLF
	cStringRet +=         "<pisPasep></pisPasep>" + CRLF
	cStringRet +=         "<qtdDependentes></qtdDependentes>" + CRLF
	cStringRet +=         "<ativo>" + cFornAtivo + "</ativo>" + CRLF
	cStringRet +=         "<codigoBanco></codigoBanco>" + CRLF
	cStringRet +=         "<nomeBanco></nomeBanco>" + CRLF
	cStringRet +=         "<nomeAgencia></nomeAgencia>" + CRLF
	cStringRet +=         "<digitoVerificadorAgencia></digitoVerificadorAgencia>" + CRLF
	cStringRet +=         "<codigoAgencia></codigoAgencia>" + CRLF
	cStringRet +=         "<conta></conta>" + CRLF
	cStringRet +=         "<endereco>" + CRLF
	cStringRet +=             "<rua>" + Alltrim(M->A2_END) + "</rua>" + CRLF
	cStringRet +=             "<numero></numero>" + CRLF
	cStringRet +=             "<complemento>" + Alltrim(M->A2_ENDCOMP) + "</complemento>" + CRLF
	cStringRet +=             "<cep>" + M->A2_CEP + "</cep>" + CRLF
	cStringRet +=             "<bairro>" + Alltrim(M->A2_BAIRRO) + "</bairro>" + CRLF
	cStringRet +=             "<cidade>" + Alltrim(M->A2_MUN) + "</cidade>" + CRLF
	cStringRet +=             "<codigoCidade>" + M->A2_COD_MUN + "</codigoCidade>" + CRLF
	cStringRet +=             "<uf>" + M->A2_EST + "</uf>" + CRLF
	cStringRet +=         "</endereco>" + CRLF
	cStringRet +=         "<codigoTipoConstEmpresaDePara></codigoTipoConstEmpresaDePara>" + CRLF
	cStringRet +=         "<listaContato>" + CRLF
	cStringRet +=             "<Contato>" + CRLF
	cStringRet +=                 "<operacao>" + cOperacao + "</operacao>" + CRLF //VERIFICAR O TIPO DE ALTERACAO
	cStringRet +=                 "<empresaOrigem></empresaOrigem>" + CRLF
	cStringRet +=                 "<codigoContato>1</codigoContato>" + CRLF
	cStringRet +=                 "<nomeContato>" + Alltrim(M->A2_CONTATO) + "</nomeContato>" + CRLF
	cStringRet +=                 "<descContato>" + Alltrim(M->A2_DDD + M->A2_TEL) + "</descContato>    " + CRLF
	cStringRet +=             "</Contato>" + CRLF
	cStringRet +=         "</listaContato>" + CRLF
	cStringRet +=     "</CadastroFornecedor>" + CRLF
	cStringRet += "</Mensagem>]]>"+ CRLF
	cStringRet += "</core:mensagem>"+ CRLF
	cStringRet += "</soapenv:Body>"+ CRLF
	cStringRet += "</soapenv:Envelope>"+ CRLF
	retutn(cStringRet)
