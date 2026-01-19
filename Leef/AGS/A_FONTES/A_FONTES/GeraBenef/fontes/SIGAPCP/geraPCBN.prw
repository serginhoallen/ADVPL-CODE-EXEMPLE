#include 'protheus.ch'

/*/{Protheus.doc} geraPCBN
Programa responsavel por gerar os pedidos de compras de beneficiamento baseados na tabela ZC7
Tabela ZC7 responsavel por armazenar os produtos que devem gerar o pedido de compras de beneficiamento

@type function
@author Jan Ravier

@param aParam, array contendo a empresa e filial

/*/
user function geraPCBN(_cNota,_cSerie)
    Local cRetMsg:=''
	cRetMsg:=geraPC(_cNota,_cSerie)
return(cRetMsg)

/*/{Protheus.doc} geraPC
Funcao responsavel por gerar os pedidos de compras de beneficiamento baseados na tabela ZC7
Tabela ZC7 responsavel por armazenar os produtos que devem gerar o pedido de compras de beneficiamento

@type function
@author Jan Ravier

/*/
static function geraPC(_cNota,_cSerie)

	local aCabec  	:= {}
	local aItens  	:= {}
	local aQuery  	:= {}
	Local cMsgRet	:='Não achou nenhum registro para Gerar PC.'
	//local aOP     := {}
	local cQuery  	:= ''
	local nErro   	:= 0
	local nhdl    	:= 0
	local aNerr		:={}
	local c_CdFor 	:= '' // Variável será passada para envio de Email
	local c_LjFor 	:= '' // Variável será passada para envio de Email
	Local c_NFFor   := '' // Variável será passada para envio de Email
	Local cPedido	:= '' // Variável será passada para envio de Email
	Local cContato  := '' // Variável será passada para envio de Email
	Local cMAILERRO:= Alltrim( SuperGetMV("LF_BNERR", ," ") ) /* Email para o caso de erro de inclusão do PC */
	private aDadCab := u_abreArqCfg('\system\PCBNCAB') /* Chama funcao que abre o arquivo de parametros do cabecario do PC BN */
	private aDadIte := u_abreArqCfg('\system\PCBNITE') /* Chama funcao que abre o arquivo de parametros dos itens do PC BN*/

	private lAutoErrNoFile := .T.
	private lMsErroAuto    := .F.
	private aRecno         := {}
	private aNFSER         := {}

	beginSql alias 'ZC7FOR'

		select ZC7_FORNEC, ZC7_LOJA, ZC7_COND   
		  from %table:ZC7%
		 where ZC7_FILIAL = %xFilial:ZC7%
		   and ZC7_PEDIDO = ''
		   and %notdel%
		   //IN ('123','123')
//		   and ZC7_SERIE <> ''
//		   and ZC7_NFS <> ''
		   and ZC7_SERIE = %Exp:_cSerie%
		   and ZC7_NFS = %Exp:_cNota%
		 group by ZC7_FORNEC, ZC7_LOJA, ZC7_COND

	endSql
