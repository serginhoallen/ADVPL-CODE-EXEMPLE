#include 'protheus.ch'
#include 'parmtype.ch'
#include "fileio.ch"

#define _Visual		"V"
#define _Requis		"R"
#define _Altera		"A"
#define _Exclui		"E"
#define _Imprim		"I"
#define _Devolu		"D"
#define _Baixa		"B"
#define _IniMnt		"M"
#define _FimMnt		"N"
#define _Transf		"T"

#DEFINE _DT_ITEM	1
#DEFINE _DT_COD		2 
#DEFINE _DT_DESC   	3
#DEFINE _DT_PRODFOR	4 
#DEFINE _DT_DESCFOR	5
#DEFINE _DT_QUANT	6 
#DEFINE _DT_VUNIT	7 
#DEFINE _DT_TOTAL	8  
#DEFINE _DT_PEDIDO	9 
#DEFINE _DT_ITEMPC	10 
#DEFINE _DT_NFORI	11
#DEFINE _DT_SERIORI	12 
#DEFINE _DT_ITEMORI	13 
#DEFINE _DT_VALFRE	14 
#DEFINE _DT_SEGURO	15 
#DEFINE _DT_DESPESA	16 
#DEFINE _DT_VALDESC	17 
#DEFINE _DT_PICM	18
#DEFINE _DT_ORIGIN  19
#DEFINE _DT_CFOP	20
#DEFINE _DT_FCICOD	21
#DEFINE _DT_LOTE    22
#DEFINE _DT_DTVALID 23
#DEFINE _DT_LOCAL   24
#DEFINE _DT_UM   	25
#DEFINE _DT_CODBAR  26
#DEFINE _DT_NCM   	27
#DEFINE _DT_BICM 	28
#DEFINE _DT_VICM	29
#DEFINE _DIRERR		"\XMLNFE\ERR\"
#DEFINE _DIRXML		"\XMLNFE\"
#DEFINE _DIRPROC	"\XMLNFE\PROCESSADOS\"
#DEFINE _DIRLIXO	"\XMLNFE\LIXO\"
#DEFINE _DIRREPR	"\XMLNFE\REPROCESSO\"

user function AMBIMXML()
	Local   aArea			:=  GetArea()
	Local 	nOpcao 			:= 0
	Local   lRet			:= .F.
	Local   aAreaSM0		:=  SM0->(getarea())
	Local   cFilBloq		:=	SuperGetMv("ZZ_FILBLQ",,'02046')
	
	Private cMsgSoapFault	:= ""
	Private cValidacoes		:= ""
	Private aEmpresas 		:= {}
	Private	aCols			:= {}
	Private	lMostraTela	:= .F.


	
	DbSelectArea("SM0")
	SM0->(dbgotop())
	while !SM0->(eof())
		IF SM0->M0_CODFIL $ cFilBloq
			SM0->(dbskip())
		ELSE
		   AADD( aEmpresas, { AllTrim(SM0->M0_CGC), AllTrim(SM0->M0_CODFIL) , alltrim(SM0->M0_CODIGO) }	)
		ENDIF
		SM0->(dbskip())
	enddo
	RestArea(aAreaSM0)	

	Define MsDialog oDlg1 Title OemToAnsi( "Recolha de Nota Fiscal - Combustível ") From 15 , 30 To 30,100 Of oMainwnd 

	Activate MsDialog oDlg1 On Init EnchoiceBar( oDlg1 , ;
												{ | | nOpcao := 1 , oDlg1:End()  } , ; //Confirmar
												{ | | oDlg1:End() } )//Cancelar

	If nOpcao == 1
		Processa( { || fTextProc( ) } )
	Endif
	
	RestArea(aArea)
return

