#include 'protheus.ch'
#include 'parmtype.ch'

#DEFINE	CAB_ACNPJ	01
#DEFINE	CAB_FCNPJ	02
#DEFINE	CAB_FORNE	03
#DEFINE	CAB_LOJA	04
#DEFINE	CAB_FILIAL	05
#DEFINE CAB_EST		06
#DEFINE	CAB_NFNUM	07
#DEFINE	CAB_NFSER	08
#DEFINE	CAB_NFEMI	09
#DEFINE	CAB_NFTIP	10
#DEFINE	CAB_NFKEY   11
#DEFINE	CAB_TOTNF   12
#DEFINE CAB_ITENS   13

#DEFINE	IT_COD		01
#DEFINE	IT_DESC		02
#DEFINE	IT_UNID		03
#DEFINE	IT_QTDE		04
#DEFINE	IT_VLRUNIT	05
#DEFINE	IT_VLRTOT	06
#DEFINE	IT_NCM		07
#DEFINE	IT_COD2		08
#DEFINE	IT_OBS		09
#DEFINE	IT_IDBEM	10
#DEFINE	IT_PROD		11
#DEFINE	IT_CC		12
#DEFINE	IT_ITCTA	13
#DEFINE	IT_CLVL		14


/*/{Protheus.doc} AMBTKTCR
Integração de notas fiscais da TicketCar
@author wanderson.torrezan
@since 25/02/2019
@version 12
@return no return
@description - Integração de notas fiscais da TicketCar
/*/
user function AMBTKTCR()
	Local   aArea			:=  getarea()
	Local   aAreaSM0		:=  SM0->(getarea())
	Local   aAreaSDS		:=  SDS->(getarea())
	Local   aAreaSDT		:=  SDT->(getarea())
	Local   aAreaSF1		:=  SF1->(getarea())
	Local   cFilBloq		:=	SuperGetMv("ZZ_FILBLQ",,'02046')
	
	Private aEmpresas 		:= {}
	
	DbSelectArea("SM0")
	SM0->(dbgotop())
	while !SM0->(eof())
		IF SM0->M0_CODFIL $ cFilBloq
			SM0->(dbskip())
		ELSE
		   AADD( aEmpresas, { AllTrim(SM0->M0_CGC), AllTrim(SM0->M0_CODFIL) , SUBSTR(SM0->M0_CODFIL,1,2) }	)
		ENDIF
		SM0->(dbskip())
	enddo
	RestArea(aAreaSM0)	

	Processa( { || fTextProc( ) } )
	
	RestArea(aAreaSDT)	
	RestArea(aAreaSDS)	
	RestArea(aAreaSF1)	
	RestArea(aArea)
RETURN()

