#INCLUDE "TOPCONN.CH"

user function POWorkflow(_pcNumPC)

Local _nTotPro 	:= 0
Local _nFrete  	:= 0
Local _nTotDes	:= 0
Local _nTotSeg	:= 0
Local _nTotIcm 	:= 0
Local _nTotIpi 	:= 0
Local _nTotNF 	:= 0
Local nObs    	:= ""
Local _cEmail	:= ""  
Local _cpict	:= getnewpar('PO_WFPICT','@E 999,999,999.99') 
Local _cAdMail	:= getnewpar('PO_WFADM','')  // Email para receber cópias em caso de falha.
Local _cC7_NUM, _cC7_FORNECE, _cC7_LOJA, _cC7_USER, _cC7_MOEDA, _cC7_TXMOEDA

dbSelectArea("SC7")
dbSetOrder(1)
dbSeek(xFilial("SC7")+_pcNumPC)

_cC7_NUM     := SC7->C7_NUM
_cC7_FORNECE := SC7->C7_FORNECE
_cC7_LOJA    := SC7->C7_LOJA
_cC7_USER	 := SC7->C7_USER
_cC7_MOEDA   := SC7->C7_MOEDA
_cC7_TXMOEDA := SC7->C7_TXMOEDA
_cC7_FILIAL  := SC7->C7_FILIAL

conout("Iniciando envio de email aos aprovadores...")

// cria o processo
oProcess := TWFProcess():New( "PEDCOM", "Pedido de Compras")
// inicia a tarefa passando o arquivo HTML utilizado
oProcess :NewTask( "Envio do Pedido de compras", "\workflow\html\purchase_order_workflow.htm" )

// cria HTML
oHtml := oProcess:oHTML

oHtml:ValByName("PC_NUM"	, _cC7_NUM )
oHtml:ValByName("PCEMIS"	, SC7->C7_EMISSAO )
oHtml:ValByName("PC_TPFR"	, Iif(SC7->C7_TPFRETE == "C","CIF","FOB"))

// Dados da empresa
dbSelectArea('SM0')
dbSetOrder(1)
nRegistro := Recno()

oHtml:ValByName("PC_EMP"	, UPPER(SM0->M0_NOME)+' - '+ SM0->M0_NOMECOM)       				// EMPRESA
oHtml:ValByName("PC_END"	, IIf(Empty(SM0->M0_ENDENT), SM0->M0_ENDCOB, SM0->M0_ENDENT)) 		// ENDERECO
oHtml:ValByName("PC_BAI"	, iif(Empty(SM0->M0_BAIRENT), SM0->M0_BAIRCOB, SM0->M0_BAIRENT)) 	// BAIRRO
oHtml:ValByName("PC_CEP"	, IIf(Empty(SM0->M0_CEPENT),;										// CEP
iif(empty(SM0->M0_CEPCOB)	," - ",SM0->M0_CEPCOB), SM0->M0_CEPENT))
oHtml:ValByName("PC_CID"	, IIf(Empty(SM0->M0_CIDENT), SM0->M0_CIDCOB, SM0->M0_CIDENT)) 		// MUNICIPIO
oHtml:ValByName("PC_UF"		, iif(Empty(SM0->M0_ESTENT), SM0->M0_ESTCOB, SM0->M0_ESTENT))   	// UF
oHtml:ValByName("PC_FONE"	, ALLTRIM(SM0->M0_TEL))												// FONE
oHtml:ValByName("PC_FAX"	, ALLTRIM(SM0->M0_FAX))												// FAX
oHtml:ValByName("PC_CNPJ"	, SM0->M0_CGC)       												// CNPJ
oHtml:ValByName("PC_IE"		, iif(empty(SM0->M0_INSC)," - ",SM0->M0_INSC))						// Inscricao Estadual

// Fornecedor
dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2") + _cC7_FORNECE + _cC7_LOJA)

oHtml:ValByName("PC_FORN"	, SA2->A2_NOME)       			// NOME DO FORNECEDOR
oHtml:ValByName("PC_CODF"	, _cC7_FORNECE)     			// CODIGO DO FORNECEDOR
oHtml:ValByName("PC_LOJAF"	, _cC7_LOJA)     				// LOJA DO FORNECEDOR
oHtml:ValByName("PC_ENDF"	, SA2->A2_END) 					// ENDERECO DO FORNECEDOR
oHtml:ValByName("PC_BAIF"	, SA2->A2_BAIRRO)       		// BAIRRO DO FORNECEDOR
oHtml:ValByName("PC_CEPF"	, SA2->A2_CEP)					// CEP DO FORNECEDOR
oHtml:ValByName("PC_CIDF"	, SA2->A2_MUN) 					// MUNICIPIO DO FORNECEDOR
oHtml:ValByName("PC_UFF"	, SA2->A2_EST)       			// UF DO FORNECEDOR
oHtml:ValByName("PC_FONEF", "(" + ALLTRIM(SA2->A2_DDD) + ") " + ALLTRIM(SA2->A2_TEL))
oHtml:ValByName("PC_FAXF",  "(" + ALLTRIM(SA2->A2_DDD) + ") " + ALLTRIM(SA2->A2_FAX))
oHtml:ValByName("PC_CNPJF", SA2->A2_CGC)

