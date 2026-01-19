#INCLUDE "PONM010.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PONCALEN.CH"
#INCLUDE "HEADERGD.CH"
#INCLUDE "FILEIO.CH"

Static lPonaPo1Block	:= ExistBlock( "PONAPO1" )
Static lPonaPo2Block	:= ExistBlock( "PONAPO2" )
Static lPonaPo3Block	:= ExistBlock( "PONAPO3" )
Static lPonaPo5Block	:= ExistBlock( "PONAPO5" )
Static lPonaPo6Block	:= ExistBlock( "PONAPO6" )
Static lPonaPo7Block	:= ExistBlock( "PONAPO7" )
Static lPonaPo8Block	:= ExistBlock( "PONAPO8" ) 
Static lPnm010CposBlock	:= ExistBlock( "PNM010CPOS" )
Static lPnm010Ref1Block	:= ExistBlock( "PNM010REF1" )
Static lPnm010R2Block	:= ExistBlock( "PNM010R2" )
Static lPnm010IniBlock  := ExistBlock( "PNM010INI" )
Static lExInAs400		  := ExeInAs400()
Static __LastParam__	:= {}
Static lPort1510 		:= Port1510() 	//Verifica se Portaria 1510/2009 esta em vigor.
Static lIntegDef 		:= FindFunction("GETROTINTEG") .And. FindFunction("FWHASEAI")
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o	 Ё PONM010	Ё Autor Ё Equipe Advanced RH    Ё Data Ё01/03/1996Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Classifica┤└o das Marca┤■es                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAPON                                                    Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁLeandro Dr. Ё13/04/14Ё      ЁRetirada de ajustes, database e FieldPos  Ё╠╠
╠╠Ё            Ё        Ё      Ёque nao serao utilizados na P12.		  Ё╠╠
╠╠ЁAllyson M.  Ё16/07/14ЁTPSJLNЁAjuste em GetMrBySra() p/ ordernar a queryЁ╠╠
╠╠Ё			   Ё 		Ё      Ёpor PIS caso o relogio seja REP 		  Ё╠╠
╠╠ЁLuis Artuso Ё18/07/14ЁTQCB94ЁAjuste em Ponm010Processa para validar o  Ё╠╠
╠╠Ё			   Ё 		Ё      Ёperiodo aberto da filial.				  Ё╠╠
╠╠ЁLuis Artuso |27/08/14|TQHGBM|Ajuste para nao permitir gerar apontamentoЁ╠╠
╠╠Ё			   | 		|      |para filiais que estejam fora do periodo  Ё╠╠
╠╠Ё			   | 		|      |ou data posterior a database.             Ё╠╠
╠╠ЁRenan Borges|07/05/15|TSDV21|Ajuste para classificar refeiГЦo correta- Ё╠╠
╠╠Ё			   | 		|      |mente quando turno for noturno.           Ё╠╠
╠╠ЁRenan Borges|05/06/15|TSMCG5|Ajuste para utilizar data de apontamento  Ё╠╠
╠╠Ё			   | 		|      |para realizar o fechamento do perМodo cor-Ё╠╠
╠╠Ё			   | 		|      |retamente.                                Ё╠╠
╠╠ЁAllyson M.  |16/10/15|TTPMJ1|Ajuste p/ schedule p/ somente efetuar     Ё╠╠
╠╠Ё			   | 		|      |classificacao dos funcionarios que tive-  Ё╠╠
╠╠Ё			   | 		|      |ram registros lidos p/ performance; p/    Ё╠╠
╠╠Ё			   | 		|      |gravar marcacoes de funcionarios alocados Ё╠╠
╠╠Ё			   | 		|      |em filial diferente da filial do relogio eЁ╠╠
╠╠Ё			   | 		|      |p/ nao efetuar a leitura de relogios com  Ё╠╠
╠╠Ё			   | 		|      |registro de bloqueado (P0_MSBLQL = 1)     Ё╠╠
╠╠Ё			   | 		|      |Ajuste p/ validacao do campo P0_INC.      Ё╠╠
╠╠Ё			   | 		|      |Ao executar a rotina de leitura/apontamen-Ё╠╠
╠╠Ё			   | 		|      |to, deve ser gerado log de ocorrencia     Ё╠╠
╠╠Ё			   | 		|      |informando relogios do tipo 'REP' que nao Ё╠╠
╠╠Ё			   | 		|      |tenham o tipo incremental, conforme bole- Ё╠╠
╠╠Ё			   | 		|      |tim disponivel:                           Ё╠╠
╠╠Ё			   | 		|      |http://tdn.totvs.com/x/9YRsAQ             Ё╠╠
╠╠Ё			   | 		|      |Ajuste p/ ajustar a data fim de apontamen-Ё╠╠
╠╠Ё			   | 		|      |to, quando houver demissЦo. Deve ser      Ё╠╠
╠╠Ё			   | 		|      |enviada como data final a data base, para Ё╠╠
╠╠Ё			   | 		|      |eliminar os apontamentos gerados apos a   Ё╠╠
╠╠Ё			   | 		|      |data de demissao.                         Ё╠╠
╠╠ЁRenan B.    |07/12/15|TTTSI7|Ajuste para considerar corretamente o ran-Ё╠╠
╠╠Ё			   | 		|      |ge de data. Se informar apenas um dia paraЁ╠╠
╠╠Ё			   | 		|      |leitura/apontamento (Ex.: 01/10 a 01/10 a Ё╠╠
╠╠Ё			   | 		|      |rotina ignorava a execucao do apontamento Ё╠╠
╠╠Ё			   | 		|      |devido erro na clАusula de validacao em   Ё╠╠
╠╠Ё			   | 		|      |lContinua.                                Ё╠╠
╠╠ЁRenan Borges|18/04/16|TUJU54|Ajuste para montar intervalo do filtro corЁ╠╠
╠╠Ё			   | 		|      |retamente quando o modo de compartilhamen-Ё╠╠
╠╠Ё			   | 		|      |to da tabela de relogio for exclusivo.    Ё╠╠
╠╠ЁMatheus M.  |06/07/16|TUXBWK|Ajustes na integraГЦo TSA x Ponto na opГЦoЁ╠╠
╠╠Ё			   | 		|      |de importaГЦo de refeiГУes.				  Ё╠╠
╠╠ЁRaquel Hager|19/04/16|TVSOVR|Ajuste para nЦo realizar leitura de marca-Ё╠╠
╠╠Ё			   | 		|      |ГУes anteriores Ю Data de AdmissЦo.       Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ/*/

User Function _xPonm010(	lWork		,;	//01 -> Se o "Start" foi via WorkFlow
					lUserDef 	,;	//02 -> Se deve considerar as configuracoes dos parametros do usuario
					lLimita		,;	//03 -> Se deve limitar a Data Final de Apontamento a Data Base
					cProcFil	,;	//04 -> Filial a Ser Processada
					lProcFil	,;	//05 -> Processo por Filial
					lApoNLidas	,;	//06 -> Apontar quando nao Leu as Marcacoes para a Filial
					lForceR		,;	//07 -> Se deve Forcar o Reapontamento
					xAutoCab	,;
					xAutoItens	,;
					nOpcAuto    ;
				)

Local aArea					:= GetArea()
Local aArqSel				:= {}
Local aSays					:= {}
Local aButtons				:= {}
Local aChkAlias	        	:= {}
Local cArqTrab
Local cAviso				:= ""
Local cChar		 			:= IF( ( TcSrvType() == "AS/400" ) , "9" , "Z" )
Local cMsg					:= ""
Local cSvFilAnt				:= cFilAnt
Local lChkAlias				:= .F.
Local lBarG1ShowTm 			:= .F.
Local lBarG2ShowTm 			:= .F.
Local nOpcA					:= 0  

Local nAt1					:= 0
Local nAt2					:= 0

DEFAULT lWork				:= .F.
DEFAULT lUserDef			:= .F.
DEFAULT lLimita				:= .T.
DEFAULT cProcFil			:= .F.
DEFAULT lProcFil			:= .F.
DEFAULT lApoNLidas			:= .F.
DEFAULT lForceR				:= .F.

DEFAULT lPonaPo1Block		:= ExistBlock( "PONAPO1" )
DEFAULT lPonaPo2Block		:= ExistBlock( "PONAPO2" )
DEFAULT lPonaPo3Block		:= ExistBlock( "PONAPO3" )
DEFAULT lPonaPo5Block		:= ExistBlock( "PONAPO5" )
DEFAULT lPonaPo6Block		:= ExistBlock( "PONAPO6" )
DEFAULT lPonaPo7Block		:= ExistBlock( "PONAPO7" ) 
DEFAULT lPonaPo8Block		:= ExistBlock( "PONAPO8" ) 
DEFAULT lPnm010CposBlock	:= ExistBlock( "PNM010CPOS" )
DEFAULT lPnm010Ref1Block	:= ExistBlock( "PNM010REF1" )
DEFAULT lPnm010R2Block	    := ExistBlock( "PNM010R2" )
DEFAULT lPnm010IniBlock	    := ExistBlock( "PNM010INI" )
DEFAULT lExInAs400			:= ExeInAs400() 
DEFAULT xAutoCab   			:= NIL
DEFAULT xAutoItens 			:= NIL
DEFAULT nOpcAuto   			:= NIL

PRIVATE aAutoCab   			:= xAutoCab
PRIVATE aAutoItens 			:= xAutoItens
PRIVATE nAutoOpc   			:= If(nOpcAuto <> NIL,nOpcAuto,3)
PRIVATE lPN010Auto 			:= ValType(xAutoCab)=="A" .And. ValType(xAutoItens) == "A" 

Private cCadastro   		:= OemToAnsi(STR0001 ) // 'Leitura/Apontamento Marcacoes'
Private lAbortPrint 		:= .F.

Private lFiltRel			:= .F. //Filtra Relogios             
Private lMultThread			:= .F. //Somente И verdadeiro se ambiente for TOP e parametro MV_PONMULT for maior que zero
Private nMultThread			:= 0

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Variaves do Processo WorkFlow								   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Private lWorkFlow		:= lWork
Private lUserDefParam	:= lUserDef
Private lLimitaDataFim	:= lLimita
Private cFilProc		:= cProcFil
Private lProcFilial		:= lProcFil
Private lApontaNaoLidas := lApoNLidas
Private lForceReaponta	:= lForceR

If lPort1510
	cCadastro += fPortTit() //Complementa titulo da tela com dizeres referente a portaria.
EndIf

//Se Portaria estiver ativada, verifica se base esta OK
If lPort1510
	//-- Verifica se foi possivel abrir os arquivos sem exclusividade
	If ! Pn090Open(@cMsg, @cAviso)
		If !lWorkFlow
			MsgStop( cMsg, cAviso )
		Else
			ConOut("")
			ConOut( cAviso )
			ConOut( cMsg )
			ConOut("")
		EndIf
		Break		
	EndIf
EndIf

nMultThread := SuperGetMv( "MV_PONMULT" , NIL , 0 )
lMultThread := If(nMultThread > 1,.T.,.F.)

lFiltRel := ( SuperGetMv("MV_FILTREL",NIL,"N") == "S" )

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Carrega a Filial a Ser Processada Quando WorkFlow            Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( lWorkFlow )
	cFilAnt := IF( ( ValType( cFilProc ) == "C" ) .and. Len(Alltrim(cFilProc)) > 0 , cFilProc , cFilAnt )
EndIF

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё So Executa se os Modos de Acesso dos Arquivos Relacionados esЁ
Ё tiverm OK e se For Encontrado o Periodo de Apontamento.      Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ValidArqPon( !( lWorkFlow ) )

	If lPn010Auto

		Private dPerDe 			:= Ctod("//")
		Private dPerAte 		:= Ctod("//")
		Private dPerIni			:= Ctod("//")
		Private dPerFim			:= Ctod("//")
		Private dData   		:= Ctod("//")
		Private aLogFile		:= {}		
		Private nDiasExtA 		:= 0
		Private nDiasExtP 		:= 0
		Private lChkPonMesAnt	:= .F.
		Private nGravadas	 	:= 0
		Private cFunMat			:= ""
		Private nAponta 		:= 1		
		Begin Sequence

			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica se existe o funcionario enviado pelo Rotina Automatica  Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/		
			nXFilial := aScan(aAutoCab,{|x| AllTrim(x[1]) == "RA_FILIAL" })
			nXMatric := aScan(aAutoCab,{|x| AllTrim(x[1]) == "RA_MAT" })
	        cFunMat  := aAutoCab[nXFilial][2] + aAutoCab[nXMatric][2]
	        
			If nXFilial > 0 .And. nXMatric > 0
				dbSelectArea("SRA")
				dbSetOrder(1)
				If !dbSeek( cFunMat )
					aAdd(aLogFile,STR0159+ " " + aAutoCab[nXFilial][2] + " - " + aAutoCab[nXMatric][2])
					Break
				Endif
			Endif
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Envia o array com as marcacoes para a rotina de gravacao 		   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/		
			If !GetPonMesDat( @dPerDe , @dPerAte , SRA->RA_FILIAL )
				Break
			EndIf    
	
			If !GetPonMesDat( @dPerIni , @dPerFim , SRA->RA_FILIAL )
				dPerIni := dPerDe
				dPerFim	:= dPerAte
			EndIf    			
	
			nDiasExtA 	:= Min(Abs( SuperGetMv( "MV_GETDIAA" , NIL , 2  , SRA->RA_FILIAL ) ), 7)	//-- Quantidade de Dias a ser considerada antes do inicio do Periodo de  Apontamento a ser considerada na Leitura/Apontamento
			nDiasExtP 	:= Min(Abs( SuperGetMv( "MV_GETDIAP" , NIL , 2  , SRA->RA_FILIAL ) ), 7)	//-- Quantidade de Dias a ser considerada apos  o fim do Periodo de  Apontamento a ser considerada na Leitura/Apontamento

			// comando para o retorno da Integdef ser direcionado para este fonte
			SetRotInteg( "PONM010" )  

	
			// Inclusao do ExecAuto
			If nAutoOpc == 3 
				GetMrBySra()
			Else


				Begin Transaction
					dbSelectArea("SP8")
					dbSetOrder(2) // P8_FILIAL+P8_MAT+DTOS(P8_DATA)+STR(P8_HORA,5,2)
	
					For nAt1 :=1 to Len(aAutoItens)
						nP1Filial	:= aScan(aAutoItens[nAt1],{|x| AllTrim(x[1]) == "P8_FILIAL" })
						nP1Matric	:= aScan(aAutoItens[nAt1],{|x| AllTrim(x[1]) == "P8_MAT" })						
						nP1Data		:= aScan(aAutoItens[nAt1],{|x| AllTrim(x[1]) == "P8_DATA" })
						nP1Hora		:= aScan(aAutoItens[nAt1],{|x| AllTrim(x[1]) == "P8_HORA" })
						
						If !dbSeek( aAutoItens [nAt1, nP1Filial, 2] + aAutoItens [nAt1, nP1Matric, 2] + DTOS(aAutoItens [nAt1, nP1Data, 2]) + STR(aAutoItens [nAt1, nP1Hora, 2],5,2) )
							aAdd(aLogFile,STR0160 + " - " + DTOC(aAutoItens[nAt1,nP1Data,2]) + " - " + STR(aAutoItens[nAt1,nP1Hora,2],5,2) ) // "MarcaГЦo nЦo encontrada!"
						Else
							If !Empty(SP8->P8_DATAAPO) .And. SP8->P8_APONTA = 'S'
								aAdd(aLogFile,STR0161 + " - " + DTOC(aAutoItens[nAt1,nP1Data,2]) + " - " + STR(aAutoItens[nAt1,nP1Hora,2],5,2) ) // "MarcaГЦo jА apontada, nЦo serА possМvel a exclusЦo!"
							Else
								If SP8->P8_TIPOREG == "O"
									aAdd(aLogFile,STR0163 + " - " + DTOC(aAutoItens[nAt1,nP1Data,2]) + " - " + STR(aAutoItens[nAt1,nP1Hora,2],5,2) ) // "MarcaГЦo original nЦo poderА ser excluida!"
								Else
									RecLock("SP8",.F.)
									dbDelete()
									MsUnLock()
									
									If lIntegDef
										Inclui := .F.
										Altera := .F.
										
										// indica o fonte para chamar na resposta da integraГЦo e dispara a integraГaУ
										SetRotInteg( "PONM010" )
										FwIntegdef( "PONM010" )
									EndIf
								Endif
							Endif
						Endif
					Next
				End Transaction
				
			Endif

		End Sequence
		
	Else
	
		aAdd( aChkAlias , "CTT" )
		aAdd( aChkAlias , "SP0" )
		aAdd( aChkAlias , "SP1" )
		aAdd( aChkAlias , "SP2" )
		aAdd( aChkAlias , "SP3" )
		aAdd( aChkAlias , "SP4" )
		aAdd( aChkAlias , "SP5" )
		aAdd( aChkAlias , "SP6" )
		aAdd( aChkAlias , "SP8" )
		aAdd( aChkAlias , "SP9" )
		aAdd( aChkAlias , "SPA" )
		aAdd( aChkAlias , "SPC" )
		aAdd( aChkAlias , "SPD" )
		aAdd( aChkAlias , "SPE" )
		aAdd( aChkAlias , "SPF" )
		aAdd( aChkAlias , "SPJ" )
		aAdd( aChkAlias , "SPK" )
		aAdd( aChkAlias , "SPM" )		
		aAdd( aChkAlias , "SPW" )		
		aAdd( aChkAlias , "SPY" )		
		aAdd( aChkAlias , "SPZ" )		
		aAdd( aChkAlias , "SR6" )
		aAdd( aChkAlias , "SR8" )
		aAdd( aChkAlias , "SRA" )
		aAdd( aChkAlias , "SRW" )
		aAdd( aChkAlias , "SX5" )
	
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Ponto de Entrada antes da abertura da tela inicial. CH TDVVVXЁ
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( !lWorkFlow .and. lPnm010IniBlock )
			ExecBlock( "PNM010INI"  , .F. , .F. )
		EndIF	
		
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Recupera Valores dos Parametros para Filtragem de Ё
		Ё Arquivos de Relogios.								Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	    GetParam(.T., cChar)
		
		IF !( lWorkFlow )
			
			aAdd(aSays,OemToAnsi( STR0003 ) ) // 'Este programa tem como objetivo efetuar  a leitura do  arquivo gerado pelo'
			aAdd(aSays,OemToAnsi( STR0004 ) ) // 'rel╒gio,  e   apontar    as    marca┤■es   de  acordo   com    a    tabela'
			aAdd(aSays,OemToAnsi( STR0005 ) ) // 'de hor═rio  do  funcion═rio. '
		
			If lPort1510 
				aAdd(aButtons, {15,.T.,{|| fHistRFE() }} )
		  	EndIf
	
			aAdd(aButtons, { 05,.T.,{|| Pergunte( "PNM010" , .T. ), GetParam(,cChar) } } )
	
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Se MV_FILTREL for setado para "S" habilita botao  Ё
			Ё para filtro de Arquivos de Relogios.				Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			If lFiltRel
		 		aAdd(aButtons, { 17,.T., {||aArqSel:={}, GetParam(, cChar), SelecRel(lWorkFlow, lUserDefParam, cProcFil, lProcFil, @cArqTrab, @aArqSel)  } } )
	        Endif
		
			aAdd(aButtons, { 01,.T.,{|o| nOpcA := 1,IF( GpConfOk() , FechaBatch() , nOpcA := 0 ) } } )
			aAdd(aButtons, { 02,.T.,{|o| FechaBatch() }} )
			
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Desenha a Tela para o Preenchimento dos Parametros				 Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			FormBatch( cCadastro , aSays , aButtons )
			
			IF ( nOpcA == 1 )
				/*/                               
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica se deve Mostrar Calculo de Tempo nas BarGauge			 Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				lBarG1ShowTm := ( SuperGetMv("MV_PNSWTG1",NIL,"N") == "S" )
				lBarG2ShowTm := ( SuperGetMv("MV_PNSWTG2",NIL,"S") == "S" )
				/*/                               
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Executa o Processo de Leitura/Apontamento       					 Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				Proc2BarGauge( { || Ponm010Processa(aArqSel, cChar) } , STR0001 , NIL , NIL , .T. , lBarG1ShowTm , lBarG2ShowTm ) // 'Leitura/Apontamento Marcacoes'
			EndIF
	
		ElseIF ( lChkAlias := RestartNotUse( aChkAlias ) )
	
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Redefine nModulo de forma a Garantir que o Modulo seja o SIGAPON		Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			SetModulo( "SIGAPON" , "PON" )
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Inicializa as Static do SIGAPON                 					 Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			PonDestroyStatic()
		
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Executa o Processo de Leitura/Apontamento       					 Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			Ponm010Processa(,cChar)
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Fecha todos os Arquivos Abertos em RestartNotUse()				 Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			CloseNotUse()
	
		EndIF
    Endif
EndIF

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Elimina Arquivo Temporario e Indice						   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
If !Empty(Select('TRB'))
	dbSelectArea('TRB')
	dbCloseArea()
	Ferase(cArqTrab+GetDBExtension())
	Ferase(cArqTrab+OrdBagExt())
Endif

cFilAnt := cSvFilAnt

RestArea( aArea )
	
If lPn010Auto
	Return ( { Len(aLogFile) == 0 , aLogFile } )
Endif

Return( NIL )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    ЁPonm010ProcessaЁAutorЁEquipe de RH        Ё Data Ё 01/03/96 Ё╠╠
╠╠цддддддддддедддддддддддддддадддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Realizar a Leitura e Classifica┤└o das Marca┤oes.          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PonM010                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function Ponm010Processa(aArqSel, cChar)

Local aAreaSP0			:= SP0->( GetArea() )
Local aAreaSP2			:= SP2->( GetArea() )
Local aAreaSP8			:= SP8->( GetArea() )
Local aAreaSPE			:= SPE->( GetArea() )
Local aAreaSRA			:= SRA->( GetArea() )
Local aLogs		 		:= Array( 3 )
Local aLogTitle	 		:= Array( 3 )
Local aAbreArqRel		:= {}  
Local aArqRelFilt		:= {}
Local aArqInd	 		:= {}
Local aGet1BarGet		:= {}
Local aGet2BarGet 		:= {}
Local aMultSRA			:= {}

Local bBuildDataFile	:= { || NIL }
Local bMsAguarde		:= { || NIL }

Local cArquivo			:= ""
Local cArqSrv			:= ""    
Local cMarc				:= ""
Local cTipoArq			:= ""
Local cTipoArqOriginal	:= ""
Local cSvFilAnt  		:= cFilAnt
Local cArqDbf	 		:= ""
Local cLstFilRel		:= "__cLstFilRel__"   
Local cFlag				:= ""
Local cFilialSP0		:= ""
Local cFilAntSp0		:= "__cFilAntSp0__"

Local lBuildDataFile	:= .F.
Local lCpyT2Srv			:= .F.
Local lSP0Comp			:= Empty(xFilial( "SP0" ))
Local lAbreArqRel		:= .F.
Local lGetMrBySra		:= .F.
Local nGetMrBySra		:= 0
Local nX				:= 0
Local nPosArqRel		:= 0
Local nPosRel			:= 0
Local nHandle    		:= 0
Local nCount     		:= 0
Local nLoop				:= 0
Local nCount2     		:= 0
Local nLoop2			:= 0
Local dPerApoI			:= cToD("//")
Local dPerApoF			:= cToD("//")
Local cFilAtu			:= ""
Local lContinua			:= .F.
Local lMsBlQl			:= SP0->( FieldPos( "P0_MSBLQL" ) ) != 0

Static aSp8Fields
Static nSp8Fields
Static aRfeFields
Static nRfeFields 
Static aMarcFields 
Static nMarcFields

Private aRegsRARFE 			:= {}
Private aTabCalend 			:= {}
Private aCalendFunc			:= {}
Private aTabPadrao			:= {}
Private aLogFile   			:= {}
Private aCodigos   			:= {}
Private aRecsBarG			:= {}
Private aSemCracha 			:= {}
Private aVisitante 			:= {}
Private aTabRef				:= {}
Private aMarcNoGer			:= {}
Private bSraScope  			:= { || .F. }
Private bSraScop2  			:= { || .F. }
Private bAcessaSRA 			:= &("{ || " + ChkRH(FunName(),"SRA","2") + "}")
Private bCondDelAut			:= { || .T. }

Private cTxtAlias  			:= ""	
Private cCracha    			:= ""
Private cMatricula 			:= ""
Private cFuncao    			:= ""
Private cGiro      			:= ""
Private cCusto	   			:= ""
Private cRelogio   			:= ""
Private cCCDe	   			:= ""
Private cCCAte     			:= ""
Private cTurnoDe   			:= ""
Private cTurnoAte  			:= ""
Private cMatDe     			:= ""
Private cMatAte    			:= ""
Private cNomeDe    			:= ""
Private cNomeAte   			:= ""
Private cFilOld    			:= "__cFilOld__"
Private __cSvFilAnt			:= cFilAnt
Private cFilDe	   			:= ""
Private cFilAte    			:= Space(3)
Private cRelDe     			:= ""
Private cRelAte    			:= Space(3)
Private cTimeIni			:= Time()
Private cFilTnoDe	 		:= ""
Private cFilTnoAte 			:= ""    
Private cCategoria			:= "" 
Private cFilTnoSRA 			:= ""	
Private cFilSRA	 			:= ""
Private cAliasSP8	 		:= "SP8"
Private cQrySp8Alias		:= cAliasSP8
Private cPerAponta			:= Space( IF( ( GetSx3Cache( "P8_PAPONTA" , "X3_TAMANHO" ) == NIL ) , 16 , GetSx3Cache( "P8_PAPONTA" , "X3_TAMANHO" ) ) )
Private cSpaceRegra			:= Space( GetSx3Cache( "RA_REGRA  "	, "X3_TAMANHO" ) )
Private cP8TpMarca			:= Space( GetSx3Cache( "P8_TPMARCA" , "X3_TAMANHO" ) )
Private cP8Turno			:= Space( GetSx3Cache( "P8_TURNO  " , "X3_TAMANHO" ) )
Private cP8Ordem			:= Space( GetSx3Cache( "P8_ORDEM  " , "X3_TAMANHO" ) )
Private cSpCracha	 		:= ""
Private cSpPIS	 			:= ""
Private cSpyCracha	 		:= ""
Private cSpyVisita	 		:= ""
Private cSpyNumero	 		:= ""
Private cSpMatPrv	 		:= ""
Private cFilSP0    			:= ""
Private cFilSP9    			:= ""
Private cFilSPZ				:= ""
Private cLastFil			:= "__cLastFil__"
Private cFilTnoOld			:= "__cFilTnoOld__"
Private cFilTnoSeqOld		:= "__cFilTnoSeqOld__"
Private cFilSPE	 			:= ""
Private cFilRefAnt			:= ""
Private cDurLeitura			:= "00:00:00"
Private cDurApoClas			:= "00:00:00"
Private cIniVisita			:= ""
Private cFimVisita			:= ""
Private cDeAte     			:= ""
Private cMsgBarG1			:= ""
Private cLogFile			:= ""
Private cMsgLog				:= ""  
Private cAliasCc			:= "CTT"
Private cCampoCc			:= ( PrefixoCpo( cAliasCc ) + "_CUSTO" )
Private cFilRelLid			:= "" 
Private cFilRelUti			:= ""      
Private cAliasRfe	 		:= "RFE"
Private cQryRfeAlias		:= cAliasRFE    
Private cSituacoes 			:= ""

Private dPerDeVis			:= Ctod("//")
Private dPerAteVis			:= Ctod("//")
Private nSerIniVis
Private nSerFimVis

Private dPerIni				:= Ctod("//")
Private dPerFim				:= Ctod("//")
Private dData      			:= Ctod("//")

Private lChkPonMesAnt		:= .F.
Private lSR6Comp			:= Empty( xFilial( "SR6" ) )
Private lIncProcG1			:= .T.
Private lSraQryOpened		:= .F.
Private lTSREP				:= SuperGetMv( "MV_TSREP" , NIL , .F. )                             

Private nOrdemCc			:= RetOrdem( cAliasCc , ( PrefixoCpo( cAliasCc ) + "_FILIAL" ) + "+" + cCampoCc )
Private nHora      			:= 0      
Private nCountTime			:= 0
Private nCount1Time			:= 0
Private nIncPercG1			:= 0
Private nIncPercG2			:= 0
Private nLidas	 			:= 0
Private nSraLstRec	 		:= 0
Private nGravadas	 		:= 0
Private nLenPIS 			:= 0
Private nLenCracha 			:= TamSX3("RA_CRACHA")[1]
Private nLenSPYCracha 		:= TamSX3("PY_CRACHA")[1]
Private nLenSPYNumero 		:= TamSX3("PY_NUMERO")[1]
Private nLenSPYVisita 		:= TamSX3("PY_VISITA")[1]
Private nLenMatPrv 			:= Len( SPE->PE_MATPROV )
Private nReaponta	 		:= 0
Private nFuncProc			:= 0
Private nTipo      			:= 0
Private nRecsBarG			:= 0
Private nDiasExtA			:= 0
Private nDiasExtP			:= 0
Private nRecnoSRA			:= 0
Private cPerg				:= ""

If lPort1510
	nLenPIS	:= TamSX3("RA_PIS")[1]
EndIf

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁConteudo padrao para array de Arquivos de Marcacoes FiltradosЁ
Ёconforme parametro MV_FiltRel. Nao eh valido para WorkFlow   Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
DEFAULT aArqSel				:= {} 

Private lSp8QryOpened := .F.

DEFAULT aSp8Fields		:= ( cAliasSP8 )->( dbStruct() )
DEFAULT nSp8Fields 		:= Len( aSp8Fields )

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁCarrega os MV_'s do SX6 para Variaveis do Sistema            Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
cIniVisita	:= SuperGetMv("MV_VISIINI")
cFimVisita	:= SuperGetMv("MV_VISIFIM")
cIniVisita	:= IF( cIniVisita==NIL, Replicate("Z",nLenCracha), Substr(Alltrim(cIniVisita),1,nLenCracha)  )
cFimVisita	:= IF( cFimVisita==NIL, Replicate("Z",nLenCracha), Substr(Alltrim(cFimVisita),1,nLenCracha) )
cSpCracha	:= Space( nLenCracha )
cSpPIS 		:= Space( nLenPIS )
cSpyCracha	:= Space( nLenSPYCracha )
cSpyNumero	:= Space( nLenSPYNumero )
cSpyVisita	:= Space( nLenSPYVisita )
cSpMatPrv	:= Space( nLenMatPrv )

nDiasExtA 	:= Min(Abs( SuperGetMv( "MV_GETDIAA" , NIL , 2  , cFilAnt ) ), 7)	//-- Quantidade de Dias a ser considerada antes do inicio do Periodo de  Apontamento a ser considerada na Leitura/Apontamento
nDiasExtP 	:= Min(Abs( SuperGetMv( "MV_GETDIAP" , NIL , 2  , cFilAnt ) ), 7)	//-- Quantidade de Dias a ser considerada apos  o fim do Periodo de  Apontamento a ser considerada na Leitura/Apontamento
cFilRelUti	:= If( !Empty( SuperGetMv("MV_PM010LA",,"N") ), SuperGetMv("MV_PM010LA"), "N" ) 
/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Setando as Perguntas que serao utilizadas no Programa        Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Pergunte( "PNM010" , .F. )

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Carregando as Perguntas                                      Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
cFilDe    := IF( lWorkFlow .and. lUserDefParam .and. !lProcFilial , mv_par01 , IF( !lWorkFlow , mv_par01 , IF( lProcFilial , cFilAnt , "" ) ) )																	//Filial De
cFilAte   := IF( lWorkFlow .and. lUserDefParam .and. !lProcFilial , mv_par02 , IF( !lWorkFlow , mv_par02 , IF( lProcFilial , cFilAnt , Replicate(cChar,Len(SRA->RA_FILIAL) ) ) ) )								//Filial Ate
cCCDe     := IF( lWorkFlow .and. lUserDefParam , mv_par03 , IF( !lWorkFlow , mv_par03 , ""	) )																													//Centro de Custo De
cCCAte    := IF( lWorkFlow .and. lUserDefParam , mv_par04 , IF( !lWorkFlow , mv_par04 , Replicate(cChar,Len(SRA->RA_CC) )	) )																					//Centro de Custo Ate
cTurnoDe  := IF( lWorkFlow .and. lUserDefParam , mv_par05 , IF( !lWorkFlow , mv_par05 , ""	) )																													//Turno De
cTurnoAte := IF( lWorkFlow .and. lUserDefParam , mv_par06 , IF( !lWorkFlow , mv_par06 , Replicate(cChar,Len(SRA->RA_TNOTRAB) ) ) )																				//Turno Ate
cMatDe    := IF( lWorkFlow .and. lUserDefParam , mv_par07 , IF( !lWorkFlow , mv_par07 , ""  ) )																													//Matricula De
cMatAte   := IF( lWorkFlow .and. lUserDefParam , mv_par08 , IF( !lWorkFlow , mv_par08 , Replicate(cChar,Len(SRA->RA_MAT) ) ) )																					//Matricula Ate
cNomeDe   := IF( lWorkFlow .and. lUserDefParam , mv_par09 , IF( !lWorkFlow , mv_par09 , ""	) )																													//Nome De
cNomeAte  := IF( lWorkFlow .and. lUserDefParam , mv_par10 , IF( !lWorkFlow , mv_par10 , Replicate(cChar,Len(SRA->RA_NOME) ) ) )																					//Nome Ate
cRelDe    := IF( lWorkFlow .and. lUserDefParam , mv_par11 , IF( !lWorkFlow , mv_par11 , ""	) )																													//Relogio De
cRelAte   := IF( lWorkFlow .and. lUserDefParam , mv_par12 , IF( !lWorkFlow , mv_par12 , Replicate(cChar,Len(SP0->P0_RELOGIO) ) ) )																				//Relogio Ate
dPerDe 	  := IF( lWorkFlow .and. lUserDefParam , mv_par13 , IF( !lWorkFlow , mv_par13 , dPerIni	) )																												//Periodo De
dPerAte	  := IF( lWorkFlow .and. lUserDefParam , IF( lLimitaDataFim , Min( dDataBase , mv_par14 ) , mv_par14 )  , IF( !lWorkFlow , mv_par14 , IF( lLimitaDataFim , Min( dDataBase , dPerFim ) , dPerFim ) ) )	//Periodo Ate
cRegDe 	  := IF( lWorkFlow .and. lUserDefParam , mv_par15 , IF( !lWorkFlow , mv_par15 , ""	) )																													//Regra De
cRegAte	  := IF( lWorkFlow .and. lUserDefParam , mv_par16 , IF( !lWorkFlow , mv_par16 , Replicate(cChar,Len(SRA->RA_REGRA) ) ) )																				//Regra Ate
nTipo     := IF( lWorkFlow .and. lUserDefParam , mv_par17 , IF( !lWorkFlow , mv_par17 , 3	) )																													//Tipo de Processamento 1=Leitura 2=Apontamento 3=Ambos
nAponta	  := IF( lWorkFlow .and. lUserDefParam , mv_par18 , IF( !lWorkFlow , mv_par18 , 4	) )																													//Leitura/Apontamento 1=Marcacoes 2=Refeicoes 3=Acesso 4=Marcacoes e Refeicoes 5=Todos
nReaponta := IF( lWorkFlow .and. lUserDefParam , mv_par19 , IF( !lWorkFlow , mv_par19 , IF( lForceReaponta , 3 , 4 ) ) )																						//Reapontar 1= Marcacoes 2=Refeicoes 3=Ambos 4=Nenhum
nGetMrBySra:= IF( lWorkFlow .and. lUserDefParam , mv_par20 , IF( !lWorkFlow , mv_par20 , 1 )  )																						//Reapontar 1= Marcacoes 2=Refeicoes 3=Ambos 4=Nenhum
cCategoria := IF( lWorkFlow .and. lUserDefParam , mv_par21 , IF( !lWorkFlow , mv_par21 , "ACDEGHMPST"	) )																				//Categorias
cSituacoes := IF( lWorkFlow .and. lUserDefParam , mv_par22 , IF( !lWorkFlow , mv_par22 , " ADFT"	) )																				//SituaГУes

If lWorkFlow .and. !lUserDefParam .and. Empty(dPerDe)
	If !GetPonMesDat( @dPerDe , @dPerAte , cFilProc )
		Return Nil
	EndIf    
EndIf

/*
CONOUT('FILIAL de: ' + cFilDe)
CONOUT('FILIAL ate: ' + cFilAte)
CONOUT('CC de : ' + cCCDe)
CONOUT('CC ate: ' + cCCate)
CONOUT('Turno de : ' + cTurnoDe)
CONOUT('Turno ate: ' + cTurnoAte)
CONOUT('Mat de : ' + cMatde)
CONOUT('Mat ate: ' + cMatAte)
CONOUT('Nome de: ' + cNomeDe)
CONOUT('Nome ate: ' + cNomeAte)
CONOUT('Regra de: ' + cRegde)
CONOUT('Regra ate: ' + cRegAte)
CONOUT('Categoria: ' + cCategoria)
CONOUT('Relogio de: ' + cRelde)
CONOUT('Relogioate: ' + cRelAte)                  
CONOUT("")
conout('Passou dPerIni'+Dtoc(dPerIni)) 
conout('Passou dPerFim'+Dtoc(dPerFim))
*/

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Verifica o Tipo de Controle                              	   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
lGetMrBySra:= If( nGetMrBySra == 1, .T., .F. )

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Inicializa Filial/Turno De/Ate							   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
cFilTnoDe	:= ( cFilDe + cTurnoDe )
cFilTnoAte	:= ( cFilAte + cTurnoAte )

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Cria o Bloco dos Funcionarios que atendam ao Scopo	   	   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
bSraScope := { || (;
						( RA_TNOTRAB	>= cTurnoDe	) .and. ( RA_TNOTRAB	<= cTurnoAte	) .and. ;
						( RA_FILIAL		>= cFilde	) .and. ( RA_FILIAL		<= cFilAte		) .and. ;
						( RA_NOME		>= cNomeDe	) .and. ( RA_NOME		<= cNomeAte		) .and. ;
						( RA_MAT		>= cMatDe	) .and. ( RA_MAT		<= cMatAte		) .and. ;
						( RA_CC			>= cCCDe	) .and. ( RA_CC			<= cCCAte		) .and. ;
						( RA_REGRA		>= cRegDe	) .and. ( RA_REGRA		<= cRegAte		) .and. ;
						( RA_REGRA <> cSpaceRegra	) .and. ( RA_CATFUNC $ cCategoria ) .and. ;
						( RA_SITFOLH $ cSituacoes );
					  );
		     }
bSraScop2 := { || (;
						( RA_TNOTRAB	>= cTurnoDe	) .and. ( RA_TNOTRAB	<= cTurnoAte	) .and. ;
						( RA_NOME		>= cNomeDe	) .and. ( RA_NOME		<= cNomeAte		) .and. ;
						( RA_MAT		>= cMatDe	) .and. ( RA_MAT		<= cMatAte		) .and. ;
						( RA_CC			>= cCCDe	) .and. ( RA_CC			<= cCCAte		) .and. ;
						( RA_REGRA		>= cRegDe	) .and. ( RA_REGRA		<= cRegAte		) .and. ;
						( RA_REGRA <> cSpaceRegra	) .and. ( RA_CATFUNC $ cCategoria ) .and. ;
						( RA_SITFOLH $ cSituacoes );
					  );
		     }
		     
/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Carrega Log do Inicio do Processo de Leitura/Apontamento     Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
aAdd(aLogFile, STR0020  + Dtoc(MsDate()) + ', as ' + Time() + '.') // '- Inicio da Leitura/Apontamento em '

Begin Sequence

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Verifica o Tipo de Controle                              	   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF nGetMrBySra == 1 .and. nAponta = 3
		aAdd(aLogFile, STR0122 )// '*** ATENCAO: LEITURA NAO CONCLUIDA ***'
		aAdd(aLogFile, '- '+STR0121 )//'- Para o Controle de Acesso, a Leitura deve ser feita a apartir do Cad.RelСgios.'
		Break
	ENDIF
	
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё >>				Se Leitura ou Ambos			  			<< Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( nTipo == 1 ) .or. ( nTipo == 3 ) )

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define o Bloco para a MsAguarde()                            Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		bMsAguarde		:= { ||;
									lBuildDataFile := SP0BldData(;
																	@cTipoArq,;
																	IF( !Empty( cArqSrv ) , cArqSrv , cArquivo ),;
																	@cArqDbf,;
																	@aArqInd,;
																	@cTxtAlias,;
																	@aLogFile,;
																	dPerDe	,;
																	dPerAte	,;
																	nDiasExtA,;
																	nDiasExtP,;
																	.F.,;
																	lWorkFlow,;
																	cArquivo;
																),;
									dbSelectArea( "SP0" );
							}

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define o Bloco para a Criacao do .DBF a partir do .TXT       Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		bBuildDataFile	:= { ||	IF( lWorkFlow ,;
								( Eval( bMsAguarde ) ),;
								MsAguarde( bMsAguarde , OemToAnsi( STR0066 + STR0071 ) , If(SP0->P0_TIPOARQ="R",STR0146,Lower( cArquivo )) );//"Carregando Marca┤■es. "###"Aguarde..." ### "Arquivo de Integracao TSA..."
							   ),;
							lBuildDataFile;
			 	   			}
	
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Carrega Log do Inicio do Processo de Leitura                 Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cMsgLog := ( STR0083  + Dtoc(MsDate()) + ', as ' + Time() + '.' ) // '- Inicio da Leitura em '
		aAdd( aLogFile , cMsgLog )
		IF ( lWorkFlow )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Enviando Mensagens para o Console do Server                 			Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			ConOut("")
			ConOut( cMsgLog )
			ConOut("")
		EndIF
	
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Inicializa as Ordens para Leitura                            Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		SP0->( dbSetOrder( RetOrdem( "SP0" , "P0_FILIAL+P0_RELOGIO" ) ) )								//-- Rel╒gios
	    SPY->( dbSetOrder( RetOrdem( "SPY" , "PY_FILIAL+PY_CRACHA+DTOS(PY_DTVISIT)+PY_NUMERO" ) ) )				//-- Visitas
	    SPZ->( dbSetOrder( RetOrdem( "SPZ" , "PZ_FILIAL+PZ_CRACHA+DTOS(PZ_DATA)" ) ) )							//-- Marcacoes de Visitas (Cracha  + Data da Marcacao)
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta Filtro para Validacao do Relogio a ser Lido            Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cFilSP0 := IF( Len(Alltrim( xFilial("SP0"))) > 0, cFilDe , Space(FwGetTamFilial) )
		cDeAte  := IF( lSP0Comp ,"P0_RELOGIO<=cRelAte","P0_FILIAL+P0_RELOGIO<=cFilAte+cRelAte")

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Obtem Filial das Marcacoes de Acessos				           Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cFilSPZ := xFilial("SPZ", cFilSP0) 


		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Posiciona no Relogio de Acordo com os Parametros do usuario  Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		SP0->( MsSeek( cFilSP0 + cRelDe , .T. ) )
	
		IF !( lWorkFlow )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Inicializa Mensagem na 2a BarGauge                           Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IncProcG2( STR0089 , .F. ) //'Lendo...' 
		EndIF	

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Percorre todos os Relogios para Leitura                      Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		While SP0->( !Eof() .and. &( cDeAte ) )
			
			If lMsBlQl .And. SP0->P0_MSBLQL == '1'
				SP0->( dbSkip() )
				Loop			
			EndIf

			If lPort1510
				IF !(SP0->P0_INC $"1.2")  //--Relogio sem configuracao
					aAdd(aLogFile, STR0144  + xFilial("SP0") + 	STR0096 + Space(1) + SP0->P0_RELOGIO) //"No cadastro de relСgios, informe se o arquivo de marcaГУes И incrementado ou nЦo. Filial: "##"RelСgio:"##
					SP0->( dbSkip() )
				    Loop
				Else
					If ( !(Empty(SP0->P0_REP)) .AND. (SP0->P0_INC == '2') )
						aAdd(aLogFile, " - " + STR0164  + xFilial("SP0") + Space(1) + SP0->P0_RELOGIO + STR0165) //"O tipo do relСgio: xxx # deve ser incremental. Corrija o cadastro.
						SP0->( dbSkip() )
						Loop
					EndIf	
				EndIF
			EndIf 
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Incrementa Contador de Tempos                      		   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			++nCountTime
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Seta filial corrente do relСgio lido se param. igual S	   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cFilRelLid := If ( cFilRelUti == "S" .and. ( Len(Alltrim( xFilial("SP0") ) ) > 0 ), SP0->P0_FILIAL, "" ) 
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Atualiza a Mensagem para a IncProcG1() ( Relogio )		   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF !( lWorkFlow )
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Atualiza a Mensagem para a BarGauge do Relogio			   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( lSP0Comp )
					//'Filial:'###'Relogio:'
					cMsgBarG1 := SP0->( STR0097 + " " + P0_FILIAL + " / " + STR0096 + " " + P0_RELOGIO + " - " + P0_DESC )
				Else
					//'Relogio:'
					cMsgBarG1 := SP0->( STR0096 + " " + P0_RELOGIO + " - " + P0_DESC )
		    	EndIF
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Obtem o % de Incremento da  BarGauge					   	   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( cLstFilRel == SP0->P0_FILIAL )
					cLstFilRel := SP0->P0_FILIAL
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё 1a. BarGauge                         				   	       Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					nIncPercG1 := SuperGetMv( "MV_PONINC1" , NIL , 5 , SP0->P0_FILIAL )
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё 2a. BarGauge                         				   	       Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					nIncPercG2 := SuperGetMv( "MV_PONINCP" , NIL , 5 , SP0->P0_FILIAL )
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Realimenta a Barra de Gauge para os Relogios       		   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF ( !( lSP0Comp ) .or. ( nRecsBarG == 0 ) )
						aRecsBarG := {}
						CREATE SCOPE aRecsBarG FOR ( P0_FILIAL == cLstFilRel .or. Len(Alltrim(P0_FILIAL)) = 0) 
						nRecsBarG := SP0->( ScopeCount( aRecsBarG ) )
					EndIF
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Define o Contador para o Processo 1                          Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					--nCount1Time
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Define o Numero de Elementos da BarGauge                     Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					BarGauge1Set( nRecsBarG )
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Inicializa Mensagem na 1a BarGauge                           Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IncProcG1( cMsgBarG1 , .F. )
				EndIF
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Incrementa a BarGauge do Relogio                             Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		    	IncPrcG1Time( cMsgBarG1 , nRecsBarG , cTimeIni , .F. , nCount1Time , nIncPercG1 )
		    EndIF	
		    
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Le Somente os Relogios Selecionados                          Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	        //-- Verifica se relogio esta entre os filtrados
	        nPosRel:= 0
	        If !(lWorkFlow) .AND. lFiltRel .AND.!Empty(aArqSel)
	           If Empty((nPosRel:=Ascan(aArqSel,{|x |x[1] == SP0->(P0_FILIAL+P0_RELOGIO) } ) ))
		          SP0->( dbSkip() )
				  Loop
			   EndIF
	        Else
		        IF SP0->(	( P0_FILIAL  < cFilSP0 ) .or. ( P0_FILIAL  > cFilAte ) .or. ;
				    		( P0_RELOGIO < cRelDe  ) .or. ( P0_RELOGIO > cRelAte ) )
					SP0->( dbSkip() )
				    Loop
				EndIF
			Endif
				
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica o Tipo de Leitura a Ser Feita                       Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	        IF !( nAponta == 5 )
	        	IF SP0->(;
	        				( ( nAponta == 1 ) .and. ( P0_CONTROL $ "R.A" ) );
	        				.or.;
	        				( ( nAponta == 2 ) .and. ( P0_CONTROL $ "P.A" ) );
	        				.or.;
				   			( ( nAponta == 3 ) .and. ( P0_CONTROL $ "R.P" ) );
				   			.or.;
				   			( ( nAponta == 4 ) .and. ( P0_CONTROL $ "A"   ) );
				   		)
	        		SP0->( dbSkip() )
			    	Loop
			    EndIF
			EndIF
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Abandona o Processamento									   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( lAbortPrint )
				aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
				Break
			EndIF
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Carrega a configura┤└o b═sica do rel╒gio ( cabe┤alho ).      Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cFilialSp0		:= SP0->P0_FILIAL
			cRelogio  		:= AllTrim( SP0->P0_RELOGIO )
			cTipoArq  		:= SP0->P0_TIPOARQ
			cTipoArqOriginal:=cTipoArq 
			cControle 		:= SP0->P0_CONTROL   
		
			If cFilialSP0 != cFilAntSp0
				cFilAntSp0 := cFilialSP0
				If !GetPonMesDat( @dPerIni , @dPerFim , cFilialSP0 )
					dPerIni := dPerDe
					dPerFim	:= dPerAte
				EndIf    			
			EndIf

			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Se o controle da Leitura/Apontamento for pelo Cadastro de   Ё
			Ё relogios identifica o tipo do mesmo. 					      Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			If !lGetMrBySra
			
				If cControle == "A"
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Para controle de Acesso de Visitantes Seta o Periodo        Ё
					Ё conforme pergunte.									      Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					
					dPerDeVis 	:= IF( lWorkFlow .and. lUserDefParam , mv_par13 , IF( !lWorkFlow , mv_par13 , dPerIni	) )																												//Periodo De
					dPerAteVis	:= IF( lWorkFlow .and. lUserDefParam , IF( lLimitaDataFim , Min( dDataBase , mv_par14 ) , mv_par14 )  , IF( !lWorkFlow , mv_par14 , IF( lLimitaDataFim , Min( dDataBase , mv_par14 ) , mv_par14 ) ) )	//Periodo Ate
							
					nSerIniVis 	:= Round( __fDhtoNS( dPerDeVis	,00.00 )  , 5 )
					nSerFimVis 	:= Round( __fDhtoNS( dPerAteVis	,23.59 )  , 5 )
			    Endif
			Endif                      
						
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Trata a Selecao de Arquivos de Marcacoes a serem lidos       Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			If !(lWorkFlow) .AND. lFiltRel .AND.!Empty(aArqSel)
			   aArqRelFilt:= aClone( aArqSel[nPosRel,2] )
			Else 
			   aArqRelFilt:= {SP0->P0_ARQUIVO}
			Endif   
            //-- Corre cada Arquivo de Marcacoes para cada Relogio Lido
		    For nLoop:= 1 To Len(aArqRelFilt) 
				cArquivo  := AllTrim( aArqRelFilt[nLoop] )

	            /*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Recupera o valor original do Tipo de Arquivo alterado pela   Ё
				Ё funcao SP0BldData()										   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	            cTipoArq := cTipoArqOriginal
				
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Nao Abre arquivos com D'river quando processo via WorkFlow    Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lWorkFlow )
					IF ( At( ":" , cArquivo ) > 0 )
						aAdd(aLogFile, STR0022  + AllTrim(cArquivo) + STR0023 )	// '- O arquivo '###' nao pode ser aberto e sera ignorado.'
						aAdd(aLogFile, STR0024  + AllTrim(cRelogio))			// '  Verifique a existencia do arquivo e a configuracao do Relogio '
						Loop
					EndIF
				EndIF
		
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Tenta abrir o arquivo gerado pelo rel╒gio                    Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( lAbreArqRel := AbreArqRel( cTipoArq , cArquivo , @nHandle , .F. , .F. , @cArqSrv , @lCpyT2Srv ) )
					aAdd(aLogFile, STR0022  + AllTrim(cArquivo) + STR0023 ) // '- O arquivo '###' nao pode ser aberto e sera ignorado.'
					aAdd(aLogFile, STR0024  + AllTrim(cRelogio))			// '  Verifique a existencia do arquivo e a configuracao do Relogio '
					IF ( cTipoArq == "D" ) //-- Fecha o Arquivo atualmente aberto
						TxtAliasClose( @cTxtAlias )
					Else
						IF ( nHandle > 0 )
							fClose(nHandle)
						EndIF
					EndIF
					Loop
				Else
					IF ( ( nPosArqRel := aScan( aAbreArqRel , { |x| x[1] == cFilAnt } ) ) == 0 )
						aAdd( aAbreArqRel , { cFilAnt , SP0->P0_FILIAL  , { cArquivo } } )
					Else
						aAdd( aAbreArqRel[ nPosArqRel , 03 ] , cArquivo )
					EndIF
				EndIF
	
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica se o Arquivo foi Aberto                             Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( cTipoArq == "T" )
					IF ( nHandle <= 0 )
						aAdd(aLogFile, STR0022  + AllTrim(cArquivo) + STR0023 )	// '- O arquivo '###' nao pode ser aberto e sera ignorado.'
						aAdd(aLogFile, STR0024  + AllTrim(cRelogio))			// '  Verifique a existencia do arquivo e a configuracao do Relogio '
						Loop
					Else
						fClose( nHandle )
					EndIF
				EndIF
	
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Converte o Arquivo                                       	   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				Lower( cArquivo )
				/*IF !Eval( bBuildDataFile )
					Loop
				EndIF*/
	
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Salva as Informacoes das Barras de Processamento		  	  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( lWorkFlow )
					aGet1BarGet := Get1BarSet()
					aGet2BarGet := Get2BarSet()
				EndIF	

				//Se portaria estiver ativa utiliza tabela RFE ao invИs do arquivo temporario
				If lPort1510
					cTxtAlias := "RFE"
				EndIf
	
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Carregando as Marcacoes                                  	   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lGetMrBySra )
	               	GetMrBySra( lWorkFlow , lUserDefParam , lLimitaDataFim , lProcFilial )
				Else
		           	GetMrBySp0( lWorkFlow , lUserDefParam , lLimitaDataFim , lProcFilial )
				EndIF
				
				If ( lPort1510 ) 
					If SP0->P0_INC == '2' .And. SP0->P0_TIPOARQ != "R"
						// Se relogio nao incremental e nao TSA
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						|Deleta marcacoes copiadas para RFE que nao foram classificadas.  |
						|Rotina necessaria pois quando o arquivo nao e incremental, se a  |
						|leitura for feita somente para um funcionario, todos os registros| 
						|do TXT sao gravados na RFE, pois nao e feita consistencia dos    |
						|parametros informados no PONM010 no PONA030, isto ocasionava     |
						|marcacoes duplicadas na proxima leitura, no caso do mesmo TXT    |
						|ser lido, mas com parametros de branco a ZZZZZZ na matricula     |
						|por exemplo.													  |
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						fDelRFE(SP0->P0_FILIAL, SP0->P0_RELOGIO)	
					EndIf				
				EndIf				
	
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Restaura as Informacoes das Barras de Processamento		  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( lWorkFlow )
					Rst1BarSet( aGet1BarGet )
					Rst2BarSet( aGet2BarGet )
				EndIF	
	
				If !lPort1510 //--Se portaria inativa, fecha temporario
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Fecha e Exclui os Arquivos Temporarios					  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					CloseTxtAlias( cTxtAlias , cArqDbf , aArqInd , lCpyT2Srv , cArqSrv , cArquivo )
				EndIf
		    
		    Next
			
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Posiciona no Proximo Relogio                                Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			SP0->( dbSkip() )
	
		End While

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Gera o Log de Final de Leitura e Calcula o Tempo            Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cDurLeitura := FinalLeitura( @aLogFile , nLidas , nGravadas , lWorkFlow )

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Reinicializa Variaveis da BarGauge1                         Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		aRecsBarG	:= {}
		nRecsBarG	:= 0
	
	EndIF

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁSe for WorkFlow e nao Conseguiu Abrir os Arquivos para LeituraЁ
	Ёnao Efetua o Apontamento									   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( lWorkFlow ) .and. ( lProcFilial ) .and.  !( lApontaNaoLidas ) )
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁSe nTipo for Leitura ou Leitura e Apontamento, Nao efetua    aЁ
		ЁClassificacao/Apontamento para Filiais nao Lidas			   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( ( nTipo == 1 ) .or. ( nTipo == 3 ) )
			IF !( lAbreArqRel := ( aScan( aAbreArqRel , { |x| x[1] == cFilAnt } ) > 0 ) )
				cMsgLog := ( STR0116 )		//'- Nao foi encontrado arquivo do Relogio para a filial: '
				aAdd( aLogFile , cMsgLog )
				IF ( lWorkFlow )
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Enviando Mensagens para o Console do Server                 			Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					ConOut("")
					ConOut( cMsgLog )
					ConOut("")
				EndIF
				cMsgLog := ( STR0117 )		//'- As marcacoes dessa filial nao foram apontadas.'
				aAdd( aLogFile , cMsgLog )
				IF ( lWorkFlow )
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Enviando Mensagens para o Console do Server                 			Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					ConOut("")
					ConOut( cMsgLog )
					ConOut("")
				EndIF
				Break
			EndIF
		EndIF
	EndIF

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Abandona o Processamento									   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( lAbortPrint )
		aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
		Break
	EndIF
	
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Para Leitura de Marcacoes de Acessos Nao Prossegue.	      Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( nAponta == 3 )
	   Break
	EndIF

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Log ao Inicio da Classificacao/Apontamento				   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( nTipo == 1 )
		cMsgLog := ( STR0112 + Dtoc(MsDate()) + ', as ' + Time() + '.' )	//'- Inicio da Classificacao em '
		aAdd(aLogFile, cMsgLog )
	ElseIF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) )
		cMsgLog := ( STR0114 + Dtoc(MsDate()) + ', as ' + Time() + '.' )	//'- Inicio da Classificacao/Apontamento em '
		aAdd(aLogFile, cMsgLog )
	EndIF

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё >>  		Classifica┤└o e/ou Apontamento                	<< Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( lWorkFlow )
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Enviando Mensagens para o Console do Server                 			Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		ConOut("")
		ConOut( cMsgLog )
		ConOut("")
	EndIF

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Inicializa as Ordens para a Classifica┤└o/Apontamento        Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	SP8->( dbSetOrder( RetOrdem( "SP8" , "P8_FILIAL+P8_MAT+DTOS(P8_DATA)+STR(P8_HORA,5,2)" ) ) )	//-- Marca┤■es
	SPF->( dbSetOrder( RetOrdem( "SPF" , "PF_FILIAL+PF_MAT+DtoS(PF_DATA)" ) ) )						//-- Altera┤■es de Turno

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Seleciona Informacoes dos Funcionarios                       Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !SelectSra()
		Break
	EndIF

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Atualiza Mensagem da Segunda Barra de Gauge        		   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lWorkFlow )
		IF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) )
			IncProcG2( STR0090 , .F. )	//'Apontando...'
		Else
			IncProcG2( STR0091 , .F. )	//'Classificando...'
		EndIF
	EndIF	

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Reinicializa cFilOld										   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	cFilOld := "__cFilOld__"

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Processa o Apontamento de Marcacoes/Refeicoes                Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	While SRA->(;
					!Eof();
					.and.;
					( ( cFilTnoSRA := ( RA_FILIAL + RA_TNOTRAB ) ) >= cFilTnoDe );
					.and.;
		            ( cFilTnoSRA <= cFilTnoAte );
		        )
	
 		IF !( lSraQryOpened )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Consiste filtro do intervalo De / Ate                        Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF SRA->( !Eval( bSraScope ) )
				SRA->( dbSkip() )
				Loop
 			EndIF
 		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Aborta o processamento caso seja pressionado Alt + A         Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lAbortPrint )
			aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + STR0059 + Time() + ' ...') // '- Cancelado pelo Operador em '###', as '
			Break
		EndIF

		If !( SRA->RA_FILIAL == cFilAtu ) // Verifica o periodo de apontamento da filial 
			GetPonMesDat( @dPerApoI , @dPerApoF , SRA->RA_FILIAL )			
			lContinua	:=  ( dPerApoI <= dPerAte )
			cFilAtu	:=	SRA->RA_FILIAL
		EndIf

		If ( lContinua )
			If !( lMultThread )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Efetua a Classificacao e o Apontamento das Marcacoes        Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !Ponm010Aponta( .T. )
					Break
				EndIF
			Else
				aAdd(aMultSRA, {SRA->RA_FILIAL, SRA->RA_MAT} )
			EndIf
		EndIf

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Seleciona pr╒ximo funcion═rio                               Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		SRA->( dbSkip() )

	End While
	
	If lMultThread
		Pnm010MultProc(aMultSRA)
	EndIf
    