STATIC FUNCTION fTextProc()
	Local	cArquivo		:=	""
	Local 	nNumLinhas		:= 	0
	Local	cTexLine		:=	""
	Local	aInfos			:=	{}
	Local	nLin			:=	0
	Local	nI				:=	0
	Local   cFilDoc			:=	''
	Local   cFilGer			:=	''
	Local   cForn			:=  ''
	Local   cLoja			:=  ''
	Local   cIE				:=  ''
	Local   cIE2			:=  ''
	Local   aCABEC			:=  {} // 10 campos + valor total da nf + aITENS 
	Local   aITEM			:=  {}
	local   nRegCab			:=  0
	Local 	lRet       		:= 	.T.
	local	cProduto		:=	''
	Local 	nValTotNf		:=  0
	Local	nNOTA			:=	0
	Local	nITENS			:=	0
	local	cNUMITEM		:=	''
	Local	cProdArq		:=	''
	Local	cFiltro			:=	''
	Local	cCC				:= ''
	Local	cItCta			:= ''
	Local	cCLVL			:= ''
	Local   cFilBem			:= ''
	Local	lGrava 			:= .F.
	Local	cAliasQ			:=	GetNextAlias()
	Local 	cChamado 		:= ''
	
	Private nRegFor			:=  1
	Private   aFORNEC			:=  {}  
	
	cArquivo 	:=	cGetFile("Todos (*.csv)|*.csv|","Pesquisa arquivos",0,,.T., GETF_LOCALHARD + GETF_NETWORKDRIVE)
	
	FT_FUSE(cArquivo)                
	FT_FGOTOP() 
	
	nNumLinhas	:= FT_FLastRec() 	
	ProcRegua( nNumLinhas )
	
	FT_FGOTOP() 
	
	While !FT_FEOF()	
		nLin ++
		IncProc()		
		If nLin > 0
			cTexLine := FT_FREADLN()
			//Realiza o tratamento no texto para que a cada existencia de ",", vire uma posicao de array
			cTexLine := StrTran( cTexLine , "." , "" )
			cTexLine := StrTran( cTexLine , "," , "." )
			cTexLine := StrTran( cTexLine , ";" , " ; " )
			
			lGrava := .F.
		
			If Empty(AllTrim(cTexLine))
				FT_FSKIP()
				Loop
			EndIf
		
			//Retirar espaços em brancos antes e depois dos valores
			aInfos := StrTokArr( cTexLine , ";" )
			For nI := 1 to Len(aInfos)
				aInfos[nI] := Alltrim(aInfos[nI])			
			Next nI
			
			If aInfos[1] == '001'

				//trata inscrição estadual do fornecedor
				if aInfos[05] == ''
				 	aInfos[05] := "ISENTO"
				else
					aInfos[05] := StrTran( aInfos[5] , "-" , "" )
				endif
			
				if lRet .and. nITENS > 0 
					aCabec[nRegCab][CAB_TOTNF] := nValTotNf
					aCabec[nRegCab][CAB_ITENS] := aItem
					aItem := {}
					nITENS := 0
				endif 
			
				cFiltro := alltrim(aInfos[2])
				nPOS := ASCAN(aEmpresas,{|x| x[1] == cFiltro})
				
				cFilDoc := aEmpresas[nPOS,2]
				cFilGer := aEmpresas[nPOS,3]
				
				IF cFilDoc == ''
				   Alert("Filial CNPJ " + aInfos[2] + " não localizada." + CRLF + "Operação cancelada.")
				   exit
				ENDIF
			
				// VALIDA CADASTRO DE FORNECEDORES
				cProdArq := aInfos[3]
				
				BeginSQL Alias cAliasQ
				SELECT 
				    A2_CGC, A2_COD, A2_LOJA, A2_INSCR 
				FROM 
				   	%TABLE:SA2% AS SA2
				WHERE
					SA2.%NOTDEL%
					AND A2_MSBLQL <> '1'
					AND A2_CGC = %EXP:cProdArq%
					AND A2_FILIAL = %EXP:cFilGer% 
				EndSQL

				cLoja := ''
				cForn := ''
				cIE	  := ''
				cIE2  := ''
								
				While (cAliasQ)->(!eof())
				   if (cLoja+cForn+cIE) == '' 
				   	  cLoja := (cAliasQ)->A2_LOJA
				   	  cForn := (cAliasQ)->A2_COD
				   	  cIE   := (cAliasQ)->A2_INSCR
				   	  cIE   := StrTran( cIE , "." , "" )
				   	  cIE   := StrTran( cIE , "-" , "" )
				   	  cIE   := ALLTRIM(cIE)
				   Else
				   	  cIE2   := (cAliasQ)->A2_INSCR
				   	  cIE2   := StrTran( cIE2 , "." , "" )
				   	  cIE2   := StrTran( cIE2 , "-" , "" )
				   	  if cIE == cIE2
				   	  	 lRet := ArrayExcel("Fornecedor com Inscr.Est. duplicada.","CNPJ: " + aInfos[3],"Nome: " + aInfos[4],;
				   	  	 					"I.E.: " + aInfos[5], "Endereço.: " + aInfos[6], "Bairro: " + aInfos[7], "Cidade: " + aInfos[9],;
				   	  	 					"UF: " + aInfos[10],"Cep: " + aInfos[8],"Cód.IBGE: " + aInfos[11])
				   	  elseif (cIE <> aInfos[5]) .and. (cIE2 == aInfos[5])
				   	  	 cLoja := (cAliasQ)->A2_LOJA
				   	  	 cForn := (cAliasQ)->A2_COD
				   	  	 cIE   := (cAliasQ)->A2_INSCR
				   	  else
				   	  	 lRet := ArrayExcel("Mais de um fornecedor com o mesmo CNPJ informado com IE diferentes","CNPJ: " + aInfos[3],"Nome: " + aInfos[4],;
				   	  	 					"I.E.: " + aInfos[5], "Endereço.: " + aInfos[6], "Bairro: " + aInfos[7], "Cidade: " + aInfos[9],;
				   	  	 					"UF: " + aInfos[10],"Cep: " + aInfos[8],"Cód.IBGE: " + aInfos[11])
				   	  endif
				   endif
				   
				   (cAliasQ)->(dbskip())
				Enddo
				(cAliasQ)->(dbCloseArea())
				
				if (cLoja+cForn+cIE) == ''
			   	  	 lRet := ArrayExcel("Fornecedor não cadastrado","CNPJ: " + aInfos[3],"Nome: " + aInfos[4],;
			   	  	 					"I.E.: " + aInfos[5], "Endereço.: " + aInfos[6], "Bairro: " + aInfos[7], "Cidade: " + aInfos[9],;
			   	  	 					"UF: " + aInfos[10],"Cep: " + aInfos[8],"Cód.IBGE: " + aInfos[11])
				end;
				
				SDS->(dbSetOrder(2))
				if SDS->(DbSeek(cFilDoc+aInfos[16]))
					lRet := ArrayExcel("Chave da NF já importada" , "CNPJ: " + aInfos[3] , "Nome: " + aInfos[4] , "Filial: " + cFilDoc , "Chave: " + aInfos[16])
				endif

				SF1->(DbSetOrder(8))
				if SF1->(DbSeek(cFilDoc+aInfos[16]))
					lRet := ArrayExcel("Chave da NF já lançada" , "CNPJ: " + aInfos[3] , "Nome: " + aInfos[4] , "Filial: " + cFilDoc , "Chave: " + aInfos[16])
				endif
				
				if aInfos[15] == 'P' .and. aInfos[16] == ''
					lRet := ArrayExcel("NF de Peça sem Chave da NF-e" , "CNPJ: " + aInfos[3] , "Nome: " + aInfos[4] , "Filial: " + cFilDoc , "NF: " + aInfos[12] , "Série: " + aInfos[13])
				endif
				 
				if lRet 
				    if nValTotNf > 0
				       aCabec[nRegCab][CAB_TOTNF] := nValTotNf
				       nValTotNf := 0
				    EndIf

				    nRegCab++
				    
				    aadd(aCABEC, array(13))
				    
				    aCABEC[nRegCab][CAB_ACNPJ] 	:= aInfos[02]
				    aCABEC[nRegCab][CAB_FCNPJ] 	:= aInfos[03]
				    aCABEC[nRegCab][CAB_FORNE] 	:= cForn
				    aCABEC[nRegCab][CAB_LOJA] 	:= cLoja
				    aCABEC[nRegCab][CAB_FILIAL] := cFilDoc
				    aCABEC[nRegCab][CAB_EST] 	:= aInfos[10]
				    aCABEC[nRegCab][CAB_NFNUM] 	:= aInfos[12]
				    if aInfos[13] == ''
				    	aCABEC[nRegCab][CAB_NFSER] 	:= '1'
				    else
				    	aCABEC[nRegCab][CAB_NFSER] 	:= aInfos[13]
				    endif
				    aCABEC[nRegCab][CAB_NFEMI] 	:= aInfos[14]
				    aCABEC[nRegCab][CAB_NFTIP] 	:= aInfos[15]
				    aCABEC[nRegCab][CAB_NFKEY] 	:= aInfos[16]
				endif
				   
			elseif aInfos[1] == '002'
					
				//localiza produto do fornecedor na SA5
				cProdArq := aInfos[2] 			
				BeginSQL Alias cAliasQ
				SELECT 
				    A5_FORNECE, A5_LOJA, A5_CODPRF, A5_NOMPROD, A5_PRODUTO  
				FROM 
				   	%TABLE:SA5% AS SA5
				WHERE
					SA5.%NOTDEL%
					AND A5_FILIAL 	= %EXP:cFilGer% 
					AND A5_FORNECE 	= %EXP:cForn%
					AND A5_LOJA 	= %EXP:cLoja%
					AND A5_CODPRF 	= %EXP:cProdArq%
				EndSQL
				
				cProduto := ''
				nCont := 0
				
				while (cAliasQ)->(!eof())
				    nCont ++
					if cProduto == ''
						cProduto := (cAliasQ)->A5_PRODUTO
					endif
					(cAliasQ)->(dbskip())
				EndDo
				
				(cAliasQ)->(dbCloseArea())
				
				if cProduto == ''
					lRet := ArrayExcel("Produto não possuí referência de código de produto interno" , "Filial da NF: " + cFilDoc ,"Produto: " + aInfos[2] , "Descrição: " + aInfos[3] , "NCM: " + aInfos[08] , "Fornecedor: " + cForn , "Loja: " + cLoja)
				elseif nCont > 1
					lRet := ArrayExcel("Produto possuí mais de uma referência de código de produto interno" , "Produto: " + aInfos[2] , "Descrição: " + aInfos[3] , "Fornecedor: " + cForn , "Loja: " + cLoja)
				endif

				if alltrim(aInfos[15]) == ''
					lRet := ArrayExcel("Código do bem não informado no arquivo de importação" , "Produto: " + aInfos[2] , "Descrição: " + aInfos[3] , "Fornecedor: " + cForn , "Loja: " + cLoja , "Cód.Bem Informado:" + aInfos[15])
				else
					BeginSQL Alias cAliasQ
					SELECT 
					    T9_CCUSTO, T9_ITEMCTA, T9_FILIAL  
					FROM 
					   	%TABLE:ST9% AS ST9
					WHERE
						ST9.%NOTDEL%
						AND T9_CODBEM	= %EXP:aInfos[15]%
						AND T9_SITBEM 	= %EXP:"A"%
					EndSQL
					
					nCont	:= 0
					cCC		:= ''
					cItCta	:= ''
					cFilBem	:= ''
					
					while (cAliasQ)->(!eof())
					    nCont ++
					    cCC		:= ALLTRIM((cAliasQ)->T9_CCUSTO)
					    cItCta	:= ALLTRIM((cAliasQ)->T9_ITEMCTA)
					    cFilBem	:= ALLTRIM((cAliasQ)->T9_FILIAL)
						(cAliasQ)->(dbskip())
					EndDo
					
					(cAliasQ)->(dbCloseArea())
					
					if nCont == 0 
						lRet := ArrayExcel("Produto não possuí referência no cadastro de Veículos","Produto: " + aInfos[2],"Descrição: " + aInfos[3],"Fornecedor: " + cForn,"Loja: " + cLoja,"Cód.Bem Informado:" + aInfos[15])
					elseif cFilBem != cFilDoc
						lRet := ArrayExcel("Veículo ativo em filial diferente da filial da NF","Cód.Bem Informado:" + aInfos[15] , "Filial do Bem: " + cFilBem , "Filial da NF: " + cFilDoc)
					else 
						if cCC == ''
							lRet := ArrayExcel("Veículo sem Centro de Custo no Cadastro" , "Produto: " + aInfos[2] , "Descrição: " + aInfos[3] , "Fornecedor: " + cForn , "Loja: " + cLoja , "Cód.Bem Informado:" + aInfos[15])
						endif
						if cItCta == ''
							lRet := ArrayExcel("Veículo sem Item Contábil no Cadastro" , "Produto: " + aInfos[2] , "Descrição: " + aInfos[3] , "Fornecedor: " + cForn , "Loja: " + cLoja , "Cód.Bem Informado:" + aInfos[15])
						endif
						
						BeginSQL Alias cAliasQ
						SELECT 
						    ZB_CLVL  
						FROM 
						   	%TABLE:SZB% AS SZB
						WHERE
							SZB.%NOTDEL%
							AND ZB_CC		= %EXP:cCC%
							AND ZB_ITEMCTA 	= %EXP:cItCta%
							AND ZB_FILENT	= %EXP:cFilBem%
						EndSQL
						
						nCont := 0
						cCLVL := ''
						
						while (cAliasQ)->(!eof())
						    nCont ++
						    cCLVL := ALLTRIM((cAliasQ)->ZB_CLVL)
							(cAliasQ)->(dbskip())
						EndDo
						
						(cAliasQ)->(dbCloseArea())
						
						if nCont = 0 
							lRet := ArrayExcel("Estrut.Contábil C.Custo não localizada" , "Filial: " + cFilBem , "C.Custo: " + cCC , "It.Cta.: " + cItCta , "Cód.Bem Informado:" + aInfos[15])
						endif
					endif
				endif
				if lRet
				    nITENS ++
				    
					aadd(aITEM, array(14))
					
					aItem[nITENS][IT_COD] 		:= aInfos[02]
				   	aItem[nITENS][IT_DESC] 		:= aInfos[03]
				   	aItem[nITENS][IT_UNID] 		:= aInfos[04]
				   	aItem[nITENS][IT_QTDE] 		:= aInfos[05]
   					aItem[nITENS][IT_VLRUNIT]	:= aInfos[06]
   					aItem[nITENS][IT_VLRTOT] 	:= aInfos[07]
   					aItem[nITENS][IT_NCM] 		:= aInfos[08]
   					aItem[nITENS][IT_COD2] 		:= aInfos[09]
   					aItem[nITENS][IT_OBS] 		:= 'Placa: ' + aInfos[10] + ' OS: ' + aInfos[11] + ' Dt.OS: ' + aInfos[12] +;
   					   							   ' Tipo OS: ' + aInfos[13] + ' Aprov.por: ' + aInfos[14]	
   					aItem[nITENS][IT_IDBEM] 	:= aInfos[15]
   					aItem[nITENS][IT_PROD] 		:= cProduto
   					aItem[nITENS][IT_CC] 		:= cCC 
   					aItem[nITENS][IT_ITCTA]		:= cItCta 
   					aItem[nITENS][IT_CLVL] 		:= cCLVL 
   					
				   	nValTotNf += val(aInfos[07])
				   	 
				endif
			else
			 	Alert("Tipo de registro inválido. Operação cancelada.")
			 	lRet := .f.
			endif
			
		EndIf
		FT_FSKIP()	
	endDo
	
	if lRet .and. nITENS > 0 
		aCabec[nRegCab][CAB_TOTNF] := nValTotNf
		aCabec[nRegCab][CAB_ITENS] := aItem
		aItem := {}
		nITENS := 0
	endif 
	 
	FT_FUSE()
	
	// aqui entra a gravação dos dados
	if lRet
	
		cChamado := fPergChamado()		
	
		for nNOTA:=1 to len(aCabec) 
			RecLock('SDS', .T.)
				SDS->DS_FILIAL		:= 	aCabec[nNOTA][CAB_FILIAL]
				SDS->DS_DOC			:= 	fGetItem(val(aCabec[nNOTA][CAB_NFNUM]),9)
				SDS->DS_SERIE		:= 	aCabec[nNOTA][CAB_NFSER]
				SDS->DS_FORNEC		:= 	aCabec[nNOTA][CAB_FORNE]
				SDS->DS_LOJA		:= 	aCabec[nNOTA][CAB_LOJA]
				SDS->DS_CNPJ		:= 	aCabec[nNOTA][CAB_FCNPJ]
				SDS->DS_TIPO		:= 	'N'
				SDS->DS_ESPECI		:= 	'SPED'
				SDS->DS_EST			:=	aCabec[nNOTA][CAB_EST]
				SDS->DS_EMISSA		:= 	CToD(left(aCabec[nNOTA][CAB_NFEMI],2) + '/' + substr(aCabec[nNOTA][CAB_NFEMI],3,2) + '/' + right(aCabec[nNOTA][CAB_NFEMI],4))
				SDS->DS_STATUS		:= 	'A'
				SDS->DS_USERIMP		:=	RetCodUsr()
				SDS->DS_DATAIMP		:=	Date()
				SDS->DS_HORAIMP		:=	Time()
				SDS->DS_CHAVENF		:=  aCabec[nNOTA][CAB_NFKEY]
				SDS->DS_VALMERC		:=	aCabec[nNOTA][CAB_TOTNF]
				SDS->DS_ZZCHAMA		:=  AllTrim(cChamado)
			MsUnLock()
			
			// leitura dos itens
			aITENS := aCABEC[nNOTA][CAB_ITENS]
			for nITENS := 1 to len(aITENS)
				aITEM := aITENS[nITENS]
				cNUMITEM := fGetItem(nITENS,4) 
				RecLock('SDT', .T.)
					SDT->DT_FILIAL 	:= 	aCabec[nNOTA][CAB_FILIAL]
					SDT->DT_ITEM	:= 	cNUMITEM
					SDT->DT_COD		:=	aITEM[IT_PROD]
					SDT->DT_PRODFOR	:=	aITEM[IT_COD]
					SDT->DT_DESCFOR	:=	aITEM[IT_DESC]
					SDT->DT_FORNEC	:= 	aCabec[nNOTA][CAB_FORNE]
					SDT->DT_LOJA	:= 	aCabec[nNOTA][CAB_LOJA]
					SDT->DT_DOC		:= 	fGetItem(val(aCabec[nNOTA][CAB_NFNUM]),9)
					SDT->DT_SERIE	:= 	aCabec[nNOTA][CAB_NFSER]
					SDT->DT_CNPJ	:= 	aCabec[nNOTA][CAB_FCNPJ]
					SDT->DT_QUANT	:=	Val(aITEM[IT_QTDE])
					SDT->DT_VUNIT	:=	Val(aITEM[IT_VLRUNIT])
					SDT->DT_TOTAL	:=	Val(aITEM[IT_VLRTOT])
					SDT->DT_ZOBS	:=	aITEM[IT_OBS]
					SDT->DT_ZCODBEM	:=	aITEM[IT_IDBEM]
					SDT->DT_ZCC		:=	aITEM[IT_CC]
					SDT->DT_ZITCA	:=	aITEM[IT_ITCTA]
					SDT->DT_ZCLVL	:=	aITEM[IT_CLVL]
				MsUnLock()
				
			next nITENS
			
		next nNOTA
		Alert("Importação finalizada com sucesso.")
	else
		GeraExcel("Erros encontrados na importacao TICKET CAR",aFORNEC)	
		Alert("Foram encontradas divergências no processamento e gerado o relatório delas.")
	endif
