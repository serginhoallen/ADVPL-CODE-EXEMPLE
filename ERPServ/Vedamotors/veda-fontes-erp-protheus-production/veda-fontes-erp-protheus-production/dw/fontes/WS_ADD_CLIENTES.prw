#Include 'Protheus.ch'
#Include 'apwebsrv.ch'
#Include 'TbiConn.ch'

WSSTRUCT tAdContatoDet

	WSDATA   CONTATODW		AS string // código do contato na DW
	WSDATA   CONTATOPRT		AS string OPTIONAL // código do contato no Protheus
	WSDATA   CONTATONOME	AS string // contato 
	WSDATA   CONTATODDD		AS string OPTIONAL
	WSDATA   CONTATOCELULAR	AS string OPTIONAL 
	WSDATA   CONTATOFONE	AS string OPTIONAL // telefone 
	WSDATA   CONTATOEMAIL	AS string OPTIONAL // email 
	WSDATA   CONTATOFUNCAO	AS string OPTIONAL // cargo 
	WSDATA   CONTATOSTATUS	AS string
	
ENDWSSTRUCT

WSSTRUCT tAdContatoCab

	WSDATA zzItensDoContato		AS Array Of tAdContatoDet   
	
ENDWSSTRUCT
//===========================================================================================================================
//

WSSERVICE WANW002 DESCRIPTION "Serviço de atualização dos Clientes"// NAMESPACE "http://local.com.br/"
	
	WSDATA   CNPJ             	AS string // cnpj 
	WSDATA   RAZAOSOCIAL        AS string //razao_social 
	WSDATA   NOMEFANTASIA       AS string // nome_fantasia 
	WSDATA   INSESTADUAL        AS string // inscricao_estadual 
	WSDATA   INSMUNICIPAL       AS string OPTIONAL // inscricao_municipal 
	WSDATA   INSRURAL           AS string OPTIONAL // inscricao_rural 
	WSDATA   DATANASC			AS date OPTIONAL // data_fundacao 
	WSDATA   HOMEPAGE           AS string OPTIONAL // site 
	WSDATA   TIPO             	AS string // tipo 
	WSDATA   DDD                AS string
	WSDATA   TELEFONE           AS string // telefone_geral_1 
	WSDATA   TELFAX             AS string OPTIONAL // telefone_geral_2 
	WSDATA   EMAIL              AS string // email_nfe 
	WSDATA   CEP             	AS string // endereco_cep 
	WSDATA   ENDERECO           AS string // endereco_rua  
	WSDATA   NUMERO             AS string // endereco_numero 
	WSDATA   BAIRRO             AS string // endereco_bairro 
	WSDATA   COMPLEMENTO        AS string OPTIONAL // endereco_complemento 
	WSDATA   OBSERVACAO         AS string OPTIONAL // observacao 
	WSDATA   VENDEDOR           AS string // vendedor_codigo 
	WSDATA   DATACADASTRO		AS date // data_cadastro 
	WSDATA   HORACADASTRO       AS string // hora_cadastro 
	WSDATA   SUFRAMA            AS string OPTIONAL // suframa 
	WSDATA   RGFISICA           AS string OPTIONAL // rg  
	WSDATA   ESTADO             AS string // estado_codigo_ibge 
	WSDATA   CODMUNICIPIO       AS string // municipio_codigo_ibge 
	WSDATA   CEPENTREGA         AS string OPTIONAL // endereco_entrega_cep 
	WSDATA   ESTENTREGA         AS string OPTIONAL // estado_entrega_codigo_ibge 
	WSDATA   MUNENTREGA         AS string OPTIONAL // municipio_entrega_codigo_ibge 
	WSDATA   BAIRROENTREGA      AS string OPTIONAL // endereco_entrega_bairro 
	WSDATA   ENDENTREGA         AS string OPTIONAL // endereco_entrega_rua 
	WSDATA   NUMENTREGA         AS string OPTIONAL // endereco_entrega_numero 
	WSDATA   COMPLENTREGA       AS string OPTIONAL // endereco_entrega_complemento 
	WSDATA   FISICAJURIDICA     AS string OPTIONAL// fisica_juridica 
	WSDATA   CNAE	            AS string OPTIONAL // cnae 
	WSDATA 	 NUMERODW			AS String // codigo  
	WSDATA 	 TADCONTATO			AS tAdContatoCab OPTIONAL
	
	WSDATA	 USUARIO			AS String
	
	// Retorno do WEBSERVICE
	WSDATA AtualCliente		AS String
	
	WSMETHOD AddCliente		DESCRIPTION "Inclusao/Atualizacao de Cliente - SA1"

