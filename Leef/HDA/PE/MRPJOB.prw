#INCLUDE "PROTHEUS.CH"
#INCLUDE "TbiConn.ch"


//FABBIO  - MICROSIGA SERRA GAÚCHA - 30/07/2016
//OBJETIVO:	EXECUTAR MRP EM BATCH

User Function HDAMRP()

//Local _cParGer		:= 	AllTrim(SUPERGetMv("ML_MRPGEPR"))  	// Gera/Nao Gera OPs e SCs depois do calculo da necessidade.
Local lBatch    	:= 	.T.  	// Identifica MRP rodado em modo Batch
Local nTipoPer  	:= 	1   	// Tipo de periodo 1=Diario;2=Semanal;3=Quinzenal;4=Mensal;5=Trimestral;6=Semestral
Local nPeriodos 	:= 	15  	// Quantidade de periodos
Local lPedidos  	:= 	.T.  	// Considera Pedidos em Carteira
Local aTipo     	:= 	Nil  	// Array contendo Tipos  de produtos a serem considerados (se Nil, assume padrao)
Local aGrupo    	:= 	Nil  	// Array contendo Grupos de produtos a serem considerados (se Nil, assume padrao)
Local lGeraOpSc 	:= 	.T.  	// Gera/Nao Gera OPs e SCs depois do calculo da necessidade.
Local lLogMrp   	:= 	.T.  	// Indica se monta log do MRP 
Local cNumOpDig 	:= 	""		// Numero da Op Inicial
Local _nDia			:=	Dow( Date() )


If !(Type("oMainWnd")=="O")   
 RPCSetType(3)
 PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0102" MODULO "PCP" USER "Admin" PASSWORD "hda95150@"
EndIf


//aTipo		:=	{{.T.,"MI"}}
//aGrupo	:=	{{.T.,"0020"}}

//Início: de Segunda para terça; Fim: de sexta para sábado
MATA712( lBatch, {nTipoPer, nPeriodos, lPedidos, aTipo, aGrupo, lGeraOpSc, lLogMRP, cNumOpDig} )
//MATA710( lBatch, {nTipoPer, 30, lPedidos, aTipo, aGrupo, .T., lLogMRP, cNumOpDig} )


Reset Environment
Return