#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "TBICONN.CH"
#include "fileio.ch"
#include "tryexception.ch"


#DEFINE nPosCCotacao            1
#DEFINE nPosCComprador          2
#DEFINE nPosCCondicao_Pagamento 3
#DEFINE nPosDInicio_Cotacao     4
#DEFINE nPosDFim_Cotacao        5
#DEFINE nPosDValidade_Preco     6
#DEFINE nPosDEntrega            7
#DEFINE nPosDFiliais            8
#DEFINE nPosDCotacao            9
#DEFINE nPosNUsuario            10
#DEFINE nPosDObservacao         11
#DEFINE nPosaProdutos           12
#DEFINE nPosDsCodPag			13


Static cTitWebSrv := "WS-Síntese"
Static cNomeB2Bws := "SINTESE"
static  xLF 	  :=  Chr( 10 )
// dDtLmt - Variavel com data Limite para emissão dos Conout temporarios.(evita recompilar para retirar os conouts)
static dDtLmt  := ctod("02/12/2023")   

User function  FSGETCOT(oWSSNT,cCota)
	Local aMedCot :={}
	Local oProcess
	Default cCota := ''
	Default oWSSNT := Nil
	Private cTimeIni := time()
	Private cTimeFim := ''
	aMedCot := U_SitGetCot(@oWSSNT,cCota)
	if len(aMedCot) >0
		if IsBlind()
			U_FS103WS(aMedCot,.T.)
		else
			oProcess := MsNewProcess():New({|lEnd| U_FS103WS(aMedCot,.F.,@oProcess) },"Retorno de Cotações("+alltrim(cvaltochar(len(aMedCot)))+")","Gravando nas Tabelas (SZ7/SZ8)",.T.)
			oProcess:Activate()
		endif
	endif
	FreeObj(oProcess)
return