/*
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Exclui fisicamente os registros deletados na SPC             Ё  
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	MsgRun(OemToAnsi(STR0158),OemToAnsi(STR0058),{|| Chk_Pack( "SPC" , -1 , 1 ) } ) //"Preparando arquivo de apontamentos"###"Aguarde..."
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Apura a Duracao da Classificacao/Apontamento                Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	cDurApoClas := RemainingTime( NIL , nCountTime , .F. )

Recover

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё >>				Se Leitura ou Ambos			  			<< Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( nTipo == 1 ) .or. ( nTipo == 3 ) )
		If !lPort1510 //--Se portaria inativa, fecha temporario
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Fecha e Exclui os Arquivos Temporarios					  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			CloseTxtAlias( cTxtAlias , cArqDbf , aArqInd , lCpyT2Srv , cArqSrv , cArquivo )
		EndIf
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Gera o Log de Final de Leitura e Calcula o Tempo            Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( cDurLeitura == "00:00:00" )
			cDurLeitura := FinalLeitura( @aLogFile , nLidas , nGravadas , lWorkFlow )
			++nCountTime
		EndIF
	EndIF
	
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Apura a Duracao da Classificacao/Apontamento                Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	cDurApoClas := RemainingTime( NIL , nCountTime , .F. )

End Sequence

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Fecha as Querys e Restaura os Padros                        Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( lSp8QryOpened )
	IF ( ( Select( cQrySp8Alias ) > 0 ) .and. !( cQrySp8Alias == cAliasSP8 ) )
		( cQrySp8Alias )->( dbCloseArea() )
		dbSelectArea( "SP8" )
	EndIF
EndIF
IF ( lSraQryOpened )
	SRA->( dbCloseArea() )
	ChkFile( "SRA" )
EndIF

lSraQryOpened := .F.

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Log ao Final da Classificacao/Apontamento                             Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( nTipo == 1 )
	cMsgLog := ( STR0113 + Dtoc(MsDate()) + ', as ' + Time() + '.' )	//'- Final da Classificacao em '
	aAdd( aLogFile , cMsgLog )
ElseIF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) )
	cMsgLog := ( STR0115 + Dtoc(MsDate()) + ', as ' + Time() + '.' )	//'- Final da Classificacao/Apontamento em '
	aAdd( aLogFile , cMsgLog )
EndIF
IF ( lWorkFlow )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Enviando Mensagens para o Console do Server                 			Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	ConOut("")
	ConOut( cMsgLog )
	ConOut("")
EndIF

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Gera Log de Ocorrencias                                     Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
aAdd(aLogFile, STR0052 + Dtoc(MsDate()) + ", as " + Time() + ".")								// '- Final da Leitura/Apontamento em '
aAdd(aLogFile, "- " + STR0100 + ": " + RemainingTime( cTimeIni , GetFirstRemaining() , .F. ) )	// 'Decorridos'
IF ( ( nTipo == 1 ) .or. ( nTipo == 3 ) )
	aAdd(aLogFile , STR0105 + " " + cDurLeitura )								// '- Tempo de Leitura:'
	aAdd(aLogFile , STR0109 + MediumTime( cDurLeitura , nLidas , .T. ) )		// '- Tempo medio de Leitura: '
EndIF
IF ( nTipo == 1 )
	aAdd(aLogFile, STR0106 + " " + cDurApoClas )								// '- Tempo de Classificacao:'
	aAdd(aLogFile , STR0111 + MediumTime( cDurApoClas , nFuncProc , .T. ) )		// '- Tempo medio de Classificacao: '
ElseIF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) )
	aAdd(aLogFile, STR0107 + " " + cDurApoClas )								// '- Tempo de Classificacao/Apontamento:'
	aAdd(aLogFile , STR0110 + MediumTime( cDurApoClas , nFuncProc , .T. ) )		// '- Tempo medio Classificacao/Apontamento: '
EndIF
cMsgLog := ( STR0078 + StrZero( nFuncProc , 10 ) + "." )
aAdd( aLogFile , cMsgLog )														// '- Numero de Funcionarios Processados: '

//-- Forca quebra de pagina pelo 'estouro' de linhas
IF !Empty( aMarcNoGer )    
	aAdd( aLogFile , " "	 )
	aAdd( aLogFile , " "	 )
	aAdd( aLogFile , " "	 )
	aAdd( aLogFile , " "	 )
Endif

IF ( lWorkFlow )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Enviando Mensagens para o Console do Server                 			Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	ConOut("")
	ConOut( cMsgLog )
	ConOut("")
EndIF

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Carrega o Titulo das Ocorrencias do Log                     Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
aLogTitle[1] := STR0062	// 'OCORRENCIAS DURANTE A LEITURA/APONTAMENTO'
aLogTitle[2] := STR0065 // 'CRACHAS/PIS NAO CADASTRADOS'
aLogTitle[3] := STR0063 // 'CRACHAS DE VISITANTES' 

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Carrega em aLogs os Logs de Ocorrencia                      Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
aLogs[1] := aClone( aLogFile	)
aLogs[2] := aClone( aSemCracha	)
aLogs[3] := aClone( aVisitante	)

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Redefine o Array aSemCracha 								  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
aSemCracha := {}
IF ( ( nCount := Len( aLogs[2] ) ) > 0 )
	aAdd( aSemCracha , STR0064 ) // '- No. Cracha/PIS   No. de Marcacoes Encontradas'
	aAdd( aSemCracha , "" )
	For nX := 1 To nCount
		aAdd( aSemCracha , Left( aLogs[ 2 , nX , 1 ] + cSpPIS , nLenPis ) + " - " + StrZero( aLogs[ 2 , nX , 2 ] , 5 ) )
	Next nX
EndIF	
aLogs[2] := aClone( aSemCracha )

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Redefine o Array aVisitante				  				  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
aVisitante := {}
IF ( ( nCount := Len( aLogs[3] ) ) > 0 )
	aAdd( aVisitante , STR0064 ) // '- No. Cracha/PIS   No. de Marcacoes Encontradas'
	aAdd( aVisitante , "" )
	For nX := 1 To nCount
		aAdd( aVisitante , Left( aLogs[ 3 , nX , 1 ] + cSpCracha , nLenCracha ) + " - " + StrZero( aLogs[ 3 , nX , 2 ] , 5 ) )
	Next nX
EndIF	
aLogs[3] := aClone( aVisitante )


/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Carrega InformaГУes sobre marcaГУes nЦo geradas no Log de Ocorrencia   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF !Empty( aMarcNoGer )    
	   
   AADD(aLogTitle, STR0137 ) // 'MarcaГУes NЦo Geradas' 
   AADD(aLogs, aClone(aMarcNoGer)) 
   
   	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Redefine o Array aMarcNoGer 								  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	aMarcNoGer := {}
	IF ( ( nCount := Len( aLogs[Len(aLogs)] ) ) > 0 )
		AADD(aMarcNoGer, PADR(STR0138,10) + SPACE(1) + PADR(STR0139,90) + SPACE(1) +  STR0140 ) // //' Data     MarcaГУes                                        ObservaГЦo' 

	  	For nLoop := 1 To nCount     
	  	    nCount2		:=Len(aLogs[Len(aLogs), nLoop, 2 ] )
	  	    cMat		:=aLogs[Len(aLogs), nLoop, 1 ]
   		    aAdd( aMarcNoGer , __PrtThinLine() ) 
	  	    aAdd( aMarcNoGer , cMat ) 
   		    aAdd( aMarcNoGer , __PrtThinLine() ) 
	  		For nLoop2:= 1 To nCount2
			   	//-- Corre todas as marcacoes do dia 		
			   	dData	:= PADR(Dtoc(aLogs[Len(aLogs), nLoop, 2, nLoop2, 1 ]),10) //Data
		 	   	cMsg 	:= STR0141 											//"MarcaГУpes em quantidade Мmpar"	
		   		cMarc	:= ""
				For nX := 1 TO Len( aLogs[ Len(aLogs), nLoop, 2, nLoop2, 2] )     //Array das Marcacoes
					If Len(cMarc) > 81 
					   IF "IMPAR"$ UPPER(aLogs[Len(aLogs), nLoop, 2, nLoop2,3 ])  //Tipo de Ocorrencia ('Impar') 
				  		  aAdd( aMarcNoGer , dData  + SPACE(1) +  PADR(cMarc, 90) )
			  			  dData 	:= Space(10)
						  cMarc	:= ""
					   ENDIF
					Endif		                              
	    		
	    			cFlag:=  If( aLogs[ Len(aLogs), nLoop,  2, nLoop2, 2, nX, 4 ] <> "A", Space(3), "[A]" )
	    			cMarc+= StrTran(StrZero(aLogs[ Len(aLogs), nLoop,  2, nLoop2, 2, nX, 2 ],5,2),'.',':') + cFlag + Space(1)
	    			
				Next nX    
				IF "IMPAR"$ UPPER(aLogs[Len(aLogs), nLoop,  2, nLoop2, 3 ]) 
					aAdd( aMarcNoGer , dData + SPACE(1) +  PADR(cMarc, 90) + SPACE(1) + cMsg ) // "MarcaГУpes em quantidade Мmpar"	
				ENDIF	
			Next nLoop2
		Next nLoop
	EndIF	
	aLogs[ Len(aLogs) ] := aClone( aMarcNoGer )
		
Endif

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Gera e Mostra o Log 										  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
If !lWorkFlow
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Gera e Mostra o Log 										  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	cLogFile := fMakeLog(	aLogs																,;	//Array que contem os Detalhes de Ocorrencia de Log
							aLogTitle															,;	//Array que contem os Titulos de Acordo com as Ocorrencias
							"PNM010"															,;	//Pergunte a Ser Listado
							.T.																	,;	//Se Havera "Display" de Tela
							IF( lProcFilial , CriaTrab( NIL , .F. ) , Nil )					,;	//Nome Alternativo do Log
							NIL																	,;	//Titulo Alternativo do Log
							"G"																	,;	//Tamanho Vertical do Relatorio de Log ("P","M","G")
							"L"																	,;	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
							NIL																	,;	//Array com a Mesma Estrutura do aReturn
							NIL 						 										;	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
						 )
Endif
		
/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Ponto de Entrada ao Final do Processo						  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( lPonaPo8Block )
	ExecBlock( "PONAPO8" , .F. , .F. , { aAbreArqRel , cLogFile } )
EndIF

aRegsRARFE := Nil

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Restaura os Dados de Entrada         						  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
RestArea( aAreaSP0 )
RestArea( aAreaSP2 )
RestArea( aAreaSP8 )
RestArea( aAreaSPE )
RestArea( aAreaSRA )

Return( NIL )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁCloseTxtAliasЁ Autor ЁMarinaldo de Jesus   Ё Data Ё22/01/2003Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁFecha a Area e Exclui os Arquivos Temporarios utilizados   noЁ
Ё          Ёprocesso de Leitura das Marcacoes							 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function CloseTxtAlias( cTxtAlias , cArqDbf , aArqInd , lCpyT2Srv , cArqSrv , cArquivo )

Local nLoop
Local nLoops
Local cPonArq := If( !Empty( SuperGetMv("MV_POARQ",.F.,"N") ), SuperGetMv("MV_POARQ",.F.,"N"), "2" )

IF ( !Empty( cTxtAlias ) .and. ( Select( cTxtAlias ) > 0 ) )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Fecha o Arquivo atualmente aberto 						  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	TxtAliasClose( cTxtAlias )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Exclui os Arquivos Temporarios 							  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( cTxtAlias == "__TMPRELOG" )
		fErase( cArqDbf )
		nLoops := Len( aArqInd )
		For nLoop := 1 To nLoops
			fErase( aArqInd[ nLoop ] )
		Next nLoop	
	EndIF
EndIF
	
/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁcPonArq - indica que sС copia o arquivo para o StartPath caso Ё
Ёo parametro MV_POARQ esteja com valor NцO					   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
If (cPonArq != "1")
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Se copiou para o server, Exclui                           			 Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( ( lCpyT2Srv ) .and. !Empty( cArqSrv ) )
		IF !( Upper( AllTrim( cArquivo ) ) == Upper( AllTrim( cArqSrv ) ) )
			fErase( cArqSrv )
		EndIF	
	EndIF
EndIf

Return( NIL )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁFinalLeitura Ё Autor ЁMarinaldo de Jesus   Ё Data Ё22/01/2003Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁGera Log do Final da Leitura e Retorna o Tempo de ProcessamenЁ
Ё          Ёto															 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function FinalLeitura( aLogFile , nLidas , nGravadas , lWorkFlow )

Local cDurLeitura	:= "00:00:00"
Local cMsgLog		:= ""

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Adiciona ao Log o Final do Processo de Leitura e o Numero deЁ
Ё Marcacoes Lidas											  Ё	
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
cMsgLog := ( STR0084  + Dtoc(MsDate()) + ', as ' + Time() + '.' )	// '- Final da Leitura em '
aAdd( aLogFile , cMsgLog )
IF ( lWorkFlow )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Enviando Mensagens para o Console do Server                 			Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	ConOut("")
	ConOut( cMsgLog )
	ConOut("")
EndIF
cMsgLog := ( STR0067  + StrZero( nLidas	, 10 ) + '.' )			// '- Numero de Marcacoes Lidas: '
aAdd( aLogFile , cMsgLog )
IF ( lWorkFlow )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Enviando Mensagens para o Console do Server                 			Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	ConOut("")
	ConOut( cMsgLog )
	ConOut("")
EndIF
cMsgLog := ( STR0060  + StrZero( nGravadas , 10 ) + '.' )			// '- Numero de Marcacoes Gravadas: '
aAdd( aLogFile , cMsgLog ) 
IF ( lWorkFlow )
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Enviando Mensagens para o Console do Server                 			Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	ConOut("")
	ConOut( cMsgLog )
	ConOut("")
EndIF
	
/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Guarda o Tempo Final da Leitura							  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
cDurLeitura := RemainingTime( NIL , GetFirstRemaining() , .F. )

Return( cDurLeitura )

/*/
зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o	   ЁPonm010RefЁ Autor ЁEquipe Advanced RH     Ё Data Ё06/03/1996Ё
цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o Ё Grava as marca┤■es do refeit╒rio.						  	Ё
цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso  	   Ё PONM010													Ё
юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function Ponm010Ref(	cCodRel		,;	//Codigo do Relogio
							cFil		,;	//Filial do Funcionario
							cMatricula	,;	//Matricula do Funcionario
							dData		,;	//Data da Marcacao
							nHorario	,;	//Horario da Marcacao
							cCusto		,;	//Centro de Custo da Marcacao
							cTipDesp	,;	//Tipo do Parametro Despreza Marcacao
							nDespRef	,;	//Quantidade/Minutos a Serem Desprezadas
							nGravadas	 ;	//Quantidade de Marcacoes Gravadas
						 )

