#Include "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
//#Include "FINA435.CH"


/*苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北
北谀哪哪哪哪穆哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪穆哪哪哪履哪哪哪哪目北
北矲un噮o    ?FinA435  ?Autor ?Aldo Barbosa dos Santos?Data ?31/05/11 潮?
北媚哪哪哪哪呐哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪牧哪哪哪聊哪哪哪哪拇北
北矰escri噮o ?Retorno da comunica噭o banc爎ia via Job - Pagar             潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北砈intaxe   ?FinA205()                                                   潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?Uso      ?Generico                                                    潮?
北媚哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?		ATUALIZACOES SOFRIDAS                                          潮?
北媚哪哪哪哪哪穆哪哪哪哪履哪哪穆哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?          	? /  /  ?     ?                                          潮?
北滥哪哪哪哪哪牧哪哪哪哪聊哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁北
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?*/
User Function F435(aParam)

Local nCntFor

// Executa apenas se for chamado pelo Schedule
// a variavel abaixo e util para debug da rotina via execucao normal
Private lExecJob := .F.
Private aMsgSch  := {}

// seta uma empreas 
//RpcSetEnv( '99', '01' )

Private cCadastro  := "Retorno Bancario Automatico (Pagar)" // 

ConOut("F435 - "+cCadastro+Dtoc(Date())+" "+Time())

if Valtype(aParam) <> "A"
	ConOut("F435 - *** - "+"Processo pode ser executado apenas via Schedule") // 
	Return Nil
Endif

lExecJob := .T.

// manter posicionado pois o FINA200 vai utilizar estas informacoes
if Valtype(aParam) == "A"
    ConOut("F435 - ABRIU EMPRESA -> *** "+Dtoc(Date())+" "+Time())
	RpcSetEnv( aParam[1], aParam[2] )
Endif

BatchProcess(cCadastro, cCadastro , "FA435JOB" , { || FA435JOB() } , { || .F. } )

// se o parametro nao esta definido, envia as mensagens para o console
If Empty(GetMv("MV_RETMAIL",, "")) .and. Len(aMsgSch) > 0
	For nCntFor := 1 to Len(aMsgSch)
		ConOut(aMsgSch[nCntFor])
	Next
EndIf

ConOut("F435 - fim -> *** "+cCadastro+Dtoc(Date())+" "+Time())
RpcClearEnv()

Return Nil



/*苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北
北谀哪哪哪哪穆哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪穆哪哪哪履哪哪哪哪目北
北矲un噮o    ?FA435JOB ?Autor ?Aldo Barbosa dos Santos?Data ?15/05/11 潮?
北媚哪哪哪哪呐哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪牧哪哪哪聊哪哪哪哪拇北
北矰escri噮o ?Retorno da comunica噭o banc爎ia via Job                     潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北砈intaxe   ?FA435JOB()                                                  潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?Uso      ?Generico                                                    潮?
北媚哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?		ATUALIZACOES SOFRIDAS                                          潮?
北媚哪哪哪哪哪穆哪哪哪哪履哪哪穆哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?          	? /  /  ?     ?                                          潮?
北滥哪哪哪哪哪牧哪哪哪哪聊哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁北
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?*/
Static Function FA435JOB()

Local cPerg	:= Padr("AFI430",Len(SX1->X1_GRUPO))
Local cQuery  // query de bancos que serao executados automaticamente
Local aVetPar // vetor das perguntas
Local cAlias  // alias temporario dos banco que serao executados
Local nA, nB
Local _ni := 0

SEE->( Dbsetorder(1))

// le as perguntas do FINA430 que serao modificadas de acordo com os novos
// campos da tabela de bancos
//Pergunte(cPergunta,lAsk,cTitle,lOnlyView,oDlg,lUseProf,aPerg,lBreakLine,lHasHelp)
Pergunte(cPerg,    .F., Nil,    Nil,     Nil, .F.)

// seleciona todas as contas que estao programadas para recebimento automatico
cQuery := "SELECT R_E_C_N_O_ REGSEE "
cQuery += " FROM "+RetSqlName("SEE")+ " SEE "
cQuery += "WHERE EE_FILIAL ='"+xFilial("SEE")+"'"
cQuery += "  AND EE_RETAUT IN ('2','3') " // 1.recebimento; 3.ambos
cQuery += "  AND SEE.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY EE_DIRREC"

