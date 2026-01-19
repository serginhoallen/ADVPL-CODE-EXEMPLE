#INCLUDE 'TOTVS.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'PROTHEUS.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³STLFIM01 º Versão 002 ºAutor ³Dario Jr  º Data ³  21/11/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função de importação de arquivo XML de Conhecimento de 	  º±±
±±º          ³ Transporte Eletrônico               						  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PROTHEUS                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºObs:      ³ FUNÇÃO PARAMETRIZADA PARA IMPORTAÇÃO DE:			 		  º±±
±±º          ³ CTe's de saída                      						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºDario Jr  ³ 02/12/17³ Adequação para Importar CTEos (Modelo 67)        º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


USER FUNCTION STLFIM01()
//ALERT("V: 1.04")

Processa({ || STLFIM010()}, 'Aguarde ...', 'Preparação do Processo...',.T.)

//MsgInfo("Importação Concluída.")

//*********************** FALTA EXCLUIR ARQUIVO DA PASTA DE ORIGEM, ******************************************//
//*********************** COLOCANDO-O EM PASTA COMPACTADA DENTRO DA PASTA DE ORIGEM **************************//

Processa({ || CRIACAD()}, 'Processando ...', 'Validação do Cadastro de Clientes...',.T.)

//MsgInfo("Cadastro de Clientes Revisado.")

Processa({ || GRAVADOC()}, 'Processando ...', 'Inclusão de Documento Fiscal...',.T.)

MsgInfo("Documentos Fiscais Incluídos.")

RETURN
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////	FUNÇÃO PARA SELEÇÃO DOS REGISTROS	///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION STLFIM010()

Local	cTitulo		:=	''
Local	cMascara	:=	' *.xml'
Private	aErroCpy	:=	{}
Private	aErroLog	:=	{}
Private	aWarnLog	:=	{}                                     

Private	cEmpresa	:=	cEmpAnt
Private	cXFilial	:=	cFilAnt
Private	cDirXml		:=	''
Private	cArqXml		:=	''
Private	cDirXml1	:=	''
Private	cDirCpy		:=	''
Private	cEndXml		:=	''
Private	cTipNf		:=	''
Private cTipoImp	:=	''
Private cXml	:=	""
Private aXmls	:=	{}


cTipoImp	:=	'2'

//cTitulo	:=	'Diretorio do XML dos Conhecimentos de Transporte Eletrônico'
cDirXml	:=	"\xmlCteFat\"	//cGetFile(cMascara,cTitulo,1,,.F.,nOr(GETF_LOCALHARD,GETF_RETDIRECTORY),.T.,.T.)
cArqXml	:= cDirXml + '*.XML'
aXmls	:=	Directory(cArqXml)
ProcRegua(Len(aXmls))
If Empty(aXmls)
	Alert('Não foram encontrados novos arquivos "*.XML" para Importar')
	//Return()
Endif

// ORGANIZA ARQUIVOS POR EMPRESA/FILIAL
aXmls	:=	STLFIM011(aXmls,cDirXml,cTipoImp,'1')
cDirXml	:=	"\xmlCteFat\em_processo\"
cArqXml	:= cDirXml + '*.XML'
aXmls	:=	Directory(cArqXml)
If Empty(aXmls)
	Alert('Não foram encontrados Conhecimentos para importação na Empresa/Filial Corrente')
	Return()
Endif

For nXml = 1 To Len(aXmls)
	IncProc("Processando Registro nº" + StrZero(nXml,4))
	cXml	:=	MemoRead(cDirXml+aXmls[nXml,1])
	//Alert("Len( cXml ): " + TransForm(Len( cXml ),"@!") )
	//Alert("aXmls[nXml,1]: " + aXmls[nXml,1])
	//	ALIMENTA VARIÁVEIS COM OS DADOS DA Cte
	Processa({ || STLFIM013(UPPER(cXml),cTipoImp,aXmls[nXml,1],cDirXml)}, 'Aguarde ...',  'Alimentando Variáveis...',.T.)
Next nXml

//*********************** EXCLUI ARQUIVOS DA PASTA 'EM PROCESSO', ARQUIVANDO-OS NA PASTA 'PROCESSADOS\FILIAL+MANO+MES'  ******************************************//
STLFIM011( aXmls,cDirXml,cTipoImp,'2' )

//*********************** COLOCANDO-O EM PASTA COMPACTADA DENTRO DA PASTA DE ORIGEM **************************//


RETURN()
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////	FUNÇÃO QUE ORGANIZA ARQUIVOS POR EMPRESA/FILIAL	////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION	STLFIM011(aXmls,cDirXml,cTipoImp,cProc)

Private cXml1	:=	''
// VERIFICA E CRIA A PASTA DE IMPORTAÇÃO SE NÃO EXISTIR
cDirCpy	:=	CRIAPASTA('\XMLCTEFAT')
cDirCpy	:=	CRIAPASTA('\XMLCTEFAT\EM_PROCESSO')
cDirNimp:=	CRIAPASTA('\XMLCTEFAT\NAO_IMPORTADOS')


