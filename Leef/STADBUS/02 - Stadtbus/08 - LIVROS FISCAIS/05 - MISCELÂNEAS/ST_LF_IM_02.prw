#INCLUDE 'TOTVS.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'PROTHEUS.CH'
#Include "TbiConn.ch"
#Include "FileIo.ch"
#Include 'FWMVCDef.ch'
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥STLFIM02 ∫ Vers„o 002 ∫Autor ≥Dario Jr  ∫ Data ≥  13/08/19  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ FunÁ„o de importaÁ„o de arquivo XML de Bilhete de Passagem ∫±±
±±∫          ≥ EletrÙnico (BPe)		               						  ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ PROTHEUS                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±∫Obs:      ≥ FUN«√O PARAMETRIZADA PARA IMPORTA«√O DE:			 		  ∫±±
±±∫          ≥ BPe's de saÌda                      						  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±∫Analista  ≥ Data	   ≥Manutencao Efetuada                               ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±∫          ≥   /  /  ≥                                                  ∫±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////	CHAMADA PELO SCHEDULE	///////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION STLFIM2S()
PREPARE ENVIRONMENT EMPRESA '01' FILIAL '010100' USER 'Administrador' PASSWORD '@YL@123' TABLES 'ZI5,SZ7,SF2,SD2'
	STLFIM020(.T.)
	STLFIM022(.T.)
	STLFIM023(.T.)

RESET ENVIRONMENT
RETURN
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////	CHAMADA PELO MENU	///////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION STLFIM2M()
Local	oProcess
oProcess := MsNewProcess():New({|| STLFIM020(.F., oProcess)},'STLFIM020 - Alimentando Variaveis...','STLFIM020 - Aguarde ...',.F.	)
oProcess:Activate()
Processa({ || STLFIM022(.F.)}, 'STLFIM022 - Processando ...', 'STLFIM022 - Inclusao de Documento Fiscal...',.T.)
Processa({ || STLFIM023(.F.)}, 'STLFIM023 - Processando Livros Fiscais:', 'STLFIM023 - Reprocessamento dos livros Fiscais...',.T.)
MsgInfo("ImportaÁao Concluida.")
RETURN
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////	FUN«√O PARA SELE«√O DOS REGISTROS	///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//STATIC FUNCTION STLFIM020( oObj )
STATIC FUNCTION STLFIM020(lAuto,oObj)
Local	nXml		:=	0
Private	cDirXml		:=	''
Private	cArqXml		:=	''
Private	cDirCpy		:=	''
Private	cEndXml		:=	''
Private cTipoImp	:=	''
Private cXmlOrig	:=	""
Private cXml		:=	""
Private aXmls		:=	{}
Private cDirImp		:=	''
Private	nHCreate	:=	0
Private	nRetWrite	:=	0
cDirXml	:=	"\xmlBPeFat\"
cArqXml	:= cDirXml + '*.XML'
aXmls	:=	Directory(cArqXml)
If !lAuto
	ProcRegua(Len(aXmls))
	oObj:SetRegua1(Len(aXmls))
EndIf
If Empty(aXmls)
	If !lAuto
		Alert('Nao foram encontrados novos arquivos "*.XML" para Importar')
	Else
		ConOut('U_STLFIM02(), STLFIM020() -  ' + FWTimeStamp(3,Date(),Time()) + ' - Warning_001: N„o foram encontrados novos arquivos "*.XML" para Importar')
	EndIf
	Return()