// Assis 150721 - retirei 
// // das linhas  ZC7_NFS, ZC7_SERIE
// do group by , ZC7_NFS, ZC7_SERIE
	aQuery := getLastQuery()
	cQuery := aQuery[2]

	dbSelectArea('ZC7FOR')

	begintran()

	if !ZC7FOR->(eof())

		while !ZC7FOR->(eof())

			aCabec := u_loopArqCfg(aDadCab)
			aNFSER := {}   // Variavel private para trazer NFS  e SERIE de dentro da função leItens (assim como arecno funciona)
			c_NFFor := ''
			aItens 		:= leItens(ZC7FOR->ZC7_FORNEC,ZC7FOR->ZC7_LOJA,_cNota,_cSerie)  //pegar campos NFS E SERIE: ASSIS
			c_CdFor 	:= ZC7FOR->ZC7_FORNEC  	// Variável será passada para envio de Email
			c_LjFor 	:= ZC7FOR->ZC7_LOJA    	// Variável será passada para envio de Email
   			AEval( aNFSER, { | aNFSER | c_NFFor += aNFSER + " " } ) // Ax 150721-1122 - Varre a array aNFSER e acumulaos dados na variavel c_NFFor
			//c_NFFor  	:= ZC7FOR->ZC7_NFS    	// Variável será passada para envio de Email   // Ax 150721-1122 - DESABILITADA (DEPOIS TEM QUE EXCLUIR)
			//c_SRFor  	:= ZC7FOR->ZC7_SERIE  	// Variável será passada para envio de Email   // Ax 150721-1122 - DESABILITADA (DEPOIS TEM QUE EXCLUIR)

			cPedido		:=''
			cContato	:=Posicione("SA2",1,xFilial("SA2")+ZC7FOR->ZC7_FORNEC+ZC7FOR->ZC7_LOJA,"A2_CONTATO")
			if !(len(aCabec) = 0 .or. len(aItens) = 0)
				lAutoErrNoFile := .T.
				lMsErroAuto    := .F.
				msExecAuto({|v,x,y,z,w| MATA120(v,x,y,z,w)},1,aCabec,aItens,3,.F.)

				if lMsErroAuto
					rollBackSX8()
					nhdl := fCreate(GetTempPath()+'geraPCBN.erro')
					aMsg := getAutoGRLog()
					for nErro := 1 to len(aMsg)
						cErro := aMsg[nErro] + chr(13)
						fWrite(nhdl,cErro)
					next nErro
					fClose(nhdl) // fecha arquivo texto'
				else
					confirmSX8()
					cPedido	:=SC7->C7_NUM
					cContato:=iif(len(alltrim(cContato))=0,SC7->C7_CONTATO,cContato)
					cObs:=SC7->C7_CONTATO
					grvPCZC7(aRecno,SC7->C7_NUM)
				endif
				/*
				Fazer o tratamento do retorno da inclusão do Pedido de Compra.
				*/ 
				if !(lMsErroAuto)
					/*Caso lMsErroAuto FALSO (Pedido de compra Incluido) Enviar e-mail para o Fornecedor informando.*/
					lEnv := u_EMailPCBN(cPedido,c_CdFor,c_LjFor,cContato,alltrim(c_NFFor))
					if lEnv
						cMsgRet:= "Pedido Gerado " + cPedido + " Com e-mail enviado OK !"
					else
						cMsgRet:= "Pedido Gerado " + cPedido + " EMAIL NAO ENVIADO - PROBLEMAS !!!! "
					endif
				else
					/*Caso lMsErroAuto venha TRUE - Tratar envio para Area de Compras informando o problema ocorrido.*/
					cXHTMERRO:=''+;
						'<html>'+;
						'	<body>'+;
						'	<div styele="width:700px;font:normal normal normal 14px , sans-serif;">'+;
						'		<h1 style="font:normal normal normal 22px , sans-serif; color:rgb(0, 136, 203);padding-top: 	3px;padding-bottom:	3px;">'+;
						'			Problemas ao gerar Pedido de COMPRA de Beneficiamento '+;
						'		</h1>'+;
						'		<h2 style="font:normal normal normal 14px , sans-serif;">Verificar o Anexo</h2>'+;
						'	</div>'+;
						'	</body>'+;
						'</html>'
					aNerr:={}
					cNomArq 	:='geraPCBN.erro'
					cArqLoc 	:= GetTempPath() + cNomArq
					cArqSrv 	:= '\spool\'
					cpyT2S(cArqLoc,cArqSrv,.T.)
					aadd(aNerr,cArqSrv+cNomArq)
					cMsgRet:= "FALHA AO GERAR PEDIDO DE COMPRA "
					if !U_SLMAIL(cMAILERRO,'','',"Problemas ao gerar Pedido de Beneficiamento",aNerr,cXHTMERRO,'compras@agshidraulicos.com.br')
						//   PARA       ,CC,  CCO              ,      ASSUNTO - SUBJECT       ,ARRAY DE ANEXO, HTML(BODY), DE 
						lRet := .F.
						//msgStop('Falha ao enviar E-Mail para ' + aMail[1], 'Atenção')
						msgStop('Falha ao enviar E-Mail para ' + cMAILERRO, 'Atenção')
						// msgStop('Falha ao enviar E-Mail de erro!, Atenção')
					endif
				endif
			endif
			dbSelectArea('ZC7FOR')
			dbSkip()
		enddo

	endif

	dbSelectArea('ZC7FOR')
	dbCloseArea()

endTran()

return(cMsgRet)


