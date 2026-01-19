#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} CONTGRV
Ponto de Entrada para modificações no registro gravado
@author Fabio S. Assarice	
@since 20/08/2017
@version P11.8
@return N/A, Não Aplicado
@description - Enviar e-mail ao cadastrar o contato do fornecedor informando as regras de Compras - Solicitado por Maria Flavia e Pricila Mazaro
/*/

user function CONTGRV()
	Local	cHtml		:=	""
	Local	cEmail		:=	""
	Local	cCopia		:=	""
	Local	cAssunto	:=	"Bem vindo ao Grupo Ambipar"
	Local	cFrom		:=	GetInfoU(RetCodUsr(),14) 
	Local	nPosCodigo	:=	0
	Local	cCodContato	:=	""
	Local 	nI			:=	0

	If IsInCallStack("MATA020")
		nPosCodigo := aScan(aHeader,{|x| x[2]=="AC8_CODCON"})
		For nI := 1 to Len(aCols)
			cCodContato := aCols[nI][nPosCodigo]
			SU5->(dbSetOrder(1))
			If SU5->(dbSeek(xFilial("SU5") + cCodContato)) //.and. Empty(SU5->U5_ZDTEBV)
				cHtml := fGeraHtml()
				cEmail := SU5->U5_EMAIL
				U_AmbEmail(cFrom,cEmail,cCopia,/*cCCO*/,cHtml,cAssunto,NIL)
				RecLock("SU5",.F.)
					U5_ZDTEBV := Date()
				MsUnLock()
				MsgInfo("E-mail enviado para: " + AllTrim(SU5->U5_CONTAT),"E-mail de Boas Vindas e Regras de Compras")
			EndIf	
		Next nI			
	EndIf
return

static function fGeraHtml()
	Local	cCorpo		:=	""
	Local	cRet		:=	""
	Local	oHtml		:= 	AmbHtml():New()
	Local	cTitulo		:=	"Seja bem vindo!"
	
	cCorpo += "</br>"
	cCorpo += "</br>"
	cCorpo += "<p class='panel panel-default panel-heading'>" + cTitulo + "</p>"
	cCorpo += "</br>"
	cCorpo += "<p></p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>Por favor, leia atentamente antes de faturar! Notas encaminhadas sem as informações abaixo serão devolvidas para cancelamento, qualquer dúvida estamos a sua disposição.</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>•     É Obrigatório o envio do arquivo XML para notas de produtos e de serviços(quando for eletrônica) via e-mail (recebimento.nf@grupoambipar.com.br).</p>"
	cCorpo += "<p>•     Deve-se respeitar o estabelecido no Pedido de Compras Aprovado enviado à vocês, não se alterando principalmente condição de pagamento, valores (unitários e totais) e descrição dos ítens. Qualquer alteração por gentileza nos informar antes do faturamento;</p>"
	cCorpo += "<p>•     Forma de Pagamento: a forma de pagamento será via depósito em conta corrente;</p>"
	cCorpo += "<p>•     Somente serão aceitas notas fiscais com emissão até o dia 25 de cada mês. Em caso de notas fiscais com emissão após o dia 25, a mesma será devolvida para cancelamento!</p>"
	cCorpo += "<p>•     Obrigatório constar na nota fiscal nº do pedido de compras, data de vencimento, boleto ou dados para depósito;</p>"
	cCorpo += "<p>•     Não emitir a nota fiscal antes da entrega do produto;</p>"
	cCorpo += "<p>•     Caso a forma de pagamento seja por boleto, o boleto deve obrigatoriamente ser enviado juntamente com a Nota Fiscal;</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>Abaixo seguem informações referentes à retenção de ISS:</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>De acordo com o Decreto Nº 52.610, Pelo Artigo 10-A da Lei Nº 13.476 será obrigatório a emissão de uma NTFS para cada NFS-e.  Devido à falta de cadastro na Prefeitura de São Paulo (CPOM) automaticamente a NTFS retém o ISS.</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>Como isso ocorre em São Paulo temos que emitir uma NFTS (NOTA FISCAL ELETRÔNICA DO TOMADOR DE SERVIÇOS)  e essa NFTS é emitida para todas as NFS-e que recebemos. Sendo assim, para que não ocorra o desconto do ISS sobre sua NFS-e, solicitamos que o cadastro no CPOM (Cadastro de Empresas de Fora do Município) seja efetuado.</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>http://www.prefeitura.sp.gov.br/cidade/secretarias/financas/servicos/cpom/</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>Para atendimento dos requisitos do Sistema de Gestão Integrado, informamos que será necessário o envio de documentos obrigatórios para sua homologação como Fornecedor do Grupo Ambipar.</p>"
	cCorpo += "<p></p>"
	cCorpo += "<p>Atenciosamente, </p>"
	cCorpo += "</br>"
	cCorpo += "</br>"
	cCorpo += "</br>"	
	cCorpo += "<strong>Grupo Ambipar</strong>"
	
	oHtml:SetHeader()
	oHtml:SetFooter()
	//oHtml:SetCss()
	oHtml:cBody := cCorpo
	
	cRet := oHtml:GetHTML()
return(cRet)