Endif
For nXml = 1 To Len(aXmls)
	If !lAuto
		oObj:IncRegua1("Processando registro: " + StrZero( nXml,8 ) + " / " + StrZero(Len( aXmls ),8))
	EndIf
	cXml	:=	MemoRead(cDirXml+aXmls[nXml,1])
	cXmlOrig:=	cXml
	If		UPPER(Substr(cXml,2,3))	=	"BPE"	//	ImportaÁ„o BPe Original (Enviado ao Sefaz)
		cTipoImp	=	'1'
	ElseIf	UPPER(Substr(cXml,2,3))	=	"RET"	//	ImportaÁ„o BPe de Retorno (recebido do Sefaz)
		cTipoImp	=	'2'
	EndIf
	//	ALIMENTA VARI¡VEIS COM OS DADOS DA BPe
	If !lAuto
		Processa({ || STLFIM021(UPPER(cXml),cTipoImp,aXmls[nXml,1],cDirXml,cXmlOrig,lAuto,oObj)}, 'Aguarde ...',  'Alimentando Vari·veis...',.T.)
	Else
		STLFIM021(UPPER(cXml),cTipoImp,aXmls[nXml,1],cDirXml,cXmlOrig,lAuto)
	EndIf
	// VERIFICA E CRIA A PASTA DE DESTINO SE N√O EXISTIR
	cDirImp	:=	CRIAPASTA('\XMLBPEFAT\PROCESSADOS')
	cDirImp	:=	CRIAPASTA('\XMLBPEFAT\PROCESSADOS\' + TransForm(Year(dDataBase),"9999") + STRZERO(Month(dDataBase),2) )	
	nHCreate	:=	FCreate( cDirImp + '\' + aXmls[nXml,1] )	//	CRIA O ARQUIVO NA PASTA DE DESTINO
	If	nHCreate	<>	-1
		nRetWrite	:=	FWrite( nHCreate,cXml )		//	ESCREVE O CONTE⁄DO DO ARQUIVO NA PASTA DE DESTINO
		If	nRetWrite	>	0
			If FClose( nHCreate )		//	FECHA O ARQUIVO NA PASTA DE ORIGEM
				nExcArq := FErase( cDirXml+aXmls[nXml,1] )		//	EXCLUI O ARQUIVO NA PASTA DE ORIGEM
				If nExcArq	=	0
				Else
					nErro	:=	FError()
					ConOut('U_STLFIM02(), STLFIM020() -  ' + FWTimeStamp(3,Date(),Time()) + ' - Erro_004: Nao foi possivel excluir o arquivo: ' + aXmls[nXml,1] + ' do local de origem: ' + cDirXml + '. Codigo Ferror: ' + cValToChar( nErro ) + '.')
				EndIf
			Else
				nErro	:=	FError()
				ConOut('U_STLFIM02(), STLFIM020() -  ' + FWTimeStamp(3,Date(),Time()) + ' - Erro_003: Nao foi possivel fechar o arquivo: ' + aXmls[nXml,1] + ' no local de origem: ' + cDirXml + '. Codigo Ferror: ' + cValToChar( nErro ) + '.')
			EndIf
		Else
			nErro	:=	FError()
			ConOut('U_STLFIM02(), STLFIM020() -  ' + FWTimeStamp(3,Date(),Time()) + ' - Erro_002: Nao foi possivel escrever o Conte˙do do xml no Arquivo: ' + cDirImp + '. Codigo Ferror: ' + cValToChar( nErro ) + '.')
		EndIf
	Else
		nErro	:=	FError()
		ConOut('U_STLFIM02(), STLFIM020() -  ' + FWTimeStamp(3,Date(),Time()) + ' - Erro_001: Nao foi possivel criar o Arquivo na pasta de destino: ' + cDirImp + '. Codigo Ferror: ' + cValToChar( nErro ) + '.')
	EndIf
Next nXml
RETURN()
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////	GERA REGISTRO NO ARQUIVO COM AS INFORMA«’ES DO BPe	////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION STLFIM021(cXml,cTipoImp,cNomeArq,cDirXml,cXmlOrig,lAuto,oObj)
//STATIC FUNCTION STLFIM021(cXml,cTipoImp,cNomeArq,cDirXml,cXmlOrig)
Private	dDataImp	:=	StoD("  /  /  ")	//	Data de ImportaÁ„o do arquivo
Private cTimeImp	:=	"  :  "				//	Hora de ImportaÁ„o do arquivo
Private cInfIde		:=	""					//	InformaÁıes do BPe
Private	cChave		:=	""					//	Chave do BPe
Private cSerie		:=	""					//	SÈrie do BPe
Private cNumero		:=	""					//	N˙mero do BPe
Private	cDt_Hr		:=	Space(20)			//	Data e Hora de Emiss„o do Bpe
Private	dDataEmi	:=	StoD("  /  /  ")	//	Data de Emiss„o do Bpe
Private cHoraEmi	:=	"  :  "				//	Hora de Emiss„o do Bpe
Private	cUfEmi		:=	""					//	Unidade Federativa de emiss„o do BPe
Private	cModelo		:=	""					//	Modelo do BPe
Private	cNumBpe		:=	""					//	CÛdigo numÈrico que compıe a chave do BPe
Private	cDvChBpe	:=	""					//	DÌgito verificador da chave do BPe
Private	cModaBpe	:=	""					//	Modal do BPe
Private cTpEmis		:=	""					//	Forma de Emiss„o do BPe (Normal, ContingÍncia)
Private cInfEmi		:=	""					//	InformaÁıes do Emitente do BPe
pRIVATE	cCnpjEmi	:=	""					//	Cnpj do emitente do BPe
Private cInfpas		:=	""					//	InformaÁıes da Passagem
Private cCdLcOri	:=	""					//	Cod. Local Orig. Viagem
Private cDsLcOri	:=	""					//	Descr. Loc. Ori. Viagem
Private cCdLcDes	:=	""					//	Cod. Local Dest. Viagem
Private cDsLcDes	:=	""					//	Descr. Loc. Des. Viagem
Private cInfvia		:=	""					//	InformaÁıes da Viagem
Private	cCodPerc	:=	""					//	Codigo do percurso
Private	cDesPerc	:=	""					//	DescrriÁ„o do percurso
Private	dDtViage	:=	StoD("  /  /  ")	//	Data da Viagem
Private	cHrViage	:=	""					//	Hora da Viagem
Private	nVBP		:=	0					//	Valor Bruto do bilhete de passagem
Private	nVPgto		:=	0					//	Valor do bilhete de passagem
Private	nVDesc		:=	0					//	Valor do desconto
Private	nVComp		:=	0					//	Valor da compra
Private cInfvlr		:=	""					//	InformaÁıes do Valor do BPe
Private cInfIcms	:=	""					//	InformaÁıes dos Impostos do BPe
Private	cCstIcms	:=	""					//	CST ICMS
Private	nPRdBIcm	:=	0					//	% REDUCAO DA BASE ICMS
Private	nVBasIcm	:=	0					//	VALOR DA BASE DO ICMS
Private	nAliqIcm	:=	0					//	ALIQUOTA DO ICMS
Private	nVlrIcms	:=	0					//	VALOR DO ICMS
Private	cMsgRet		:=	""					//	Mensagem de retorno do Sefaz (xMotivo)
Private	cSitSefaz	:=	""					//	Status do BPe no Sefaz ("0" = N„o definido, "1" = Autorizado, "2" = N„o autorizado)
Private	dDtAut		:=	StoD("  /  /  ")	//	Data da autorizaÁ„o do Bpe
Private	cHrAut		:=	StoD("  /  /  ")	//	Hora da autorizaÁ„o do Bpe
Private cInfPag		:=	""					//	InformaÁıes do Pagamento do BPe
Private cTPag		:=	""					//	Tipo de Pagamento do BPe
Private nVPag		:=	0					//	Valor Pago
Private	cInfVl1		:=	""					//	InformaÁıes do primeiro componente do valor (Taxa, Seguro, Pedagio)
Private	cTpComp1	:=	""					//	Tipo do primeiro componente do valor (Taxa, Seguro, Pedagio)
Private	nVComp1		:=	0					//	Valor do primeiro componente do valor (Taxa, Seguro, Pedagio)
Private	cInfVl2		:=	""					//	InformaÁıes do segundo componente do valor (Taxa, Seguro, Pedagio)
Private	cTpComp2	:=	""					//	Tipo do segundo componente do valor (Taxa, Seguro, Pedagio)
Private	nVComp2		:=	0					//	Valor do segundo componente do valor (Taxa, Seguro, Pedagio)
Private	cInfVl3		:=	""					//	InformaÁıes do terceiro componente do valor (Taxa, Seguro, Pedagio)
Private	cTpComp3	:=	""					//	Tipo do terceiro componente do valor (Taxa, Seguro, Pedagio)
Private	nVComp3		:=	0					//	Valor do terceiro componente do valor (Taxa, Seguro, Pedagio)
Private cInfpsgo	:=	""					//	InformaÁıes do Passageiso
Private cNomePsg	:=	""					//	Nome do Passageiro
Private cTDocPsg	:=	""					//	Tipo do Documento do Passageiro
Private cNDocPsg	:=	""					//	N˙mero do Documento do Passageiro
Private cTpDesc		:=	""					//	Tipo do Desconto
If !lAuto
	oObj:SetRegua2(2)
EndIf
Do Case
Case	cTipoImp	==	'1'	//	ImportaÁ„o BPe Original (Enviado ao Sefaz)
		If !lAuto
			oObj:IncRegua2("Alimentando Vari·veis: ")
		EndIf
		dDataImp:=	dDataBase
		cTimeImp:=	SubStr(Time(),1,5)
		//	IdentificaÁ„o do Bilhete de Passagem EletrÙnico
		cInfIde	:=	AllTrim(SubStr(cXml,AT('<IDE>'					,cXml),((AT('</IDE>'				,cXml)+06)-AT('<IDE>'			,cXml))))
		cSerie	:=	STRZERO(VAL(AllTrim(SubStr(cInfIde,AT('<SERIE>'	,cInfIde)+07,(AT('</SERIE>'			,cInfIde)-(AT('<SERIE>'			,cInfIde)+07))))),3)
		cNumero	:=	STRZERO(VAL(AllTrim(SubStr(cInfIde,AT('<NBP>'	,cInfIde)+05,(AT('</NBP>'			,cInfIde)-(AT('<NBP>'			,cInfIde)+05))))),9)
		cDt_Hr	:=	AllTrim(SubStr(cInfIde,AT('<DHEMI>',cInfIde)+07	,(AT('</DHEMI>',cInfIde)-(AT('<DHEMI>',cInfIde)+07))))
		dDataEmi:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
		cHoraEmi:=	SubStr(cDt_Hr,12,5)
		cUfEmi	:=	AllTrim(SubStr(cInfIde,AT('<CUF>'				,cInfIde)+05,((AT('</CUF>'			,cInfIde))-AT('<CUF>'			,cInfIde)-05)))
		cModelo	:=	AllTrim(SubStr(cInfIde,AT('<MOD>'				,cInfIde)+05,((AT('</MOD>'			,cInfIde))-AT('<MOD>'			,cInfIde)-05)))
		cNumBpe	:=	AllTrim(SubStr(cInfIde,AT('<CBP>'				,cInfIde)+05,((AT('</CBP>'			,cInfIde))-AT('<CBP>'			,cInfIde)-05)))
		cDvChBpe:=	AllTrim(SubStr(cInfIde,AT('<CDV>'				,cInfIde)+05,((AT('</CDV>'			,cInfIde))-AT('<CDV>'			,cInfIde)-05)))
		cModaBpe:=	AllTrim(SubStr(cInfIde,AT('<MODAL>'				,cInfIde)+07,((AT('</MODAL>'		,cInfIde))-AT('<MODAL>'			,cInfIde)-07)))
		cTpEmis	:=	AllTrim(SubStr(cInfIde,AT('<TPEMIS>'			,cInfIde)+08,((AT('</TPEMIS>'		,cInfIde))-AT('<TPEMIS>'		,cInfIde)-08)))
		//	IdentificaÁ„o do Emitente do Bilhete de Passagem EletrÙnico
		cInfEmi	:=	AllTrim(SubStr(cXml,AT('<EMIT>'					,cXml),((AT('</EMIT>'				,cXml)+07)-AT('<EMIT>'			,cXml))))
		cCnpjEmi:=	AllTrim(SubStr(cInfEmi,AT('<CNPJ>'				,cInfEmi)+06,((AT('</CNPJ>'			,cInfEmi))-AT('<CNPJ>'			,cInfEmi)-06)))
		//	ComposiÁ„o da Chave do BPe
		cChave	:=	cUfEmi + SubStr(cDt_Hr,3,2) + SubStr(cDt_Hr,6,2) + cCnpjEmi + cModelo + cSerie + cNumero + cTpEmis + cNumBpe + cDvChBpe
		//	InformaÁıes da Passagem
		cInfpas	:=	AllTrim(SubStr(cXml,AT('<INFPASSAGEM>'			,cXml),((AT('</INFPASSAGEM>'		,cXml)+14)-AT('<INFPASSAGEM>'	,cXml))))
		cCdLcOri:=	AllTrim(SubStr(cInfpas,AT('<CLOCORIG>'			,cInfpas)+10,((AT('</CLOCORIG>'		,cInfpas))-AT('<CLOCORIG>'		,cInfpas)-10)))
		cDsLcOri:=	AllTrim(SubStr(cInfpas,AT('<XLOCORIG>'			,cInfpas)+10,((AT('</XLOCORIG>'		,cInfpas))-AT('<XLOCORIG>'		,cInfpas)-10)))
		cCdLcDes:=	AllTrim(SubStr(cInfpas,AT('<CLOCDEST>'			,cInfpas)+10,((AT('</CLOCDEST>'		,cInfpas))-AT('<CLOCDEST>'		,cInfpas)-10)))
		cDsLcDes:=	AllTrim(SubStr(cInfpas,AT('<XLOCDEST>'			,cInfpas)+10,((AT('</XLOCDEST>'		,cInfpas))-AT('<XLOCDEST>'		,cInfpas)-10)))
		//	InformaÁıes do Passageiro
		cInfpsgo:=	AllTrim(SubStr(cXml,AT('<INFPASSAGEIRO>'		,cXml),((AT('</INFPASSAGEIRO>'		,cXml)+16)-AT('<INFPASSAGEIRO>'	,cXml))))
		cNomePsg:=	AllTrim(SubStr(cInfpsgo,AT('<XNOME>'			,cInfpsgo)+07,((AT('</XNOME>'		,cInfpsgo))-AT('<XNOME>'		,cInfpsgo)-07)))
		cTDocPsg:=	AllTrim(SubStr(cInfpsgo,AT('<TPDOC>'			,cInfpsgo)+07,((AT('</TPDOC>'		,cInfpsgo))-AT('<TPDOC>'		,cInfpsgo)-07)))
		cNDocPsg:=	AllTrim(SubStr(cInfpsgo,AT('<NDOC>'				,cInfpsgo)+06,((AT('</NDOC>'		,cInfpsgo))-AT('<NDOC>'			,cInfpsgo)-06)))
		//	InformaÁıes da Viagem
		cInfvia	:=	AllTrim(SubStr(cXml,AT('<INFVIAGEM>'			,cXml),((AT('</INFVIAGEM>'			,cXml)+12)-AT('<INFVIAGEM>'		,cXml))))
		cCodPerc:=	AllTrim(SubStr(cInfvia,AT('<CPERCURSO>'			,cInfvia)+11,((AT('</CPERCURSO>'	,cInfvia))-AT('<CPERCURSO>'		,cInfvia)-11)))
		cDesPerc:=	AllTrim(SubStr(cInfvia,AT('<XPERCURSO>'			,cInfvia)+11,((AT('</XPERCURSO>'	,cInfvia))-AT('<XPERCURSO>'		,cInfvia)-11)))
		cDt_Hr	:=	AllTrim(SubStr(cInfvia,AT('<DHVIAGEM>'			,cInfvia)+10,(AT('</DHVIAGEM>'		,cInfvia)-(AT('<DHVIAGEM>'		,cInfvia)+10))))
		dDtViage:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
		cHrViage:=	SubStr(cDt_Hr,12,5)
		cPrefixo:=	AllTrim(SubStr(cInfvia,AT('<PREFIXO>'			,cInfvia)+09,(AT('</PREFIXO>'		,cInfvia)-(AT('<PREFIXO>'		,cInfvia)+09))))
		//	InformaÁıes do Valor do BPe
		cInfvlr	:=	AllTrim(SubStr(cXml,AT('<INFVALORBPE>'			,cXml),((AT('</INFVALORBPE>'		,cXml)+14)-AT('<INFVALORBPE>'	,cXml))))
		nVBP	:=	Val(AllTrim(SubStr(cInfvlr,AT('<VBP>'			,cInfvlr)+05,((AT('</VBP>'			,cInfvlr))-AT('<VBP>'			,cInfvlr)-05))))	//	Valor Bruto
		nVDesc	:=	Val(AllTrim(SubStr(cInfvlr,AT('<VDESCONTO>'		,cInfvlr)+11,((AT('</VDESCONTO>'	,cInfvlr))-AT('<VDESCONTO>'		,cInfvlr)-11))))
		nVPgto	:=	Val(AllTrim(SubStr(cInfvlr,AT('<VPGTO>'			,cInfvlr)+07,((AT('</VPGTO>'		,cInfvlr))-AT('<VPGTO>'			,cInfvlr)-07))))	//	Valor Pagamento
		cTpDesc	:=	AllTrim(SubStr(cInfvlr,AT('<TPDESCONTO>'		,cInfvlr)+12,((AT('</TPDESCONTO>'	,cInfvlr))-AT('<TPDESCONTO>'	,cInfvlr)-12)))
		nVComp	:=	Val(AllTrim(SubStr(cInfvlr,AT('<VCOMP>'			,cInfvlr)+07,((AT('</VCOMP>'		,cInfvlr))-AT('<VCOMP>'			,cInfvlr)-07))))
		//	Componentes do valor (Taxa, Seguro, Pedagio)
		cInfVl1	:=	AllTrim(SubStr(cInfvlr,AT('</VCOMP>'			,cInfvlr)+08,((AT('</INFVALORBPE>'	,cInfvlr)+14)-AT('<INFVALORBPE>',cInfvlr))))
		If	AT('<VCOMP>'			,cInfVl1)	>	0
			cTpComp1:=	AllTrim(SubStr(cInfVl1,AT('<TPCOMP>'		,cInfVl1)+08,((AT('</TPCOMP>'		,cInfVl1))-AT('<TPCOMP>'		,cInfVl1)-08)))
			nVComp1	:=	Val(AllTrim(SubStr(cInfVl1,AT('<VCOMP>'		,cInfVl1)+07,((AT('</VCOMP>'		,cInfVl1))-AT('<VCOMP>'			,cInfVl1)-07))))
		EndIf
		//	Componentes do valor (Taxa, Seguro, Pedagio)
		cInfVl2	:=	AllTrim(SubStr(cInfVl1,AT('</VCOMP>'			,cInfVl1)+08,((AT('</INFVALORBPE>'	,cInfVl1)+14)-AT('<INFVALORBPE>',cInfVl1))))
		If	AT('<VCOMP>'			,cInfVl2)	>	0
			cTpComp2:=	AllTrim(SubStr(cInfVl2,AT('<TPCOMP>'		,cInfVl2)+08,((AT('</TPCOMP>'		,cInfVl2))-AT('<TPCOMP>'		,cInfVl2)-08)))
			nVComp2	:=	Val(AllTrim(SubStr(cInfVl2,AT('<VCOMP>'		,cInfVl2)+07,((AT('</VCOMP>'		,cInfVl2))-AT('<VCOMP>'			,cInfVl2)-07))))
		EndIf
		//	Componentes do valor (Taxa, Seguro, Pedagio)
		cInfVl3	:=	AllTrim(SubStr(cInfVl2,AT('</VCOMP>'			,cInfVl2)+08,((AT('</INFVALORBPE>'	,cInfVl2)+14)-AT('<INFVALORBPE>',cInfVl2))))
		If	AT('<VCOMP>'			,cInfVl3)	>	0
			cTpComp3:=	AllTrim(SubStr(cInfVl3,AT('<TPCOMP>'		,cInfVl3)+08,((AT('</TPCOMP>'		,cInfVl3))-AT('<TPCOMP>'		,cInfVl3)-08)))
			nVComp3	:=	Val(AllTrim(SubStr(cInfVl3,AT('<VCOMP>'		,cInfVl3)+07,((AT('</VCOMP>'		,cInfVl3))-AT('<VCOMP>'			,cInfVl3)-07))))
		EndIf
		//	InformaÁıes dos Impostos do BPe 
		cInfIcms:=	AllTrim(SubStr(cXml,AT('<ICMS>'					,cXml)+06,(AT('</ICMS>'				,cXml)-(AT('<ICMS>'				,cXml)+06))))
		cCstIcms:=	AllTrim(SubStr(cInfIcms,AT('<CST>'				,cInfIcms)+05,(AT('</CST>'			,cInfIcms)-(AT('<CST>'			,cInfIcms)+05))))
		nPRdBIcm:=	Val(AllTrim(SubStr(cInfIcms,AT('<PREDBC>'		,cInfIcms)+08,(AT('</PREDBC>'		,cInfIcms)-(AT('<PREDBC>'		,cInfIcms)+08)))))
		nVBasIcm:=	Val(AllTrim(SubStr(cInfIcms,AT('<VBC>'			,cInfIcms)+05,(AT('</VBC>'			,cInfIcms)-(AT('<VBC>'			,cInfIcms)+05)))))
		nAliqIcm:=	Val(AllTrim(SubStr(cInfIcms,AT('<PICMS>'		,cInfIcms)+07,(AT('</PICMS>'		,cInfIcms)-(AT('<PICMS>'		,cInfIcms)+07)))))
		nVlrIcms:=	Val(AllTrim(SubStr(cInfIcms,AT('<VICMS>'		,cInfIcms)+07,(AT('</VICMS>'		,cInfIcms)-(AT('<VICMS>'		,cInfIcms)+07)))))
		//	InformaÁıes do Pagamento do BPe
		cInfPag	:=	AllTrim(SubStr(cXml,AT('<PAG>'					,cXml),((AT('</PAG>'				,cXml)+06)-AT('<PAG>'			,cXml))))
		cTPag	:=	AllTrim(SubStr(cInfPag,AT('<TPAG>'				,cInfPag)+06,((AT('</TPAG>'			,cInfPag))-AT('<TPAG>'			,cInfPag)-06)))
		nVPag	:=	Val(AllTrim(SubStr(cInfPag,AT('<VPAG>'			,cInfPag)+06,((AT('</VPAG>'			,cInfPag))-AT('<VPAG>'			,cInfPag)-06))))
		//	INFORMA«’ES DO RETORNO DA SEFAZ
		If	AT('<XMOTIVO>'			,cXml)	>	0
			cMsgRet	:=	AllTrim(SubStr(cXml,AT('<XMOTIVO>'			,cXml)+09,(AT('</XMOTIVO>'			,cXml)-(AT('<XMOTIVO>'			,cXml)+09))))
			cDt_Hr	:=	AllTrim(SubStr(cXml,AT('<DHRECBTO>'			,cXml)+10,(AT('</DHRECBTO>'			,cXml)-(AT('<DHRECBTO>'			,cXml)+10))))
			If	cMsgRet	==	"AUTORIZADO O USO DO BP-E" .Or. cMsgRet	==	"AUTORIZADO O USO DO BP-E. AUTORIZA«√O FORA DO PRAZO";
			.Or.cMsgRet	==	"AUTORIZADO O USO DO BP-E. AUTORIZA√ß√£O FORA DO PRAZO"
				cSitSefaz	:=	"1"
				dDtAut		:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
				cHrAut		:=	SubStr(cDt_Hr,12,5)
			Else
				cSitSefaz	:=	"2"
			EndIf
		EndIf
		//////////////////////////////////////////////////////////////////////////////////////////////////////////
		//	GRAVA REGISTROS NA TABELA ZI5 - IMPORTA«√O DO BPe													//
		//////////////////////////////////////////////////////////////////////////////////////////////////////////
		If !lAuto
			oObj:IncRegua2("Insere Registro na ZI5-IMPORTA«√O DO BPe ")
		EndIf
		dbSelectArea("ZI5")
		dbSetOrder(1)
		dbGoTop()
		If !dbSeek(xFilial("ZI5") + cSerie + cNumero,.F.)
			RecLock("ZI5",.T.)
				/*	INFORMA«’ES IMPORTA«√O										*/
				ZI5->ZI5_FILIAL	:=	xFilial("ZI5")	/*	Filial do Registro imp	*/
				ZI5->ZI5_IMP001	:=	dDataImp		/*	Data Exec. Importacao	*/
				ZI5->ZI5_IMP002	:=	cTimeImp		/*	Hora Exec. Importacao	*/
				ZI5->ZI5_IMP003	:=	cDirXml			/*	Endereco Arq. Importado	*/
				ZI5->ZI5_IMP004	:=	cNomeArq		/*	Nome do Arquivo Import	*/
				ZI5->ZI5_IMP005	:=	cTipoImp		/*	Tipo de ImportaÁ„o		*/
				ZI5->ZI5_IMP006 :=	'1'				/*	Status da ImportaÁ„o	*/
				/*	IDENTIFICA«√O DO BPe										*/
				ZI5->ZI5_IMP000 :=	cXmlOrig		/*	Cont. Xml Remessa do BPe*/
				ZI5->ZI5_RET000 :=	"0"				/*	Status AutorizaÁ„o BPe	*/
				ZI5->ZI5_IDE000	:=	cChave			/*	Chave Numerica do BPe	*/						
				ZI5->ZI5_IDE001	:=	cSerie			/*	SeriedoBPe				*/
				ZI5->ZI5_IDE002	:=	cNumero			/*	NumerodoBPe				*/
				ZI5->ZI5_IDE003	:=	dDataEmi		/*	DatadeEmissaodoBPe		*/
				ZI5->ZI5_IDE004	:=	cHoraEmi		/*	HoradeEmissaodoBPe		*/
				/*	IDENTIFICA«√O DA PASSAGEM									*/
				ZI5->ZI5_PAS000 :=	cCdLcOri		/*	Cod. Local Orig. Viagem	*/
				ZI5->ZI5_PAS001 :=	cDsLcOri		/*	Descr. Loc. Ori. Viagem	*/
				ZI5->ZI5_PAS002	:=	cCdLcDes		/*	Cod. Local Dest. Viagem	*/						
				ZI5->ZI5_PAS003	:=	cDsLcDes		/*	Descr. Loc. Des. Viagem */
				/*	IDENTIFICA«√O DO PASSAGEIRO									*/
				ZI5->ZI5_PSG000 :=	cCdLcOri		/*	Nome do Passageiro		*/
				ZI5->ZI5_PSG001 :=	cDsLcOri		/*	Tipo Doc. Passageiro	*/
				ZI5->ZI5_PSG002	:=	cCdLcDes		/*	Numero Doc. Passageiro	*/
				/*	IDENTIFICA«√O DA VIAGEM										*/
				ZI5->ZI5_VIA000 :=	cCodPerc		/*	Codigo do percurso		*/
				ZI5->ZI5_VIA001 :=	cDesPerc		/*	DescriÁ„o do percurso	*/
				ZI5->ZI5_VIA002	:=	dDtViage		/*	Data da Viagem			*/						
				ZI5->ZI5_VIA003	:=	cHrViage		/*	Hora da Viagem			*/
				ZI5->ZI5_VIA004	:=	cPrefixo		/*	CÛdigo da Linha/Prefixo	*/
				/*	VALORES DA PASSAGEM											*/
				//ZI5->ZI5_VLR000 :=	nVBP		/*	Valor bilhete passagem	*/
				ZI5->ZI5_VLR000 :=	nVPgto			/*	Valor bilhete passagem	*/
				ZI5->ZI5_VLR001 :=	nVDesc			/*	Valor do desconto		*/
				ZI5->ZI5_VLR002	:=	nVComp			/*	Valor da compra			*/
				
				If		cTpComp1	=	'05'
					ZI5->ZI5_VLR005	:=	nVComp1	/*	Valor da taxa			*/
				ElseIf	cTpComp2	=	'05'
					ZI5->ZI5_VLR005	:=	nVComp2	/*	Valor da taxa			*/
				ElseIf	cTpComp3	=	'05'
					ZI5->ZI5_VLR005	:=	nVComp3	/*	Valor da taxa			*/
				EndIf
				If		cTpComp1	=	'04'
					ZI5->ZI5_VLR006	:=	nVComp1	/*	Valor do seguro			*/
				ElseIf	cTpComp2	=	'04'
					ZI5->ZI5_VLR006	:=	nVComp2	/*	Valor do seguro			*/
				ElseIf	cTpComp3	=	'04'
					ZI5->ZI5_VLR006	:=	nVComp3	/*	Valor do seguro			*/
				EndIf
				ZI5->ZI5_VLR007	:=	0	/*	Valor do pedagio		*/
				
				/*	IMPOSTOS DA PASSAGEM										*/
				ZI5->ZI5_TRB000 :=	cCstIcms		/*	CST ICMS20				*/
				ZI5->ZI5_TRB001 :=	nPRdBIcm		/*	% REDUCAO DA BASE ICMS	*/
				ZI5->ZI5_TRB002	:=	nVBasIcm		/*	VALOR DA BASE DO ICMS	*/
				ZI5->ZI5_TRB003	:=	nAliqIcm		/*	ALIQUOTA DO ICMS		*/
				ZI5->ZI5_TRB004	:=	nVlrIcms		/*	VALOR DO ICMS			*/
				/*	VALOR PAGO													*/
				ZI5->ZI5_VLR003 :=	cTPag			/*	Tipo de Pagamento		*/
				ZI5->ZI5_VLR004 :=	nVPag			/*	Valor do Pagamento		*/
				ZI5->ZI5_VLR008	:=	cTpDesc			/*	Tipo do Desconto		*/
				/*	INFORMA«’ES DO RETORNO DA SEFAZ								*/
				If	!Empty(cMsgRet)
					If	cSitSefaz	==	"1"
						ZI5->ZI5_IMP006 :=	'2'			/*	Status da ImportaÁ„o	*/
						ZI5->ZI5_IMP007 :=	cXmlOrig	/*	Cont. Xml Retorno do BPe*/
						ZI5->ZI5_IDE000	:=	cChave		/*	Chave Numerica do BPe	*/
						ZI5->ZI5_RET000 :=	cSitSefaz	/*	Status AutorizaÁ„o BPe	*/
						ZI5->ZI5_RET001	:=	dDtAut		/*	Data da AutorizaÁ„o		*/
						ZI5->ZI5_RET002	:=	cHrAut		/*	Hora da AutorizaÁ„o		*/
					Else
						ZI5->ZI5_IMP006 :=	'2'			/*	Status da ImportaÁ„o	*/
						ZI5->ZI5_IMP007 :=	cXmlOrig	/*	Cont. Xml Retorno do BPe*/
						ZI5->ZI5_RET000 :=	cSitSefaz	/*	Status AutorizaÁ„o BPe	*/
					EndIf
				EndIf
			MSUNLOCK()
		Else
			If	ZI5->ZI5_IDE001	==	cSerie .And. ZI5->ZI5_IDE002	==	cNumero .And. ZI5->ZI5_IDE000	<>	cChave
				RecLock("ZI5",.F.)
					ZI5->ZI5_IDE000	:=	cChave
				MsUnlock()
			EndIf
		EndIf
Case	cTipoImp	==	'2'	//	ImportaÁ„o BPe de Retorno (recebido do Sefaz)
		If !lAuto
			oObj:IncRegua2("Alimentando Vari·veis: ")
		EndIf
		cChave	:=	AllTrim(SubStr(cXml,AT('<CHBPE>'			,cXml)+07,(AT('</CHBPE>'			,cXml)-(AT('<CHBPE>'			,cXml)+07))))
		If	Empty(cChave)
			cChave	:=	SubStr(cNomeArq,Len(cNomeArq) -47,44)
		EndIf
		cDt_Hr	:=	AllTrim(SubStr(cXml,AT('<DHRECBTO>'			,cXml)+10,(AT('</DHRECBTO>'			,cXml)-(AT('<DHRECBTO>'			,cXml)+10))))
		cSerie	:=	SubStr(cChave,023,003)
		cNumero	:=	SubStr(cChave,026,009)
		cMsgRet	:=	AllTrim(SubStr(cXml,AT('<XMOTIVO>'			,cXml)+09,(AT('</XMOTIVO>'			,cXml)-(AT('<XMOTIVO>'			,cXml)+09))))
		If		cMsgRet	==	"AUTORIZADO O USO DO BP-E"
			cSitSefaz	:=	"1"
			dDtAut		:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
			cHrAut		:=	SubStr(cDt_Hr,12,5)
		Else
			cSitSefaz	:=	"2"
		EndIf
		//////////////////////////////////////////////////////////////////////////////////////////////////////////
		//	ALTERA REGISTRO NA TABELA ZI5 - STATUS DO BPe														//
		//////////////////////////////////////////////////////////////////////////////////////////////////////////
		//oObj:IncRegua2("Ajusta Registro na ZI5-IMPORTA«√O DO BPe ")
		dbSelectArea("ZI5")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(xFilial("ZI5") + cSerie + cNumero,.F.)
			If	cSitSefaz	==	"1"
				RecLock("ZI5",.F.)
					ZI5->ZI5_IMP007 :=	cXmlOrig	/*	Cont. Xml Retorno do BPe*/
					ZI5->ZI5_IDE000	:=	cChave		/*	Chave Numerica do BPe	*/
					ZI5->ZI5_RET000 :=	cSitSefaz	/*	Status AutorizaÁ„o BPe	*/
					ZI5->ZI5_RET001	:=	dDtAut		/*	Data da AutorizaÁ„o		*/
					ZI5->ZI5_RET002	:=	cHrAut		/*	Hora da AutorizaÁ„o		*/
				MsUnlock()
			Else
				RecLock("ZI5",.F.)
					ZI5->ZI5_IMP007 :=	cXmlOrig	/*	Cont. Xml Retorno do BPe*/
					ZI5->ZI5_RET000 :=	cSitSefaz	/*	Status AutorizaÁ„o BPe	*/
				MsUnlock()
			EndIf
		EndIf
EndCase
RETURN
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////// FUN«√O DE GRAVA«√O DOS DOCUMENTOS FISCAIS (INTERNALIZA«√O)	//////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION STLFIM022(lAuto)
Private nAliqIcm:= 0
Private cCliente:= ""
Private cLoja	:= ""
Private cTes	:= ""
Private cCf		:= ""
Private cProduto:= ""
Private cLocPad	:= ""
Private cTipoPrd:= ""
Private cGrupPrd:= ""
Private	aRecno	:= {}
Private cQry	:= ""
Private cZI5Trb	:= ""
Private aZI5Ind	:= {}
Private aArqTrb	:= {}
Private cSentido:=	""	//	Sentido da linha
Private	cMatCobr:=	""	//	Matricula do Cobrador
Private	cNomCobr:=	""	//	Nome do Cobrador
cQry	:=	"	SELECT	ISNULL(CAST(CAST(ZI5_IMP000 AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS TXT_XML,*	"
cQry	+=	"	FROM	"	+	RETSQLNAME("ZI5")
cQry	+=	"	WHERE	ZI5_FILIAL	=	 '"	+	cFilAnt + "'"
cQry	+=	"	AND		ZI5_IMP006	<>	''"
cQry	+=	"	AND		ZI5_IMP006	<>	'3'"
cQry	+=	"	AND		ZI5_RET000	=	'1'"
cQry	+=	"	AND		D_E_L_E_T_	=	''"
cZI5Trb	:=	GetNextAlias()
U_Qry2Trb(cQry,cZI5Trb,aZI5Ind,@aArqTrb)
DbSelectArea(cZI5Trb)
dbGoTop()
While !EOF(cZI5Trb)
	If (cZI5Trb)->ZI5_IMP006 == '3'	.OR.	(cZI5Trb)->ZI5_IMP006 == ''
		If !lAuto
			IncProc("")
		EndIf
		dbSkip()
		Loop
	EndIf
	If (cZI5Trb)->ZI5_RET000 <> '1'	//	BPe com rejeiÁ„o na Sefaz
		If !lAuto
			IncProc("")
		EndIf
		dbSkip()
		Loop
	EndIf
	If !lAuto
		IncProc("Gravando Doc: " + (cZI5Trb)->ZI5_IDE000)
	EndIf
	// Define o Cliente e o TES para o registro da tabela SD2
	cCliente:= "00000001"
	cLoja	:= "000 "
	If	(cZI5Trb)->ZI5_VLR000	>	0	//EMPTY((cZI5Trb)->ZI5_VLR008)
		iF (cZI5Trb)->ZI5_TRB001	<>	0
			If DtoS((cZI5Trb)->ZI5_IDE003) <= "20210507"
				cTes	:=	'509'
			Else
				cTes	:=	'626'
			EndIf
		else
			cTes	:=	'617'
		EndIf
	Else
		cTes	:=	'624'
	EndIf	
	cProduto:= "180000001038"
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SF4") + cTes,.F.)
		cCf	:=	SF4->F4_CF
	EndIf
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	If	dbSeek(xFilial("SB1") + cProduto,.F.)
		cLocPad	:=	B1_LOCPAD
		cTipoPrd:=	B1_TIPO
		cGrupPrd:=	B1_GRUPO
	EndIf
	BEGIN TRANSACTION
	//	INSERE REGISTRO NA TABELA SF2 (DOCUMENTOS DE SAÕDA)
	dbSelectArea("SF2")
	SET FILTER TO F2_ESPECIE = 'BPE'
	dbSetOrder(2)
	dbGoTop()
	If !dbSeek(	SubStr(xFilial("SF2")			+	Space(06),1,6 )	+	;
				SubStr(cCLiente	 				+	Space(08),1,8 )	+	;
				SubStr(cLoja					+	Space(04),1,4 )	+	;
				SubsTr((cZI5Trb)->ZI5_IDE002	+	Space(09),1,9)	+	;
				SubStr((cZI5Trb)->ZI5_IDE001	+	Space(03),1,3))
		RECLOCK('SF2',.T.)
		SF2->F2_FILIAL	:=	xFilial("SF2")
		SF2->F2_DOC		:=	(cZI5Trb)->ZI5_IDE002
		SF2->F2_SERIE	:=	(cZI5Trb)->ZI5_IDE001
		SF2->F2_EMISSAO	:=	(cZI5Trb)->ZI5_IDE003
		SF2->F2_CLIENTE	:=	cCliente
		SF2->F2_LOJA	:=	cLoja
		SF2->F2_EST		:=	'RS'
		SF2->F2_ESPECIE	:=	'BPE'
		SF2->F2_COND	:=	'001'
		SF2->F2_VALICM	:=	(cZI5Trb)->ZI5_TRB004
		SF2->F2_BASEICM	:=	(cZI5Trb)->ZI5_TRB002
		SF2->F2_DESCONT	:=	(cZI5Trb)->ZI5_VLR001
		//If	(cZI5Trb)->ZI5_TRB002	<>	0
			SF2->F2_VALMERC	:=	(cZI5Trb)->ZI5_VLR000
			SF2->F2_VALBRUT	:=	(cZI5Trb)->ZI5_VLR000
		//Else
		//	SF2->F2_VALMERC	:=	(cZI5Trb)->ZI5_VLR004
		//	SF2->F2_VALBRUT	:=	(cZI5Trb)->ZI5_VLR004
		//EndIf
		SF2->F2_TIPO	:=	'N'
		SF2->F2_MOEDA	:=	1
		SF2->F2_CHVNFE	:=	(cZI5Trb)->ZI5_IDE000
		SF2->F2_HORNFE	:=	(cZI5Trb)->ZI5_IDE004
		SF2->F2_DAUTNFE	:=	(cZI5Trb)->ZI5_RET001
		SF2->F2_HAUTNFE	:=	(cZI5Trb)->ZI5_RET002
		SF2->F2_CMUNOR	:=	SubStr((cZI5Trb)->ZI5_PAS000,3,5)
		SF2->F2_CMUNDE	:=	SubStr((cZI5Trb)->ZI5_PAS002,3,5)
		MSUNLOCK()
	EndIf
	//	INSERE REGISTRO NA TABELA SD2 (ITENS DO DOCUMENTO DE SAÕDA)
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbGoTop()
	If !dbSeek(	SubStr(xFilial("SD2")			+	Space(06),1,6)	+	;
				SubStr((cZI5Trb)->ZI5_IDE002	+	Space(09),1,9)	+	;
				SubStr((cZI5Trb)->ZI5_IDE001	+	Space(03),1,3)	+	;
				SubStr(cCLiente					+	Space(08),1,8)	+	;
				SubStr(cLoja					+	Space(04),1,4)	+	;
				SubStr(cProduto					+	Space(15),1,15)	+	;
				"01")
		RECLOCK('SD2',.T.)
		SD2->D2_FILIAL	:=	xFilial("SD2")
		SD2->D2_ITEM	:=	"01"
		SD2->D2_COD		:=	cProduto
		SD2->D2_QUANT	:=	1
		SD2->D2_UM		:=	"UN"
		If	cTes	=	'624'
			SD2->D2_PRCVEN	:=	0
			SD2->D2_TOTAL	:=	0
			SD2->D2_VALBRUT	:=	0
		Else
			SD2->D2_PRCVEN	:=	(cZI5Trb)->ZI5_VLR002	//((cZI5Trb)->ZI5_VLR000 - (cZI5Trb)->ZI5_VLR001)
			SD2->D2_TOTAL	:=	(cZI5Trb)->ZI5_VLR000	//((cZI5Trb)->ZI5_VLR000 - (cZI5Trb)->ZI5_VLR001)
			SD2->D2_VALBRUT	:=	(cZI5Trb)->ZI5_VLR000
		EndIf
		SD2->D2_VALICM	:=	(cZI5Trb)->ZI5_TRB004
		SD2->D2_TES		:=	cTes
		SD2->D2_CF		:=	cCf
		SD2->D2_PICM	:=	(cZI5Trb)->ZI5_TRB003
		SD2->D2_CLIENTE	:=	cCliente
		SD2->D2_LOJA	:=	cLoja
		SD2->D2_DOC		:=	(cZI5Trb)->ZI5_IDE002
		SD2->D2_LOCAL	:=	cLocPad 
		SD2->D2_SERIE	:=	(cZI5Trb)->ZI5_IDE001
		SD2->D2_TP		:=	cTipoPrd
		SD2->D2_EMISSAO	:=	(cZI5Trb)->ZI5_IDE003
		SD2->D2_GRUPO	:=	cGrupPrd
		SD2->D2_TIPO	:=	"N"
		SD2->D2_EST		:=	'RS'
		SD2->D2_ORIGLAN	:=	"LF"
		SD2->D2_BASEICM	:=	(cZI5Trb)->ZI5_TRB002
		SD2->D2_DESCON	:=	(cZI5Trb)->ZI5_VLR001
		SD2->D2_CLASFIS	:=	"0"	+	(cZI5Trb)->ZI5_TRB000
		MSUNLOCK()
	EndIf
	//	INSERE REGISTRO NA TABELA SE1 (CONTAS A RECEBER)
	/*
	If	Posicione("SF4",1,xFilial("SF4") + cTes,"F4_DUPLIC")	=	"S"
		dbSelectArea("SE1")
		dbSetOrder(1)
		dbGoTop()
		If !dbSeek(	SubStr(xFilial("SE1")	+	Space(06),1,6) +	;
					SubStr(ZI5->ZI5_IDE001	+	Space(03),1,3) +	;
					SubStr(ZI5->ZI5_IDE002	+	Space(09),1,9)	+	;
					Space(2) + "BPE")
			RECLOCK('SE1',.T.)
			SE1->E1_FILIAL	:=	xFilial("SE1")
			SE1->E1_PREFIXO	:=	ZI5->ZI5_IDE001
			SE1->E1_NUM		:=	ZI5->ZI5_IDE002
			SE1->E1_TIPO	:=	"BPE"
			SE1->E1_NATUREZ	:=	SuperGetMV("ST_NATBPeA",.F.,"E0110501",)
			SE1->E1_CLIENTE	:=	cCliente
			SE1->E1_LOJA	:=	cLoja
			SE1->E1_NOMCLI	:=	Posicione("SA1",1,xFilial("SA1") + cCliente + cLoja,"A1_NOME")
			SE1->E1_EMISSAO	:=	ZI5->ZI5_IDE003
			SE1->E1_VENCTO	:=	ZI5->ZI5_IDE003 + 10
			SE1->E1_VENCREA	:=	ZI5->ZI5_IDE003 + 10
			SE1->E1_VALOR	:=	ZI5->ZI5_VLR002
			SE1->E1_EMIS1	:=	ZI5->ZI5_IDE003
			SE1->E1_SALDO	:=	ZI5->ZI5_VLR002
			SE1->E1_VENCORI	:=	ZI5->ZI5_IDE003 + 10
			SE1->E1_MOEDA	:=	1
			SE1->E1_VLCRUZ	:=	ZI5->ZI5_VLR002
			SE1->E1_STATUS	:=	"A"
			SE1->E1_ORIGEM	:=	"FINA040"
			SE1->E1_FLUXO	:=	"S"
			MSUNLOCK()
		EndIf
	EndIf
	*/
	//	EDITA REGISTRO DA TABELA SZ7, IDENTIFICANDO N⁄MERO DO DOCUMENTO FISCAL
	cQry	:=	"	SELECT	R_E_C_N_O_	"
	cQry	+=	"	FROM	"	+	RetSqlName("SZ7")	+	"	"
	cQry	+=	"	WHERE	Z7_FILIAL		=	'"	+	(cZI5Trb)->ZI5_FILIAL	+	"'	"
	cQry	+=	"	AND		Z7_PSG			=	'P'	"
	cQry	+=	"	AND		Z7_DATA			=	'"	+	DtoS((cZI5Trb)->ZI5_IDE003)	+	"'	"
	cQry	+=	"	AND		Z7_SERIE		=	'"	+	(cZI5Trb)->ZI5_IDE001	+	"'	"
	cQry	+=	"	AND		'"	+	(cZI5Trb)->ZI5_IDE002	+	"'	BETWEEN	Z7_INI	AND	Z7_FIN	"
	cQry	+=	"	AND		"	+	RetSqlName("SZ7")	+	".D_E_L_E_T_	=	''"
	aRecno := U_Qry2Array(cQry)
	If Len(aRecno) > 0
		dbSelectArea("SZ7")
		dbGoTop()
		dbGoTo(aRecno[1,1])
		If	SZ7->Z7_SERIE	==	(cZI5Trb)->ZI5_IDE001	.AND.	(SZ7->Z7_INI	>=	(cZI5Trb)->ZI5_IDE002	.OR.	SZ7->Z7_FIN	<=	(cZI5Trb)->ZI5_IDE002)
			Reclock("SZ7",.F.)
			If	SZ7->Z7_INI	==	SZ7->Z7_FIN
				SZ7->Z7_SERNOTA	:=	(cZI5Trb)->ZI5_IDE001
				SZ7->Z7_NOTA	:=	(cZI5Trb)->ZI5_IDE002
				If	!Empty(SZ7->Z7_NFS)
					SZ7->Z7_NFS	:=	Alltrim(SZ7->Z7_NFS) + CRLF	+	"NUM_BPE: "	+	(cZI5Trb)->ZI5_IDE002 +	" CHAVE_BPE: "	+	(cZI5Trb)->ZI5_IDE000	+ CRLF
				Else
					SZ7->Z7_NFS	:=	"NUM_BPE: "	+	(cZI5Trb)->ZI5_IDE002 +	" CHAVE_BPE: "	+	(cZI5Trb)->ZI5_IDE000	+ CRLF
				EndIf
			Else
				If	!Empty(SZ7->Z7_NFS)
					SZ7->Z7_NFS	:=	Alltrim(SZ7->Z7_NFS) + CRLF	+	"NUM_BPE: "	+	(cZI5Trb)->ZI5_IDE002 +	" CHAVE_BPE: "	+	(cZI5Trb)->ZI5_IDE000	+ CRLF
				Else
					SZ7->Z7_NFS	:=	"NUM_BPE: "	+	(cZI5Trb)->ZI5_IDE002 +	" CHAVE_BPE: "	+	(cZI5Trb)->ZI5_IDE000	+ CRLF
				EndIf
			EndIf
			MsUnlock()
		EndIF
	Else
		//	Identifica o sentido da viagem
		cSentido	:=	""
		dbSelectArea("SZ4")
		dbSetOrder(1)
		dbgoTop()
		If dbSeek(xFilial("SZ4") + (cZI5Trb)->ZI5_VIA004,.T.)
			While	!EOF("SZ4")	.And.	cSentido	=	''
				If	SZ4->Z4_FILIAL	=	(cZI5Trb)->ZI5_FILIAL	.And.	;
					SZ4->Z4_COD		=	(cZI5Trb)->ZI5_VIA004	.And.	;
					SZ4->Z4_CDMUNOR	=	(cZI5Trb)->ZI5_PAS000	.And.	;
					SZ4->Z4_CDMDEST	=	(cZI5Trb)->ZI5_PAS002
						cSentido	:=	SZ4->Z4_SENTIDO
				EndIf
				dbSkip()
			EndDo
		EndIf
		//	Identifica o cobrador
		cNomCobr	:=	AllTrim(UPPER(SubStr((cZI5Trb)->TXT_XML,( AT( 'OPERADOR:',(cZI5Trb)->TXT_XML ) + 09 ),	( AT( '</infCpl>',(cZI5Trb)->TXT_XML ) - ( AT( 'OPERADOR:',(cZI5Trb)->TXT_XML ) + 09))	)))
		If	AT('|',cNomCobr)
			cNomCobr	:=	SubStr(cNomCobr,1,( AT( '|',cNomCobr ) - 1 ) )
		EndIf
		dbSelectArea("SRA")
		dbSetOrder(3)
		dbgoTop()
		If dbSeek(xFilial("SRA") + cNomCobr,.T.)
			While	!EOF("SRA")	.And.	SRA->RA_FILIAL = (cZI5Trb)->ZI5_FILIAL	.And.	SubStr(	SRA->RA_NOME,1,len( cNomCobr ) ) = cNomCobr 	
				dbSelectArea("SZ2")
				dbSetOrder(1)
				dbGoTop()
				While	!EOF("SZ2")	.And. SZ2->Z2_FILIAL	=	(cZI5Trb)->ZI5_FILIAL
					If	SZ2->Z2_MAT	=	SRA->RA_MAT
						cMatCobr	:=	SRA->RA_MAT
						cNomCobr	:=	SRA->RA_NOME
					EndIf
					dbSkip()
				EndDo
				dbSelectArea("SRA")
				dbSkip()
			EndDo
		EndIf
		//	INSERE REGISTRO DA TABELA SZ7
		/*
		Reclock("SZ7",.T.)
		Z7_FILIAL	:=	xFilial("SZ7")
		Z7_COD		:=	GetSxeNum("SZ7","Z7_COD")
		Z7_DATA		:=	(cZI5Trb)->ZI5_IDE003
		Z7_SERIE	:=	(cZI5Trb)->ZI5_IDE001
		Z7_TPMOV	:=	'B'
		Z7_PSG		:=	'P'
		Z7_INI		:=	(cZI5Trb)->ZI5_IDE002
		Z7_FIN		:=	(cZI5Trb)->ZI5_IDE002
		Z7_SIT		:=	'N'
		Z7_LINHA	:=	(cZI5Trb)->ZI5_VIA004
		Z7_MODALID	:=	'001'
		Z7_SENTIDO	:=	cSentido
		Z7_DTVIAG	:=	(cZI5Trb)->ZI5_VIA002
		Z7_QUANT	:=	1
		Z7_TOTAL	:=	(cZI5Trb)->ZI5_VLR004
		Z7_TARIFA	:=	(cZI5Trb)->ZI5_VLR002
		Z7_TAXA		:=	(cZI5Trb)->ZI5_VLR005
		Z7_SEGURO	:=	(cZI5Trb)->ZI5_VLR006
		Z7_PEDAGIO	:=	(cZI5Trb)->ZI5_VLR007
		Z7_HRINI	:=	(cZI5Trb)->ZI5_VIA003
		Z7_HRFIN	:=	(cZI5Trb)->ZI5_VIA003
		Z7_HRREG	:=	(cZI5Trb)->ZI5_VIA003
		Z7_NDOCPG	:=	(cZI5Trb)->ZI5_PSG002
		Z7_DESC		:=	(cZI5Trb)->ZI5_VLR001
		Z7_TOTPSG	:=	(cZI5Trb)->ZI5_VLR000
		Do Case
			Case	(cZI5Trb)->ZI5_VLR003	=	'99'
				Z7_TPISEN	:=	'04'	//	VALE TRANSPORTE NFC
			Case	(cZI5Trb)->ZI5_VLR003	=	'01'	.AND.	(cZI5Trb)->ZI5_VLR008	=	'02'
				Z7_TPISEN	:=	'03'	//	IDOSO / APOSENTADO / PENSIONISTA
			Case	(cZI5Trb)->ZI5_VLR003	=	'01'	.AND.	(cZI5Trb)->ZI5_VLR008	=	'08'
				Z7_TPISEN	:=	'02'	//	POLICIAIS MILITARES
			Case	(cZI5Trb)->ZI5_VLR003	=	'01'	.AND.	(cZI5Trb)->ZI5_VLR008	=	'04'
				Z7_TPISEN	:=	'01'	//	DEFICIENTES
			Otherwise
				Z7_TPISEN	:=	'00'	//	SEM ISEN«√O
		EndCase
		Z7_DATABAS	:=	StoD("        ")
		Z7_COBRADO	:=	cMatCobr
		Z7_CARRO	:=	""
		Z7_STATUS	:=	""
		Z7_PROCESS	:=	"S"
		//SZ7->Z7_NOMCOBR	:=	cNomCobr
		SZ7->Z7_SERNOTA	:=	(cZI5Trb)->ZI5_IDE001
		SZ7->Z7_NOTA	:=	(cZI5Trb)->ZI5_IDE002		
		SZ7->Z7_NFS	:=	"NUM_BPE: "	+	(cZI5Trb)->ZI5_IDE002 +	" CHAVE_BPE: "	+	(cZI5Trb)->ZI5_IDE000	+ CRLF
		SZ7->Z7_CHVBPE	:=	(cZI5Trb)->ZI5_IDE000
		MsUnlock()
		*/
		Do While ( __lSx8 )
			ConfirmSX8()
		EndDo
	EndIf
	// EDITA REGISTRO DA TABELA ZI5, IDENTIFICANDO PROCEDIMENTO DE GRAVA«√O REALIZADO
	dbSelectArea("ZI5")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek((cZI5Trb)->ZI5_FILIAL + (cZI5Trb)->ZI5_IDE001 + (cZI5Trb)->ZI5_IDE002)
		Reclock("ZI5",.F.)
			ZI5->ZI5_IMP006 := '3'
		MsUnlock()
	EndIf
	END	TRANSACTION
	dbSelectArea((cZI5Trb))
	dbSkip()
EndDo

RETURN()
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////// REPROCESSA LIVROS FISCAIS	//////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION	STLFIM023(lAuto)	

Local	aParam		:=	array(11)
Local	lRotAut		:=	.T.
Local 	nNf
If lAuto
	//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '010100' USER 'Administrador' PASSWORD '@YL@123' TABLES 'SF2,SD2,CD2,SF3,SFT'
EndIf

If !lAuto
	cQueryQtd :=	"SELECT			COUNT(ZI5_IDE002) AS 'QUANT'	"
	cQueryQtd +=	"FROM			"	+	RetSqlName("ZI5")	+	" "
	cQueryQtd +=	"LEFT JOIN		"	+	RetSqlName("SF3")	+	" "
	cQueryQtd +=	"ON				F3_FILIAL			=	ZI5_FILIAL	"
	cQueryQtd +=	"AND			F3_CHVNFE			=	ZI5_IDE000	"
	cQueryQtd +=	"AND			"	+	RetSqlName("SF3")	+	".D_E_L_E_T_	=	''	"
	cQueryQtd +=	"WHERE			ZI5_IDE003			>=	'20201201'	"
	cQueryQtd +=	"AND			"	+	RetSqlName("ZI5")	+	".D_E_L_E_T_	=	''	"
	cQueryQtd +=	"AND			F3_FILIAL			IS	NULL	"
	aQuantBpe := U_Qry2Array(cQueryQtd)
	ProcRegua(aQuantBpe[1,1])
EndIf

//	DEFINE INTERVALO DE DATAS A REPROCESSAR
cQuery :=	"SELECT			DISTINCT	ZI5_IDE003	"
cQuery +=	"FROM			"	+	RetSqlName("ZI5")	+	" "
cQuery +=	"LEFT JOIN		"	+	RetSqlName("SF3")	+	" "
cQuery +=	"ON				F3_FILIAL			=	ZI5_FILIAL	"
cQuery +=	"AND			F3_CHVNFE			=	ZI5_IDE000	"
cQuery +=	"AND			"	+	RetSqlName("SF3")	+	".D_E_L_E_T_	=	''	"
cQuery +=	"WHERE			ZI5_IDE003			>=	'20201201'	"
cQuery +=	"AND			"	+	RetSqlName("ZI5")	+	".D_E_L_E_T_	=	''	"
cQuery +=	"AND			F3_FILIAL			IS	NULL	"
cQuery +=	"GROUP BY		ZI5_IDE003	"
cQuery +=	"ORDER BY		ZI5_IDE003	"
aDataRepr := U_Qry2Array(cQuery)

For nD = 1	To Len(aDataRepr)

	cQuery	:=	"SELECT			DISTINCT	ZI5_IDE001,ZI5_IDE002	"
	cQuery	+=	"FROM			"	+	RetSqlName("ZI5")	+	" "
	cQuery	+=	"LEFT JOIN		"	+	RetSqlName("SF3")	+	" "
	cQuery	+=	"ON				F3_FILIAL			=	ZI5_FILIAL	"
	cQuery	+=	"AND				F3_CHVNFE			=	ZI5_IDE000	"
	cQuery	+=	"AND				F3_ESPECIE			=	'BPE'	"
	cQuery	+=	"AND				F3_CFO				>=	'5000'	"
	cQuery	+=	"AND				"	+	RetSqlName("SF3")	+	".D_E_L_E_T_	=	''	"
	cQuery	+=	"WHERE			ZI5_IDE003			=	'" + DtoS(aDataRepr[nD,1]) + "'	"
	cQuery	+=	"AND				"	+	RetSqlName("ZI5")	+	".D_E_L_E_T_	=	''	"
	cQuery	+=	"AND				F3_FILIAL			IS	NULL	"
	cQuery	+=	"GROUP BY		ZI5_IDE001,ZI5_IDE002	"
	cQuery	+=	"ORDER BY		ZI5_IDE001,ZI5_IDE002	"
	aDadosNF:=	U_Qry2Array(cQuery)

	For nNF = 1	To Len(aDadosNF)
		If !lAuto
			IncProc("DATA: "+ DtoC(aDataRepr[nD,1]) +" - SERIE/BPE:" + aDadosNF[nNF,1] + "/" + aDadosNF[nNF,2] )
		EndIf
		aParam[1]  := DtoC(aDataRepr[nD,1])	//	Data Inicial
		aParam[2]  := DtoC(aDataRepr[nD,1])	//	Data Final
		aParam[3]  := 2						//	1-Entrada 2-SaÌda 3-Ambos
		aParam[4]  := aDadosNF[nNF,2]		//	Nota Fiscal Incial
		aParam[5]  := aDadosNF[nNF,2]		//	Nota Fiscal Final
		aParam[6]  := aDadosNF[nNF,1]		//	SÈrie Incial
		aParam[7]  := aDadosNF[nNF,1]		//	SÈrie Final
		aParam[8]  := ''					//	Cli/For Inicial
		aParam[9]  := 'ZZZZZZ'				//	Cli/For Final
		aParam[10] := ''					//	Loja Incial
		aParam[11] := 'ZZ'					//	Loja Final
		MATA930(lRotAut,aParam)
	Next nNF
Next nD

If lAuto
	//RESET ENVIRONMENT
EndIf

RETURN()
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////// FUN«√O QUE CRIA PASTAS DE ARQUIVOS NO WINDOWS	//////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION CRIAPASTA(cPasta)
// VERIFICA E CRIA A PASTA SE N√O EXISTIR
If !ExistDir(cPasta)
	If MakeDir(cPasta) <> 0
		ConOut('U_STLFIM02(), CRIAPASTA() - ' + FWTimeStamp(3,Date(),Time()) + ' -  Erro_001: N„o foi possÌvel criar o diretÛrio: ' + cPasta)
	Endif
Endif
RETURN(cPasta)