cAlias := GetNextAlias()
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAlias,.T.,.T.)

Do While (cAlias)->( ! Eof())
	
    ConOut("F435 - QUERY COM REGISTRO -> *** "+Dtoc(Date())+" "+Time())
    // manter posicionado pois o FINA430 vai utilizar estas informacoes
	SEE->( Dbgoto( (cAlias)->REGSEE))

	//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
	//?Perguntas do FINA430                               ?
	//?                                                   ?
	//?MV_PAR01: Mostra Lanc. Contab  ? Sim Nao           ?
	//?MV_PAR02: Aglutina Lanc. Contab? Sim Nao           ?
	//?MV_PAR03: Arquivo de Entrada   ?                   ?
	//?MV_PAR04: Arquivo de Config    ?                   ?
	//?MV_PAR05: Banco                ?                   ?
	//?MV_PAR06: Agencia              ?                   ?
	//?MV_PAR07: Conta                ?                   ?
	//?MV_PAR08: SubConta             ?                   ?
	//?MV_PAR09: Contabiliza          ?                   ?
	//?MV_PAR10: Padrao Cnab          ? Modelo1 Modelo 2  ?
	//?MV_PAR11: Processa filiais     ? Modelo1 Modelo 2  ?
	//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁

	// verifica se todos os parametros necessarios foram preechindos e grava no log
	if ! SEE->EE_RETAUT $ "123" .or. FA205ERRO()
		(cAlias)->( Dbskip())
		Loop
	Endif	

	// atualiza o pergunte do FINA200 de acordo com a tabela de bancos
	aVetPar := {{mv_par01,'2'						},; // 01	Mostra Lanc Contab ?
					{mv_par02,SEE->EE_AGLCTB		},; // 02	Aglut Lancamentos ?
					{mv_par03, mv_par03          	},; // 03	Arquivo de Entrada ?
					{mv_par04,SEE->EE_CFGPAG		},; // 04	Arquivo de Config ?
					{mv_par05,SEE->EE_CODIGO		},; // 05	Codigo do Banco ?
					{mv_par06,SEE->EE_AGENCIA		},; // 06	Codigo da Agencia ?
					{mv_par07,SEE->EE_CONTA			},; // 07	Codigo da Conta ?
					{mv_par08,SEE->EE_SUBCTA		},; // 08	Codigo da Sub-Conta ?
					{mv_par09, '2'						},; // 09	Contabiliza On Line ?
					{mv_par10,SEE->EE_CNABPG 		},; // 10	Configuracao CNAB ?
					{mv_par11,SEE->EE_PROCFL		},; // 11	Processa Filial?
					{mv_par12,'2'						}}  // 12	Considera Multiplas naturezas ?

	// le os arquivos do diretorio configurado
	cDirArq := SUBSTR(Alltrim(SEE->EE_DIRPAG),1,AT("-",Alltrim(SEE->EE_DIRPAG))-1)+"-PAGAMENTO-92559830000171\" //Alltrim(SEE->EE_DIRPAG)
	cDirBk  := Alltrim(SEE->EE_BKPPAG) 
	cDirInc := Alltrim(SEE->EE_INCPAG)
    aArq    := Directory(cDirArq+"*.*")
	For nA := 1 to Len(aArq)
		// armazena o nome do arquivo nos parametros
		aVetPar[03,2] := cDirArq+aArq[nA,1]

		// atualiza as perguntas do FINA430 conforme os dados do arquivo de bancos
		SX1->( dbSetORder(1))
		For nB := 1 to Len(aVetPar)
			If SX1->( DbSeek(PadR( cPerg, Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
				Reclock("SX1",.F.)
                SX1->X1_CNT01 := substr(aVetPar[nB,2],1,60)
                SX1->X1_CNT02 := substr(aVetPar[nB,2],61,60)
                SX1->X1_CNT03 := substr(aVetPar[nB,2],121,60)
				if SX1->X1_GSC == "C"
					SX1->X1_PRESEL := Val(aVetPar[nB,2])
				Endif	

				SX1->( MsUnlock() )
		    EndIf
		Next

        ConOut("F435 - parametro rotina AFI430-> *** "+aVetPar[3,2]+" ****"+Dtoc(Date())+" "+Time())

		// atualiza o pergunte do FINR650
		aVet650 := {{mv_par01	, aVetPar[03,2]	},; // 01 Arquivo de Entrada ?          	 
						{mv_par02	, SEE->EE_CFGPAG	},; // 02 Arquivo de Config ?           	
						{mv_par03	, SEE->EE_CODIGO	},; // 03 Codigo do Banco ?             
						{mv_par04	, SEE->EE_AGENCIA	},; // 04 Codigo da Agencia ?           
						{mv_par05	, SEE->EE_CONTA	},; // 05 Codigo da Conta ?             
						{mv_par06	, SEE->EE_SUBCTA	},; // 06 Codigo da SubConta ?          
						{mv_par07	, "2"					},; // 07 Carteira ?  1=Receber;2=Pagar
						{mv_par08	, SEE->EE_CNABPG	}}  // 08 Configuracao CNAB ?           

		// atualiza as perguntas do FINR650 conforme os dados do arquivo de bancos
		SX1->( dbSetORder(1))
		For nB := 1 to Len(aVet650)
			If SX1->( DbSeek(PadR("FIN650", Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
				Reclock("SX1",.F.)
				SX1->X1_CNT01 := aVet650[nB,2]
				if SX1->X1_GSC == "C"
					SX1->X1_PRESEL := Val(aVet650[nB,2])
				Endif	

				SX1->( MsUnlock() )
		    EndIf
		Next


         ConOut("F435 - parametro rotina FIN650-> *** "+aVet650[1,2]+" ****"+Dtoc(Date())+" "+Time())

  		// controle de mensagens de erro
  		aMsgSch := {}

  		// controle de titulos baixados
  		aFA205R := {}

		// executa a consistencia antes de executar o recebimento
		FINR650()
        ConOut("F435 - rodou o relatorio FIN650-> *** "+Dtoc(Date())+" "+Time())
		// executa o programa de recebimento
		FINA430()
        ConOut("F435 - rodou o relatorio FINA430-> *** "+Dtoc(Date())+" "+Time())

//		if Len(aMsgSch) > 0 .or. Len(aFA205R) > 0
		//FA205MAIL("Retorno Bancario Automatico (Pagar)",aVetPar[03,2],aMsgSch) // 
		
		if Len(aMsgSch) == 0
			// copia o arquivo para o diretorio de backup se não tiver erro no arquivo
			cArq 	:= aArq[nA,1] 
			if ! _CopyFile(aVetPar[03,2], cDirBk+cArq)
				Conout("F435 - Nao foi possivel copiar o arquivo "+aVetPar[03,2]+" para o diretorio "+cDirBk) //  # 
			Else
				Ferase(aVetPar[03,2])
                Conout("F435 - arquivo copiado bkp *** "+Dtoc(Date())+" "+Time()) //  # 
      	    Endif
        Else
            // copia o arquivo para o diretorio de backup se tiver alguma inconsistencia
            cArq 	:= aArq[nA,1] 
			if ! _CopyFile(aVetPar[03,2], cDirInc+cArq)
				Conout("F435 - Nao foi possivel copiar o arquivo "+aVetPar[03,2]+" para o diretorio "+cDirInc) //  # 
			Else
				Ferase(aVetPar[03,2])
                Conout("F435 - arquivo copiado Inconsistencia *** "+Dtoc(Date())+" "+Time()) //  # 
      	    Endif

            ConOut("F435 - Com erro no array aMsgSch *** "+Dtoc(Date())+" "+Time())
            
            For _ni := 1 to len(aMsgSch)
                ConOut(aMsgSch[_ni])
            Next _ni

            ConOut("F435 - Fim erro no array aMsgSch *** "+Dtoc(Date())+" "+Time())
		Endif		
		
	Next

	(cAlias)->( Dbskip())

Enddo

(cAlias)->( DbcloseArea())

Return