Local cSvFilAnt	:= cFilAnt
Local cSeek		:= ""
Local cKey		:= ""
Local lMin		:= .F.
Local lGrava	:= .T.
Local nRefs		:= 1

DEFAULT nGravadas	:= 0

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁSe Existir o Parametro MV_DESPREF verifica quais marcacoes  deЁ
Ёverao ser Desprezadas	- By Naldo							   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( !Empty(cTipDesp) .and. cTipDesp $ "N_M" )
	IF ( lMin  := ( cTipDesp == "M" ) )
		nDespRef	:= __Hrs2Min( nDespRef )
		cSeek		:= ( cFil + cMatricula + Dtos(dData) )
	Else
		cSeek		:= ( cFil + cMatricula + Dtos(dData) + Str(nHorario,5,2) )
	EndIF
	/*
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁDescricao: Ponto de Entrada antes da gravacao padrao da refei-Ё
	Ёcao. Se for retornado .T. processa a gravacao padrao caso     Ё
	Ёcontrario nao executa a gravacao.							   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	If lPnm010R2Block 
	   	IF ( ValType( uRetBlock := ExecBlock("PNM010R2",.F.,.F.,;
		   	{	 cCodRel	,;	//Codigo do Relogio
				 cFil		,;	//Filial do Funcionario
				 cMatricula	,;	//Matricula do Funcionario
				 dData		,;	//Data da Marcacao
				 nHorario	,;	//Horario da Marcacao
				 cCusto		,;	//Centro de Custo da Marcacao
				 cTipDesp	,;	//Tipo do Parametro Despreza Marcacao
				 nDespRef	;	//Quantidade/Minutos a Serem Desprezadas
		   })  ) == "L" )
	   	   lGrava:= uRetBlock
	    Else
		    lGrava:= .F.
	    Endif
	Else
		IF SP5->( MsSeek( cSeek , .F. ) )
			cKey := ( cFil + cMatricula + Dtos(dData) )
			While SP5->( !Eof() .and. ( P5_FILIAL + P5_MAT + Dtos(P5_DATA) == cKey ) ;
							    .and. IF(lMin,lMin,P5_HORA == nHorario ) )
			
				IF ( !( lMin ) .and. ( ( ++nRefs ) > nDespRef ) )
					lGrava := .F.
				ElseIF ( ( lMin ) .and. ( __Hrs2Min( SP5->( DataHora2Val(P5_DATA,P5_HORA,dData,nHorario) ) ) <= nDespRef ) )
					lGrava := .F.
				EndIF
				IF !( lGrava )
					Exit
				EndIF
				SP5->( dbSkip() )
			End While
		EndIF
	Endif	
EndIF

IF ( lGrava )
    //-- Troca Filial para Integridade
    cFilAnt	:= IF( !Empty( cFil ) , cFil , cFilAnt )
	IF RecLock( "SP5" , .T. , .T. )
		SP5->P5_FILIAL	:= cFil
		SP5->P5_MAT		:= cMatricula
		SP5->P5_DATA	:= dData
		SP5->P5_HORA	:= nHorario
		SP5->P5_RELOGIO := cCodRel
		SP5->P5_CC		:= cCusto
		SP5->P5_FLAG	:= "E"
		SP5->( MsUnlock() )
	EndIF	
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁIncrementa o contador de Marcacoes Gravadas				   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	++nGravadas
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁPonto de Entrada Apos a Gravacao de Um novo Registro de  RefeiЁ
	Ёcao - By Naldo												   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( lPonapo7Block )
		ExecBlock( "PONAPO7" , .F. , .F. , SP5->( Recno() ) )
	EndIF
EndIF

//-- Restaura valor original da Filial de Entrada
cFilAnt	:=	cSvFilAnt

Return( NIL )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁfChkPer   Ё Autor ЁEquipe Advanced RH     Ё Data Ё05/12/1998Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁValida o Periodo de acordo com o MV_PAPONTA				  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe	 ЁfChkPer( dPerDe , dPerAte )								  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso		 ЁPONM010	 												  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ/*/
Static Function fChkPer( dPerDe , dPerAte , cFil )

Local dPerIni	:= Ctod("//")
Local dPerFim	:= Ctod("//")
Local lRet		:= .T.

DEFAULT dPerDe	:= Ctod("//")
DEFAULT dPerAte	:= Ctod("//")

Begin Sequence
	IF !( lRet := !Empty( dPerDe ) )
		Break
	EndIF
	IF !( lRet := !Empty( dPerAte ) )
		Break
	EndIF
	IF !( lRet := !( dPerDe > dPerAte ) )
		Break
	EndIF
	IF !( lRet := GetPonMesDat( @dPerIni , @dPerFim , cFil ) )
		Break
	EndIF
	IF !( lRet := !( dPerAte < dPerIni ) )
		Break
	EndIF
	IF !( lRet := !( dPerDe >= dPerIni .and. dPerDe <= dPerFim .and. dPerAte > dPerFim ) )
		Break
	EndIF
End Sequence

Return( lRet )

/*/
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetNewResultЁ Autor ЁMarinaldo de Jesus    Ё Data Ё31/07/2001Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRemonta aResult Apenas com Marcacoes nao Alteradas e ja  AponЁ
Ё          Ёtadas														 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁGetNewResult(@aResult,aLastApo,aMarcacoes,aTabCalend)		 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁaResult		-> Array com os Resultados Dia a Dia			 Ё
Ё          ЁaLastApo	-> Array com os Resultados Dia a Dia Ja ApontadosЁ
Ё          ЁaMarcacoes	-> Array com as Marcacoes a Serem Apontadas      Ё
Ё          ЁaTabCalend 	-> Calendario de Marcacoes                       Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetNewResult(aResult,aLastApo,aMarcacoes,aTabCalend)

Local cOrdem	:= ""
Local nFornY	:= Len( aLastApo )
Local nOrdIni	:= Val( aTabCalend[ 01 , CALEND_POS_ORDEM ] )
Local nOrdFim	:= Val( aTabCalend[ Len( aTabCalend ) , CALEND_POS_ORDEM ] )
Local nPos		:= 0
Local nPos1		:= 0
Local nY		:= 0
Local nX		:= 0

IF ( nFornY > 0 )
	For nX := nOrdIni To nOrdFim
		cOrdem := StrZero( nX , 2 )
		IF aScan( aMarcacoes , { |x| x[AMARC_ORDEM] == cOrdem .and. x[AMARC_APONTA] != "S" } ) > 0 .or. ;
		   aScan( aMarcacoes , { |x| x[AMARC_ORDEM] == cOrdem } ) == 0
			Loop
		EndIF	
		IF ( nPos1 := aScan( aTabCalend , { |x|  x[ CALEND_POS_ORDEM ] == cOrdem .and. x[ CALEND_POS_TIPO_MARC ] == "1E" } ) ) > 0
			IF ( nPos := aScan( aLastApo , { |x| x[ 01 ] == aTabCalend[ nPos1 , CALEND_POS_DATA ] } ) ) > 0
				For nY := nPos To nFornY
					IF aLastApo[ nY , 01 ] == aTabCalend[ nPos1 , CALEND_POS_DATA ]
						fGeraRes(	@aResult						,; //01 -> Array com os Resultados do Dia
									aLastApo[ nY, 01 ]				,; //02 -> Data da Geracao
									aLastApo[ nY, 03 ]				,; //03 -> Numero de Horas Resultantes
									aLastApo[ nY, 02 ]				,; //04 -> Codigo do Evento
									aLastApo[ nY, 04 ]				,; //05 -> Centro de Custo a ser Gravado
									aLastApo[ nY, 05 ]				,; //06 -> Tipo de Marcacao
									.F.								,; //07 -> True para Acumular as Horas
									/*cPeriodo	*/					,; //08 -> Periodo de Apuracao
									/*nTole		*/					,; //09 -> Tolerancia
									/*cArred	*/					,; //10 -> Tipo de Arredondamento a Ser Utilizado
									/*lSubstitui*/					,; //11 -> Substitui a(s) Hora(s) Existente(s)
									/*cFuncao	*/					,; //12 -> Funcao  
				  					/*cDepto	*/					,; //13 -> Depto para gravacao
									/*cPosto	*/					,; //14 -> Posto para gravacao
									/*cProcesso	*/					,; //15 -> Periodo para Gravacao
									/*cRoteiro	*/					,; //16 -> Processo para Gravacao
									/*cPerApo	*/					,; //17 -> Periodo para Gravacao
									/*cNumPagto	*/ 					,; //18 -> NumPagto para Gravacao
									aLastApo[ nY, ARESULT_TURNO  ]	,; //19 -> Turno de Trabalho
									aLastApo[ nY, ARESULT_SEMANA ]	,; //20 -> Semana/Sequencia do Turno
									aLastApo[ nY, ARESULT_TIPOHE ]	,; //21 -> Tipo de Hora Extra
									aLastApo[ nY, ARESULT_PERCENT]	;  //22 -> Percentual de Valorizacao
								 ) 					
					Else
						Exit
					EndIF
				Next nY
			EndIF
		EndIF
	Next nX
EndIF

Return( NIL )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetMrBySra   Ё Autor ЁMarinaldo de Jesus   Ё Data Ё07/09/2004Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem as marcacoes dos Funcionarios							 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetMrBySra()

Local cSvFilAnt		:= cFilAnt
Local nDespMin		:= GetDespMin()

Local aArea			:= GetArea()
Local aLastMarca
Local aMarcacoes
Local aNewMarca
Local aProvCrachas
Local aCrachas
Local aGetArea 		:= {}
Local aFuncs	    := {}

Local cMarcFer
Local cTipAfas
Local cKeyAux
Local cMvDespRef
Local cMvDespVis
Local cNumRep
Local cEmpOrg
Local cDhOrg
Local cIdOrg
Local cSpaceMotVrg := If(lPort1510,Space( GetSx3Cache( "P8_MOTIVRG" , "X3_TAMANHO" ) ),Nil)
Local cMotivo	   := If(lPort1510,fInitMotivo( xFilial("RFD"), "1" , "3" ),Nil)
Local cPerDe      := DtoS(dPerDe - nDiasExtA)
Local cPerAte     := DtoS(dPerAte + nDiasExtP)

Local dIniAfas
Local dFimAfas
Local dIniGet
Local dFimGet

Local lDespMin		:= ( nDespMin != 0 )//com o parametro igual o zero, nao havera desprezo de marcacoes
Local lIntMen    
Local lGetMarcAuto	:= .F.
Local lRfeQryOpened := .F.

Local nLoop
Local nLoops
Local nSeqLoop
Local nCracha
Local nCrachas
Local nDespRef
Local nTab
Local nRecQry
Local nX
Local nY

Static nSerIni
Static nSerFim

Local ATotCracha		:= {}
Local cQuery	 		:= ""
Local cSvQuery			:= ""
Local cSvCracha			:= ""
Local cSvDat			:= ""
Local lChangeQry		:= .T.
Local nField			:= 0
Local cPrefixo
Local cRfeRetSqlName

If !lPn010Auto
   	If lPort1510
	   	cPrefixo			:= ( PrefixoCpo( cAliasRFE ) + "_" )
		cRfeRetSqlName	    := InitSqlName( cAliasRfe )
		DEFAULT aRfeFields	:= ( cAliasRfe )->( dbStruct() ) 
		DEFAULT nRfeFields 	:= Len( aRfeFields )
		cQryRfeAlias := ( "__Q" + cAliasRfe + "QRY" )
	EndIf
Endif

Private lREP := .F.

If Type("lPn010Auto") == "U"
	Private lPn010Auto := .F.
Endif

If lPort1510
	lREP := !Empty(SP0->P0_REP) //.And. SP0->P0_NOVO == "1"
EndIf

Begin Sequence

	SPE->( dbSetOrder( RetOrdem( "SPE" , "PE_FILIAL+PE_MAT" ) ) )
	SPF->( dbSetOrder( RetOrdem( "SPF" , "PF_FILIAL+PF_MAT+DtoS(PF_DATA)" ) ) )
	SP8->( dbSetOrder( RetOrdem( "SP8" , "P8_FILIAL+P8_MAT+DTOS(P8_DATA)+STR(P8_HORA,5,2)" ) ) )

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Seleciona Informacoes dos Funcionarios                       Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	If !lPn010Auto
		IF !SelectSra()
			Break
		EndIF
	Endif
	
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Inicializo aMarcacoes										   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	aMarcacoes := Array( 01 , Array( ELEMENTOS_AMARC ) )

	If !lPn010Auto
		cCondSRA := "( ( cFilTnoSRA := ( RA_FILIAL + RA_TNOTRAB ) ) >= cFilTnoDe ) .and. ( cFilTnoSRA <= cFilTnoAte )
	Else
		cCondSRA := "( ( cFilFunSRA := ( RA_FILIAL + RA_MAT ) ) >= cFunMat ) .and. ( cFilFunSRA <= cFunMat )	
	Endif
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Processa o Apontamento de Marcacoes/Refeicoes                Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	While SRA->(;
					!Eof();
					.and.;
                    &(cCondSRA) ;
		        )

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Obtenho Filial e Matricula do Funcionario                    Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cFilOld 	:= ""
		cFilSRA 	:= SRA->RA_FILIAL
		cMatricula	:= SRA->RA_MAT

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Abandona o Processamento									   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lAbortPrint )
			aAdd( aLogFile , STR0028 + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
			Break
		EndIF

		If !lPn010Auto
	 		IF !( lSraQryOpened )
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Consiste filtro do intervalo De / Ate                        Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF SRA->( !Eval( bSraScope ) )
					SRA->( dbSkip() )
					Loop
	 			EndIF
	 		EndIF
			
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Incrementa a Regua de Processamento                          Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF !( lWorkFlow )
				//'Lidas...: '
				IncPrcG2Time( STR0092 , nSraLstRec , cTimeIni , .F. , nCountTime , nIncPercG2 )
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Consiste controle de acessos e filiais validas               Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF SRA->( !( cFilSRA $ fValidFil() ) .or. !Eval( bAcessaSRA ) )
					SRA->( dbSkip() )
					Loop
				EndIF
			Else
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё So processa para a Filial Corrente                           Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lProcFilial )
					IF ( cFilSRA <> cFilProc )
						SRA->( dbSkip() )
						Loop             
					Endif	
				EndIF
			EndIF
	
		Endif
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica o Periodo de Apontamento                           Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
        IF !( cFilSRA == cFilOld )
        	cFilOld := cFilSRA  
       		IF !( CheckPonMes( @dPerIni , @dPerFim , .F. , .T. , ( !( lWorkFlow ) .and. !( lChkPonMesAnt ) .and. !(lMultThread) .And. !(lPn010Auto) ) , cFilOld ) )
				lChkPonMesAnt := .F.
				aAdd( aLogFile , STR0006 ) 					// '- O Periodo Informado nos Parametros e invalido. Informe um Periodo Valido'
				aAdd( aLogFile , STR0008 ) 					// 'ou'
				aAdd( aLogFile , STR0002 + " " + cFilOld )	// '- Nao Foi Encontrado periodo de Apontamento para a Filial: '
				aAdd( aLogFile , STR0007 ) 					// '- A Leitura/Apontamento nao puderam ser concluidos. Favor Cadastrar o Periodo'
				IF !( lWorkFlow )
					lAbortPrint := .T.
					If lRfeQryOpened
						(cQryRfeAlias)-> (dbCloseArea())
						RestArea( aGetArea )
					EndIf
					Break
				EndIF	
			Else
				lChkPonMesAnt := .T.
			EndIF                   
			
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Seta o Periodo conforme Pergunte             				  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			/*
			dPerDe 	  := IF( lWorkFlow .and. lUserDefParam , mv_par13 , IF( !lWorkFlow , mv_par13 , dPerIni	) )																												//Periodo De
			dPerAte	  := IF( lWorkFlow .and. lUserDefParam , IF( lLimitaDataFim , Min( dDataBase , mv_par14 ) , mv_par14 )  , IF( !lWorkFlow , mv_par14 , IF( lLimitaDataFim , Min( dDataBase , dPerFim ) , dPerFim ) ) )	//Periodo Ate
			*/
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica se o Periodo eh Valido              				  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF !fChkPer( dPerDe , dPerAte , cFilOld )
				aAdd( aLogFile , STR0006 ) // '- O Periodo Informado nos Parametros e invalido. Informe um Periodo Valido'
				IF !( lWorkFlow )
					lAbortPrint := .T.
					Break
				EndIF
			EndIF
			nSerIni := Round( __fDhtoNS( Max( dPerIni , dPerDe  ) - nDiasExtA, 00.00 )  , 5 )
			nSerFim := Round( __fDhtoNS( Min( dPerFim , dPerAte ) + nDiasExtP, 23.59 )  , 5 )   
		    			
			dIniGet	:= ( Max( dPerIni , dPerDe  ) - 8 )
			dFimGet := ( Min( dPerFim , dPerAte ) + 8 )

			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Obtem parametro se le marcacoes funcionarios em ferias	  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cMarcFer 	:= SuperGetMv("MV_MARCFER",,"N",cFilSRA)    
			
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica se Devera Carregar as Marcacoes Automaticas      emЁ
			Ё GetMarcacoes												  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			lGetMarcAuto := ( SuperGetMv( "MV_GETMAUT" , NIL , "S" , cFilSRA ) == "S" )
		EndIF	

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Inicializa os Arrays de Marcacoes Anteriores e Novas		  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		aNewMarca	:= {}
		aLastMarca	:= {} 
		aTabCalend	:= {}

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Carrega as Marcacoes Anteriores do Funcionario			  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !GetMarcacoes(	@aLastMarca 		,;	//01 -> Marcacoes dos Funcionarios
							@aTabCalend			,;	//02 -> Calendario de Marcacoes
							NIL					,;	//03 -> Tabela Padrao
							NIL					,;	//04 -> Turnos de Trabalho
							dIniGet				,;	//05 -> Periodo Inicial
							dFimGet				,;	//06 -> Periodo Final
							cFilSRA				,;	//07 -> Filial
							cMatricula			,;	//08 -> Matricula
							NIL					,;	//09 -> Turno
							NIL					,;	//10 -> Sequencia de Turno
							NIL					,;	//11 -> Centro de Custo
							NIL					,;	//12 -> Alias para Carga das Marcacoes
							NIL					,;	//13 -> Se carrega Recno em aMarcacoes
							NIL					,;	//14 -> Se considera Apenas Ordenadas
							NIL					,;  //15 -> Verifica as Folgas Automaticas
							NIL					,;  //16 -> Se Grava Evento de Folga Mes Anterior
							NIL					,;	//17 -> Se Carrega as Marcacoes Automaticas
							NIL					,;	//18 -> Registros de Marcacoes Automaticas que deverao ser Deletados
							NIL					,;	//19 -> Bloco para avaliar as Marcacoes Automaticas que deverao ser Desprezadas
							.F.					,;	//20 -> Se Considera o Periodo de Apontamento das Marcacoes
							.F.					 ;	//21 -> Se Efetua o Sincronismo dos Horarios na Criacao do Calendario
					 	)
			aAdd(aLogFile, STR0118  + AllTrim(SRA->RA_TNOTRAB) + '.')													// '- Nao Foi Possivel Carregar as Marcacoes do Funcionario'
			SRA->( aAdd(aLogFile, STR0043  + AllTrim(SRA->RA_MAT) + ' - ' + AllTrim(SRA->RA_NOME) + STR0044 ) )			// '  As marca┤■es do funcionario '###' nao'
			aAdd(aLogFile, STR0119 )  
			SRA->( dbSkip() )
			Loop
		EndIF
        
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Processo para o Periodo Selecionado nos Parametos            Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		dData		:= ( __fNStoDH( nSerIni , "D" ) - 1 )
		nLoops		:= ( nSerFim - nSerIni )
		aProvCrachas:= GetProv(__fNStoDH( nSerIni , "D" ), __fNStoDH( nSerFim , "D" )) 
	     
		// Se nao for via ExecAuto
		If !lPn010Auto

			//Se a portria estiver ativa e for TOP, cria query da RFE
			If lPort1510 .and. TcSrvType() != "AS/400" 
				//Monta array com todos os crachas do periodo
				ATotCracha := {}
				For nLoop := 0 To nLoops
					++dData
		
				    IF  ( cMarcFer == "N" )
				   		IF ( nTab := aScan(aTabCalend, {|x| x[1] == dData .and. x[4] == '1E' }) ) > 0.00
							IF ( aTabCalend[ nTab , CALEND_POS_AFAST ] )  .AND. 	( aTabCalend[	nTab	,	CALEND_POS_TIP_AFAST		] == "F" )
								Loop
							EndIF
						EndIF
					EndIF
					
					cData := Dtos( dData )
		
					aCrachas	:= GetCracha( dData, aProvCrachas )
					nCrachas	:= Len( aCrachas )
					For nX := 1 To nCrachas
						aAdd(ATotCracha, {cData,aCrachas[nX]} )
					Next nX
				Next nLoop
				
				aGetArea	:= GetArea()
				nCrachas := Len(aTotCracha)
				
				If !(nCrachas > 0 )
					SRA->( dbSkip() )
					Loop
				EndIf
				
				If lRep
					( cTxtAlias )->(dbSetOrder(RetOrder("RFE","RFE_PIS+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)")))
				Else
					( cTxtAlias )->(dbSetOrder(RetOrder("RFE","RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)")))
				EndIf								
	
				cQuery := "SELECT "
		  		For nField := 1 To nRfeFields
					cQuery += aRfeFields[ nField , 01 ] + ", "
				Next nField
				cQuery += "R_E_C_N_O_ RECNO  "
				
				cQuery := SubStr( cQuery , 1 , Len( cQuery ) - 2 )
				
				cQuery += ( " FROM " + cRfeRetSqlName + " " + cAliasRFE )
				cQuery += ( " WHERE ( " )
				For nY := 1 to nCrachas
					cQuery += ( cAliasRFE + "." + cPrefixo )
					If !lRep
						cQuery += ( "CRACHA='"+aTotCracha[nY,2]+"'" )
					Else
						cQuery += ( "PIS='"+aTotCracha[nY,2]+"'" )
					EndIf
					cQuery += ( " AND " )
					cQuery += ( cAliasRFE + "." + cPrefixo )
					cQuery += ( "DATA='"+aTotCracha[nY,1]+"'" )
					If nY < nCrachas
						cQuery += ( " OR " )						
					EndIf
				Next nY
	
				cQuery += ( " ) AND ( " ) 
			
				cQuery += ( cAliasRFE + "." + cPrefixo )
				cQuery += ( "DATA>='"+cPerDe+"'" )
				cQuery += ( " AND " )
				cQuery += ( cAliasRFE + "." + cPrefixo )
				cQuery += ( "DATA<='"+cPerAte+"'" )
	
				cQuery += ( " ) AND ( " ) 
			
				cQuery += ( cAliasRFE + "." + cPrefixo )
				cQuery += ( "FLAG='0'" )
				cQuery += ( " OR " )
				cQuery += ( cAliasRFE + "." + cPrefixo )
				cQuery += ( "NATU='3'" )				
				
				cQuery += ( " ) AND " )
				
				cQuery += ( cAliasRFE + "." + cPrefixo )
				cQuery += ( "RELOGI='"+cRelogio+"'" )
				cQuery += ( " AND " )				 				
				
				cQuery += ( cAliasRFE + ".D_E_L_E_T_=' ' " )
				cQuery += ( "ORDER BY " + SqlOrder( (cAliasRFE)->( IndexKey() ) ) )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Salva Query Atual Para Posterior Remontagem                 Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cSvQuery	:= cQuery
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Salva Cracha e Data Para Posterior remontagem   da Query	  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	   			cSvCracha	:= cCracha
	 			cSvDat		:= cData
				
				cQuery := ChangeQuery( cQuery )
				
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryRfeAlias, .F., .T.)
				
				For nField := 1 To nRfeFields
					IF !( aRfeFields[ nField , 02 ] == "C" )
						TcSetField(cQryRfeAlias,aRfeFields[nField,01],aRfeFields[nField,02],aRfeFields[nField,03],aRfeFields[nField,04])
					EndIF
				Next nField    
				
				lRfeQryOpened := .T.
				
				//Fixa nLoops e nCrachas para fazer apenas uma vez os FOR abaixo
				nLoops := 0
				nCrachas := 1
			EndIf
		     
			For nLoop := 0 To nLoops
	
				//Se nao montou query
				If !(lRfeQryOpened)  .And. !lPn010Auto
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Obtem a Data para Pesquisa                                   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					++dData
	
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Consiste Afastamento do funcionario                          Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				    IF  ( cMarcFer == "N" )
				   		IF ( nTab := aScan(aTabCalend, {|x| x[1] == dData .and. x[4] == '1E' }) ) > 0.00
							IF ( aTabCalend[ nTab , CALEND_POS_AFAST ] )  .AND. 	( aTabCalend[	nTab	,	CALEND_POS_TIP_AFAST		] == "F" )
								Loop
							EndIF
						EndIF
					EndIF
					
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					ЁTransforma a Data em String para Montagem da Query e da ChaveЁ
					Ёde Pesquisa												  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					cData := Dtos( dData )
		
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Obtem os Crachas do Funcionario na Data					   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					aCrachas	:= GetCracha( dData, aProvCrachas )
					nCrachas	:= Len( aCrachas )
		
					If lPort1510
						( cTxtAlias )->(dbSetOrder(RetOrder("RFE","RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)")))
					EndIf
				EndIf
	
				For nCracha := 1 To nCrachas
	
					//Se nao montou query
					If !(lRfeQryOpened)
						cCracha := aCrachas[ nCracha ]
		
						/*/
						здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Verifica se Existem Marcacoes para o Cracha                  Ё
						юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						If !lPort1510
							IF !( cTxtAlias )->( MsSeek( ( cCracha + cData ) , .F. ) ) 
								Loop
							EndIF
							cQryRfeAlias := cTxtAlias
						EndIf
					EndIF
	               
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Loop para ler o arquivo gerado pelo relogio.                 Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					While ( cQryRfeAlias )->(	!Eof() )
	
	        			If lPort1510
							If !( lRfeQryOpened ) .and. (!( ( cQryRfeAlias )->RFE_CRACHA == cCracha ) .or. !( ( cQryRfeAlias )->RFE_DATA == dData ))
								Exit
							EndIf
							/*/
							здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							Ё Desconsidera as marcacoes ja processadas e cujo cracha foi   Ё
							Ё reconhecido.												   Ё						
							юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
							If !(( cQryRfeAlias )->RFE_FLAG == "0")  .AND. (( cQryRfeAlias )->RFE_NATU <> "3")
								( cQryRfeAlias )->( dbSkip() )
								Loop							
							EndIf
	        			Else
							If !( ( cQryRfeAlias )->CRACHA == cCracha ) .or. !( ( cQryRfeAlias )->DDATE == dData )
								Exit
							EndIf
	        			EndIf
		
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Obtem o conteudo dos campos                                 Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						If lPort1510
							dData   := ( cQryRfeAlias )->RFE_DATA
							nHora   := ( cQryRfeAlias )->RFE_HORA
							cCodRel := ( cQryRfeAlias )->RFE_RELOGI
							cFuncao := ( cQryRfeAlias )->RFE_FUNCAO
							cGiro   := ( cQryRfeAlias )->RFE_GIRO
							cCusto  := ( cQryRfeAlias )->RFE_CC
							cNumRep := ( cQryRfeAlias )->RFE_NUMREP
							cEmpOrg := ( cQryRfeAlias )->RFE_EMPORG
							cDhOrg	:= ( cQryRfeAlias )->RFE_DHORG
							cIdOrg  := ( cQryRfeAlias )->RFE_IDORG
						Else
							nHora   := ( cQryRfeAlias )->HORA
							cCodRel := ( cQryRfeAlias )->CODREL
							cFuncao := ( cQryRfeAlias )->FUNCAO
							cGiro   := ( cQryRfeAlias )->GIRO
							cCusto  := ( cQryRfeAlias )->CUSTO
						EndIf
	 
	 						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё N└o considera marca┤■es que n└o sejam do rel╒gio atual.     Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						IF !( lRfeQryOpened ) .and. ( cCodRel <> cRelogio )
							( cQryRfeAlias )->( dbSkip() )
							Loop
						EndIF
		
						/*/
						здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Numero de Marcacoes Lidas                                    Ё
						юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						++nLidas			
						
						/*/
						здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Consiste FuncionАrio quanto Ю AdmissЦo                      Ё
						юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						If SRA->RA_ADMISSA > dData
							( cQryRfeAlias )->( dbSkip() )
							Loop	
						EndIf
		
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Controle de refeitorio.                                     Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						IF ( cControle == "R" )
							cMvDespRef	:= StrTran(Upper(Alltrim(SuperGetMv("MV_DESPREF",,"",cFilSRA)))," ","")
							nDespRef	:= Val( SubStr( cMvDespRef , 2 ) )
							Ponm010Ref(cCodRel,cFilSRA,cMatricula,dData,nHora,Ponm010CcChk( cCusto ),SubStr(cMvDespRef,1,1),nDespRef,@nGravadas)
	
							If lPort1510
								/*/
								зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								Ё Atualiza Flag de marcacao do RFE                            Ё
								юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/						
								If lRfeQryOpened
									dbSelectArea(cQryRfeAlias)
									nRecQry := (cQryRfeAlias)->RECNO
									dbSelectArea(cAliasRFE)
									( cAliasRFE )->(dbGoTo(nRecQry))
									IF RecLock( cAliasRFE , .F. )
										( cAliasRFE )->RFE_FLAG   := "1"
										( cAliasRFE )->( MsUnLock() )
									EndIf
									dbSelectArea(cQryRfeAlias)
								Else
									IF RecLock( cQryRfeAlias , .F. )
										( cQryRfeAlias )->RFE_FLAG   := "1"
										( cQryRfeAlias )->( MsUnLock() )
									EndIf
								EndIf
							EndIf
	
							( cQryRfeAlias )->( dbSkip() )
							Loop
						EndIF
	
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Verifica se Esta Dentro do Intervalo definido do MV_DESPMIN Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						lIntMen := lDespMin .And. ( aScan( aLastMarca , { |x| ( __Min2Hrs( DataHora2Val( x[ AMARC_DATA ] , x[ AMARC_HORA ] , dData , nHora ) ) <= nDespMin ) .and. ( x[ AMARC_FLAG ] <> 'A' .or.  ( lGetMarcAuto .and. x[ AMARC_FLAG ] == 'A'))} ) > 0 )
	
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё N└o Considera Marca┤■es com intervalo menor que o permitido Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						IF ( lIntMen ) .and. !lPort1510 //-- Se portaria estiver ativa gravara como desconsiderada
							/*/
							здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							Ё PONTO DE ENTRADA                                             Ё
							Ё Chamado quando alguma marcacao for descartada em funcao do   Ё
							Ё parametro MV_DESPMIN.                                        Ё
							юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
							IF ( lPonaPo6Block )
								/*/
								зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								Ё Atualizo a Variavel cCusto para Uso no Ponto de Entrada	  Ё
								юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
								cCusto := Ponm010CcChk( cCusto )
								/*/
								зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								Ё Troca Filiais para Integridade		                      Ё
								юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
							    cFilAnt	:= IF( !Empty( cFilSRA ) , cFilSRA , cFilAnt )
								ExecBlock( "PONAPO6" , .F. , .F. )
								cFilAnt	:= cSvFilAnt
							EndIF
	
							( cQryRfeAlias )->( dbSkip() )
							Loop
						EndIF
		
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Carrega aMarcacoes                                          Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						aMarcacoes[ 01 , AMARC_DATA    	] := dData					//01 - Data da Marcacao
						aMarcacoes[ 01 , AMARC_HORA    	] := nHora					//02 - Hora da Marcacao
						aMarcacoes[ 01 , AMARC_ORDEM   	] := cP8Ordem				//03 - Ordem da Marcacao
						aMarcacoes[ 01 , AMARC_FLAG    	] := "E"					//04 - Flag (Origem) da Marcacao
						aMarcacoes[ 01 , AMARC_RECNO   	] := 0						//05 - Recno
						aMarcacoes[ 01 , AMARC_TURNO   	] := cP8Turno				//06 - Turno da Marcacao (Sera Carregado na PutOrdMarc())
						aMarcacoes[ 01 , AMARC_FUNCAO  	] := cFuncao				//07 - Funcao do Relogio
						aMarcacoes[ 01 , AMARC_GIRO    	] := cGiro					//08 - Giro do Relogio
						aMarcacoes[ 01 , AMARC_CC      	] := Ponm010CcChk( cCusto )	//09 - Centro de Custo da Marcacao
						aMarcacoes[ 01 , AMARC_APONTA  	] := "N"					//10 - Flag de Marcacao Apontada
						aMarcacoes[ 01 , AMARC_RELOGIO	] := cCodRel				//11 - Relogio da Marcacao
						aMarcacoes[ 01 , AMARC_TIPOMARC	] := cP8TpMarca				//12 - Flag de Tipo de Marcacao
						aMarcacoes[ 01 , AMARC_L_ORIGEM	] := .F.					//13 - Define Se a Marcacao Pode ou Nao ser (Re)Ordenada
						aMarcacoes[ 01 , AMARC_PERAPONTA] := cPerAponta				//15 - String de Data com o Periodo de Apontamento
						If lPort1510
							aMarcacoes[ 01 , AMARC_DATAAPO		] := CtoD('//')					  		//25 - Data de Apontamento
							aMarcacoes[ 01 , AMARC_NUMREP		] := cNumRep					   		//26 - Numero do REP
							aMarcacoes[ 01 , AMARC_TPMCREP		] := If(lIntMen,"D",Space(01))	   		//27 - Tipo de Marcacao no REP
							aMarcacoes[ 01 , AMARC_TIPOREG		] := "O"								//28 - Tipo de Registro
							aMarcacoes[ 01 , AMARC_MOTIVRG		] := If(lIntMen,cMotivo,cSpaceMotVrg)	//29 - Motivo da desconsideracao/inclusao
							aMarcacoes[ 01 , AMARC_EMPORG		] := cEmpOrg					   		//31 - Empresa Origem da marcacao
							aMarcacoes[ 01 , AMARC_FILORG		] := cFilSRA       				   		//32 - Filial Origem da marcacao
							aMarcacoes[ 01 , AMARC_MATORG		] := cMatricula							//33 - Matricula Origem da marcacao
							aMarcacoes[ 01 , AMARC_DHORG		] := cDhOrg								//34 - Data/Hora Origem da marcacao
							aMarcacoes[ 01 , AMARC_IDORG		] := cIdOrg						   		//35 - Identificacao da Origem da marcacao
							
							If lRfeQryOpened
								nRecQry := (cQryRfeAlias)->RECNO
								dbSelectArea(cAliasRFE)
								( cAliasRFE )->(dbGoTo(nRecQry))
								
								IF RecLock( cAliasRFE , .F. )
									( cAliasRFE )->RFE_FILORG := cFilSRA
									( cAliasRFE )->RFE_MATORG := cMatricula
									( cAliasRFE )->RFE_NATU   := "0"
									( cAliasRFE )->RFE_FLAG   := "1"
									( cAliasRFE )->( MsUnLock() )
								EndIf
								dbSelectArea(cQryRfeAlias)
							Else
								IF RecLock( cQryRfeAlias , .F. )
									( cQryRfeAlias )->RFE_FILORG := cFilSRA
									( cQryRfeAlias )->RFE_MATORG := cMatricula
									( cQryRfeAlias )->RFE_NATU   := "0"
									( cQryRfeAlias )->RFE_FLAG   := "1"
									( cQryRfeAlias )->( MsUnLock() )
								EndIf
							EndIf
						EndIf
						
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Carrega a Nova Marcacao a Ser Gravadas                 	  Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						aAdd( aNewMarca		, aClone( aMarcacoes[ 01 ] ) )
						
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Carrega Marcacao para Comparacao no MV_DESPMIN			  Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						aAdd( aLastMarca	, aClone( aMarcacoes[ 01 ] ) )
	
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Posiciona na Proxima marca┤ao                               Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						                					                 
						( cQryRfeAlias )->( dbSkip() )
			
					End While
	
				Next nCracha
	
			Next nLoop
			
			If lRfeQryOpened
				(cQryRfeAlias)-> (dbCloseArea())
				RestArea( aGetArea )
				lRfeQryOpened	:=	.F.
			EndIf
        Else

		// Atualizacao Automatica
			nLoops := Len(aAutoItens)
			
			For nLoop := 1 To nLoops


				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica a existencia das marcacoes e desconsidera          Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				dbSelectArea("SP8")
				dbSetOrder(2)
				If dbSeek( Pn010AutoRead( aAutoItens[nLoop] , "P8_FILIAL" ) + ;
							Pn010AutoRead( aAutoItens[nLoop] , "P8_MAT" ) + ;
							DTOS(Pn010AutoRead( aAutoItens[nLoop] , "P8_DATA" )) + ;
							STR(Pn010AutoRead( aAutoItens[nLoop] , "P8_HORA" ),5,2) 	)
							aAdd(aLogFile,STR0162 + " - " + DTOC(Pn010AutoRead( aAutoItens[nLoop] , "P8_DATA" ))+ " - " + STR(Pn010AutoRead( aAutoItens[nLoop] , "P8_HORA" ),5,2) ) // "MarcaгЦo jА existente!"
					Loop
				Endif

				dbSelectArea("SRA")
				
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Carrega aMarcacoes                                          Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				aMarcacoes[ 01 , AMARC_DATA    	] := Pn010AutoRead( aAutoItens[nLoop] , "P8_DATA" )					//01 - Data da Marcacao
				aMarcacoes[ 01 , AMARC_HORA    	] := Pn010AutoRead( aAutoItens[nLoop] , "P8_HORA" )			//02 - Hora da Marcacao
				aMarcacoes[ 01 , AMARC_ORDEM   	] := " "					//03 - Ordem da Marcacao
				aMarcacoes[ 01 , AMARC_FLAG    	] := "I"					//04 - Flag (Origem) da Marcacao
				aMarcacoes[ 01 , AMARC_RECNO   	] := 0						//05 - Recno
				aMarcacoes[ 01 , AMARC_TURNO   	] := SRA->RA_TNOTRAB		//06 - Turno da Marcacao (Sera Carregado na PutOrdMarc())
				aMarcacoes[ 01 , AMARC_FUNCAO  	] := " "					//07 - Funcao do Relogio
				aMarcacoes[ 01 , AMARC_GIRO    	] := " "					//08 - Giro do Relogio
				aMarcacoes[ 01 , AMARC_CC      	] := SRA->RA_CC				//09 - Centro de Custo da Marcacao
				aMarcacoes[ 01 , AMARC_APONTA  	] := "N"					//10 - Flag de Marcacao Apontada
				aMarcacoes[ 01 , AMARC_RELOGIO	] := " "					//11 - Relogio da Marcacao
				aMarcacoes[ 01 , AMARC_TIPOMARC	] := " "					//12 - Flag de Tipo de Marcacao
				aMarcacoes[ 01 , AMARC_L_ORIGEM	] := .F.					//13 - Define Se a Marcacao Pode ou Nao ser (Re)Ordenada
				aMarcacoes[ 01 , AMARC_PERAPONTA] := " "					//15 - String de Data com o Periodo de Apontamento
				If lPort1510
					aMarcacoes[ 01 , AMARC_DATAAPO		] := CtoD('//')					  		//25 - Data de Apontamento
					aMarcacoes[ 01 , AMARC_NUMREP		] := " "						   		//26 - Numero do REP
					aMarcacoes[ 01 , AMARC_TPMCREP		] := " "						   		//27 - Tipo de Marcacao no REP
					aMarcacoes[ 01 , AMARC_TIPOREG		] := "I"								//28 - Tipo de Registro
					aMarcacoes[ 01 , AMARC_MOTIVRG		] := fInitMotivo(xFilial("RFD"),"1","1")//29 - Motivo da desconsideracao/inclusao
					aMarcacoes[ 01 , AMARC_EMPORG		] := " "						   		//31 - Empresa Origem da marcacao
					aMarcacoes[ 01 , AMARC_FILORG		] := " "   	    				   		//32 - Filial Origem da marcacao
					aMarcacoes[ 01 , AMARC_MATORG		] := " "								//33 - Matricula Origem da marcacao
					aMarcacoes[ 01 , AMARC_DHORG		] := " "								//34 - Data/Hora Origem da marcacao
					aMarcacoes[ 01 , AMARC_IDORG		] := " "						   		//35 - Identificacao da Origem da marcacao
					
				EndIf
				
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Carrega a Nova Marcacao a Ser Gravadas                 	  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				aAdd( aNewMarca		, aClone( aMarcacoes[ 01 ] ) )
				
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Carrega Marcacao para Comparacao no MV_DESPMIN			  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				aAdd( aLastMarca	, aClone( aMarcacoes[ 01 ] ) )

			Next nLoop

        Endif

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Contador para Numero de Marcacoes Gravadas                  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nGravadas += Len( aNewMarca )
		
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Grava o arquivo de marca┤■es.                               Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		PutMarcacoes( aNewMarca , cFilSRA , cMatricula , "SP8" , .T., Nil, Nil, Nil, lWorkFlow )

		SRA->( dbSkip() )

	End While