/*/{Protheus.doc} leItens
Funcao responsavel por ler os itens da tabela ZC7 para gerar o pedido de beneficiamento

@type function
@author Jan Ravier

@param cForn, Codigo do fornecedor
@param cLoja, Loja do fornecedor

/*/
static function leItens(cForn,cLoja,_cNota,_cSerie)

	local aTabela := {}
	local aLinha  := {}
	local aRet    := {}
	local aQuery  := {}
	local cQuery  := ''
	Local cVarNFSR := ''

	aAdd(aTabela,{'PRODUTO','C',tamSx3('B1_COD')[1],tamSx3('B1_COD')[2]})
	aAdd(aTabela,{'QUANT'  ,'N',tamSx3('C7_QUANT')[1],tamSx3('C7_QUANT')[2]})
	aAdd(aTabela,{'PRECO'  ,'N',tamSx3('C7_PRECO')[1],tamSx3('C7_PRECO')[2]})
	aAdd(aTabela,{'TABELA' ,'C',tamSx3('C7_CODTAB')[1],tamSx3('C7_CODTAB')[2]})
	aAdd(aTabela,{'OPER'   ,'C',tamSx3('C7_OPER')[1],tamSx3('C7_OPER')[2]})
	aAdd(aTabela,{'NUMOP'  ,'C',11 ,0})
	aAdd(aTabela,{'SERIE'  ,'C',3 ,0})
	aAdd(aTabela,{'NFS'    ,'C',9 ,0})

	oTempTable := fwTemporaryTable():New('TMPSC7')
	oTempTable:setFields(aTabela)
	oTempTable:addIndex('01',{'PRODUTO'} )
	oTempTable:create()

	beginSql alias 'ZC7PRD'

			//select ZC7_PROD, ZC7_QUANT, ZC7_PRECO, ZC7_OPER, ZC7_TAB, ZC7_OP + ZC7_ITEM + ZC7_SEQUEN NUMOP, ZC7_SERIE SERIE, ZC7_NFS NFS, R_E_C_N_O_ RECZC7 
			//iNCLUIDO O CAMPO ZC7_OPBN
			select ZC7_PROD, ZC7_QUANT, ZC7_PRECO, ZC7_OPER, ZC7_TAB, ZC7_OPBN NUMOP, ZC7_SERIE SERIE, ZC7_NFS NFS, R_E_C_N_O_ RECZC7
			  from %table:ZC7%
			 where ZC7_FILIAL = %xFilial:ZC7%
			   and ZC7_FORNEC = %exp:cForn%
			   and ZC7_LOJA = %exp:cLoja%
			   and ZC7_PEDIDO = ''
			   and ZC7_SERIE = %Exp:_cSerie%
			   and ZC7_NFS = %Exp:_cNota%
			   and D_E_L_E_T_ <> '*'

	endSql

	aQuery := getLastQuery()
	cQuery := aQuery[2]

	dbSelectArea('ZC7PRD')

	nItem := 0

	if !ZC7PRD->(eof())

		aRecno := {}
		aNFSER := {}
		while !ZC7PRD->(eof())

			nItem++

			dbSelectArea('TMPSC7')
			recLock('TMPSC7',.T.)

			TMPSC7->PRODUTO := ZC7PRD->ZC7_PROD
			TMPSC7->PRECO   := ZC7PRD->ZC7_PRECO
			TMPSC7->OPER    := ZC7PRD->ZC7_OPER
			TMPSC7->TABELA  := ZC7PRD->ZC7_TAB
			TMPSC7->NUMOP   := ZC7PRD->NUMOP
			TMPSC7->QUANT   := ZC7PRD->ZC7_QUANT
			TMPSC7->SERIE   := ZC7PRD->SERIE
			TMPSC7->NFS     := ZC7PRD->NFS
//C7_OP	  ;TMPSC7->NUMOP
			msUnlock()
			cVarNFSR:=alltrim(ZC7PRD->NFS)+"-"+alltrim(ZC7PRD->SERIE)
			if ASCAN(aNFSER, cVarNFSR) == 0
			   aAdd(aNFSER,cVarNFSR)
			endif
			aAdd(aRecno,{ZC7PRD->RECZC7,nItem})

			dbSelectArea('ZC7PRD')
			dbSkip()

		enddo

	endif

	dbSelectArea('ZC7PRD')
	dbCloseArea()

	dbSelectArea('TMPSC7')
	dbGoTop()

	if !TMPSC7->(eof())

		while !TMPSC7->(eof())

			aLinha := u_loopArqCfg(aDadIte)


			aAdd(aRet,aLinha)
			//aAdd(aRet,aDadIte)


			dbSelectArea('TMPSC7')
			dbSkip()

		enddo

	endif

	dbSelectArea('TMPSC7')
	dbCloseArea()

return aRet

/*/{Protheus.doc} leItens
Funcao responsavel por gravar na tabela ZC7 o numero do pedido.

@type function
@author Jan Ravier

@param aRecno, Recnos da tabela ZC7 responsaveis por gear o PC BN
@param cPedido, Numero do pedido de beneficiamneto recem gerado

/*/
static function grvPCZC7(aRecno,cPedido)

	local nRec := 0

	for nRec := 1 to len(aRecno)

		dbSelectArea('ZC7')
		dbGoTo(aRecno[nRec][1])

		recLock('ZC7',.F.)
		ZC7->ZC7_PEDIDO := cPedido
		ZC7->ZC7_ITEMPC := strZero(aRecno[nRec][2],tamSx3('C7_ITEM')[1])
		ZC7->ZC7_DATA   := dDatabase
		msUnLock()

	next nRec

return