ProcRegua(Len(aXmls))
For nXml = 1 To Len(aXmls)
	IncProc("Organizando Arquivo nº"  + StrZero(nXml,4))
	If nXml > Len(aXmls)
		Exit
	Endif

	Do Case
		Case	cProc	=	'1'	//	TRIAGEM DOS ARQUIVOS
			//	DEFINE LOCAL DOS ARQUIVOS
			cEndXml := cDirXml + aXmls[ nXml,1]
	
			//	CARREGA OS DADOS DO XML DO DIRETÓRIO DA EMPRESA/FILIAL
			cXml1	:=	MemoRead(cEndXml)
			cXml	:=	UPPER(MemoRead(cEndXml))
			////////////////////////////////////////////// VALIDAÇÃO Cte	//////////////////////////////////////////////
			//	VALIDA SE O CTe PERTENCE REALMENTE A EMPRESA LOGADO, DO CONTRÁRIO, VAI PARA O PRÓXIMO XML
				If cTipoImp == "2"		//	DOCUMENTOS DE SAÍDA
					//	OBTÉM DADOS DO EMITENTE
					cICtemit	:=	AllTrim(SubStr(cXml		,AT('<EMIT>' ,cXml)+06		,((AT('</EMIT>' ,cXml))-(AT('<EMIT>' 		,cXml)+06))))
					cCnpjEmi	:=	AllTrim(SubStr(cICtemit	,AT('<CNPJ>' ,cICtemit)+06	,(AT('</CNPJ>'	,cICtemit)-(AT(	'<CNPJ>'	,cICtemit)+06))))
					//	SE O EMITENTE NÃO CONSTA NO CADASTRO DE EMPRESAS DO PROTHEUS, MOVE O ARQUIVO PARA DIRETÓRIO DE ARQUIVOS NÃO IMPORTADOS
					If Empty(cICtemit) .Or. (cCnpjEmi	<>	SM0->M0_CGC)
						nHand	:=	FCreate( cDirNimp + '\' + aXmls[ nXml,1] )
						If	nHand	<>	-1
							FWrite( nHand,cXml1 )
							FClose( nHand )
							FErase( cEndXml )
						EndIf
						Loop
					Else
					//	SE O EMITENTE CONSTA NO CADASTRO DE EMPRESAS DO PROTHEUS, MOVE O ARQUIVO PARA DIRETÓRIO DE ARQUIVOS EM PROCESSO DE IMPORTAÇÃO
						nHand	:=	FCreate( cDirCpy + '\' + aXmls[ nXml,1] )
						If	nHand	<>	-1
							FWrite( nHand,cXml1 )
							FClose( nHand )
							FErase( cEndXml )
						EndIf
					Endif
				Endif
		Case	cProc	=	'2'	//	MOVE ARQUIVOS PARA DIRETÓRIO DE ARQUIVOS IMPORTADOS (PROCESSADOS)
			//	DEFINE LOCAL DOS ARQUIVOS
			cEndXml := cDirCpy + "\" + aXmls[ nXml,1]
			//	CARREGA OS DADOS DO XML DO DIRETÓRIO DA EMPRESA/FILIAL
			cXml1	:=	MemoRead(cEndXml)
			cXml	:=	UPPER(MemoRead(cEndXml))
			//	OBTÉM DATA DE EMISSÃO, PARA GUARDAR XML POR ANO/MÊS
			dEmissao	:=	SubStr(cXml,AT(	'<DHEMI>'	,cXml) + 7 ,(AT(	'</DHEMI>'	,cXml)-(AT(	'<DHEMI>'	,cXml)+7)))
			dEmissao	:=	StoD(SubStr(dEmissao,1,4) + SubStr(dEmissao,6,2) + SubStr(dEmissao,9,2))
			// VERIFICA E CRIA A PASTA DE DESTINO SE NÃO EXISTIR
			cDirImp	:=	CRIAPASTA('\XMLCTEFAT\PROCESSADOS')
			cDirImp	:=	CRIAPASTA('\XMLCTEFAT\PROCESSADOS\' + AllTrim(SM0->M0_CODFIL) + '_' + StrZero(Year(dEmissao),4) + Strzero(Month(dEmissao),2))
			//	INSERE ARQUIVO NA PASTA DE DESTINO
			nHand	:=	FCreate( cDirImp )
			If	nHand	<>	-1
				FWrite( nHand,cXml1 )
				FClose( nHand )
				FErase( cEndXml )
			EndIf
	End Case
Next nXml

cArquiv	:=	cDirCpy + "\" + "*.XML" //cDirXml + '*.XML'
aXmls	:=	Directory(cArquiv)

RETURN( aXmls )
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////	GERA REGISTRO NO ARQUIVO COM AS INFORMAÇÕES DO Cte	////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION STLFIM013(cXml,cTipoImp,cNomeArq,cDirXml)

Private	cInfCob	:=	""			//	Informações da Cobrança
Private	cInfCrg	:=	""			//	Informações da Carga
Private	cInfCtN	:=	""			//	Informações do Cte Normal e/ou substituto
Private	cInfDoc	:=	""			//	Informações de Documentos da Carga
Private	cInfDocE:=	""			//	Informações do Emissor da Ordem de Coleta
Private	cInfDup	:=	""			//	Informações das duplicatas
Private	cInfFat	:=	""			//	Informações da Fatura
Private	cInfFlu	:=	""			//	Previsão do Fluxo de Carga
Private	cInfIc00:=	""			//	Informações do ICMS Normal
Private	cInfIc20:=	""			//	Informações do ICMS Base Reduzida
Private	cInfIc45:=	""			//	Informações do ICMS Isento, Não Tributado ou Diferido
Private	cInfIc60:=	""			//	Informações do ICMS Cobrado anteriormente por ST
Private	cInfIc90:=	""			//	Informações do ICMS Outros
Private	cInfIcm	:=	""			//	Informações do ICMS
Private	cInfIcOU:=	""			//	Informações do ICMS Outra UF
Private	cInfLacr:=	""			//	Informações dos Lacres do Modal
Private	cInfLUT	:=	""			//	Informações dos Lacres das Unidades de Transporte
Private	cInfMod	:=	""			//	Informações do Modal da Carga
Private	cInfMoto:=	""			//	Informações dos Motoristas
Private	cInfNf	:=	""			//	Informações de NF's da Carga
Private	cInfNfe	:=	""			//	Informações de NFe's da Carga
Private	cInfOcc	:=	""			//	Informações das Ordens de Coleta Associadas
Private	cInfOut	:=	""			//	Informações de Outros Doctos da Carga
Private	cInFPas	:=	""			//	Pontos de Passagem
Private	cInfPVei:=	""			//	Informações do Proprietário do Veículo
Private	cInfQtC	:=	""			//	Informações do Grupo de Quantidade de Carga
Private	cInfRodo:=	""			//	Informações do Modal Rodoviário
Private	cInfSeg	:=	""			//	Informações do Seguro da Carga
Private	cInfUnC	:=	""			//	Informações de Unidades de Carga
Private	cInfUnT	:=	""			//	Informações de Unidades de Transporte
Private	cInfVeic:=	""			//	Informações do Veículo
Private	cInfVlS	:=	""			//	Componente do Valor da Prestação
Private	cInfVPed:=	""			//	Informações de Vale Pedágio
Private	cInfIde	:=	""			//	Identificação do Cte
Private	cInfCpl	:=	""			//	Dados Complementares do Cte
Private	cInfEmi	:=	""			//	Emitente do Cte
Private	cInfRem	:=	""			//	Remetente da Carga
Private	cInfExp	:=	""			//	Expedidor da Carga
Private	cInfRec	:=	""			//	Recebedor da Carga
Private	cInfDes	:=	""			//	Destinatário da Carga
Private	cInfLoc	:=	""			//	Local da Entrega do Cte
Private	cInfVSr	:=	""			//	Valores do Serviço
Private	cInfCtC	:=	""			//	Informações Cte Complementado
Private	cInfAuD	:=	""			//	Informações CNPJ's Autorizados para Download
Private cInfTo03:=	""			//	Informações do Tomador (Faz parte dos outros cadastros)
Private cInfTo04:=	""			//	Informações do Tomador (diferente dos outros cadastros)
Private cInfCol :=	""			//	Informações do Local da Coleta/Retirada
Private dDataImp:=	""			//	Data de Importação do CTe
Private cTimeImp:=	""			//	Hora de Importação do CTe
Private cInfAut	:=	""			//	Informações da Autorização do CTe
Private cProtAut:=	""			//	Número do protocolo de autorização
Private dDataAut:=	""			//	Data da autorização
Private cHoraAut:=	""			//	Hora da autorização
Private	cStatAut:=	""			//	Status da autorização do CTe
Private cMotiAut:=	""			//	Motivo da autorização do CTe
Private	cChave	:=	""			//	Chave do CTe
Private cModelo	:=	""			//	Modelo do CTe
Private cSerie	:=	""			//	Série do CTe
Private cNumero	:=	""			//	Número do CTe
Private cSeqNum	:=	"000000"	//	Sequencial Numérico para os Itens do CTe (Sequencia os registros da Tabela ZI4)
dDataImp:=	dDataBase
cTimeImp:=	SubStr(Time(),1,5)
/*****	cChave	:=	AllTrim(SubStr(cXml,AT('<CHCTE>'			,cXml)+07,(AT('</CHCTE>'				,cXml)-(AT('<CHCTE>'			,cXml)+07))))	***/
cInfProt:=	AllTrim(SubStr(cXml,AT('<PROTCTE'			,cXml),((AT('</PROTCTE>'			,cXml)+10)-AT('<PROTCTE'		,cXml))))
cChave	:=	AllTrim(SubStr(cInfProt,AT('<CHCTE>'			,cInfProt)+07,(AT('</CHCTE>'				,cInfProt)-(AT('<CHCTE>'			,cInfProt)+07))))
////////////////////////////////
//Alert("cChave: "	+	cChave	)
//Alert("Len(cXml): " + cValToChar(Len(cXml))	)
//Alert("AT('<PROTCTE'			,cXml):	"	+	cValToChar(AT('<PROTCTE'			,cXml))	)
//Alert("AT('</protCTe>'			,cXml):	"	+	cValToChar(AT('</protCTe>'			,cXml))	)
//Alert("(AT('</protCTe>'			,cXml)+10)	: "	+	cValToChar((AT('</protCTe>'			,cXml)+10))	)
//Alert("((AT('</protCTe>'			,cXml)+10)-AT('<PROTCTE'		,cXml))	: "	+	((AT('</protCTe>'			,cXml)+10)-AT('<PROTCTE'		,cXml))	)
//Alert("	: "	+		)
//Alert("Len(cInfProt): " + cValToChar(Len(cInfProt)))
//Alert("cChave: " + 	AllTrim(SubStr(cInfProt,AT('<CHCTE>'	,cInfProt),((AT('</CHCTE>'		,cInfProt)+07)-AT('<CHCTE>'		,cInfProt))))	)
////////////////////////////////
cModelo	:=	SubStr(cChave,21,02)
//Alert("cModelo: " + cModelo)
cInfIde	:=	AllTrim(SubStr(cXml,AT('<IDE>'				,cXml),((AT('</IDE>'				,cXml)+06)-AT('<IDE>'			,cXml))))
cInfCpl	:=	AllTrim(SubStr(cXml,AT('<COMPL>'			,cXml),((AT('</COMPL>'				,cXml)+08)-AT('<COMPL>'			,cXml))))
cInfemi	:=	AllTrim(SubStr(cXml,AT('<EMIT>'				,cXml),((AT('</EMIT>'				,cXml)+07)-AT('<EMIT>'			,cXml))))
If		cModelo	=	"57"
	cInfRem	:=	AllTrim(SubStr(cXml,AT('<REM>'				,cXml),((AT('</REM>'				,cXml)+06)-AT('<REM>'			,cXml))))
ElseIf	cModelo	=	"67"
	cInfRem	:=	AllTrim(SubStr(cXml,AT('<TOMA>'				,cXml),((AT('</TOMA>'				,cXml)+07)-AT('<TOMA>'			,cXml))))	
EndIf
cInfExp	:=	AllTrim(SubStr(cXml,AT('<EXPED>'			,cXml),((AT('</EXPED>'				,cXml)+08)-AT('<EXPED>'			,cXml))))
cInfRec	:=	AllTrim(SubStr(cXml,AT('<RECEB>'			,cXml),((AT('</RECEB>'				,cXml)+08)-AT('<RECEB>'			,cXml))))
cInfDes	:=	AllTrim(SubStr(cXml,AT('<DEST>'				,cXml),((AT('</DEST>'				,cXml)+07)-AT('<DEST>'			,cXml))))
cInfLoc	:=	AllTrim(SubStr(cXml,AT('<LOCENT>'			,cXml),((AT('</LOCENT>'				,cXml)+09)-AT('<LOCENT>'		,cXml))))
cInfVSr	:=	AllTrim(SubStr(cXml,AT('<VPREST>'			,cXml),((AT('</VPREST>'				,cXml)+09)-AT('<VPREST>'		,cXml))))
cInfIcm	:=	AllTrim(SubStr(cXml,AT('<IMP>'				,cXml),((AT('</IMP>'				,cXml)+06)-AT('<IMP>'			,cXml))))
cInfCtN	:=	AllTrim(SubStr(cXml,AT('<INFCTENORM>'		,cXml),((AT('</INFCTENORM>'			,cXml)+13)-AT('<INFCTENORM>'	,cXml))))
cInfCtC	:=	AllTrim(SubStr(cXml,AT('<INFCTECOMP>'		,cXml),((AT('</INFCTECOMP>'			,cXml)+13)-AT('<INFCTECOMP>'	,cXml))))
cInfCtA	:=	AllTrim(SubStr(cXml,AT('<INFCTEANU>'		,cXml),((AT('</INFCTEANU>'			,cXml)+12)-AT('<INFCTEANU>'		,cXml))))
cInfAuD	:=	AllTrim(SubStr(cXml,AT('<AUTXML>'			,cXml),((AT('</AUTXML>'				,cXml)+09)-AT('<AUTXML>'		,cXml))))

//-------------------------------------
//	Informações do Protocolo do CTe
cInfAut	:=	AllTrim(SubStr(cXml,AT('<INFPROT ID>'		,cXml),((AT('</INFPROT>'			,cXml)+10)-AT('<INFPROT ID>'	,cXml))))
cProtAut:=	AllTrim(SubStr(cInfAut,AT('<NPROT>'			,cInfAut)+07,(AT('</NPROT>'			,cInfAut)-(AT('<NPROT>'			,cInfAut)+07))))			//	Número do protocolo de autorização
dDataAut:=	AllTrim(SubStr(cInfAut,AT('<DHRECBTO>'		,cInfAut)+10,(AT('</DHRECBTO>'		,cInfAut)-(AT('<DHRECBTO>'		,cInfAut)+10))))			//	Data da autorização
dDataAut:=	StoD(SubStr(dDataAut,1,4) + SubStr(dDataAut,6,2) + SubStr(dDataAut,9,2))
cHoraAut:=	AllTrim(SubStr(cInfAut,AT('<DHRECBTO>'		,cInfAut)+10,(AT('</DHRECBTO>'		,cInfAut)-(AT('<DHRECBTO>'		,cInfAut)+10))))			//	Hora da autorização
cHoraAut:=	SubStr(cHoraAut,12,5)
cStatAut:=	AllTrim(SubStr(cInfAut,AT('<CSTAT>'			,cInfAut)+07,(AT('</CSTAT>'			,cInfAut)-(AT('<CSTAT>'			,cInfAut)+07))))			//	Status da autorização do CTe
cMotiAut:=	AllTrim(SubStr(cInfAut,AT('<XMOTIVO>'		,cInfAut)+09,(AT('</XMOTIVO>'		,cInfAut)-(AT('<XMOTIVO>'		,cInfAut)+09))))			//	Motivo da autorização do CTe
//-------------------------------------
If cModelo	=	'57'
	cInfTo03:=	AllTrim(SubStr(cInfIde,AT('<TOMA3>'			,cInfIde)+07,(AT('</TOMA3>'			,cInfIde)-(AT('<TOMA3>'			,cInfIde)+07))))
	cInfTo04:=	AllTrim(SubStr(cInfIde,AT('<TOMA4>'			,cInfIde)+07,(AT('</TOMA4>'			,cInfIde)-(AT('<TOMA4>'			,cInfIde)+07))))
ElseIf cModelo	=	'67'
	cInfTo04:=	AllTrim(SubStr(cXml,AT('<TOMA>'				,cXml)+07,(AT('</TOMA>'				,cXml)-(AT('<TOMA4>'			,cXml)+07))))
EndIf


cInfCol	:=	AllTrim(SubStr(cInfRem,AT('<LOCCOLETA>'		,cInfRem)+11,(AT('</LOCCOLETA>'		,cInfRem)-(AT('<LOCCOLETA>'		,cInfRem)+11))))


cInfEnt	:=	AllTrim(SubStr(cInfCpl,AT('<ENTREGA>'		,cInfCpl)+09,(AT('</ENTREGA>'		,cInfCpl)-(AT('<ENTREGA>'		,cInfCpl)+09))))
cInfFlu	:=	AllTrim(SubStr(cInfCpl,AT('<FLUXO>'			,cInfCpl)+07,(AT('</FLUXO>'			,cInfCpl)-(AT('<FLUXO>'			,cInfCpl)+07))))
cInFPas	:=	AllTrim(SubStr(cInfFlu,AT('<PASS>'			,cInfFlu)+06,(AT('</PASS>'			,cInfFlu)-(AT('<PASS>'			,cInfFlu)+06))))
cInfVlS	:=	AllTrim(SubStr(cInfVSr,AT('<COMP>'			,cInfVSr)+06,(AT('</COMP>'			,cInfVSr)-(AT('<COMP>'			,cInfVSr)+06))))

cInfCrg	:=	AllTrim(SubStr(cInfCtN,AT('<INFCARGA>'		,cInfCtN)+10,(AT('</INFCARGA>'		,cInfCtN)-(AT('<INFCARGA>'		,cInfCtN)+10))))
cInfQtC	:=	AllTrim(SubStr(cInfCrg,AT('<INFQ>'			,cInfCrg)+06,(AT('</INFQ>'			,cInfCrg)-(AT('<INFQ>'			,cInfCrg)+06))))

cInfCob	:=	AllTrim(SubStr(cInfCtN,AT('<COBR>'			,cInfCtN)	,(RAT('</COBR>'			,cInfCtN)-(AT('<COBR>'			,cInfCtN)))+06))
cInfFat	:=	AllTrim(SubStr(cInfCob,AT('<FAT>'			,cInfCob)	,(RAT('</FAT>'			,cInfCob)-(AT('<FAT>'			,cInfCob)))+05))
cInfDup	:=	AllTrim(SubStr(cInfCob,AT('<DUP>'			,cInfCob)	,(RAT('</DUP>'			,cInfCob)-(AT('<DUP>'			,cInfCob)))+05))	
cInfDoc	:=	AllTrim(SubStr(cInfCtN,AT('<INFDOC>'		,cInfCtN)+08,(AT('</INFDOC>'		,cInfCtN)-(AT('<INFDOC>'		,cInfCtN)+08))))
cInfUnT	:=	AllTrim(SubStr(cInfDoc,AT('<INFUNIDTRANSP>'	,cInfDoc)+15,(AT('</INFUNIDTRANSP>'	,cInfDoc)-(AT('<INFUNIDTRANSP>'	,cInfDoc)+15))))
cInfUnC	:=	AllTrim(SubStr(cInfUnT,AT('<INFUNIDCARGA>'	,cInfUnT)+14,(AT('</INFUNIDCARGA>'	,cInfUnT)-(AT('<INFUNIDCARGA>'	,cInfUnT)+14))))
cInfLUT	:=	AllTrim(SubStr(cInfUnT,AT('<LACUNIDTRANSP>'	,cInfUnT)+15,(AT('</LACUNIDTRANSP>'	,cInfUnT)-(AT('<LACUNIDTRANSP>'	,cInfUnT)+15))))
cInfSeg	:=	AllTrim(SubStr(cInfCtN,AT('<SEG>'			,cInfCtN)+05,(AT('</SEG>'			,cInfCtN)-(AT('<SEG>'			,cInfCtN)+05))))
cInfMod	:=	AllTrim(SubStr(cInfCtN,AT('<INFMODAL'		,cInfCtN)+09,(AT('</INFMODAL>'		,cInfCtN)-(AT('<INFMODAL'		,cInfCtN)+09))))
cInfRodo:=	AllTrim(SubStr(cInfMod,AT('<RODO>'			,cInfMod)+06,(AT('</RODO>'			,cInfMod)-(AT('<RODO>'			,cInfMod)+06))))
cInfOcc	:=	AllTrim(SubStr(cInfCtN,AT('<OCC>'			,cInfCtN)	,(RAT('</OCC>'			,cInfCtN)-(AT('<OCC>'			,cInfCtN)))+05))
cInfDocE:=	AllTrim(SubStr(cInfOcc,AT('<EMIOCC>'		,cInfOcc)+08,(AT('</EMIOCC>'		,cInfOcc)-(AT('<EMIOCC>'		,cInfOcc)+08))))
cInfVPed:=	AllTrim(SubStr(cInfCtN,AT('<VALEPED>'		,cInfCtN)	,(RAT('</VALEPED>'		,cInfCtN)-(AT('<VALEPED>'		,cInfCtN)))+09))
cInfVei	:=	AllTrim(SubStr(cInfCtN,AT('<VEIC>'			,cInfCtN)	,(RAT('</VEIC>'			,cInfCtN)-(AT('<VEIC>'			,cInfCtN)))+06))
cInfPVei:=	AllTrim(SubStr(cInfVei,AT('<PROP>'			,cInfVei)+06,(AT('</PROP>'			,cInfVei)-(AT('<PROP>'			,cInfVei)+06))))
cInfLacr:=	AllTrim(SubStr(cInfCtN,AT('<LACRODO>'		,cInfCtN)	,(RAT('</LACRODO>'		,cInfCtN)-(AT('<LACRODO>'		,cInfCtN)))+09))
cInfMoto:=	AllTrim(SubStr(cInfCtN,AT('<MOTO>'			,cInfCtN)	,(RAT('</MOTO>'			,cInfCtN)-(AT('<MOTO>'			,cInfCtN)))+06))
cInfIc00:=	AllTrim(SubStr(cInfIcm,AT('<ICMS00>'		,cInfIcm)+08,(AT('</ICMS00>'		,cInfIcm)-(AT('<ICMS00>'		,cInfIcm)+08))))
cInfIc20:=	AllTrim(SubStr(cInfIcm,AT('<ICMS20>'		,cInfIcm)+08,(AT('</ICMS20>'		,cInfIcm)-(AT('<ICMS20>'		,cInfIcm)+08))))
cInfIc45:=	AllTrim(SubStr(cInfIcm,AT('<ICMS45>'		,cInfIcm)+08,(AT('</ICMS45>'		,cInfIcm)-(AT('<ICMS45>'		,cInfIcm)+08))))
cInfIc60:=	AllTrim(SubStr(cInfIcm,AT('<ICMS60>'		,cInfIcm)+08,(AT('</ICMS60>'		,cInfIcm)-(AT('<ICMS60>'		,cInfIcm)+08))))
cInfIc90:=	AllTrim(SubStr(cInfIcm,AT('<ICMS90>'		,cInfIcm)+08,(AT('</ICMS90>'		,cInfIcm)-(AT('<ICMS90>'		,cInfIcm)+08))))
cInfIcOU:=	AllTrim(SubStr(cInfIcm,AT('<ICMSOUTRAUF>'	,cInfIcm)+13,(AT('</ICMSOUTRAUF>'	,cInfIcm)-(AT('<ICMSOUTRAUF>'	,cInfIcm)+13))))

cInfNf	:=	AllTrim(SubStr(cInfCtN,AT('<INFNF>'			,cInfCtN)+07,(AT('</INFNF>'			,cInfCtN)-(AT('<INFNF>'			,cInfCtN)+07))))
If Empty(cInfNf)
	cInfNf:=AllTrim(SubStr(cInfRem,AT('<INFNF>'			,cInfRem)+07,(AT('</INFNF>'			,cInfRem)-(AT('<INFNF>'			,cInfRem)+07))))
EndIf
cInfNfe	:=	AllTrim(SubStr(cInfCtN,AT('<INFNFE>'		,cInfCtN)+08,(AT('</INFNFE>'		,cInfCtN)-(AT('<INFNFE>'		,cInfCtN)+08))))
If Empty(cInfNfe)
	cInfNfe:=AllTrim(SubStr(cInfRem,AT('<INFNFE>'		,cInfRem)+08,(AT('</INFNFE>'		,cInfRem)-(AT('<INFNFE>'		,cInfRem)+08))))
EndIf
cInfOut	:=	AllTrim(SubStr(cInfCtN,AT('<INFOUTROS>'		,cInfCtN)+11,(AT('</INFOUTROS>'		,cInfCtN)-(AT('<INFOUTROS>'		,cInfCtN)+11))))
If Empty(cInfOut)
	cInfOut:=AllTrim(SubStr(cInfRem,AT('<INFOUTROS>'	,cInfRem)+11,(AT('</INFOUTROS>'		,cInfRem)-(AT('<INFOUTROS>'		,cInfRem)+11))))
EndIf

If cTipoImp	==	'2'
	If !Empty(cInfIde)
		//IF	cModelo	=	'67'
		//	cSerie	:=	"028"
		//ELSE
		cSerie	:=	STRZERO(VAL(AllTrim(SubStr(cInfIde,AT('<SERIE>'	,cInfIde)+07,(AT('</SERIE>'			,cInfIde)-(AT('<SERIE>'			,cInfIde)+07))))),3)
		//ENDIF
		cNumero	:=	STRZERO(VAL(AllTrim(SubStr(cInfIde,AT('<NCT>'	,cInfIde)+05,(AT('</NCT>'			,cInfIde)-(AT('<NCT>'			,cInfIde)+05))))),9)
		dbSelectArea("ZI3")
		dbSetOrder(3)
		If dbSeek(xFilial("ZI3") + cSerie + cNumero)
			Return()
	EndIf

//////////////////////////////////////////////////////////////////////////////////////////////////////////
//	GRAVA REGISTROS NA TABELA ZI3 - CABEÇALHO DA IMPORTAÇÃO DO CTe										//
//////////////////////////////////////////////////////////////////////////////////////////////////////////
		RecLock("ZI3",.T.)
/*	INFORMAÇÕES IMPORTAÇÃO	*/
	If	cSerie	$	"020/021/028"
/*	Filial do Registro imp	*/	ZI3->ZI3_FILIAL	:=	xFilial("ZI3")
	ElseIf	cSerie	$	"029"
/*	Filial do Registro imp	*/	ZI3->ZI3_FILIAL	:=	xFilial("ZI3")
	ElseIf	cSerie	$	"032"
/*	Filial do Registro imp	*/	ZI3->ZI3_FILIAL	:=	xFilial("ZI3")
	EndIf
/*	Data Exec. Importacao	*/	ZI3->ZI3_IMP001	:=	dDataImp
/*	Hora Exec. Importacao	*/	ZI3->ZI3_IMP002	:=	cTimeImp
/*	Endereco Arq. Importado	*/	ZI3->ZI3_IMP003	:=	cDirXml
/*	Nome do Arquivo Import	*/	ZI3->ZI3_IMP004	:=	cNomeArq
/*	Tipo de Importação		*/	ZI3->ZI3_IMP005	:=	cTipoImp
/*	Status da Importação	*/	ZI3->ZI3_IMP006 :=	'1'
/*	IDENTIFICAÇÃO DO CTe	*/
/*	Chave Numerica do CTe	*/	ZI3->ZI3_IDE000	:=	cChave						
/*	UF do Emitente do CTe	*/	ZI3->ZI3_IDE001	:=	AllTrim(SubStr(cInfIde,AT('<CUF>'					,cInfIde)+05,(AT('</CUF>'			,cInfIde)-(AT('<CUF>'			,cInfIde)+05))))
/*	Codigo Numerico comp.Chv*/	ZI3->ZI3_IDE002	:=	AllTrim(SubStr(cInfIde,AT('<CCT>'					,cInfIde)+05,(AT('</CCT>'			,cInfIde)-(AT('<CCT>'			,cInfIde)+05))))
/*	CFOP					*/	ZI3->ZI3_IDE003	:=	AllTrim(SubStr(cInfIde,AT('<CFOP>'					,cInfIde)+06,(AT('</CFOP>'			,cInfIde)-(AT('<CFOP>'			,cInfIde)+06))))
/*	Natureza da Operacao	*/	ZI3->ZI3_IDE004	:=	AllTrim(SubStr(cInfIde,AT('<NATOP>'					,cInfIde)+07,(AT('</NATOP>'			,cInfIde)-(AT('<NATOP>'			,cInfIde)+07))))
/*	FormadePagamento		*/	ZI3->ZI3_IDE005	:=	AllTrim(SubStr(cInfIde,AT('<FORPAG>'				,cInfIde)+08,(AT('</FORPAG>'		,cInfIde)-(AT('<FORPAG>'		,cInfIde)+08))))
/*	Modelo(57paraCTe)		*/	ZI3->ZI3_IDE006	:=	AllTrim(SubStr(cInfIde,AT('<MOD>'					,cInfIde)+05,(AT('</MOD>'			,cInfIde)-(AT('<MOD>'			,cInfIde)+05))))
/*	SeriedoCTe				*/	ZI3->ZI3_IDE007	:=	cSerie
/*	NumerodoCTe				*/	ZI3->ZI3_IDE008	:=	cNumero
										cDt_Hr	:=	Space(20)
										cDt_Hr	:=	AllTrim(SubStr(cInfIde,AT('<DHEMI>',cInfIde)+07,(AT('</DHEMI>',cInfIde)-(AT('<DHEMI>',cInfIde)+07))))
/*	DatadeEmissaodoCTe		*/	ZI3->ZI3_IDE009	:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
/*	HoradeEmissaodoCTe		*/	ZI3->ZI3_IDE010	:=	SubStr(cDt_Hr,12,5)
/*	TipodeImpressaoDACTE	*/	ZI3->ZI3_IDE011	:=	AllTrim(SubStr(cInfIde,AT('<TPIMP>'	   				,cInfIde)+07,(AT('</TPIMP>'			,cInfIde)-(AT('<TPIMP>'			,cInfIde)+07))))
/*	FormadeEmissaodoCTe		*/	ZI3->ZI3_IDE012	:=	AllTrim(SubStr(cInfIde,AT('<TPEMIS>'   				,cInfIde)+08,(AT('</TPEMIS>'		,cInfIde)-(AT('<TPEMIS>'		,cInfIde)+08))))
/*	DigitoVerificadorChave	*/	ZI3->ZI3_IDE013	:=	AllTrim(SubStr(cInfIde,AT('<CDV>'	   				,cInfIde)+05,(AT('</CDV>'			,cInfIde)-(AT('<CDV>'			,cInfIde)+05))))
/*	TipodeAmbiente			*/	ZI3->ZI3_IDE014	:=	AllTrim(SubStr(cInfIde,AT('<TPAMB>'	   				,cInfIde)+07,(AT('</TPAMB>'			,cInfIde)-(AT('<TPAMB>'			,cInfIde)+07))))
/*	TipodeCTe				*/	ZI3->ZI3_IDE015	:=	AllTrim(SubStr(cInfIde,AT('<TPCTE>'	   				,cInfIde)+07,(AT('</TPCTE>'			,cInfIde)-(AT('<TPCTE>'			,cInfIde)+07))))
/*	Cod.ProcessodeEmissao	*/	ZI3->ZI3_IDE016	:=	AllTrim(SubStr(cInfIde,AT('<PROCEMI>'  				,cInfIde)+09,(AT('</PROCEMI>'		,cInfIde)-(AT('<PROCEMI>'		,cInfIde)+09))))
/*	VersaodoProc.Emissao	*/	ZI3->ZI3_IDE017	:=	AllTrim(SubStr(cInfIde,AT('<VERPROC>'  				,cInfIde)+09,(AT('</VERPROC>'		,cInfIde)-(AT('<VERPROC>'		,cInfIde)+09))))
/*	ChavedoCTeReferenciado	*/	ZI3->ZI3_IDE018	:=	AllTrim(SubStr(cInfIde,AT('<REFCTE>'   				,cInfIde)+08,(AT('</REFCTE>'		,cInfIde)-(AT('<REFCTE>'		,cInfIde)+08))))
/*	Cod.MunicipioEnvioCTe	*/	ZI3->ZI3_IDE019	:=	AllTrim(SubStr(cInfIde,AT('<CMUNENV>'  				,cInfIde)+09,(AT('</CMUNENV>'		,cInfIde)-(AT('<CMUNENV>'		,cInfIde)+09))))
/*	NomeMunicipioEnvioCTe	*/	ZI3->ZI3_IDE020	:=	AllTrim(SubStr(cInfIde,AT('<XMUNENV>'  				,cInfIde)+09,(AT('</XMUNENV>'		,cInfIde)-(AT('<XMUNENV>'		,cInfIde)+09))))
/*	SigladaUFdeEnvioCTe		*/	ZI3->ZI3_IDE021	:=	AllTrim(SubStr(cInfIde,AT('<UFENV>'	   				,cInfIde)+07,(AT('</UFENV>'			,cInfIde)-(AT('<UFENV>'			,cInfIde)+07))))	
/*	CodigodoModal			*/	ZI3->ZI3_IDE022	:=	AllTrim(SubStr(cInfIde,AT('<MODAL>'	   				,cInfIde)+07,(AT('</MODAL>'			,cInfIde)-(AT('<MODAL>'			,cInfIde)+07))))	
/*	TipodeServico			*/	ZI3->ZI3_IDE023	:=	AllTrim(SubStr(cInfIde,AT('<TPSERV>'   				,cInfIde)+08,(AT('</TPSERV>'		,cInfIde)-(AT('<TPSERV>'		,cInfIde)+08))))
/*	Cd.MunicipioIni.Prest.	*/	ZI3->ZI3_IDE024	:=	AllTrim(SubStr(cInfIde,AT('<CMUNINI>'  				,cInfIde)+09,(AT('</CMUNINI>'		,cInfIde)-(AT('<CMUNINI>'		,cInfIde)+09))))
/*	NomeMunicipioIniPrest.	*/	ZI3->ZI3_IDE025	:=	AllTrim(SubStr(cInfIde,AT('<XMUNINI>'  				,cInfIde)+09,(AT('</XMUNINI>'		,cInfIde)-(AT('<XMUNINI>'		,cInfIde)+09))))
/*	UFIniciodaPrestacao		*/	ZI3->ZI3_IDE026	:=	AllTrim(SubStr(cInfIde,AT('<UFINI>'					,cInfIde)+07,(AT('</UFINI>'			,cInfIde)-(AT('<UFINI>'			,cInfIde)+07))))	
/*	Cd.MunicipioFimPrest.	*/	ZI3->ZI3_IDE027	:=	AllTrim(SubStr(cInfIde,AT('<CMUNFIM>'				,cInfIde)+09,(AT('</CMUNFIM>'		,cInfIde)-(AT('<CMUNFIM>'		,cInfIde)+09))))
/*	NomeMunicipioFimPrest.	*/	ZI3->ZI3_IDE028	:=	AllTrim(SubStr(cInfIde,AT('<XMUNFIM>'				,cInfIde)+09,(AT('</XMUNFIM>'		,cInfIde)-(AT('<XMUNFIM>'		,cInfIde)+09))))
/*	UFTerminoPrestacao		*/	ZI3->ZI3_IDE029	:=	AllTrim(SubStr(cInfIde,AT('<UFFIM>'					,cInfIde)+07,(AT('</UFFIM>'			,cInfIde)-(AT('<UFFIM>'			,cInfIde)+07))))	
/*	RecebedorRetira?		*/	ZI3->ZI3_IDE030	:=	AllTrim(SubStr(cInfIde,AT('<RETIRA>'				,cInfIde)+08,(AT('</RETIRA>'		,cInfIde)-(AT('<RETIRA>'		,cInfIde)+08))))
/*	InformacoesdaRetirada	*/	ZI3->ZI3_IDE031	:=	AllTrim(SubStr(cInfIde,AT('<XDETRETIRA>'			,cInfIde)+12,(AT('</XDETRETIRA>'	,cInfIde)-(AT('<XDETRETIRA>'	,cInfIde)+12))))	
										cDt_Hr	:=	Space(20)
										cDt_Hr	:=	AllTrim(SubStr(cInfIde,AT('<DHCONT>',cInfIde)+08,(AT('</DHCONT>',cInfIde)-(AT('<DHCONT>',cInfIde)+08))))
/*	Dt.EntradaContingencia	*/	ZI3->ZI3_IDE032	:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
/*	Hr.EntradaContingencia	*/	ZI3->ZI3_IDE033	:=	SubStr(cDt_Hr,12,5)
/*	Justificat.Contingencia	*/	ZI3->ZI3_IDE034	:=	AllTrim(SubStr(cInfIde,AT('<XJUST>'					,cInfIde)+07,(AT('</XJUST>'			,cInfIde)-(AT('<XJUST>'			,cInfIde)+07))))
/*	ProtocoloAutorizacao	*/	ZI3->ZI3_IDE035	:=	cProtAut	
/*	DataAutorização			*/	ZI3->ZI3_IDE036	:=	dDataAut
/*	HoraAutorização			*/	ZI3->ZI3_IDE037	:=	cHoraAut
/*	StatusAutorizaçãoCTe	*/	ZI3->ZI3_IDE038	:=	cStatAut
/*	MotivoAutorizaçãoCTe	*/	ZI3->ZI3_IDE039	:=	cMotiAut

		If !Empty(cInfTo03)
/*	IDENTIFICAÇÃO DO TOMADOR */
/*	Identificador do Tomador */	ZI3->ZI3_TOM001	:=	AllTrim(SubStr(cInfTo03,AT('<TOMA>'					,cInfTo03)+06,(AT('</TOMA>'			,cInfTo03)-(AT('<TOMA>'			,cInfTo03)+06))))
		EndIf 						 //(SubStr(cInfTo03,AT('<TOMA>'			,cInfTo03)+06,(AT('</TOMA>'		,cInfTo03)-(AT('<TOMA>'		,cInfTo03)+06))))
		If !Empty(cInfTo04)
			If	cModelo	=	'57'
/*	Identificador do Tomador */		ZI3->ZI3_TOM001	:=	AllTrim(SubStr(cInfTo04,AT('<TOMA>'					,cInfTo04)+06,(AT('</TOMA>'			,cInfTo04)-(AT('<TOMA>'			,cInfTo04)+06))))
			ElseIf	cModelo	=	'67'
/*	Identificador do Tomador */		ZI3->ZI3_TOM001	:=	"0"			
			EndIf
/*	CNPJ do Tomador          */	ZI3->ZI3_TOM002	:=	AllTrim(SubStr(cInfTo04,AT('<CNPJ>'					,cInfTo04)+06,(AT('</CNPJ>'			,cInfTo04)-(AT('<CNPJ>'			,cInfTo04)+06))))
/*	CPF do Tomador           */	ZI3->ZI3_TOM003	:=	AllTrim(SubStr(cInfTo04,AT('<CPF>'					,cInfTo04)+05,(AT('</CPF>'			,cInfTo04)-(AT('<CPF>'			,cInfTo04)+05))))
/*	Incricao Estadual Tomador*/	ZI3->ZI3_TOM004	:=	AllTrim(SubStr(cInfTo04,AT('<IE>'					,cInfTo04)+04,(AT('</IE>'			,cInfTo04)-(AT('<IE>'			,cInfTo04)+04))))
/*	Nome/Razao Social Tomador*/	ZI3->ZI3_TOM005	:=	AllTrim(SubStr(cInfTo04,AT('<XNOME>'				,cInfTo04)+07,(AT('</XNOME>'		,cInfTo04)-(AT('<XNOME>'		,cInfTo04)+07))))
/*	Nome Fantasia do Tomador */	ZI3->ZI3_TOM006	:=	AllTrim(SubStr(cInfTo04,AT('<XFANT>'				,cInfTo04)+07,(AT('</XFANT>'		,cInfTo04)-(AT('<XFANT>'		,cInfTo04)+07))))
/*	Telefone do Tomador      */	ZI3->ZI3_TOM007	:=	AllTrim(SubStr(cInfTo04,AT('<FONE>'					,cInfTo04)+06,(AT('</FONE>'			,cInfTo04)-(AT('<FONE>'			,cInfTo04)+06))))
/*	Logradouro do Tomador    */	ZI3->ZI3_TOM008	:=	AllTrim(SubStr(cInfTo04,AT('<XLGR>'					,cInfTo04)+06,(AT('</XLGR>'			,cInfTo04)-(AT('<XLGR>'			,cInfTo04)+06))))
/*	Num. do Endereco Tomador */	ZI3->ZI3_TOM009	:=	AllTrim(SubStr(cInfTo04,AT('<NRO>'					,cInfTo04)+05,(AT('</NRO>'			,cInfTo04)-(AT('<NRO>'			,cInfTo04)+05))))
/*	Complemento Endereco Toma*/	ZI3->ZI3_TOM010	:=	AllTrim(SubStr(cInfTo04,AT('<XCPL>'					,cInfTo04)+06,(AT('</XCPL>'			,cInfTo04)-(AT('<XCPL>'			,cInfTo04)+06))))
/*	Bairro do End. do tomador*/	ZI3->ZI3_TOM011	:=	AllTrim(SubStr(cInfTo04,AT('<XBAIRRO>'				,cInfTo04)+09,(AT('</XBAIRRO>'		,cInfTo04)-(AT('<XBAIRRO>'		,cInfTo04)+09))))
/*	Cod. Municipio do Tomador*/	ZI3->ZI3_TOM012	:=	AllTrim(SubStr(cInfTo04,AT('<CMUN>'					,cInfTo04)+06,(AT('</CMUN>'			,cInfTo04)-(AT('<CMUN>'			,cInfTo04)+06))))
/*	Nome do Municipio Tomador*/	ZI3->ZI3_TOM013	:=	AllTrim(SubStr(cInfTo04,AT('<XMUN>'					,cInfTo04)+06,(AT('</XMUN>'			,cInfTo04)-(AT('<XMUN>'			,cInfTo04)+06))))
/*	Cep do End. do Tomador   */	ZI3->ZI3_TOM014	:=	AllTrim(SubStr(cInfTo04,AT('<CEP>'					,cInfTo04)+05,(AT('</CEP>'			,cInfTo04)-(AT('<CEP>'			,cInfTo04)+05))))
/*	Sigla da UF do Tomador   */	ZI3->ZI3_TOM015	:=	AllTrim(SubStr(cInfTo04,AT('<UF>'					,cInfTo04)+04,(AT('</UF>'			,cInfTo04)-(AT('<UF>'			,cInfTo04)+04))))
/*	Codigo do Pais do Tomador*/	ZI3->ZI3_TOM016	:=	AllTrim(SubStr(cInfTo04,AT('<CPAIS>'				,cInfTo04)+07,(AT('</CPAIS>'		,cInfTo04)-(AT('<CPAIS>'		,cInfTo04)+07))))
/*	Nome do Pais do Tomador  */	ZI3->ZI3_TOM017	:=	AllTrim(SubStr(cInfTo04,AT('<XPAIS>'				,cInfTo04)+07,(AT('</XPAIS>'		,cInfTo04)-(AT('<XPAIS>'		,cInfTo04)+07))))
/*	E-mail do Tomador        */	ZI3->ZI3_TOM018	:=	AllTrim(SubStr(cInfTo04,AT('<EMAIL>'				,cInfTo04)+07,(AT('</EMAIL>'		,cInfTo04)-(AT('<EMAIL>'		,cInfTo04)+07))))
		EndIf
		If	!Empty(cInfCpl)
/*	DADOS COMPLEMENTARES CTe */
/*	Caract. Adic. Transporte */	ZI3->ZI3_CPL001	:=	AllTrim(SubStr(cInfCpl,AT('<XCARACAD>'				,cInfCpl)+10,(AT('</XCARACAD>'		,cInfCpl)-(AT('<XCARACAD>'		,cInfCpl)+10))))
/*	Caract. Ad. Servico      */	ZI3->ZI3_CPL002	:=	AllTrim(SubStr(cInfCpl,AT('<XCARACSER>'				,cInfCpl)+11,(AT('</XCARACSER>'		,cInfCpl)-(AT('<XCARACSER>'		,cInfCpl)+11))))
/*	Funcionario Emissor CTe  */	ZI3->ZI3_CPL003	:=	AllTrim(SubStr(cInfCpl,AT('<XEMI>'					,cInfCpl)+06,(AT('</XEMI>'			,cInfCpl)-(AT('<XEMI>'			,cInfCpl)+06))))
/*	Municipio de Origem      */	ZI3->ZI3_CPL004	:=	AllTrim(SubStr(cInfCpl,AT('<ORIGCALC>'				,cInfCpl)+10,(AT('</ORIGCALC>'		,cInfCpl)-(AT('<ORIGCALC>'		,cInfCpl)+10))))
/*	Municipio de Destino     */	ZI3->ZI3_CPL005	:=	AllTrim(SubStr(cInfCpl,AT('<DESTCALC>'				,cInfCpl)+10,(AT('</DESTCALC>'		,cInfCpl)-(AT('<DESTCALC>'		,cInfCpl)+10))))
/*	Observacoes Gerais       */	ZI3->ZI3_CPL006	:=	AllTrim(SubStr(cInfCpl,AT('<XOBS>'					,cInfCpl)+06,(AT('</XOBS>'			,cInfCpl)-(AT('<XOBS>'			,cInfCpl)+06))))
		EndIf
		If !Empty(cInfEnt)
/*	INSTRUÇÃO ENTREGA CARGA  */
/*	Tipo Periodo Prog Entrega*/	ZI3->ZI3_CPL007	:=	AllTrim(SubStr(cInfEnt,AT('<TPPER>'					,cInfEnt)+07,(AT('</TPPER>'			,cInfEnt)-(AT('<TPPER>'			,cInfEnt)+07))))
										cDt_Hr	:=	Space(10)
										cDt_Hr	:=	AllTrim(SubStr(cInfEnt,AT('<DINI>'					,cInfEnt)+06,(AT('</DINI>'			,cInfEnt)-(AT('<DINI>'			,cInfEnt)+06))))
/*	Data Inicial Prog Entrega*/	ZI3->ZI3_CPL008	:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
										cDt_Hr	:=	Space(10)
										cDt_Hr	:=	AllTrim(SubStr(cInfEnt,AT('<DFIM>'					,cInfEnt)+06,(AT('</DFIM>'			,cInfEnt)-(AT('<DFIM>'			,cInfEnt)+06))))
/*	Data Final Prog Entrega  */	ZI3->ZI3_CPL009	:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
/*	Tipo Hora Prog Entrega   */	ZI3->ZI3_CPL010	:=	AllTrim(SubStr(cInfEnt,AT('<TPHOR>'					,cInfEnt)+07,(AT('</TPHOR>'			,cInfEnt)-(AT('<TPHOR>'			,cInfEnt)+07))))
										cDt_Hr	:=	Space(08)
										cDt_Hr	:=	AllTrim(SubStr(cInfEnt,AT('<HINI>'					,cInfEnt)+06,(AT('</HINI>'			,cInfEnt)-(AT('<HINI>'			,cInfEnt)+06))))
/*	Hora Inicial Prog Entrega*/	ZI3->ZI3_CPL011	:=	AllTrim(SubStr(cDt_Hr,1,5))
										cDt_Hr	:=	Space(08)
										cDt_Hr	:=	AllTrim(SubStr(cInfEnt,AT('<HFIM>'					,cInfEnt)+06,(AT('</HFIM>'			,cInfEnt)-(AT('<HFIM>'			,cInfEnt)+06))))
/*	Hora Final Prog Entrega  */	ZI3->ZI3_CPL012	:=	AllTrim(SubStr(cDt_Hr,1,5))
		EndIf
		If !Empty(cInfEmi)
/*	EMITENTE DO CTe				*/
/*	CNPJ do Emitente         	*/	ZI3->ZI3_EMI001	:=	AllTrim(SubStr(cInfEmi,AT('<CNPJ>'				,cInfEmi)+06,(AT('</CNPJ>'			,cInfEmi)-(AT('<CNPJ>'			,cInfEmi)+06))))
/*	Incricao Est do Emitente 	*/	ZI3->ZI3_EMI002	:=	AllTrim(SubStr(cInfEmi,AT('<IE>'				,cInfEmi)+04,(AT('</IE>'			,cInfEmi)-(AT('<IE>'			,cInfEmi)+04))))
/*	Razao Social do Emitente 	*/	ZI3->ZI3_EMI003	:=	AllTrim(SubStr(cInfEmi,AT('<XNOME>'				,cInfEmi)+07,(AT('</XNOME>'			,cInfEmi)-(AT('<XNOME>'			,cInfEmi)+07))))
/*	Nome Fantasia do Emitente	*/	ZI3->ZI3_EMI004	:=	AllTrim(SubStr(cInfEmi,AT('<XFANT>'				,cInfEmi)+07,(AT('</XFANT>'			,cInfEmi)-(AT('<XFANT>'			,cInfEmi)+07))))
/*	Telefone do Emitente     	*/	ZI3->ZI3_EMI005	:=	AllTrim(SubStr(cInfEmi,AT('<XLGR>'				,cInfEmi)+06,(AT('</XLGR>'			,cInfEmi)-(AT('<XLGR>'			,cInfEmi)+06))))
/*	Logradouro do Emitente   	*/	ZI3->ZI3_EMI006	:=	AllTrim(SubStr(cInfEmi,AT('<NRO>'				,cInfEmi)+05,(AT('</NRO>'			,cInfEmi)-(AT('<NRO>'			,cInfEmi)+05))))
/*	Num. do Endereco Emitente	*/	ZI3->ZI3_EMI007	:=	AllTrim(SubStr(cInfEmi,AT('<XCPL>'				,cInfEmi)+06,(AT('</XCPL>'			,cInfEmi)-(AT('<XCPL>'			,cInfEmi)+06))))
/*	Compl. Endereco Emitente 	*/	ZI3->ZI3_EMI008	:=	AllTrim(SubStr(cInfEmi,AT('<XBAIRRO>'			,cInfEmi)+09,(AT('</XBAIRRO>'		,cInfEmi)-(AT('<XBAIRRO>'		,cInfEmi)+09))))
/*	Bairro do End. Emitente  	*/	ZI3->ZI3_EMI009	:=	AllTrim(SubStr(cInfEmi,AT('<CMUN>'				,cInfEmi)+06,(AT('</CMUN>'			,cInfEmi)-(AT('<CMUN>'			,cInfEmi)+06))))
/*	Cod. Municipio Emitente  	*/	ZI3->ZI3_EMI010	:=	AllTrim(SubStr(cInfEmi,AT('<XMUN>'				,cInfEmi)+06,(AT('</XMUN>'			,cInfEmi)-(AT('<XMUN>'			,cInfEmi)+06))))
/*	Nome Municipio Emitente  	*/	ZI3->ZI3_EMI011	:=	AllTrim(SubStr(cInfEmi,AT('<UF>'				,cInfEmi)+04,(AT('</UF>'			,cInfEmi)-(AT('<UF>'			,cInfEmi)+04))))
/*	Cep do End. do Emitente  	*/	ZI3->ZI3_EMI012	:=	AllTrim(SubStr(cInfEmi,AT('<CEP>'				,cInfEmi)+05,(AT('</CEP>'			,cInfEmi)-(AT('<CEP>'			,cInfEmi)+05))))
/*	Sigla da UF do Emitente  	*/	ZI3->ZI3_EMI013	:=	AllTrim(SubStr(cInfEmi,AT('<FONE>'				,cInfEmi)+06,(AT('</FONE>'			,cInfEmi)-(AT('<FONE>'			,cInfEmi)+06))))
		EndIf
		If !Empty(cInfRem)
/*	REMETENTE DO CTe			*/
/*	CNPJ do Remetente        	*/	ZI3->ZI3_REM001	:=	AllTrim(SubStr(cInfRem,AT('<CNPJ>'				,cInfRem)+06,(AT('</CNPJ>'			,cInfRem)-(AT('<CNPJ>'			,cInfRem)+06))))
/*	CPF do Remetente         	*/	ZI3->ZI3_REM002	:=	AllTrim(SubStr(cInfRem,AT('<CPF>'				,cInfRem)+05,(AT('</CPF>'			,cInfRem)-(AT('<CPF>'			,cInfRem)+05))))
/*	Incricao Est. Remetente  	*/	ZI3->ZI3_REM003	:=	AllTrim(SubStr(cInfRem,AT('<IE>'				,cInfRem)+04,(AT('</IE>'			,cInfRem)-(AT('<IE>' 			,cInfRem)+04))))
/*	Nome/Razao Soc. Remetente	*/	ZI3->ZI3_REM004	:=	AllTrim(SubStr(cInfRem,AT('<XNOME>'				,cInfRem)+07,(AT('</XNOME>'			,cInfRem)-(AT('<XNOME>'			,cInfRem)+07))))
/*	Nome Fant. do Remetente  	*/	ZI3->ZI3_REM005	:=	AllTrim(SubStr(cInfRem,AT('<XFANT>'				,cInfRem)+07,(AT('</XFANT>'			,cInfRem)-(AT('<XFANT>'			,cInfRem)+07))))
/*	Telefone do Remetente    	*/	ZI3->ZI3_REM006	:=	AllTrim(SubStr(cInfRem,AT('<FONE>'				,cInfRem)+06,(AT('</FONE>'			,cInfRem)-(AT('<FONE>' 			,cInfRem)+06))))
/*	Logradouro do Remetente  	*/	ZI3->ZI3_REM007	:=	AllTrim(SubStr(cInfRem,AT('<XLGR>'				,cInfRem)+06,(AT('</XLGR>'			,cInfRem)-(AT('<XLGR>'			,cInfRem)+06))))
/*	Num. Endereco Remetente  	*/	ZI3->ZI3_REM008	:=	AllTrim(SubStr(cInfRem,AT('<NRO>'				,cInfRem)+05,(AT('</NRO>'			,cInfRem)-(AT('<NRO>'			,cInfRem)+05))))
/*	Compl. Endereco Remetente	*/	ZI3->ZI3_REM009	:=	AllTrim(SubStr(cInfRem,AT('<XCPL>'				,cInfRem)+06,(AT('</XCPL>'			,cInfRem)-(AT('<XCPL>'			,cInfRem)+06))))
/*	Bairro do End. Remetente 	*/	ZI3->ZI3_REM010	:=	AllTrim(SubStr(cInfRem,AT('<XBAIRRO>'			,cInfRem)+09,(AT('</XBAIRRO>'		,cInfRem)-(AT('<XBAIRRO>'		,cInfRem)+09))))
/*	Cod. Municipio Remetente 	*/	ZI3->ZI3_REM011	:=	AllTrim(SubStr(cInfRem,AT('<CMUN>'				,cInfRem)+08,(AT('</CMUN>'			,cInfRem)-(AT('<CMUN>'			,cInfRem)+08))))
/*	Nome Municipio Remetente 	*/	ZI3->ZI3_REM012	:=	AllTrim(SubStr(cInfRem,AT('<XMUN>'				,cInfRem)+06,(AT('</XMUN>'			,cInfRem)-(AT('<XMUN>'			,cInfRem)+06))))
/*	Cep do End. do Remetente 	*/	ZI3->ZI3_REM013	:=	AllTrim(SubStr(cInfRem,AT('<CEP>'				,cInfRem)+05,(AT('</CEP>'			,cInfRem)-(AT('<CEP>'			,cInfRem)+05))))
/*	Sigla da UF do Remetente 	*/	ZI3->ZI3_REM014	:=	AllTrim(SubStr(cInfRem,AT('<UF>'				,cInfRem)+04,(AT('</UF>'			,cInfRem)-(AT('<UF>'			,cInfRem)+04))))
/*	Codigo do Pais Remetente 	*/	ZI3->ZI3_REM015	:=	AllTrim(SubStr(cInfRem,AT('<CPAIS>'				,cInfRem)+07,(AT('</CPAIS>'			,cInfRem)-(AT('<CPAIS>'			,cInfRem)+07))))
/*	Nome do Pais do Remetente	*/	ZI3->ZI3_REM016	:=	AllTrim(SubStr(cInfRem,AT('<XPAIS>'				,cInfRem)+07,(AT('</XPAIS>'			,cInfRem)-(AT('<XPAIS>'			,cInfRem)+07))))
/*	E-mail do Remetente      	*/	ZI3->ZI3_REM017	:=	AllTrim(SubStr(cInfRem,AT('<EMAIL>'				,cInfRem)+07,(AT('</EMAIL>'			,cInfRem)-(AT('<EMAIL>'			,cInfRem)+07))))
		EndIf
		If !Empty(cInfCol)
/*	LOCAL DA COLETA/RETIRADA	*/
/*	CNPJ do Local Coleta     	*/	ZI3->ZI3_LOC001	:=	AllTrim(SubStr(cInfCol,AT('<CNPJ>'				,cInfCol)+06,(AT('</CNPJ>'			,cInfCol)-(AT('<CNPJ>'			,cInfCol)+06))))
/*	CPF do Local Coleta      	*/	ZI3->ZI3_LOC002	:=	AllTrim(SubStr(cInfCol,AT('<CPF>'				,cInfCol)+05,(AT('</CPF>'			,cInfCol)-(AT('<CPF>'			,cInfCol)+05))))	
/*	Razao Social Local Coleta	*/	ZI3->ZI3_LOC003	:=	AllTrim(SubStr(cInfCol,AT('<XNOME>'				,cInfCol)+07,(AT('</XNOME>'			,cInfCol)-(AT('<XNOME>'			,cInfCol)+07))))				
/*	Logradouro Local Coleta  	*/	ZI3->ZI3_LOC004	:=	AllTrim(SubStr(cInfCol,AT('<XLGR>'				,cInfCol)+06,(AT('</XLGR>'			,cInfCol)-(AT('<XLGR>'			,cInfCol)+06))))	
/*	Num. do End. Local Coleta	*/	ZI3->ZI3_LOC005	:=	AllTrim(SubStr(cInfCol,AT('<NRO>'				,cInfCol)+05,(AT('</NRO>'			,cInfCol)-(AT('<NRO>'			,cInfCol)+05))))
/*	Compl. End. Local Coleta 	*/	ZI3->ZI3_LOC006	:=	AllTrim(SubStr(cInfCol,AT('<XCPL>'				,cInfCol)+06,(AT('</XCPL>'			,cInfCol)-(AT('<XCPL>'			,cInfCol)+06))))		
/*	Bairro do Local Coleta   	*/	ZI3->ZI3_LOC007	:=	AllTrim(SubStr(cInfCol,AT('<XBAIRRO>' 			,cInfCol)+09,(AT('</XBAIRRO>'		,cInfCol)-(AT('<XBAIRRO>'		,cInfCol)+09))))				
/*	Cod. Mun. do Local Coleta	*/	ZI3->ZI3_LOC008	:=	AllTrim(SubStr(cInfCol,AT('<CMUN>'				,cInfCol)+06,(AT('</CMUN>'			,cInfCol)-(AT('<CMUN>'			,cInfCol)+06))))	
/*	Nome Mun. Local Coleta   	*/	ZI3->ZI3_LOC009	:=	AllTrim(SubStr(cInfCol,AT('<XMUN>'				,cInfCol)+06,(AT('</XMUN>'			,cInfCol)-(AT('<XMUN>'			,cInfCol)+06))))	
/*	UF do Local Coleta       	*/	ZI3->ZI3_LOC010	:=	AllTrim(SubStr(cInfCol,AT('<UF>'				,cInfCol)+04,(AT('</UF>'			,cInfCol)-(AT('<UF>'			,cInfCol)+04))))
		EndIf
		If !Empty(cInfExp)
/*	EXPEDIDOR DA CARGA			*/
/*	CNPJ do Expedidor        	*/	ZI3->ZI3_EXP001	:=	AllTrim(SubStr(cInfExp,AT('<CNPJ>'				,cInfExp)+06,(AT('</CNPJ>'			,cInfExp)-(AT('<CNPJ>'			,cInfExp)+06))))
/*	CPF do Expedidor         	*/	ZI3->ZI3_EXP002	:=	AllTrim(SubStr(cInfExp,AT('<CPF>'				,cInfExp)+05,(AT('</CPF>'			,cInfExp)-(AT('<CPF>'			,cInfExp)+05))))
/*	Inscr. Estadual Expedidor	*/	ZI3->ZI3_EXP003	:=	AllTrim(SubStr(cInfExp,AT('<IE>'				,cInfExp)+04,(AT('</IE>'			,cInfExp)-(AT('<IE>'			,cInfExp)+04))))
/*	Nome/Razao Soc. Expedidor	*/	ZI3->ZI3_EXP004	:=	AllTrim(SubStr(cInfExp,AT('<XNOME>'				,cInfExp)+07,(AT('</XNOME>'			,cInfExp)-(AT('<XNOME>'			,cInfExp)+07))))
/*	Telefone do Expedidor    	*/	ZI3->ZI3_EXP005	:=	AllTrim(SubStr(cInfExp,AT('<FONE>'				,cInfExp)+06,(AT('</FONE>'			,cInfExp)-(AT('<FONE>'			,cInfExp)+06))))
/*	Logradouro do Expedidor  	*/	ZI3->ZI3_EXP006	:=	AllTrim(SubStr(cInfExp,AT('<XLGR>'				,cInfExp)+06,(AT('</XLGR>'			,cInfExp)-(AT('<XLGR>'			,cInfExp)+06))))
/*	Num. Endereco Expedidor  	*/	ZI3->ZI3_EXP007	:=	AllTrim(SubStr(cInfExp,AT('<NRO>'				,cInfExp)+05,(AT('</NRO>'			,cInfExp)-(AT('<NRO>'			,cInfExp)+05))))
/*	Compl. End. Expedidor    	*/	ZI3->ZI3_EXP008	:=	AllTrim(SubStr(cInfExp,AT('<XCPL>'				,cInfExp)+06,(AT('</XCPL>'			,cInfExp)-(AT('<XCPL>'			,cInfExp)+06))))
/*	Bairro do Expedidor      	*/	ZI3->ZI3_EXP009	:=	AllTrim(SubStr(cInfExp,AT('<XBAIRRO>'			,cInfExp)+09,(AT('</XBAIRRO>'		,cInfExp)-(AT('<XBAIRRO>'		,cInfExp)+09))))
/*	Cod. Munic. Expedidor    	*/	ZI3->ZI3_EXP010	:=	AllTrim(SubStr(cInfExp,AT('<CMUN>'				,cInfExp)+06,(AT('</CMUN>'			,cInfExp)-(AT('<CMUN>'			,cInfExp)+06))))
/*	Nome Municip. Expedidor  	*/	ZI3->ZI3_EXP011	:=	AllTrim(SubStr(cInfExp,AT('<XMUN>'				,cInfExp)+06,(AT('</XMUN>'			,cInfExp)-(AT('<XMUN>'			,cInfExp)+06))))
/*	Cep do Expedidor         	*/	ZI3->ZI3_EXP012	:=	AllTrim(SubStr(cInfExp,AT('<UF>'  				,cInfExp)+04,(AT('</UF>'			,cInfExp)-(AT('<UF>'			,cInfExp)+04))))
/*	UF do Expedidor          	*/	ZI3->ZI3_EXP013	:=	AllTrim(SubStr(cInfExp,AT('<CEP>' 				,cInfExp)+05,(AT('</CEP>'			,cInfExp)-(AT('<CEP>'			,cInfExp)+05))))
/*	Codigo Pais do Expedidor 	*/	ZI3->ZI3_EXP014	:=	AllTrim(SubStr(cInfExp,AT('<CPAIS>'				,cInfExp)+07,(AT('</CPAIS>'			,cInfExp)-(AT('<CPAIS>'			,cInfExp)+07))))
/*	Nome Pais do Expedidor   	*/	ZI3->ZI3_EXP015	:=	AllTrim(SubStr(cInfExp,AT('<XPAIS>'				,cInfExp)+07,(AT('</XPAIS>'			,cInfExp)-(AT('<XPAIS>'			,cInfExp)+07))))
/*	E-mail do Expedidor      	*/	ZI3->ZI3_EXP016	:=	AllTrim(SubStr(cInfExp,AT('<EMAIL>'				,cInfExp)+07,(AT('</EMAIL>'			,cInfExp)-(AT('<EMAIL>'			,cInfExp)+07))))
		EndIf
		If !Empty(cInfDes)
/*	DESTINATARIO DA CARGA		*/
/*	CNPJ do Destinatario		*/	ZI3->ZI3_DES001	:=	AllTrim(SubStr(cInfDes,AT('<CNPJ>'				,cInfDes)+06,(AT('</CNPJ>'			,cInfDes)-(AT('<CNPJ>'			,cInfDes)+06))))
/*	CPF do Destinatario			*/	ZI3->ZI3_DES002	:=	AllTrim(SubStr(cInfDes,AT('<CPF>'				,cInfDes)+05,(AT('</CPF>'			,cInfDes)-(AT('<CPF>'			,cInfDes)+05))))
/*	Inscr. Est. Destinatario	*/	ZI3->ZI3_DES003	:=	AllTrim(SubStr(cInfDes,AT('<IE>'				,cInfDes)+04,(AT('</IE>'			,cInfDes)-(AT('<IE>'			,cInfDes)+04))))
/*	Nome/Raz.Soc.Destinatario	*/	ZI3->ZI3_DES004	:=	AllTrim(SubStr(cInfDes,AT('<XNOME>'				,cInfDes)+07,(AT('</XNOME>'			,cInfDes)-(AT('<XNOME>'			,cInfDes)+07))))
/*	Telefone do Destinatario	*/	ZI3->ZI3_DES005	:=	AllTrim(SubStr(cInfDes,AT('<FONE>'				,cInfDes)+06,(AT('</FONE>'			,cInfDes)-(AT('<FONE>'			,cInfDes)+06))))
/*	Insc.Suframa Destinatario	*/	ZI3->ZI3_DES006	:=	AllTrim(SubStr(cInfDes,AT('<ISUF>'				,cInfDes)+06,(AT('</ISUF>'			,cInfDes)-(AT('<ISUF>'			,cInfDes)+06))))
/*	Logradouro Destinatario		*/	ZI3->ZI3_DES007	:=	AllTrim(SubStr(cInfDes,AT('<XLGR>'				,cInfDes)+06,(AT('</XLGR>'			,cInfDes)-(AT('<XLGR>'			,cInfDes)+06))))
/*	Num. Ender. Destinatario	*/	ZI3->ZI3_DES008	:=	AllTrim(SubStr(cInfDes,AT('<NRO>'				,cInfDes)+05,(AT('</NRO>'			,cInfDes)-(AT('<NRO>'			,cInfDes)+05))))
/*	Compl. End. Destinatario	*/	ZI3->ZI3_DES009	:=	AllTrim(SubStr(cInfDes,AT('<XCPL>'				,cInfDes)+06,(AT('</XCPL>'			,cInfDes)-(AT('<XCPL>'			,cInfDes)+06))))
/*	Bairro do Destinatario		*/	ZI3->ZI3_DES010	:=	AllTrim(SubStr(cInfDes,AT('<XBAIRRO>'			,cInfDes)+09,(AT('</BAIRRO>'		,cInfDes)-(AT('<XBAIRRO>'		,cInfDes)+09))))
/*	Cod. Munic. Destinatario	*/	ZI3->ZI3_DES011	:=	AllTrim(SubStr(cInfDes,AT('<CMUN>'				,cInfDes)+06,(AT('</CMUN>'			,cInfDes)-(AT('<CMUN>'			,cInfDes)+06))))
/*	Nome Mun. Destinatario		*/	ZI3->ZI3_DES012	:=	AllTrim(SubStr(cInfDes,AT('<XMUN>'				,cInfDes)+06,(AT('</XMUN>'			,cInfDes)-(AT('<XMUN>'			,cInfDes)+06))))
/*	Cep do Destinatario			*/	ZI3->ZI3_DES013	:=	AllTrim(SubStr(cInfDes,AT('<CEP>'				,cInfDes)+05,(AT('</CEP>'			,cInfDes)-(AT('<CEP>'			,cInfDes)+05))))
/*	UF do Destinatario			*/	ZI3->ZI3_DES014	:=	AllTrim(SubStr(cInfDes,AT('<UF>'				,cInfDes)+04,(AT('</UF>'			,cInfDes)-(AT('<UF>'			,cInfDes)+04))))
/*	Codigo Pais Destinatario	*/	ZI3->ZI3_DES015	:=	AllTrim(SubStr(cInfDes,AT('<CPAIS>'				,cInfDes)+07,(AT('</CPAIS>'			,cInfDes)-(AT('<CPAIS>'			,cInfDes)+07))))
/*	Nome Pais Destinatario		*/	ZI3->ZI3_DES016	:=	AllTrim(SubStr(cInfDes,AT('<XPAIS>'				,cInfDes)+07,(AT('</XPAIS>'			,cInfDes)-(AT('<XPAIS>'			,cInfDes)+07))))
/*	E-mail do Destinatario		*/	ZI3->ZI3_DES017	:=	AllTrim(SubStr(cInfDes,AT('<EMAIL>'				,cInfDes)+07,(AT('</EMAIL>'			,cInfDes)-(AT('<EMAIL>'			,cInfDes)+07))))
		EndIf
		If !Empty(cInfRec)
/*	RECEBEDOR DA CARGA			*/
/*	CNPJ do Recebedor			*/	ZI3->ZI3_REC001	:=	AllTrim(SubStr(cInfRec,AT('<CNPJ>'				,cInfRec)+06,(AT('</CNPJ>'			,cInfRec)-(AT('<CNPJ>'			,cInfRec)+06))))
/*	CPF do Recebedor			*/	ZI3->ZI3_REC002	:=	AllTrim(SubStr(cInfRec,AT('<CPF>'				,cInfRec)+05,(AT('</CPF>'			,cInfRec)-(AT('<CPF>'			,cInfRec)+05))))
/*	Inscr. Estadual Recebedor	*/	ZI3->ZI3_REC003	:=	AllTrim(SubStr(cInfRec,AT('<IE>'				,cInfRec)+04,(AT('</IE>'			,cInfRec)-(AT('<IE>'			,cInfRec)+04))))
/*	Nome/Razao Soc. Recebedor	*/	ZI3->ZI3_REC004	:=	AllTrim(SubStr(cInfRec,AT('<XNOME>'				,cInfRec)+07,(AT('</XNOME>'			,cInfRec)-(AT('<XNOME>'			,cInfRec)+07))))
/*	Telefone do Recebedor		*/	ZI3->ZI3_REC005	:=	AllTrim(SubStr(cInfRec,AT('<FONE>'				,cInfRec)+06,(AT('</FONE>'			,cInfRec)-(AT('<FONE>'			,cInfRec)+06))))
/*	Logradouro do Recebedor		*/	ZI3->ZI3_REC006	:=	AllTrim(SubStr(cInfRec,AT('<XLGR>'				,cInfRec)+06,(AT('</XLGR>'			,cInfRec)-(AT('<XLGR>'			,cInfRec)+06))))
/*	Num. Endereco Recebedor		*/	ZI3->ZI3_REC007	:=	AllTrim(SubStr(cInfRec,AT('<NRO>'				,cInfRec)+05,(AT('</NRO>'			,cInfRec)-(AT('<NRO>'			,cInfRec)+05))))
/*	Compl. End. Recebedor		*/	ZI3->ZI3_REC008	:=	AllTrim(SubStr(cInfRec,AT('<XCPL>'				,cInfRec)+06,(AT('</XCPL>'			,cInfRec)-(AT('<XCPL>'			,cInfRec)+06))))
/*	Bairro do Recebedor			*/	ZI3->ZI3_REC009	:=	AllTrim(SubStr(cInfRec,AT('<XBAIRRO>'			,cInfRec)+09,(AT('</BAIRRO>'		,cInfRec)-(AT('<XBAIRRO>'		,cInfRec)+09))))
/*	Cod. Munic. Recebedor		*/	ZI3->ZI3_REC010	:=	AllTrim(SubStr(cInfRec,AT('<CMUN>'				,cInfRec)+06,(AT('</CMUN>'			,cInfRec)-(AT('<CMUN>'			,cInfRec)+06))))
/*	Nome Municip. Recebedor		*/	ZI3->ZI3_REC011	:=	AllTrim(SubStr(cInfRec,AT('<XMUN>'				,cInfRec)+06,(AT('</XMUN>'			,cInfRec)-(AT('<XMUN>'			,cInfRec)+06))))
/*	Cep do Recebedor			*/	ZI3->ZI3_REC012	:=	AllTrim(SubStr(cInfRec,AT('<CEP>'				,cInfRec)+05,(AT('</CEP>'			,cInfRec)-(AT('<CEP>'			,cInfRec)+05))))
/*	UF do Recebedor				*/	ZI3->ZI3_REC013	:=	AllTrim(SubStr(cInfRec,AT('<UF>'				,cInfRec)+04,(AT('</UF>'			,cInfRec)-(AT('<UF>'			,cInfRec)+04))))
/*	Codigo Pais do Recebedor	*/	ZI3->ZI3_REC014	:=	AllTrim(SubStr(cInfRec,AT('<CPAIS>'				,cInfRec)+07,(AT('</CPAIS>'			,cInfRec)-(AT('<CPAIS>'			,cInfRec)+07))))
/*	Nome Pais do Recebedor		*/	ZI3->ZI3_REC015	:=	AllTrim(SubStr(cInfRec,AT('<XPAIS>'				,cInfRec)+07,(AT('</XPAIS>'			,cInfRec)-(AT('<XPAIS>'			,cInfRec)+07))))
/*	E-mail do Recebedor			*/	ZI3->ZI3_REC016	:=	AllTrim(SubStr(cInfRec,AT('<EMAIL>'				,cInfRec)+07,(AT('</EMAIL>'			,cInfRec)-(AT('<EMAIL>'			,cInfRec)+07))))
		EndIf
		If !Empty(cInfLoc)
/*	LOCAL DA ENTREGA DO CTe		*/
/*	CNPJ do Local Entrega		*/	ZI3->ZI3_LOE001	:=	AllTrim(SubStr(cInfLoc,AT('<CNPJ>'				,cInfLoc)+06,(AT('</CNPJ>'			,cInfLoc)-(AT('<CNPJ>'			,cInfLoc)+06))))
/*	CPF do Local Entrega		*/	ZI3->ZI3_LOE002	:=	AllTrim(SubStr(cInfLoc,AT('<CPF>'				,cInfLoc)+05,(AT('</CPF>'			,cInfLoc)-(AT('<CPF>'			,cInfLoc)+05))))
/*	Razao Soc. Local Entrega	*/	ZI3->ZI3_LOE003	:=	AllTrim(SubStr(cInfLoc,AT('<XNOME>'				,cInfLoc)+07,(AT('</XNOME>'			,cInfLoc)-(AT('<XNOME>'			,cInfLoc)+07))))
/*	Lograd. Local Entrega		*/	ZI3->ZI3_LOE004	:=	AllTrim(SubStr(cInfLoc,AT('<XLGR>'				,cInfLoc)+06,(AT('</XLGR>'			,cInfLoc)-(AT('<XLGR>'			,cInfLoc)+06))))
/*	Num. End. Local Entrega		*/	ZI3->ZI3_LOE005	:=	AllTrim(SubStr(cInfLoc,AT('<NRO>'				,cInfLoc)+05,(AT('</NRO>'			,cInfLoc)-(AT('<NRO>'			,cInfLoc)+05))))
/*	Compl. End. Local Entrega	*/	ZI3->ZI3_LOE006	:=	AllTrim(SubStr(cInfLoc,AT('<XCPL>'				,cInfLoc)+06,(AT('</XCPL>'			,cInfLoc)-(AT('<XCPL>'			,cInfLoc)+06))))
/*	Bairro do Local Entrega		*/	ZI3->ZI3_LOE007	:=	AllTrim(SubStr(cInfLoc,AT('<XBAIRRO>'			,cInfLoc)+09,(AT('</XBAIRRO>'		,cInfLoc)-(AT('<XBAIRRO>'		,cInfLoc)+09))))
/*	Cod. Mun. Local Entrega		*/	ZI3->ZI3_LOE008	:=	AllTrim(SubStr(cInfLoc,AT('<CMUN>'				,cInfLoc)+06,(AT('</CMUN>'			,cInfLoc)-(AT('<CMUN>'			,cInfLoc)+06))))
/*	Nome Mun. Local Entrega		*/	ZI3->ZI3_LOE009	:=	Alltrim(SubStr(cInfLoc,AT('<XMUN>'				,cInfLoc)+06,(AT('</XMUN>'			,cInfLoc)-(AT('<XMUN>'			,cInfLoc)+06))))
/*	UF do Local Entrega			*/	ZI3->ZI3_LOE010	:=	Alltrim(SubStr(cInfLoc,AT('<UF>'				,cInfLoc)+04,(AT('</UF>'			,cInfLoc)-(AT('<UF>'			,cInfLoc)+04))))
		EndIf
		If !Empty(cInfVSr)
/*	VALORES DO SERVIÇO			*/
/*	Valor total do Servico		*/	ZI3->ZI3_VLS001	:=	Val(Alltrim(SubStr(cInfVSr,AT('<VTPREST>'		,cInfVSr)+09,(AT('</VTPREST>'		,cInfVSr)-(AT('<VTPREST>'		,cInfVSr)+09)))))
/*	Valor a Receber				*/	ZI3->ZI3_VLS002	:=	Val(Alltrim(SubStr(cInfVSr,AT('<VREC>'			,cInfVSr)+06,(AT('</VREC>'			,cInfVSr)-(AT('<VREC>'			,cInfVSr)+06)))))
		EndIf
		If !Empty(cInfCrg)
/*	CTe NORMAL E SUBSTITUTO		*/
/*	Valor Total da Carga		*/	ZI3->ZI3_ICA001	:=	Val(Alltrim(SubStr(cInfCrg,AT('<VCARGA>'		,cInfCrg)+08,(AT('</VCARGA>'		,cInfCrg)-(AT('<VCARGA>'		,cInfCrg)+08)))))
/*	Descri Produto Predominante	*/	ZI3->ZI3_ICA002	:=		Alltrim(SubStr(cInfCrg,AT('<PRODPRED>'		,cInfCrg)+10,(AT('</PRODPRED>'		,cInfCrg)-(AT('<PRODPRED>'		,cInfCrg)+10))))
/*	Outras Caracteristicas		*/	ZI3->ZI3_ICA003	:=		Alltrim(SubStr(cInfCrg,AT('<XOUTCAT>'		,cInfCrg)+09,(AT('</XOUTCAT>'		,cInfCrg)-(AT('<XOUTCAT>'		,cInfCrg)+09))))
		EndIf
		If !Empty(cInfFat)
/*	COBRANÇA					*/
/*	Numero da Fatura			*/	ZI3->ZI3_COB001	:=		Alltrim(SubStr(cInfFat,AT('<NFAT>'			,cInfFat)+06,(AT('</NFAT>'			,cInfFat)-(AT('<NFAT>'			,cInfFat)+06))))
/*	Valor Original da Fatura	*/	ZI3->ZI3_COB002	:=	Val(Alltrim(SubStr(cInfFat,AT('<VORIG>'			,cInfFat)+07,(AT('</VORIG>'			,cInfFat)-(AT('<VORIG>'			,cInfFat)+07)))))
/*	Valor de Desconto			*/	ZI3->ZI3_COB003	:=	Val(Alltrim(SubStr(cInfFat,AT('<VDESC>'			,cInfFat)+07,(AT('</VDESC>'			,cInfFat)-(AT('<VDESC>'			,cInfFat)+07)))))
/*	Valor Liquido da Fatura		*/	ZI3->ZI3_COB004	:=	Val(Alltrim(SubStr(cInfFat,AT('<VLIQ>'			,cInfFat)+06,(AT('</VLIQ>'			,cInfFat)-(AT('<VLIQ>'			,cInfFat)+06)))))
		EndIf
		MSUNLOCK()

//////////////////////////////////////////////////////////////////////////////////////////////////////////
//	CONTAGEM DOS ITENS PARA GRAVAR NA TABELA ZI4														//
//////////////////////////////////////////////////////////////////////////////////////////////////////////
nQtd	:=	0
nQtdX	:=	0
//	QTD DOCUMENTOS DA CARGA (NF+NFE+OUTROS)
If !Empty(cInfNf)
	cString :=	cInfNf
	cLimita	:=	"/INFNF"
	nQtdX 	:= CONTA_QTD(cString,cLimita,nQtd)
EndIf
If !Empty(cInfNfe)
	cString :=	cInfNfe
	cLimita	:=	"/INFNFE"
	nQtdX 	+= CONTA_QTD(cString,cLimita,nQtd)
EndIf
If !Empty(cInfOut)
	cString :=	cInfOut
	cLimita	:=	"/INFOUTROS"
	nQtdX 	+= CONTA_QTD(cString,cLimita,nQtd)
	If nQtdX > nQtd
		nQtd := nQtdX
	EndIf 
EndIf
//	QTD PONTOS DE PASSAGEM
If !Empty(cInfPas)
	cString :=	cInfPas
	cLimita	:=	"/XPASS"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD COMPONENTES DO VALOR DA PRESTAÇÃO
If !Empty(cInfVlS)
	cString :=	cInfVlS
	cLimita	:=	"/COMP"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD ITENS DE QUANTIDADE DE CARGA
If !Empty(cInfQtC)
	cString :=	cInfQtC
	cLimita	:=	"/INFQ"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD ITENS UNID TRANSPORTE
If !Empty(cInfUnT)
	cString :=	cInfUnT
	cLimita	:=	"/INFUNIDTRANSP"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD ITENS UNID CARGA
If !Empty(cInfUnC)
	cString :=	cInfUnC
	cLimita	:=	"/INFUNIDCARGA"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD LACRES DA UNID TRANSPORTE
If !Empty(cInfLUT)
	cString :=	cInfLUT
	cLimita	:=	"/LACUNIDTRANSP"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD APOLICES SEGURO
If !Empty(cInfSeg)
	cString :=	cInfSeg
	cLimita	:=	"/SEG"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD MODAL
If !Empty(cInfMod)
	cString :=	cInfMod
	cLimita	:=	"/INFMODAL"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD ORDENS DE COLETA ASSOCIADAS
If !Empty(cInfOcc)
	cString :=	cInfOcc
	cLimita	:=	"/OCC"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD VALES PEDÁGIOS
If !Empty(cInfVPed)
	cString :=	cInfVPed
	cLimita	:=	"/VALEPED"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD VEÍCULOS
If !Empty(cInfVeic)
	cString :=	cInfVeic
	cLimita	:=	"/VEIC"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD LACRES MODAL
If !Empty(cInfLacr)
	cString :=	cInfLacr
	cLimita	:=	"/LACRODO"
	nQtd := CONTA_QTD(cString,cLimita,nQtd)
EndIf
//	QTD ICMS
If !Empty(cInfIcm)
	nQtdX	:=	0
	cString :=	cInfIcm
	cLimita	:=	"/ICMS00"
	nQtdX := CONTA_QTD(cString,cLimita,0)
	cLimita	:=	"/ICMS20"
	nQtdX := CONTA_QTD(cString,cLimita,nQtdX)
	cLimita	:=	"/ICMS45"
	nQtdX := CONTA_QTD(cString,cLimita,nQtdX)
	cLimita	:=	"/ICMS60"
	nQtdX := CONTA_QTD(cString,cLimita,nQtdX)
	cLimita	:=	"/ICMS90"
	nQtdX := CONTA_QTD(cString,cLimita,nQtdX)
	cLimita	:=	"/ICMSOUTRAUF"
	nQtdX := CONTA_QTD(cString,cLimita,nQtdX)
	If nQtdX > nQtd
		nQtd := nQtdX
	EndIf 
EndIf

If nQtd = 0
	nQtd := 1
EndIF


//////////////////////////////////////////////////////////////////////////////////////////////////////////
//	GRAVA REGISTROS NA TABELA ZI4 - DETALHES DA IMPORTAÇÃO DO CTe										//
//////////////////////////////////////////////////////////////////////////////////////////////////////////
	For n = 1 To nQtd
		cSeqNum	:=	Soma1(cSeqNum)
		dbSelectArea("ZI4")
		dbSetOrder(3)
		If dbSeek(xFilial("ZI4") + cSerie + cNumero + cSeqNum)
			Return()
		EndIf
		RecLock("ZI4",.T.)
/*	INFORMAÇÕES IMPORTAÇÃO	*/
/*	Filial do Registro imp	*/		ZI4->ZI4_FILIAL	:=	xFilial("ZI4")
/*	Data Exec. Importacao	*/		ZI4->ZI4_IMP001	:=	dDataImp
/*	Hora Exec. Importacao	*/		ZI4->ZI4_IMP002	:=	cTimeImp
/*	Endereco Arq. Importado	*/		ZI4->ZI4_IMP003	:=	cDirXml
/*	Nome do Arquivo Import	*/		ZI4->ZI4_IMP004	:=	cNomeArq
/*	Tipo de Importação		*/		ZI4->ZI4_IMP004	:=	cTipoImp
/*	Numero Sequencial		*/		ZI4->ZI4_IMP005	:=	cSeqNum
/*	Chave do CTe			*/		ZI4->ZI4_IDE000	:=	cChave
/*	Série do CTe			*/		ZI4->ZI4_IDE001	:=	cSerie
/*	Número do CTe			*/		ZI4->ZI4_IDE002	:=	cNumero
		If !Empty(cInfFlu)
/*	* PREV FLUXO DA CARGA	  	*/
/*	Sigla ou Cod Int. Origem 	*/	ZI4->ZI4_FLU001	:=		Alltrim(SubStr(cInfFlu,AT('<XORIG>'			,cInfFlu)+07,(AT('</XORIG>'			,cInflu)-(AT('<XORIG>'			,cInfFlu)+07))))
/*	Sigla ou Cod Int. Destino	*/	ZI4->ZI4_FLU003	:=		Alltrim(SubStr(cInfFlu,AT('<XDEST>'			,cInfFlu)+07,(AT('</XDEST>'			,cInflu)-(AT('<XDEST>'			,cInfFlu)+07))))
/*	Codigo da rota de Entrega	*/	ZI4->ZI4_FLU004	:=		Alltrim(SubStr(cInfFlu,AT('<XROTA>'			,cInfFlu)+07,(AT('</XROTA>'			,cInflu)-(AT('<XROTA>'			,cInfFlu)+07))))
			If !Empty(cInFPas)
/*	* PONTOS DE PASSAGEM	  	*/
/*	Sigla ou Cod Int Passagem	*/	ZI4->ZI4_FLU002	:=		Alltrim(SubStr(cInFPas,AT('<XPASS>'			,cInFPas)+06,(AT('</XPASS>'			,cInFPas)-(AT('<XPASS>'			,cInFPas)+06))))
				cInFPas	:=	AllTrim(SubStr(cInFPas,AT('</XPASS>',cInFPas)+08,Len(cInFPas)))
			EndIf
			cInfFlu	:=	AllTrim(SubStr(cInfFlu,AT('</XROTA>',cInfFlu)+08,Len(cInfFlu)))
		EndIf
		If !Empty(cInfVlS)
/*	* COMP. VALOR DA PRESTAÇÃO 	*/
/*	Nome do Componente       	*/	ZI4->ZI4_VLS001	:=		Alltrim(SubStr(cInfVlS,AT('<XNOME>'			,cInfVlS)+07,(AT('</XNOME>'			,cInfVlS)-(AT('<XNOME>'			,cInfVlS)+07))))
/*	Valor do Componente      	*/	ZI4->ZI4_VLS002	:=	Val(Alltrim(SubStr(cInfVlS,AT('<VCOMP>'			,cInfVlS)+07,(AT('</VCOMP>'			,cInfVlS)-(AT('<VCOMP>'			,cInfVlS)+07)))))
			cInfVlS	:=	AllTrim(SubStr(cInfVlS,AT('</VCOMP>',cInfVlS)+08,Len(cInfVlS)))
		EndIf
		If Empty(cInfQtC)
/*	* INFORM. CARGA - QTD CARGA */
/*	Codigo Unidade de Medida 	*/	ZI4->ZI4_ICA001	:=		Alltrim(SubStr(cInfQtC,AT('<CUNID>'			,cInfQtC)+07,(AT('</CUNID>'			,cInfQtC)-(AT('<CUNID>'			,cInfQtC)+07))))
/*	Tipo de Medida           	*/	ZI4->ZI4_ICA002	:=		Alltrim(SubStr(cInfQtC,AT('<TPMED>'			,cInfQtC)+07,(AT('</TPMED>'			,cInfQtC)-(AT('<TPMED>'			,cInfQtC)+07))))
/*	Quantidade               	*/	ZI4->ZI4_ICA003	:=	Val(Alltrim(SubStr(cInfQtC,AT('<QCARGA>'		,cInfQtC)+08,(AT('</QCARGA>'		,cInfQtC)-(AT('<QCARGA>'		,cInfQtC)+08)))))
			cInfQtC	:=	AllTrim(SubStr(cInfQtC,AT('</QCARGA>',cInfQtC)+09,Len(cInfQtC)))
		EndIf
		If !Empty(cInfNf)
/*	* NOTAS FISCAIS			  	*/
/*	Numero do Romaneio       	*/	ZI4->ZI4_NFC001	:=		Alltrim(SubStr(cInfNf,AT('<NROMA>'			,cInfNf)+07,(AT('</NROMA>'			,cInfNf)-(AT('<NROMA>'			,cInfNf)+07))))
/*	Numero do Pedido         	*/	ZI4->ZI4_NFC002	:=		Alltrim(SubStr(cInfNf,AT('<NPED>'			,cInfNf)+06,(AT('</NPED>'			,cInfNf)-(AT('<NPED>'			,cInfNf)+06))))
/*	Modelo da NF             	*/	ZI4->ZI4_NFC003	:=		Alltrim(SubStr(cInfNf,AT('<MOD>'			,cInfNf)+05,(AT('</MOD>'			,cInfNf)-(AT('<MOD>'			,cInfNf)+05))))
/*	Serie da NF              	*/	ZI4->ZI4_NFC004	:=		Alltrim(SubStr(cInfNf,AT('<SERIE>'			,cInfNf)+07,(AT('</SERIE>'			,cInfNf)-(AT('<SERIE>'			,cInfNf)+07))))
/*	Numero do Documento			*/	ZI4->ZI4_NFC005	:=		Alltrim(SubStr(cInfNf,AT('<NDOC>'			,cInfNf)+06,(AT('</NDOC>'			,cInfNf)-(AT('<NDOC>'			,cInfNf)+06))))
										cDt_Hr	:=	Space(20)
										cDt_Hr	:=	Alltrim(SubStr(cInfNf,AT('<DEMI>'			,cInfNf)+06,(AT('</DEMI>'			,cInfNf)-(AT('<DEMI>'			,cInfNf)+06))))
/*	Data de Emissao do Documento*/	ZI4->ZI4_NFC006	:=	StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
/*	Vlr da Base do ICMS da NF	*/	ZI4->ZI4_NFC007	:=	Val(Alltrim(SubStr(cInfNf,AT('<VBC>'			,cInfNf)+05,(AT('</VBC>'			,cInfNf)-(AT('<VBC>'			,cInfNf)+05)))))
/*	Valor do ICMS da NF      	*/	ZI4->ZI4_NFC008	:=	Val(Alltrim(SubStr(cInfNf,AT('<VICMS>'			,cInfNf)+07,(AT('</VICMS>'			,cInfNf)-(AT('<VICMS>'			,cInfNf)+07)))))
/*	Vlr da Base ICMS ST da NF	*/	ZI4->ZI4_NFC009	:=	Val(Alltrim(SubStr(cInfNf,AT('<VBCST>'			,cInfNf)+07,(AT('</VBCST>'			,cInfNf)-(AT('<VBCST>'			,cInfNf)+07)))))
/*	Valor do ICMS ST da NF   	*/	ZI4->ZI4_NFC010	:=	Val(Alltrim(SubStr(cInfNf,AT('<VST>'			,cInfNf)+05,(AT('</VST>'			,cInfNf)-(AT('<VST>'			,cInfNf)+05)))))
/*	Vlr tot Produtos da NF		*/	ZI4->ZI4_NFC011	:=	Val(Alltrim(SubStr(cInfNf,AT('<VPROD>'			,cInfNf)+07,(AT('</VPROD>'			,cInfNf)-(AT('<VPROD>'			,cInfNf)+07)))))
/*	Valor Total do Documento	*/	ZI4->ZI4_NFC012	:=	Val(Alltrim(SubStr(cInfNf,AT('<VNF>'			,cInfNf)+05,(AT('</VNF>'			,cInfNf)-(AT('<VNF>'			,cInfNf)+05)))))
/*	Valor Total do Documento	*/	ZI4->ZI4_NFC012	:=	Val(Alltrim(SubStr(cInfNf,AT('<VDOCFISC>'		,cInfNf)+10,(AT('</VDOCFISC>'		,cInfNf)-(AT('<VDOCFISC>'		,cInfNf)+10)))))
/*	CFOP predominante na NF  	*/	ZI4->ZI4_NFC013	:=		Alltrim(SubStr(cInfNf,AT('<NCFOP>'			,cInfNf)+07,(AT('</NCFOP>'			,cInfNf)-(AT('<NCFOP>'			,cInfNf)+07))))
/*	Peso Total da NF (KG)    	*/	ZI4->ZI4_NFC014	:=	Val(Alltrim(SubStr(cInfNf,AT('<NPESO>'			,cInfNf)+07,(AT('</NPESO>'			,cInfNf)-(AT('<NPESO>'			,cInfNf)+07)))))
/*	Pin Suframa              	*/	ZI4->ZI4_NFC015	:=		Alltrim(SubStr(cInfNf,AT('<PIN>'			,cInfNf)+05,(AT('</PIN>'			,cInfNf)-(AT('<PIN>'			,cInfNf)+05))))
										cDt_Hr	:=	Space(20)
										cDt_Hr	:=	Alltrim(SubStr(cInfNf,AT('<DPREV>'			,cInfNf)+07,(AT('</DPREV>'			,cInfNf)-(AT('<DPREV>'			,cInfNf)+07))))
/*	Data Prevista de Entrega 	*/	ZI4->ZI4_NFC016	:=		StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
			If Empty(ZI4->ZI4_NFC016)
				cInfNF	:=	AllTrim(SubStr(cInfNf,AT('</NCFOP>',cInfNf)+08,Len(cInfNf)))
			Else
				cInfNF	:=	AllTrim(SubStr(cInfNf,AT('</DPREV>',cInfNf)+08,Len(cInfNf)))
			EndIf
		EndIf
		If !Empty(cInfNFe)
/*	* NOTAS FISCAIS  ELETRÔNICAS*/
/*	Chave da NFe             	*/	ZI4->ZI4_NFC017	:=		Alltrim(SubStr(cInfNFe,AT('<CHAVE>'			,cInfNFe)+07,(AT('</CHAVE>'			,cInfNFe)-(AT('<CHAVE>'			,cInfNFe)+07))))
/*	Pin Suframa              	*/	ZI4->ZI4_NFC015	:=		Alltrim(SubStr(cInfNFe,AT('<PIN>'			,cInfNFe)+05,(AT('</PIN>'			,cInfNFe)-(AT('<PIN>'			,cInfNFe)+05))))
			If Empty(ZI4->ZI4_NFC015)
				cInfOut	:=	AllTrim(SubStr(cInfOut,AT('</CHAVE>',cInfOut)+08,Len(cInfOut)))
			Else
				cInfOut	:=	AllTrim(SubStr(cInfOut,AT('</PIN>',cInfOut)+06,Len(cInfOut)))
			EndIf
		EndIf
		If !Empty(cInfOut)
/*	* DEMAIS DOCUMENTOS DA CARGA*/
/*	Tipo de Docto. originario	*/	ZI4->ZI4_NFC018	:=		Alltrim(SubStr(cInfOut,AT('<TPDOC>'			,cInfOut)+07,(AT('</TPDOC>'			,cInfDoc)-(AT('<TPDOC>'			,cInfOut)+07))))
/*	Descricao do Tipo 99     	*/	ZI4->ZI4_NFC019	:=		Alltrim(SubStr(cInfOut,AT('<DESCOUTROS>'	,cInfOut)+12,(AT('</DESCOUTROS>'	,cInfDoc)-(AT('<DESCOUTROS>'	,cInfOut)+12))))
/*	Numero do Documento			*/	ZI4->ZI4_NFC005	:=		Alltrim(SubStr(cInfOut,AT('<NDOC>'			,cInfOut)+06,(AT('</NDOC>'			,cInfDoc)-(AT('<NDOC>'			,cInfOut)+06))))
										cDt_Hr	:=	Space(20)
										cDt_Hr	:=	Alltrim(SubStr(cInfOut,AT('<DEMI>'			,cInfOut)+06,(AT('</DEMI>'			,cInfDoc)-(AT('<DEMI>'			,cInfOut)+06))))
/*	Data de Emissao do Documento*/	ZI4->ZI4_NFC006	:=		StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
			If Empty(ZI4->ZI4_NFC006)
				cInfOut	:=	AllTrim(SubStr(cInfOut,AT('</TPDOC>',cInfOut)+08,Len(cInfOut)))
			Else
				cInfOut	:=	AllTrim(SubStr(cInfOut,AT('</DEMI>',cInfOut)+07,Len(cInfOut)))
			EndIf
		EndIf
		If !Empty(cInfUnT)
/*	* UNIDADES DE TRANSPORTE	*/
/*	Tipo Unid. Transporte    	*/	ZI4->ZI4_NFC020	:=		Alltrim(SubStr(cInfUnT,AT('<TPUNIDTRANSP>'	,cInfUnT)+14,(AT('</TPUNIDTRANSP>'	,cInfUnT)-(AT('<TPUNIDTRANSP>'	,cInfUnT)+14))))
/*	Ident. Unid. Transporte  	*/	ZI4->ZI4_NFC021	:=		Alltrim(SubStr(cInfUnT,AT('<IDUNIDTRANSP>'	,cInfUnT)+14,(AT('</IDUNIDTRANSP>'	,cInfUnT)-(AT('<IDUNIDTRANSP>'	,cInfUnT)+14))))
			If !Empty(cInfLUT)
/*	* LACRES DAS UNID. TRANSP.	*/
/*	Numero do Lacre          	*/	ZI4->ZI4_NFC022	:=		Alltrim(SubStr(cInfLUT,AT('<NLACRE>'		,cInfLUT)+08,(AT('</NLACRE>'		,cInfLUT)-(AT('<NLACRE>'		,cInfLUT)+08))))
				cInfUnT:=	AllTrim(SubStr(cInfLUT,AT('</NLACRE>',cInfLUT)+09,Len(cInfLUT)))
			EndIf
			If !Empty(cInfUnC)
/*	* UNIDADES DE CARGA			*/
/*	Dispositivo de Carga     	*/	ZI4->ZI4_NFC023	:=		Alltrim(SubStr(cInfUnC,AT('<TPUNIDCARGA>'	,cInfUnC)+13,(AT('</TPUNIDCARGA>'	,cInfUnC)-(AT('<TPUNIDCARGA>'	,cInfUnC)+13))))
				cInfUnC:=	AllTrim(SubStr(cInfUnC,AT('</TPUNIDCARGA>',cInfUnC)+14,Len(cInfUnC)))
			EndIf
/*	Quantidade Rateada       	*/	ZI4->ZI4_NFC024	:=	Val(Alltrim(SubStr(cInfUnT,AT('<QRAT>'			,cInfUnT)+06,(AT('</QRAT>'			,cInfUnT)-(AT('<QRAT>'			,cInfUnT)+06)))))
	//cInfUnT:=	AllTrim(SubStr(cInfUnT,AT('</QRAT>',cInfUnT)+07,Len(cInfUnT)))
		EndIf
		If !Empty(cInfSeg)
/*	SEGURO DA CARGA				*/
/*	Responsavel pelo seguro  	*/	ZI4->ZI4_SEG001	:=		Alltrim(SubStr(cInfSeg,AT('<RESPSEG>'		,cInfSeg)+09,(AT('</RESPSEG>'		,cInfSeg)-(AT('<RESPSEG>'		,cInfSeg)+09))))
/*	Nome da Seguradora       	*/	ZI4->ZI4_SEG002	:=		Alltrim(SubStr(cInfSeg,AT('<XSEG>'			,cInfSeg)+06,(AT('</XSEG>'			,cInfSeg)-(AT('<XSEG>'			,cInfSeg)+06))))
/*	Numero da Apolice        	*/	ZI4->ZI4_SEG003	:=		Alltrim(SubStr(cInfSeg,AT('<NAPOL>'			,cInfSeg)+07,(AT('</NAPOL>'			,cInfSeg)-(AT('<NAPOL>'			,cInfSeg)+07))))
/*	Numero da Averbacao      	*/	ZI4->ZI4_SEG004	:=		Alltrim(SubStr(cInfSeg,AT('<NAVER>'			,cInfSeg)+07,(AT('</NAVER>'			,cInfSeg)-(AT('<NAVER>'			,cInfSeg)+07))))
/*	Valor da Carga           	*/	ZI4->ZI4_SEG005	:=	Val(Alltrim(SubStr(cInfSeg,AT('<VCARGA>'		,cInfSeg)+08,(AT('</VCARGA>'		,cInfSeg)-(AT('<VCARGA>'		,cInfSeg)+08)))))
			cInfSeg	:=	AllTrim(SubStr(cInfSeg,AT('</VCARGA>',cInfSeg)+09,Len(cInfSeg)))
		EndIf
		If !Empty(cInfMod)
/*	MODAL RODOVIARIO			*/
/*	Versao do Modal          	*/	ZI4->ZI4_MDR001	:=		Alltrim(SubStr(cInfMod,AT('<VERSAOMODAL="'	,cInfMod)+14,05))
			If !Empty(cInfRodo)
/*	Numero RNTRC             	*/	ZI4->ZI4_MDR002	:=		Alltrim(SubStr(cInfRodo,AT('<RNTRC>'		,cInfRodo)+07,(AT('</RNTRC>'		,cInfRodo)-(AT('<RNTRC>'		,cInfRodo)+07))))
										cDt_Hr	:=	Space(10)
										cDt_Hr	:=			Alltrim(SubStr(cInfRodo,AT('<DPREV>'		,cInfRodo)+07,(AT('</DPREV>'		,cInfRodo)-(AT('<DPREV>'		,cInfRodo)+07))))
/*	Data Prevista de Entrega 	*/	ZI4->ZI4_MDR003	:=		StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
/*	Indicador da Lotacao     	*/	ZI4->ZI4_MDR004	:=		Alltrim(SubStr(cInfRodo,AT('<LOTA>'			,cInfRodo)+06,(AT('</LOTA>'			,cInfRodo)-(AT('<LOTA>'			,cInfRodo)+06))))
/*	Cod Ident Operacao Transp	*/	ZI4->ZI4_MDR005	:=		Alltrim(SubStr(cInfRodo,AT('<CIOT>'			,cInfRodo)+06,(AT('</CIOT>'			,cInfRodo)-(AT('<CIOT>'			,cInfRodo)+06))))
			cInfRodo:=	AllTrim(SubStr(cInfRodo,AT('</CIOT>',cInfRodo)+07,Len(cInfRodo)))
			EndIf
			If !Empty(cInfOcc)
/*	ORDENS DE COLETA			*/
/*	Serie da Ordem de Coleta 	*/	ZI4->ZI4_MDR006	:=		Alltrim(SubStr(cInfOcc,AT('<SERIE>'			,cInfOcc)+07,(AT('</SERIE>'			,cInfOcc)-(AT('<SERIE>'			,cInfOcc)+07))))
/*	Numero da Ordem de Coleta	*/	ZI4->ZI4_MDR007	:=		Alltrim(SubStr(cInfOcc,AT('<NOCC>'			,cInfOcc)+06,(AT('</NOCC>'			,cInfOcc)-(AT('<NOCC>'			,cInfOcc)+06))))
										cDt_Hr	:=	Space(10)
										cDt_Hr	:=	Alltrim(SubStr(cInfOcc,AT('<DEMI>'			,cInfOcc)+06,(AT('</DEMI>'			,cInfOcc)-(AT('<DEMI>'			,cInfOcc)+06))))
/*	Data de Emissao da O.C.  	*/	ZI4->ZI4_MDR008	:=		StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
			cInfOcc	:=	AllTrim(SubStr(cInfOcc,AT('</DEMI>',cInfOcc)+07,Len(cInfOcc)))
			EndIf
			If !Empty(cInfDocE)
/*	CNPJ do Emissor da O.C.  	*/	ZI4->ZI4_MDR009	:=		Alltrim(SubStr(cInfDocE,AT('<CNPJ>'			,cInfDocE)+06,(AT('</CNPJ>'			,cInfDocE)-(AT('<CNPJ>'			,cInfDocE)+06))))
/*	Codigo Interno           	*/	ZI4->ZI4_MDR010	:=		Alltrim(SubStr(cInfDocE,AT('<CINT>'			,cInfDocE)+06,(AT('</CINT>'			,cInfDocE)-(AT('<CINT>'			,cInfDocE)+06))))
/*	I.E. do Emissor da O.C.  	*/	ZI4->ZI4_MDR011	:=		Alltrim(SubStr(cInfDocE,AT('<IE>'			,cInfDocE)+04,(AT('</IE>'			,cInfDocE)-(AT('<IE>'			,cInfDocE)+04))))
/*	UF do Emissor da O.C.    	*/	ZI4->ZI4_MDR012	:=		Alltrim(SubStr(cInfDocE,AT('<UF>'			,cInfDocE)+04,(AT('</UF>'			,cInfDocE)-(AT('<UF>'			,cInfDocE)+04))))
/*	Fone do Emissor da O.C.  	*/	ZI4->ZI4_MDR013	:=		Alltrim(SubStr(cInfDocE,AT('<FONE>'			,cInfDocE)+06,(AT('</FONE>'			,cInfDocE)-(AT('<FONE>'			,cInfDocE)+06))))
			cInfDocE:=	AllTrim(SubStr(cInfDocE,AT('</FONE>',cInfDocE)+07,Len(cInfDocE)))
			EndIf
			If !Empty(cInfVPed)
/*	VALE PEDAGIO				*/
/*	CNPJ do Fornec Vale Ped  	*/	ZI4->ZI4_MDR014	:=		Alltrim(SubStr(cInfVPed,AT('<CNPJFORN>'		,cInfVPed)+10,(AT('</CNPJFORN>'		,cInfVPed)-(AT('<CNPJFORN>'		,cInfVPed)+10))))
/*	Num Comprov Compra V Ped 	*/	ZI4->ZI4_MDR015	:=		Alltrim(SubStr(cInfVPed,AT('<NCOMPRA>'		,cInfVPed)+09,(AT('</NCOMPRA>'		,cInfVPed)-(AT('<NCOMPRA>'		,cInfVPed)+09))))
/*	CNPJ do Pagador do Vale P	*/	ZI4->ZI4_MDR016	:=		Alltrim(SubStr(cInfVPed,AT('<CNPJPG>'		,cInfVPed)+08,(AT('</CNPJPG>'		,cInfVPed)-(AT('<CNPJPG>'		,cInfVPed)+08))))
/*	Valor do Vale Pedagio    	*/	ZI4->ZI4_MDR017	:=	Val(Alltrim(SubStr(cInfVPed,AT('<VVALEPED>'		,cInfVPed)+10,(AT('</VVALEPED>'		,cInfVPed)-(AT('<VVALEPED>'		,cInfVPed)+10)))))
			cInfVPed:=	AllTrim(SubStr(cInfVPed,AT('</VVALEPED>',cInfVPed)+11,Len(cInfVPed)))
			EndIf
			If !Empty(cInfVei)
/*	VEÍCULOS					*/
/*	Codigo Interno do Veiculo	*/	ZI4->ZI4_MDR018	:=		Alltrim(SubStr(cInfVei,AT('<CINT>'			,cInfVei)+06,(AT('</CINT>'			,cInfVei)-(AT('<CINT>'			,cInfVei)+06))))
/*	Renavam do veiculo       	*/	ZI4->ZI4_MDR019	:=		Alltrim(SubStr(cInfVei,AT('<RENAVAM>'		,cInfVei)+09,(AT('</RENAVAM>'		,cInfVei)-(AT('<RENAVAM>'		,cInfVei)+09))))
/*	Placa do Veiculo         	*/	ZI4->ZI4_MDR020	:=		Alltrim(SubStr(cInfVei,AT('<PLACA>'		,cInfVei)+07,(AT('</PLACA>'		,cInfVei)-(AT('<PLACA>'		,cInfVei)+07))))
/*	Tara do Veiculo (KG)     	*/	ZI4->ZI4_MDR021	:=	Val(Alltrim(SubStr(cInfVei,AT('<TARA>'			,cInfVei)+06,(AT('</TARA>'			,cInfVei)-(AT('<TARA>'			,cInfVei)+06)))))
/*	Capacidade Veiculo (Kg)  	*/	ZI4->ZI4_MDR022	:=	Val(Alltrim(SubStr(cInfVei,AT('<CAPKG>'		,cInfVei)+07,(AT('</CAPKG>'		,cInfVei)-(AT('<CAPKG>'		,cInfVei)+07)))))
/*	Capacidade Veiculo (M3)  	*/	ZI4->ZI4_MDR023	:=	Val(Alltrim(SubStr(cInfVei,AT('<CAPM3>'		,cInfVei)+07,(AT('</CAPM3>'		,cInfVei)-(AT('<CAPM3>'		,cInfVei)+07)))))
/*	Tp Propriedade do Veiculo	*/	ZI4->ZI4_MDR024	:=		Alltrim(SubStr(cInfVei,AT('<TPPROP>'		,cInfVei)+08,(AT('</TPPROP>'		,cInfVei)-(AT('<TPPROP>'		,cInfVei)+08))))
/*	Tipo de Veiculo          	*/	ZI4->ZI4_MDR025	:=		Alltrim(SubStr(cInfVei,AT('<TPVEIC>'		,cInfVei)+08,(AT('</TPVEIC>'		,cInfVei)-(AT('<TPVEIC>'		,cInfVei)+08))))
/*	Tipo de Rodado           	*/	ZI4->ZI4_MDR026	:=		Alltrim(SubStr(cInfVei,AT('<TPROD>'		,cInfVei)+07,(AT('</TPROD>'		,cInfVei)-(AT('<TPROD>'		,cInfVei)+07))))
/*	Tipo de Carroceria       	*/	ZI4->ZI4_MDR027	:=		Alltrim(SubStr(cInfVei,AT('<TPCAR>'		,cInfVei)+07,(AT('</TPCAR>'		,cInfVei)-(AT('<TPCAR>'		,cInfVei)+07))))
/*	UF Licenc. Veiculo       	*/	ZI4->ZI4_MDR028	:=		Alltrim(SubStr(cInfVei,AT('<UF>'			,cInfVei)+04,(AT('</UF>'			,cInfVei)-(AT('<UF>'			,cInfVei)+04))))
			cInfVei:=	AllTrim(SubStr(cInfVei,AT('</UF>',cInfVei)+05,Len(cInfVei)))
			EndIf
			If !Empty(cInfPVei)
/*	PROPRIETARIO DO VEÍCULO		*/
/*	CPF do Propriet Veiculo  	*/	ZI4->ZI4_MDR029	:=		Alltrim(SubStr(cInfPVei,AT('<CPF>'			,cInfPVei)+06,(AT('</CPF>'			,cInfPVei)-(AT('<CPF>'			,cInfPVei)+06))))
/*	CNPJ do Propriet Veiculo 	*/	ZI4->ZI4_MDR030	:=		Alltrim(SubStr(cInfPVei,AT('<CNPJ>'			,cInfPVei)+07,(AT('</CNPJ>'			,cInfPVei)-(AT('<CNPJ>'			,cInfPVei)+07))))
/*	RNTRC Propriet Veiculo   	*/	ZI4->ZI4_MDR031	:=		Alltrim(SubStr(cInfPVei,AT('<RNTRC>'		,cInfPVei)+07,(AT('</RNTRC>'		,cInfPVei)-(AT('<RNTRC>'		,cInfPVei)+07))))
/*	Nome Proprietario Veiculo	*/	ZI4->ZI4_MDR032	:=		Alltrim(SubStr(cInfPVei,AT('<XNOME>'		,cInfPVei)+07,(AT('</XNOME>'		,cInfPVei)-(AT('<XNOME>'		,cInfPVei)+07))))
/*	IE Proprietario Veiculo  	*/	ZI4->ZI4_MDR033	:=		Alltrim(SubStr(cInfPVei,AT('<IE>'			,cInfPVei)+04,(AT('</IE>'			,cInfPVei)-(AT('<IE>'			,cInfPVei)+04))))
/*	UF Proprietario Veiculo  	*/	ZI4->ZI4_MDR034	:=		Alltrim(SubStr(cInfPVei,AT('<UF>'			,cInfPVei)+04,(AT('</UF>'			,cInfPVei)-(AT('<UF>'			,cInfPVei)+04))))
/*	Tipo Proprietario Veiculo	*/	ZI4->ZI4_MDR035	:=		Alltrim(SubStr(cInfPVei,AT('<TPPROP>'		,cInfPVei)+08,(AT('</TPPROP>'		,cInfPVei)-(AT('<TPPROP>'		,cInfPVei)+08))))
/*	LACRES DO VEÍCULO			*/
/*	Numero do Lacre          	*/	ZI4->ZI4_MDR036	:=		Alltrim(SubStr(cInfLacr,AT('<NLACRE>'		,cInfLacr)+08,(AT('</NLACRE>'		,cInfLacr)-(AT('<NLACRE>'		,cInfLacr)+08))))
			cInfPVei:=	AllTrim(SubStr(cInfPVei,AT('</NLACRE>',cInfPVei)+09,Len(cInfPVei)))
			EndIf
			If !Empty(cInfMoto)
/*	MOTORISTAS DO VEÍCULO		*/
/*	Nome do Motorista        	*/	ZI4->ZI4_MDR037	:=		Alltrim(SubStr(cInfMoto,AT('<XNOME>'		,cInfMoto)+07,(AT('</XNOME>'		,cInfMoto)-(AT('<XNOME>'		,cInfMoto)+07))))
/*	CPF do Motorista         	*/	ZI4->ZI4_MDR038	:=		Alltrim(SubStr(cInfMoto,AT('<CPF>'			,cInfMoto)+05,(AT('</CPF>'			,cInfMoto)-(AT('<CPF>'			,cInfMoto)+05))))
			cInfMoto:=	AllTrim(SubStr(cInfMoto,AT('</CPF>',cInfMoto)+06,Len(cInfMoto)))
			EndIf
		EndIf
		If !Empty(cInfDup)
/*	DUPLICATAS					*/
/*	Numero da Duplicata      	*/	ZI4->ZI4_COB001	:=		Alltrim(SubStr(cInfDup,AT('<NDUP>'			,cInfDup)+06,(AT('</NDUP>'			,cInfDup)-(AT('<NDUP>'			,cInfDup)+06))))
										cDt_Hr	:=	Space(10)
										cDt_Hr	:=	Alltrim(SubStr(cInfDup,AT('<DVENC>'			,cInfDup)+07,(AT('</DVENC>'			,cInfDup)-(AT('<DVENC>'			,cInfDup)+07))))
/*	Data Vencimento Duplicata	*/	ZI4->ZI4_COB002	:=		StoD(SubStr(cDt_Hr,1,4)+SubStr(cDt_Hr,6,2)+SubStr(cDt_Hr,9,2))
/*	Valor da Duplicata       	*/	ZI4->ZI4_COB003	:=	Val(Alltrim(SubStr(cInfDup,AT('<VDUP>'			,cInfDup)+06,(AT('</VDUP>'			,cInfDup)-(AT('<VDUP>'			,cInfDup)+06)))))
			cInfDup	:=	AllTrim(SubStr(cInfDup,AT('</VDUP>',cInfDup)+07,Len(cInfDup)))
		EndIf
		If !Empty(cInfIcm)
/*	IMPOSTOS					*/
/*	Valor Total dos Tributos	*/	ZI4->ZI4_ICM000	:=	Val(Alltrim(SubStr(cInfIcm,AT('<VTOTTRIB>'		,cInfIcm )+10,(AT('</VTOTTRIB>'		,cInfIcm )-(AT('<VTOTTRIB>'		,cInfIcm )+10)))))
/*	Inf. Adcion. para o Fisco	*/	ZI4->ZI4_ICM001	:=		Alltrim(SubStr(cInfIcm,AT('<INFADFISCO>'	,cInfIcm )+12,(AT('</INFADFISCO>'	,cInfIcm )-(AT('<INFADFISCO>'	,cInfIcm )+12))))
/*	Simples nacional? (1,2 S/N)	*/	ZI4->ZI4_ICM002	:=		Alltrim(SubStr(cInfIcm,AT('<INDSN>'			,cInfIcm)+07,(AT('</INDSN>'			,cInfIcm)-(AT('<INDSN>'			,cInfIcm)+07))))
			If !Empty(cInfIc00)
/*	ICMS 00						*/
/*	Cod. Sit. Trib. ICMS		*/	ZI4->ZI4_ICM003	:=		Alltrim(SubStr(cInfIc00,AT('<CST>'			,cInfIc00)+05,(AT('</CST>'			,cInfIc00)-(AT('<CST>'			,cInfIc00)+05))))
/*	Valor da Base de Calculo	*/	ZI4->ZI4_ICM004	:=	Val(Alltrim(SubStr(cInfIc00,AT('<VBC>'			,cInfIc00)+05,(AT('</VBC>'			,cInfIc00)-(AT('<VBC>'			,cInfIc00)+05)))))
/*	Aliquota do ICMS			*/	ZI4->ZI4_ICM005	:=	Val(Alltrim(SubStr(cInfIc00,AT('<PICMS>'		,cInfIc00)+07,(AT('</PICMS>'		,cInfIc00)-(AT('<PICMS>'		,cInfIc00)+07)))))
/*	Valor do ICMS				*/	ZI4->ZI4_ICM006	:=	Val(Alltrim(SubStr(cInfIc00,AT('<VICMS>'		,cInfIc00)+07,(AT('</VICMS>'		,cInfIc00)-(AT('<VICMS>'		,cInfIc00)+07)))))
			cInfIc00:=	AllTrim(SubStr(cInfIc00,AT('</VICMS>',cInfIc00)+08,Len(cInfIc00)))
			ElseIf !Empty(cInfIc20)
/*	ICMS 20						*/
/*	Cod. Sit. Trib. ICMS		*/	ZI4->ZI4_ICM003	:=		Alltrim(SubStr(cInfIc20,AT('<CST>'			,cInfIc20)+05,(AT('</CST>'			,cInfIc20)-(AT('<CST>'			,cInfIc20)+05))))
/*	Valor da Base de Calculo	*/	ZI4->ZI4_ICM004	:=	Val(Alltrim(SubStr(cInfIc20,AT('<VBC>'			,cInfIc20)+05,(AT('</VBC>'			,cInfIc20)-(AT('<VBC>'			,cInfIc20)+05)))))
/*	Aliquota do ICMS			*/	ZI4->ZI4_ICM005	:=	Val(Alltrim(SubStr(cInfIc20,AT('<PICMS>'		,cInfIc20)+07,(AT('</PICMS>'		,cInfIc20)-(AT('<PICMS>'		,cInfIc20)+07)))))
/*	Valor do ICMS				*/	ZI4->ZI4_ICM006	:=	Val(Alltrim(SubStr(cInfIc20,AT('<VICMS>'		,cInfIc20)+07,(AT('</VICMS>'		,cInfIc20)-(AT('<VICMS>'		,cInfIc20)+07)))))
/*	Percent. Red. da Base		*/	ZI4->ZI4_ICM007	:=	Val(Alltrim(SubStr(cInfIc20,AT('<PREDBC>'		,cInfIc20)+08,(AT('</PREDBC>'		,cInfIc20)-(AT('<PREDBC>'		,cInfIc20)+08)))))
			cInfIc20:=	AllTrim(SubStr(cInfIc20,AT('</PREDBC>',cInfIc20)+09,Len(cInfIc20)))
			ElseIf !Empty(cInfIc45)
/*	ICMS 40,41,51				*/
/*	Cod. Sit. Trib. ICMS		*/	ZI4->ZI4_ICM003	:=		Alltrim(SubStr(cInfIc45,AT('<CST>'			,cInfIc45)+05,(AT('</CST>'			,cInfIc45)-(AT('<CST>'			,cInfIc45)+05))))
			cInfIc45:=	AllTrim(SubStr(cInfIc45,AT('</CST>',cInfIc45)+06,Len(cInfIc45)))
			ElseIf !Empty(cInfIc60)
/*	ICMS 60						*/
/*	Cod. Sit. Trib. ICMS		*/	ZI4->ZI4_ICM003	:=		Alltrim(SubStr(cInfIc60,AT('<CST>'			,cInfIc60)+05,(AT('</CST>' 			,cInfIc60)-(AT('<CST>' 			,cInfIc60)+05))))
/*	Valor da Base de Calculo	*/	ZI4->ZI4_ICM004	:=	Val(Alltrim(SubStr(cInfIc60,AT('<VBCSTRET>'		,cInfIc60)+10,(AT('</VBCSTRET>'		,cInfIc60)-(AT('<VBCSTRET>'		,cInfIc60)+10)))))
/*	Aliquota do ICMS			*/	ZI4->ZI4_ICM005	:=	Val(Alltrim(SubStr(cInfIc60,AT('<PICMSSTRET>'	,cInfIc60)+12,(AT('</PICMSSTRET>'	,cInfIc60)-(AT('<PICMSSTRET>'	,cInfIc60)+12)))))
/*	Valor do ICMS				*/	ZI4->ZI4_ICM006	:=	Val(Alltrim(SubStr(cInfIc60,AT('<VICMSSTRET>'	,cInfIc60)+12,(AT('</VICMSSTRET>'	,cInfIc60)-(AT('<VICMSSTRET>'	,cInfIc60)+12)))))
/*	Valor Credito Presumido		*/	ZI4->ZI4_ICM008	:=	Val(Alltrim(SubStr(cInfIc60,AT('<VCRED>'		,cInfIc60)+07,(AT('</VCRED>'		,cInfIc60)-(AT('<VCRED>'		,cInfIc60)+07)))))
			cInfIc60:=	AllTrim(SubStr(cInfIc60,AT('</VCRED>',cInfIc60)+08,Len(cInfIc60)))
			ElseIf !Empty(cInfIc90)
/*	ICMS 90						*/
/*	Cod. Sit. Trib. ICMS		*/	ZI4->ZI4_ICM003	:=		Alltrim(SubStr(cInfIc90,AT('<CST>' 			,cInfIc90)+05,(AT('</CST>' 			,cInfIc90)-(AT('<CST>' 			,cInfIc90)+05))))
/*	Valor da Base de Calculo	*/	ZI4->ZI4_ICM004	:=	Val(Alltrim(SubStr(cInfIc90,AT('<VBC>' 			,cInfIc90)+05,(AT('</VBC>' 			,cInfIc90)-(AT('<VBC>' 			,cInfIc90)+05)))))
/*	Aliquota do ICMS			*/	ZI4->ZI4_ICM005	:=	Val(Alltrim(SubStr(cInfIc90,AT('<PICMS>' 		,cInfIc90)+07,(AT('</PICMS>'		,cInfIc90)-(AT('<PICMS>'		,cInfIc90)+07)))))
/*	Valor do ICMS				*/	ZI4->ZI4_ICM006	:=	Val(Alltrim(SubStr(cInfIc90,AT('<VICMS>' 		,cInfIc90)+07,(AT('</VICMS>'		,cInfIc90)-(AT('<VICMS>'		,cInfIc90)+07)))))
/*	Percent. Red. da Base		*/	ZI4->ZI4_ICM007	:=	Val(Alltrim(SubStr(cInfIc90,AT('<PREDBC>' 		,cInfIc90)+08,(AT('</PREDBC>'		,cInfIc90)-(AT('<PREDBC>'		,cInfIc90)+08)))))
/*	Valor Credito Presumido		*/	ZI4->ZI4_ICM008	:=	Val(Alltrim(SubStr(cInfIc90,AT('<VCRED>' 		,cInfIc90)+07,(AT('</VCRED>'		,cInfIc90)-(AT('<VCRED>'		,cInfIc90)+07)))))
			cInfIc90:=	AllTrim(SubStr(cInfIc90,AT('</VCRED>',cInfIc90)+08,Len(cInfIc90)))
			ElseIf !Empty(cInfIcOU)
/*	ICMS 90 Outra UF			*/
/*	Cod. Sit. Trib. ICMS		*/	ZI4->ZI4_ICM003	:=		Alltrim(SubStr(cInfIcOU,AT('<CST>'			,cInfIcOU)+05,(AT('</CST>'			,cInfIcOU)-(AT('<CST>'			,cInfIcOU)+05))))
/*	Valor da Base de Calculo	*/	ZI4->ZI4_ICM004	:=	Val(Alltrim(SubStr(cInfIcOU,AT('<VBCOUTRAUF>'	,cInfIcOU)+12,(AT('</VBCOUTRAUF>'	,cInfIcOU)-(AT('<VBCOUTRAUF>'	,cInfIcOU)+12)))))
/*	Aliquota do ICMS			*/	ZI4->ZI4_ICM005	:=	Val(Alltrim(SubStr(cInfIcOU,AT('<PICMSOUTRAUF>'	,cInfIcOU)+14,(AT('</PICMSOUTRAUF>'	,cInfIcOU)-(AT('<PICMSOUTRAUF>'	,cInfIcOU)+14)))))
/*	Valor do ICMS				*/	ZI4->ZI4_ICM006	:=	Val(Alltrim(SubStr(cInfIcOU,AT('<VICMSOUTRAUF>'	,cInfIcOU)+14,(AT('</VICMSOUTRAUF>'	,cInfIcOU)-(AT('<VICMSOUTRAUF>'	,cInfIcOU)+14)))))
/*	Percent. Red. da Base		*/	ZI4->ZI4_ICM007	:=	Val(Alltrim(SubStr(cInfIcOU,AT('<PREDBCOUTRAUF>',cInfIcOU)+15,(AT('</PREDBCOUTRAUF>',cInfIcOU)-(AT('<PREDBCOUTRAUF>',cInfIcOU)+15)))))
			cInfIcOU:=	AllTrim(SubStr(cInfIcOU,AT('</PREDBCOUTRAUF>',cInfIcOU)+16,Len(cInfIcOU)))
			EndIf
			cInfIcm	:=	AllTrim(SubStr(cInfIcm,AT('</ICMSCOMP>',cInfIcm)+11,Len(cInfIcm)))
		EndIF
		MSUNLOCK()
	Next nQtd
	EndIf
EndIF

RETURN

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////// FUNÇÃO DE TRATAMENTO DE CADASTROS (INTERNALIZAÇÃO)	//////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION CRIACAD()

Private cCNPJCPF :=	""
Private cCodCli  :=	""
Private cLojaCli :=	""
Private cNomeCli :=	""
Private cInscCli := ""
Private	cGrptrib :=	""


//	Cadastros referentes ao arquivo ZI3 (Cabeçalho dos CTe's)
DbSelectArea("ZI3")
//SET FILTER TO ZI3->ZI3_FILIAL	=	cFilAnt	.AND.	ZI3->ZI3_IMP006 = '1'
dbSetOrder(3)
dbGoTop()
ProcRegua(RecCount())
While !EOF("ZI3")
	cCNPJCPF	:=	''	//	Identificação CNPJ ou CPF do Cliente
	cCodCli		:=	''	//	Codigo do Cliente
	cLojaCli	:=	''	//	Loja do Cliente
	cNomeCli	:=	''	//	Nome do Cliente
	cInscCli	:=	''	//	Inscrição Estadual do Cliente
	cEndCli		:=	''	//	Endereço do Cliente
	cNEndCli	:=	''	//	Numero do Endereço do Cliente
	cCEndCli	:=	''	//	Complemento do Endereço do Cliente
	cMunCli		:=	''	//	Município do Cliente
	cCMunCli	:=	''	//	Codigo do Município (IBGE) do Cliente
	cUFCli		:=	''	//	Unidade Federativa do Cliente
	cBairCli	:=	''	//	Bairro do Cliente
	cCepCLi		:=	''	//	Cep do Cliente
	cPaisCli	:=	''	//	País do Cliente
	cFoneCli	:=	''	//	Telefone do Cliente
	cMailCli	:=	''	//	e-Mail do Cliente	
	cGrptrib	:=	''	//	Grupo de Tributação do Cliente
	If ZI3->ZI3_IMP006 = '' .Or.	/*ZI3->ZI3_IMP006 = '2' .Or.*/ ZI3->ZI3_IMP006 = '3'
		IncProc("------")
		dbSkip()
		Loop
	EndIf
	//	Cadastro de Clientes - Muda conforme o Tipod e Serviço (ZI3->IDE023)
	Do Case
	Case	ZI3->ZI3_IDE023	=	'0'	//	Tipo de Serviço '0 - Normal'
		//	Cadastro de Clientes (Remetente do CTe de Saída)
		If !Empty(ZI3->ZI3_REM001)
			cCNPJCPF	:=	ZI3->ZI3_REM001
			cInscCli	:=	ZI3->ZI3_REM003
		Else
			cCNPJCPF	:=	ZI3->ZI3_REM002
			cInscCli	:=	''
		EndIf
		cNomeCli	:=	AllTrim(ZI3->ZI3_REM004)	//	Nome do Cliente
		cEndCli		:=	AllTrim(ZI3->ZI3_REM007)	//	Endereço do Cliente
		cNEndCli	:=	AllTrim(ZI3->ZI3_REM008)	//	Numero do Endereço do Cliente
		cCEndCli	:=	AllTrim(ZI3->ZI3_REM009)	//	Complemento do Endereço do Cliente
		cMunCli		:=	AllTrim(ZI3->ZI3_REM012)	//	Município do Cliente
		cCMunCli	:=	AllTrim(ZI3->ZI3_REM011)	//	Codigo do Município (IBGE) do Cliente
		cUFCli		:=	AllTrim(ZI3->ZI3_REM014)	//	Unidade Federativa do Cliente
		cBairCli	:=	AllTrim(ZI3->ZI3_REM010)	//	Bairro do Cliente
		cCepCLi		:=	AllTrim(ZI3->ZI3_REM013)	//	Cep do Cliente
		cPaisCli	:=	AllTrim(ZI3->ZI3_REM015)	//	País do Cliente
		cFoneCli	:=	AllTrim(ZI3->ZI3_REM006)	//	Telefone do Cliente
		cMailCli	:=	AllTrim(ZI3->ZI3_REM017)	//	e-Mail do Cliente
	Case	ZI3->ZI3_IDE023	<>	'0'	//	Tipo de Serviço '1 - SubContratação' ou '2 - Redespacho' ou '3 - Redespacho rodoviário' ou '4 - Vinculado a multimodal'
		Do Case
		Case	ZI3->ZI3_TOM001	=	'0'	//	Tomador do serviço '0 - Remetente'
			//	Cadastro de Clientes (Remetente do CTe de Saída)
			If !Empty(ZI3->ZI3_REM001)
				cCNPJCPF	:=	ZI3->ZI3_REM001	//CNPJ
				cInscCli	:=	ZI3->ZI3_REM003
			Else
				cCNPJCPF	:=	ZI3->ZI3_REM002	//CPF
				cInscCli	:=	''
			EndIf
			cNomeCli	:=	AllTrim(ZI3->ZI3_REM004)	//	Nome do Cliente
			cEndCli		:=	AllTrim(ZI3->ZI3_REM007)	//	Endereço do Cliente
			cNEndCli	:=	AllTrim(ZI3->ZI3_REM008)	//	Numero do Endereço do Cliente
			cCEndCli	:=	AllTrim(ZI3->ZI3_REM009)	//	Complemento do Endereço do Cliente
			cMunCli		:=	AllTrim(ZI3->ZI3_REM012)	//	Município do Cliente
			cCMunCli	:=	AllTrim(ZI3->ZI3_REM011)	//	Codigo do Município (IBGE) do Cliente
			cUFCli		:=	AllTrim(ZI3->ZI3_REM014)	//	Unidade Federativa do Cliente
			cBairCli	:=	AllTrim(ZI3->ZI3_REM010)	//	Bairro do Cliente
			cCepCLi		:=	AllTrim(ZI3->ZI3_REM013)	//	Cep do Cliente
			cPaisCli	:=	AllTrim(ZI3->ZI3_REM015)	//	País do Cliente
			cFoneCli	:=	AllTrim(ZI3->ZI3_REM006)	//	Telefone do Cliente
			cMailCli	:=	AllTrim(ZI3->ZI3_REM017)	//	e-Mail do Cliente

		Case	ZI3->ZI3_TOM001	=	'1'	//	Tomador do serviço '1 - Expedidor'
			//	Cadastro de Clientes (Expedidor do CTe de Saída)
			If !Empty(ZI3->ZI3_EXP001)
				cCNPJCPF	:=	ZI3->ZI3_EXP001	//CNPJ
				cInscCli	:=	ZI3->ZI3_EXP003
			Else
				cCNPJCPF	:=	ZI3->ZI3_EXP002	//CPF
				cInscCli	:=	''
			EndIf
			cNomeCli	:=	AllTrim(ZI3->ZI3_EXP004)	//	Nome do Cliente
			cEndCli		:=	AllTrim(ZI3->ZI3_EXP006)	//	Endereço do Cliente
			cNEndCli	:=	AllTrim(ZI3->ZI3_EXP007)	//	Numero do Endereço do Cliente
			cCEndCli	:=	AllTrim(ZI3->ZI3_EXP008)	//	Complemento do Endereço do Cliente
			cMunCli		:=	AllTrim(ZI3->ZI3_EXP011)	//	Município do Cliente
			cCMunCli	:=	AllTrim(ZI3->ZI3_EXP010)	//	Codigo do Município (IBGE) do Cliente
			cUFCli		:=	AllTrim(ZI3->ZI3_EXP013)	//	Unidade Federativa do Cliente
			cBairCli	:=	AllTrim(ZI3->ZI3_EXP009)	//	Bairro do Cliente
			cCepCLi		:=	AllTrim(ZI3->ZI3_EXP012)	//	Cep do Cliente
			cPaisCli	:=	AllTrim(ZI3->ZI3_EXP014)	//	País do Cliente
			cFoneCli	:=	AllTrim(ZI3->ZI3_EXP005)	//	Telefone do Cliente
			cMailCli	:=	AllTrim(ZI3->ZI3_EXP016)	//	e-Mail do Cliente

		Case	ZI3->ZI3_TOM001	=	'2'	//	Tomador do serviço '2 - Recebedor'
			//	Cadastro de Clientes (Recebedor do CTe de Saída)
			If !Empty(ZI3->ZI3_REC001)
				cCNPJCPF	:=	ZI3->ZI3_REC001	//CNPJ
				cInscCli	:=	ZI3->ZI3_REC003
			Else
				cCNPJCPF	:=	ZI3->ZI3_REC002	//CPF
				cInscCli	:=	''
			EndIf
			cNomeCli	:=	AllTrim(ZI3->ZI3_REC004)	//	Nome do Cliente
			cEndCli		:=	AllTrim(ZI3->ZI3_REC006)	//	Endereço do Cliente
			cNEndCli	:=	AllTrim(ZI3->ZI3_REC007)	//	Numero do Endereço do Cliente
			cCEndCli	:=	AllTrim(ZI3->ZI3_REC008)	//	Complemento do Endereço do Cliente
			cMunCli		:=	AllTrim(ZI3->ZI3_REC011)	//	Município do Cliente
			cCMunCli	:=	AllTrim(ZI3->ZI3_REC010)	//	Codigo do Município (IBGE) do Cliente
			cUFCli		:=	AllTrim(ZI3->ZI3_REC013)	//	Unidade Federativa do Cliente
			cBairCli	:=	AllTrim(ZI3->ZI3_REC009)	//	Bairro do Cliente
			cCepCLi		:=	AllTrim(ZI3->ZI3_REC012)	//	Cep do Cliente
			cPaisCli	:=	AllTrim(ZI3->ZI3_REC014)	//	País do Cliente
			cFoneCli	:=	AllTrim(ZI3->ZI3_REC005)	//	Telefone do Cliente
			cMailCli	:=	AllTrim(ZI3->ZI3_REC016)	//	e-Mail do Cliente

		Case	ZI3->ZI3_TOM001	=	'3'	//	Tomador do serviço '3 - Destinatário'
			//	Cadastro de Clientes (Destinatário do CTe de Saída)
			If !Empty(ZI3->ZI3_DES001)
				cCNPJCPF	:=	ZI3->ZI3_DES001	//CNPJ
				cInscCli	:=	ZI3->ZI3_DES003
			Else
				cCNPJCPF	:=	ZI3->ZI3_DES002	//CPF
				cInscCli	:=	''
			EndIf
			cNomeCli	:=	AllTrim(ZI3->ZI3_DES004)	//	Nome do Cliente
			cEndCli		:=	AllTrim(ZI3->ZI3_DES007)	//	Endereço do Cliente
			cNEndCli	:=	AllTrim(ZI3->ZI3_DES008)	//	Numero do Endereço do Cliente
			cCEndCli	:=	AllTrim(ZI3->ZI3_DES009)	//	Complemento do Endereço do Cliente
			cMunCli		:=	AllTrim(ZI3->ZI3_DES012)	//	Município do Cliente
			cCMunCli	:=	AllTrim(ZI3->ZI3_DES011)	//	Codigo do Município (IBGE) do Cliente
			cUFCli		:=	AllTrim(ZI3->ZI3_DES014)	//	Unidade Federativa do Cliente
			cBairCli	:=	AllTrim(ZI3->ZI3_DES010)	//	Bairro do Cliente
			cCepCLi		:=	AllTrim(ZI3->ZI3_DES013)	//	Cep do Cliente
			cPaisCli	:=	AllTrim(ZI3->ZI3_DES015)	//	País do Cliente
			cFoneCli	:=	AllTrim(ZI3->ZI3_DES005)	//	Telefone do Cliente
			cMailCli	:=	AllTrim(ZI3->ZI3_DES017)	//	e-Mail do Cliente

		Case	ZI3->ZI3_TOM001	=	'4'	//	Tomador do serviço '4 - Outros'
			//	Cadastro de Clientes (Remetente do CTe de Saída)
			If !Empty(ZI3->ZI3_TOM002)
				cCNPJCPF	:=	ZI3->ZI3_TOM002	//CNPJ
				cInscCli	:=	ZI3->ZI3_TOM004
			Else
				cCNPJCPF	:=	ZI3->ZI3_TOM003	//CPF
				cInscCli	:=	''
			EndIf
			cNomeCli	:=	AllTrim(ZI3->ZI3_TOM005)	//	Nome do Cliente
			cEndCli		:=	AllTrim(ZI3->ZI3_TOM008)	//	Endereço do Cliente
			cNEndCli	:=	AllTrim(ZI3->ZI3_TOM009)	//	Numero do Endereço do Cliente
			cCEndCli	:=	AllTrim(ZI3->ZI3_TOM010)	//	Complemento do Endereço do Cliente
			cMunCli		:=	AllTrim(ZI3->ZI3_TOM013)	//	Município do Cliente
			cCMunCli	:=	AllTrim(ZI3->ZI3_TOM012)	//	Codigo do Município (IBGE) do Cliente
			cUFCli		:=	AllTrim(ZI3->ZI3_TOM015)	//	Unidade Federativa do Cliente
			cBairCli	:=	AllTrim(ZI3->ZI3_TOM011)	//	Bairro do Cliente
			cCepCLi		:=	AllTrim(ZI3->ZI3_TOM014)	//	Cep do Cliente
			cPaisCli	:=	AllTrim(ZI3->ZI3_TOM016)	//	País do Cliente
			cFoneCli	:=	AllTrim(ZI3->ZI3_TOM007)	//	Telefone do Cliente
			cMailCli	:=	AllTrim(ZI3->ZI3_TOM018)	//	e-Mail do Cliente
		EndCase
	EndCase

	//Identifica o Grupo de Tributação do Cliente 
	cGrptrib	:=	""
	If	Len(cCNPJCPF)=	11	//EMPTY(ALLTRIM(ZI3->ZI3_REM001))			//	Pessoa Física
		cGrptrib	:=	"201"					//	Grupo de Tributação '201'
	ElseIf	EMPTY(ALLTRIM(cInscCli))	.Or.	'ISEN' $ UPPER(ALLTRIM(cInscCli))		//	Pessoa Jurídica sem IE
		cGrptrib	:=	"201"					//	Grupo de Tributação '201'
	ElseIf	!EMPTY(ALLTRIM(cInscCli))	.Or.	!'ISEN' $ UPPER(ALLTRIM(cInscCli))		//	Pessoa Jurídica com IE
		cGrptrib	:=	"200"					//	Grupo de Tributação '200'
	Else
		cGrptrib	:=	""
	EndIf

	//	Tratamento de exceção: Empresas de Comunicação
	//If	ZI3->ZI3_IDE003	=	'5354'	//	CFOP 5354 - PREST. SERVICO TRANSPORTE A ESTAB. PREST.SERV. COMUNIC.
	//	cGrptrib	:=	"202"
	//EndIf
	//
	
	IncProc("Verificando Cliente: " + cCNPJCPF)
	cCodCli	:=	SubStr(cCNPJCPF,1,8)	//GetSx8Num("SA1","A1_COD")
	cLojaCli:=	SubStr(cCNPJCPF,9,4)
	//	Se o cliente existe, confere as informações do cadastro, se estiverem divergentes, corrige o cadastro.
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbGoTop()
	If	dbSeek(xFilial("SA1") + cCodCli + cLojaCli)
		//	Verifica se cadastro do Cliente está OK
		While	!EOF("SA1")	.And.	SA1->A1_FILIAL	=	xFilial("SA1")	.And.	SA1->A1_COD	=	cCodCli	.And.	SA1->A1_LOJA	=	cLojaCli
			If	AllTrim(SA1->A1_NOME)		=	cNomeCli				.And.;	//	Confere o Nome do Cliente
				AllTrim(SA1->A1_INSCR)		=	cInscCli				.And.;	//	Confere a Inscrição Estadual do Cliente
				AllTrim(SA1->A1_GRPTRIB)	=	cGrptrib						//	Confere o Grupo de Tributação do Cliente
				dbSkip()
				Loop
			Else
			//	Edita o cadastro do Cliente
				RecLock("SA1",.F.)
					SA1->A1_NOME	:=	cNomeCli	//	Altera o Nome do Cliente
					SA1->A1_INSCR	:=	cInscCli	//	Altera a Inscrição Estadual do Cliente
					SA1->A1_GRPTRIB	:=	cGrptrib
				MsUnlock()
			EndIf
		dbSelectArea("SA1")
		dbSkip()
		EndDo
	Else
		//	Insere Cadastro de Cliente
		RecLock("SA1",.T.)
		SA1->A1_FILIAL	:=	xFilial("SA1")
		SA1->A1_COD		:=	cCodCli
		SA1->A1_LOJA	:=	cLojaCli
		SA1->A1_PESSOA	:=	IIF(Len(cCNPJCPF)=	11,'F','J')
		SA1->A1_NOME	:=	cNomeCli
		SA1->A1_TIPO	:=	"F"
		SA1->A1_END		:=	cEndCli + ',' + cNEndCli
		SA1->A1_COMPLEM	:=	cCEndCli
		SA1->A1_MUN		:=	cMunCli
		SA1->A1_COD_MUN	:=	cCMunCli
		SA1->A1_EST		:=	cUFCli
		SA1->A1_BAIRRO	:=	cBairCli
		SA1->A1_CEP		:=	cCepCLi
		SA1->A1_DDD		:=	SUBSTR(cFoneCli,1,2)
		SA1->A1_TEL		:=	SUBSTR(cFoneCli,3,10)
		SA1->A1_CGC		:=	cCNPJCPF
		SA1->A1_INSCR	:=	cInscCli
		SA1->A1_GRPTRIB	:=	cGrptrib
		SA1->A1_CODPAIS	:=	STRZERO(VAL(cPaisCli),5)
		SA1->A1_EMAIL	:=	cMailCli
		MsUnlock()
	EndIf
	dbSelectArea("ZI3")
	If ZI3->ZI3_IMP006 < '3'	.AND.	ZI3->ZI3_IMP006 <> ''
		Reclock("ZI3",.F.)
			ZI3->ZI3_IMP006 := '2'
			ZI3->ZI3_INF001	:=	cCodCli
		MsUnlock()
	EndIf
	dbSkip()
Enddo

//DbSelectArea("ZI3")
//SET FILTER TO

RETURN
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////// FUNÇÃO DE GRAVAÇÃO DOS DOCUMENTOS FISCAIS (INTERNALIZAÇÃO)	//////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION GRAVADOC()
Private nBaseIcm:= 0
Private nAliqIcm:= 0
Private nValIcms:= 0
Private nBaseIST:= 0
Private nValIcST:= 0
Private nPercBIc:= 0
Private cCliente:= ""
Private cLoja	:= ""
Private cTES	:= ""
Private cProduto:= "180000001020"

DbSelectArea("ZI3")
dbSetOrder(3)
dbGoTop()
ProcRegua(RecCount())
While !EOF("ZI3")
	IncProc("Gravando Doc: " + ZI3->ZI3_IDE000)
	If ZI3->ZI3_IMP006 = '3'	.OR.	ZI3->ZI3_IMP006 = ''
		dbSkip()
		Loop
	EndIf
	
	If ZI3->ZI3_IMP001 <> dDataBase
		dbSkip()
		Loop
	EndIf

	If ZI3->ZI3_FILIAL <> cFilAnt
		dbSkip()
		Loop
	EndIf
	
	//	DESCONSIDERA DOCUMENTOS QUE NÃO PERTENCEM À STADTBUS
	If	!ZI3->ZI3_IDE007 $ '020/021/028/029/032'
		dbSelectArea("ZI3")
		Reclock("ZI3",.F.)
		ZI3->ZI3_IMP006 := '3'
		MsUnlock()
			dbdelete()
		dbSkip()
		Loop
	EndIf
	
	dbSelectArea("ZI4")
	aAreaZI4	:=	GetArea("ZI4")
	/**************************	EFETUAR TRATAMENTO POR FILIAL	*********************************************/
	SET FILTER TO ZI4_IDE001 = ZI3->ZI3_IDE007 .AND. ZI4_IDE002 = ZI3->ZI3_IDE008
	dbSetOrder(3)
	dbgoTop()
	While !EOF("ZI4")
		cCSTIcms	:=	""
		nBaseIcm	:=	0
		nAliqIcm	:=	0
		nValIcms	:=	0
		nBaseIST	:=	0
		nValIcST	:=	0
		nPercBIc	:=	0
		//	Totaliza Impostos
		If ZI4->ZI4_ICM003 = '00'	//	ICMS NORMAL
			cCSTIcms	:=	ZI4->ZI4_ICM003
			nBaseIcm	:=	ZI4->ZI4_ICM004
			nAliqIcm	:=	ZI4->ZI4_ICM005
			nValIcms	:=	ZI4->ZI4_ICM006
		ElseIf	ZI4->ZI4_ICM003 = '60'	//	ICMS ST
			cCSTIcms	:=	ZI4->ZI4_ICM003
			nBaseIST	:=	ZI4->ZI4_ICM004
			nValIcST	:=	ZI4->ZI4_ICM006
		ElseIf	ZI4->ZI4_ICM003 = '90'	.Or. ZI4->ZI4_ICM003 = '20'	//	ICMS COM RED. NA BASE
			cCSTIcms	:=	ZI4->ZI4_ICM003
			nBaseIcm	:=	ZI4->ZI4_ICM004
			nAliqIcm	:=	ZI4->ZI4_ICM005
			nValIcms	:=	ZI4->ZI4_ICM006
			nPercBIc	:=	ZI4->ZI4_ICM007
			
		EndIf
		dbSkip()
	Enddo
	RestArea(aAreaZI4)
	
	// Define o Cliente e o TES para o registro da tabela SD2
	cCliente:= ""
	cLoja	:= ""
	cTES	:= ""

	Do Case
	Case	ZI3->ZI3_IDE023	=	'0'	//	Tipo de Serviço '0 - Normal'
		If !Empty(ZI3->ZI3_REM001)
			cCliente	:=	SubsTr(ZI3->ZI3_REM001,1,8)
			cLoja		:=	SubsTr(ZI3->ZI3_REM001,9,4)
		Else
			cCliente	:=	SubsTr(ZI3->ZI3_REM002,1,8)
			cLoja		:=	SubsTr(ZI3->ZI3_REM002,9,4)
		EndIf
	Case	ZI3->ZI3_IDE023	<>	'0'	//	Tipo de Serviço '1 - SubContratação' ou '2 - Redespacho' ou '3 - Redespacho rodoviário' ou '4 - Vinculado a multimodal'
		Do Case
		Case	ZI3->ZI3_TOM001	=	'0'	//	Tomador do serviço '0 - Remetente'
			If !Empty(ZI3->ZI3_REM001)
				cCliente	:=	SubsTr(ZI3->ZI3_REM001,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_REM001,9,4)
			Else
				cCliente	:=	SubsTr(ZI3->ZI3_REM002,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_REM002,9,4)
			EndIf
		Case	ZI3->ZI3_TOM001	=	'1'	//	Tomador do serviço '1 - Expedidor'
			If !Empty(ZI3->ZI3_EXP001)
				cCliente	:=	SubsTr(ZI3->ZI3_EXP001,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_EXP001,9,4)
			Else
				cCliente	:=	SubsTr(ZI3->ZI3_EXP002,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_EXP002,9,4)
			EndIf
		Case	ZI3->ZI3_TOM001	=	'2'	//	Tomador do serviço '2 - Recebedor'
			If !Empty(ZI3->ZI3_REC001)
				cCliente	:=	SubsTr(ZI3->ZI3_REC001,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_REC001,9,4)
			Else
				cCliente	:=	SubsTr(ZI3->ZI3_REC002,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_REC002,9,4)
			EndIf
		Case	ZI3->ZI3_TOM001	=	'3'	//	Tomador do serviço '3 - Destinatário'
			If !Empty(ZI3->ZI3_DES001)
				cCliente	:=	SubsTr(ZI3->ZI3_DES001,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_DES001,9,4)
			Else
				cCliente	:=	SubsTr(ZI3->ZI3_DES002,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_DES002,9,4)
			EndIf
		Case	ZI3->ZI3_TOM001	=	'4'	//	Tomador do serviço '4 - Outros'
			If !Empty(ZI3->ZI3_TOM002)
				cCliente	:=	SubsTr(ZI3->ZI3_TOM002,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_TOM002,9,4)
			Else
				cCliente	:=	SubsTr(ZI3->ZI3_TOM003,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_TOM003,9,4)
			EndIf
		OtherWise
			If !Empty(ZI3->ZI3_REM001)
				cCliente	:=	SubsTr(ZI3->ZI3_REM001,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_REM001,9,4)
			Else
				cCliente	:=	SubsTr(ZI3->ZI3_REM002,1,8)
				cLoja		:=	SubsTr(ZI3->ZI3_REM002,9,4)
			EndIf		
		
		EndCase
	EndCase

	dbSelectArea("SFM")
	dbSetOrder(1)
	dbGoTop()
	While !EOF("SFM") .And. Empty(cTES)
		If SFM->FM_TIPO == "64"
			If	nValIcms	<>	0	//	ICMS Tributado
				/*
				AJUSTAR ESSE TRECHO -- VALIDAR SE EXISTE VALOR DE ICMS, SE O CST É IGUAL DO TES, E SE O TES CREDITA E CALCULA ICMS, SE NÃO, VAI PARA O PRÓXIMO TES
				*/
				If	'5' + SubStr(Posicione("SF4",1,xFilial("SF4") + SFM->FM_TS,"F4_CF"),2,3)	=	ZI3->ZI3_IDE003	.OR.;
					'6' + SubStr(Posicione("SF4",1,xFilial("SF4") + SFM->FM_TS,"F4_CF"),2,3)	=	ZI3->ZI3_IDE003
					//Alert("Aqui!!!")
					
					If	SFM->FM_GRTRIB	=	Posicione("SA1",1,xFilial("SA1") + cCliente + cLoja,"A1_GRPTRIB")
						//Alert("Aqui!@!@")
						cTES	:=	SFM->FM_TS
					EndIf
				EndIf
			Else
				If	'5' + SubStr(Posicione("SF4",1,xFilial("SF4") + SFM->FM_TS,"F4_CF"),2,3)	=	ZI3->ZI3_IDE003	.OR.;
					'6' + SubStr(Posicione("SF4",1,xFilial("SF4") + SFM->FM_TS,"F4_CF"),2,3)	=	ZI3->ZI3_IDE003
					//Alert("Aqui!!!")
					If	SFM->FM_GRTRIB	=	Posicione("SA1",1,xFilial("SA1") + cCliente + cLoja,"A1_GRPTRIB")
						//Alert("Aqui!@!@")
						cTES	:=	SFM->FM_TS
					EndIf
				EndIf
			EndIf
		EndIf
		dbSelectArea("SFM")
		dbSkip()
	Enddo
	//Alert("cTES: " + cTES)
	If Empty(cTES) .Or. Empty(cCliente)
		//Alert("TES ou CLIENTE VAZIO, DOC: " + ZI3->ZI3_IDE008 + " | SERIE: " + ZI3->ZI3_IDE007)
		//aLERT('cTes: ' + cTes)
		//aLERT('cCliente: ' + cCliente)
		dbSelectArea("ZI3")
		dbSkip()
		Loop
	EndIf
	
	//	INSERE REGISTRO NA TABELA SF2 (DOCUMENTOS DE SAÍDA)
	dbSelectArea("SF2")
	SET FILTER TO F2_ESPECIE = 'CTE'
	dbSetOrder(2)
	dbGoTop()
	If !dbSeek(	SubStr(xFilial("SF2")	+	Space(06),1,6 )	+	;
				SubStr(cCLiente	 		+	Space(08),1,8 )	+	;
				SubStr(cLoja			+	Space(04),1,4 )	+	;
				SubsTr(ZI3->ZI3_IDE008	+	Space(09),1,9)	+	;
				SubStr(ZI3->ZI3_IDE007	+	Space(03),1,3))
		RECLOCK('SF2',.T.)
		SF2->F2_FILIAL	:=	xFilial("SF2")
		SF2->F2_DOC		:=	ZI3->ZI3_IDE008
		SF2->F2_SERIE	:=	ZI3->ZI3_IDE007
		SF2->F2_EMISSAO	:=	ZI3->ZI3_IDE009
		SF2->F2_CLIENTE	:=	cCliente
		SF2->F2_LOJA	:=	cLoja
		SF2->F2_EST		:=	IIF(ZI3->ZI3_IDE001 = '43','RS','')
		If	SubStr(ZI3->ZI3_IDE000,21,02)	=	"57"
			SF2->F2_ESPECIE	:=	'CTE'
			SF2->F2_TPFRETE	:=	'0'	//	Frete por Conta de Terceiros
		Else
			SF2->F2_ESPECIE	:=	'CTEOS'
			SF2->F2_TPFRETE	:=	'9'	//	Sem cobrança de Frete
		EndIf
		SF2->F2_COND	:=	'001'
		SF2->F2_VALBRUT	:=	ZI3->ZI3_VLS001
		SF2->F2_VALICM	:=	nValIcms
		SF2->F2_BASEICM	:=	nBaseIcm
		SF2->F2_VALMERC	:=	ZI3->ZI3_VLS001
		SF2->F2_TIPO	:=	'N'
		SF2->F2_MOEDA	:=	1
		SF2->F2_ICMSRET	:=	nValIcST
		SF2->F2_CHVNFE	:=	ZI3->ZI3_IDE000
		SF2->F2_HORNFE	:=	ZI3->ZI3_IDE010
		SF2->F2_DAUTNFE	:=	ZI3->ZI3_IDE036
		SF2->F2_HAUTNFE	:=	ZI3->ZI3_IDE037
		MSUNLOCK()
	EndIf
	//	INSERE REGISTRO NA TABELA SD2 (ITENS DO DOCUMENTO DE SAÍDA)
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbGoTop()
	If !dbSeek(	SubStr(xFilial("SD2")	+	Space(06),1,6)	+	;
				SubStr(ZI3->ZI3_IDE008	+	Space(09),1,9)	+	;
				SubStr(ZI3->ZI3_IDE007	+	Space(03),1,3)	+	;
				SubStr(cCLiente			+	Space(08),1,8)	+	;
				SubStr(cLoja			+	Space(04),1,4)	+	;
				SubStr(cProduto			+	Space(15),1,15)	+	;
				"01")
		RECLOCK('SD2',.T.)
		SD2->D2_FILIAL	:=	xFilial("SD2")
		SD2->D2_ITEM	:=	"01"
		SD2->D2_COD		:=	cProduto
		SD2->D2_QUANT	:=	1
		SD2->D2_UM		:=	"UN"
		SD2->D2_PRCVEN	:=	ZI3->ZI3_VLS001
		SD2->D2_TOTAL	:=	ZI3->ZI3_VLS001
		SD2->D2_VALICM	:=	nValIcms
		SD2->D2_TES		:=	cTES
		SD2->D2_CF		:=	Posicione("SF4",1,xFilial("SF4") + cTES,"F4_CF")	//ZI3->ZI3_IDE003
		SD2->D2_PICM	:=	nAliqIcm
		SD2->D2_CLIENTE	:=	cCliente
		SD2->D2_LOJA	:=	cLoja
		SD2->D2_DOC		:=	ZI3->ZI3_IDE008
		SD2->D2_LOCAL	:=	Posicione("SB1",1,xFilial("SB1") +	SubStr(cProduto + Space(09),1,9),"B1_LOCPAD") 
		SD2->D2_SERIE	:=	ZI3->ZI3_IDE007
		SD2->D2_TP		:=	Posicione("SB1",1,xFilial("SB1") +	cProduto,"B1_TIPO")
		SD2->D2_EMISSAO	:=	ZI3->ZI3_IDE009
		SD2->D2_GRUPO	:=	Posicione("SB1",1,xFilial("SB1") +	cProduto,"B1_GRUPO")
		SD2->D2_TIPO	:=	"N"
		SD2->D2_EST		:=	IIF(ZI3->ZI3_IDE001 = '43','RS','')
		SD2->D2_ORIGLAN	:=	"LF"
		SD2->D2_BASEICM	:=	nBaseIcm
		SD2->D2_VALBRUT	:=	ZI3->ZI3_VLS001
		SD2->D2_CLASFIS	:=	"0"	+	cCSTIcms
		MSUNLOCK()
	EndIf

	//	INSERE REGISTRO NA TABELA SE1 (CONTAS A RECEBER)
	If	Posicione("SF4",1,xFilial("SF4") + cTES,"F4_DUPLIC")	=	"S"
		dbSelectArea("SE1")
		dbSetOrder(1)
		dbGoTop()
		If !dbSeek(	SubStr(xFilial("SE1")	+	Space(06),1,6) +	;
					SubStr(ZI3->ZI3_IDE007	+	Space(03),1,3) +	;
					SubStr(ZI3->ZI3_IDE008	+	Space(09),1,9)	+	;
					Space(2) + "CTR")
			RECLOCK('SE1',.T.)
			SE1->E1_FILIAL	:=	xFilial("SE1")
			SE1->E1_PREFIXO	:=	ZI3->ZI3_IDE007
			SE1->E1_NUM		:=	ZI3->ZI3_IDE008
			SE1->E1_TIPO	:=	"CTR"
			SE1->E1_NATUREZ	:=	SuperGetMV("ST_NATCTEA",.F.,"E0110607",)
			SE1->E1_CLIENTE	:=	cCliente
			SE1->E1_LOJA	:=	cLoja
			SE1->E1_NOMCLI	:=	Posicione("SA1",1,xFilial("SA1") + cCliente + cLoja,"A1_NOME")
			SE1->E1_EMISSAO	:=	ZI3->ZI3_IDE009
			SE1->E1_VENCTO	:=	ZI3->ZI3_IDE009 + 10
			SE1->E1_VENCREA	:=	ZI3->ZI3_IDE009 + 10
			SE1->E1_VALOR	:=	ZI3->ZI3_VLS001
			SE1->E1_EMIS1	:=	ZI3->ZI3_IDE009
			SE1->E1_SALDO	:=	ZI3->ZI3_VLS001
			SE1->E1_VENCORI	:=	ZI3->ZI3_IDE009 + 10
			SE1->E1_MOEDA	:=	1
			SE1->E1_VLCRUZ	:=	ZI3->ZI3_VLS001
			SE1->E1_STATUS	:=	"A"
			SE1->E1_ORIGEM	:=	"FINA040"
			SE1->E1_FLUXO	:=	"S"
			MSUNLOCK()
		EndIf
	EndIf
	// EDITA REGISTRO DA TABELA ZI3, IDENTIFICANDO PROCEDIMENTO DE GRAVAÇÃO REALIZADO
	dbSelectArea("ZI3")
		Reclock("ZI3",.F.)
			ZI3->ZI3_IMP006 := '3'
			MsUnlock()
	dbSelectArea("ZI3")
	dbSkip()
EndDo

Return()
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////// FUNÇÃO QUE CRIA PASTAS DE ARQUIVOS NO WINDOWS	//////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

STATIC FUNCTION CRIAPASTA(cPasta)
// VERIFICA E CRIA A PASTA SE NÃO EXISTIR

If !ExistDir(cPasta)
	If MakeDir(cPasta) <> 0
		Alert('Erro_003: Não foi possível criar o diretório: ' + cPasta)
	Endif
Endif

RETURN(cPasta)

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////// FUNÇÃO QUE EFETUA A CONTAGEM DE PALAVRAS NA STRING	//////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

STATIC FUNCTION CONTA_QTD(cString,cLimita,nQtdY)
Local nQtdZ	:=	0

For n = 1 to Len(cString)
	If AllTrim(SubStr(cString,n,Len(cLimita))) == cLimita
		nQtdZ ++
	EndIf
Next n

If nQtdZ < nQtdY
	nQtdZ := nQtdY
EndIf
RETURN(nQtdZ)