End Sequence

cFilAnt := cSvFilAnt

Return( NIL )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetCracha    Ё Autor ЁMarinaldo de Jesus   Ё Data Ё22/01/2003Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem o Cracha do Funcionario								 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁGetMrBySra() em PONM010                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetCracha( dData, aProvCrachas )
Local aCrachas	:= { }
Local cPIS		:= ""
Local nI

If !lREP
	aAdd( aCrachas, SRA->RA_CRACHA )
Else
	If Len(cPIS := AllTrim(SRA->RA_PIS)) == 11
		cPIS	:= PadL( cPIS, nLenPIS, "0" )
	EndIf	
	aAdd( aCrachas, cPIS )
EndIf

For nI:= 1 to Len(aProvCrachas)
		If ( dData >= aProvCrachas[nI, 2] ) .and. 	( dData <=  aProvCrachas[nI, 3] )
			cCracha :=  aProvCrachas[nI, 1]
			aAdd( aCrachas , cCracha  )
			Exit
		EndIF
Next nI

Return( aCrachas )
                       
/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetProv      Ё Autor ЁMarinaldo de Jesus   Ё Data Ё22/01/2003Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o Ё                                					 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      Ё                                                             Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetProv(dPerIni, dPerFim)

Local aCrachas	:= {}
Local cFilSPE 	:= xFilial( "SPE" , SRA->RA_FILIAL )
Local cKeySeek	:= ( cFilSPE + SRA->RA_MAT )

IF SPE->( MsSeek( cKeySeek , .F. ) )
	While SPE->( !Eof() .and. ( cKeySeek == ( PE_FILIAL + PE_MAT ) ) )
		IF SPE->(;
					( PE_DATAINI > dPerFim );
					.or.;
					( PE_DATAFIM < dPerIni );
				)         
				SPE->( dbSkip() )                
				Loop
		Else
			aAdd( aCrachas , {AllTrim( SPE->PE_MATPROV ), SPE->PE_DATAINI, SPE->PE_DATAFIM} )
		Endif	
		SPE->( dbSkip() )
	End While
EndIF

Return( aCrachas )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetMrBySp0	 Ё Autor ЁMarinaldo de Jesus   Ё Data Ё07/09/2004Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem as marcacoes dos Funcionarios							 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetMrBySp0()

Local cSvFilAnt		:= cFilAnt
Local lFound		:= .F.
Local nDespMin		:= GetDespMin()

Local aMarcacoes

Local cMvDespRef
Local cMvDespVis
Local cMarcFer
Local cKeyAux
Local cKeyCracha
Local cTipAfas
Local cNumRep
Local cEmpOrg
Local cDhOrg
Local cIdOrg
Local cSpaceMotVrg := If(lPort1510,Space( GetSx3Cache( "P8_MOTIVRG" , "X3_TAMANHO" ) ),Nil)
Local cMotivo	   := If(lPort1510, fInitMotivo( xFilial("RFD"), "1" , "3" ),Nil)

Local dIniAfas
Local dFimAfas

Local lDespMin		:= ( nDespMin != 0 )//com o parametro igual o zero, nao havera desprezo de marcacoes
Local lIntMen   
Local lGetMarcAuto	:= .F.
Local lMarcQryOpened := .F.
Local lREP			:= .F.
Local lExit			:= .F.

Local nDespVis
Local nOrdSRA
Local nSerMarc
Local nCracha
Local nPos
Local nLastRec
Local nCount
Local nConta
Local nLenaFuncs
Local nPosDia		:= 0
Local nHorFim		:= 0
Local nSerMIni		:= 0
Local nSerMFim		:= 0
Local nSerMar		:= 0

Static nSerIni
Static nSerFim

Local cQuery	 		:= ""
Local cQueryMarc		:= ""
Local cSvQuery			:= ""
Local cSvFil			:= ""
Local cSvMat			:= ""
Local cSvDat			:= ""
Local cPrefixo			:= ( PrefixoCpo( cAliasSP8 ) + "_" )
Local cSp8Fields		:= ( Padr( cPrefixo+"FILIAL" , 10 ) + "/" + Padr( cPrefixo+"MAT" , 10) + "/" + Padr( cPrefixo+"DATA" , 10 )+ "/" + Padr( cPrefixo+"HORA" , 10 ) + "/" + Padr( cPrefixo+"FLAG" , 10 ) )
Local cSp8RetSqlName	:= InitSqlName( cAliasSP8 )
Local lChangeQry		:= .T.
Local nField			:= 0

If lPort1510
	Private aGetArea		:= {}
	Private cAliasMarc		:= ""

	cAliasMarc		:= "RFE"

	Private cPrefMarc		:= ( PrefixoCpo( cAliasMarc ) + "_" )
	Private cMarcRetSqlName	:= InitSqlName( cAliasMarc )	
	Private cPerDe			:= ""
	Private cPerAte			:= ""
	Private nRecQry			:= 0
	
	DEFAULT aMarcFields		:= ( cAliasMarc )->( dbStruct() ) 
	DEFAULT nMarcFields 	:= Len( aMarcFields )
	
	cQryMarcAlias := ( "__Q" + cAliasMarc + "QRY" )

EndIf

cQrySp8Alias := ( "__Q" + cAliasSP8 + "QRY" )

Private lMultVinc	:= .F.
Private aTabMult	:= {}