User function SSCHGCOT(aParam)
	local aTab    := {'SZ7','SZ8','SZ1','SZ9','SA1','SUA','SUB','SUS','SB1','SB5'}
	local cLock := ''
	Private aMedCot :={}
	Private oWSSNT := Nil
	cLock:= "GCOTSIN"+alltrim(aParam[1])+alltrim(aParam[2])
	If !LockByName(cLock,.F.,.F.)
		u_lfconout("Obter Cotações Sintese ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
		return .t.
	endif
	RpcClearEnv()
	RPCSetType(3)
	////conout("FUSION inicio SCHEDULE "+dtoc(date())+" "+time())
	if !(rpcSetEnv( aParam[1], aParam[2], , , "TMK", , aTab, , , , ))
		u_lfconout("PROBLEMAS AO CONECTAR RPCSETENV  -> "+cvaltochar(aParam[1]) + ","+  cvaltochar(aParam[2])+ " Inicio ObterCotacoes  ")
		RpcClearEnv()
		UnLockByName(cLock, .F., .F.)
		RETURN .T.
	EndIf
	u_lfconout("INICIO (SSCHGCOT) !  #### - " + cTitWebSrv + " Inicio ObterCotacoes  ")
	aMedCot := U_SitGetCot(@oWSSNT)
	u_Lfconout("Cotacoes retornadas (" + alltrim(cvaltochar(len(aMedCot)))+ ") - ObterCotacoes  ")
	if len(aMedCot) >0
		cLinSCH:=''
		AEval( aMedCot, {| x | cLinSCH+=alltrim(cvaltochar(x[1]))+',' } )   // For-Next
		u_Lfconout("Cotacoes -> (" + cLinSCH + ") - ObterCotacoes  ",,dDtLmt)
		u_lfconout("EXECUTANDO  (U_FS103WS) #### - " + cTitWebSrv + " Gravando Cotação")
		U_FS103WS(aMedCot,.T.)
		u_lfconout("FINALIZANDO (U_FS103WS) ####")
	endif
	RpcClearEnv()
	UnLockByName(cLock, .F., .F.)
return

User function SitGetCot(oWSSNT,cCota)
	Local oXmlCot
	Local nCot
	Local nPrdCot
	Local aMedCota:={}
	Local lSch := IsBlind()
	default cCota := ''
	default oWSSNT:= NIL
	if U_VLDWSS(@oWSSNT)
		u_Lfconout("Chamando a Classe ObterCotacoes  ",,dDtLmt)
		if lSch
			//conout("#### CHAMANDO METODO 'ObterCotacoes' ####  == "+ cTitWebSrv + " Obter Cotação " )
			oWSSNT:ObterCotacoes()
		else
			Processa({|| oWSSNT:ObterCotacoes(cCota) },"Acessando WebServer Buscando cotaç" + iif(empty(cCota),"ões...","ão :"+cCota) )
		endif
		u_Lfconout("Fim da chamada Chamando a Classe ObterCotacoes  ",,dDtLmt)
		//conout("# Busca ok das Cotações                      #")
		if (Empty(oWSSNT:cErro))
			//conout("#### BUSCA OK  ####  == "+ cTitWebSrv + " Obter Cotação ")
			if Empty(oWSSNT:cReturn) .or. ("no formato esperado (ddmmaaaa)!"$oWSSNT:cReturn)
				//conout("#### NENHUMA COTACAO A BAIXAR ####   == "+ cTitWebSrv + " Obter Cotação " )
				if !(lSch)
					lfmsgalert("Sem Erros ..."+CRLF+"Nenhuma cotação retornou...", cTitWebSrv+ " - Obter Cotação")
				endif
				return(aMedCota)
			endif
			cCotXml := oWSSNT:cReturn
			//
			//memowrite("c:\temp\cCotXML.XML", cCotXml)
			//
			if "&lt;"$(cCotXml)
				cCotXml:= NoAcento2(cCotXml)
			endif
			oXmlCot := TXMLManager():New()
			if !(oXmlCot:Parse( cCotXml ))
				cCotXml := STRTRAN(cCotXml, '"utf-8"', '"ISO-8859-1"')
				if !oXmlCot:Parse( cCotXml )
					//conout("#### ERRO PARSE TXMLManager ####  == "+  cTitWebSrv + " Obter Cotação " )
					if !(lSch)
						lfmsgalert("Erro Parse TXMLManager Leitura da cotação..."+CRLF+"Tente novamente...", cTitWebSrv+ " - Obter Cotação")
					endif
				endif
				return({})
			endif
			//conout("#### PARSE XML OK !  #### - " + cTitWebSrv + " Obter Cotação " )
			////u_lfconout("Iniciando leitura do Xml Parseado , adicionando a array aMedCota",1)  // inicia log para download de confirmações
			aMedCota:={}
			aChildren := oXmlCot:XPathGetChildArray( "/Cotacoes" )
			//conout("#### XML OK COM "+CVALTOCHAR(Len(aChildren))+" COTACOES  ####  " + " == "+ cTitWebSrv + " Obter Cotação " )
			For nCot:=1 to Len(aChildren)
				aCota:= oXmlCot:XPathGetChildArray( aChildren[nCot,2] )
				xVCd_Cotacao              :=aCota[nPosCCotacao,3]               // 1
				xVCd_Cotacao := STRTRAN( xVCd_Cotacao, 'COT', '')
				////u_lfconout("Lendo Cotação("+alltrim(cValtochar(nCot))+") - "+xVCd_Cotacao,1)  // inicia log para download de confirmações
				xVCd_Comprador            :=aCota[nPosCComprador,3]             // 2
				xVCd_Condicao_Pagamento   :=aCota[nPosCCondicao_Pagamento,3]    // 3
				xVDS_CPagamento			  :=aCota[nPosCCondicao_Pagamento,3]    // 13
				if "Condição de Pagamento com erro."$xVDS_CPagamento
					xVDS_CPagamento  := strTran(xVDS_CPagamento,"Condição de Pagamento com erro.","")
				endif
				if len(alltrim(xVCd_Condicao_Pagamento)) > 3
					if "Condição de Pagamento com erro."$xVCd_Condicao_Pagamento
						xVCd_Condicao_Pagamento  := strTran(xVCd_Condicao_Pagamento,"Condição de Pagamento com erro.","")
					endif
				endif
				xVDt_Inicio_Cotacao       :=aCota[nPosDInicio_Cotacao,3]        // 4
				xVDt_Fim_Cotacao          :=aCota[nPosDFim_Cotacao,3]           // 5
				xVDt_Validade_Preco       :=aCota[nPosDValidade_Preco,3]        // 6
				xVDs_Entrega              :=aCota[nPosDEntrega,3]               // 7
				xVDs_Filiais              :=aCota[nPosDFiliais,3]               // 8
				xVDs_Cotacao              :=aCota[nPosDCotacao,3]               // 9
				xVNm_Usuario              :=aCota[nPosNUsuario,3]               // 10
				xVDs_Observacao           :=aCota[nPosDObservacao,3]            // 11
				if upper(right(alltrim(xVCd_Comprador),2) ) == "XX"
					aCgcFil := StrToKarr( xVDs_Filiais , ";" )
					if len(aCgcFil) >0
						xVCd_Comprador:=aCgcFil[1]
					endif
				endif
				aPrdCot := oXmlCot:XPathGetChildArray( aCota[nPosaProdutos,2] )
				aMedPdCt:={}
				For nPrdCot:= 1 to len(aPrdCot)
					aItemCot := oXmlCot:XPathGetChildArray( aPrdCot[nPrdCot,2])
					// Poderia fazedr um laço e pegar a posicao 1 (nome do campo) e a posicao 3 (conteudo do campo)
					xId_Produto_Sintese     :=aItemCot[1,3]
					xCd_Produto_Comprador   :=aItemCot[2,3]
					xDs_Produto_Comprador   :=aItemCot[3,3]
					xDs_Unidade_Compra      :=aItemCot[4,3]
					xDs_Complementar        :=aItemCot[5,3]
					xQt_Produto_Total       :=aItemCot[6,3]
					aadd(aMedPdCt,{xId_Produto_Sintese,xCd_Produto_Comprador,xDs_Produto_Comprador,xDs_Unidade_Compra,xDs_Complementar,xQt_Produto_Total})
				Next
				AADD(aMedCota,{xVCd_Cotacao,xVCd_Comprador,xVCd_Condicao_Pagamento,xVDt_Inicio_Cotacao,xVDt_Fim_Cotacao,xVDt_Validade_Preco,xVDs_Entrega,;
					xVDs_Filiais,xVDs_Cotacao,xVNm_Usuario,xVDs_Observacao,aMedPdCt,xVDS_CPagamento})
			Next
			FREEOBJ( oXmlCot )
		else
			//conout("#### ERRO WS #### " + " == "+ cTitWebSrv + " Obter Cotação " + CRLF + oWSSNT:cErro )
			if !(lSch)
				lfmsgalert("Leitura da Cotação : " + CRLF + oWSSNT:cErro, cTitWebSrv + " - Obter Cotação")
			endif
			return(aMedCota)
		endif
		if len(aMedCota) > 0
			//conout("#### VERIFICANDO CNPJs !  #### - " + cTitWebSrv + " Obter Cotação " )
			if !(lSch)
				Processa({|| U_LFProsp(aMedCota,@oWSSNT) },"Verificando CNPJs das cotações Clientes/Prospects  ..." )
			else
				U_LFProsp(aMedCota,@oWSSNT)
			endif
		endif
	endif
return(aMedCota)



User Function LFProsp(aMedCota,oWSSNT)
	Local oXmlCli 	:= NIL
	Local nKtd	  	:= 0
	Local aVetor		:={}
	Local nCot 			:= 1
	Local nNm_Razao		:= 4
	Local nNm_Fantasia	:= 5
	Local nNm_Logra		:= 6
	Local nNm_Cidade	:= 7
	Local nNm_UF		:= 8
	Local nNm_Cep		:= 9
	Default oWSSNT := Nil
	aVetor:= {{"US_FILIAL" ,xFilial("SUS") ,Nil},; //Filial
	{"US_LOJA"   ,"01" ,Nil},;       //Loja
	{"US_NOME"   ,"Inc. Automatica",Nil},;    //Nome do Prospect
	{"US_CGC"    ,"",Nil},;       //CNPJ
	{"US_END"    ,"Inc. Automatica",Nil},;    //Logradouro
	{"US_TIPO"   ,"R" ,Nil},;       //Tipo de Prospect
	{"US_MUN"    ,"Inc. Automatica",Nil},;    //Municipio
	{"US_EST"    ,"RS",Nil},;       //Estado
	{"US_NREDUZ" ,"" ,Nil};       //Nome Fantasia
	}
	PRIVATE lMsErroAuto := .F.
	For nKtd:=1 to len(aMedCota)
		aCotUni := aMedCota[nKtd]
		cCGC    := u_OnlyNb(aCotUni[nPosCComprador])
		dbSelectArea("SA1")
		dbSetOrder(3)
		If !(SA1->(DBSeek(xFilial("SA1") + cCGC )))
			//conout("#### EXECUTANDO (U_LFProsp) VERIFICANDO SUS-PROSPECT !  #### - CNPJ - " + cCGC + " == "+ cTitWebSrv + " Gravando Cotação  " )
			dbSelectArea("SUS")
			dbSetOrder(4)
			// -- tratamento de cgc
			If !(SUS->(DBSeek(xFilial("SUS") + cCGC )))
				//conout("#### EXECUTANDO (U_LFProsp) METODO 'ObterCliente' #### - CNPJ - " + cCGC + " == "+ cTitWebSrv + " ObterCliente " )
				////u_lfconout("Síntese 'ObterCliente' - CNPJ : "+cCGC+" não está registrado na Medlive",1)
				oWSSNT:ObtemCli(cCGC)
				if oWSSNT:nErro <= 0
					//conout("#### ERRO CONSUMO WS !  #### - CNPJ - " + cCGC + " == "+ cTitWebSrv +" ObterCliente "+CRLF+oWSSNT:cErro )
					if !(IsBlind())
						lfmsgalert(oWSSNT:cErro, cTitWebSrv + " -  ObterCliente")
					endif
				else
					oXmlCli := TXMLManager():New()
					if !oXmlCli:Parse( oWSSNT:creturn )
						//conout("#### ERRO PARSE TXMLManager #### - CNPJ - " + cCGC + " == "+ cTitWebSrv +" XML ObterCliente ")
						if !(isblind())
							lfmsgalert("Erro TXTXML - Parse de memoria Leitura do Obeter Cliente " + CRLF + "Mensagem do Servidor:" + CRLF + oWSSNT:creturn , cTitWebSrv+ " - Obter Cliente")
						endif
						return({.f.,''})
					endif
					//cXMLCd  := oXmlCli:CTEXT
					//FreeObj(oXmlCli)
					//oXmlCli := XmlParser(cXMLCd, "_", @cError, @cWarning )
					aClientes:={}
					aClientes := oXmlCli:XPathGetChildArray( "/Cliente" )
					////u_lfconout("Síntese 'ObterCliente' - CNPJ : "+cCGC+"  OK!, Lendo XML  ",1)
					For nCot:=1 to Len(aClientes)
						aCliente:= oXmlCli:XPathGetChildArray( aClientes[nCot,2] )
						// :=aCliente[nCot,nDt_Gravacao]
						// :=aCliente[nCot,nCd_Fornecedor]
						// :=aCliente[nCot,nCd_Comprador]
						// nNm_Razao:=ASCAN(aCliente, {|x|     alltrim(x[1]) == 'Nm_Razao_Social'} )
						cNMRAZAO_SOCIAL :=aCliente[nNm_Razao,3]
						cNMFANTASIA 	:=aCliente[nNm_Fantasia,3]
						cNMLOGRADOURO 	:=aCliente[nNm_Logra,3]
						cNMCIDADE 		:=aCliente[nNm_Cidade,3]
						cNMUF 			:=aCliente[nNm_UF,3]
						cNMCEP 			:=aCliente[nNm_Cep,3]
						cNMCEP 			:=U_OnlyNb( cNMCEP)
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_NOME"})) != 0
							aVetor[nPos,2] := substr(cNMRAZAO_SOCIAL,1,TAMSX3("US_NOME")[1])
						endIf
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_END"})) != 0
							aVetor[nPos,2] := substr(cNMLOGRADOURO,1,TAMSX3("US_END")[1])
						endIf
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_MUN"})) != 0
							aVetor[nPos,2] := substr(cNMCIDADE,1,TAMSX3("US_MUN")[1])
						endIf
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_EST"})) != 0
							aVetor[nPos,2] :=  substr(cNMUF ,1,TAMSX3("US_EST")[1])
						endIf
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_NREDUZ"})) != 0
							aVetor[nPos,2] :=  substr(cNMFANTASIA,1,TAMSX3("US_NREDUZ")[1])
						endIf
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_CEP"})) != 0
							aVetor[nPos,2] :=  substr(strTran(strTran(cNMCEP,"-",""),".",""),1,TAMSX3("US_CEP")[1])
						endIf
						if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_CGC"})) != 0
							aVetor[nPos,2] := cCGC
						endIf
						//conout("#### VETOR DE GRAVACAO CARREGADO - EXECUTANDO EXECAUTO TMKA260 #### - CNPJ - " + cCGC + " == "+ cTitWebSrv +" ObterCliente ")
						lMsErroAuto := .F.
						BEGIN TRANSACTION
							//Ordena Vetor conforme a ordem da Tabela
							aVetor :=     aClone(U_OrdAuto(aVetor))
							MSExecAuto({|x,y| TMKA260(x,y)},aVetor, 3)
							ConfirmSx8()
							If lMsErroAuto
								//conout("#### ERRO AO GRAVAR TMKA260(Disarm) #### - CNPJ - " + cCGC + " == "+ cTitWebSrv +" ObterCliente ")
								disarmTransaction()
							else
								//conout("#### SUCESSO !!! TMKA260 #### - CNPJ - " + cCGC + " == "+ cTitWebSrv +" ObterCliente ")
								////u_lfconout("Síntese 'ObterCliente' - CNPJ : "+cCGC+" Gravou na TMKA260.",1)
							Endif
						END TRANSACTION
					Next
					FreeObj(oXmlCli)
				endif
			else
				//conout("#### EXECUTANDO (U_LFProsp) JA  E PROSPECT  #### - CNPJ - " + cCGC )
			endif
		endif
	Next nKtd
return

User Function VldMrcs(oWSSNT,cNumCot)
	Local aAreaAT 	:= Getarea()
	Local aSZ7A		:= SZ7->(Getarea())
	Local aSZ8A		:= SZ8->(Getarea())
	Local cCdMarca 	:= ''

	if valtype(oHashMed) == "U"
		lfmsgalert( "Problemas ao carregar o Arquivo de MArcas (De-Para) ", cTitWebSrv + " - Validando as Marcas")
		return
	endif
	SZ8->(DBSETORDER(1))
	SZ8->(DbGotop())
	if SZ8->(dbseek(xFilial("SZ8") + cNumCot))
		While SZ8->(!EOF()) .and. (SZ8->Z8_FILIAL + SZ8->Z8_COD) == (xFilial("SZ8") + cNumCot)
			if !EMPTY(SZ8->Z8_PROD)   .AND. (SZ8->Z8_PRCUNIT>0  .or. !EMPTY(SZ8->Z8_ROBO))
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1") + SZ8->Z8_PROD))
				cB1MCODF := alltrim(SB1->B1_MCODF)
				cCodSin := SZ8->Z8_CODART
				cCdMarca:=''  // Var que irá receber o retorno do Get no HashMap
				oHashMed:Get(cB1MCODF,cCdMarca)
				if Empty(cCdMarca)  // AQUI FAZ O TRATAMENTO
					cNote:="Produto Medlive:" +alltrim(SZ8->Z8_PROD)+ ' ' + alltrim(SB1->B1_DESC) + CRLF + "Marca Medlive : " + cB1MCODF  + CRLF +  alltrim(fBuscaCPO("SA2",1,xFilial("SA2") + SB1->B1_MCODF,"A2_NREDUZ"))
					U_LFDPMMS(@oWSSNT,cNote,cB1MCODF)
				endIf
			endif
			SZ8->(dbSkip())
		enddo
	endif
	RestArea(aSZ7A)
	RestArea(aSZ8A)
	RestArea(aAreaAT)
return


static Function SpecialChar( cString )
	local nX     := 0
	local aChar  := {}
	default cString := ""
	if !empty( cString )
		aAdd( aChar, 129)
		aAdd( aChar, 141)
		aAdd( aChar, 143)
		aAdd( aChar, 144)
		aAdd( aChar, 157)
		for nX := 1 to len(aChar)
			cString := StrTran( cString, Chr( aChar[nX] ), "." )
		next
	endif
return cString


User Function SntOfr(cNumCot,oWSSNT)
	Local aTRB := GetArea()
	Local cNCotaI 	:='<Cotacao>' + xLF
	Local cNCotaF 	:='</Cotacao>'
	Local cNPrtsI 	:='<Produtos_Cotacao>' + xLF
	Local cNPrtsF 	:='</Produtos_Cotacao>' + xLF
	Local cNProdI 	:='<Produto_Cotacao>' + xLF
	Local cNProdF 	:='</Produto_Cotacao>' + xLF
	Local cNMrcsI 	:='<Marcas_Oferta>' + xLF
	Local cNMrcsF 	:='</Marcas_Oferta>' + xLF
	Local cNMrcaI  	:='<Marca_Oferta>' + xLF
	Local cNMrcaF  	:='</Marca_Oferta>' + xLF
	Local cXMLCota	:= ''
	Local cXmlStr 	:= ""
	LOCAL Z7OBS		:= ""
	local filsah	:=xfilial("SAH")
	Local cCond		:= ''
	Local lTemBug	:=.F.
	Local cAvsErr 	:= ''
	Local cNomeUs 	:= ''
	Local dDtaGrava := STRTRAN( FwTimeStamp(2), '-',' ')
	local lRobo:=isblind()   // execução por schedule
	u_lfconout("Execucao por "+if(lRobo, "SCHEDULE","APLICACAO"))
	// Local oHashMed	:= Nil
	// oHashMed	:= oWSSNT:oHaMDpM
	cNomeUs 	:= oWSSNT:cLogin
	DBSELECTAREA("SZ1")
	dbSetOrder(2)
	dbSeek(xFilial("SZ1") + SZ7->Z7_COND + SZ7->Z7_ORIGEM)
	if found()
		cCond := SZ1->Z1_CODPGTO
	endif
	cCond:= U_CPSINT(SZ7->Z7_COND,'S')
	Z7OBS:=alltrim(SZ7->Z7_OBS)
	//cXMLCota := '<?xml version="1.0"?>' + xLF
	cXMLCota += cNCotaI   // cNCotaI 	:='<Cotacao>'
	cXMLCota += lfTag("Tp_Movimento","I")
	cXMLCota += lfTag("Dt_Gravacao",dDtaGrava)
	cXMLCota += lfTag("Cd_Fornecedor",cNomeUs)
	cXMLCota += lfTag("Cd_Cotacao",'COT'+alltrim(SZ7->Z7_CODBION))
	if !(cCond=='')
		cXMLCota += lfTag("Cd_Condicao_Pagamento",cCond)
	endif
	cXMLCota +=lfTag("Nm_Usuario",cNomeUs)
	cXMLCota +=lfTag("Qt_Prz_Minimo_Entrega",cValToChar(SZ7->Z7_PRZENTR) )
	cXMLCota +=lfTag("Vl_Minimo_Pedido",alltrim(transform(SZ7->Z7_FATMIN, x3Picture("Z7_FATMIN"))))
	if !(len(alltrim(Z7OBS)) == 0 )
		cXMLCota +=lfTag("Ds_Observacao_Fornecedor",Z7OBS)
	endif
	cXMLCota +=lfTag("Sn_Permite_Alterar_Oferta",iif(SZ7->Z7_MNEGOC=='2',"NAO","SIM"))
	dbSelectArea("SZ8")
	DBSETORDER(1)
	if (dbseek(xFilial("SZ8") + cNumCot))
		cXMLCota +=cNPrtsI   //  cNPrtsI 	:='<Produtos_Cotacao>'
		While !EOF() .and. SZ8->Z8_FILIAL + SZ8->Z8_COD == xFilial("SZ8") + cNumCot
			// -- gera tags de produto
			IF lRobo .and. SZ8->Z8_ROBO<>'SIM'
				dbselectarea("SZ8")
				dbskip()
				LOOP
			endif
			if !EMPTY(SZ8->Z8_PROD)   .AND. SZ8->Z8_PRCUNIT>0
				dbselectarea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1") + SZ8->Z8_PROD)
				dbselectarea("SAH")  // embalagens
				dbsetorder(1)  // filial + unimed
				dbseek(filsah+sb1->b1_um)
				dbselectarea("SB1")
				// -- valida se for medicamento carregara em codigo_produto_fornecedor o codigo EAN
				_cCodEAN := SB1->B1_COD
				If !empty(SB1->B1_CODBAR)
					_cCodEAN := SB1->B1_CODBAR
				EndIf
				cDsMarca:=alltrim(fBuscaCPO("SA2",1,xFilial("SA2") + SB1->B1_MCODF,"A2_NREDUZ"))
				cCdMarca:='' // Var que irá receber o retorno do Get no HashMap
				oHashMed:Get(alltrim(SB1->B1_MCODF),cCdMarca)
				//	cCdMarca:=alltrim(U_STSMDP(SB1->B1_MCODF))
				if Empty(cCdMarca)
					lTemBug	:=.T.
					cAvsErr += 'Cod: '+alltrim(SZ8->Z8_PROD)+' sem de-para de marca, Cod. Marca Medlive: ' + SB1->B1_MCODF +'/'+cDsMarca+ CRLF
				endif
				if lRobo .and. Empty(cCdMarca)
					// quando por resposta automatica, nao envia produtos sem marca
					// instrucao do Cleiton  - 25/08/23
				else
					z8prodobs:=alltrim(MemoLine(SZ8->Z8_PRODOBS))
					cXMLCota +=cNProdI   // cNProdI 	:='<Produto_Cotacao>'
					cXMLCota += lfTag("Id_Produto_Sintese",alltrim(SZ8->Z8_CODART))
					cXMLCota += lfTag("Cd_Produto_Comprador",alltrim(SZ8->Z8_PRODBIO))
					cXMLCota +=cNMrcsI // cNMrcsI 	:='<Marcas_Oferta>'
					cXMLCota +=cNMrcaI // cNMrcaI  	:='<Marca_Oferta>'
					cXMLCota += lfTag("Id_Marca", cCdMarca)
					cXMLCota += lfTag("Ds_Marca",alltrim(fBuscaCPO("SA2",1,xFilial("SA2") + SB1->B1_MCODF,"A2_NREDUZ")) )
					// cXMLCota += lfTag("Ds_Classe","Manipulado")
					// cXMLCota += lfTag("Ds_NomeComercial",alltrim(sb1->b1_desc))
					cXMLCota += lfTag("Ds_Classe",'')
					cXMLCota += lfTag("Ds_NomeComercial",'')
					cXMLCota += lfTag("Qt_Embalagem",allTrim(STR(SB1->B1_QE)))
					cXMLCota += lfTag("Vl_Preco_Produto",alltrim(transform(SZ8->Z8_PRCUNIT,'@E 9999999.9999')))
					//cXMLCota += lfTag("Ds_Obs_Oferta_Fornecedor",alltrim(sb1->b1_desc)+if(empty(z8prodobs),"","|"+z8prodobs) )   // 270723 1423 - Assis
					cXMLCota += lfTag("Ds_Obs_Oferta_Fornecedor",alltrim(sb1->b1_desc)+"|"+z8prodobs)
					cXMLCota += lfTag("Cd_ProdutoERP",AllTrim(SB1->B1_COD))
					cXMLCota +=cNMrcaF  // cNMrcaF  	:='</Marca_Oferta>'
					cXMLCota +=cNMrcsF // cNMrcsF 	:='</Marcas_Oferta>'
					cXMLCota +=cNProdF  // cNProdF 	:='</Produto_Cotacao>'
				endif
			endIf
			dbselectarea("SZ8")
			dbSkip()
		enddo
		cXMLCota +=cNPrtsF   // cNPrtsF 	:='</Produtos_Cotacao>'
	endif
	cXMLCota += cNCotaF    //  cNCotaF 	:='</Cotacao>'
	cXmlStr:= cXMLCota
	if lTemBug
		cXmlStr:=''
		lfmsgalert(cAvsErr, cTitWebSrv+ " - Problemas " )
		if lRobo
			// envia email notificando falta de marca
			u_envmail("erp@medlive.com.br", "machado@leef.com.br; cmachado@medlive.com.br", "","","Produtos sem vinculacao de marca SINTESE",cAvsErr,"")
			//fonte em TCAD.PRW
		endif
	endif
	RestArea(aTRB)
return(cXmlStr)
//**********************************************************
static function lfTag(cChave,cValor)
	cChave:=alltrim(cvaltochar(cChave))
	cValor:=alltrim(cvaltochar(cValor))
return("<"+cChave+">"+cValor+"</"+cChave+">" + xLF)
//**********************************************************
User Function VLDWSS(oWSSNT)
	Local lRet :=.F.
	if  oWSSNT == NIL
		//conout("############## U_VLDWSS ######################")
		//conout("# Classe WSSinteseSVC - NEW - Starting -L33F #")
		oWSSNT := WSSinteseSVC():New()
		//conout("# NEW() - Initializado Ok !                  #")
		//conout("# CONECTA() ....                             #")
		oWSSNT:conecta(.T.)
		if !(oWSSNT:lIsConnect)
			//conout("# ERRO - CONECTA() Falou                     #")
			//conout("# " + oWSSNT:cErro)
			//conout("##############################################")
		else
			//conout("# CONECTA() OK!                              #")
			lRet := .T.
		endif
		//conout("##############################################")
	else
		nUltVld:= oWSSNT:cUltVldWS
		if (SECONDS() -  nUltVld) > 300
			oWSSNT:validaws()
			if (oWSSNT:lIsConnect)
				oWSSNT:cErro:=''
				lRet := .T.
			endif
			if !(empty(oWSSNT:cErro))
				lfmsgalert(oWSSNT:cErro, cTitWebSrv+ " - Problemas " )
			endif
		endif
	endif
	if !(lRet)
		FreeObj(oWSSNT)
	endif
Return(lRet)


//******************************************************************

User function SCHObtOC(aParam)
	local aTab    := {'SZ7','SZ8','SZ1','SZ9','SA1','SUA','SUB','SUS','SB1','SB5'}
	Local cSntSX5 := ''
	Local filsua := ''
	Local Filsz7  := ''
	LOCAL cAgora
	local cMenos2d
	Local cLock
	Private oWSSNT := Nil
	Private nTsVenc
	cLock:= "OOCSIN"+alltrim(aParam[1])+alltrim(aParam[2])
	If !LockByName(cLock,.F.,.F.)
		u_lfconout("Obter Ordem de Compra sintese ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
		return .t.
	endif
	// Assis em 28/11/23 16:50
	RpcClearEnv()
	RPCSetType(3)
	if !rpcSetEnv( aParam[1], aParam[2], , , "TMK", , aTab, , , , )
		u_lfconout("### ERROR ### SCHEDULE OC - ERRO NO RPCSETENV ")
		RpcClearEnv()
		UnLockByName(cLock, .F., .F.)
		RETURN .T.
	EndIf
	nTsVenc:=getmv("LF_TSVENC")
	cSntSX5 := U_Z1ORIGEM(cNomeB2Bws)
	//conout("####  INICIO  OBTER  ORDEM DE COMPRA PARA A COTACAO   #### - " + cTitWebSrv + " Obtendo Ord. Compra  " )
	cAgora  :=u_TSDTVEN(date()  , time(), nTsVenc )
	cMenos2d:=u_TSDTVEN(date()-3, time(), nTsVenc )
	filsua := xfilial("SUA")
	Filsz7  := xfilial("SZ7")
	cQuery := " SELECT  UA_FILIAL,UA_NUM, UA_CODBION "
	cQuery += " FROM " + RetSQLName("SUA") + " SUA (NOLOCK) "
	cQuery += " INNER JOIN " + RetSQLName( "SZ7" ) + " SZ7  (NOLOCK)  ON (Z7_FILIAL=UA_FILIAL AND Z7_CODBION = UA_CODBION AND  Z7_STATUS = '4'"
	cQuery += " AND SZ7.D_E_L_E_T_  <> '*' AND Z7_TSVENC>='"+cMenos2d+"' AND Z7_TSVENC<='"+cAgora+"')"
	cQuery += " AND SUA.D_E_L_E_T_ <> '*' "
	cQuery += " AND UA_FILIAL = '" + filsua + "' "
	cQuery += " AND UA_MORIGEM = '"+cSntSX5+"' "
	cQuery += " AND UA_PEDINT = '' "
	cQuery += " ORDER BY UA_NUM"
	//conout(cQuery)
	TCQUERY cQuery ALIAS "TRB" NEW
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	do while TRB->(!eof())
		cCota := alltrim(TRB->UA_CODBION)
		u_LFconout("#### BUSCANDO ORDEM DE COMPRA PARA A COTACAO ("+cCota+") !  #### - " + cTitWebSrv + " Obtendo Ord. Compra")
		U_SINTECF(cCota,@oWSSNT)
		TRB->(DbSkip())
	enddo
	TRB->(dbCloseArea())
	u_lfconout("####  FINALIZADO  OBTER  ORDEM DE COMPRA PARA A COTACAO   #### - " + cTitWebSrv + " Obtendo Ord. Compra")
	FreeObj(oWSSNT)
	oWSSNT := Nil
	RpcClearEnv()
	UnLockByName(cLock, .F., .F.)
return





Function U_SINTECF(pnCota,oWSSNT)
	Local nStatus  := 0
	Local cXml     := ""
	Local aRet := {}
	Local OldFmt
	Default oWSSNT     := Nil
	Private cDtDe
	Private cDtAte
	Private cHRDe
	Private cHRAte
	Private cMsg     := ""
	Private oXml     := Nil
	Private filsua   :=""
	Private filsub   :=""
	Private filsz7   :=""
	Private erros    :=0
	Private lJob     := isBlind()
	OldFmt := Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
	filsua := xfilial("SUA")
	filsub := xfilial("SUB")
	filsz7 := xfilial("SZ7")
	cCodCot:= pnCota
	//------------------------------
	//u_lfconout(,2)  // inicia log para download de confirmações
	//u_lfconout("INICIO DA ATUALIZACAO CCN COM COTACOES APROVADAS SINTESE")
	if lJob
		//u_lfconout("PROCESSAMENTO POR SCHEDULE")
	else
		//u_lfconout("EXECUTADO POR USUARIO "+retcodusr()+"-"+UsrRetName(retcodusr())+" Cotacao: "+cCodCot)
	endif
	if U_VLDWSS(@oWSSNT)
		cCodCot:=iif(upper(left(cCodCot,3)) == 'COT',alltrim(cCodCot), 'COT'+alltrim(cCodCot))
		oWSSNT:cNCota :=  cCodCot
		if lJob
			oWSSNT:ObterTodasOrdensDeCompra(cCodCot)
		else
			Processa({|| oWSSNT:ObterTodasOrdensDeCompra(cCodCot) },"WebServer: Buscando Ordem de Compra, cotação :"+cCodCot)
		endif
		nStatus := oWSSNT:nErro
		cMsg    := oWSSNT:creturn
		if nStatus< 0
			cMsg :=oWSSNT:cErro
			//u_lfconout("ERRO : "+cMsg)
		elseif nStatus== 0
			lfmsgalert( cMsg  + CRLF + 'Cotação : '  + cCodCot, cTitWebSrv + " - ObterOrdensDeCompra")
			//u_lfconout("ALERTA  : "+cMsg)
		elseif nStatus > 0
			cXml  := oWSSNT:cReturn
			aRet:={}
			if !(lJob)
				Processa({|| @aRet:=GRVCONF(cXml,'S',@oWSSNT) }," Trabalhando os dados retornados, cotação :"+cCodCot)
			else
				aRet:=GRVCONF(cXml,'S',@oWSSNT)
			endif
			cMsg:=aRet[2]
			if aRet[1] > 0
				//conout("#### SUCESSO  #### - COTACAO - " + cCodCot + " == "+ cTitWebSrv +" ObterOrdensDeCompra " + CRLF  +cMsg)
				if !(lJob)
					lfmsgalert(cMsg, cTitWebSrv + " - ObterOrdensDeCompra")
				endif
			else
				//conout("#### ERRO  #### - COTACAO - " + cCodCot + " == "+ cTitWebSrv +" ObterOrdensDeCompra "+ CRLF  +cMsg)
				if !(lJob)
					lfmsgalert(cMsg, cTitWebSrv + " - ObterOrdensDeCompra")
				endif
			endif
			if !(Empty(oWSSNT:cNOrCo))
				//conout("#### INFORMANDO RESGATE #### - COTACAO - " + cCodCot + " == "+ cTitWebSrv +" ObterOrdensDeCompra ")
				oWSSNT:InfResgtOC(oWSSNT:cNOrCo)
			endif
		endif
	endif
	//u_lfconout("FIM DA ATUALIZACAO CCN COM COTACOES APROVADAS PELA SINTESE")
	//u_lfconout(,0) // desliga log de processo
	Set(_SET_DATEFORMAT, OldFmt)
return

Function U_SINTEIR(cCodCot, cOrdCom)
	// Envia Informação de Resgate cotações aprovadas em CCN
	// Leef - Assis - 25/04/2023
	Local aASUA:= getarea()
	local cTitJan:=cTitWebSrv + " - Informar Resgate O.C."
	Private oWSSNT     := Nil
	if U_VLDWSS(@oWSSNT)
		cCodCot:=iif(upper(left(cCodCot,3)) == 'COT',alltrim(cCodCot), 'COT'+alltrim(cCodCot))
		oWSSNT:cNCota :=  cCodCot
		oWSSNT:cNOrCo :=  cOrdCom
		if !(Empty(oWSSNT:cNOrCo))
			if FWAlertYesNo("A Cotação '"+oWSSNT:cNCota+"' / Ordem de Compra '"+oWSSNT:cNOrCo+"'." + CRLF + "Enviar agora a 'INFORMAÇÃO DE RESGATE DA ORDEM DE COMPRA' ?" + CRLF + "(Cuidado ao Informar o Resgate, isto confirma que a cotação será faturada.)", cTitJan)
				oWSSNT:InfResgtOC(oWSSNT:cNOrCo)
				nErro:=oWSSNT:nErro
				if nErro >0
					lfmsgalert(oWSSNT:cReturn, cTitJan)
				elseif 	nErro <=0
					lfmsgalert(oWSSNT:cErro, cTitJan)
				endif
			endif
		endif
	endif
	REstarea(aASUA)
return

static function GRVCONF(pXml, cZ7Origem, oWSSNT)  // Trata o XML de Retorno do ObterOrdemdeCompras
	local oXmlOC
	local aMedOCs     					:= {}
	Local nCot      					:= 0
	Local nIte      					:= 0
	Local aItApv    					:= {}
	local UABIOCONF 					:= ""
	local cubprdcli 					:= ""
	local cubcotcli 					:= ""
	local nTamPdCli 					:= 0
	local cObsCota  					:= ""
	local cNewObs   					:= ""
	Local nCont     					:= 0
	Local nRet 							:= 0
	local nPrdOc 						:= 0
	Local nTp_Movimento					:= 0
	Local nDt_Gravacao					:= 0
	Local nCd_Comprador					:= 0
	Local nCd_Fornecedor				:= 0
	Local nCd_Condicao_Pagamento		:= 0
	Local nCd_Cotacao					:= 0
	Local nCd_Ordem_Compra				:= 0
	Local nDt_Ordem_Compra				:= 0
	Local nHr_Ordem_Compra				:= 0
	Local nDt_Previsao_Entrega			:= 0
	Local nStatus_OrdemCompra			:= 0
	Local nTp_Situacao					:= 0
	Local nNm_Aprovador				  	:= 0
	Local nTp_Frete					    := 0
	Local nTp_Logradouro				:= 0
	Local nNm_Logra						:= 0
	Local nDs_Complemento_Logradouro	:= 0
	Local nNm_Bairro					:= 0
	Local nNm_Cidade					:= 0
	Local nId_Unidade_Federativa		:= 0
	Local nNr_Cep						:= 0
	Local nNm_Comprador			    	:= 0
	Local nNr_Tel_Comprador	     		:= 0
	Local nDs_Email_Comprador			:= 0
	Local nDs_ObsV						:= 0
	Local nProdutosOC	    			:= 0
	Local nTelOC	        			:= 0
	Local nTp_Telefone					:= 0
	Local nNr_Telefone					:= 0
	Local nNr_Ramal   					:= 0
	Local cMsgFGnSt 					:= ''
	Private aLOrdC
	Private aLTel
	Private aLPrdC
	default cZ7Origem:="?"
	//
	nTamCtCli :=tamsx3('UB_COTCLI')[1]
	nTamPdCli :=tamsx3('UB_PRDCLI')[1]
	//
//###################################
	oXmlOC := TXMLManager():New()
	if !oXmlOC:Parse( pXml )
		pXml := STRTRAN(pXml, '"UTF-8"', '"ISO-8859-1"')
		if !oXmlOC:Parse( pXml )
			// lfmsgalert("Erro Parse de memoria Leitura da cotação... Saindo  ", cTitWebSrv+ " - Obter Cotação")
			cMsgFGnSt:=cTitWebSrv+ " - Obter Cotação <Erro Parse de memoria Leitura da cotação...>" + CRLF
			return({nRet,cMsgFGnSt})
		endif
	endif
	aMedOCs:={}
	aChildren := oXmlOC:XPathGetChildArray( "/Ordens_Compra" )
	For nCot:=1 to Len(aChildren)
		aOCs:= oXmlOC:XPathGetChildArray( aChildren[nCot,2] )
		//if nCot:=1
		nTp_Movimento				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Tp_Movimento'} )
		nDt_Gravacao				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Dt_Gravacao'} )
		nCd_Comprador				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Cd_Comprador'} )
		nCd_Fornecedor				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Cd_Fornecedor'} )
		nCd_Condicao_Pagamento		:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Cd_Condicao_Pagamento'} )
		nCd_Cotacao					:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Cd_Cotacao'} )
		nCd_Ordem_Compra			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Cd_Ordem_Compra'} )
		nDt_Ordem_Compra			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Dt_Ordem_Compra'} )
		nHr_Ordem_Compra			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Hr_Ordem_Compra'} )
		nDt_Previsao_Entrega		:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Dt_Previsao_Entrega'} )
		nStatus_OrdemCompra			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Status_OrdemCompra'} )
		nTp_Situacao				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Tp_Situacao'} )
		nNm_Aprovador				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nm_Aprovador'} )
		nTp_Frete					:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Tp_Frete'} )
		nTp_Logradouro				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Tp_Logradouro'} )
		nNm_Logra					:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nm_Logradouro'} )
		nDs_Complemento_Logradouro	:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Ds_Complemento_Logradouro'} )
		nNm_Bairro					:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nm_Bairro'} )
		nNm_Cidade					:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nm_Cidade'} )
		nId_Unidade_Federativa		:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Id_Unidade_Federativa'} )
		nNr_Cep						:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nr_Cep'} )
		nNm_Comprador				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nm_Comprador'} )
		nNr_Tel_Comprador			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Nr_Tel_Comprador'} )
		nDs_Email_Comprador			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Ds_Email_Comprador'} )
		nDs_ObsV				:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Ds_Observacao'} )
		nProdutosOC	    			:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Produtos_Ordem_Compra'} )
		nTelOC						:= ASCAN(aOCs, {|x|     alltrim(x[1]) == 'Telefones_Ordem_Compra'} )
		// endif
		xCTp_Movimento           	:=   iif(nTp_Movimento               > 0 , aOCs[nTp_Movimento,3]                           , '' )
		xCDt_Gravacao           	:=   iif(nDt_Gravacao                > 0 , aOCs[nDt_Gravacao,3]                            , '' )
		xCCd_Comprador           	:=   iif(nCd_Comprador               > 0 , aOCs[nCd_Comprador,3]                           , '' )
		xCCd_Fornecedor          	:=   iif(nCd_Fornecedor              > 0 , aOCs[nCd_Fornecedor,3]                          , '' )
		xCCd_Condicao_Pagamento     :=   iif(nCd_Condicao_Pagamento      > 0 , aOCs[nCd_Condicao_Pagamento,3]                  , '' )
		xCCd_Cotacao           		:=   iif(nCd_Cotacao                 > 0 , aOCs[nCd_Cotacao,3]                             , '' )
		xCCd_Cotacao           		:=   STRTRAN( xCCd_Cotacao, 'COT', '')
		xCCd_Ordem_Compra           :=   iif(nCd_Ordem_Compra            > 0 , aOCs[nCd_Ordem_Compra,3]                        , '' )
		xCDt_Ordem_Compra           :=   iif(nDt_Ordem_Compra            > 0 , aOCs[nDt_Ordem_Compra,3]                        , '' )
		xCHr_Ordem_Compra           :=   iif(nHr_Ordem_Compra            > 0 , aOCs[nHr_Ordem_Compra,3]                        , '' )
		xCDt_Previsao_Entrega       :=   iif(nDt_Previsao_Entrega        > 0 , aOCs[nDt_Previsao_Entrega,3]                    , '' )
		xCStatus_OrdemCompra        :=   iif(nStatus_OrdemCompra         > 0 , aOCs[nStatus_OrdemCompra,3]                     , '' )
		xCTp_Situacao           	:=   iif(nTp_Situacao                > 0 , aOCs[nTp_Situacao,3]                            , '' )
		xCNm_Aprovador           	:=   iif(nNm_Aprovador               > 0 , aOCs[nNm_Aprovador,3]                           , '' )
		xCTp_Frete         			:=   iif(nTp_Frete                   > 0 , aOCs[nTp_Frete,3]                               , '' )
		xCTp_Logradouro           	:=   iif(nTp_Logradouro              > 0 , aOCs[nTp_Logradouro,3]                          , '' )
		xCNm_Logradouro         	:=   iif(nNm_Logra              > 0 , aOCs[nNm_Logra,3]                          , '' )
		xCDs_Complemento_Logradouro :=   iif(nDs_Complemento_Logradouro  > 0 , aOCs[nDs_Complemento_Logradouro,3]              , '' )
		xCNm_Bairro           		:=   iif(nNm_Bairro                  > 0 , aOCs[nNm_Bairro,3]                              , '' )
		xCNm_Cidade           		:=   iif(nNm_Cidade                  > 0 , aOCs[nNm_Cidade,3]                              , '' )
		xCId_Unidade_Federativa 	:=   iif(nId_Unidade_Federativa      > 0 , aOCs[nId_Unidade_Federativa,3]                  , '' )
		xCNr_Cep           			:=   iif(nNr_Cep                     > 0 , aOCs[nNr_Cep,3]                                 , '' )
		xCNm_Comprador          	:=   iif(nNm_Comprador               > 0 , aOCs[nNm_Comprador,3]                           , '' )
		xCNr_Tel_Comprador      	:=   iif(nNr_Tel_Comprador           > 0 , aOCs[nNr_Tel_Comprador,3]                       , '' )
		xCDs_Email_Comprador    	:=   iif(nDs_Email_Comprador         > 0 , aOCs[nDs_Email_Comprador,3]                     , '' )
		xDs_Observacao				:=   iif(nDs_ObsV              	     > 0 , aOCs[nDs_ObsV,3]                                ,  '' )


		aPrdOC 						:=   iif(nProdutosOC                 > 0 , oXmlOC:XPathGetChildArray( aOCs[nProdutosOC,2]) , {} )
		aTelOC 						:=   iif(nTelOC                 > 0 , oXmlOC:XPathGetChildArray( aOCs[nTelOC,2]) , {} )

		aMedTlOC:={}     //array do telefones da cotação
		aMedPDOC := {}   // array dositens da cotação

		// #### PROCESSANDO TELEFONES
		For nTelOC:= 1 to len(aTelOC)
			aMedTelOC := oXmlOC:XPathGetChildArray( aTelOC[nTelOC,2])
			// Poderia fazedr um laço e pegar a posicao 1 (nome do campo) e a posicao 3 (conteudo do campo)
//			if nTelOC == 1
			nTp_Telefone := ASCAN(aMedTelOC, {|x|     Upper(alltrim(x[1])) == Upper('Tp_Telefone')} )
			nNr_Telefone := ASCAN(aMedTelOC, {|x|     Upper(alltrim(x[1])) == Upper('Nr_Telefone')} )
			nNr_Ramal    := ASCAN(aMedTelOC, {|x|     Upper(alltrim(x[1])) == Upper('Nr_Ramal')} )
//			endif
			xTp_Telefone      := iif(nTp_Telefone  > 0 , aMedTelOC[nTp_Telefone ,3 ] , ' ')
			xNr_Telefone      := iif(nNr_Telefone  > 0 , aMedTelOC[nNr_Telefone ,3 ] , ' ')
			xNr_Ramal         := iif(nNr_Ramal     > 0 , aMedTelOC[nNr_Ramal    ,3 ] , ' ')
			aadd(aMedTlOC,{xTp_Telefone,xNr_Telefone,xNr_Ramal})
		Next
		// ### PROCESSANDO PRODUTOS
		For nPrdOc:= 1 to len(aPrdOC)
			aMLPrdOc := oXmlOC:XPathGetChildArray( aPrdOC[nPrdOc,2])// Poderia fazedr um laço e pegar a posicao 1 (nome do campo) e a posicao 3 (conteudo do campo)
// 			if nPrdOc == 1  retirado em 22/05/23
			nId_Prod_Sintese          := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Id_Produto_Sintese')} )
			nCd_Prod_Comprador        := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Cd_Produto_Comprador')} )
			nDs_Prod_Comprador        := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Ds_Produto_Comprador')} )
			nDs_Unidade_Compra        := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Ds_Unidade_Compra')} )
			nId_Sintese               := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Id_Sintese')} )
			nId_Marca                 := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Id_Marca')} )
			nDs_Marca                 := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Ds_Marca')} )
			nQt_Embalagem             := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Qt_Embalagem')} )
			nQt_Prod                  := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Qt_Produto')} )
			nVl_Preco_Prod            := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Vl_Preco_Produto')} )
			nDs_ObsV_Prod       	  := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Ds_Observacao_Produto')} )
			nCd_ProdERP               := ASCAN(aMLPrdOc, {|x|     Upper(alltrim(x[1])) == Upper('Cd_ProdutoERP')} )
//			endif  Retirado, as vezes tem campos que não vem , as posições mudam.... :( 
			nDimi:=0
			xId_Prod_Sintese          := iif(nId_Prod_Sintese    > 0 , aMLPrdOc[ nId_Prod_Sintese    ,3] , ' ')
			xCd_Prod_Comprador        := iif(nCd_Prod_Comprador  > 0 , aMLPrdOc[ nCd_Prod_Comprador  ,3] , ' ')
			xDs_Prod_Comprador        := iif(nDs_Prod_Comprador  > 0 , aMLPrdOc[ nDs_Prod_Comprador  ,3] , ' ')
			xDs_Unidade_Compra        := iif(nDs_Unidade_Compra  > 0 , aMLPrdOc[ nDs_Unidade_Compra  ,3] , ' ')
			xId_Sintese               := iif(nId_Sintese         > 0 , aMLPrdOc[ nId_Sintese         ,3] , ' ')
			xId_Marca                 := iif(nId_Marca           > 0 , aMLPrdOc[ nId_Marca           ,3] , ' ')
			xDs_Marca                 := iif(nDs_Marca           > 0 , aMLPrdOc[ nDs_Marca           ,3] , ' ')
			xQt_Embalagem             := iif(nQt_Embalagem       > 0 , aMLPrdOc[ nQt_Embalagem       ,3] , ' ')
			xQt_Prod                  := iif(nQt_Prod            > 0 , aMLPrdOc[ nQt_Prod            ,3] , ' ')
			xVl_Preco_Prod            := iif(nVl_Preco_Prod      > 0 , aMLPrdOc[ nVl_Preco_Prod      ,3] , ' ')
			nDs_Obs_Prod              := iif(nDs_ObsV_Prod       > 0 , aMLPrdOc[ nDs_ObsV_Prod       ,3] , ' ')
			if nDs_ObsV_Prod == 0
			else
			endif
			xCd_ProdERP               := iif(nCd_ProdERP         > 0 , aMLPrdOc[ nCd_ProdERP         ,3] , ' ')
			aadd(aMedPDOC ,{xId_Prod_Sintese,xCd_Prod_Comprador,xDs_Prod_Comprador,xDs_Unidade_Compra,xId_Sintese,xId_Marca,xDs_Marca,xQt_Embalagem,xQt_Prod,xVl_Preco_Prod,nDs_Obs_Prod,xCd_ProdERP})
		Next
		//  ###  ARRAY CONM A COTACAO (TELEFONES  array no penultimo posicaoda array da cotação)  (PRODUTOS array na ultima posicao da Array da Cotação  )
		AADD(aMedOCs,;
			{xCTp_Movimento,;
			xCDt_Gravacao,;
			xCCd_Comprador,;
			xCCd_Fornecedor,;
			xCCd_Condicao_Pagamento,;
			xCCd_Cotacao,;
			xCCd_Ordem_Compra,;
			xCDt_Ordem_Compra,;
			xCHr_Ordem_Compra,;
			xCDt_Previsao_Entrega,;
			xCStatus_OrdemCompra,;
			xCTp_Situacao,;
			xCNm_Aprovador,;
			xCTp_Frete,;
			xCTp_Logradouro,;
			xCNm_Logradouro,;
			xCDs_Complemento_Logradouro,;
			xCNm_Bairro,;
			xCNm_Cidade,;
			xCId_Unidade_Federativa,;
			xCNr_Cep,;
			xCNm_Comprador,;
			xCNr_Tel_Comprador,;
			xCDs_Email_Comprador,;
			xDs_Observacao,;
			aMedTlOC,;
			aMedPDOC })
	Next
	FREEOBJ( oXmlOC )
	////u_lfconout(str(len(aMedOCs),6,0)+" Confirmacoes Baixadas Origem : "+cZ7Origem)
	//######################################
	For nCot:= 1 to len(aMedOCs)
		cubcotcli:=""
		cNewObs  :=""
		aLOrdC := aMedOCs[nCot]  // Array com a cotação toda
		aLTel  := aLOrdC[(len(aLOrdC)-1)]
		aLPrdC := aLOrdC[len(aLOrdC)]
		cubcotcli:= PADR(aMedOCs[nCot,nCd_Cotacao],nTamCtCli)
		SZ7->(DbSetOrder(3))
		SZ7->(DbSeek(filsz7+cubcotcli))
		SUA->(DbOrderNickName('CODBION'))  // codbion
		if !(SUA->(dbSeek(filsua + cubcotcli)))
			////u_lfconout(cZ7Origem+" "+cubcotcli+" cotação nao está no CCN - loop")
			loop
		endif
		if (alltrim(SUA->(UA_PEDINT)) == aMedOCs[nCot,nCd_Ordem_Compra])
			cMsgFGnSt+="Cotação : COT"+ cubcotcli+", já está com a Ordem de Compra "+aMedOCs[nCot,nCd_Ordem_Compra]+CRLF
			nRet:= 1
		elseif 	len(alltrim(SUA->(UA_PEDINT))) > 0
			cMsgFGnSt+="Cotação : COT"+ cubcotcli+", recebendo de OC "+aMedOCs[nCot,nCd_Ordem_Compra]+", mas já tem a OC: "+alltrim(SUA->(UA_PEDINT))+ CRLF
			nRet:= 1
		elseif 	(alltrim(SUA->(UA_PEDINT)) <> aMedOCs[nCot,nCd_Ordem_Compra])
			cMsgFGnSt+="Cotação : COT"+ cubcotcli+", recebendo Nova Ordem de Compra  "+aMedOCs[nCot,nCd_Ordem_Compra]+", "+alltrim(SUA->(UA_PEDINT))+ CRLF
			nRet:= 1
		endif
		////u_lfconout(cZ7Origem+" Processando Cotacao : "+cubcotcli)
		cNewObs:=alltrim(aMedOCs[nCot,nDs_ObsV])
		cObsCota:= alltrim(MSMM(SUA->UA_CODOBS))
		aItApv  := aLPrdC
		UABIOCONF:=""
		if len(aItApv)==0
			////u_lfconout(" aItApv tamanho ZERO")
			cMsgFGnSt+="Cotação : COT"+ cubcotcli+", Sem Itens " + CRLF
		endif
		For nIte:= 1 to len(aItApv)
			cubprdcli:=padr(aItApv[nIte,2], nTamPdCli)
			dbselectarea("SUB")
			DbOrderNickName('COTCLI')    // UB_FILIAL+UB_COTCLI+UB_PRDCLI = numcto bionexo + codprd bionexo
			Dbseek(filsub+cubcotcli+cubprdcli)
			if found()
				if empty(SUB->UB_PEDINT)// evita tratamento duplo.
					reclock("SUB",.F.)
					SUB->UB_PEDINT :=aMedOCs[nCot,nCd_Ordem_Compra]
					SUB->UB_BIOCONF:=aMedOCs[nCot,nDt_Ordem_Compra]+aMedOCs[nCot,nHr_Ordem_Compra]
					msunlock()
					////u_lfconout(cZ7Origem+" "+cubcotcli+" PrdCli "+cubprdcli+" Confirmado na SUB")
					if empty(SUB->UB_NUMPV) // se ja tem pedido nao atualiza SUA posteriormente
						UABIOCONF:=aMedOCs[nCot,nDt_Ordem_Compra]+aMedOCs[nCot,nHr_Ordem_Compra]
					ENDIF
					nCont:=nCont+1
					nRet:= 1
				endif
			else
				////u_lfconout(cZ7Origem+" "+cubcotcli+" PrdCli "+cubprdcli+" Nao encontrado na SUB.")
				cMsgFGnSt+=cTitWebSrv+" "+cubcotcli+" PrdCli "+cubprdcli+" Nao encontrado na SUB." + CRLF
			endif
		next
		if nRet == 1
			if RecLock("SZ7",.F.)
				SZ7->Z7_HRRESP := 'OC'
				MsUnlock()
			endif
		endif
		// nIte
		if !empty(UABIOCONF)
			uacodobs:=""
			if !empty(cNewObs)
				cObsCota:=alltrim(cObsCota)+" "+alltrim(cNewObs)
				uacodobs:=MSMM(SUA->UA_CODOBS,35,,cObsCota,1,,,"SUA","UA_CODOBS")
			endif
			dbselectarea("SUA")
			reclock("SUA",.f.)
			sua->UA_BIOCONF	:= UABIOCONF
			sua->UA_PEDINT 	:= aMedOCs[nCot,nCd_Ordem_Compra]
			oWSSNT:cNOrCo 	:= aMedOCs[nCot,nCd_Ordem_Compra]
			if !empty(uacodobs)
				sua->ua_codobs:=uacodobs
			endif
			msunlock()
			////u_lfconout(cZ7Origem+" "+cubcotcli+" Confirmada da SUA")
			cMsgFGnSt+=cTitWebSrv+" "+cubcotcli+" Confirmada da SUA" + CRLF
		endif
		if RecLock("SZ7",.F.)
			SZ7->Z7_HRRESP := 'OC'
			MsUnlock()
		endif
	Next // nCot
	////u_lfconout(str(nCont,6,0)+" Itens Liberados.")
	cMsgFGnSt+=cTitWebSrv+" Com "+str(nCont,6,0)+" Itens Liberados." + CRLF
	if nCont == 0
		nRet := -1
	endif
	////u_lfconout()
return({nRet,cMsgFGnSt})









/// User Function zAlert()
/// 	lfmsgalert("Mensagem de erro", "Título lfmsgalert")
/// 	FWAlertExitPage("Mensagem de navegação de página", "Título FWAlertExitPage")
/// 	FWAlertHelp("Mensagem do problema", "Mensagem da solução - FWAlertHelp")
/// 	FWAlertInfo("Mensagem informativa", "Título FWAlertInfo")
/// 	FWAlertNoYes("Mensagem de pergunta Não / Sim", "Título FWAlertNoYes")
/// 	lfmsgalert("Mensagem de sucesso", "Título lfmsgalert")
/// 	lfmsgalert("Mensagem de aviso", "Título lfmsgalert")
/// 	FWAlertYesNo("Mensagem de pergunta Sim / Não", "Título FWAlertYesNo")
/// Return



Function U_GtCccn(cCnpj)
	Local aAreaSF := getarea()
	Local cVarRet := ''
	default cCnpj := ''
	if empty(cCnpj)
		Return(cVarRet)
	endif
	dbSelectArea("SA1")
	dbSetOrder(3)
	if ! DBSeek( xFilial("SA1")+ allTrim(cCnpj))
		dbselectarea("SUS")   // CH 52426 MACHADO 12/03/21 - forca posicionamento e validacao do prospect
		dbsetorder(4)         // filial+cgc
		if (dbseek(xFilial("SUS")+cCnpj))
			cVarRet := SUS->US_NOME
		endif
	else
		cVarRet := SA1->A1_NOME
	endif
	restarea(aAreaSF)
return(cVarRet)


Static Function XMLSerialize(cXML)
	Local cError   As Character // ERROS DURANTE A CONVERSÃO
	Local cWarning As Character // AVISOS DURANTE A CONVERSÃO
	// INICIALIZAÇÃO DE VARIÁVEIS
	cError   := ''
	cWarning := ''
	// REMOVE SALTOS DE LINHA
	cXML := NoAcento2(cXML)
	cXML := StrTran(cXML, Chr(10), space(0))
	cXML := StrTran(cXML, Chr(13), space(0))
	// REMOVE ESPAÇOS EM BRANCO
	While (At(">.", cXML) > 0)
		cXML := StrTran(cXML, ">.", ">")
	End
	While (At(".<", cXML) > 0)
		cXML := StrTran(cXML, ".<", "<")
	End
	While (At(" </", cXML) > 0)
		cXML := StrTran(cXML, ".</", "</")
	End
	// CANONIZA O XML
	// cXML := XMLC14N(cXML, space(0), @cError, @cWarning)
Return (cXML)



Function U_LFLeFile(cArqWPath)
	Local oFile As Object
	Local cXML  As Character
	cXML  := space(0)
	oFile := FwFileReader():New(cArqWPath) // CAMINHO ABAIXO DO ROOTPATH
	If (oFile:Open())
		cXML := oFile:FullRead()
	Else
		lfmsgalert("Couldn't find/open file: " +cArqWPath, "Leef - Functions - LFLeFile")
	EndIf
	oFile:Close()
	FREEOBJ( oFile )
	oFile := Nil
	cXML := XMLSerialize(cXML)
return(cXML)


STATIC FUNCTION NoAcento2(cString)
	Local cChar := ""
	Local nX := 0
	Local nY := 0
	Local cVogal := "aeiouAEIOU"
	Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
	Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
	Local cTrema := "äëïöü"+"ÄËÏÖÜ"
	Local cCrase := "àèìòù"+"ÀÈÌÒÙ"
	Local cTio := "ãõÃÕ"
	Local cCecid := "çÇ"
	Local cMaior := "&gt;"
	Local cMenor := "&lt;"
	For nX:= 1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
			nY:= At(cChar,cAgudo)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCircu)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTrema)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCrase)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTio)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
			EndIf
			nY:= At(cChar,cCecid)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("cC",nY,1))
			EndIf
		Endif
	Next
	While (cMaior$ cString)
		cString := StrTran(cString, cMaior,'>')
	End
	While (cMenor$ cString)
		cString := StrTran(cString, cMenor,'<')
	End

	cString := StrTran( cString, CRLF, "" )
	For nX:=1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		If (Asc(cChar) < 32 .Or. Asc(cChar) > 123) .and. !cChar $ '|'
			cString:=StrTran(cString,cChar,'.')
		Endif
	Next nX