static function fTextProc()
	Local	cArquivo		:=	""
	Local 	oObj
	Local	nLin			:=	0
	Local 	cChamado 		:= ''


	Local 	nNumLinhas		:= 	0
	Local 	cDrive			:=	""
	Local	cDir			:=	""
	Local	cNome			:=	""
	Local	cExt			:= 	""
	Local	lRet			:=	.T.
	Local	aArqs			:= {}
	Local	aArqsProc		:= {}
	Local	nArqs			:= 0
	Local	cPasta			:= ""
	Local	aArqsErro		:= []
	Local 	cDirTrabalho	:= ""
	Local 	cPara			:= ""
	Local 	cFrom			:= ""
	Local	aAnexos			:= {}
	Local	cNomeArqErr		:= ""
	Local	aInfo			:= {}
	Local	lFinaliza		:= .T.
	
	PswOrder(1)
	If PswSeek( RetCodUsr(), .T. )  
		aInfo := PswRet(1)
		cPara := aInfo[01,14]
		cFrom := aInfo[01,14]
	EndIf
	
	cPasta := cGetFile("Todos (*.xml)|*.xml|","Selecione a Pasta",0,,.T.,GETF_NETWORKDRIVE + GETF_LOCALHARD + GETF_RETDIRECTORY,.F.,.F.) //GETF_NETWORKDRIVE + GETF_LOCALHARD + GETF_RETDIRECTORY
	if AllTrim(cPasta) == ''
		Alert("Pasta não selecionada. Processamento interrompido.")
		Return(.f.)
	endif
	aArqs := Directory(cPasta + '*.xml')
	for nArqs := 1 to len(aArqs)
		aadd(aArqsProc,cPasta+aArqs[nArqs][1])
	next nArqs

	// Trata pasta de Erros anteriores e pergunta se deseja reprocessar
	aArqsErro := Directory(_DIRERR + '*.xml')
	if len(aArqsErro) > 0
		if MsgNoYes("Há arquivos pendentes de processamento na pasta ERR. Deseja reprocessá-los agora?"," Reprocessamento de Erros ")
			for nArqs := 1 to len(aArqsErro)
				cArquivo := _DIRERR+aArqsErro[nArqs][1]
				//Sempara o nome do arquivo do diretório	
				SplitPath( cArquivo, @cDrive, @cDir, @cNome, @cExt )
				//Move arquivos XML para a pasta REPROCESSO
				__CopyFile(cArquivo,(_DIRREPR+cNome+cExt)) 	
				If File(_DIRREPR+cNome+cExt)
					//Deleta o XML da pasta ERR
					FERASE(_DIRERR+cNome+cExt)
					//Adiciona o arquivo para reprocessamento
					aadd(aArqsProc,_DIRREPR+aArqsErro[nArqs][1])
					//Deleta o LOG do processamento anterior 
					If File(_DIRERR+cNome+".ERR")
						FERASE(_DIRERR+cNome+".ERR")
					endif
				endif
			next nArqs
		endif
	endif;
	
	nNumLinhas	:= len(aArqsProc)
	ProcRegua( nNumLinhas )
	
	for nArqs := 1 to nNumLinhas
		lRet := .T.
		
		cArquivo := aArqsProc[nArqs]

		//Sempara o nome do arquivo do diretório	
		SplitPath( cArquivo, @cDrive, @cDir, @cNome, @cExt )
	
		IncProc("Carregando Arquivos XML...")
	
		oObj := ReadNFe():New(.F.)
		if !oObj:AbrirXML(cArquivo)
			lRet := .F. 
		elseif !oObj:LerXml()
			lRet := .F. 
		else
			//efetua carga de dados na SDS e SDT
			if alltrim(cChamado) = ''
				cChamado := fPergChamado()
			endif		
			RecLock('SDS', .T.)
				SDS->DS_FILIAL		:= 	oObj:cDesFil		
				SDS->DS_DOC			:= 	oObj:cNumNf		//GetItem(val(aCabec[nNOTA][CAB_NFNUM]),9)
				SDS->DS_SERIE		:= 	oObj:cSerie		//aCabec[nNOTA][CAB_NFSER]
				SDS->DS_FORNEC		:= 	oObj:cEmiCod	//aCabec[nNOTA][CAB_FORNE]
				SDS->DS_LOJA		:= 	oObj:cEmiLoj	//aCabec[nNOTA][CAB_LOJA]
				SDS->DS_CNPJ		:= 	oObj:cEmiDoc	//aCabec[nNOTA][CAB_FCNPJ]
				SDS->DS_TIPO		:= 	'N'
				SDS->DS_ESPECI		:= 	'SPED'
				SDS->DS_EST			:=	oObj:cEmiUF		//aCabec[nNOTA][CAB_EST]
				SDS->DS_EMISSA		:= 	oObj:dDatEmi 	//CToD(left(aCabec[nNOTA][CAB_NFEMI],2) + '/' + substr(aCabec[nNOTA][CAB_NFEMI],3,2) + '/' + right(aCabec[nNOTA][CAB_NFEMI],4))
				SDS->DS_STATUS		:= 	'A'
				SDS->DS_USERIMP		:=	RetCodUsr()
				SDS->DS_DATAIMP		:=	Date()
				SDS->DS_HORAIMP		:=	Time()
				SDS->DS_CHAVENF		:=  oObj:cChvNfe 	//aCabec[nNOTA][CAB_NFKEY]
				SDS->DS_VALMERC		:=	oObj:nValMerca
				SDS->DS_ZZCHAMA		:=  cChamado //incorporar rotina de chamado para classificação AllTrim(cChamado)
				
				SDS->DS_VERSAO		:=	oObj:cVerNfe
				SDS->DS_ARQUIVO		:=	cArquivo
				SDS->DS_FRETE		:=	oObj:nValFre
				SDS->DS_SEGURO		:=	oObj:nValSeg
				SDS->DS_DESPESA		:=	oObj:nValOut
				SDS->DS_DESCONT		:=	oObj:nValDesc
				SDS->DS_PLIQUI		:=	oObj:nPesoLiq
				SDS->DS_PBRUTO		:=	oObj:nPesoBrut
				SDS->DS_BASEICM		:=	oObj:nBaseICM
				SDS->DS_VALICM		:=	oObj:nValICM
			MsUnLock()
			
			For nLin:= 1 to len(oObj:aProds)
				RecLock('SDT', .T.)
					SDT->DT_FILIAL 	:= oObj:cDesFil
					SDT->DT_ITEM	:= oObj:aPRODS[nLin][_DT_ITEM]
					SDT->DT_COD		:= oObj:aPRODS[nLin][_DT_COD]
					SDT->DT_PRODFOR	:= oObj:aPRODS[nLin][_DT_PRODFOR]
					SDT->DT_DESCFOR	:= oObj:aPRODS[nLin][_DT_DESCFOR]
					SDT->DT_FORNEC	:= oObj:cEmiCod	
					SDT->DT_LOJA	:= oObj:cEmiLoj
					SDT->DT_DOC		:= oObj:cNumNf	
					SDT->DT_SERIE	:= oObj:cSerie	
					SDT->DT_CNPJ	:= oObj:cEmiDoc	
					SDT->DT_QUANT	:= oObj:aPRODS[nLin][_DT_QUANT]
					SDT->DT_VUNIT	:=	oObj:aPRODS[nLin][_DT_VUNIT]
					SDT->DT_TOTAL	:=	oObj:aPRODS[nLin][_DT_TOTAL]
					SDT->DT_VALDESC	:=	oObj:aPRODS[nLin][_DT_VALDESC]
					SDT->DT_PICM	:=	oObj:aPRODS[nLin][_DT_PICM]
					SDT->DT_ORIGIN	:=	oObj:aPRODS[nLin][_DT_ORIGIN]
					SDT->DT_CFOP	:=	oObj:aPRODS[nLin][_DT_CFOP]
					SDT->DT_FCICOD	:=	oObj:aPRODS[nLin][_DT_FCICOD]
					SDT->DT_XMLICM	:=	oObj:aPRODS[nLin][_DT_VICM]

					SDT->DT_ZOBS	:=	oObj:aPRODS[nLin][_DT_NCM]