ENDWSSERVICE

//============================================================================================================================
//

WSMETHOD AddCliente WSRECEIVE Cnpj, Razaosocial, Nomefantasia, Insestadual, Insmunicipal, Insrural, Datanasc,;
 Homepage, Tipo, Ddd, Telefone, Telfax, Email, Cep, Endereco, Numero, Bairro, Complemento,Observacao,  Vendedor,;
 Datacadastro,  Horacadastro, Suframa, Rgfisica,Estado,Codmunicipio,Cepentrega, Estentrega,Munentrega,;
 Bairroentrega,Endentrega, Numentrega, Complentrega, Fisicajuridica, Cnae, Numerodw, TADCONTATO, Usuario WSSEND AtualCliente WSSERVICE WANW002

Local aVetor	:= {}
Local cCnpj			:= Alltrim(UnMaskCNPJ(::CNPJ))
Local cRazaosocial	:= Upper(Alltrim(::Razaosocial))
Local cNomefantasia	:= Upper(Alltrim(::Nomefantasia))

Local cInsmunicipal	:= Upper(FVldIE(Alltrim(::Insmunicipal)))
Local cInsrural		:= Upper(FVldIE(Alltrim(::Insrural)))
Local dDatanasc		:= ::Datanasc
Local cHomepage		:= Upper(Alltrim(::Homepage))
Local cTipo			:= Upper(Alltrim(::Tipo))
Local cDdd			:= Upper(Alltrim(::Ddd))
Local cTelefone		:= Upper(Alltrim(::Telefone))
Local cTelfax		:= Upper(Alltrim(::Telfax))
Local cEmail		:= Upper(Alltrim(::Email))
Local cCep			:= Upper(Alltrim(::Cep))
Local cEndereco		:= Upper(Alltrim(::Endereco)) + ", " + Upper(Alltrim(::Numero))
Local cBairro		:= Upper(Alltrim(::Bairro))
Local cComplemento	:= Upper(Alltrim(::Complemento))
Local cObservacao	:= Upper(Alltrim(::Observacao))
Local cVendedor		:= Upper(Alltrim(::Vendedor))
Local dDatacadastro	:= ::Datacadastro
Local cHoracadastro	:= Upper(Alltrim(::Horacadastro))
Local cSuframa		:= Upper(Alltrim(::Suframa))
Local cRgfisica		:= Upper(Alltrim(::Rgfisica))
Local cEstado		:= Upper(Alltrim(::Estado))
Local cCodmunicipio	:= Upper(Alltrim(::Codmunicipio))
Local cCepentrega	:= Upper(Alltrim(::Cepentrega))
Local cEstentrega	:= Upper(Alltrim(::Estentrega))
Local cMunentrega	:= Upper(Alltrim(::Munentrega))
Local cBairroentrega	:= Upper(Alltrim(::Bairroentrega))
Local cEndentrega	:= Upper(Alltrim(::Endentrega)) + ", " + Upper(Alltrim(::Numentrega))
Local cComplentrega	:= Upper(Alltrim(::Complentrega))
Local cFisicajuridica	:= Upper(Alltrim(::Fisicajuridica))
Local cCnae			:= Upper(Alltrim(::Cnae))
Local cNumerodw		:= Upper(Alltrim(::Numerodw))
Local cInsestadual	:= Upper(FVldIE(Alltrim(::Insestadual)))
Local cUsuario		:= Upper(Alltrim(::Usuario))
Local aContatos		:= {}


