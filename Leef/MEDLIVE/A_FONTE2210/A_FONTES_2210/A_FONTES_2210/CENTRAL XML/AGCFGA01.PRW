#include "protheus.ch"
#include "topconn.ch"


/*/{Protheus.doc} AGCFGA01
//TODO Compatibilizador responsável por criar Tabelas / Campos / Indices / Parametros necessários para integração WMS Spark x Protheus
@author Marcelo Alberto Lauschner 
@since 15/12/2018
@version 1.0
@return Nil 
@type function
/*/
User Function AGCFGA01()

	MsApp():New('SIGACOM')
	oApp:cInternet := NIL
	oApp:CreateEnv()
	PtSetTheme("OCEAN")
	oApp:cStartProg    	:= 'U_AGWMSA04'
	oApp:lMessageBar	:= .T.
	oApp:cModDesc		:= 'SIGACOM'
	__lInternet 		:= .T.
	lMsFinalAuto 		:= .F.
	oApp:lMessageBar	:= .T.
	oApp:Activate()
	
Return




/*/{Protheus.doc} sfComProc
//TODO Função responsável pela execução do Compatibilizador quando confirmado na tela inicial
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return  Nil
@param lEnd, logical, descricao
@type function
/*/
Static Function sfComProc(lEnd)
	Local cTexto    := ''
	Local cFile     :=""
	Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
	Local nRecno    := 0
	Local nI        := 0
	Local nX        :=0
	Local aRecnoSM0 := {}
	Local lOpen     := .F.

	ProcRegua(1)
	IncProc(OemToAnsi("Verificando integridade dos dicionários...."))

	If ( lOpen := MyOpenSm0Ex() )

		dbSelectArea("SM0")
		dbGotop()
		While !Eof()
			If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
				Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
			EndIf
			dbSkip()
		EndDo

		If lOpen
			For nI := 1 To Len(aRecnoSM0)
				SM0->(dbGoto(aRecnoSM0[nI,1]))
				RpcSetType(2)
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

				nModulo := 05 //SIGAFAT
				lMsFinalAuto := .F.
				cTexto += Replicate("-",128)+CHR(13)+CHR(10)
				cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
				ProcRegua(8)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de dados (SX2) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(OemToAnsi("Analisando arquivos de Tabelas SX2. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				//cTexto += ComAtuSX2()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de dados (SX3) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(OemToAnsi("Analisando arquivos campos SX3. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				cTexto += ComAtuSX3(.F./*Cria ZZ0 */)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os indices (SIX) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(OemToAnsi("Analisando arquivos de índices SIX. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				//cTexto += ComAtuSIX()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria Consultas Padroes (SX6)   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(OemToAnsi("Analisando arquivos de parâmetros SX6. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				cTexto += ComAtuSx6() + CHR(13)+ CHR(10)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria Consultas Padroes (SXB)   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(OemToAnsi("Analisando arquivos de consultas padrão SXB. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				//cTexto += ComAtuSXB() + CHR(13)+ CHR(10)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria Gatilhos Padrões (SX7)   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(OemToAnsi("Analisando arquivos de gatilhos padrão SX7. ")+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
				//cTexto += ComAtuSX7() + CHR(13)+ CHR(10)

				__SetX31Mode(.F.)
				For nX := 1 To Len(aArqUpd)
					IncProc(OemToAnsi("Atualizando estruturas. Aguarde... [")+aArqUpd[nx]+"]")
					If Select(aArqUpd[nx])>0
						dbSelecTArea(aArqUpd[nx])
						dbCloseArea()
					EndIf
					X31UpdTable(aArqUpd[nx])
					If __GetX31Error()
						Alert(__GetX31Trace())
						Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
						cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
					EndIf
				Next nX
				RpcClearEnv()

				If !( lOpen := MyOpenSm0Ex() )
					Exit
				EndIf

			Next nI

			If lOpen

				cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto

				__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

				DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
				DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:= oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
				ACTIVATE MSDIALOG oDlg CENTER

			EndIf

		EndIf

	EndIf

Return(.T.)



/*/{Protheus.doc} ComAtuSX2
//TODO Atualização do dicionário de dados para criação da SX2 - 
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return  cTexto, String com o Texto da Atualização efetuada
@type function
/*/
Static Function ComAtuSX2()

	Local aSX2   := {}
	Local aEstrut:= {}
	Local n1Cnt  := 0
	Local n2Cnt  := 0
	Local cTexto := ''
	Local lSX2	 := .F.
	Local cAlias := ''
	Local cPath
	Local cNome

	aEstrut:= {"X2_CHAVE",;
	"X2_PATH"		,;
	"X2_ARQUIVO"	,;
	"X2_NOME"		,;
	"X2_NOMESPA"	,;
	"X2_NOMEENG"	,;
	"X2_DELET"		,;
	"X2_MODO"		,;
	"X2_MODOUN"		,;
	"X2_MODOEMP"		,;
	"X2_TTS"		,;
	"X2_ROTINA"		,;
	"X2_PYME"		,;
	"X2_POSLGT"}

	ProcRegua(Len(aSX2))

	DbSelectArea('SX2')
	DbSetOrder(1)
	MsSeek('SF2')
	cPath := SX2->X2_PATH
	cNome := Substr(SX2->X2_ARQUIVO,4,5)

	AAdd(aSX2,	{	'ZZ0',;					//Chave
	cPath,;									//Path
	'ZZ0'+cNome,;							//Nome do Arquivo
	'Prioridades de Transportadoras',;		//Nome Port
	'Prioridades de Transportadoras',;		//Nome Esp
	'Prioridades de Transportadoras',;		//Nome Ing
	0,;										//Delete
	'E',;									//Modo - (C)Compartilhado ou (E)Exclusivo
	'E',;									//Modo - (C)Compartilhado ou (E)Exclusivo
	'E',;									//Modo - (C)Compartilhado ou (E)Exclusivo
	'',;									//TTS
	'',;									//Rotina
	'S',;									//Pyme
	"1"})									//

	For n1Cnt := 1 To Len(aSX2)
		If	!Empty(aSX2[n1Cnt,1])
			If !MsSeek(aSX2[n1Cnt,1])
				lSX2	:= .T.
				If	!(aSX2[n1Cnt,1]$cAlias)
					cAlias += aSX2[n1Cnt,1]+'/'
				EndIf
				RecLock('SX2',.T.)
				For n2Cnt := 1 To Len(aSX2[n1Cnt])
					If FieldPos(aEstrut[n2Cnt]) > 0
						FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
					EndIf
				Next
				SX2->X2_PATH := cPath
				SX2->X2_ARQUIVO := aSX2[n1Cnt,1]+cNome
				DbCommit()
				MsUnLock()
				IncProc('Atualizando Dicionario de Arquivos...')
			EndIf
		EndIf
	Next
Return cTexto


/*/{Protheus.doc} ComAtuSX3
//TODO Atualização do dicionário de dados para criação da SX3  
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return  cTexto, String com o Texto da Atualização efetuada
@type function
/*/
Static Function ComAtuSX3(lCriaZZ0)
	Local aSX3           := {}
	Local aEstrut        := {}
	Local i              := 0
	Local j              := 0
	Local lSX3	         := .F.
	Local cTexto         := ''
	Local cAlias         := ''
	Local cReserv        := ''
	Local cUsado         := ''
	Local nI             := 0
	Local lRet			 := .F.
	Local cSeqX3		 := "01"

	aEstrut:= { "X3_ARQUIVO"	,;
	"X3_ORDEM"  	,;
	"X3_CAMPO"  	,;
	"X3_TIPO"   	,;
	"X3_TAMANHO"	,;
	"X3_DECIMAL"	,;
	"X3_TITULO" 	,;
	"X3_TITSPA" 	,;
	"X3_TITENG" 	,;
	"X3_DESCRIC"	,;
	"X3_DESCSPA"	,;
	"X3_DESCENG"	,;
	"X3_PICTURE"	,;
	"X3_VALID"  	,;
	"X3_USADO"  	,;
	"X3_RELACAO"	,;
	"X3_F3"     	,;
	"X3_NIVEL"  	,;
	"X3_RESERV" 	,;
	"X3_CHECK"  	,;
	"X3_TRIGGER"	,;
	"X3_PROPRI" 	,;
	"X3_BROWSE" 	,;
	"X3_VISUAL" 	,;
	"X3_CONTEXT"	,;
	"X3_OBRIGAT"	,;
	"X3_VLDUSER"	,; 
	"X3_CBOX"   	,;
	"X3_CBOXSPA"	,;
	"X3_CBOXENG"	,;
	"X3_PICTVAR"	,;
	"X3_WHEN"   	,;
	"X3_INIBRW" 	,;
	"X3_GRPSXG" 	,;
	"X3_FOLDER"		,;
	"X3_PYME"		,;
	"X3_CONDSQL"	,;
	"X3_CHKSQL"		,;
	"X3_IDXSRV"		,;
	"X3_ORTOGRA"	,;
	"X3_IDXFLD"		,;
	"X3_TELA"		,;
	"X3_AGRUP"		,;
	"X3_POSLGT"	}	


	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	//--Pesquisa um campo existente para gravar o Reserv e o Usado
	If SX3->(MsSeek("F2_FILIAL"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next
	EndIf

	//Criacao de novos campos na tabela ZZ0
	If lCriaZZ0
		//01 - ZZ0_FILIAL
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"01",;						//Ordem
		"ZZ0_FILIAL",;				//Campo
		"C",;						//Tipo
		Len(cFilAnt),;			   	//Tamanho
		0,;							//Decimal
		"Filial",;				    //Titulo
		"Sucursal",;				//Titulo SPA
		"Branch",;			  	    //Titulo ENG
		"Filial do Sistema",;		//Descricao
		"Sucursal",;				//Descricao SPA
		"Branch of the System",;	//Descricao ENG
		"@!",;					   	//Picture
		"",;						//VALID
		cUsado,;					//USADO
		"",;						//RELACAO
		"",;						//F3
		1,;							//NIVEL
		cReserv,;					//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT

		//--Pesquisa um campo existente para gravar o Reserv e o Usado
		If SX3->(MsSeek("A4_NOME"))
			For nI := 1 To SX3->(FCount())
				If "X3_RESERV" $ SX3->(FieldName(nI))
					cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
				EndIf
				If "X3_USADO"  $ SX3->(FieldName(nI))
					cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
				EndIf
			Next
		EndIf

		SX3->(MsSeek("C5_TRANSP"))		
		//02 -
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"02",;						//Ordem
		"ZZ0_TRANSP",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA 	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		cUsado,;					//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		cReserv,;					//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"ExistCpo('SA4',M->ZZ0_TRANSP)",;	//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT


		SX3->(MsSeek("A4_NOME"))
		//03 -
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"03",;						//Ordem
		"ZZ0_NOMTRA",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA 	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"IF(!INCLUI,POSICIONE('SA4',1,XFILIAL('SA4')+ZZ0->ZZ0_TRANSP,'A4_NOME'),'')",;	//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		"",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"Posicione('SA4',1,xFilial('SA4')+ZZ0->ZZ0_TRANSP,'A4_NOME')",;		//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT


		SX3->(MsSeek("C5_CLIENTE"))
		//04 -
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"04",;						//Ordem
		"ZZ0_CLIENT",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		"",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"Vazio() .Or. ExistCpo('SA1',M->ZZ0_CLIENT)",;	//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT

		SX3->(MsSeek("C5_LOJACLI"))
		//05 -
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"05",;						//Ordem
		"ZZ0_LOJCLI",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		"",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"Vazio() .Or. ExistCpo('SA1',M->ZZ0_CLIENT+M->ZZ0_LOJCLI)",;	//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT

		SX3->(MsSeek("C5_CONDPAG"))
		//06 -
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"06",;						//Ordem
		"ZZ0_CONDPG",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		"",;						//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"Vazio() .Or. ExistCpo('SE4')",;	//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT


		SX3->(MsSeek("U5_HORA1"))
		//07-
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"07",;						//Ordem
		"ZZ0_HORINI",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		SX3->X3_RESERV,;			//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT

		SX3->(MsSeek("U5_HORA2"))
		//08-
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"08",;						//Ordem
		"ZZ0_HORFIM",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		SX3->X3_RESERV,;			//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT

		SX3->(MsSeek("CB7_PRIORI"))
		//09 -
		Aadd(aSX3,{	"ZZ0",;			//Arquivo
		"09",;						//Ordem
		"ZZ0_PRIORI",;				//Campo
		SX3->X3_TIPO,;				//Tipo
		SX3->X3_TAMANHO	,;		   	//Tamanho
		SX3->X3_DECIMAL	,;			//Decimal
		SX3->X3_TITULO 	,;			//Titulo
		SX3->X3_TITSPA	,;			//Titulo SPA
		SX3->X3_TITENG 	,;			//Titulo ENG
		SX3->X3_DESCRIC	,;			//Descricao
		SX3->X3_DESCSPA	,;			//Descricao SPA
		SX3->X3_DESCENG	,;			//Descricao ENG
		SX3->X3_PICTURE	,;			//Picture   	
		"",;						//VALID
		SX3->X3_USADO,;				//USADO
		"",;						//RELACAO
		SX3->X3_F3,;				//F3
		1,;							//NIVEL
		SX3->X3_RESERV,;			//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"U",;						//PROPRI
		"S",;						//BROWSE
		SX3->X3_VISUAL,;			//VISUAL
		SX3->X3_CONTEXT,;			//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"0=000-Máxima;1=025-Alta;2=050-Média;3=075-Baixa;4=100-Mínima",;						//CBOX
		"0=000-Máxima;1=025-Alta;2=050-Média;3=075-Baixa;4=100-Mínima",;						//CBOX SPA
		"0=000-Máxima;1=025-Alta;2=050-Média;3=075-Baixa;4=100-Mínima",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		SX3->X3_GRPSXG,;			//SXG
		"",;						//FOLDER
		"N",;						//PYME
		"",;						//CONDSQL	
		"",;						//CHKSQL
		"N",;						//IDXSRV
		"N",;						//ORTOGRA
		"N",;						//IDXFLD
		"",;						//TELA
		"",;						//AGRUP
		"1"})						//POSLGT

	Endif

	// Procura última ordem de campos na SX3
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SB1" + "zz",.T.) 
	SX3->(DbSkip(-1))
	cSeqX3	:= SX3->X3_ORDEM

	cSeqX3	:= Soma1(cSeqX3)
	// Verifica se o campo já existe na SX3 e assume a ordem existente
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("B1_XLOCAVA")
		cSeqX3	:= SX3->X3_ORDEM
	Endif

	SX3->(MsSeek("BZ_LOCPAD"))
	//
	Aadd(aSX3,{	"SB1",;			//Arquivo
	cSeqX3,;					//Ordem
	"B1_XLOCAVA",;				//Campo
	SX3->X3_TIPO,;				//Tipo
	SX3->X3_TAMANHO	,;		   	//Tamanho
	SX3->X3_DECIMAL	,;			//Decimal
	"Armz.Pad.Ava",;			//Titulo
	"Armz.Pad.Ava",;			//Titulo SPA
	"Armz.Pad.Ava",;			//Titulo ENG
	"Armz.Pad.Avaria",;			//Descricao
	"Armz.Pad.Avaria",;			//Descricao SPA
	"Armz.Pad.Avaria",;			//Descricao ENG
	SX3->X3_PICTURE	,;			//Picture   	
	"Vazio().Or.ExistCpo('NNR')",;	//VALID
	SX3->X3_USADO,;				//USADO
	"",;						//RELACAO
	SX3->X3_F3,;				//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	SX3->X3_VISUAL,;			//VISUAL
	SX3->X3_CONTEXT,;			//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	SX3->X3_GRPSXG,;			//SXG
	SX3->X3_FOLDER,;			//FOLDER
	"N",;						//PYME
	"",;						//CONDSQL	
	"",;						//CHKSQL
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N",;						//IDXFLD
	"",;						//TELA
	"",;						//AGRUP
	"1"})						//POSLGT

	// Procura última ordem de campos na SX3
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SBZ" + "zz",.T.) 
	SX3->(DbSkip(-1))
	cSeqX3	:= SX3->X3_ORDEM

	cSeqX3	:= Soma1(cSeqX3)
	// Verifica se o campo já existe na SX3 e assume a ordem existente
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("BZ_XLOCAVA")
		cSeqX3	:= SX3->X3_ORDEM
	Endif

	SX3->(MsSeek("BZ_LOCPAD"))
	//
	Aadd(aSX3,{	"SBZ",;			//Arquivo
	cSeqX3,;					//Ordem
	"BZ_XLOCAVA",;				//Campo
	SX3->X3_TIPO,;				//Tipo
	SX3->X3_TAMANHO	,;		   	//Tamanho
	SX3->X3_DECIMAL	,;			//Decimal
	"Armz.Pad.Ava",;			//Titulo
	"Armz.Pad.Ava",;			//Titulo SPA
	"Armz.Pad.Ava",;			//Titulo ENG
	"Armz.Pad.Avaria",;			//Descricao
	"Armz.Pad.Avaria",;			//Descricao SPA
	"Armz.Pad.Avaria",;			//Descricao ENG
	SX3->X3_PICTURE	,;			//Picture   	
	"Vazio().Or.ExistCpo('NNR')",;	//VALID
	SX3->X3_USADO,;				//USADO
	"",;						//RELACAO
	SX3->X3_F3,;				//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	SX3->X3_VISUAL,;			//VISUAL
	SX3->X3_CONTEXT,;			//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	SX3->X3_GRPSXG,;			//SXG
	SX3->X3_FOLDER,;			//FOLDER
	"N",;						//PYME
	"",;						//CONDSQL	
	"",;						//CHKSQL
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N",;						//IDXFLD
	"",;						//TELA
	"",;						//AGRUP
	"1"})						//POSLGT

	// Procura última ordem de campos na SX3
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SB1" + "zz",.T.) 
	SX3->(DbSkip(-1))
	cSeqX3	:= SX3->X3_ORDEM

	cSeqX3	:= Soma1(cSeqX3)
	cSeqX3	:= Soma1(cSeqX3) // Soma 2 vezes por que já pode ter sido feito a soma no item anterior B1_XLOCAVA

	// Verifica se o campo já existe na SX3 e assume a ordem existente
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("B1_XLOCFAL")
		cSeqX3	:= SX3->X3_ORDEM
	Endif

	SX3->(MsSeek("BZ_LOCPAD"))
	//
	Aadd(aSX3,{	"SB1",;			//Arquivo
	cSeqX3,;					//Ordem
	"B1_XLOCFAL",;				//Campo
	SX3->X3_TIPO,;				//Tipo
	SX3->X3_TAMANHO	,;		   	//Tamanho
	SX3->X3_DECIMAL	,;			//Decimal
	"Armz.Pad.Fal",;			//Titulo
	"Armz.Pad.Fal",;			//Titulo SPA
	"Armz.Pad.Fal",;			//Titulo ENG
	"Armz.Pad.Faltas",;			//Descricao
	"Armz.Pad.Faltas",;			//Descricao SPA
	"Armz.Pad.Faltas",;			//Descricao ENG
	SX3->X3_PICTURE	,;			//Picture   	
	"Vazio().Or.ExistCpo('NNR')",;	//VALID
	SX3->X3_USADO,;				//USADO
	"",;						//RELACAO
	SX3->X3_F3,;				//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	SX3->X3_VISUAL,;			//VISUAL
	SX3->X3_CONTEXT,;			//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	SX3->X3_GRPSXG,;			//SXG
	SX3->X3_FOLDER,;			//FOLDER
	"N",;						//PYME
	"",;						//CONDSQL	
	"",;						//CHKSQL
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N",;						//IDXFLD
	"",;						//TELA
	"",;						//AGRUP
	"1"})						//POSLGT

	// Procura última ordem de campos na SX3
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SBZ" + "zz",.T.) 
	SX3->(DbSkip(-1))
	cSeqX3	:= SX3->X3_ORDEM

	cSeqX3	:= Soma1(cSeqX3)
	cSeqX3	:= Soma1(cSeqX3) // Soma 2 vezes por que já pode ter sido feito a soma no item anterior BZ_XLOCAVA

	// Verifica se o campo já existe na SX3 e assume a ordem existente
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("BZ_XLOCFAL")
		cSeqX3	:= SX3->X3_ORDEM
	Endif

	SX3->(MsSeek("BZ_LOCPAD"))
	//
	Aadd(aSX3,{	"SBZ",;			//Arquivo
	cSeqX3,;					//Ordem
	"BZ_XLOCFAL",;				//Campo
	SX3->X3_TIPO,;				//Tipo
	SX3->X3_TAMANHO	,;		   	//Tamanho
	SX3->X3_DECIMAL	,;			//Decimal
	"Armz.Pad.Fal",;			//Titulo
	"Armz.Pad.Fal",;			//Titulo SPA
	"Armz.Pad.Fal",;			//Titulo ENG
	"Armz.Pad.Faltas",;			//Descricao
	"Armz.Pad.Faltas",;			//Descricao SPA
	"Armz.Pad.Faltas",;			//Descricao ENG
	SX3->X3_PICTURE	,;			//Picture   	
	"Vazio().Or.ExistCpo('NNR')",;	//VALID
	SX3->X3_USADO,;				//USADO
	"",;						//RELACAO
	SX3->X3_F3,;				//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	SX3->X3_VISUAL,;			//VISUAL
	SX3->X3_CONTEXT,;			//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	SX3->X3_GRPSXG,;			//SXG
	SX3->X3_FOLDER,;			//FOLDER
	"N",;						//PYME
	"",;						//CONDSQL	
	"",;						//CHKSQL
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N",;						//IDXFLD
	"",;						//TELA
	"",;						//AGRUP
	"1"})						//POSLGT


	// Procura última ordem de campos na SX3
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SB1" + "zz",.T.) 
	SX3->(DbSkip(-1))
	cSeqX3	:= SX3->X3_ORDEM
	cSeqX3	:= Soma1(cSeqX3)	// Soma1 por causa do campo B1_XLOCAVA
	cSeqX3	:= Soma1(cSeqX3)	// Soma1 por causa do campo B1_XLOCFAL
	cSeqX3	:= Soma1(cSeqX3)	// Soma1 para assumir nova ordem

	// Verifica se o campo já existe na SX3 e assume a ordem existente
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("B5_XFILUNQ")
		cSeqX3	:= SX3->X3_ORDEM
	Endif

	SX3->(MsSeek("CK_FILVEN"))
	//
	Aadd(aSX3,{	"SB5",;			//Arquivo
	cSeqX3,;					//Ordem
	"B5_XFILUNQ",;				//Campo
	SX3->X3_TIPO,;				//Tipo
	SX3->X3_TAMANHO	,;		   	//Tamanho
	SX3->X3_DECIMAL	,;			//Decimal
	"Filial Venda",;			//Titulo
	"Sucurs.Venta",;			//Titulo SPA
	"Sales Branch",;			//Titulo ENG
	"Filial de Venda          ",;//Descricao
	"Sucursal de Venta        ",;//Descricao SPA
	"Sales Branch             ",;//Descricao ENG
	SX3->X3_PICTURE	,;			//Picture   	
	"ExistCpo('SM0',cEmpAnt+M->B5_XFILUNQ)",;	//VALID
	SX3->X3_USADO,;				//USADO
	"cFilAnt",;					//RELACAO
	SX3->X3_F3,;				//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	SX3->X3_VISUAL,;			//VISUAL
	SX3->X3_CONTEXT,;			//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	SX3->X3_GRPSXG,;			//SXG
	'1',;						//FOLDER
	"N",;						//PYME
	"",;						//CONDSQL	
	"",;						//CHKSQL
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N",;						//IDXFLD
	"",;						//TELA
	"",;						//AGRUP
	"1"})						//POSLGT


	// Procura última ordem de campos na SX3
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("NNR" + "zz",.T.) 
	SX3->(DbSkip(-1))
	cSeqX3	:= SX3->X3_ORDEM

	cSeqX3	:= Soma1(cSeqX3)
	// Verifica se o campo já existe na SX3 e assume a ordem existente
	DbSelectArea("SX3")
	DbSetOrder(2)
	If DbSeek("NNR_XWMSES")
		cSeqX3	:= SX3->X3_ORDEM
	Endif

	SX3->(MsSeek("NNR_DESCRI"))
	//
	Aadd(aSX3,{	"NNR",;			//Arquivo
	cSeqX3,;					//Ordem
	"NNR_XWMSES",;				//Campo
	SX3->X3_TIPO,;				//Tipo
	SX3->X3_TAMANHO	,;		   	//Tamanho
	SX3->X3_DECIMAL	,;			//Decimal
	"Estratég.WMS",;			//Titulo
	"Estratég.WMS",;			//Titulo SPA
	"Estratég.WMS",;			//Titulo ENG
	"Estratégia WMS Spark",;	//Descricao
	"Estratégia WMS Spark",;	//Descricao SPA
	"Estratégia WMS Spark",;	//Descricao ENG
	""	,;						//Picture   	
	"",;						//VALID
	SX3->X3_USADO,;				//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	SX3->X3_RESERV,;			//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"U",;						//PROPRI
	"S",;						//BROWSE
	SX3->X3_VISUAL,;			//VISUAL
	SX3->X3_CONTEXT,;			//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"Normal=Normal;",;			//CBOX
	"Normal=Normal;",;			//CBOX SPA
	"Normal=Normal;",;			//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	SX3->X3_GRPSXG,;			//SXG
	SX3->X3_FOLDER,;			//FOLDER
	"N",;						//PYME
	"",;						//CONDSQL	
	"",;						//CHKSQL
	"N",;						//IDXSRV
	"N",;						//ORTOGRA
	"N",;						//IDXFLD
	"",;						//TELA
	"",;						//AGRUP
	"1"})						//POSLGT



	ProcRegua(Len(aSX3))

	SX3->(DbSetOrder(2))

	For i:= 1 To Len(aSX3)
		If !Empty(aSX3[i][1])
			If !dbSeek(aSX3[i,3])
				lSX3	:= .T.
				If !(aSX3[i,1]$cAlias)
					cAlias += aSX3[i,1]+"/"
					aAdd(aArqUpd,aSX3[i,1])
				EndIf
				RecLock("SX3",.T.)
				For j:=1 To Len(aSX3[i])
					If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Dicionario de Dados...") //
			Else
				lSX3	:= .T.
				If !(aSX3[i,1]$cAlias)
					cAlias += aSX3[i,1]+"/"
					aAdd(aArqUpd,aSX3[i,1])
				EndIf
				RecLock("SX3",.F.)
				For j:=1 To Len(aSX3[i])
					If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Dicionario de Dados...") //

			Endif
		EndIf
	Next i

	If lSX3
		cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
	EndIf

Return cTexto

/*/{Protheus.doc} ComAtuSIX 
//TODO Atualização do dicionário de dados para criação da SIX  
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return  cTexto, String com o Texto da Atualização efetuada
@type function
/*/
Static Function ComAtuSIX()

	//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
	Local cTexto    := ''
	Local lSix      := .F.
	Local aSix      := {}
	Local aEstrut   := {}
	Local i         := 0
	Local j         := 0
	Local cAlias    := ''
	Local lDelInd   := .F.

	aEstrut:= {"INDICE",;
	"ORDEM"		,;
	"CHAVE"		,;
	"DESCRICAO"	,;
	"DESCSPA"	,;
	"DESCENG"	,;
	"PROPRI"	,;
	"F3"		,;
	"NICKNAME"	,;
	"SHOWPESQ"}

	Aadd(aSIX,{"ZZ0",;													//Indice
	"1",;                 												//Ordem
	"ZZ0_FILIAL+ZZ0_TRANSP+ZZ0_HORINI+ZZ0_HORFIM",; 					//Chave
	"Transp+Hora Ini+Hora Fim",;	           							//Descicao Port.
	"Transp+Hora Ini+Hora Fim",;										//Descicao Spa.
	"Transp+Hora Ini+Hora Fim",;										//Descicao Eng.
	"S",; 																//Proprietario
	"",;  																//F3
	"ZZ0TRANSP",; 														//NickName
	"S"}) 																//ShowPesq

	ProcRegua(Len(aSIX))

	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))

	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			If !MsSeek(aSIX[i,1]+aSIX[i,2])
				RecLock("SIX",.T.)
				lDelInd := .F.
			Else
				RecLock("SIX",.F.)
				lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
			EndIf

			If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
				aAdd(aArqUpd,aSIX[i,1])
				lSix := .T.
				If !(aSIX[i,1]$cAlias)
					cAlias += aSIX[i,1]+"/"
				EndIf
				For j:=1 To Len(aSIX[i])
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
				If lDelInd
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				Endif
			EndIf
			IncProc("Atualizando índices...")
		EndIf
	Next i

	If lSix
		cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
	EndIf

Return cTexto

/*/{Protheus.doc} ComAtuSX6
//TODO Atualização do dicionário de dados para criação da SX6 
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return  cTexto, String com o Texto da Atualização efetuada
@type function
/*/
Static Function ComAtuSX6()

	Local	i,j
	Local	lSX6	:= .F.
	Local 	lIncSX6	:= .F.
	Local 	aSX6	:= {} 
	Local	aEstrut	:= {}
	Local	cAlias	:= ''
	Local	cTexto	:= ''

	aEstrut	:= {"X6_FIL"		,;
	"X6_VAR"		,;
	"X6_TIPO"		,;
	"X6_DESCRIC"	,;
	"X6_DSCSPA"		,;
	"X6_DSCENG"		,;
	"X6_DESC1"		,;
	"X6_DSCSPA1"	,;
	"X6_DSCENG1"	,;
	"X6_DESC2"		,;
	"X6_DSCSPA2"	,;
	"X6_DSCENG2"	,;
	"X6_CONTEUD"	,;
	"X6_CONTSPA"	,;
	"X6_CONTENG"	,;
	"X6_PROPRI"		,;
	"X6_PYME"		,;
	"X6_VALID"		,;
	"X6_INIT"		,;
	"X6_DEFPOR"		,;
	"X6_DEFSPA"		,;
	"X6_DEFENG"}

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKCLI"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Nome do cliente p/ Identificação SOAP   ",;		//"X6_DESCRIC"
	"Spark-WMS Nome do cliente p/ Identificação SOAP   ",;		//"X6_DSCSPA"
	"Spark-WMS Nome do cliente p/ Identificação SOAP   ",;		//"X6_DSCENG"
	""				,;				//"X6_DESC1"
	""				,;				//"X6_DSCSPA1"
	""				,;				//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"CastrillonCB"	,;				//"X6_CONTEUD"
	"CastrillonCB"	,;				//"X6_CONTSPA"
	"CastrillonCB"	,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKUSR"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Usuário p/ Autenticação SOAP            ",;		//"X6_DESCRIC"
	"Spark-WMS Usuário p/ Autenticação SOAP            ",;		//"X6_DSCSPA"
	"Spark-WMS Usuário p/ Autenticação SOAP            ",;		//"X6_DSCENG"
	""				,;				//"X6_DESC1"
	""				,;				//"X6_DSCSPA1"
	""				,;				//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"admin"			,;				//"X6_CONTEUD"
	"admin"			,;				//"X6_CONTSPA"
	"admin"			,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKPSW"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Senha p/ Autenticação SOAP              ",;		//"X6_DESCRIC"
	"Spark-WMS Senha p/ Autenticação SOAP              ",;		//"X6_DSCSPA"
	"Spark-WMS Senha p/ Autenticação SOAP              ",;		//"X6_DSCENG"
	""				,;				//"X6_DESC1"
	""				,;				//"X6_DSCSPA1"
	""				,;				//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"spk123#"		,;				//"X6_CONTEUD"
	"spk123#"		,;				//"X6_CONTSPA"
	"spk123#"		,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKURL"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS URL de Conexão SOAP                     ",;		//"X6_DESCRIC"
	"Spark-WMS URL de Conexão SOAP                     ",;		//"X6_DSCSPA"
	"Spark-WMS URL de Conexão SOAP                     ",;		//"X6_DSCENG"
	""				,;				//"X6_DESC1"
	""				,;				//"X6_DSCSPA1"
	""				,;				//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"http://172.16.10.7:8080/webservice/"				,;				//"X6_CONTEUD"
	"http://172.16.10.7:8080/webservice/"				,;				//"X6_CONTSPA"
	"http://172.16.10.7:8080/webservice/"				,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKINT"	,;				//"X6_VAR"		
	"L"				,;				//"X6_TIPO"		
	"Spark-WMS Define se a Filial usa a Integração WMS ",;		//"X6_DESCRIC"
	"Spark-WMS Define se a Filial usa a Integração WMS ",;		//"X6_DSCSPA"
	"Spark-WMS Define se a Filial usa a Integração WMS ",;		//"X6_DSCENG"
	""				,;				//"X6_DESC1"
	""				,;				//"X6_DSCSPA1"
	""				,;				//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	".T."			,;				//"X6_CONTEUD"
	".T."			,;				//"X6_CONTSPA"
	".T."			,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKIFC"	,;				//"X6_VAR"		
	"L"				,;				//"X6_TIPO"		
	"Spark-WMS Define se abre a interface dados auxilia",;		//"X6_DESCRIC"
	"Spark-WMS Define se abre a interface dados auxilia",;		//"X6_DSCSPA"
	"Spark-WMS Define se abre a interface dados auxilia",;		//"X6_DSCENG"
	"res do produto para integração com o WMS Spark    ",;		//"X6_DESC1"
	"res do produto para integração com o WMS Spark    ",;		//"X6_DSCSPA1"
	"res do produto para integração com o WMS Spark    ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	".T."			,;				//"X6_CONTEUD"
	".T."			,;				//"X6_CONTSPA"
	".T."			,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKIFD"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Id de Usuários que irão editar dados aux",;		//"X6_DESCRIC"
	"Spark-WMS Id de Usuários que irão editar dados aux",;		//"X6_DSCSPA"
	"Spark-WMS Id de Usuários que irão editar dados aux",;		//"X6_DSCENG"
	"iliares do produto para integração com o WMS Spark",;		//"X6_DESC1"
	"iliares do produto para integração com o WMS Spark",;		//"X6_DSCSPA1"
	"iliares do produto para integração com o WMS Spark",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"000000#000121"		,;				//"X6_CONTEUD"
	"000000#000121"		,;				//"X6_CONTSPA"
	"000000#000121"		,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKTPI"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define os tipos de produtos que terão in",;		//"X6_DESCRIC"
	"Spark-WMS Define os tipos de produtos que terão in",;		//"X6_DSCSPA"
	"Spark-WMS Define os tipos de produtos que terão in",;		//"X6_DSCENG"
	"tegração com o WMS-Spark                          ",;		//"X6_DESC1"
	"tegração com o WMS-Spark                          ",;		//"X6_DSCSPA1"
	"tegração com o WMS-Spark                          ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"ME#PA"			,;				//"X6_CONTEUD"
	"ME#PA"			,;				//"X6_CONTSPA"
	"ME#PA"			,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKSB1"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DESCRIC"
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DSCSPA"
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DSCENG"
	"integração para o cadastro Produtos X WMS Spark   ",;		//"X6_DESC1"
	"integração para o cadastro Produtos X WMS Spark   ",;		//"X6_DSCSPA1"
	"integração para o cadastro Produtos X WMS Spark   ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"T_SPARK_SB1_"	,;				//"X6_CONTEUD"
	"T_SPARK_SB1_"	,;				//"X6_CONTSPA"
	"T_SPARK_SB1_"	,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKSD1"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DESCRIC"
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DSCSPA"
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DSCENG"
	"integração para os itens da Nota de entrada X WMS ",;		//"X6_DESC1"
	"integração para os itens da Nota de entrada X WMS ",;		//"X6_DSCSPA1"
	"integração para os itens da Nota de entrada X WMS ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"T_SPARK_SD1_"	,;				//"X6_CONTEUD"
	"T_SPARK_SD1_"	,;				//"X6_CONTSPA"
	"T_SPARK_SD1_"	,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKSD3"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DESCRIC"
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DSCSPA"
	"Spark-WMS Define o nome da Tabela de controle de  ",;		//"X6_DSCENG"
	"integração para os itens de Mov. Interna X WMS    ",;		//"X6_DESC1"
	"integração para os itens de Mov. Interna X WMS    ",;		//"X6_DSCSPA1"
	"integração para os itens de Mov. Interna X WMS    ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"T_SPARK_SD3_"	,;				//"X6_CONTEUD"
	"T_SPARK_SD3_"	,;				//"X6_CONTSPA"
	"T_SPARK_SD3_"	,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKSER"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define a série padrão para geração de   ",;		//"X6_DESCRIC"
	"Spark-WMS Define a série padrão para geração de   ",;		//"X6_DSCSPA"
	"Spark-WMS Define a série padrão para geração de   ",;		//"X6_DSCENG"
	"notas fiscais de saída a partir dos pedidos de ret",;		//"X6_DESC1"
	"notas fiscais de saída a partir dos pedidos de ret",;		//"X6_DSCSPA1"
	"notas fiscais de saída a partir dos pedidos de ret",;		//"X6_DSCENG1"
	"orno do WMS Spark                                 ",;		//"X6_DESC2"
	"orno do WMS Spark                                 ",;		//"X6_DSCSPA2"
	"orno do WMS Spark                                 ",;		//"X6_DSCENG2"
	""				,;				//"X6_CONTEUD"
	""				,;				//"X6_CONTSPA"
	""				,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"


	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARK460"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define o ID dos usuários que não terão  ",;		//"X6_DESCRIC"
	"Spark-WMS Define o ID dos usuários que não terão  ",;		//"X6_DSCSPA"
	"Spark-WMS Define o ID dos usuários que não terão  ",;		//"X6_DSCENG"
	"aplicado filtro de registros no PE M460FIL referen",;		//"X6_DESC1"
	"aplicado filtro de registros no PE M460FIL referen",;		//"X6_DSCSPA1"
	"aplicado filtro de registros no PE M460FIL referen",;		//"X6_DSCENG1"
	"te integração WMS Spark. Exemplo 000000#0000001   ",;		//"X6_DESC2"
	"te integração WMS Spark. Exemplo 000000#0000001   ",;		//"X6_DSCSPA2"
	"te integração WMS Spark. Exemplo 000000#0000001   ",;		//"X6_DSCENG2"
	""				,;				//"X6_CONTEUD"
	""				,;				//"X6_CONTSPA"
	""				,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKA07"	,;				//"X6_VAR"		
	"N"				,;				//"X6_TIPO"		
	"Spark-WMS Define o número de dias somados na      ",;		//"X6_DESCRIC"
	"Spark-WMS Define o número de dias somados na      ",;		//"X6_DSCSPA"
	"Spark-WMS Define o número de dias somados na      ",;		//"X6_DSCENG"
	"database para o limite de expedição no WMS Spark  ",;		//"X6_DESC1"
	"database para o limite de expedição no WMS Spark  ",;		//"X6_DSCSPA1"
	"database para o limite de expedição no WMS Spark  ",;		//"X6_DSCENG1"
	"Usado no WS SparkOrderkBean                       ",;		//"X6_DESC2"
	"Usado no WS SparkOrderkBean                       ",;		//"X6_DSCSPA2"
	"Usado no WS SparkOrderkBean                       ",;		//"X6_DSCENG2"
	"2"				,;				//"X6_CONTEUD"
	"2"				,;				//"X6_CONTSPA"
	"2"				,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"


	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKEPN"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define as espécies de documentos que pod",;		//"X6_DESCRIC"
	"Spark-WMS Define o número de dias somados na      ",;		//"X6_DSCSPA"
	"Spark-WMS Define o número de dias somados na      ",;		//"X6_DSCENG"
	"em ser integrados entre o Protheus e WMS Spark    ",;		//"X6_DESC1"
	"em ser integrados entre o Protheus e WMS Spark    ",;		//"X6_DSCSPA1"
	"em ser integrados entre o Protheus e WMS Spark    ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"SPED#NF#NFA#NFS#NFE#"	,;		//"X6_CONTEUD"
	"SPED#NF#NFA#NFS#NFE#"	,;		//"X6_CONTSPA"
	"SPED#NF#NFA#NFS#NFE#"	,;		//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"


	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKFIL"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define o código de Empresa/Filial que   ",;		//"X6_DESCRIC"
	"Spark-WMS Define o código de Empresa/Filial que   ",;		//"X6_DSCSPA"
	"Spark-WMS Define o código de Empresa/Filial que   ",;		//"X6_DSCENG"
	"serão integrados entre o Protheus e WMS Spark     ",;		//"X6_DESC1"
	"serão integrados entre o Protheus e WMS Spark     ",;		//"X6_DSCSPA1"
	"serão integrados entre o Protheus e WMS Spark     ",;		//"X6_DSCENG1"
	"Informar no formato cEmpAnt+cFilAnt               ",;		//"X6_DESC2"
	"Informar no formato cEmpAnt+cFilAnt               ",;		//"X6_DSCSPA2"
	"Informar no formato cEmpAnt+cFilAnt               ",;		//"X6_DSCENG2"
	"0101001001#0103009031#0101001036#0101001046"	,;						//"X6_CONTEUD"
	"0101001001#0103009031#0101001036#0101001046"	,;						//"X6_CONTSPA"
	"0101001001#0103009031#0101001036#0101001046"	,;						//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	AADD(aSX6,{"",;					//"X6_FIL"		
	"MVSPARKARM"	,;				//"X6_VAR"		
	"C"				,;				//"X6_TIPO"		
	"Spark-WMS Define os armazéns da filial que terá   ",;		//"X6_DESCRIC"
	"Spark-WMS Define os armazéns da filial que terá   ",;		//"X6_DSCSPA"
	"Spark-WMS Define os armazéns da filial que terá   ",;		//"X6_DSCENG"
	"integração com o WMS-Spark                        ",;		//"X6_DESC1"
	"integração com o WMS-Spark                        ",;		//"X6_DSCSPA1"
	"integração com o WMS-Spark                        ",;		//"X6_DSCENG1"
	""				,;				//"X6_DESC2"
	""				,;				//"X6_DSCSPA2"
	""				,;				//"X6_DSCENG2"
	"01"			,;				//"X6_CONTEUD"
	"01"			,;				//"X6_CONTSPA"
	"01"			,;				//"X6_CONTENG"
	"U"				,;				//"X6_PROPRI"
	""				,;				//"X6_PYME"	
	""				,;				//"X6_VALID"
	""				,;				//"X6_INIT"
	""				,;				//"X6_DEFPOR"
	""				,;				//"X6_DEFSPA"
	""})							//"X6_DEFENG"

	ProcRegua(Len(aSX6))

	DbSelectArea("SX6")
	SX6->(DbSetOrder(1))

	For i:= 1 To Len(aSX6)
		If !Empty(aSX6[i][2])
			If !dbSeek(Padr(aSX6[i,1],Len(SX6->X6_FIL))+aSX6[i,2])
				lSX6	:= .T.
				If !(aSX6[i,2]$cAlias)
					cAlias += aSX6[i,2]+"/"
				EndIf
				RecLock("SX6",.T.)
				For j:=1 To Len(aSX6[i])
					If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL 
						FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Dicionario de Dados...") //
			Else
				lSX6	:= .T.
				If !(aSX6[i,2]$cAlias)
					cAlias += aSX6[i,2]+"/"
				EndIf
				RecLock("SX6",.F.)
				For j:=1 To Len(aSX6[i])										// Evita que se o parâmetro já exista o conteúdo seja atualizado
					If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL .And. !(Alltrim(aEstrut[j]) $ "X6_CONTEUD#X6_CONTSPA#X6_CONTENG")
						FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
				IncProc("Atualizando Dicionario de Dados...") //

			Endif
		EndIf
	Next i
	If lSX6
		cTexto += "Parâmetros atualizados  : "+cAlias+CHR(13)+CHR(10)
	EndIf


Return cTexto


/*/{Protheus.doc} ComAtuSX7
//TODO  Atualização do dicionário de dados para criação da SX7
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return cTexto, String com o Texto da atualização executada
@type Static Function
/*/
Static Function ComAtuSX7()

	Local	cTexto 		:= ""               
	Local	cSeq    	:= "000"
	Local	lExistX7	:= .F.		

	DbSelectArea("SX7")
	DbSetOrder(1)
	Dbseek("ZZ0_TRANSP")
	While !Eof() .And. SX7->X7_CAMPO == "ZZ0_TRANSP"
		If Alltrim(SX7->X7_CDOMIN) =="ZZ0_NOMTRA"
			lExistX7	:= .T.		
		Endif            
		cSeq	:= SX7->X7_SEQUENC
		DbSelectArea("SX7")
		DbSkip()
	Enddo

	If !lExistX7
		RecLock("SX7",.T.)
		SX7->X7_CAMPO	:= "ZZ0_TRANSP"
		SX7->X7_SEQUENC := Soma1(cSeq)
		SX7->X7_REGRA	:= "SA4->A4_NOME"
		SX7->X7_CDOMIN 	:= "ZZ0_NOMTRA"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "SA4"
		SX7->X7_ORDEM   := 1
		SX7->X7_CHAVE	:= 'xFilial("SA4")+M->ZZ0_TRANSP'
		SX7->X7_CONDIC  := ' '
		SX7->X7_PROPRI	:= "U"
		MsUnlock()
		cTexto += "ZZ0_TRANSP Sequencia "+ Soma1(cSeq)
	Endif


Return cTexto

/*/{Protheus.doc} ComAtuSXB
//TODO Atualização do dicionário de dados para criação da SXB 
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return  cTexto, String com o Texto da Atualização efetuada
@type function
/*/

Static Function ComAtuSXB()

Return ''

Static Function sfOldSXB

	Local cTexto := ""
	Local cAlias := 'AIE'
	DbSelectArea('SXB')
	DbSetOrder(1)

	If !DbSeek(cAlias)
		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '1'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With 'DB'
		Replace XB_DESCRI	With 'Calc Nesc'
		Replace XB_CONTEM	With cAlias
		MsUnLock()

		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '2'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '01'
		Replace XB_DESCRI	With 'Nr. Calculo'
		MsUnLock()

		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '4'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '01'
		Replace XB_DESCRI	With 'Filial'
		Replace XB_CONTEM	With 'AIE_FILIAL'
		MsUnLock()

		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '4'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '02'
		Replace XB_DESCRI	With 'Nr Calculo'
		Replace XB_CONTEM	With 'AIE_NUM'
		MsUnLock()


		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '4'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '03'
		Replace XB_DESCRI	With 'Filial Centr'
		Replace XB_CONTEM	With 'AIE_FILCEN'
		MsUnLock()


		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '4'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '04'
		Replace XB_DESCRI	With 'Filial Neces'
		Replace XB_CONTEM	With 'AIE_FILNEC'
		MsUnLock()


		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '4'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '05'
		Replace XB_DESCRI	With 'Descricao'
		Replace XB_CONTEM	With 'AIE_DESPRO'
		MsUnLock()


		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '4'
		Replace XB_SEQ		With '01'
		Replace XB_COLUNA	With '06'
		Replace XB_DESCRI	With 'Dt. Proc.'
		Replace XB_CONTEM	With 'AIE_DTPROC'
		MsUnLock()


		RecLock('SXB', .T.)
		Replace XB_ALIAS 	With cAlias
		Replace XB_TIPO		With '5'
		Replace XB_SEQ		With '01'
		Replace XB_CONTEM	With 'AIE_NUM'
		MsUnLock()

	EndIf


	//cTexto += "Consultas atualizadas  : "+cAlias+CHR(13)+CHR(10)
Return cTexto

/*/{Protheus.doc} MyOpenSM0Ex
//TODO Função responsável pela abertura do arquivo SIGAMAT.EMP
@author Marcelo Alberto Lauschner
@since 15/12/2018
@version 1.0
@return lOpen, Lógico se conseguiu abrir o arquivo de empresas

@type function
/*/
Static Function MyOpenSM0Ex()

	Local lOpen := .F.
	Local nLoop := 0

	For nLoop := 1 To 20
		dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex("SIGAMAT.IND")
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop

	If !lOpen
		Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
	EndIf

Return( lOpen )

/*
Teste de Pontos de Entrada em Uso 

User Function A250ETRAN()
Return 

User Function MA260D3F()
Return 

User Function MA260EST()
Return 

User Function MA260EXC()
Return 

User Function MA261EST()
Return 

User Function MA261EXC()
Return 

User Function MA261TRD3()
Return 

User Function MT250EST()
Return 

User Function A410CONS()
Return 

User Function M410ALOK()
Return 

User Function M410PVNF()
Return 


User Function OMS200FIM()
Return 

User Function A103VLEX()
Return 

User Function A140EXC()
Return 

User Function BVIEWSB2()
Return 

User Function MT100AGR()
Return 

User Function MT100CLA()
Return 

User Function MT140SAI()
Return 

User Function MT103DNF()
Return 
User Function MT116AGR()
Return 
User Function MA116BUT()
Return 
User Function MT116GRV()
Return 
User Function A103CND2()
Return 
User Function MTPROCP3()
Return 
User Function MT116OK()
Return 
User Function MT140CPO()
Return 
User Function MTA103MNU()
Return 
User Function MT100GRV()
Return 
User Function MA103BUT()
Return 
User Function MA140BUT()
Return 
User Function MT103FIN()
Return 
*/