//					SDT->DT_ZCODBEM	:=	oObj:aPRODS[nLin][]
//					SDT->DT_ZCC		:=	oObj:aPRODS[nLin][]
//					SDT->DT_ZITCA	:=	oObj:aPRODS[nLin][]
//					SDT->DT_ZCLVL	:=	oObj:aPRODS[nLin][]
				MsUnLock()
			next nLin
		endif
		if !lRet
			lLaco := .T.
			lFinaliza := .F.
			nIncArq := 0
			//Defile diretório de gravação do LOG e movimento do XML
			if oObj:lLixo
				cDirTrabalho := _DIRLIXO
			else
				cDirTrabalho := _DIRERR
			endif
			
			while (lLaco) .and. (nIncArq < 20)
			    if nIncArq == 0
			    	cNomeArqErr := cDirTrabalho + cNome + ".ERR"
			    	cArqLog := FCREATE(cDirTrabalho + cNome + ".ERR", FC_NORMAL)
			    else
			    	cNomeArqErr := cDirTrabalho + cNome + str(nIncArq)+ ".ERR"
			    	cArqLog := FCREATE(cDirTrabalho + cNome + str(nIncArq)+ ".ERR", FC_NORMAL)
			    endif
				
				if cArqLog = -1
					Alert("Erro ao criar arquivo - ferror " + Str(Ferror()))
				else
					aadd(aAnexos,cNomeArqErr)
					lLaco := .F.
					if oObj:lLixo
						FWRITE(cArqLog, "*** ATENÇÂO *** Arquivo original " + cArquivo + " movido para Pasta \XMLNFE\LIXO\" + chr(10) + Chr(13))
						FWRITE(cArqLog, cMsgSoapFault)
					endif
					FWRITE(cArqLog, cValidacoes)
					FWRITE(cArqLog, "")
					FWRITE(cArqLog, "")
					FWRITE(cArqLog, cMsgSoapFault)
					

					// Move aruivo XML para pasta 
					__CopyFile(cArquivo,(cDirTrabalho+cNome+cExt)) 	
					If File(cDirTrabalho+cNome+cExt)
						FERASE(cArquivo)
					else 
						FWRITE(cArqLog, "")
						FWRITE(cArqLog, "*** ATENÇÂO *** Arquivo original " + cArquivo + " não transportado para esta pasta." + chr(10) + Chr(13))
					endif 					


					FCLOSE(cArqLog)
				endif
				
			enddo
		else
			__CopyFile(cArquivo,(_DIRPROC+cNome+cExt)) 	
			If File(_DIRPROC+cNome+cExt)
				FERASE(cArquivo)
			endif
		endif
	next nArqs
	
	if !lFinaliza
		u_AmbEmail(cFrom,cPara,"",'',"Foram encontrados problemas no processamento dos arquivos XML."+ chr(10) + chr(13)+"Corrija os erros e processe novamente.","Erro(s) na Recolha de XML de Notas Fiscais",aAnexos)
		Alert("Erro de Processamento. Log Gerado.")
	else
		Alert("Importação finalizada com sucesso.")
	endif
return(lRet)

//+--------------------------------------------+
//| Função: fGetItem - Insere zeros a esquerda |
//+--------------------------------------------+   
/*Static Function fGetItem(nITEM,nTAMANHO)
	Local 	cRet		:=	''
	Local	i			:= 	0
	
	cRet := alltrim(str(nITEM))
	
	for i:=1 to nTAMANHO-len(cRet)
		cRet := '0' + cRet 
	next i
Return(cRet)*/

//+-------------------------------------------
//|Função: fGetInfoU 
//+-------------------------------------------
//STATIC FUNCTION fGetInfoU(cCodUser,nOP)   
//	Local aInfo 	:= {}
//	Local cRet		:= ""

//	PswOrder(1)
//	If PswSeek( cCodUser, .T. )  
//		aInfo := PswRet(1)
//	EndIf

//	If Len(aInfo) > 0
//		cRet := aInfo[01,nOP]
//	EndIf

//	Return(cRet)

***************************************************************
	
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