Begin Sequence

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Aqui Fecho a Query do SRA.                                   Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( lSraQryOpened )
		SRA->( dbCloseArea() )
		ChkFile( "SRA" )
	EndIF

	lSraQryOpened := .F.

	If lPort1510
		lREP := !Empty(SP0->P0_REP) //.And. SP0->P0_NOVO == "1"
	EndIf

	If !lTSREP .And. !lREP .Or. !lPort1510
		SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_CRACHA+RA_FILIAL" ) ) )
	Else
		SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_PIS+RA_FILIAL" ) ) )
	EndIf
	SPE->( dbSetOrder( RetOrdem( "SPE" , "PE_FILIAL+PE_MATPROV+PE_MAT+DTOS(PE_DATAINI)" ) ) )
	SP8->( dbSetOrder( RetOrdem( "SP8" , "P8_FILIAL+P8_MAT+DTOS(P8_DATA)+STR(P8_HORA,5,2)" ) ) )

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Inicia regua de processamento.                               Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lWorkFlow )
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica o Total de Registros a Serem Processados            Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nLastRec := ( cTxtAlias )->( LastRec() )
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Seta a Regua de Processamento (2a. BarGauge)                 Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		BarGauge2Set( nLastRec )
	EndIF

	//--Integracao SIGAPON x TSREP 
	If lPort1510
		dbSelectArea( cTxtAlias )
	EndIf

	//Se a portria estiver ativa e for TOP, cria query da RFE
	If lPort1510 .and. TcSrvType() != "AS/400"
		aGetArea	:= GetArea()
		cPerDe      := DtoS(dPerDe - nDiasExtA)
		cPerAte     := DtoS(dPerAte + nDiasExtP)
		
		( cTxtAlias )->(dbSetOrder(RetOrder("RFE","RFE_FILIAL+RFE_CRACHA+DTOS(RFE_DATA)+STR(RFE_HORA,5,2)")))

		cQueryMarc := "SELECT "
  		For nField := 1 To nMarcFields
			cQueryMarc += aMarcFields[ nField , 01 ] + ", "
		Next nField
		
		cQueryMarc += "R_E_C_N_O_ RECNO  "
		
		cQueryMarc := SubStr( cQueryMarc , 1 , Len( cQueryMarc ) - 2 )
		
		cQueryMarc += ( " FROM " + cMarcRetSqlName + " " + cAliasMarc )
		cQueryMarc += ( " WHERE ( " )
            
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "FILIAL>='"+cFilDe+"'" )
		cQueryMarc += ( " AND " )
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "FILIAL<='"+cFilAte+"'" )
		cQueryMarc += ( " ) AND ( " ) 
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "DATA>='"+cPerDe+"'" )
		cQueryMarc += ( " AND " )
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "DATA<='"+cPerAte+"'" )
		cQueryMarc += ( " ) AND ( " ) 
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "FLAG='0'" )
		cQueryMarc += ( " OR " )
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "NATU='3'" )				
		cQueryMarc += ( " ) AND " ) 	
		cQueryMarc += ( cAliasMarc + "." + cPrefMarc )
		cQueryMarc += ( "RELOGI='"+cRelogio+"'" )				
	
		cQueryMarc += ( " AND " )

		cQueryMarc += ( cAliasMarc + ".D_E_L_E_T_=' ' " )
		cQueryMarc += ( "ORDER BY " + SqlOrder( (cAliasMarc)->( IndexKey() ) ) )
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Salva Query Atual Para Posterior Remontagem                 Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cSvQuery	:= cQueryMarc
		
		cQueryMarc := ChangeQuery( cQueryMarc )
		
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryMarc), cQryMarcAlias, .F., .T.)
		
		For nField := 1 To nMarcFields
			IF !( aMarcFields[ nField , 02 ] == "C" )
				TcSetField(cQryMarcAlias,aMarcFields[nField,01],aMarcFields[nField,02],aMarcFields[nField,03],aMarcFields[nField,04])
			EndIF
		Next nField    
		
		lMarcQryOpened := .T.
			
	EndIf

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Pocisiona no Inicio do Arquivo a Ser Lido e Verifica o NumeroЁ
	Ё de Campos                                                    Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	If !lMarcQryOpened
		cQryMarcAlias := cTxtAlias
		( cQryMarcAlias )->( dbGotop() )
	EndIf

	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Loop para ler o arquivo gerado pelo relogio.                 Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	While ( cQryMarcAlias )->( !Eof() )

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Aborta o processamento 									   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lAbortPrint )
			aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
			Break
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Obtem o conteudo dos campos                                 Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		If lPort1510  
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Desconsidera as marcacoes ja processadas e cujo cracha foi   Ё
			Ё reconhecido.												   Ё						
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			If !(( cQryMarcAlias )->RFE_FLAG == "0")  .AND. (( cQryMarcAlias )->RFE_NATU <> "3")
				( cQryMarcAlias )->( dbSkip() )
				Loop				
			EndIf
			cCracha := ( cQryMarcAlias )->RFE_CRACHA
			cPIS	:= AllTrim(( cQryMarcAlias )->RFE_PIS)
			dData	:= ( cQryMarcAlias )->RFE_DATA
			nHora   := ( cQryMarcAlias )->RFE_HORA
			cCodRel := ( cQryMarcAlias )->RFE_RELOGI
			cFuncao := ( cQryMarcAlias )->RFE_FUNCAO
			cGiro   := ( cQryMarcAlias )->RFE_GIRO
			cCusto  := ( cQryMarcAlias )->RFE_CC
			cNumRep := ( cQryMarcAlias )->RFE_NUMREP
			cEmpOrg := ( cQryMarcAlias )->RFE_EMPORG
			cDhOrg	:= ( cQryMarcAlias )->RFE_DHORG
			cIdOrg  := ( cQryMarcAlias )->RFE_IDORG
		ElseIf !lTSREP .And. !lPort1510
			cCracha := ( cQryMarcAlias )->CRACHA
			dData	:= ( cQryMarcAlias )->DDATE
			nHora   := ( cQryMarcAlias )->HORA
			cCodRel := ( cQryMarcAlias )->CODREL
			cFuncao := ( cQryMarcAlias )->FUNCAO
			cGiro   := ( cQryMarcAlias )->GIRO
			cCusto  := ( cQryMarcAlias )->CUSTO
		EndIf      
		
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё N└o considera marca┤■es que n└o sejam do rel╒gio atual.     Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		If !lTSREP .And. !( lMarcQryOpened ) .and. ( cCodRel # cRelogio )
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIf 
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Numero de Marcacoes Lidas                                    Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		++nLidas

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Incrementa a Regua de Processamento                          Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( lWorkFlow )
			//'Lidas...: '
			IncPrcG2Time( STR0092 , nLastRec , cTimeIni , .F. , nCountTime , nIncPercG2 )
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Se Relogio for de Acesso Grava Marcacao Sem consistir CrachaЁ
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		If (cControle == "A" ) 
		    
		    /*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Desconsidera marca┤■es fora do periodo informado			  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( ( ( nSerMarc := __fDhtoNS(dData,nHora) ) < nSerIniVis ) .or. ( nSerMarc > nSerFimVis  ) )
				( cQryMarcAlias )->( dbSkip() )
				Loop
			EndIF
	
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Trata as Marcacoes de Acessos						           Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cMvDespVis	:= StrTran(Upper(Alltrim(SuperGetMv("MV_DESPVIS",,"N99",cFilSPZ)))," ","")
			nDespVis	:= Val( SubStr( cMvDespVis , 2 ) )
		   	fVisitante(cFilSPZ, cCracha, cSpyCracha , nLenSpyCracha, cSpyVisita, nLenSpyVisita, cSpyNumero, nLenSpyNumero, dData, nHora, cCodRel, cCusto, @nGravadas, SubStr(cMvDespVis,1,1), nDespVis )
		   	
		   	If lPort1510
				If lMarcQryOpened
				   	nRecQry := ( cQryMarcAlias )->RECNO
			   		dbSelectArea(cAliasMarc)
			   		( cAliasMarc )->(dbGoTo(nRecQry))
					IF RecLock( cAliasMarc , .F. )
						( cAliasMarc )->RFE_NATU   := "2"
						( cAliasMarc )->RFE_FLAG   := "1"
						( cAliasMarc )->( MsUnLock() )
					EndIf
					dbSelectArea(cQryMarcAlias)
				Else	
					IF RecLock( cQryMarcAlias , .F. )
						( cQryMarcAlias )->RFE_NATU   := "2"
						( cQryMarcAlias )->RFE_FLAG   := "1"
						( cQryMarcAlias )->( MsUnLock() )
					EndIf
		   		EndIf
		   	EndIf

		   	( cQryMarcAlias )->( dbSkip() )
			Loop
		Endif
		
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Adiciona crach═ na lista de "Crach═s de Visitantes"         Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		If !lTSREP .And. ( cCracha >= cIniVisita .and. cCracha <= cFimVisita )
			If (nPos := aScan(aVisitante, {|x| x[1] == cCracha})) > 0
				aVisitante[nPos,2] ++
			Else
				aAdd(aVisitante, {cCracha, 1})
			EndIf
		   	If lPort1510
				If lMarcQryOpened
				   	nRecQry := ( cQryMarcAlias )->RECNO
			   		dbSelectArea(cAliasMarc)
			   		( cAliasMarc )->(dbGoTo(nRecQry))
					IF RecLock( cAliasMarc , .F. )
						( cAliasMarc )->RFE_NATU   := "1"
						( cAliasMarc )->RFE_FLAG   := "1"
						( cAliasMarc )->( MsUnLock() )
					EndIf
					dbSelectArea(cQryMarcAlias)
				Else	
					IF RecLock( cQryMarcAlias , .F. )
						( cQryMarcAlias )->RFE_NATU   := "1"
						( cQryMarcAlias )->RFE_FLAG   := "1"
						( cQryMarcAlias )->( MsUnLock() )
					EndIf
				EndIf
		   	EndIf
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIf

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Posiciona o Arquivo de Funcion═rios de acordo com o Crach═  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		lFound		:= .T.
		If !lTSREP .And. !lREP
			cKeyCracha	:= Left( cCracha + cSpCracha , nLenCracha )
		ElseIf !lTSREP .And. lREP
			If Len( cPIS ) == 12
				cPIS	:= SubStr( cPIS, 2, 11 )
			EndIf
			cKeyCracha	:= cPIS
		ElseIf lTSREP
			cPIS		:= cValToChar( cPIS )
			If Len( cPIS ) == 12
				cPIS	:= SubStr( cPIS, 2, 11 )
			EndIf
			If !Empty(cPis)
				cKeyCracha	:= cPIS
			Else
				cKeyCracha	:= Left( cCracha + cSpCracha , nLenCracha )
			Endif
		EndIf

        //ForГa SetOrder para o SRA.
	    If lPort1510
	        If !( SRA->(IndexOrd()) >= 1 ) .Or. (Empty(cPIS) .And. lTSREP)
		        If (!lTSREP .And. !lREP) .Or. Empty(cPIS)
					SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_CRACHA+RA_FILIAL" ) ) )
				Else
					SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_PIS+RA_FILIAL" ) ) )
				EndIf
			EndIf
		Else
         	If !( SRA->(IndexOrd()) >= 1 )
				SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_CRACHA+RA_FILIAL" ) ) )
			Endif
		Endif
		IF SRA->( !MsSeek( cKeyCracha , .F. ) )
			lFound		:= .F.
			cKeyCracha	:= Left( cCracha + cSpMatPrv , nLenMatPrv )

	 		/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Para localizar a filial cracha provisorio considera a filialЁ
			| do relogio, caso o arquivo seja exclusivo					  |
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	 		cFilSPE	 	:= xFilial( "SPE" , If ( !Empty(cFilRelLid), cFilRelLid, cFilSP0) ) 
		 	/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Procura no Cadastro de Crachas Provisorios                  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF SPE->( MsSeek( cFilSPE + cKeyCracha , .F. ) )
				nOrdSRA := SRA->( IndexOrd() )
				SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_FILIAL+RA_MAT" ) ) )
				cKeyAux := ( cFilSPE + cKeyCracha )
				While SPE->( !Eof() .and. cKeyAux == ( PE_FILIAL + PE_MATPROV ) )
					IF SPE->( ( dData >= PE_DATAINI ) .and. ( dData <= PE_DATAFIM ) )
						cFilSRA := xFilial( "SRA" , IF( Empty( cFilSPE ) , NIL , cFilSPE ) )
						IF ( lFound := SRA->( MsSeek( cFilSRA + SPE->PE_MAT , .F. ) ) )
							cFilSRA		:= SRA->RA_FILIAL
							cMatricula	:= SRA->RA_MAT
							Exit
						EndIF
					EndIF
					SPE->( dbSkip() )
				End While
				SRA->( dbSetOrder( nOrdSRA ) )
			EndIF

		Else

			cFilSRA 	:= SRA->RA_FILIAL
			cMatricula	:= SRA->RA_MAT			
			nRecnoSRA	:= SRA->( Recno() )

			//--Tratamento para verificar se ha multiplos vinculos, so para relogio REP			
			If lREP
				aFuncs 		:= fVerMultVinc(cPIS)
				nLenaFuncs 	:= Len(aFuncs)
	            
	  			If lMultVinc
					For nCount := 1 To nLenaFuncs
						
						aTabCalend 	:= {}
						aTabMult 	:= {}
						lExit		:= .F.
						nHorFim		:= 0
						nSerMIni	:= 0
						nSerMFim	:= 0
						nSerMar 	:= 0

						SRA->( dbGoTo(aFuncs[nCount, 05]) )
						CriaCalend(	mv_par13		,;	//01 -> Data Inicial do Periodo
								mv_par14			,;	//02 -> Data Final do Periodo
								aFuncs[nCount, 04]	,;	//03 -> Turno Para a Montagem do Calendario
								'01'				,;	//04 -> Sequencia Inicial para a Montagem Calendario
								@aTabMult			,;	//05 -> Array Tabela de Horario Padrao
								@aTabCalend			,;	//06 -> Array com o Calendario de Marcacoes
								aFuncs[nCount, 01]	,;	//07 -> Filial para a Montagem da Tabela de Horario
								aFuncs[nCount, 02]	,;	//08 -> Matricula para a Montagem da Tabela de Horario
								aFuncs[nCount, 03]	,;	//09 -> Centro de Custo para a Montagem da Tabela
								NIL     			,;	//10 -> Array com as Trocas de Turno
								NIL					,;	//11 -> Array com Todas as Excecoes do Periodo
								NIL					,;	//12 -> Se executa Query para a Montagem da Tabela Padrao
								.T.					,;	//13 -> Se executa a funcao se sincronismo do calendario
								NIL			 		;	//14 -> Se Forca a Criacao de Novo Calendario
							  						)
						//Procura o horario na tabela padrao de acordo com o dia da semana
						IF !Empty(aTabMult) .And. ( nPosDia := aScan( aTabMult[1][3] , { |x| x[20] == Dow( dData ) } ) ) > 0
							//Verifica o serial do horario inicial do dia
							nSerMIni  := __fDHtoNS( dData, SubHoras( aTabMult[1][3][nPosDia][1], aTabMult[1][3][nPosDia][30] ) )
							//Verifica o serial do horario final do dia
							If !Empty( aTabMult[1][3][nPosDia][8] )
								nHorFim := aTabMult[1][3][nPosDia][8]
							ElseIf !Empty( aTabMult[1][3][nPosDia][6] )
								nHorFim := aTabMult[1][3][nPosDia][6]
							ElseIf !Empty( aTabMult[1][3][nPosDia][4] )
								nHorFim := aTabMult[1][3][nPosDia][4]
							Else
								nHorFim := aTabMult[1][3][nPosDia][2]
							EndIf
							nSerMFim  := __fDHtoNS( dData, SomaHoras( nHorFim, aTabMult[1][3][nPosDia][31] ) )
							//Verifica o serial do horario da marcacao							
							nSerMar  := __fDHtoNS( dData, nHora )
							
						If (nSerMar >= nSerMIni .And. nSerMar <= nSerMFim) .And. !Empty(SRA->RA_REGRA)  
								lExit := .T.
							EndIf
						EndIF
						
						If lExit
							Exit
						EndIf

					Next 
                    
					If !lExit
						nCount := 1
					EndIf

					If nLenaFuncs > 0
						cFilSRA 	:= aFuncs[nCount, 01]
						cMatricula	:= aFuncs[nCount, 02]
						SRA->( dbGoTo(aFuncs[nCount , 05]) )
					Else
						SRA->( dbGoTo(nRecnoSRA) )
					EndIf				

				Else
					SRA->( dbGoTo(nRecnoSRA) )	
				EndIf

			EndIf
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Adiciona crach═ na lista de "Marca┤oes n└o Encontradas"     Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( lFound )
			If lREP
            	cCracha := cPIS
			EndIf

			IF ( nPos := aScan(aSemCracha,{|x|x[1]==cCracha}) ) > 0
				aSemCracha[nPos,2] ++
			Else
				aAdd(aSemCracha, {cCracha, 1} )
			EndIF

		   	If !lTSREP .And. lPort1510
				If lMarcQryOpened
				   	nRecQry := ( cQryMarcAlias )->RECNO
			   		dbSelectArea(cAliasMarc)
			   		( cAliasMarc )->(dbGoTo(nRecQry))
					IF RecLock( cAliasMarc , .F. )
						( cAliasMarc )->RFE_FLAG   := "1"
						( cAliasMarc )->( MsUnLock() )
					EndIf
					dbSelectArea(cQryMarcAlias)
				Else	
					IF RecLock( cQryMarcAlias , .F. )
						( cQryMarcAlias )->RFE_FLAG   := "1"
						( cQryMarcAlias )->( MsUnLock() )
					EndIf
				EndIf
		   	EndIf			
			
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё So processa para a Filial Corrente                           Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF lWorkFlow .And. lProcFilial .And. SP0->P0_TIPOARQ != "R"
			IF !( cFilSRA == cFilAnt )
				( cQryMarcAlias )->( dbSkip() )
				Loop
			EndIF
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste Funcionarios Demitidos                              Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF SRA->( RA_SITFOLH == "D" .and. !Empty(RA_DEMISSA) .and. dData > RA_DEMISSA )
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIF 
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste Funcionarios quanto Ю AdmissЦo                      Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF SRA->RA_ADMISSA > dData
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste filtro do intervalo De / Ate ( Leituta TXT )        Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF SRA->( !Eval( bSraScop2 ) )
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIf

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste controle de acessos e filiais validas               Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( lWorkFlow )
			IF SRA->( !( cFilSRA $ fValidFil() ) .or. !Eval(bAcessaSRA) )
				( cQryMarcAlias )->( dbSkip() )
				Loop
			EndIF
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste Afastamento do funcionario                          Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF fAfasta(cFilSRA,cMatricula,dData,@dIniAfas,@dFimAfas,@cTipAfas)
			cMarcFer := SuperGetMv("MV_MARCFER",,"N",cFilSRA)
			IF ( cMarcFer == "N" )
				IF (;
						( dData >= dIniAfas .and. dData <= dFimAfas );
						.or.;
				   		( dData >= dIniAfas .and. Empty( dFimAfas ) );
				   	)	
					( cQryMarcAlias )->( dbSkip() )
					Loop
				EndIF
			EndIF
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica o Periodo de Apontamento                           Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
        IF !( cFilSRA == cFilOld )
          	cFilOld := cFilSRA
			IF !( CheckPonMes( @dPerIni , @dPerFim , .F. , .T. , ( !( lWorkFlow ) .and. !( lChkPonMesAnt ) .and. !(lMultThread) ) , cFilOld ) )
				lChkPonMesAnt := .F.
				aAdd( aLogFile , STR0006 ) 					// '- O Periodo Informado nos Parametros e invalido. Informe um Periodo Valido'
				aAdd( aLogFile , STR0008 ) 					// 'ou'
				aAdd( aLogFile , STR0002 + " " + cFilOld )	// '- Nao Foi Encontrado periodo de Apontamento para a Filial: '
				aAdd( aLogFile , STR0007 ) 					// '- A Leitura/Apontamento nao puderam ser concluidos. Favor Cadastrar o Periodo'
				IF !( lWorkFlow )
					lAbortPrint := .T.
					If lMarcQryOpened
						(cQryMarcAlias)-> (dbCloseArea())
						RestArea( aGetArea )
					EndIf
					Break
				EndIF	
			Else
				lChkPonMesAnt := .T.
			EndIF
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Seta o Periodo conforme Pergunte             				  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			/*
			dPerDe 	  := IF( lWorkFlow .and. lUserDefParam , mv_par13 , IF( !lWorkFlow , mv_par13 , dPerIni	) )																												//Periodo De
			dPerAte	  := IF( lWorkFlow .and. lUserDefParam , IF( lLimitaDataFim , Min( dDataBase , mv_par14 ) , mv_par14 )  , IF( !lWorkFlow , mv_par14 , IF( lLimitaDataFim , Min( dDataBase , dPerFim ) , dPerFim ) ) )	//Periodo Ate
			*/
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica se o Periodo eh Valido              				  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF !fChkPer( dPerDe , dPerAte , cFilOld )
				aAdd( aLogFile , STR0006 ) // '- O Periodo Informado nos Parametros e invalido. Informe um Periodo Valido'
				IF !( lWorkFlow )
					lAbortPrint := .T.
					Break
				EndIF
			EndIF
			nSerIni := Round( __fDhtoNS( Max( dPerIni, dPerDe  ) - nDiasExtA, 00.00 ), 5 )
			nSerFim := Round( __fDhtoNS( Min( dPerFim, dPerAte ) + nDiasExtP, 23.59 ), 5 )
			
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica se Devera Carregar as Marcacoes Automaticas      emЁ
			Ё GetMarcacoes												  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			lGetMarcAuto := ( SuperGetMv( "MV_GETMAUT" , NIL , "S" , cFilSRA ) == "S" )
		EndIF	

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Desconsidera marca┤■es com diferen┤as de datas maiores que 2Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( ( ( nSerMarc := __fDhtoNS(dData,nHora) ) < nSerIni ) .or. ( nSerMarc > nSerFim  ) )
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Controle de refeitorio.                                     Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( cControle == "R" )
			cMvDespRef	:= StrTran(Upper(Alltrim(SuperGetMv("MV_DESPREF",,"",cFilSRA)))," ","")
			nDespRef	:= Val( SubStr( cMvDespRef , 2 ) )
			Ponm010Ref(cCodRel,cFilSRA,cMatricula,dData,nHora,Ponm010CcChk( cCusto ),SubStr(cMvDespRef,1,1),nDespRef,@nGravadas)

		   	If lPort1510
				If lMarcQryOpened
				   	dbSelectArea(cQryMarcAlias)
				   	nRecQry := ( cQryMarcAlias )->RECNO
			   		dbSelectArea(cAliasMarc)
			   		( cAliasMarc )->(dbGoTo(nRecQry))
					IF RecLock( cAliasMarc , .F. )
						( cAliasMarc )->RFE_FLAG   := "1"
						( cAliasMarc )->( MsUnLock() )
					EndIf
					dbSelectArea(cQryMarcAlias)
				Else	
					IF RecLock( cQryMarcAlias , .F. )
						( cQryMarcAlias )->RFE_FLAG   := "1"
						( cQryMarcAlias )->( MsUnLock() )
					EndIf
				EndIf
			EndIf			
			
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Reinicializa lIntMen										  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		lIntMen := .F.

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁTransforma a Data em String para Montagem da Query e da ChaveЁ
		Ёde Pesquisa												  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cData := Dtos( dData )

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta Chave Auxiliar Para Pesquisa no SP8					  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		cKeyAux := ( cFilSRA + cMatricula + cData )

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste diferen┤a entre a Marca┤└o Gravada e a Atual       Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( lExInAs400 )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Monta a Query Para Verificar as Marcacoes Ja Gravadas do SP8Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( lChangeQry := Empty( cQuery ) )
				cQuery := "SELECT "
				For nField := 1 To nSp8Fields
					IF ( aSp8Fields[ nField , 01 ] $ cSp8Fields )
						cQuery += aSp8Fields[ nField , 01 ] + ", "
					EndIF
				Next nField
				cQuery := SubStr( cQuery , 1 , Len( cQuery ) - 2 )
				cQuery += ( " FROM " + cSp8RetSqlName + " " + cAliasSP8 )
				cQuery += ( " WHERE " )
				cQuery += ( cAliasSP8 + "." + cPrefixo )
				cQuery += ( "FILIAL='"+cFilSRA+"'" )
				cQuery += ( " AND " )
				cQuery += ( cAliasSP8 + "." + cPrefixo )
				cQuery += ( "MAT='"+cMatricula+"'" )
				cQuery += ( " AND " )
				cQuery += ( cAliasSP8 + "." + cPrefixo )
				cQuery += ( "DATA='"+cData+"'" )
				cQuery += ( " AND " )
				cQuery += ( cAliasSP8 + ".D_E_L_E_T_=' ' " )
				cQuery += ( "ORDER BY " + SqlOrder( (cAliasSP8)->( IndexKey() ) ) )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Salva Query Atual Para Posterior Remontagem                 Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cSvQuery	:= cQuery
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Sava Filial, Matricula e Data Para Posterior remontagem   daЁ
				Ё Query														  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cSvFil		:= cFilSRA
   					cSvMat		:= cMatricula
 					cSvDat		:= cData
   				Else
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Remonta a Query Substituindo os Valores Anteriores pelos atuЁ
				Ё ais														  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
   					IF ( lChangeQry := !( cKeyAux == ( cSvFil + cSvMat + cSvDat ) ) )
   						cQuery		:= StrTran( cSvQuery	, ( "FILIAL='"+cSvFil+"'"	) , ( "FILIAL='"+cFilSRA+"'"	) )
   						cQuery		:= StrTran( cQuery		, ( "MAT='"+cSvMat+"'"		) , ( "MAT='"+cMatricula+"'"	) )
   						cQuery		:= StrTran( cQuery 		, ( "DATA='"+cSvDat+"'"		) , ( "DATA='"+cData+"'"		) )
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Salva Query Atual Para Posterior Remontagem                 Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					cSvQuery	:= cQuery
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Salva Filial, Matricula e Data Para Posterior remontagem  daЁ
					Ё Query														  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					cSvFil		:= cFilSRA
   						cSvMat		:= cMatricula
   						cSvDat		:= cData
   					EndIF
   				EndIF
			IF ( lChangeQry )
				cQuery := ChangeQuery( cQuery )
			EndIF	
			IF ( lSp8QryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(NIL,NIL,cQuery),cQrySp8Alias,.T.,.T.,.F.,.F.))
				For nField := 1 To nSp8Fields
					IF !( aSp8Fields[ nField , 02 ] == "C" )
						IF ( aSp8Fields[ nField , 01 ] $ cSp8Fields )
							TcSetField(cQrySp8Alias,aSp8Fields[nField,01],aSp8Fields[nField,02],aSp8Fields[nField,03],aSp8Fields[nField,04])
						EndIF
					EndIF
				Next nField
			EndIF
		EndIF
		IF !( lSp8QryOpened ) 
			cQrySp8Alias	:= cAliasSP8
			( cQrySp8Alias )->( MsSeek( cKeyAux , .F. ) )
		EndIF
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica se Esta Dentro do Intervalo definido do MV_DESPMIN Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		While lDespMin .And. ( cQrySp8Alias )->( !Eof() .and. ( cKeyAux == ( P8_FILIAL + P8_MAT + Dtos( P8_DATA ) ) ) )
			IF lIntMen := ( __Min2Hrs( ( cQrySp8Alias )->( DataHora2Val( P8_DATA , P8_HORA , dData , nHora ) ) ) <= nDespMin ) .and. ( ( cQrySp8Alias )->P8_FLAG <> 'A' .or.  ( lGetMarcAuto .and. ( cQrySp8Alias )->P8_FLAG == 'A'))
				Exit
			EndIF
			( cQrySp8Alias )->( dbSkip() )
		End While

		IF ( lSp8QryOpened )
			( cQrySp8Alias )->( dbCloseArea() )
			dbSelectArea(cQryMarcAlias)
			lSp8QryOpened := .F.
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё N└o Aponta Marca┤■es com intervalo menor que o permitido    Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lIntMen ) .and. !lPort1510
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё PONTO DE ENTRADA                                             Ё
			Ё Chamado quando alguma marcacao for descartada em funcao do   Ё
			Ё parametro MV_DESPMIN.                                        Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( lPonaPo6Block )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Atualizo a Variavel cCusto para Uso no Ponto de Entrada	  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
				cCusto := Ponm010CcChk( cCusto )
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Troca Filiais para Integridade		                      Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
			    cFilAnt	:= IF( !Empty( cFilSRA ) , cFilSRA , cFilAnt )
				ExecBlock( "PONAPO6" , .F. , .F. )
				cFilAnt	:= cSvFilAnt
			EndIF
			
			( cQryMarcAlias )->( dbSkip() )
			Loop
		EndIF

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Carrega aMarcacoes                                          Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF Empty( aMarcacoes )
			aMarcacoes := Array( 01 , Array( ELEMENTOS_AMARC ) )
		EndIF
		aMarcacoes[ 01 , AMARC_DATA    	] := dData				  			//01 - Data da Marcacao
		aMarcacoes[ 01 , AMARC_HORA    	] := nHora				  			//02 - Hora da Marcacao
		aMarcacoes[ 01 , AMARC_ORDEM   	] := cP8Ordem			  			//03 - Ordem da Marcacao
		aMarcacoes[ 01 , AMARC_FLAG    	] := "E"				  			//04 - Flag (Origem) da Marcacao
		aMarcacoes[ 01 , AMARC_RECNO   	] := 0					   			//05 - Recno
		aMarcacoes[ 01 , AMARC_TURNO   	] := cP8Turno			   			//06 - Turno da Marcacao (Sera Carregado na PutOrdMarc())
		aMarcacoes[ 01 , AMARC_FUNCAO  	] := cFuncao			   			//07 - Funcao do Relogio
		aMarcacoes[ 01 , AMARC_GIRO    	] := cGiro				   			//08 - Giro do Relogio
		aMarcacoes[ 01 , AMARC_CC      	] := Ponm010CcChk( cCusto )			//09 - Centro de Custo da Marcacao
		aMarcacoes[ 01 , AMARC_APONTA  	] := "N"				   			//10 - Flag de Marcacao Apontada
		aMarcacoes[ 01 , AMARC_RELOGIO	] := cRelogio			  			//11 - Relogio da Marcacao
		aMarcacoes[ 01 , AMARC_TIPOMARC	] := cP8TpMarca			  			//12 - Flag de Tipo de Marcacao
		aMarcacoes[ 01 , AMARC_L_ORIGEM	] := .F.				  			//13 - Define Se a Marcacao Pode ou Nao ser (Re)Ordenada
		aMarcacoes[ 01 , AMARC_PERAPONTA] := cPerAponta			 			//15 - String de Data com o Periodo de Apontamento
		If lPort1510
			aMarcacoes[ 01 , AMARC_DATAAPO		] := CtoD('//')	  		   				//25 - Data de Apontamento
			aMarcacoes[ 01 , AMARC_NUMREP		] := cNumRep	  		   				//26 - Numero do REP
			aMarcacoes[ 01 , AMARC_TPMCREP		] := If(lIntMen,"D",Space(01))			//27 - Tipo de Marcacao no REP
			aMarcacoes[ 01 , AMARC_TIPOREG		] := "O"								//28 - Tipo de Registro
			aMarcacoes[ 01 , AMARC_MOTIVRG		] := If(lIntMen,cMotivo,cSpaceMotVrg)	//29 - Motivo da desconsideracao/inclusao
			aMarcacoes[ 01 , AMARC_EMPORG		] := cEmpOrg			   				//31 - Empresa Origem da marcacao
			aMarcacoes[ 01 , AMARC_FILORG		] := cFilSRA      		   				//32 - Filial Origem da marcacao
			aMarcacoes[ 01 , AMARC_MATORG		] := cMatricula    						//33 - Matricula Origem da marcacao
			aMarcacoes[ 01 , AMARC_DHORG		] := cDhOrg				   				//34 - Data/Hora Origem da marcacao
			aMarcacoes[ 01 , AMARC_IDORG		] := cIdOrg		   		   				//35 - Identificacao da Origem da marcacao

			If lMarcQryOpened
			   	nRecQry := ( cQryMarcAlias )->RECNO
		   		dbSelectArea(cAliasMarc)
		   		( cAliasMarc )->(dbGoTo(nRecQry))
				IF RecLock( cAliasMarc , .F. )
					( cAliasMarc )->RFE_FILORG := cFilSRA
					( cAliasMarc )->RFE_MATORG := cMatricula
					( cAliasMarc )->RFE_NATU   := "0"
					( cAliasMarc )->RFE_FLAG   := "1"
					( cAliasMarc )->( MsUnLock() )
				EndIf
				dbSelectArea(cQryMarcAlias)
			Else	
				IF RecLock( cQryMarcAlias , .F. )
					( cQryMarcAlias )->RFE_FILORG := cFilSRA
					( cQryMarcAlias )->RFE_MATORG := cMatricula
					( cQryMarcAlias )->RFE_NATU   := "0"
					( cQryMarcAlias )->RFE_FLAG   := "1"
					( cQryMarcAlias )->( MsUnLock() )
				EndIf
	   		EndIf
			
		EndIf

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Contador para Numero de Marcacoes Gravadas                  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		++nGravadas

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Grava o arquivo de marca┤■es.                               Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		PutMarcacoes( aMarcacoes , cFilSRA , cMatricula , "SP8" , .T., Nil, Nil, Nil, lWorkFlow )

		If lMarcQryOpened .And. aScan( aRegsRARFE, { |x| x[1] == SRA->( Recno() ) } ) == 0
			aAdd(aRegsRARFE, { SRA->( Recno() ) } )
		EndIf

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Posiciona na Proxima marca┤ao                               Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		( cQryMarcAlias )->( dbSkip() )

	End While

	If lMarcQryOpened
		(cQryMarcAlias)-> (dbCloseArea())
		RestArea( aGetArea )
	EndIf

End Sequence

cFilAnt := cSvFilAnt

Return( NIL )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁSelectSra	 Ё Autor ЁMarinaldo de Jesus   Ё Data Ё09/09/2004Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁFuncao para Selecionar as Informacoes do SRA				 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function SelectSra()

Local lSelectOk := .F. 

Local nField
Local uRet

Local aStruSRA			:= {}
Local aTempSRA			:= SRA->( dbStruct() )
Local aCposSRA			:= {}
Local cCatQuery			:= ""  
Local cQuery	 		:= ""
Local cQueryCond		:= ""
Local cSitQuery         := ""
Local cRecQuery         := ""
Local lChangeQry		:= .T.
Local nCont     		:= 0
Local nContField		:= 0    
Local nCateg			:= 0
Local nSitua			:= 0

For nCateg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nCateg,1)+"'"
	If ( nCateg+1) <= Len(cCategoria)
		cCatQuery += ","
	EndIf
Next nCateg

For nSitua:=1 to Len(cSituacoes)
	cSitQuery += "'" + Subs(cSituacoes,nSitua,1) + "'" 
	If (nSitua+1) <= Len(cSituacoes)
		cSitQuery += ","
	EndIf
Next nSitua

Begin Sequence

	IF !( lSraQryOpened )
		If lWorkFlow .And. nTipo == 1 .And. Len( aRegsRARFE ) == 0//Workflow e leitura de marcacoes
			Break
		EndIf
		SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_FILIAL+RA_TNOTRAB+RA_SEQTURN+RA_REGRA+RA_MAT" ) ) )
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Seta apenas os Campos do SRA que serao Utilizados           Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nContField	:= Len(aTempSRA)
		aAdd( aCposSRA , "RA_FILIAL"	)
		aAdd( aCposSRA , "RA_MAT" 		)	
		aAdd( aCposSRA , "RA_NOME"		)
		aAdd( aCposSRA , "RA_CC"		)
		aAdd( aCposSRA , "RA_TNOTRAB"	)
		aAdd( aCposSRA , "RA_SEQTURN"	)
		aAdd( aCposSRA , "RA_REGRA"  	)
		aAdd( aCposSRA , "RA_ADMISSA"  	)
		aAdd( aCposSRA , "RA_DEMISSA"  	)
		aAdd( aCposSRA , "RA_CATFUNC"  	)
		aAdd( aCposSRA , "RA_SITFOLH"  	)
		aAdd( aCposSRA , "RA_HRSEMAN" 	)
		aAdd( aCposSRA , "RA_AFASFGT" 	)
		aAdd( aCposSRA , "RA_RESCRAI"   )
		aAdd( aCposSRA , "RA_MSBLQL"    )
		aAdd( aCposSRA , "RA_CRACHA"    )
		aAdd( aCposSRA , "RA_PIS"    	)

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁVerifica e Seta os campos a mais incluidos no Mex             Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/				
		fAdCpoSra(aCposSra)			
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Ponto de Entrada para Campos do Usuario                      Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lPnm010CposBlock )
			IF ( ValType( uRet := ExecBlock("PNM010CPOS",.F.,.F.,aCposSRA) ) == "A" )
				IF Len( uRet ) >= Len( aCposSRA )
					aCposSRA := aClone(uRet)
					uRet	 := NIL
				EndIF
			EndIF
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Abandona o Processamento									   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lAbortPrint )
			aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
			Break
		EndIF

		For nField := 1 To nContField
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Abandona o Processamento									   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( lAbortPrint )
				aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
				Break
			EndIF
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Carrega os Campos do SRA para a Montagem da Query			   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF aScan( aCposSRA , { |x| x == AllTrim( aTempSRA[ nField , 1 ] ) } ) > 0
				aAdd( aStruSRA , aClone( aTempSRA[ nField ] ) )
			EndIF
		Next nField
		aCposSRA	:= aTempSRA := NIL
		nContField	:= Len( aStruSRA )
		cQuery := "SELECT "
		For nField := 1 To nContField
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Abandona o Processamento									   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( lAbortPrint )
				aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
				Break
			EndIF
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Inclui os Campos na Montagem da Query						   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cQuery += aStruSRA[ nField , 1 ] + ", "
		Next nField
		cQuery		:= SubStr( cQuery , 1 , Len( cQuery ) - 2 )
		
		cQueryCond	:= " FROM "
		cQueryCond	+= InitSqlName("SRA") + " SRA "
		cQueryCond	+= "WHERE "
		If lWorkFlow .And. nTipo == 1//Workflow e leitura de marcacoes
			For nCont := 1 To Len(aRegsRARFE)
				cRecQuery += "'" + cValToChar(aRegsRARFE[nCont,1]) + "'"
				If ( nCont+1 ) <= Len(aRegsRARFE)
					cRecQuery += "," 
				EndIf
			Next nCont 
			cQueryCond  += "SRA.R_E_C_N_O_ IN (" + Upper(cRecQuery) + ")"		
			cQueryCond	+= " AND "
		EndIf
		cQueryCond	+= "("
		cQueryCond	+=		"SRA.RA_DEMISSA='"+Space(Len(Dtos(dPerDe)))+"'"
		cQueryCond	+= 		" OR "
		cQueryCond	+= 		"SRA.RA_DEMISSA>='"+Dtos(dPerDe)+"'"
		cQueryCond	+= ")"	
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_ADMISSA<='"+Dtos(dPerAte)+"'"
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_FILIAL>='"+cFilDe+"'"
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_FILIAL<='"+cFilAte+"'"
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_TNOTRAB>='"+cTurnoDe+"'"	
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_TNOTRAB<='"+cTurnoAte+"'"
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_MAT>='"+cMatDe+"'"	
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_MAT<='"+cMatAte+"'"
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_NOME>='"+cNomeDe+"'"	
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_NOME<='"+cNomeAte+"'"
		cQueryCond	+= " AND "
		cQueryCond	+= " ( "
		cQueryCond	+= 		"SRA.RA_REGRA<>'"+cSpaceRegra+"'"
		cQueryCond	+= 		" AND "
		cQueryCond	+= 		" ( "
		cQueryCond	+= 			"SRA.RA_REGRA>='"+cRegDe+"'"	
		cQueryCond	+= 			" AND "
		cQueryCond	+= 			"SRA.RA_REGRA<='"+cRegAte+"'"
		cQueryCond	+= 		" ) "
		cQueryCond	+= " ) "
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_CC>='"+cCCDe+"'"	
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.RA_CC<='"+cCCAte+"'"     
		cQueryCond  += " AND "
		cQueryCond  += "SRA.RA_CATFUNC IN (" + Upper(cCatQuery) + ")"
		cQueryCond	+= " AND "
		cQueryCond  += "SRA.RA_SITFOLH IN (" + Upper(cSitQuery) + ")"			
		cQueryCond	+= " AND "
		cQueryCond	+= "SRA.D_E_L_E_T_=' ' "
		
		cQuery		+= cQueryCond
		cQuery		+= "ORDER BY "+SqlOrder( SRA->( IndexKey() ) )
		cQuery		:= ChangeQuery(cQuery)

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Abandona o Processamento									   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lAbortPrint )
			aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
			Break
		EndIF
		SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query
		IF ( lSraQryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),"SRA",.T.,.T.,.F.,.F.))
			For nField := 1 To nContField
				IF ( aStruSRA[nField,2] <> "C" )
					TcSetField("SRA",aStruSRA[nField,1],aStruSRA[nField,2],aStruSRA[nField,3],aStruSRA[nField,4])
				EndIF
			Next nField
			IF !( lWorkFlow )
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica o Total de Registros a Serem Processados            Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cQuery := "SELECT COUNT(*) QRYLASTREC "
				cQuery += cQueryCond
				cQuery := ChangeQuery(cQuery)
        		IF ( MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),"__QRYCOUNT",.T.,.T.,.F.,.F.))
					nSraLstRec := __QRYCOUNT->QRYLASTREC
					__QRYCOUNT->( dbCloseArea() )
					dbSelectArea( "SRA" )
            	Else
					aRecsBarG := {}
					CREATE SCOPE aRecsBarG FOR SRA->( Eval( bSraScope ) )
					MsAguarde( { || nSraLstRec := SRA->( ScopeCount( aRecsBarG , NIL , NIL , .F. ) ) } )
					SRA->( dbGotop() )
				EndIF	
			EndIF
		Else
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Restaura Arquivo Padrao e Ordem                             Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			ChkFile( "SRA" )
			SRA->( dbSetOrder( RetOrdem( "SRA" , "RA_FILIAL+RA_TNOTRAB+RA_SEQTURN+RA_REGRA+RA_MAT" ) ) )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Procura primeiro funcion═rio.                               Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			SRA->( MsSeek( cFilTnoDe , .T. ) )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica o Total de Registros a Serem Processados            Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF !( lWorkFlow )
				aRecsBarG := {}
				CREATE SCOPE aRecsBarG FOR SRA->( Eval( bSraScope ) )
				MsAguarde( { || nSraLstRec := SRA->( ScopeCount( aRecsBarG ) ) } )
			EndIF	
		EndIF
	Else
		SRA->( dbGotop() )
	EndIF

	IF !( lWorkFlow )
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Atualiza Regua de Processamento Para IncProcG2()			   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		BarGauge2Set( nSraLstRec )
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Incrementa Contador de Tempos                      		   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		++nCountTime
	EndIF

	lSelectOk := .T.

End Sequence

Return( lSelectOk  )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPonm010ApontaЁ Autor ЁMarinaldo de Jesus   Ё Data Ё09/09/2004Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁClassificacao e Apontamento das Marcacoes   				 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function Ponm010Aponta( lIncProc )

Local aAreaSP8		:= SP8->( GetArea("SP8") )
Local aAbonosPer	:= {}
Local cSvFilAnt		:= cFilAnt
Local lApHeDtm	 	:= .F.
Local lGetMarcAuto	:= .T.
Local lApontaOk		:= .T.

Local aLastApo
Local aMarcacoes
Local aMarcTot
Local aMarcDel
Local aMarcClone
Local aRecsMarcAutDele
Local aResult

Local cDsrAutPa
Local cPd
Local cPdEmpr
Local cFil
Local cTno
Local cMat
Local cSeq
Local cCc
Local cNome

Local dPerIGeA
Local dPerFGeA

Local lAjustMarc	

Local nX
Local nSerIni
Local nSerFim
Local nMinSize
Local nSizeaMcClo
Local nSizeaMarca
Local nMarc
Local nLoop			:= 1
Local nLoopFim      := 1
Local nPosIni		:= 0
Local nPosFim		:= 0

Local uPerIniDel
Local uPerFimDel
Local uRet
Local nLenCalend	:=	0
Local nOrdemData	:=	0

DEFAULT lIncProc := .T.