// CGC DO FORNECEDOR
oHtml:ValByName("PC_IEF",	iif(empty(SA2->A2_INSCR)," - ",SM0->M0_INSC))   // INSCRICAO ESTADUAL DO FORNECEDOR

//Condicoes de Pagamento
DbSelectArea("SE4")
DbSetOrder(1)
DbSeek(xFilial("SE4")+ SC7->C7_COND )
oHtml:ValByName( "PC_CONPA", SC7->C7_COND +" / "+SE4->E4_DESCRI)			// Condicao de pagamento

DbSelectArea("SC7")
DbSetOrder(1)
DbSeek(xFilial("SC7") + _cC7_NUM)

Do While !Eof() .AND. xFilial("SC7") = SC7->C7_FILIAL ;
	.AND. SC7->C7_NUM = _cC7_NUM
	
	_nTotPro += SC7->C7_TOTAL						
	_nFrete  += SC7->C7_VALFRE  
	_nTotDes += SC7->C7_DESPESA 
	_nTotSeg += SC7->C7_SEGURO        			
	_nTotIcm += SC7->C7_VALICM           		
	_nTotIpi += SC7->C7_VALIPI   
	_nTotNF  += SC7->C7_TOTAL + SC7->C7_VALFRE + SC7->C7_DESPESA + SC7->C7_SEGURO   
	
	nObs     := nObs + IIF(!EMPTY(ALLTRIM(SC7->C7_OBS)), ALLTRIM(SC7->C7_ITEM) + " - " + ALLTRIM(SC7->C7_OBS) + " / ", "")  // Observacao
	
	AAdd( (oHtml:ValByName("PC.IT")),  SC7->C7_ITEM )	
	AAdd( (oHtml:ValByName("PC.COD")), SC7->C7_PRODUTO ) 
	
	_cDescri := ""
	dbSelectArea("SA5")
	dbSetOrder(1)
	
	If dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_PRODUTO).And. !Empty(SA5->A5_CODPRF)
		_cDescri :=" (" + Alltrim(A5_CODPRF) + ")" // Descricao do fornecedor
	EndIf
	
	AAdd((oHtml:ValByName("PC.DESC" )), Alltrim(SC7->C7_DESCRI) + _cDescri )       			// Descricao do Produto
	AAdd((oHtml:ValByName("PC.UN" )), SB1->B1_UM )                               			// Unidade de Medida
	
	DbSelectArea('SC7')
	AAdd((oHtml:ValByName("PC.QTD"))	, TRANSFORM(SC7->C7_QUANT	, _cpict)) // Quantidade
	AAdd((oHtml:ValByName("PC.VLUNI"))	, TRANSFORM(SC7->C7_PRECO	, _cpict)) // Preco Unitario
	AAdd((oHtml:ValByName("PC.VLTOT"))	, TRANSFORM(SC7->C7_TOTAL	, _cpict)) // Total do Item
	AAdd((oHtml:ValByName("PC.IPI"))	, TRANSFORM(SC7->C7_VALIPI	, _cpict))     	// Valor do IPI
	AAdd((oHtml:ValByName("PC.ICMS"))	, TRANSFORM(SC7->C7_VALICM	, _cpict))
	AAdd((oHtml:ValByName("PC.CC"))		, SC7->C7_CC )										// Centro de Custo
	AAdd((oHtml:ValByName("PC.CONTA"))	, SC7->C7_CONTA )									// Conta Contabil
	AAdd((oHtml:ValByName("PC.DTENT"))	, Dtoc(SC7->C7_DATPRF) )							// Previsao de Entrega
	
	DbSelectArea("SC7")
	DbSkip()
Enddo
    
oHtml:ValByName("PC_VLPRO"	, TRANSFORM(_nTotPro, _cpict))	
oHtml:ValByName("PC_VLFR"	, TRANSFORM(_nFrete	, _cpict))  
oHtml:ValByName("PC_DESP"	, TRANSFORM(_nTotDes, _cpict))   
oHtml:ValByName("PC_SEG"	, TRANSFORM(_nTotSeg, _cpict)) 
oHtml:ValByName("PC_ICMS"	, TRANSFORM(_nTotIcm, _cpict))
oHtml:ValByName("PC_IPI"	, TRANSFORM(_nTotIpi, _cpict))
oHtml:ValByName("PC_OBS"	, nObs)
oHtml:ValByName("PC_TOTNF"	, TRANSFORM(_nTotNf	, _cpict))  

// Assunto do email
oProcess:cSubject  := "Workflow - Pedido de Compra numero " + _cC7_NUM  + iif(ALTERA, " foi alterado e esta aguardando nova aprovacao." , " aguardando aprovacao." ) 

_cEmail := u_POAprovalsEmail(SC7->C7_APROV,'') 

if !empty(_cAdMail)
	_cEmail += ';'+ _cAdMail
endif

// Se tem aprovadores para enviar o email
If (len(_cEmail) > 0)
	// Envio para o email cadastrado no fornecedor
	oProcess:cTo := _cEmail
	
	oProcess:Start()
	oProcess:Finish()
Endif
Return