Return

//+--------------------------------------------+
//| Função: fGetItem - Insere zeros a esquerda |
//+--------------------------------------------+   
Static Function fGetItem(nITEM,nTAMANHO)
	Local 	cRet		:=	''
	Local	i			:= 	0
	
	cRet := alltrim(str(nITEM))
	
	for i:=1 to nTAMANHO-len(cRet)
		cRet := '0' + cRet 
	next i
Return(cRet)

//+-------------------------------------------+
//| Função: GeraExcel - Gera a planilha Excel |
//+-------------------------------------------+   
STATIC FUNCTION GeraExcel(cTit,aLinhas)
	Local 	aCls		:=	{}
	DlgToExcel( { { "ARRAY" , cTit , aCls, aLinhas  } } )
RETURN()

//+----------------------------------------------------------------+
//| Função: ArrayExcel - Monta array com críticas do processamento |
//+----------------------------------------------------------------+   
STATIC FUNCTION ArrayExcel(T01,T02,T03,T04,T05,T06,T07,T08,T09,T10)
	Default T01	:= ''
	Default T02	:= ''
	Default T03	:= ''
	Default T04	:= ''
	Default T05	:= ''
	Default T06	:= ''
	Default T07	:= ''
	Default T08	:= ''
	Default T09	:= ''
	Default T10	:= ''

	aadd(aFORNEC, array(10))
		 
	aFORNEC[nRegFor][01] 	:= T01
	aFORNEC[nRegFor][02] 	:= T02
	aFORNEC[nRegFor][03] 	:= T03
	aFORNEC[nRegFor][04] 	:= T04
	aFORNEC[nRegFor][05] 	:= T05
	aFORNEC[nRegFor][06] 	:= T06
	aFORNEC[nRegFor][07] 	:= T07
	aFORNEC[nRegFor][08] 	:= T08
	aFORNEC[nRegFor][09] 	:= T09
	aFORNEC[nRegFor][10] 	:= T10
	
	nRegFor++
Return(.F.)

static Function fPergChamado()
      Local     aPergs	:= {}
      Local 	aRet	:= {}
      Local     cVersao	:= space(20)
      aAdd( aPergs ,{   1/*nTipo*/,;
                        "Chamado:"/*cDescricação*/,;
                        cVersao/*xInicializador*/,;
                        "@"/*cPicture*/,;
                        '.T.'/*cValidacao*/,;
                        ''/*cF3*/,;
                        '.T.'/*cWhen*/,;
                        80/*nTamanhoGet*/,;
                        .T./*lObrigatório*/;
            })

      If ParamBox(aPergs ,"Informe o Chamado",aRet)     
            //alert("Recurso original:" + aRet[1])
            cVersao := aRet[1]
      Else     
            //Aviso("Processo cancelado")  
            cVersao := ""
      EndIf
Return cVersao