Begin Sequence

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Redefine variaveis.										  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	SRA->(;
				cFil 	:= RA_FILIAL	,;
				cTno 	:= RA_TNOTRAB	,;
				cMat 	:= RA_MAT		,;
				cSeq	:= RA_SEQTURN	,;
				cCC		:= RA_CC		,;
				cNome	:= RA_NOME		 ;
		 )
             
	lAjustMarc	:= ( ( PosSR6( cTno , cFil , "R6_MCIMPJC" , 01 ) == "2" ) ) 
	
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Movimenta a R┌gua de Processamento                           Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( lWorkFlow ) .and. !lMultThread

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Atualiza a Mensagem para a IncProcG1() ( Turnos )			   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( cFilTnoSeqOld == ( cFil + cTno + cSeq ) )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Atualiza o Filial/Turno/Sequencias Anteriores				   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			cFilTnoSeqOld := ( cFil + cTno + cSeq )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Atualiza a Mensagem para a BarGauge do Turno 				   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			//"Filial:"###"Turno:"###"Sequencia:"
			cMsgBarG1 := ( STR0097 + " " + cFil + " - " + STR0098 + " " + cTno + " - " + Left(AllTrim( PosAlias( "SR6" , cTno , cFil , "R6_DESC" , 1 , .F. ) ),50) + " - " + STR0104 + " " + cSeq )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Verifica se Houve Troca de Filial para Verificacai dos TurnosЁ
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF !( cLastFil == cFil )
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Atualiza o Filial Anterior								   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cLastFil := cFil
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Se Houver Interacao no Processamento   					   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lIncProc )
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Obtem o % de Incremento da 2a. BarGauge					   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					nIncPercG1 := SuperGetMv( "MV_PONINC1" , NIL , 5 , cLastFil )
					/*/                         
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Obtem o % de Incremento da 2a. BarGauge					   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					nIncPercG2 := SuperGetMv( "MV_PONINCP" , NIL , 5 , cLastFil )
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Realimenta a Barra de Gauge para os Turnos de Trabalho       Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF (;
							!( lSR6Comp );
							.or.;
							( nRecsBarG == 0 );
						)
						aRecsBarG := {}
						CREATE SCOPE aRecsBarG FOR ( R6_FILIAL == cLastFil .or. Empty( R6_FILIAL ) )
						nRecsBarG := SR6->( ScopeCount( aRecsBarG ) )
					EndIF
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Define o Contador para o Processo 1                          Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					--nCount1Time
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Define o Numero de Elementos da BarGauge                     Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					BarGauge1Set( nRecsBarG )
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Inicializa Mensagem na 1a BarGauge                           Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IncProcG1( cMsgBarG1 , .F. )
	   			EndIF
	   			/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Reinicializa a Filial/Turno Anterior                         Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cFilTnoOld := "__cFilTnoOld__"
            EndIF
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			ЁVerifica se Deve Incrementar a Gauge ou Apenas Atualizar a MenЁ
			Ёsagem														   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( lIncProcG1 := !( cFilTnoOld == ( cFil + cTno ) ) )
				cFilTnoOld := ( cFil + cTno )
			EndIF
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			ЁIncrementa a Barra de Gauge referente ao Turno				   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IncPrcG1Time( cMsgBarG1 , nRecsBarG , cTimeIni , .F. , nCount1Time , nIncPercG1 , lIncProcG1 )
		EndIF

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Se Houver Interacao no Processamento   					   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF ( lIncProc )
			/*/
			здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Movimenta a Regua de Processamento Principal            	   Ё
			юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) )
				IncPrcG2Time( STR0093 , nSraLstRec , cTimeIni , .F. , nCountTime , nIncPercG2 )	//'Apontadas...: '
			Else
				IncPrcG2Time( STR0094 , nSraLstRec , cTimeIni , .F. , nCountTime , nIncPercG2 )	//'Classificadas...: '
			EndIF
		EndIF
	
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Consiste controle de acessos e filiais validas               Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF SRA->(;
					!( cFil $ fValidFil() );
					.or.;
					!Eval( bAcessaSRA );
				)
			Break
		EndIF
	
	EndIF
	
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Reinicializa aTaPadrao Quando Nao for Compartilhada         Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF !( cFil == cFilOld ) //cFil eh Atribuida a cFilOld Na proxima Comparacao
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica o Periodo de Apontamento                           Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( cFil == cFilOld )
			IF !CheckPonMes( @dPerIni , @dPerFim , .F. , .T. , ( !( lWorkFlow ) .and. !( lChkPonMesAnt ) .and. !(lMultThread) ) , cFil )
				lChkPonMesAnt := .F.
				aAdd( aLogFile , STR0002 ) // '- Nao Foi Encontrado periodo de Apontamento para a Filial: '
				aAdd( aLogFile , STR0007 ) // '- A Leitura/Apontamento nao puderam ser concluidos. Favor Cadastrar o Periodo'
				IF !( lWorkFlow )
					Break
				EndIF	
			Else
				lChkPonMesAnt := .T.
			EndIF
			IF !fChkPer( dPerDe , dPerAte )
				aAdd( aLogFile , STR0006 ) // '- O Periodo Informado nos Parametros e invalido. Informe um Periodo Valido'
				IF !( lWorkFlow )
					lChkPonMesAnt := .F.
					Break
				EndIF	
			EndIF
		EndIF	
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Reinicializa a Tabela de Horario Padrao                     Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF xRetModo("SRA","SPJ",.F.)
			aTabPadrao := {}
		EndIF
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Verifica se Devera Carregar as Marcacoes Automaticas      emЁ
		Ё GetMarcacoes												  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		lGetMarcAuto := ( SuperGetMv( "MV_GETMAUT" , NIL , "S" , cFil ) == "S" )
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Verifica se o funcionario foi demitido antes do Per║odo     Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF SRA->(;
				( RA_SITFOLH == "D" );
				.and.;
				!Empty( RA_DEMISSA );
				.and.;
				( RA_DEMISSA < dPerIni );
			 )
    	Break
	EndIF

	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Define o Periodo para a Geracao das Marcacoes Automaticas e Ё
	Ё Para a Montagem do Calendario e Para o Apontamento das  Mar Ё
	Ё cacoes                                                      Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	dPerIGeA		:= dPerDe
	dPerFGeA		:= dPerAte
	IF SRA->( RA_ADMISSA > dPerDe .and. RA_ADMISSA <= dPerAte )
		dPerIGeA	:= SRA->RA_ADMISSA
	EndIF
	IF SRA->( RA_DEMISSA < dPerAte .and. !Empty( RA_DEMISSA ) )
		dPerFGeA	:= dDataBase
	EndIF
	dPerIGeA	:= Max( dPerIGeA , dPerDe  )
	dPerFGeA	:= Min( dPerFGeA , dPerAte )
	IF ( dPerFGeA < dPerIGeA )
		Break //Demissao Anterior aa data inicial
	EndIF

	//Quando o TXT lido pelo schedule possuir marcacoes do proximo periodo, essas marcacoes tambem serao lidas
	//e apontadas
	If lWorkflow
		If dPerDe < dPerIni
			nLoopFim := 2
		Else
			nLoopFim := 1
		EndIf
	EndIf
	
	For nLoop := 1 to nLoopFim
		aTabPadrao := {}

		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Cria Tabela de Horario Padrao do Funcionario                Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF SRA->( !CriaCalend(	If(nLoopFim == 1, dPerIni,(If(nLoop == 1, dPerDe, dPerIni)))		,;	//01 -> Data Inicial do Periodo
								If(nLoopFim == 1, dPerFim,(If(nLoop == 1, dPerAte, dPerFim)))		,;	//02 -> Data Final do Periodo
								cTno		,;	//03 -> Turno Para a Montagem do Calendario
								cSeq		,;	//04 -> Sequencia Inicial para a Montagem Calendario
								@aTabPadrao	,;	//05 -> Array Tabela de Horario Padrao
								@aTabCalend	,;	//06 -> Array com o Calendario de Marcacoes
								cFil		,;	//07 -> Filial para a Montagem da Tabela de Horario
								cMat		,;	//08 -> Matricula para a Montagem da Tabela de Horario
								cCc			,;	//09 -> Centro de Custo para a Montagem da Tabela
								NIL     	,;	//10 -> Array com as Trocas de Turno
								NIL			,;	//11 -> Array com Todas as Excecoes do Periodo
								NIL			,;	//12 -> Se executa Query para a Montagem da Tabela Padrao
								.T.			,;	//13 -> Se executa a funcao se sincronismo do calendario
								NIL			 ;	//14 -> Se Forca a Criacao de Novo Calendario
							  );
			     )
			aAdd(aLogFile, STR0046  + AllTrim(cTno) + '.')													// '- Foram encontradas inconsistencias na Tabela do Turno'
			SRA->( aAdd(aLogFile, STR0043  + AllTrim(cMat) + ' - ' + AllTrim(cNome) + STR0044 ) )			// '  As marca┤■es do funcionario '###' nao'
			aAdd(aLogFile, STR0047 )																		// '  serao classificadas. Verificar o castramento de Tabelas de Hor═rio para este Turno.'
			Break
		EndIF
	
	   	/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta Condicoes para verificacao das Marcacoes    AutomaticasЁ
		Ё que devera ser Desprezadas								   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( lGetMarcAuto )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Periodo Incicial											  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			uPerIniDel	:= GetInfoPosTab( CALEND_POS_LIM_MARCACAO , "1E" , dPerIGeA , aTabCalend )
			uPerIniDel	:= DataHora2Str( uPerIniDel[1] , uPerIniDel[2] )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Periodo Final    											  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			uPerFimDel	:= GetInfoPosTab( CALEND_POS_LIM_MARCACAO , "__LASTMARC__" , dPerFGeA , aTabCalend )
			uPerFimDel	:= DataHora2Str( uPerFimDel[1] , uPerFimDel[2] )
			/*/
			зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			Ё Condicao         											  Ё
			юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			bCondDelAut	:= { |cDataHora| cDataHora := DataHora2Str( P8_DATA , P8_HORA ) , ( ( cDataHora >= uPerIniDel ) .and. ( cDataHora <= uPerFimDel ) ) }
		EndIF
	    
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Inicio do Processo de Classificacao das Marcacoes           Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF (;
					( nAponta == 1 );//1=Apontamento
					.or.;
					( nAponta == 4 );//4=Marc. e Ref.
					.or.;
					( nAponta == 5 );//5=Todos
				) 
	
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica a Troca de Filial                                  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( cFil == cFilOld )
		            
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Atualiza cFilOld                                            Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					cFilOld := cFil //A Atribuicao deve ser Feita Aqui pois eh a ultima comparacao
					
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Carrega Codigos de Eventos.                                 Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) ) //2=Apontamento;3=Ambos
						lApHeDtm	:= ( SuperGetMv( "MV_APHEDTM" , NIL , "N" , cFil ) == "S" )
				        cFilSP9		:= fFilFunc("SP9") //-- Obtem a Filial de Eventos
						//-- Nao carregar novamente o cadastro de eventos qdo o mesmo for compartilhado
						IF ( !Empty( cFilSP9 ) .or. ( Len( aCodigos ) == 0 ) )
							aCodigos := {}
							IF !( fCargaId( @aCodigos , cFilSP9 , .F. ) )
								aAdd(aLogFile, STR0042  + AllTrim(cFil) + '.')													// '- Nao foram encontrados eventos cadastrados para a filial '
								SRA->( aAdd(aLogFile, STR0043  + AllTrim(cMat) + ' - ' + AllTrim(cNome) + STR0044 ) )		// '  As marca┤■es do funcionario '###' nao'
								aAdd(aLogFile, STR0045 )																		// '  serao classificadas. Verificar o cadastramento de Eventos para esta filial.'
								Break
							EndIF
							cDsrAutPa	:= PosSP9( "036N" , cFilOld , "P9_CODIGO" , 2 ) //Evento DSR Mes Anterior
		   					cPd			:= PosSP9( "016A" , cFilOld , "P9_CODIGO" , 2 ) //Evento Desc. Ref.Parte Func.
	       					cPdEmpr		:= PosSP9( "015A" , cFilOld , "P9_CODIGO" , 2 ) //Evento Desc. Ref.Parte Empresa
						EndIF 
		            EndIF
	
				EndIF
	
		         /*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica se obtem marca┤■es fora do Periodo 				  Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		        /*
		        If lGetMcNoOrdem
	            	GetMarcOpc(	@aMarcacoes						,;	//01 -> Marcacoes dos Funcionarios
								dPerIni - 7						,;	//02 -> Periodo Inicial
								dPerFim + 7						,;	//03 -> Periodo Final
								cFil							,;	//04 -> Filial
								cMat							,;	//05 -> Matricula
								cTno							,;	//06 -> Turno
								cSeq							,;	//07 -> Sequencia de Turno
								cCc								,;	//08 -> Centro de Custo 
								"SP8" 						    ; //09 -> Obtem as marcacoes do Alias conforme o periodo considerado.
							  )   
	            Else 
	            */
			        /*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Cria array com as marca┤■es do Periodo para o funcion═rio.  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF !GetMarcacoes(	@aMarcTot	 		,;	//01 -> Marcacoes dos Funcionarios
										@aTabCalend			,;	//02 -> Calendario de Marcacoes
										NIL					,;	//03 -> Tabela Padrao
										NIL					,;	//04 -> Turnos de Trabalho
										NIL 				,;	//05 -> Periodo Inicial
										NIL					,;	//06 -> Periodo Final
										NIL					,;	//07 -> Filial
										NIL					,;	//08 -> Matricula
										NIL					,;	//09 -> Turno
										NIL					,;	//10 -> Sequencia de Turno
										NIL					,;	//11 -> Centro de Custo
										NIL					,;	//12 -> Alias para Carga das Marcacoes
										NIL					,;	//13 -> Se carrega Recno em aMarcacoes
										NIL					,;	//14 -> Se considera Apenas Ordenadas
										NIL					,;  //15 -> Verifica as Folgas Automaticas
										NIL					,;  //16 -> Se Grava Evento de Folga Mes Anterior
										lGetMarcAuto		,;	//17 -> Se Carrega as Marcacoes Automaticas
										@aRecsMarcAutDele	,;	//18 -> Registros de Marcacoes Automaticas que deverao ser Deletados
										bCondDelAut			,;	//19 -> Bloco para avaliar as Marcacoes Automaticas que deverao ser Desprezadas
										.F.					,;	//20 -> Se Considera o Periodo de Apontamento das Marcacoes
										NIL					,;	//21 -> Se Efetua o Sincronismo dos Horarios na Criacao do Calendario
										.T.					 ;	//22 -> Se carrega as marcacoes desconsideradas (Uso com lPort1510)
								 	)
						aAdd(aLogFile, STR0118  + AllTrim(cTno) + '.')													// '- Nao Foi Possivel Carregar as Marcacoes do Funcionario'
						SRA->( aAdd(aLogFile, STR0043  + AllTrim(cMat) + ' - ' + AllTrim(cNome) + STR0044 ) )			// '  As marca┤■es do funcionario '###' nao'
						aAdd(aLogFile, STR0119 )																		// '  serao classificadas/apontadas.'
						Break
					EndIF
	            //Endif
		        /*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Copia de aMarcacoes para Comparacao na Saida                Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				aMarcClone := aClone( aMarcTot )
				
				If lPort1510
					aMarcacoes := {}
					aMarcDel   := {}
					aScan( aMarcTot, { |x| If (x[AMARC_TPMCREP] == "D",aAdd(aMarcDel,aClone(x)),aAdd(aMarcacoes,aClone(x))) } )
				Else
					aMarcacoes := aMarcTot
				EndIf
		
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Aborta o processamento caso seja pressionado Alt + A         Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lAbortPrint )
					aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
					Break
				EndIF
	
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				ЁPonto de Entrada Para Array a Marcacoes antes da Ordenacao dasЁ
				ЁMarcacoes, Antes do Apontamento e Antes de Gravar no SP8.     Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lPonapo1Block )
					IF ( ValType( uRet := ExecBlock( "PONAPO1" , .F. , .F. , aMarcacoes ) ) == "A" )
						aMarcacoes	:= aClone( uRet )
						uRet		:= NIL
					EndIF
				EndIF
	
				If lPort1510 .and. !Empty(aMarcDel)
					For nMarc := 1 to Len(aMarcDel)
						aAdd( aMarcacoes , aClone(aMarcDel[nMarc]) )
					Next nMarc
				EndIf
	
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Ordena as marca┤■es                                         Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				PutOrdMarc( @aMarcacoes , aTabCalend , ( ( nReaponta == 1 ) .or. ( nReaponta == 3 ) ), lAjustMarc, dPerIGeA, dPerFGeA, cFil, cMat )
	
				If lPort1510 .and. !Empty(aMarcDel)
					aMarcTot   := aMarcacoes
					aMarcacoes := {}
					aMarcDel   := {}
					aScan( aMarcTot, { |x| If (x[AMARC_TPMCREP] == "D",aAdd(aMarcDel,aClone(x)),aAdd(aMarcacoes,aClone(x))) } )
				EndIf
	
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Gera marca┤oes Autom═ticas.                                 Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/                        
				aMarcAux:={}
				PutMarcAuto( aTabCalend , @aMarcacoes , dPerIGeA , dPerFGeA , cFil, Nil, NIl, @aMarcAux )
		        
				//-- Inclui ocorrencias de marcacoes nЦo geradas
				If !Empty(aMarcAux)
					AADD(aMarcNoGer,{cMat + "-" + cNome, aMarcAux})        
				EndIf
				
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				ЁPonto de Entrada Para Array a Marcacoes Apos Ordenado e Com asЁ
				ЁMarcacoes Automaricas Antes do Apontamento e Antes de   GravarЁ
				Ёno SP8                                                        Ё				
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lPonaPo5Block )
					IF ( ValType( uRet := ExecBlock("PONAPO5" , .F. , .F. , { aMarcacoes , aTabcalend } ) ) == "A" )
						aMarcacoes	:= aClone(uRet)
						uRet 		:= NIL
					EndIF
				EndIF
		        
				/*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Troca Filiais para Integridade		                      Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
				cFilAnt := IF( !Empty( cFil ) , cFil , cFilAnt )
		
				IF (;
						( nTipo == 2 );	//2=Apontamento
						.or.;
						( nTipo == 3 );	//3=Ambos
					 )
	
					aResult := {}
	
				    /*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Quando o Apontamento nao for pela data da Marcacao e nao  forЁ
					Ё forcado o Reapontamento, carrega os Eventos que ja Haviam  siЁ
					Ё do Apontados e que nao Sofreram  alteracoes.				   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF (;
							!( lApHeDtm );
							.and.;
							(;
								( nReaponta == 2 );
								.or.;
								( nReaponta == 4 );
							 );
						)	 
						aLastApo := GetLastApo( If( nLoopFim == 1, dPerIGeA,( If( nLoop == 1, dPerIGeA, If( lLimitaDataFim, Min( dDataBase, dPerIni ), dPerIni ) ) ) ) , If( nLoopFim == 1, dPerFGeA,( If( nLoop == 1, dPerFGeA, If( lLimitaDataFim, Min( dDataBase, dPerFim ), dPerFim ) ) ) ) )
						GetNewResult( @aResult , aLastApo , aMarcacoes , aTabCalend )
					EndIF	
	
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Verifica param.Turno se a 1a.Falta ┌ DSR e                  Ё
					Ё Verifica as datas de Excecoes quando for 1a.Falta=Folga     Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					fDiasFolga( aClone( aMarcacoes ) , @aTabCalend , dPerIni , dPerFim , cDsrAutPa )
	
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Efetua o apontamento das marca┤■es                          Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					dPerFGeA	:= Min( dDataBase , dPerFGeA )
					IF !Aponta(	dPerIGeA	,;	//01 - Periodo Inicial do Apontamento
								dPerFGeA	,;	//02 - Periodo Final do Apontamento
								@aMarcacoes	,;	//03 - Array com as Marcacoes dos Funcionarios
								aTabCalend	,;	//04 - Array com o Calendario de Marcacoes
								cFil		,;	//05 - Filial do Funcionario
								cMat		,;	//06 - Matricula do Funcionario
								aCodigos	,;	//07 - Array com os Eventos do Ponto
								@aResult	,;	//08 - Array com os Resultados Dia a Dia
								.T.			,;	//09 - Gravar Apontamento
								.F.			,;	//10 - Se Permite interrupcao durante o Processamento (HELP)
								@aLogFile	,;	//11 - Array com os Logs de Apontamento
								@aAbonosPer	 ;	//12 - Array com Todos os Abonos do Periodo (Por Referencia)
							   )
						SRA->( aAdd( aLogFile , STR0050 + STR0051 + AllTrim(cMat) + ' - ' + cFil+'/'+AllTrim( cNome ) + "."  ) ) // '- Nao foi possivel realizar o apontamento das marcacoes do' ###'funcionario '
					EndIF
					
				EndIF
				
				If lPort1510 .and. !Empty(aMarcDel)
					For nMarc := 1 to Len(aMarcDel)
						aAdd( aMarcacoes , aClone(aMarcDel[nMarc]) )
					Next nMarc
				EndIf
		
			    /*/
				зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Verifica se Houve alteracao para efetuar a gravacao         Ё
				юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF !( ArrayCompare( aMarcClone , aMarcacoes ) )
			    	/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Deleta os Registros de Marcacoes Automaticas que foram  recarЁ
					Ё regadas													   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF !( lGetMarcAuto )
						PonDelRecnos( "SP8" , aRecsMarcAutDele , bCondDelAut )
					EndIF
			    	/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Procura o Elemento inicial para a Gravacao das Marcacoes    Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					nSizeaMcClo		:= Len( aMarcClone )
					nSizeaMarca		:= Len( aMarcacoes )
					nMinSize		:= Min( nSizeaMcClo , nSizeaMarca )
	   				/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					ЁGrava as Marcacoes no SP8         						  	  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF ( nMinSize > 0 )
						For nX := 1 To nMinSize
							IF !( ArrayCompare( aMarcClone[ nX ] , aMarcacoes[ nX ] ) )
			    				/*/
								зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								Ё Grava Apenas o que foi Alterado							  Ё
								юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
								PutMarcacoes( { aMarcacoes[ nX ] } , cFil , cMat , "SP8" , .F., Nil, Nil, Nil, lWorkFlow )
							EndIF
						Next nX
						/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Grava as Novas informacoes                                  Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						IF ( ( nX > nMinSize ) .and. ( nMinSize < nSizeaMarca ) )
							PutMarcacoes( aMarcacoes , cFil , cMat , "SP8" , .F. , NIL , nX, Nil, lWorkFlow )
						EndIF
					Else
	    				/*/
						зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						Ё Grava Todas as Marcacoes        							  Ё
						юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
						PutMarcacoes( aMarcacoes , cFil , cMat , "SP8" , .F., Nil, Nil, Nil, lWorkFlow )
					EndIF
			    	/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Reinicializa aMarcClone									  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					aMarcClone := {}
				EndIF
	
				If lPort1510 .and. !Empty(aMarcDel)
					aMarcTot   := aMarcacoes
					aMarcacoes := {}
					aMarcDel   := {}
					aScan( aMarcTot, { |x| If (x[AMARC_TPMCREP] == "D",aAdd(aMarcDel,x),aAdd(aMarcacoes,x)) } )
				EndIf	
	
			    /*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Ponto de Entrada Para Array a Marcacoes apos Gravar o SP8    Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lPonapo2Block )
					IF ( ValType( uRet := ExecBlock( "PONAPO2" , .F. , .F. , { aMarcacoes , aTabcalend } ) ) == "A" )
						aMarcacoes	:= aClone( uRet )
						uRet		:= NIL
					EndIF
				EndIF
				
				/*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Executa o Ponto de Entrada Que Deixou de Ser Executado     noЁ
				Ё Apontamento												   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				IF ( lPonaPo3Block )
					ExecBlock( "PONAPO3" , .F. , .F. , { aClone( aMarcacoes ) , aClone( aTabCalend ) } , .F. )
				EndIF
		
			    /*/
				здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				Ё Restaura Filial de entrada da Rotina						   Ё
				юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
				cFilAnt	:= cSvFilAnt 
	
		    EndIF
	
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Final do Processo de Classificacao das Marcacoes            Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Inicio do Processo de Classificacao das Refeicoes           Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
			IF ( ( nAponta == 2 )  .or. ( nAponta == 4 ) .or. ( nAponta == 5 ) ) //2=Refeicoes;4=Marc e Ref ;5=Todos
			
				IF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) ) //2=Apontamento 3=Ambos
		
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Carrega Tabela de Refeicao                                  Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF ( cFil <> cFilRefAnt )
						cFilRefAnt := cFil
						IF !U_fTabRef( @aTabRef , fFilFunc("SP1") )
							//--Registra Inconsistencia
							IF ( aScan( aLogFile , { |x| ( x == STR0095 ) } ) == 0 )
								aAdd(aLogFile, STR0095 )			// '*** ATENCAO: APONTAMENTO NAO CONCLUIDO ***'
								aAdd(aLogFile, STR0079 )  	  		// 'Tabela de Refeicao Inconsistente:'
								aAdd(aLogFile, STR0082 + "ZZ")		//'- Tipo de Refeicao Nao Cadastrado: '
							EndIF	
							IF ( nAponta == 2 )
								lApontaOk := .F.
							EndIF
							Break
						EndIF
					EndIF
	
					nLenCalend	:=	Len(aTabCalend)
					nOrdemData	:= aTabCalend[nLenCalend,CALEND_POS_ORDEM]
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Estabelece Datas para Inicio e Final do Per║odo            Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					If ( ( ( nPosIni := aScan( aTabCalend, { |x| x[1] == dPerDe } ) ) > 0 ) .And. ( ( nPosFim := aScan( aTabCalend, { |x| x[2] == nOrdemData } ) ) > 0 ) .And. ( Len( aTabCalend ) >= nPosFim + 3 ) )
						nSerIni := __fDhtoNS( aTabCalend[ nPosIni , CALEND_POS_LIM_MARCACAO , 1 ], aTabCalend[ nPosIni, CALEND_POS_LIM_MARCACAO , 2 ] )
						nPosFim	+= 3
						nSerFim := __fDhtoNS( aTabCalend[ nPosFim , CALEND_POS_LIM_MARCACAO , 1 ], aTabCalend[ nPosFim ,CALEND_POS_LIM_MARCACAO , 2 ] )
						//-- Quando Ultima Sequencia da Tabela Tiver Horario Zerado, soma mais um dia
						IF ( aTabCalend[ nPosFim , CALEND_POS_HORA ] == 0 )
							++nSerFim
						EndIF					
					Else
						nSerIni := __fDhtoNS( aTabCalend[ 1 , CALEND_POS_LIM_MARCACAO , 1 ], aTabCalend[ 1, CALEND_POS_LIM_MARCACAO , 2 ] )
						nSerFim := __fDhtoNS( aTabCalend[Len(aTabCalend),CALEND_POS_LIM_MARCACAO,1] , aTabCalend[Len(aTabCalend),CALEND_POS_LIM_MARCACAO,2] )
						//-- Quando Ultima Sequencia da Tabela Tiver Horario Zerado, soma mais um dia
						IF ( aTabCalend[ Len( aTabCalend ) , CALEND_POS_HORA ] == 0 )
							++nSerFim
						EndIF
					EndIf	
					/*/
					зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					Ё Classifica as Refeicoes dos Funcionarios                    Ё
					юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IF !U_fGeraRef( aTabCalend , cFil , cMat , nSerIni , nSerFim , ( ( nReaponta == 2 ) .or. ( nReaponta == 3 ) ) , cPd , cPdEmpr )
					 	//--Registra Inconsistencia  
			      	    aAdd(aLogFile, "" )
					    aAdd(aLogFile, STR0095 )      // '*** ATENCAO: APONTAMENTO NAO CONCLUIDO ***'
						IF ( nAponta == 2 )
							lApontaOk := .F.
						EndIF
						Break
					EndIF
	
				EndIF	
	
			EndIF
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Final do Processo de Classificacao das Refeicoes            Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	Next nLoop

End Sequence

cFilAnt := cSvFilAnt
RestArea( aAreaSP8 )

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Numero de Funcionarios Processados						  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
++nFuncProc

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Verifica se Deve continuar o Processamento				  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF ( lApontaOk )
	lApontaOk := (;
						!( lAbortPrint );
						.and.;
						( lChkPonMesAnt );
				 )
EndIF

Return( lApontaOk )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetDespMin   Ё Autor ЁMarinaldo de Jesus   Ё Data Ё09/09/2004Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁRetorna Conteudo Valido Referente ao parametro MV_DESPMIN	 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetDespMin()
Return( Min( __Min2Hrs( Val( SuperGetMv("MV_DESPMIN",NIL,"0") ) ) , 0.59 ) )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPonm010CcChk Ё Autor ЁMarinaldo de Jesus   Ё Data Ё15/09/2004Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁVerifica se o Centro de Custo do Relogio eh Valido       	 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁUso       ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function Ponm010CcChk( cCusto )

IF Empty( cCusto )				// Se nao Tiver Centro de Custo
	cCusto := SP0->P0_CC		//Assume o Cadastrado no Relogio
	IF Empty( cCusto )      	//Caso Contrario
		cCusto := SRA->RA_CC	//Assume o Centro de Custo do SRA
	ElseIF !( Upper( AllTrim( cCusto ) ) == Upper( AllTrim( PosAlias( cAliasCc , cCusto , cFilSRA , cCampoCc , nOrdemCc , .F. ) ) ) )
		cCusto := SRA->RA_CC	//Assume o Centro de Custo do SRA Se o Centro de Custo nao Estiver Cadastrado
	EndIF
ElseIF !( Upper( AllTrim( cCusto ) ) == Upper( AllTrim( PosAlias( cAliasCc , cCusto , cFilSRA , cCampoCc , nOrdemCc , .F. ) ) ) )
	cCusto := SP0->P0_CC		//Assume o Cadastrado no Relogio
	IF Empty( cCusto )      	//Caso Contrario
		cCusto := SRA->RA_CC	//Assume o Centro de Custo do SRA
	ElseIF !( Upper( AllTrim( cCusto ) ) == Upper( AllTrim( PosAlias( cAliasCc , cCusto , cFilSRA , cCampoCc , nOrdemCc , .F. ) ) ) )
		cCusto := SRA->RA_CC	//Assume o Centro de Custo do SRA Se o Centro de Custo nao Estiver Cadastrado
	EndIF
EndIF

Return( cCusto )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё fGeraRef Ё Autor Ё Mauricio MR           Ё Data Ё 02/08/01 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Classificar as marcacoes de refeicoes                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
User Function fGeraRef( aTabCalend , cFil , cMat , nSerIni , nSerFim , lReaponta , cPdPar , cPdEmprPar )
                                                                                    
Local aArea			:= GetArea()	
Local aStruSP5		:= SP5->( dbStruct() )       //Colocar no Inicio do Programa 
Local aAreaSP5		:= SP5->(GetArea())
Local cAliasSP5		:= 'SP5'
Local cFilMat		:= ""
Local cSvFilAnt		:= cFilAnt  
Local uRet			

//-- Marcacoes de Refeicao 
Local aCampos		:=	{}	 
Local aLenCampos	:=	0 
//-- Query
Local nContField	:=	0   
Local cQuery		:= ''
Local nX			:=	0
Local nCountReg		:=	0 
Local nPosCalend	:=	0  
//-- Identificacao da Refeicao
Local cCodRef		:=	'' 
Local cSeqRef		:=	''
Local cTipoRef		:=	''
Local cGeraFol		:=	''
Local cPD			:=	''
Local cPDEmpr		:=	''
Local nSeqMarc		:=	0   
Local nValref		:=	0
Local nDescFun		:=	0
Local nSerMarc		:=  0     
Local cRelogio		:= ''
Local dDataApo		:= CTOD("//")

//-- Variaveis auxiliares para buscar a Identificacao das Refeicoes
Local cData			:=	''
Local cHora			:=	'' 
Local cHoraAux		:=	''
Local cTipoAnt		:=	''
Local aTabRef		:=	{}   //Tabela com as Informacoes de Identificacao de Refeicao
Local aContSeq		:=	{}   //Array contador de Seq de Marcacao por Data/Tipo
Local nPosTipo		:=	0
Local lRet			:=	.T.
Local lSp5QryOpened	:= .F.

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Troca Filial para Integridade								  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
cFilAnt	:= IF( !Empty( cFil ) , cFil , cFilAnt )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria array com as marca┤■es do Periodo para o funcion═rio.  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aMarcRef := {}
SP5->( dbSetOrder( RetOrdem( "SP5" , "P5_FILIAL+P5_MAT+DTOS(P5_DATA)+STR(P5_HORA,5,2)" ) ) )

IF !( lExInAs400 )
	cInicio		:= Dtos( aTabCalend[ 01 , 01 ] - 7 )
	cFinal		:= Dtos( aTabCalend[ Len(aTabCalend) , 01 ] + 7 )
	cAliasSP5	:= "QSP5"
	nContField	:= Len(aStruSP5)
	cQuery := "SELECT "     
	For nX := 1 To nContField
        cQuery += aStruSP5[ nX , 01 ] + ", "
	Next nX               
	cQuery += "R_E_C_N_O_ RECNO "
	cQuery += "FROM "+InitSqlName("SP5")+" SP5 "
	cQuery += "WHERE SP5.P5_FILIAL='"+SRA->RA_FILIAL+"' AND "
	cQuery += "SP5.P5_MAT='"+SRA->RA_MAT+"' AND "
	cQuery += "SP5.P5_DATA>='"+cInicio+"' AND "
	cQuery += "SP5.P5_DATA<='"+cFinal+"' AND "
	cQuery += "SP5.D_E_L_E_T_=' ' "
	cQuery += "ORDER BY "+SqlOrder( SP5->( IndexKey() ) )
	cQuery := ChangeQuery(cQuery)
	IF ( lSp5QryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSP5,.T.,.T.,.F.,.F.))
		For nX := 1 To nContField
			IF ( aStruSP5[nX][2] <> "C" )
				TcSetField(cAliasSP5,aStruSP5[nX][1],aStruSP5[nX][2],aStruSP5[nX][3],aStruSP5[nX][4])
			EndIF
		Next nX
	EndIF
EndIF	
IF !( lSp5QryOpened )
	cAliasSP5 := "SP5"
EndIF

cFilMat := ( cFil + cMat )
	
IF !( lSp5QryOpened )
	(cAliasSP5)->( MsSeek( cFilMat , .F.) )
EndIF
//--Carrega as Marcacoes de Refeicao do Filial + Mat para o Array aCampos	
While (cAliasSP5)->( !Eof() .and. ( cFilMat == P5_FILIAL + P5_MAT ) )

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Aborta o processamento caso seja pressionado Alt + A         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IF ( lAbortPrint )
		aAdd(aLogFile, STR0028  + Dtoc(MsDate()) + ', as ' + Time() + ' ...') // '- Cancelado pelo Operador em '
		Exit
	EndIF
		
	//-- Ignora marca┤■es fora do Per║odo
	IF (cAliasSP5)->( nSerMarc := __fDhtoNS(P5_DATA,P5_HORA) ) < nSerIni .or. nSerMarc > nSerFim
		(cAliasSP5)->( dbSkip() )
		Loop
	EndIF  
	aAdd(aCampos, Array( 16 ) )             					//-- ** Array aCampos **
 	nLenCampos := Len( aCampos )
	(cAliasSP5)->(aCampos[nLenCampos,01] := P5_DATA			)	//-- 01 Data 
	(cAliasSP5)->(aCampos[nLenCampos,02] := P5_HORA			)	//-- 02 Hora 
	IF !( lSp5QryOpened )
		(cAliasSP5)->(aCampos[nLenCampos,03] := Recno() )	//-- 03 Recno em SP5					
	Else
		(cAliasSP5)->(aCampos[nLenCampos,03] := RECNO	)	//-- 03 Recno em SP5
	EndIF

	(cAliasSP5)->(aCampos[nLenCampos,04] := P5_CC  			)	//-- 04 Centro de Custo
	(cAliasSP5)->(aCampos[nLenCampos,05] := P5_RELOGIO 		)	//-- 05 Relogio
	(cAliasSP5)->(aCampos[nLenCampos,06] := P5_FLAG    		)	//-- 06 Flag Origem Marc  
 	(cAliasSP5)->(aCampos[nLenCampos,07] := P5_SEQ    	   		)	//-- 07 Seq. Refeicao  
	(cAliasSP5)->(aCampos[nLenCampos,08] := P5_TIPOREF    		)	//-- 08 Tipo Refeicao  
	(cAliasSP5)->(aCampos[nLenCampos,09] := P5_GERAFOL   		)	//-- 09 Gerar p/folha  
 	(cAliasSP5)->(aCampos[nLenCampos,10] := P5_PD   			)	//-- 10 Cod. Desc. Ref. Func. 
  	(cAliasSP5)->(aCampos[nLenCampos,11] := P5_VALREF   		)	//-- 11 Valor da Refeicao
	(cAliasSP5)->(aCampos[nLenCampos,12] := P5_APONTA   		)	//-- 12 Flag de Apontamento
   	(cAliasSP5)->(aCampos[nLenCampos,13] := P5_CODREF  		)	//-- 13 Cod. da Refeicao
    (cAliasSP5)->(aCampos[nLenCampos,14] := P5_PDEMPR 			)	//-- 14 Cod. Desc. Ref. Empresa 
	(cAliasSP5)->(aCampos[nLenCampos,15] := P5_DESCFUN			)	//-- 15 Desc. Ref. Funcionario
	(cAliasSP5)->(aCampos[nLenCampos,16] := P5_DATAAPO			)	//-- 16 Data de Apontamento  
	(cAliasSP5)->( dbSkip() ) 
		
End While

IF ( lSp5QryOpened )
   ( cAliasSP5 )->( dbCloseArea() )
   dbSelectArea( "SP5" )
EndIF

//-- Indexa as Marcacoes de Refeicao  por Data + Hora
aSort(@aCampos,,,{|x,y| DtoS(x[1])+StrTran(StrZero(x[2],5,2),'.','') < DtoS(y[1])+StrTran(StrZero(y[2],5,2),'.','')})

//-- Inicia a Gravacao das Informacoes de Identificacao das Refeicoes
SP5->( dbSetOrder( RetOrdem( "SP5" , "P5_FILIAL+P5_MAT+DTOS(P5_DATA)+STR(P5_HORA,5,2)" ) ) )

//-- Inicializa as variavies auxiliares
nLenCampos 	:= 	Len( aCampos )  	//-- Total de Marcacoes de Refeicoes
cData		:= 	''               	//-- Variavel para verificacao de quebra de Data
cHora       := 	'' 					//-- Variavel para verificacao de quebra de Hora
cHoraAux	:= 	''

//-- Corre Todas as Marcacoes de Refeicoes para Identificar o Tipo de Refeicao
For nX := 1 to nLenCampos 

	//-- Se Nao Reaponta e Aponta ='S' desconsidera para efeito de classificacao
	//-- da refeicao
	IF !lReaponta .and. aCampos[ nX , 12 ] == "S"
		Loop
	EndIF

	//-- Se quebra de Data 
	If cData <> Dtos( aCampos[ nX,1 ] )
	   //-- Posiciona na Tabela Calendario (Data)  para obter o Codigo de Ref. da Data
		IF ( nPosCalend := aScan( aTabCalend, {|x| (x[17,1] == aCampos[nX,1] .and. x[17,2] >= aCampos[nX,2]) .OR. (x[17,1] > aCampos[nX,1]) } ) ) > 0
			//-- Obtem o Codigo de Refeicao da Data da Marcacao lida na TabCalend
			cCodRef	:=	aTabCalend[nPosCalend][18]
			dDataApo:=	aTabCalend[nPosCalend][CALEND_POS_DATA_APO]
		EndIF	
	Endif

	//Inicializa variavel auxiliar para conter a Hora da Refeicao  
	cHoraaux :=	Str( aCampos[ nX,2 ],5,2 )
	
	//-- Se Codigo de Refeicao em Branco Nao houve controle sobre a Marcacao da Refeicao
	//-- gera Valores Padrao  ("ZZ" - Outros)
	If Empty(cCodRef)  
	   cSeqRef		:=	''
	   cTipoRef		:=	'ZZ'
	   cGeraFol		:=	'S'
	   cPD			:=	cPdPar
       cPDEmpr		:=	cPdEmprPar
	   nValRef		:=	0
	   nDescFun		:=	0
	   dDataApo		:=  CTOD("//")
	Else  
	   //Se marcacao gerada pela Leitura do Relogio                                
	   If aCampos[nX,6] == 'E'  
		    cRelogio:=	aCampos[nX,5]
			//Identifica a Refeicao na Data/Hora marcada (Somente Checa Refeicoes Geradas)
		    If Empty(Len(aTabRef:=Aclone(U_fIdentRef(aTabCalend,cHoraAux,cCodRef,Dtoc( aCampos[ nX,1 ] ), cRelogio  )))) 
		    	//Nao Encontrou a Tabela de Refeicao /Tipo de Refeicao de Acordo com o Codigo passado   
			    lRet:= .F.
				Exit
			Endif            
		    
           	//-- Iguala Conteudo de Variaveis utilizadas para atualizacao de campos
           	//-- Conteudo de aTabRef
	   		//----	{P1_Seq, P1_TipoRef, P1_Horaini, P1_HoraFim, P1_GeraFol, P1_PD, PM_ValRef, PM_PDEMPR, PM_DESCFUN}  
			cSeqRef		:=	aTabRef[1]
			cTipoRef	:=	aTabRef[2]
			cPD			:=	aTabRef[6] 
			nValRef		:=	aTabRef[7]
			cPDEmpr		:=	aTabRef[8]  
			nDescFun	:=	aTabRef[9]   
			 
   			//-- Se o Valor da Refeicao Nao For Nulo e Nao Houver Desconto do Funcionario
   			//-- Flag serah setado para Nao descontar o valor da refeicao na Folha de Pagto.
   			If !Empty(nValRef) .and. Empty(nDescFun)
   	  			cGeraFol	:="N"  
   			Else
   				cGeraFol	:=	aTabRef[5]	    
   			Endif
			 			 	
	   Else
	   		//-- Marcacoes Cadastradas pelo Usuario sao Regravadas 
			cSeqRef		:=	aCampos[nX,07]
			cTipoRef	:=	aCampos[nX,08]
			cGeraFol	:=	aCampos[nX,09]
			cPD	   		:=	aCampos[nX,10] 
			nValRef		:=	aCampos[nX,11]
			cCodRef		:=  aCampos[nX,13]
			cPDEmpr		:=	aCampos[nX,14]
			nDescFun	:=	aCampos[nX,15]
			dDataApo	:=	aCampos[nX,16]
	   Endif
	Endif
	//--Iguala Variaveis verificadoras de quebra Data/Hora
	cData 	:= Dtos( aCampos[ nX,1 ] )  
	cHora 	:= Str( aCampos[ nX,2 ],5,2 )
	
	aCampos[nX,07]	:= cSeqRef
	aCampos[nX,08]	:= cTipoRef
	aCampos[nX,09]	:= cGeraFol
	aCampos[nX,10]	:= cPD
	aCampos[nX,11]	:= nValRef
	aCampos[nX,12]	:= "S"  
	aCampos[nX,13]	:= cCodRef
	aCampos[nX,14]	:= cPDEmpr	 
	aCampos[nX,15]	:= nDescFun	
	aCampos[nX,16]	:= dDataApo
	//Pega Proxima Marcacao de Refeicao
Next nX

//Se Nao foi encontrada inconformidade na rotina de classificacao gera as seq ref
If lRet
	//-- Indexa as Marcacoes de Refeicao  por Data + Tippo
	aSort(@aCampos,,,{|x,y| DtoS(x[1])+ x[8] < DtoS(y[1])+ y[8]}) 
	
	/*/
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Ponto de Entrada para Tratamento das Refeicoes antes da	  Ё
	Ё classificacao e gravacao de suas sequencias				  Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	IF ( lPnm010Ref1Block )
		IF ( ValType( uRet := ExecBlock("PNM010REF1",.F.,.F.,aClone(aCampos) ) ) == "A" )
			 aCampos		:= If( ValType(uRet) == "A", uRet , aCampos	)
		EndIF
	EndIF
	
	//-- Inicializa as variavies auxiliares
	nSeqMarc 	:=	0 		//-- Sequencia da Marcacao da Refeicao
	cData		:= ''       //-- Variavel para verificacao de quebra de Data
	cTipoRef	:=	'' 		//-- Variavel para verificacao de Tipo de Refeicao
	
	//-- Corre Todas as Marcacoes de Refeicoes
	For nX := 1 to nLenCampos 
		
		//--Verifica a Quebra de Data/Tipo da Marcacao
		If (cData + cTipoRef ) <>	;
		   ( Dtos( aCampos[ nX,1 ] ) + aCampos[ nX,8 ] )
		   
		   
			//-- Se quebra de Data 
			If cData <> Dtos( aCampos[ nX,1 ] )
				cData 		:= 	Dtos( aCampos[ nX,1 ] )  
			  	//-- Inicializa array contador de seq de tipo ref por Tipo
				aContSeq := {}
				nPosTipo := 0  
				//-- Se ocorreu quebra de data, zera contador de Sequencia de Refeicao
				nSeqMarc :=	0
			Endif
				
			//Se Houve Quebra de Tipo de Refeicao na Data Lida
		    If cTipoRef  <> aCampos[ nX,8 ]
				
				cTipoRef	:=	aCampos[ nX,8 ]			    	
		    	
		    	//--Inicializa a Sequencia de Marcacoes de Refeicao 
				//-- Se aContSeq nao Vazia
				IF nPosTipo > 0
					aContSeq[ nPosTipo , 2 ] := nSeqMarc
					nSeqMarc := 0
				EndIF
				
				IF ( nPosTipo := aScan( aContSeq,{ |xtipo| xtipo[1] == cTipoRef } ) ) == 0
				    aAdd( aContSeq , { cTipoRef , 0 } )	
					nPosTipo := Len( aContSeq )
				EndIF
				
				//-- Iguala a variavel contador de seq com o valor anterior da seq 
				nSeqMarc := aContSeq[ nPosTipo , 2 ]
	
			Endif
	
		Endif
		
		//--Posiciona no Registro do SP5  conforme numero de registro armazenado anteriormente 
		SP5->(DbGoto(aCampos[nX][3]))
		
		IF SP5->( RecLock( "SP5" , .F. ) )
			SP5->P5_CODREF		:= aCampos[nX][13]
			SP5->P5_SEQ			:= aCampos[nX][07]
			SP5->P5_TIPOREF		:= aCampos[nX][08]
			SP5->P5_SEQMARC		:= StrZero(++nSeqMarc,2)
			SP5->P5_GERAFOL 	:= aCampos[nX][09]
			SP5->P5_PD			:= aCampos[nX][10]
			SP5->P5_VALREF		:= aCampos[nX][11]
			SP5->P5_APONTA		:= aCampos[nX][12]
			SP5->P5_PDEMPR		:= aCampos[nX][14] 
			SP5->P5_DESCFUN		:= aCampos[nX][15]
			SP5->P5_DATAAPO		:= aCampos[nX][16]
			SP5->( MsUnLock() )
		EndIF	
		//Pega Proxima Marcacao de Refeicao
	Next nX