//Especifico Adoro devido a erro XML não solucionado versao 3.10
//	cString := StrTran(cString,"&","e")
Return(cString)




Function U_CPSINT(cCondML,cPortal)
	local nPos := 0
	local cVarRet := ''
	Local aCond:= {}
	Default cPortal := 'S'
	aadd(aCond,{'005','1'})
	aadd(aCond,{'030','3'})
	aadd(aCond,{'345','4'})
	aadd(aCond,{'360','5'})
	aadd(aCond,{'309','6'})
	aadd(aCond,{'734','8'})
	aadd(aCond,{'11','10'})
	aadd(aCond,{'302','11'})
	aadd(aCond,{'079','12'})
	aadd(aCond,{'307','16'})
	aadd(aCond,{'035','17'})
	aadd(aCond,{'068','18'})
	aadd(aCond,{'008','20'})
	aadd(aCond,{'007','22'})
	aadd(aCond,{'014','23'})
	aadd(aCond,{'021','24'})
	aadd(aCond,{'342','27'})
	aadd(aCond,{'68','28'})
	aadd(aCond,{'091','30'})
	aadd(aCond,{'347','33'})
	aadd(aCond,{'10','34'})
	aadd(aCond,{'004','35'})
	aadd(aCond,{'112','36'})
	aadd(aCond,{'072','41'})
	aadd(aCond,{'025','52'})
	aadd(aCond,{'24','55'})
	aadd(aCond,{'12','58'})
	aadd(aCond,{'019','72'})
	aadd(aCond,{'106','123'})
	aadd(aCond,{'028','130'})
	aadd(aCond,{'012','168'})
	aadd(aCond,{'017','196'})
	aadd(aCond,{'092','471'})
	aadd(aCond,{'011','537'})
	aadd(aCond,{'023','582'})
	if cPortal == 'S'
		if (nPos:= aScan(aCond,{|x| AllTrim(x[1]) == alltrim(cCondML)})) != 0
			cVarRet := aCond[nPos,2]
		endif
	else
		if (nPos:= aScan(aCond,{|x| AllTrim(x[2]) == alltrim(cCondML)})) != 0
			cVarRet := aCond[nPos,1]
		endif
	endif
	if isblind()
		if nPos == 0
			conout("$@$@$@  FONTE FSGETCOT.prw - função U_CPSINT - NÂO ENCONTRADA A CONDIÇÃO DE PAGAMENTO cCondML="+cCondML+" ,cPortal="+cPortal+" E cVarRet = "+cVarRet+"##")
		endif
	endif
return(cVarRet)


//******************************************
static function lfmsgalert(cMens, cTit)
	default cTit:=""
	if !empty(cTit)
		u_lfconout(cTit)
	endif
	u_lfconout(cMens)
	if !isblind()
		cTit:="ATENCAO"
		msgalert(cMens, cTit)
	endif
return
//******************************************





// User Function F114299()
// Local oProcess
// oProcess := MsNewProcess():New({|lEnd| T114299(@oProcess, @lEnd) },"Teste MsNewProcess","Lendo Registros do Pedido de Vendas",.T.) 
// oProcess:Activate()
// 
// oProcess:SetRegua1(nCountC5)
// oProcess:IncRegua1("Lendo Pedido de Venda:" + SC5->C5_NUM)             	
// oProcess:SetRegua2(nCountC6)	
// oProcess:IncRegua2("Pedido: "+SC5->C5_NUM+" - Item: "+SC6->C6_ITEM)