Local cCodigo	:= ""
Local cLoja		:= ""
Local lNaoRev	:= .F.
Local lConta	:= .F.
Local lNaturez	:= .F.
Local nOpc		:= 0
Local nItCont	:= 0

Local cRetorno	:= ""
Local lRet		:= .T.
Local cAlias	:= GetNextAlias()
Local cRaizCNPJ	:= ""
Local nTamCdCli	:= TamSX3("A1_COD")[1]
Local aTables := {"SA1"}

Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.
Private lMsErroAuto		:= .F.
Private aAutoErro		:= {}

// iniciando-se os trabalhos

//ConOut(Repl("-",80))
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, Repl("-",80), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
//ConOut("[WS_ADD_CLIENTE] WebService Cliente")
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] WebService Cliente", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
//ConOut("[WS_ADD_CLIENTE] Numero DW: " + cNumeroDw)
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] Numero DW: " + cNumeroDw, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

begintran()

// primeiro valido o CNPJ. Se ele não existir, incluo. Caso contrário não rejito, pois pode ter alteração de contatos.
// Valido a existência do CNPJ
dbSelectArea("SA1")
dbSetOrder(3)
If !dbSeek(xFilial("SA1") + cCNPJ)
	//Valido a Existência do ID do cliente na base
	if FChkIdDW(cNumeroDw,"SA1")
		_cMsgErro	:= "[WS_ADD_CLIENTE] Cliente DW [ " + cNumeroDw + " ] ja existe na base com outro CNPJ."
		_cObs := alltrim(xDatAt() + "[ERRO]" + _cMsgErro)
		SetSoapFault("Retorno",_cObs)
		//conout(_cObs)
		FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cObs, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		::AtualCliente := "Erro ao realizar a atualizacao do Cliente " + _cObs
		lRet := .F.
	endif

	// Valido o tipo do cliente
	If !(cTipo $ "FLRSX")
		_cMsgErro	:= "[WS_ADD_CLIENTE] Tipo do cliente nao esta dentro dos parametros esperados: F=Cons.Final;L=Produtor Rural;R=Revendedor;S=Solidario;X=Exportacao"
		_cObs := alltrim(xDatAt() + "[ERRO]" + _cMsgErro)
		SetSoapFault("Retorno",_cObs)
		//conout(_cObs)
		FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cObs, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		::AtualCliente := "Erro ao realizar a atualizacao do Cliente " + _cObs
		lRet := .F.
	EndIf

	if lRet
		nOpc := 3 // Inclusao
		// Tratamento de variaveis locais
		cPessoa		:= Iif(Len(cCNPJ) < 14,"F","J")
		cFisicajuridica	:= cPessoa
		cRaizCNPJ	:= SubStr(cCNPJ,1,8)
	
		if ::DataNasc == nil
			dDataNasc := stod("        ")
		else
			dDataNasc := ::DataNasc			                             
		endif
		
		// Formatacao de codigo e loja.
		// A partir daqui nao pode mais usar AllTrim em nenhuma das 2 variaveis
		cCodigo 	:=	Soma1(FGetCodCli())
		cLoja	:= "01"
		
		// Contatos
		aContatos	:=	::tAdContato:zzItensDoContato
		If Len(aContatos) > 0
			For nItCont := 1 To 1 //Len(aContatos)
				cContato	:=	Upper(::tAdContato:zzItensDoContato[nItCont]:CONTATONOME)
			Next nItCont
		EndIf
		
		// Campos fixos pelo padrão		
		cTpPessoa	:=	IIf(Len(cCNPJ) < 14,"PF","CI")		//-> CI=Comercio/Industria; PF=Pessoa Fisica; OS=Prestacao Servicos; EP=Empresa Publica
		cTpFrete	:=	"F"									//-> F=FOB; C=CIF
		cPaisBacen	:=	IIf(cEstado <> "EX","01058","")		//-> 01058=Brasil
		cPais		:=	IIf(cEstado <> "EX","105","")		//-> 105=Brasil
		cContrib	:=	"1"									//-> 1=Sim; 2=Nao
		cOptSimpN	:=	"2"									//-> 1=Sim; 2=Nao
		cCContabil	:=	"1110010001"						//-> Conta Contábil
		cCRecVend	:=	"3101300001"						//-> Conta Contábil Receita de Vendas

		// regra 01 - se o nome reduzido estiver em branco, assumo o campo cRazão, que alimentará o A1_NOME
		if empty(alltrim(cNomefantasia))
			cNomefantasia := cRazaosocial
		else
			cNomefantasia := alltrim(cNomefantasia)		
		endif
	    
		
		aAdd(aVetor,{"A1_CGC"		,cCnpj			,Nil})
		aAdd(aVetor,{"A1_COD"		,cCodigo		,Nil})
		aAdd(aVetor,{"A1_LOJA"		,cLoja			,Nil})
		aAdd(aVetor,{"A1_NOME"		,cRazaoSocial	,Nil})
		aAdd(aVetor,{"A1_NREDUZ"	,cNomeFantasia	,Nil})
		
		aAdd(aVetor,{"A1_INSCRM"	,cInsMunicipal	,Nil})
		aAdd(aVetor,{"A1_INSCRUR"	,cInsRural		,Nil})
		aAdd(aVetor,{"A1_DTNASC"	,dDataNasc		,Nil})
		aAdd(aVetor,{"A1_HPAGE"		,cHomePage		,Nil})
		aAdd(aVetor,{"A1_TIPO"		,cTipo			,Nil})
		aAdd(aVetor,{"A1_DDD"		,cDdd			,Nil})
		aAdd(aVetor,{"A1_TEL"		,cTelefone		,Nil})
		aAdd(aVetor,{"A1_FAX"		,cTelFax		,Nil})
		aAdd(aVetor,{"A1_EMAIL"		,cEmail			,Nil})
		aAdd(aVetor,{"A1_CEP"		,cCEP			,Nil})
		aAdd(aVetor,{"A1_END"		,cEndereco		,Nil})
		aAdd(aVetor,{"A1_BAIRRO"	,cBairro		,Nil})
		aAdd(aVetor,{"A1_COMPLEM"	,cComplemento	,Nil})
		aAdd(aVetor,{"A1_OBS1"		,cObservacao	,Nil})
		aAdd(aVetor,{"A1_VEND"		,cVendedor		,Nil})
		aAdd(aVetor,{"A1_DTCAD"		,dDataCadastro	,Nil})
		aAdd(aVetor,{"A1_HRCAD"		,SUBSTR(cHoraCadastro,1,5)	,Nil})
		aAdd(aVetor,{"A1_SUFRAMA"	,cSuframa		,Nil})
		aAdd(aVetor,{"A1_PFISICA"	,cRgFisica		,Nil})
		aAdd(aVetor,{"A1_EST"		,cEstado		,Nil})
		aAdd(aVetor,{"A1_COD_MUN"	,cCodMunicipio	,Nil})
		aAdd(aVetor,{"A1_PESSOA"	,cFisicaJuridica,Nil})
		aAdd(aVetor,{"A1_CNAE"		,cCNAE			,Nil})
		aAdd(aVetor,{"A1_CODPAIS"	,cPaisBacen		,Nil})
		aAdd(aVetor,{"A1_PAIS"		,cPais			,Nil})
		aAdd(aVetor,{"A1_ESPECIA"	,"N"			,Nil})
		aAdd(aVetor,{"A1_MSBLQL"	,"1"			,Nil})
		aAdd(aVetor,{"A1_XNUMDW"	,cNumeroDw		,Nil})
		aAdd(aVetor,{"A1_TPESSOA"	,cTpPessoa		,Nil})
		aAdd(aVetor,{"A1_CONTRIB"	,cContrib	  	,Nil})
		aAdd(aVetor,{"A1_SIMPNAC"	,cOptSimpN		,Nil})
		aAdd(aVetor,{"A1_TPFRET"	,cTpFrete		,Nil})
		aAdd(aVetor,{"A1_CONTATO"	,cContato		,Nil})
		aAdd(aVetor,{"A1_INADIMP"	,"N"			,Nil})
		aAdd(aVetor,{"A1_INSCR"		,cInsEstadual	,Nil})

		// Customizações VEDA
		aAdd(aVetor,{"A1_CEPE"		,cCEP			,Nil})
		aAdd(aVetor,{"A1_ESTE"		,cEstado   		,Nil})
		aAdd(aVetor,{"A1_CODMUNE"	,cCodMunicipio	,Nil})
		aAdd(aVetor,{"A1_BAIRROE"	,cBairro		,Nil})
		aAdd(aVetor,{"A1_ENDENT"	,cEndereco 		,Nil})
		aAdd(aVetor,{"A1_COMPENT"	,cComplemento	,Nil})

		aAdd(aVetor,{"A1_CEPC"		,cCEP			,Nil})
		aAdd(aVetor,{"A1_ESTC"		,cEstado   		,Nil})
		aAdd(aVetor,{"A1_MUNC"		,posicione("CC2",01,xFilial("CC2") + cEstado + cCodMunicipio,"CC2_MUN"),Nil})
		aAdd(aVetor,{"A1_BAIRROC"	,cBairro		,Nil})
		aAdd(aVetor,{"A1_ENDCOB"	,cEndereco 		,Nil})
		aAdd(aVetor,{"A1_OBS15"		,cUsuario		,Nil})
		
		aAdd(aVetor,{"A1_CONTA"		,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_CONTA"),Nil})
        aAdd(aVetor,{"A1_CTAREC"	,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_CTAREC"),Nil})
        aAdd(aVetor,{"A1_TRANSP"	,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_TRANSP"),Nil})
        aAdd(aVetor,{"A1_COND"      ,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_COND")	,Nil})
        aAdd(aVetor,{"A1_TABELA"	,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_TABELA"),Nil})
        
		aAdd(aVetor,{"A1_DESC1"		,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_DESC1"),Nil})
        aAdd(aVetor,{"A1_DESC2"		,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_DESC2"),Nil})
        aAdd(aVetor,{"A1_DESC3"    	,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_DESC3"),Nil})
        aAdd(aVetor,{"A1_DESC4"		,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_DESC4"),Nil})
		aAdd(aVetor,{"A1_DESC5"		,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_DESC5"),Nil})
		aAdd(aVetor,{"A1_DESC6"		,posicione("SA1",01,xFilial("SA1") + "000001" + "01","A1_DESC6"),Nil})
		
		MSExecAuto({|x,y| Mata030(x,y)},aVetor,nOpc) // nOpc = 3 - inclusão, 4 - Alteracao
		
		If lMsErroAuto
			aAutoErro := GETAUTOGRLOG()
			_cObs := alltrim(xDatAt() + "[ERRO] [WS_ADD_CLIENTE] " + XCONVERRLOG(aAutoErro))
			SetSoapFault("Retorno",_cObs)
			//conout(_cObs)
			FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cObs, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			::AtualCliente := "Erro ao realizar a atualizacao do Cliente " + _cObs
			lRet := .F. 
		Else
			// verifico se realmente o cliente foi adicionado no Protheus
			SA1->(dbSetOrder(RetOrder("SA1","A1_FILIAL+A1_CGC")))
			If SA1->(dbSeek(xFilial("SA1")+PadR(cCNPJ,TamSX3("A1_CGC")[1])))
		   		::AtualCliente := SA1->A1_COD+SA1->A1_LOJA
		   		//ConOut("[WS_ADD_CLIENTE] Cliente " + SA1->A1_COD + SA1->A1_LOJA + " - " + IIf(nOpc == 4,"alterado","incluido") + " com sucesso!")
				FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] Cliente " + SA1->A1_COD + SA1->A1_LOJA + " - " + IIf(nOpc == 4,"alterado","incluido") + " com sucesso!", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
				
				// gerenciamento de contatos
				cCodigo := SA1->A1_COD
				cLoja	:= SA1->A1_LOJA
				WSADDCONTATO(cCodigo,cLoja,::tAdContato:zzItensDoContato)
			Else
				_cMsgErro 	:= "[WS_ADD_CLIENTE] CNPJ nao localizado apos inclusao do cliente" + CRLF
				_cMsgErro	+= "CNPJ: " + Transform(cCNPJ,IIf(Len(cCNPJ) < 14,"@R 999.999.999-99","@R 99.999.999/9999-99"))
				_cObs 		:= "[ERRO] " + _cMsgErro
				SetSoapFault("Retorno",_cObs)
				//ConOut(_cObs)
				FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cObs, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
				::AtualCliente := "Erro ao realizar a atualizacao do Cliente " + _cObs
				lRet := .F. 
			endif
		EndIf
	EndIf
else
	_cMsgErro 	:= "[WS_ADD_CLIENTE] CNPJ ja existente na base" + CRLF
	_cObs 		:= "[ERRO] " + _cMsgErro
	SetSoapFault("Retorno",_cObs)
	//ConOut(_cObs)
	FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cObs, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

	cCodigo := SA1->A1_COD
	cLoja	:= SA1->A1_LOJA
	WSADDCONTATO(cCodigo,cLoja,::tAdContato:zzItensDoContato)
EndIf

endtran()

//ConOut("[WS_ADD_CLIENTE] Fim: " + Time() + " Data: " + DtoC(Date()))
//ConOut(Repl("-",80))	

FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] Fim: " + Time() + " Data: " + DtoC(Date()), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, Repl("-",80), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

Return lRet

//=========================================================================================================================
// função que cria / altera os contatos

static Function WSADDCONTATO(xCodigo,xLoja,oSU5Tmp)

Local nItem		:= 0
Local xCodCont	:= ""
Local nItens 	:= 0
Local _aItCont	:= oSU5Tmp

nItens := Len(_aItCont)

for nItem := 1 to nItens
	do case
		case alltrim(upper(oSU5Tmp[nItem]:CONTATOSTATUS)) == "INCLUSAO"
			//ConOut("[WS_ADD_CLIENTE] Inclusão de contato: " + alltrim(upper(oSU5Tmp[nItem]:CONTATONOME)))
			FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] Inclusão de contato: " + alltrim(upper(oSU5Tmp[nItem]:CONTATONOME)), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			dbselectarea("SU5")
			SU5->(dbSetOrder(1))
			While (.T.)
				xCodCont := GETSXENUM("SU5","U5_CODCONT")
				
				//conout(xCodCont)	
				FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, xCodCont, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
				
				If !SU5->(dbSeek(xFilial("SU5") + xCodCont))
					SU5->(rollbackSx8())
					Exit
				Endif
				SU5->(ConfirmSX8())
			Enddo		
			// adiciono na SU5
			dbselectarea("SU5")
			dbsetorder(01)//U5_FILIAL+U5_CODCONT+U5_IDEXC
			if !dbseek(xFilial("SU5") + xCodCont)
				reclock("SU5",.T.)
					SU5->U5_FILIAL	:= xFilial("SU5")
					SU5->U5_CODCONT	:= xCodCont
					SU5->U5_CONTAT	:= alltrim(upper(oSU5Tmp[nItem]:CONTATONOME))
					SU5->U5_DDD		:= alltrim(upper(oSU5Tmp[nItem]:CONTATODDD))
					SU5->U5_CELULAR	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOCELULAR))
					SU5->U5_FONE	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOFONE))
					SU5->U5_EMAIL	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOEMAIL))
					//SU5->U5_FUNCAO	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOFUNCAO))
					SU5->U5_ATIVO	:= "1"
				SU5->(msUnlock())
			endif			                                                                                                                                   

			// adiciono na AC8 
			dbselectarea("AC8")
			dbsetorder(01)//AC8_FILIAL+AC8_CODCON+AC8_ENTIDA+AC8_FILENT+AC8_CODENT  
			if !dbseek(xFilial("AC8") + xCodCont + "SA1" + xFilial("SU5") + xCodigo + xLoja)
				reclock("AC8",.T.)
					AC8->AC8_FILIAL	:= xFilial("AC8")
					AC8->AC8_FILENT	:= xFilial("SU5")
					AC8->AC8_ENTIDA	:= "SA1"
					AC8->AC8_CODENT	:= xCodigo + xLoja
					AC8->AC8_CODCON	:= xCodCont
				AC8->(msUnlock())
			endif                                                                                                        
			
		case alltrim(upper(oSU5Tmp[nItem]:CONTATOSTATUS)) == "EDICAO"
			//ConOut("[WS_ADD_CLIENTE] Alteração de contato: " + alltrim(upper(oSU5Tmp[nItem]:CONTATONOME)))
			FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] Alteração de contato: " + alltrim(upper(oSU5Tmp[nItem]:CONTATONOME)), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			// ajusto na SU5
			dbselectarea("SU5")
			dbsetorder(01)//U5_FILIAL+U5_CODCONT+U5_IDEXC
			if dbseek(xFilial("SU5") + alltrim(upper(oSU5Tmp[nItem]:CONTATOPRT)))
				reclock("SU5",.F.)		
					SU5->U5_CONTAT	:= alltrim(upper(oSU5Tmp[nItem]:CONTATONOME))
					SU5->U5_DDD		:= alltrim(upper(oSU5Tmp[nItem]:CONTATODDD))
					SU5->U5_CELULAR	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOCELULAR))
					SU5->U5_FONE	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOFONE))
					SU5->U5_EMAIL	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOEMAIL))
					//SU5->U5_FUNCAO	:= alltrim(upper(oSU5Tmp[nItem]:CONTATOFUNCAO))
				SU5->(msUnlock())
			endif			                                                                                                                                   
		case alltrim(upper(oSU5Tmp[nItem]:CONTATOSTATUS)) == "EXCLUSAO"
			//ConOut("[WS_ADD_CLIENTE] Exclusão de contato: " + alltrim(upper(oSU5Tmp[nItem]:CONTATONOME)))
			FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_CLIENTES", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_CLIENTE] Exclusão de contato: " + alltrim(upper(oSU5Tmp[nItem]:CONTATONOME)), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			// excluo da SU5
			dbselectarea("SU5")
			dbsetorder(01)//U5_FILIAL+U5_CODCONT+U5_IDEXC
			if dbseek(xFilial("SU5") + alltrim(upper(oSU5Tmp[nItem]:CONTATOPRT)))
				reclock("SU5",.F.)
					dbDelete()
				SU5->(msUnlock())
			endif
			// excluo da AC8
			dbselectarea("AC8")
			dbsetorder(01)//AC8_FILIAL+AC8_CODCON+AC8_ENTIDA+AC8_FILENT+AC8_CODENT  
			if dbseek(xFilial("AC8") + padr(alltrim(oSU5Tmp[nItem]:CONTATOPRT)) + "SA1" + xFilial("SU5") + xCodigo + xLoja)
				reclock("AC8",.F.)
					dbDelete()
				AC8->(msUnlock())
			endif                                                                                                        
			
	endCase
next nX

return()

//==========================================================================================================================
// função que converte o log, deixando-o mais "apresentável"

Static Function xConverrLog(aAutoErro)

Local cRet := ""
Local _ni   := 1

FOR _ni := 1 to Len(aAutoErro)
	cRet += CRLF + AllTrim(aAutoErro[_ni])
NEXT _ni

RETURN cRet

//==========================================================================================================================
//função que retorna a data atual em formato CARACTERE

Static Function xDatAt()

Local cRet	:=	""

cRet :=	CRLF + "(" + DTOC(DATE()) + " " + TIME() + ")"

Return(cRet)


//===========================================================================================================================
// função que remove a máscara do CNPJ

Static Function UnMaskCNPJ( cCNPJ )

Local cCNPJClear := cCNPJ

BEGIN SEQUENCE

	IF Empty( cCNPJClear )
		BREAK
	EndIF

	cCNPJClear := StrTran( cCNPJClear , "." , "" )
	cCNPJClear := StrTran( cCNPJClear , "/" , "" )
	cCNPJClear := StrTran( cCNPJClear , "-" , "" )
	cCNPJClear := AllTrim( cCNPJClear )

END SEQUENCE
	
Return(cCNPJClear)

//===========================================================================================================================
// Função que valida a existencia do código DW no cliente

Static Function FChkIdDW(cIdDW,cTabela)

Local aArea		:=	GetArea()
Local cAliasTrb	:=	GetNextAlias()
Local aQuery	:=	{}
Local lRet		:=	.F.

Default cIdDW	:=	""
Default	cTabela	:=	""	

//-----------------------------------------------------------------
// Consulta se o cliente DW já existe na base de dados do Protheus
//----------------------------------------------------------------- 
If cTabela == "SA1" .And. SA1->(FieldPos("A1_XNUMDW")) > 0
	
	BeginSql Alias cAliasTrb
		
		SELECT 	
			SA1.A1_FILIAL,
			SA1.A1_COD,
			SA1.A1_LOJA,
			SA1.A1_NOME,
			SA1.A1_CGC,
			SA1.R_E_C_N_O_ AS SA1_RECNO
		FROM
			%Table:SA1% SA1 (NOLOCK)
		WHERE
			SA1.%NotDel%
			AND	SA1.A1_XNUMDW = %Exp:cIdDW%
		ORDER BY
			%Order:SA1%
	EndSql
	
	aQuery := GetLastQuery(cAliasTrb)
	
	If (cAliasTrb)->SA1_RECNO > 0
		lRet := .T.
	EndIf

EndIf

If Select(cAliasTrb) > 0
	dbSelectArea(cAliasTrb)
	dbCloseArea()
EndIf

RestArea(aArea)

Return(lRet)

//=======================================================================================================================
// pegando o último código disponível

Static Function FGetCodCli()

Local aArea		:=	GetArea()
Local cAliasSA1	:=	GetNextAlias()
Local aQuery	:=	{}
Local cRet		:=	""

//--------------------------------------------------------------------
// Consulta se o último código de cliente utilizado na base de dados
//-------------------------------------------------------------------- 
BeginSql Alias cAliasSA1
	
	SELECT 	
		MAX(SA1.A1_COD) AS A1_COD
	FROM
		%Table:SA1% SA1 (NOLOCK)
	WHERE
		SA1.%NotDel%
		AND LEFT(A1_COD,2) = '42'

EndSql

aQuery := GetLastQuery(cAliasSA1)
            
cRet := (cAliasSA1)->A1_COD

If Select(cAliasSA1) > 0
	dbSelectArea(cAliasSA1)
	dbCloseArea()
EndIf

RestArea(aArea)

Return(cRet)

//==============================================================================================================================================
//

Static Function FVldIE(cInsc,lContr)

Local cRet	:=	""
Local nI	:=	0

DEFAULT lContr	:=	.T.

If !Empty(cInsc)
	
	For nI := 1 To Len(cInsc)
		If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
			cRet += Subs(cInsc,nI,1)
		EndIf
	Next nI
	
	cRet := AllTrim(cRet)
	
	If "ISEN" $ Upper(cRet)
		cRet := ""
	EndIf
	
	If lContr .And. Empty(cRet)
		cRet := "ISENTO"
	EndIf
	
	If !lContr
		cRet := ""
	EndIf
	
EndIf    

Return(cRet)