Endif	
	
RestArea(aArea)

cFilAnt	:= cSvFilAnt

Return( lRet )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё fIdentRefЁ Autor Ё Mauricio MR           Ё Data Ё 02/08/01 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Identifica as Refeicao da Marcacao                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
User Function fIdentRef(aTabCalend,pHora,cCodRef,cData, cRelogio)
Local aRet			:=	{}
Local nPosTabRef	:=	0
Local nPosTipoRef	:=	0   
Local cHoraOrig		:=	''

cHoraOrig	:=	pHora

pHora		:=Val(pHora)


//--Procura a Tabela de Refeicao 
nPosTabRef:=Ascan(aTabRef,{|xRef| xRef[1] == cCodRef})             

//--Se Encontrou 
If !EMPTY(nPosTabRef)
    		
    //-- Procura o Tipo de Refeicao de acordo com o horario da marcacao
    //-- Verifica se Hora ini e Hora fim forem zeradas o Tipo Ref  eh "ZZ" e por 
    //-- isso nao  considera esse horario para enquadramento da hora a ser classificada
    nPosTipoRef:=Ascan(aTabRef[nPosTabRef][2],;
           {|xTabTipoRef|Iif(	!Empty(xTabTipoRef[3]) .or. !Empty(xTabTipoRef[4]) 			,;
	                             ( Pna150Hor(,xTabTipoRef[3] , xTabTipoRef[4], pHora) 	.AND.   ;
	 	                         	(xTabTipoRef[10] == cRelogio)								;
	                             )		,;
                             	.F.		 ;
                             ) 			 ;
           }) 
    
    //-- Procura pelo Horario para Relogio em Branco se Nao encontrou para o relogio especifico
    If Empty(nPosTipoRef) 
     	nPosTipoRef:=Ascan(aTabRef[nPosTabRef][2],;
           {|xTabTipoRef|Iif(	!Empty(xTabTipoRef[3]) .or. !Empty(xTabTipoRef[4]) 			,;
	                             ( Pna150Hor(,xTabTipoRef[3] , xTabTipoRef[4], pHora) 	.AND.   ;
	 	                         	(xTabTipoRef[10] == SPACE(LEN(xTabTipoRef[10])) )			;
	                             )		,;
                             	.F.		 ;
                             ) 			 ;
           })
    Endif
    
    //--Se Encontrou 
    If !EMPTY(nPosTipoRef)

       //Obtem as informacoes sobre a refeicao  
       // nSeqRef, cTipoRef ,  nSeqMarc	, cGeraFol	,  cPD	
       aRet:=aTabRef[nPosTabRef][2][nPosTipoRef]
       
    Else 

       	//--Registra Inconsistencia Sem Abortar Operacao 
		aAdd(aLogFile, STR0079 + cCodRef )  // 'Tabela de Refeicao Inconsistente:'
		aAdd(aLogFile, STR0081 + cData+ ' '+ cHoraOrig) // '- Horario nao encontrado: '
              
       //Prenche array com conteudo para tipo de refeicao -> "Outros"
       	//--	{P1_Seq, P1_TipoRef, P1_Horaini, P1_HoraFim, P1_GeraFol, P1_PD, PM_ValRef}  
        //-- Procura o Tipo de Refeicao "ZZ"
        nPosTipoRef:=Ascan(aTabRef[nPosTabRef][2],{|xTipoRef| xTipoRef[2] == "ZZ" })
       
        //--Se Encontrou Tipo "ZZ"
    	If !EMPTY(nPosTipoRef)

       		//Obtem as informacoes sobre a refeicao  
       		// nSeqRef, cTipoRef ,  nSeqMarc	, cGeraFol	,  cPD	
       		aRet:=aTabRef[nPosTabRef][2][nPosTipoRef]
       
    	Else 

       		//--Registra Inconsistencia Sem Abortar Operacao 
			aAdd(aLogFile, STR0079 + cCodRef )  // 'Tabela de Refeicao Inconsistente:'
			aAdd(aLogFile, STR0082 + "ZZ")	    //'- Tipo de Refeicao Nao Cadastrado: '
            aRet	:=	{'' , 'ZZ' ,,,'','', 0 }    
        Endif
    Endif
Else
	//--Aborta Operacao 
	aAdd(aLogFile, STR0079 + cCodRef ) // 'Tabela de Refeicao Inconsistente:'
	aAdd(aLogFile, STR0080 ) 			// '- Codigo de Tabela nao encontrado'
    aRet	:= {}
Endif
    
Return( aRet )

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё FTABREF   Ё Autor Ё Mauricio MR           Ё Data Ё 02/08/01 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Carregar Array com os Dados das Refeicoes para uma Filial   Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё FTABREF(aTabRef,cFil)                                       Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ aTabRef = Array com os Dados das Refeicoes                  Ё╠╠
╠╠Ё          Ё cFil    = Filial a ser Pesquisada                           Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Ponm010                                                     Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
User Function FTABREF( aTabRef, cFil )

Local aArea			:= 	GetArea()
Local aAreaSP1		:= 	{} 
Local aAreaSPM		:= 	{}
Local aTabTipoRef	:=	{}           
Local cTipoRefAnt	:=	''
Local nValRef		:=	0   
Local cPD			:=	''
Local cPDEmpr		:=	''
Local nDescFun      := 	0  
Local nElem			:=	0
Local lRet      	:= 	.T. 

Local cCodRefAnt:= '' 
                        
//-- Carrega Tabela de Tipos de Refeicao
dbSelectArea('SPM')
aAreaSPM	:= GetArea()
SPM->(MsSeek(cFil))
While SPM->( !Eof() .and. PM_FILIAL == cFil )
	aAdd(aTabTipoRef, {	SPM->PM_TIPOREF,SPM->PM_VALREF, SPM->PM_PD, SPM->PM_PDEMPR,;
	              Round(SPM->PM_VALREF	* (SPM->PM_PERCFUN / 100),2) }) 	
	
	SPM->(dbSkip())
End While

//-- Deve Haver pelo menos o Tipo de Refeicao ZZ
If Empty(Len( aTabTipoRef ) )    
	lRet :=	.F.
Endif
	


//-- Corre Refeicoes se Houver Tipos Cadastrados
If LRet
	dbSelectArea('SP1')
	aAreaSP1	:= GetArea()
	
	// |--aTabRef  (ESTRUTURA)    (Nivel 01) ----------------------------------------------
	//	 |--CodRef                (Nivel 02)
	//   	|-------P1_Seq
	//		|-------P1_TipoRef
	//		|-------P1_Horaini
	//		|-------P1_HoraFim    (Nivel 03)
	//		|-------P1_GeraFol
	//		|-------P1_PD	
	//		|-------PM_ValRef
	//		|-------PM_PDEmpr
	//		|-------PM_DescFun
	//-------------------------------------------------------------------------------		
	
	SP1->(MsSeek(cFil))
	While SP1->( !Eof() .and. P1_FILIAL == cFil )
		
		If SP1->P1_CODREF <> cCodRefAnt 
		   cCodRefAnt	:=	SP1->P1_CODREF
		   AAdd(aTabRef , {SP1->P1_CODREF,{}} ) 
		
		Endif    
		
		//-- Verifica a Existencia do TipoRef na Tabela de Refeicoes
		If cTipoRefAnt# SP1->P1_TipoRef
			cTipoRefAnt:=SP1->P1_TipoRef
			nElem:=Ascan(aTabTipoRef,{|x| x[1] == SP1->P1_TIPOREF }) 
			If Empty(nElem)
			   aTabRef:={}  
			   //--Registra Inconsistencia Aborta Operacao 
				aAdd(aLogFile, STR0079 + SP1->P1_CODREF )  // 'Tabela de Refeicao Inconsistente:'
				aAdd(aLogFile, STR0082 + SP1->P1_TIPOREF)	//'- Tipo de Refeicao Nao Cadastrado: '
	              
			   Exit
			Endif                          
			//-- Atualiza o Valor da Refeicao de acordo com o seu tipo
			nValref	:=	aTabTipoRef[nElem,2]  
			//-- Atualiza o Cod.Evento Desc. Refeicao Parte Funcionario
			cPD		:=	aTabTipoRef[nElem,3]  
			//-- Atualiza o Cod.Evento Desc. Refeicao Parte Empresa
			cPDEmpr	:=	aTabTipoRef[nElem,4]  
			//-- Atualiza o Valor Desconto da Refeicao Parte Funcionario
			nDescFun	:=	aTabTipoRef[nElem,5]  
			
		Endif
		   
		aAdd(aTabRef[Len(aTabRef)][2] , {	SP1->P1_SEQ			,;
											SP1->P1_TIPOREF 	,;
											SP1->P1_HORAINI 	,;
											SP1->P1_HORAFIM  	,;
											SP1->P1_GERAFOL   	,;  
											cPD 		    	,;
											nValRef 		    ,;
											cPDEmpr		    	,;
											nDescFun			}) 	
											
	    //-- Se Existir o campo Relogio na Tabela de Refeicoes adiciona-o
	    aAdd(aTabRef[Len(aTabRef)][2][Len(aTabRef[Len(aTabRef)][2])] , SP1->P1_RELOGIO			) 												
		
		SP1->(dbSkip())
	End While
	RestArea( aAreaSP1 )
Endif	

RestArea( aArea )

Return( lRet )

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁfVisitante   Ё Autor ЁMauricio MR		   Ё Data Ё17/12/2003Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁGrava Marcacoes de Visitantes								 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function fVisitante(cFilSPZ, cCracha, cSpyCracha , nLenSpyCracha, cSpyVisita, nLenSpyVisita, cSpyNumero, nLenSpyNumero, dData, nHora, cCodRel, cCusto , nGravadas,  cTipDesp, nDespVis)

Local aArea			:= GetArea()
Local aSPZArea		:= SPZ->(GetArea())
Local cKey			:= ''
Local cSeek 		:= ''
Local cSetOrdem		:= ""
Local cSvFilAnt		:= cFilAnt  
Local lGrava		:= .T.
Local lMin
Local nAcessos		:= 1			
Local nSetOrder		

DEFAULT cSpyNumero:= Space(nLenSpyNumero)
DEFAULT cSpyVisita:= Space(nLenSpyVisita)     


cSetOrder			:= ""
	
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁData  <=> _FILIAL+_MAT+_VISITA+_CRACHA+_NUMERO+_DTOS(_DATA)+STR(_HORA,5,2)    	  	  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cSetOrdem += "PZ_FILIAL+PZ_VISITA+PZ_CRACHA+PZ_NUMERO+DTOS(PZ_DATA)+STR(PZ_HORA,5,2)"

nSetOrder	:= RetOrdem( "SPZ" , cSetOrdem )

SPZ->( dbSetOrder( nSetOrder ) )


cCracha	:= Left(cCracha + cSpyCracha, nLenSpyCracha)

cSeek 	:= ( cFilSPZ + cSpyVisita + cCracha + cSpyNumero + Dtos(dData) + Str(nHora,5,2)+ "3" )

IF ( !Empty(cTipDesp) .and. cTipDesp $ "N_M" )
	IF ( lMin  := ( cTipDesp == "M" ) )
		nDespVis	:= __Hrs2Min( nDespVis )
		cSeek		:= (  cFilSPZ + cSpyVisita + cCracha + cSpyNumero + Dtos(dData)  )
	Else
		cSeek		:= (  cFilSPZ + cSpyVisita + cCracha + cSpyNumero + Dtos(dData) + Str(nHora,5,2)+ "3" )
	EndIF
	IF SPZ->( dbSeek( cSeek , .F. ) )
		cKey := ( cFilSPZ + cSpyVisita + cCracha + cSpyNumero + Dtos(dData) )
		While SPZ->( !Eof() .and. ( PZ_FILIAL + PZ_VISITA + PZ_CRACHA + PZ_NUMERO + Dtos(PZ_DATA) == cKey ) ;
						    .and. IF(lMin,lMin,PZ_HORA == nHora ) )
			IF ( !( lMin ) .and. ( ( ++nAcessos ) > nDespVis ) )
				lGrava := .F.
			ElseIF ( ( lMin ) .and. ( __Hrs2Min( SPZ->( DataHora2Val(PZ_DATA,PZ_HORA,dData,nHora) ) ) <= nDespVis ) )
				lGrava := .F.
			EndIF
			IF !( lGrava )
				Exit
			EndIF
			SPZ->( dbSkip() )
		End While
	EndIF
EndIF

If lGrava
	cFilAnt		:= IF( !Empty( cFilSPZ ) , cFilSPZ , cFilAnt )
	IF RecLock( "SPZ" , .T. , .T. )
		SPZ->PZ_FILIAL	:= cFilSPZ
		SPZ->PZ_CRACHA  := cCracha
		SPZ->PZ_DATA	:= dData
		SPZ->PZ_HORA	:= nHora
		SPZ->PZ_RELOGIO := cCodRel
		SPZ->PZ_TPMARCA	:= "3"
		SPZ->PZ_FLAG	:= "E"
		SPZ->( MsUnlock() ) 
	EndIF
	++ nGravadas
Endif
               
RestArea(aSPZArea)
RestArea(aArea)

cFilAnt := cSvFilAnt

Return( NIL )




/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁSelecRel     Ё Autor ЁMauricio MR		   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁSeleciona Relogios e Arquivos para Leitura de marcacoes		 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function SelecRel(lWorkFlow, lUserDefParam, cProcFil, lProcFil, cArqTrab, aArqSel)   
Local cMarK				:= GetMark()
Local aSvKeys			:= GetKeys()
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjCoords		:= {}
Local aObjSize			:= {}
Local aButtons			:= {}
                                  
Local bSet15 			:= { || NIL }
Local bSet24			:= { || NIL }
Local bInitDlg			:= { || NIL } 
Local bLDblClick		:= { || U_RhMkMrk( cAliasFilter , .F., .F. , cCpoCtrl, cMark, @aArqSel ),oDlg:Refresh() }
Local bAllMark			:= { || RhMkAll( cAliasFilter , .F., .T. , cCpoCtrl, cMark, oDlg, @aArqSel ),oDlg:Refresh() } 
Local bAllUnMark		:= { || RhMkAll( cAliasFilter , .T., .T. , cCpoCtrl, cMark, oDlg, @aArqSel ),oDlg:Refresh() }

Local aBrowseFields		:= {}    
Local cAlias 			:= Alias()
Local cAliasFilter		:= 'TRB'  
Local cArqInd			:= ''
Local cChar		 		:= IF( ( TcSrvType() == "AS/400" ) , "9" , "Z" )
Local cCpoCtrl			:= 'MARK'   
Local cMsg				:= ""
Local cPrefixo			:= (PrefixoCpo(cAliasFilter) + '_')  
Local nOpca				:= 1
Local oDlg
Local oMsSelect      
Local lInverte			:= .F.   

//-- Variaveis de Parametros
Local nAponta
Local cFilDe
Local cFilAte
Local cFilSP0
Local cRelDe
Local cRelAte 
Local lRelogios
                        

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁObtem conteudo dos parametros para pesquisa		     	   Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
cFilDe    := __LastParam__[1]
cFilAte   := __LastParam__[2] 
cRelDe    := __LastParam__[3] 
cRelAte   := __LastParam__[4] 
nAponta	  := __LastParam__[5] 

cFilSP0   := IF( !Empty( xFilial("SP0") ) , cFilDe , Space(02) )

CursorWait() 
lRelogios:= Relogios(cAliasFilter,@aBrowseFields, @cArqTrab, @cArqInd, cMark, aArqSel, cFilSP0, cFilAte, cRelDe, cRelAte, nAponta)
CursorArrow()

Begin Sequence
    
    //-- Verifica a Existencia de Relogios conforme parametros
	If !lRelogios
		cMsg := STR0131	//"NЦo foram encontrados"	
   		cMsg += CRLF
   		cMsg += STR0132 //RelСgios conforme os "	
   		cMsg += CRLF
   		cMsg += STR0133 //"parБmetros:"			
    	cMsg += CRLF
   		cMsg += STR0134 //"Filial De e AtИ, "					
    	cMsg += CRLF
   		cMsg += STR0135 //"RelСgio De e AtИ, "					
    	cMsg += CRLF
   		cMsg += STR0136 //"ou Leitura/Apontamento."					
   		MsgInfo( OemToAnsi( cMsg ) , cCadastro )
		Break
	Endif	
	
	(cAliasFilter)->(dbGotop())
	
	/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁVerifica se Existem Registros para serem Selecionados     	   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/ 
	If (cAliasFilter)->(BOF() .and. EOF())
		HELP(" ",1,"RECNO")
		Break
	Endif
		
	CursorWait()
	
	
	  
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁDefine a Tecla de Atalho para Marcar Todos <F9>       	   	   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		
		bMarkAll	:= { || CursorWait() ,;
							Eval(bAllMark),;
							CursorArrow(),;
							SetKey( VK_F6 , bMarkAll );
						}
		aAdd( aButtons ,	{;
								"CHECKED"							,;
		       					bMarkAll							,;
		    					OemToAnsi( STR0125 + "...<F6>" )	,;			//"Marca Todos"
		    					OemToAnsi( STR0126 )				 ;			//"Mc.Todos"
		       				};
			)
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁDefine a Tecla de Atalho para Desmarcar Todos <F10>   	   	   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		
		bUnMarkAll	:= { || CursorWait() ,;
							Eval(bAllUnMark),;		
							CursorArrow(),;
							SetKey( VK_F7 , bUnMarkAll );
						}
		aAdd( aButtons ,	{;
								"UNCHECKED"							,;
		       					bUnMarkAll							,;
		    					OemToAnsi( STR0127 + "...<F7>" )	,;			//"Inverte"
		    					OemToAnsi( STR0127 )				 ;			//"Inverte"
		       				};
			)
	    
	    /*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define os Blocos para as Teclas <CTRL-O>					   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		bSet15 	:= { ||  GetKeys(), aArqSel:={}, RhRel( cAliasFilter, @aArqSel ), oDlg:End() }
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define os Blocos para as Teclas <CTRL-X>     	   			   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		bSet24	:= { ||  GetKeys() , aArqSel:={}, oDlg:End() }
		
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define o Bloco para o Init do Dialog         	   			   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		
		bInitDlg := { ||	Eval( oMsSelect:oBrowse:bGotop )	,;
							oMsSelect:oBrowse:Refresh()			,;
							SetKey( VK_F6 	, bMarkAll		) 	,;
							SetKey( VK_F7	, bUnMarkAll	) 	,;
							EnchoiceBar( oDlg , bSet15 , bSet24 , NIL , aButtons );
				 	}
		
		 
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta as Dimensoes para o Dialogo Principal				   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		aAdvSize	:= MsAdvSize()
	
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta as Dimensoes dos Objetos                               Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		
		aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
		aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
		aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
		aMsSltCoords	:= { aObjSize[1,1] , aObjSize[1,2] , aObjSize[1,3] , aObjSize[1,4] }
		
		
		 
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Monta Dialogo 						                       Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		
		DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0123 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF GetWndDefault() PIXEL	//"SeleГЦo de RelСgios"
	
			oMsSelect := MsSelect():New(;
											cAliasFilter	,;	//Alias	do Arquivo de Filtro
											cCpoCtrl        ,;	//Campo para controle do mark
											NIL				,;	//Condicao para o Mark
											aBrowseFields	,;	//Array com os Campos para o Browse
											.F.				,;	//lInverte
											cMark			,;	//Conteudo a Ser Gravado no campo de controle do Mark
											aMsSltCoords	,;	//Coordenadas do Objeto
											NIL				,;  //?
											NIL				,;	//?	
											oDlg			 ;	//Objeto Dialog
									)
			
			//oMsSelect:oBrowse:bLDblClick 	:= bLDblClick     
			oMsSelect:oBrowse:lCanAllMark	:= .T.
			oMsSelect:oBrowse:lHasMark	 	:= .T.  
			oMsSelect:bMark	 				:= bLDblClick     
			oMsSelect:oBrowse:bAllMark      := bMarkAll 
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( bInitDlg )
	
	
	RestKeys( aSvKeys , .T. )
	
	CursorArrow()
	
End


Return 

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetParam     Ё Autor ЁMauricio MR		   Ё Data Ё14/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem os conteudos dos parametros			   		         Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function GetParam(lInicializa, cChar)
//-- Variaveis de Parametros
Local nAponta
Local cFilDe
Local cFilAte
Local cRelDe
Local cRelAte 
Local lok := .F.                      

DEFAULT lInicializa	:=.F.
/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Setando as Perguntas que serao utilizadas no Programa        Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
If lInicializa
	Pergunte( "PNM010" , .F. )
Endif

While !lOk

	lOk := .T.
	
	cFilDe    := IF( lWorkFlow .and. lUserDefParam .and. !lProcFilial , mv_par01 , IF( !lWorkFlow , mv_par01 , IF( lProcFilial , cFilAnt , "" ) ) )		//Filial De
	cFilAte   := IF( lWorkFlow .and. lUserDefParam .and. !lProcFilial , mv_par02 , IF( !lWorkFlow , mv_par02 , IF( lProcFilial , cFilAnt , Replicate(cChar,Len(SRA->RA_FILIAL) ) ) ) )								//Filial Ate
	cRelDe    := IF( lWorkFlow .and. lUserDefParam , mv_par11 , IF( !lWorkFlow , mv_par11 , ""	) )										  // Relogio De
	cRelAte   := IF( lWorkFlow .and. lUserDefParam , mv_par12 , IF( !lWorkFlow , mv_par12 , Replicate(cChar,Len(SP0->P0_RELOGIO) ) ) ) // Relogio Ate
	nAponta	  := IF( lWorkFlow .and. lUserDefParam , mv_par18 , IF( !lWorkFlow , mv_par18 , 3	) )																													//Leitura/Apontamento 1=Marcacoes 2=Refeicoes 3=Acesso 4=Marcacoes e Refeicoes 5=Todos
	 
	__LastParam__:= {cFilDe,cFilAte,cRelDe,cRelAte, nAponta}                 
	
	
	//-- Validar se a tabela SP0 - relСgios И compartilhada
	//-- e se o mv_par20 estА por relСgio e o mv_par01 preenchido
	If !lInicializa
		If Empty(xFilial("SP0"))
			If mv_par20 == 2 .and. !Empty(mv_par01)
				Help("",1,"PONM010VALPAR")
				lOk := .F.
				Pergunte( "PNM010" , .T. )
			EndIf
		EndIf
	EndIf              
	
Enddo

Return

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁRhMkAll      Ё Autor ЁMauricio MR		   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁMarca/Desmarca todos os elementos do browse   		         Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function RhMkAll( cAlias, lInverte, lTodos, cCpoCtrl, cMark, oDlg, aArqSel )   
Local nRecno		:= (cAlias)->(Recno())

(cAlias)->( dbGotop() )

While (cAlias)->( !Eof() )  
	
	U_RhMkMrk( cAlias , lInverte , lTodos, cCpoCtrl, cMark, aArqSel)
	
	(cAlias)->( dbSkip() )
End While

(cAlias)->( MsGoto( nRecno ) )

oDlg:Refresh()            
Return

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁRhMkMrk      Ё Autor ЁMauricio MR		   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁMarca/Desmarca um elemento do browse   				         Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

User Function RhMkMrk( cAlias , lInverte , lTodos, cCpoCtrl, cMark, aRel)
Local cTemp
Local cSpaceMarca	:= Space(Len(cMark))

DEFAULT cAlias		:= Alias()

If lTodos
    If lInverte
	   	If IsMark( cCpoCtrl, cMarK) 
		  cTemp:= cSpaceMarca   
		Else
	      cTemp:= cMark
		Endif   
	Else 
		cTemp:=cMark   
	Endif	
Else        
	If IsMark( cCpoCtrl, cMarK, lInverte) 
		cTemp:= If(lInverte, cSpaceMarca, cMark)   
	Else
	   cTemp:= If(lInverte, cMark, cSpaceMarca)   
	Endif   
Endif	    


//-- Alteracao Selecao
(cAlias)->(RecLock(cAlias,.F.))
	&(cAlias+'->'+cCpoCtrl) := cTemp
(cAlias)->(MsUnlock())
                     
Return .T.


/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁRhRel        Ё Autor ЁMauricio MR		   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁArray FINAL com os Relogios Selecionados			   		 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function RhRel( cAlias, aRel )   
Local nPosRel	 

(cAlias)->( dbGotop() )

//-- Corre Todos os Registros de Filial+Relogios+Arquivos 
While (cAlias)->( !Eof() )  
	
 	//Se Selecionou novo Arquivo                     
     If !Empty( (cAlias)->MARK )
		 If !Empty(aRel) .AND. !Empty((nPosRel:=Ascan(aRel,{|x| x[1] = (cAlias)->(Filial+Relogio)})))
	 		//-- Adiciona o Novo Arquivo Selecionado a Filial+Relogio ja existente
		 	AADD(aRel[nPosRel,2], (cAlias)->Arquivo)
		 Else
		     //-- Adiciona nova Chave Filial+Relogio e o Novo Arquivo
		   	  AADD(aRel, { (cAlias)->(Filial+Relogio), {(cAlias)->Arquivo} } )
		 Endif 
	 Endif
	(cAlias)->( dbSkip() )
End While

Return

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁRelogios     Ё Autor ЁMauricio MR		   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem os Relogios para Selecao via  browse  		         Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function Relogios(cAliasTemp, aBrowseFields, cArqTrab, cArqInd, cMark, aRel, cFilSP0, cFilAte, cRelDe, cRelAte, nAponta)
Local aHeader
Local aCposOrigem:= { "P0_FILIAL", "P0_RELOGIO", "P0_DESC","P0_TIPOARQ", "P0_CONTROL", "P0_ARQUIVO"}
Local aCols 
Local aSelArq
Local lRet		:=.T.                    

//-- Carrega todos os Registros de Relogios conforme Filial e Relogio
If !Empty((aCols	:= 	GetRelogios(@aHeader, cFilSP0, cFilAte, cRelDe, cRelAte, nAponta)))

	//-- Carrega todos os Arquivos conforme os diretorios especificados em cada Relogio
	If !Empty( aSelArq	:=	AppendArquivos(aHeader, aCols) )
	
		//-- Cria Arquivo temporario conforme a chave: Filial+Relogio+Arquivo de Marcacoes
		CriaArqRel(cMark, aCposOrigem, @aBrowseFields, @cArqTrab, @cArqInd, aHeader, aSelArq, aRel, cAliasTemp,'FILIAL+RELOGIO' )
	Else
		//-- Nao existem relogios conforme parametros informados
	    lRet:=.F.
	Endif	
Else
    //-- Nao existem relogios conforme parametros informados
    lRet:=.F.
Endif                

Return (lRet)

/*/
зддддддддддбдддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁCriaArqRel   Ё Autor ЁMauricio MR		   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCria Arquivo de Relogios para Selecao via  browse  	         Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function CriaArqRel(cMarca, aCposOrigem,aBrowseFields, cArqDbf, cArqInd, aHeader, aSelArq, aRel, cAliasTemp, cKeyInd)
Local cSpaceMarca	:= Space(Len(cMarca))
Local aFields		:= {} 

Local cIndCond
Local cMsg			:= STR0129 //'Selecionando Registros...'
Local cCampo
Local cRotina		:= 'PONM010'  
Local lRet			:= .T.   
Local nLoop		
Local nOriginal		
Local nPosCpo
Local nTotLoop	

If !Empty(Select('TRB'))
	dbSelectArea('TRB')
	dbCloseArea()
	Ferase(cArqDBF+GetDBExtension())
	Ferase(cArqDBF+OrdBagExt())
Endif

cArqDBF  := CriaTrab(NIL,.F.)

//-- Adiciona Campo de Selecao para o MarkBorwse
AADD(aFields,{	'MARK','C',2,	0 })
AADD(aBrowseFields,	{'MARK', cRotina, STR0128}) //OK

//-- Adiciona Demais Campos do Arquivo Temporario
nTotLoop	:= Len(aCposOrigem)  
For nLoop:=1 To nTotLoop
	nPosCpo	:= 	GdFieldPos(aCposOrigem[nLoop]	,aHeader)
	cCampo	:=	STRTRAN(aHeader[nPosCpo,__AHEADER_FIELD__], 'P0_',"")
	AADD(aFields,{	cCampo          					,;
	               	aHeader[nPosCpo,__AHEADER_TYPE__]	,;
	               	aHeader[nPosCpo,__AHEADER_WIDTH__]	,;
	               	aHeader[nPosCpo,__AHEADER_DEC__] 	;
	             };
	      )
   AADD(aBrowseFields,{	cCampo, cRotina, aHeader[nPosCpo,__AHEADER_TITLE__] } )
Next nLoop
  
//Abre o Arquivo Temporario
MsCreate( cArqDbf , aFields , __LocalDriver )
MsOpenDbf( .T. , __LocalDriver , cArqDbf , cAliasTemp , .T. , .F. )


IF ( lRet := ( Select( cAliasTemp ) > 0.00 ) )
	cIndCond := cKeyInd
	cArqInd  := FileNoExt(cArqDBF)
	IndRegua(cAliasTemp,cArqInd,cIndCond,,,cMsg ) // Sem mensagem
	nTotLoop	:= Len(aSelarq)  
	nOriginal	:= Len( aSelArq[1] )                                       
	
	ProcRegua( TRB->(RecCount()) / (TRB->(RecCount())) )                  
	
	For nLoop:=1 to nTotLoop               

   	    (cAliasTemp)->(Reclock(cAliasTemp,.T.) )  
   	   
   		    (cAliasTemp)->MARK 		:= If( aSelArq[nLoop,nOriginal], cMarca, cSpaceMarca)
		    (cAliasTemp)->FILIAL 	:= aSelArq[nLoop,1]
	        (cAliasTemp)->RELOGIO 	:= aSelArq[nLoop,2]	        
	        (cAliasTemp)->TIPOARQ 	:= aSelArq[nLoop,3]
	        (cAliasTemp)->CONTROL 	:= aSelArq[nLoop,4]
	        (cAliasTemp)->DESC 		:= aSelArq[nLoop,5]
   		    (cAliasTemp)->ARQUIVO	:= aSelArq[nLoop,6]

   	    (cAliasTemp)->(MsUnlock())
 		

 		//Se Selecionou novo Arquivo
    	If !Empty((cAliasTemp)->MARK )
	       //-- Adiciona nova Chave Filial+Relogio e o Novo Arquivo
    	   AADD(aRel, { (cAliasTemp)->(FILIAL+RELOGIO), {(cAliasTemp)->ARQUIVO} } )
    	Endif     	    

       	IncProc( STR0130 + (cAliasTemp)->FILIAL+ " / " + (cAliasTemp)->RELOGIO )

	Next nLoop
	(cAliasTemp)->( dbGotop() )
EndIF	
 
Return( lRet )

/*/
зддддддддддбдддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁAppendArquivos   Ё Autor ЁMauricio MR	   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem Arquivos para cada Relogio Existente				     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function AppendArquivos(aHeader, aCols)
Local aFiles 
Local aSelArq    	:= {} 
Local cFilRel	
Local cFile
Local cTipo  
Local cRelogio 
Local cControle
Local cDesc
Local nLoop      
Local nTot 			:= Len(aCols)        
Local nPosFilial 
Local nPosArq 
Local nPosDesc
Local nPosTipo
Local nPosRelogio  
Local nPosControle

nPosFilial	:=	GdFieldPos("P0_FILIAL"	,aHeader)
nPosArq		:=	GdFieldPos("P0_ARQUIVO"	,aHeader)
nPosTipo	:=	GdFieldPos("P0_TIPOARQ"	,aHeader)
nPosDesc 	:=	GdFieldPos("P0_DESC"	,aHeader)
nPosRelogio :=	GdFieldPos("P0_RELOGIO"	,aHeader)
nPosControle:=	GdFieldPos("P0_CONTROL",aHeader)

////-- Corre Todos os Relogios
For nLoop:=1 To nTot                                           
  cFilRel	:= aCols[nLoop, nPosFilial]
  cDesc		:= aCols[nLoop, nPosDesc]
  cRelogio	:= aCols[nLoop, nPosRelogio]
  cControle	:= aCols[nLoop, nPosControle]
  cFile		:= GetDir(aCols[nLoop, nPosArq])
  cTipo		:= aCols[nLoop, nPosTipo]
  aFiles	:= Directory(cFile+'\'+If(cTipo == 'T', '*.TXT', '*.DBF'),"D")

  Aeval(aFiles,{|x|AADD(aSelArq, {cFilRel,cRelogio,cTipo,cControle, cDesc,cFile+x[1], (UPPER(ALLTRIM(cFile+x[1])) == UPPER(ALLTRIM(aCols[nLoop, nPosArq]))) })})

Next nLoop

Return (Aclone(aSelArq))


/*/
зддддддддддбдддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetDir			 Ё Autor ЁMauricio MR	   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem o Diretorio a partir do nome de Arquivo do Cad. RelogioЁ
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function  GetDir(cCols)
Local cDrive
Local cDir

SplitPath(cCols, @cDrive, @cDir)
cDir := Alltrim(cDrive) + Alltrim(cDir)
cDir := StrTran(cDir, "/", "\" )
Return cDir


/*/
зддддддддддбдддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁGetRelogios		 Ё Autor ЁMauricio MR	   Ё Data Ё07/03/2005Ё
цддддддддддедддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁObtem os registros de relogios a partir do Cad. Relogio      Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static function  GetRelogios(aHeader, cFilSP0, cFilAte, cRelDe, cRelAte, nAponta)

Local bSkip 
Local cKey		:= cFilSP0
Local uQueryCond
Local aRecnos
Local aNotFields := {'P0_FILIAL', 'P0_RELOGIO', 'P0_ARQUIVO','P0_DESC','P0_TIPOARQ','P0_CONTROL'}
/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Le Somente os Relogios conforme Parametros Informados        Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/    
        
bSkip:= {|| SP0->(	( P0_FILIAL  < cFilSP0 ) .or. ( P0_FILIAL  > cFilAte ) .or. ;
			    		( P0_RELOGIO < cRelDe  ) .or. ( P0_RELOGIO > cRelAte ) ) .OR.;
			    	 !VerControle(nAponta);	
		 }	    		


		
uQueryCond:=  Array( 09 )
uQueryCond[01]	:= "P0_FILIAL >='"+cFilSP0+"'"
uQueryCond[02]	:= " AND "
uQueryCond[03]	:= "P0_FILIAL <='"+cFilAte+"'"
uQueryCond[04]	:= " AND "
uQueryCond[05]	:= "P0_RELOGIO >='"+cRelDe+"'"
uQueryCond[06]	:= " AND "
uQueryCond[07]	:= "P0_RELOGIO <='"+cRelAte+"'"
uQueryCond[08]	:= " AND "
uQueryCond[09]	:= "D_E_L_E_T_=' ' "

aCols:=	GdMontaCols(	@aHeader		,;	//01 -> Array com os Campos do Cabecalho da GetDados
						    			,;	//02 -> Numero de Campos em Uso
						           		,;	//03 -> [@]Array com os Campos Virtuais
						       			,;	//04 -> [@]Array com os Campos Visuais
						'SP0'			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
						aNotFields		,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
						@aRecnos		,;	//07 -> [@]Array unidimensional contendo os Recnos
						'SP0'		   	,;	//08 -> Alias do Arquivo Pai
						cKey			,;	//09 -> Chave para o Posicionamento no Alias Filho
						NIL				,;	//10 -> Bloco para condicao de Loop While
						bSkip			,;	//11 -> Bloco para Skip no Loop While
						.T.          	,;	//12 -> Se Havera o Elemento de Delecao no aCols 
						.T.     		,;	//13 -> Se cria variaveis Publicas
						.T.             ,;	//14 -> Se Sera considerado o Inicializador Padrao
						.T.    	        ,;	//15 -> Lado para o inicializador padrao
						          		,;	//16 -> Opcional, Carregar Todos os Campos
						            	,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
						uQueryCond		,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
						.T.         	,;	//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
						.T.         	,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
						.F.         	,;	//21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
						.T.           	,;	//22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
						.F.          	,;	//23 -> Verifica se Deve Checar se o campo eh usado
						.T.     		,;	//24 -> Verifica se Deve Checar o nivel do usuario
						.F.         	,;	//25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
						            	,;	//26 -> [@]Array que contera as chaves conforme recnos
						.F.				,;	//27 -> [@]Se devera efetuar o Lock dos Registros
						.F.				,;	//28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
						         		,;	//29 -> Numero maximo de Locks a ser efetuado
						.F.         	,;	//30 -> Utiliza Numeracao na GhostCol
						.T.      		 ;	//31 -> Carrega os Campos de Usuario
					)
Return (aClone(aCols))

/*/
зддддддддддбдддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁVerControle		 Ё Autor ЁMauricio MR	   Ё Data Ё13/05/2005Ё
цддддддддддедддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁConsiste o controle do relogio e a opcao de processo esco-   Ё
Ё          Ёlhido.                                                       Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

Static Function VerControle(nAponta)
Local lRet	:= .T.

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё Verifica o Tipo de Leitura a Ser Feita                       Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
IF !( nAponta == 5 )
   	IF SP0->(;
  				( ( nAponta == 1 ) .and. ( P0_CONTROL $ "R.A" ) );
   				.or.;
   				( ( nAponta == 2 ) .and. ( P0_CONTROL $ "P.A" ) );
   				.or.;
	   			( ( nAponta == 3 ) .and. ( P0_CONTROL $ "R.P" ) );
	  			.or.;
	   			( ( nAponta == 4 ) .and. ( P0_CONTROL $ "A"   ) );
	   		)
	   		lRet:= .F.
	  EndIF
Endif

Return lRet

/*/
зддддддддддбдддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁPnm010Proc 		 Ё Autor ЁEquipe RH        Ё Data Ё          Ё
цддддддддддедддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o Ё                                                             Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё                             								 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ                         									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
User Function Pnm010Proc()
Local lRet:= .T.

If mv_par20 == 1 .and. mv_par18= 3
	Aviso( STR0120, STR0121, {"Ok"} ) //"Atencao"###' Para o Controle de Acesso, a Leitura deve ser feita a apartir do Cad.RelСgios.'
ENDIF

Return(lRet)

/*/
зддддддддддбдддддддддддддддддбдддддддбдддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁfHistRFE 		 Ё Autor ЁLeandro Drumond  Ё Data Ё15/10/2009Ё
цддддддддддедддддддддддддддддадддддддадддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁExibe o historico de leitura.                                Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   Ё                             								 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ                         									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                                  	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁPONM010                                                      Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
Static Function fHistRFE()
Local aArea				:= GetArea()
Local oDlg				:= NIL
Local nRecno			:= 0

Begin Sequence

	DEFINE DIALOG oDlg TITLE STR0144 FROM 180,180 TO 550,700 PIXEL  //"HistСrico de Leitura"

	    DbSelectArea('RFB')
	    nRecno := ('RFB')->( LastRec() )
	    If ( ( nRecno - 100 ) > 0 )
	    	DbGoTo(nRecno-100)
	    EndIf
	    oBrowse := BrGetDDB():New( 1,1,260,184,,,,oDlg,,,,,,,,,,,,.F.,'RFB',.T.,,.F.,,, )
	    oBrowse:AddColumn(TCColumn():New(PosAlias( "SX3" , "RFB_FILIAL" , "" , "X3Titulo()" , 2 , .F. ),{||RFB->RFB_FILIAL },,,,'LEFT',,.F.,.F.,,,,.F.,))
	    oBrowse:AddColumn(TCColumn():New(PosAlias( "SX3" , "RFB_RELOGI" , "" , "X3Titulo()" , 2 , .F. ),{||RFB->RFB_RELOGI },,,,'LEFT',,.F.,.F.,,,,.F.,))
	    oBrowse:AddColumn(TCColumn():New(PosAlias( "SX3" , "RFB_NUMREP" , "" , "X3Titulo()" , 2 , .F. ),{||RFB->RFB_NUMREP },,,,'LEFT',,.F.,.F.,,,,.F.,))
	    oBrowse:AddColumn(TCColumn():New(PosAlias( "SX3" , "RFB_ARQ"    , "" , "X3Titulo()" , 2 , .F. ),{||RFB->RFB_ARQ    },,,,'LEFT',,.F.,.F.,,,,.F.,))
	    oBrowse:AddColumn(TCColumn():New(PosAlias( "SX3" , "RFB_DTHRLI" , "" , "X3Titulo()" , 2 , .F. ),{||RFB->RFB_DTHRLI },,,,'LEFT',,.F.,.F.,,,,.F.,))
	    oBrowse:AddColumn(TCColumn():New(PosAlias( "SX3" , "RFB_DTHRLF" , "" , "X3Titulo()" , 2 , .F. ),{||RFB->RFB_DTHRLF },,,,'LEFT',,.F.,.F.,,,,.F.,))
	    oBrowse:GoUp()


	  ACTIVATE DIALOG oDlg CENTERED 

End Sequence

RestArea(aArea)

Return (Nil)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁfVerMultVinc  Ё Autor Ё Allyson M.        Ё Data Ё 06/08/10 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerificar se ha multiplos vinculos conforme PIS.			  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe	 Ё            												  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё PONM010  												  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ/*/
Static Function fVerMultVinc(cPIS)

Local aArea	   		:= GetArea()
Local aFuncs   		:= {}
Local cAliasQry		:= ""
Local cAlias		:= "SRA"

Local nCont	   		:= 0
Local nSraOrder		:= 0

Local lQueryOpened	:= .F.

Default cPIS		:= ""

If !Empty(cPIS)

	IF !lExInAs400
		lQueryOpened  := .T.

		cAliasQry	:= GetNextAlias()

		BeginSql alias cAliasQry 
			SELECT	SRA.RA_FILIAL, SRA.RA_PIS, SRA.RA_MAT, SRA.RA_CC, SRA.RA_TNOTRAB, 
					SRA.RA_SITFOLH, SRA.RA_DEMISSA, R_E_C_N_O_ RECNO 
			FROM %table:SRA% SRA
			WHERE SRA.RA_PIS = %exp:cPIS% AND SRA.%notDel%   
			ORDER BY SRA.RA_PIS, SRA.RA_FILIAL
		EndSql
	
	EndIf	
EndIf

IF !lQueryOpened    
	(cAlias)->( dbGoTop() )
	(cAlias)->( dbSeek( cPIS ) )

	While (cAlias)->( !Eof() .And. AllTrim((cAlias)->RA_PIS) == cPIS)
		nCont++//contador do numero de funcionarios com mesmo pis
		//Se a data da marcacao nao for maior do que a data de demissao
		If !(cAlias)->( RA_SITFOLH == "D" .and. !Empty(RA_DEMISSA) .and. dData > RA_DEMISSA )
		   	aAdd( aFuncs, { (cAlias)->RA_FILIAL, (cAlias)->RA_MAT, (cAlias)->RA_CC, (cAlias)->RA_TNOTRAB, (cAlias)->( RECNO() ) } )
		EndIf

		(cAlias)->( dbSkip() )
		Loop
	End While
	
	(cAlias)->( dbSetOrder( nSraOrder ) )
Else
	While (cAliasQry)->( !Eof() )
		nCont++//contador do numero de funcionarios com mesmo pis
		//Se a data da marcacao nao for maior do que a data de demissao
        If !(cAliasQry)->( RA_SITFOLH == "D" .and. !Empty(RA_DEMISSA) .and. dToS(dData) > RA_DEMISSA )
		   	aAdd( aFuncs, { (cAliasQry)->RA_FILIAL, (cAliasQry)->RA_MAT, (cAliasQry)->RA_CC, (cAliasQry)->RA_TNOTRAB, (cAliasQry)->RECNO } )
		EndIf

		(cAliasQry)->( dbSkip() )
	End While

	( cAliasQry )->( dbCloseArea() )	
Endif

If nCont > 1
	lMultVinc := .T.
Else
	lMultVinc := .F.
EndIf

RestArea( aArea )

Return( aFuncs )

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁfDelRFE       Ё Autor Ё Leandro Dr.       Ё Data Ё 13/04/12 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁApagar registros nao classificados da RFE.      			  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe	 Ё            												  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё PONM010  												  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠/*/
Static Function fDelRFE(cFilRFE, cRelRFE)

Local aArea 		:= GetArea()
Local cQuery		:= ""

cQuery := "DELETE FROM " + InitSqlName("RFE") + " WHERE RFE_FILIAL = '" + cFilRFE + "' AND RFE_RELSP0 ='" + cRelRFE + "' AND RFE_NATU = '3' AND RFE_FLAG = '0' "

TcSqlExec( cQuery )

TcRefresh( InitSqlName("RFE") )
      
RestArea(aArea)

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPnm010MntThreadЁ Autor Ё Leandro Dr.      Ё Data Ё 01/05/12 Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁMonta o array para utilizar multi-thread.      			  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe	 Ё            												  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё PONM010  												  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠/*/
Static Function Pnm010MntThread(aRegSRA)
Local aThreads	 := {}
Local nQtdRec	 := Len(aRegSRA)
Local nRegProc   := 0
Local nInicio	 := 1
Local nX		 := 0
Local nY		 := 0

If nMultThread > 20
	nMultThread := 20  //Limita threads a 20
EndIf

If Len(aRegSRA) > nMultThread
	aThreads := Array(nMultThread)	
	
	For nX := 1 to nMultThread
		// Quantidade de registros a processar
		nRegProc += IIf( nX == nMultThread , nQtdRec - nRegProc, Int(nQtdRec/nMultThread) )
		aThreads[nX] := {}
		
        For nY := nInicio to nRegProc
			aAdd(aThreads[nX],aRegSRA[nY])
        	nInicio := nRegProc
        Next nY
        nInicio++
	Next nX	
Else
	aAdd(aThreads,aRegSRA)
EndIf

Return aThreads

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 ЁPnm010MultProc Ё Autor Ё Leandro Dr.      Ё Data Ё 01/05/12 Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁProcessa multi threads.                        			  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe	 Ё            												  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё PONM010  												  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠/*/
Static Function Pnm010MultProc(aRegSRA)
Local aJobAux		:= {}
Local aMarcNo		:= {}
Local cJobFile		:= ''
Local cJobAux		:= ''
Local cStartPath 	:= GetSrvProfString("Startpath","")
Local cLogError		:= ''
Local nLoop 		:= 0
Local nLoops		:= 0
Local nLoopAux 		:= 0
Local nMarcs		:= 0
Local nRetry_0 		:= 0
Local nRetry_1 		:= 0
Local nPos			:= 0
Local nX			:= 0
Local nTotRegs		:= 0
Local nTotThread	:= 0
Local nRegsOk		:= 0
Local nRegsAux		:= 1
Local nQtdSRA		:= Len(aRegSRA)

aRegSRA := Pnm010MntThread(aRegSRA)

nLoops := Len(aRegSRA)

nTotRegs 	:= nQtdSRA / nLoops
nTotThread  := nTotRegs

cUserBkp	:=__cUserId
__cUserId	:= "000000"

If nLoops > 0
	PutGlbValue("nFunProc","0")
	GlbUnLock()
	
	/*/
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё Movimenta a R┌gua de Processamento                           Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
	If !( lWorkFlow )

		cMsgBarG1 := STR0147

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Obtem o % de Incremento da 2a. BarGauge					   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nIncPercG1 := SuperGetMv( "MV_PONINC1" , NIL , 5 , cLastFil )
		/*/                         
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Obtem o % de Incremento da 2a. BarGauge					   Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		nIncPercG2 := SuperGetMv( "MV_PONINCP" , NIL , 5 , cLastFil )

		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define o Contador para o Processo 1                          Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		--nCount1Time
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Define o Numero de Elementos da BarGauge                     Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		BarGauge1Set( nLoops )
		/*/
		здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		Ё Inicializa Mensagem na 1a BarGauge                           Ё
		юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IncProcG1( cMsgBarG1 , .F. )

	EndIf	
	
	For nLoop:=1 to nLoops
	
		// Informacoes do semaforo
		cJobFile:= cStartPath + CriaTrab(Nil,.F.)+".job"
		
		// Adiciona o nome do arquivo de Job no array aJobAux
		aAdd(aJobAux,{StrZero(nLoop,2),cJobFile})
	
		// Inicializa variavel global de controle de thread
		cJobAux:="PNM010"+cEmpAnt+cFilAnt+StrZero(nLoop,2)
		PutGlbValue(cJobAux,"0")
		GlbUnLock()
		
		PutGlbValue("nFun"+StrZero(nLoop,2),"0")
		GlbUnLock()
		
		PutGlbValue('aLog'+StrZero(nLoop,2),"")
		GlbUnLock()
		
		PutGlbValue('aMarc'+StrZero(nLoop,2),"")
		GlbUnLock()	
		//зддддддддддддддддддд©
		//Ё Dispara thread    Ё
		//юддддддддддддддддддды                          
		StartJob("Pnm010Thread",GetEnvServer(),.F.,{cEmpAnt,cFilAnt,aRegSRA[nLoop],cJobFile,StrZero(nLoop,2),lWorkFlow,dPerIni,dPerFim,dPerDe,dPerAte,nAponta,nTipo,nReaponta,dDataBase,__cUserId,cUserBkp})
		
	Next nLoop
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Controle de Seguranca para MULTI-THREAD                                   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nLoop:=1 to nLoops

		nPos := aScan(aJobAux,{|x| x[1] == StrZero(nLoop,2)})
			
		// Informacoes do semaforo
		cJobFile:= aJobAux[nPos,2]
	
		// Inicializa variavel global de controle de thread
		cJobAux:="PNM010"+cEmpAnt+cFilAnt+StrZero(nLoop,2)
	
		While .T.
		
			If !( lWorkFlow )

				nRegsOk := 0
				
				For nLoopAux := 1 to nLoops
					nRegsOk += Val(GetGlbValue("nFun"+StrZero(nLoopAux,2)))
				Next nLoopAux
				
				If nRegsOk >= nTotRegs
					nTotRegs += nTotThread
					
					/*/
					здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					ЁIncrementa a Barra de Gauge referente ao Turno				   Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
					IncPrcG1Time( cMsgBarG1 , nRecsBarG , cTimeIni , .F. , nCount1Time , nIncPercG1 , lIncProcG1 )
				EndIf
				
				For nRegsAux := nRegsAux to nRegsOk
					IF ( ( nTipo == 2 ) .or. ( nTipo == 3 ) )
						IncPrcG2Time( STR0093 , nSraLstRec , cTimeIni , .F. , nCountTime , nIncPercG2 )	//'Apontadas...: '
					Else
						IncPrcG2Time( STR0094 , nSraLstRec , cTimeIni , .F. , nCountTime , nIncPercG2 )	//'Classificadas...: '
					EndIf
				Next nRegsAux
			EndIf

			Do Case
				// TRATAMENTO PARA ERRO DE SUBIDA DE THREAD
				Case GetGlbValue(cJobAux) == '0'
					If nRetry_0 > 50
						Conout(Replicate("-",65))				  						//"-----------------------------------------------------"
						Conout("PONM010: " + STR0148 + " " + StrZero(nLoop,2) )		//"PONM010: NЦo foi possivel subir a thread"
						Conout(Replicate("-",65))  										//"-----------------------------------------------------"
						//зддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Atualiza o log de processamento			    Ё
						//юддддддддддддддддддддддддддддддддддддддддддддды
						Final(STR0148) 	 												//"NЦo foi possivel subir a thread"
					Else
						nRetry_0 ++
					EndIf
				// TRATAMENTO PARA ERRO DE CONEXAO
				Case GetGlbValue(cJobAux) == '1'
					If FCreate(cJobFile) # -1
						If nRetry_1 > 5
							Conout(Replicate("-",65)) 						//"------------------------------------------------"
							Conout("PONM010: " + STR0149 ) 					//"PONM010: Erro de conexao na thread"
							Conout(STR0150 + StrZero(nLoop,2) )				//"Thread numero : "
							Conout(STR0151)									//"Numero de tentativas excedidas"
							Conout(Replicate("-",65))  						//"------------------------------------------------"
							//зддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Atualiza o log de processamento			    Ё
							//юддддддддддддддддддддддддддддддддддддддддддддды
							Final("PONM010: " + STR0149)   					//"PONM010: Erro de conexao na thread"
						Else
			    			// Inicializa variavel global de controle de Job
							PutGlbValue(cJobAux, "0" )
							GlbUnLock()
							// Reiniciar thread
							Conout(Replicate("-",65))				 				//"------------------------------------------------"
							Conout("PONM010: " + STR0149 ) 							//"PONM010: Erro de conexao na thread"
							Conout(STR0152	+ StrZero(nRetry_1,2))					//"Tentativa numero: "
							Conout(STR0153 + StrZero(nLoop,2))						//"Reiniciando a thread : "
							Conout(Replicate("-",65))                 				//"------------------------------------------------"	
							//зддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Dispara thread 						        Ё
							//юддддддддддддддддддддддддддддддддддддддддддддды
							StartJob("Pnm010Thread",GetEnvServer(),.F.,{cEmpAnt,cFilAnt,aRegSRA[nLoop],cJobFile,StrZero(nLoop,2),lWorkFlow,dPerIni,dPerFim,dPerDe,dPerAte,nAponta,nTipo,nReaponta,dDataBase,__cUserId,cUserBkp})
						EndIf
						nRetry_1 ++ 
					EndIf
				// TRATAMENTO PARA ERRO DE APLICACAO
				Case GetGlbValue(cJobAux) == '2'
					If FCreate(cJobFile) # -1
						Conout(Replicate("-",65))									//"-------------------------------------------------"	
						Conout("PONM010: " + STR0154  )								//"PONM010: Erro de aplicacao na thread"
						Conout(STR0150 + StrZero(nLoop,2))							//"Thread numero : "
						Conout(Replicate("-",65))  									//"--------------------------------------------------"	
						//зддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Atualiza o log de processamento			    Ё
						//юддддддддддддддддддддддддддддддддддддддддддддды
						Final("PONM010: " + STR0154) 								//"PONM010: Erro de aplicacao na thread"
					EndIf
				// THREAD PROCESSADA CORRETAMENTE
				Case GetGlbValue(cJobAux) == '3'
					Exit
			EndCase
			Sleep(2500)
		End
	Next nLoop
	
	For nLoop := 1 to nLoops
		cLogError  := GetGlbValue("aLog"+StrZero(nLoop,2))
		GetGlbVars( "aMarc" + StrZero(nLoop, 2), @aMarcNo )
		nX := 1
		If !Empty(cLogError)
			While .T.
				If At("*",cLogError) == 0
					aAdd(aLogFile,cLogError)
					Exit
				Else
					aAdd(aLogFile,SubStr(cLogError,nX,At("*",cLogError)-1))
					cLogError := SubStr(cLogError,At("*",cLogError)+1,Len(cLogError))
				EndIf
			EndDo
		EndIf

		If !Empty(aMarcNo)
			For nMarcs := 1 To Len(aMarcNo)
				aAdd( aMarcNoGer, aClone( aMarcNo[nMarcs] ) )
			Next nMarcs
		EndIf		
	Next nLoop
	nFuncProc := Val(GetGlbValue("nFunProc"))
EndIf

__cUserId:=cUserBkp

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPnm010Thread  Ё Autor Ё Leandro Drumond   Ё Data Ё27.04.2012Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Job para execucao das multi-threads.                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PONM010()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
User Function Pnm010Thread(aParam)
Local nLoop	  	:= 0
Local nLoops   	:= 0
Local nX		:= 0
Local cEmp		:= aParam[1]
Local cFil		:= aParam[2]
Local aRegSRA	:= aParam[3]
Local cJobFile	:= aParam[4]
Local cThread	:= aParam[5]
Local cLogError := ''

Private aTabCalend		:= {}
Private aTabPadrao		:= {}
Private aLogFile		:= {}
Private aCodigos   		:= {}
Private aMarcNoGer		:= {}
Private aTabRef			:= {}
Private bCondDelAut		:= { || .T. }
Private cFilTnoSeqOld	:= "__cFilTnoSeqOld__"
Private cLastFil		:= "__cLastFil__"
Private cFilOld    		:= "__cFilOld__"
Private cFilRefAnt		:= ""
Private dPerIni			:= aParam[7]
Private dPerFim			:= aParam[8]
Private dPerDe			:= aParam[9]
Private dPerAte			:= aParam[10]
Private nIncPercG1		:= 0
Private nIncPercG2		:= 0
Private nAponta			:= aParam[11]
Private nTipo			:= aParam[12]
Private nReaponta		:= aParam[13]
Private nFuncProc		:= 0
Private lSR6Comp		:= .F.
Private lIncProcG1		:= .T.
Private lMultThread		:= .T.
Private lChkPonMesAnt	:= .F.
Private lAbortPrint		:= .F.
Private lWorkFlow 		:= aParam[6]

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue("PNM010"+cEmp+cFil+cThread, "1" )
GlbUnLock()

// Seta job para nao consumir licensas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv( cEmp, cFil,,,'PON') 

IF Empty(cFilAnt)
	cFilAnt:= cFil
Endif

//Iguala database com thread principal
dDataBase := aParam[14]
__cUserId := aParam[15]

Conout(DtoC(Date())+ " " + Time() + " PONM010: " + STR0155 + cThread + STR0156 )

lSR6Comp := Empty( xFilial( "SR6" ) )

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue("PNM010"+cEmp+cFil+cThread, "2" )
GlbUnLock()

DbSelectArea('SRA')

nLoops  := Len(aRegSRA)

For nLoop := 1 to nLoops

	If SRA->( dbSeek( aRegSRA[nLoop][1]+aRegSRA[nLoop][2] ) )
   	   
   		__cUserId := aParam[16]
		Ponm010Aponta( .F. )
		__cUserId := aParam[15] 
			
	EndIf
	
	PutGlbValue("nFun"+cThread,AllTrim(STR(nLoop)))
	GlbUnLock()

Next nLoop

If !Empty(aLogFile)
	For nX := 1 to Len(aLogFile)
		If nX == 1
			cLogError += aLogFile[nX]
		Else
			cLogError += "*" + aLogFile[nX]
		EndIf
		PutGlbValue("aLog"+cThread,cLogError)
		GlbUnLock()
	Next nX
EndIf

If !Empty(aMarcNoGer)
	For nX := 1 to Len(aMarcNoGer)
		PutGlbVars( "aMarc" + cThread, { aClone( aMarcNoGer[nX] ) } )
		GlbUnLock()			
	Next nX
Else
	PutGlbVars( "aMarc" + cThread, {} )
EndIf

Conout(DtoC(Date())+ " " + Time() + " PONM010: " + STR0155 + cThread + STR0157)

// STATUS 3 - Processamento efetuado com sucesso
PutGlbValue("PNM010"+cEmp+cFil+cThread,"3")
GlbUnLock()

//Incrementa contador de funcionarios processados
nFuncProc += Val(GetGlbValue("nFunProc"))
PutGlbValue("nFunProc", STR(nFuncProc) )
GlbUnLock()

Return 

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁPn010AutoRead Ё Autor Ё IP Rh Inovacao    Ё Data Ё09.01.2013Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Retorna o conteudo do array da rotina automatica.          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpA1 - array aAutoItens com os itens a serem incluidos	  Ё╠╠
╠╠Ё          Ё ExpC1 - Nome do campo a ser pesquisado    				  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PONM010()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function Pn010AutoRead( aArray , cCampo )
Local nPos 		:= 0
Local cConteudo := ""

If Len(aArray) > 0
	If ( nPos := aScan ( aArray , {|x| UPPER(AllTrim(x[1])) == UPPER(AllTrim(cCampo)) }) ) > 0
		cConteudo := aArray [ nPos ,2 ]
	Endif
Endif

Return cConteudo

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁIntegDef	    Ё Autor Ё 				    Ё Data Ё22.03.2013Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chama a funГЦo PONN010 para fazer integraГЦo				  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PONM010()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage, cVersaoMU )

Local aRet := {}

aRet:= PONN010( cXml, nTypeTrans, cTypeMessage, cVersaoMU )

Return aRet
