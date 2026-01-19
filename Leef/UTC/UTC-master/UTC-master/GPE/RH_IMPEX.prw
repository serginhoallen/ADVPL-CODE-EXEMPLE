#include "rwmake.ch"
#include "Protheus.Ch"
#INCLUDE "TOPCONN.CH"


// incluido pelo assistente de conversao do AP5 IDE em 08/10/01

User Function RH_IMPEX()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
	ValidPerg()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRA"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar datas para o Cadastro de Funcionarios
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRADATA_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRADATA_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",60,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,06,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=substr(linha_STR,6,6)
		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
		_xFilial:=substr(linha_STR,20,4)

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(_xFilial+_cMat,.f.)

		if found()

			Reclock("SRA",.f.)
			SRA->RA_ADMISSA   := _dAdm
			SRA->RA_NASC      := _dNasc
			MsUnlock()

		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return

///IMPORTA VALE TRANSPORTE


User Function RH_IMPVT()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
	ValidPerg1()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRA"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Vale YTransporte para o Cadastro de Funcionarios
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRATRAN_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRATRAN_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc1() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc1()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",60,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,06,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=substr(linha_STR,11,6)
		//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		//		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
		_xFilial:=substr(linha_STR,5,4)

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(_xFilial+_cMat,.f.)

		if found()

			Reclock("SRA",.f.)
			SRA->RA_VT_TNH := 'S'
			MsUnlock()

		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg1()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return

///IMPORTA VENCIMENTO EXPERIENCIA



// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRAEXP_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc2() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc2()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",80,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,03,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=substr(linha_STR,03,6)
		//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		_dExp:=ctod(SUBSTR(LINHA_STR,63,02)+"/"+SUBSTR(LINHA_STR,66,02)+"/"+SUBSTR(LINHA_STR,69,04))
		_xFilial:=substr(linha_STR,13,4)

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(_xFilial+_cMat,.f.)

		if found()

			Reclock("SRA",.f.)
			SRA->RA_VCTOEXP:= _dExp
			MsUnlock()

			//      MSGALERT(_xFilial+_cMat+dtos(_dExp))

		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg2()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return



///IMPORTA DEPENDENTES


User Function RH_IMPDEP()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
	ValidPerg3()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRB"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Dependentes "
	@ 33, 014 SAY "para o Cadastro de Dependentes da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRBIMP_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRBIMP_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc3() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc3()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",250,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,10,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return
	//Endif



	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	u_showtrb(cArqTra)

	Do While !Eof()

		//RB_FILIAL+RB_MAT+RB_COD

		_cMat:=substr(linha_STR,10,6)
		_cOrdem:=substr(linha_STR,24,1)
		_nNome:=substr(linha_STR,25,35)
		_dNasc:=ctod(SUBSTR(LINHA_STR,77,02)+"/"+SUBSTR(LINHA_STR,80,02)+"/"+SUBSTR(LINHA_STR,83,04))
		_nLocal:=substr(linha_STR,87,25)
		_nCartorio:=substr(linha_STR,120,20)
		_nReg:=substr(linha_STR,141,10)
		_nFilho:=substr(linha_STR,155,1)
		_ndepen:=substr(linha_STR,175,1)
		_nLivro:=substr(linha_STR,220,8)
		_nFolha:=substr(linha_STR,228,8)
		_xFilial:=POSICIONE("SRA",13,_cMat,"RA_FILIAL")

		//        MSGALERT(_xFilial,_cMat)

		DbSelectArea("SRB")
		DbSeek(_xFilial+_cMat+_cOrdem,.f.)

		If !found()
			Reclock("SRB",.T.)
			SRB->RB_FILIAL:= _xFilial
			SRB->RB_MAT:= _cMat
			SRB->RB_COD:= STRZERO(VAL(_cOrdem),2,0)
			SRB->RB_NOME:=_nNome
			SRB->RB_DTNASC:=_dNasc
			SRB->RB_TPDEP:='03'
			SRB->RB_GRAUPAR:= 'F'
			SRB->RB_TIPIR:='2'
			SRB->RB_TIPSF:='2'
			SRB->RB_LOCNASC:=_nLocal
			SRB->RB_CARTORI:=_nCartorio
			SRB->RB_NREGCAR:=_nReg
			SRB->RB_NUMLIVR:=_nLivro
			SRB->RB_NUMFOLH:=_nFolha

			MsUnlock()
		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg3()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return


//importa almoco


User Function RH_IMPALM()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
	ValidPerg4()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRA"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Almoço para o Cadastro de Funcionarios
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRAALM_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRAALM_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc4() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc4()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",60,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,06,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=substr(linha_STR,11,6)
		//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		//		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
		_xFilial:=substr(linha_STR,5,4)

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(_xFilial+_cMat,.f.)

		if found()

			Reclock("SRA",.f.)
			SRA->RA_VR_TNH := 'S'
			MsUnlock()

		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg4()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return



//assistencial

User Function RH_IMPASS()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
	ValidPerg5()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRA"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Assistencial para o Cadastro de Funcionarios
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRAASS_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRAASS_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc5() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc5()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",60,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,06,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=substr(linha_STR,11,6)
		//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		//		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
		_xFilial:=substr(linha_STR,5,4)

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(_xFilial+_cMat,.f.)

		if found()

			Reclock("SRA",.f.)
			SRA->RA_ASSIST := '1'
			MsUnlock()

		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg5()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return

///----------------------------endereco

//assistencial

User Function RH_IMPEND()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPHG",len(SX1->X1_GRUPO)," ")
	ValidPerg6()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRA"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Endereco para o Cadastro de Funcionarios
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPHG")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRAEND_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRAEND_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc6() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc6()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",250,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,06,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return            //
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=Substr(linha_STR,11,6)
		//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		//		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
		_xFilial:=substr(linha_STR,5,4)
		//_nEnd:=substr(linha_STR,65,55)
		_nMunicip:=substr(linha_STR,61,24)
		_nCEP    :=substr(linha_STR,84,08)

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(_xFilial+_cMat,.f.)

		if found()

			Reclock("SRA",.f.)
			//		SRA->RA_LOGRDSC:=_nEnd
			SRA->RA_MUNICIP:=_nMunicip
			SRA->RA_CEP    :=_nCep
			MsUnlock()

		Endif

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg6()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return


//-------------------------------------------------



User Function RH_PROGFER()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPFER",len(SX1->X1_GRUPO)," ")
	ValidPerg8()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Geracao da programacao de Ferias"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Programacao de Ferias"
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPFER")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRAPRG_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRAPRG_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc8() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc8()

	cQuery := " SELECT * FROM " + RetSqlName('SRA') +" AS SRA "
	cQuery += " WHERE D_E_L_E_T_ <> '*'
	cQuery += " AND RA_MAT >= '005638'
	cQuery += " ORDER BY RA_MAT

	TCQUERY cQuery NEW ALIAS "_TRB"
	count to _nLastRec
	ProcRegua(_nLastRec)

	_trb -> (dbgoTop ())

	Do while !eof()

		_cMat:=_trb->RA_MAT
		_xFilial:=_trb->RA_FILIAL

		DbSelectArea("SRF")
		DbSEtOrder(1)
		DbSeek(_xFilial+_cMat)

		If !found()

			_cMat:= _trb->ra_mat
			_dAdm:= STOD(_TRB->RA_ADMISSA)
			//        _dFim:= CTOD((SUBSTR(_TRB->RA_ADMISSA,7,2) - 1) + SUBSTR(_TRB->RA_ADMISSA,5,2) + (SUBSTR(_TRB->RA_ADMISSA,1,4) + 1))
			_dFim:= _dAdm + 365

			Reclock("SRF",.T.)
			SRF->RF_DATABAS   := _dAdm
			SRF->RF_MAT       := _cMat
			SRF->RF_PD        :='040'
			SRF->RF_FILIAL    := _TRB->RA_FILIAL
			SRF->RF_DATAFIM   := _dFim
			MsUnlock()
		Endif

		DbSelectArea("_trb")
		DbSkip()

	Enddo

	msgalert("Processo Concluido")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg8()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return


User Function ajustaSRZ()

	If msgyesno("Desja executar rotina de ajuste do tipo de contrato na tabela SRZ S/N")

		cQuery := "UPDATE SRZ"
		cQuery += " SET RZ_TPC = RA_TPCONTR"
		cQuery += " FROM SRA010 SRA (NOLOCK)"
		cQuery += " INNER JOIN SRZ010 SRZ (NOLOCK)"
		cQuery += " ON SRZ.D_E_L_E_T_ = ''"
		cQuery += " AND RZ_FILIAL = RA_FILIAL"
		cQuery += " AND RZ_MAT = RA_MAT"
		cQuery += " WHERE SRA.D_E_L_E_T_ = ''"
		cQuery += " AND RA_TPCONTR = '2'"

		TCSQLExec(cQuery)

	Endif

	msgalert("Processo Concluido")

Return


//----------------------------------

User Function RH_IMPRG1()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPRG1",len(SX1->X1_GRUPO)," ")
	ValidPerg7()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela RG1"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Valores PPR"
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPRG1")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _RG1END_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _RG1END_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc7() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc7()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",250,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,09,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return            //
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=Substr(linha_STR,08,6)
		//		_dNasc:=ctod(SUBSTR(LINHA_STR,41,02)+"/"+SUBSTR(LINHA_STR,44,02)+"/"+SUBSTR(LINHA_STR,47,04))
		//		_dAdm:=ctod(SUBSTR(LINHA_STR,29,02)+"/"+SUBSTR(LINHA_STR,32,02)+"/"+SUBSTR(LINHA_STR,35,04))
		_xFilial:=substr(linha_STR,1,4)
		//_nEnd:=substr(linha_STR,65,55)
		_cCC:=substr(linha_STR,53,7)
		_nValor:=VAL(substr(linha_STR,29,4))

		Reclock("RG1",.T.)
		RG1->RG1_FILIAL:=_xFilial
		RG1->RG1_MAT := _cMat
		RG1->RG1_CC := _cCC
		RG1->RG1_VALOR := _nValor
		RG1->RG1_AUTOM := '1'
		RG1->RG1_ROT:= 'PLR'
		RG1->RG1_ORDEM := '002'
		RG1->RG1_TPCALC :='1'
		RG1->RG1_PD := '600'
		RG1->RG1_PROP := '2'
		RG1->RG1_STATUS := '1'
		RG1->RG1_DINIPG := CTOD("31/10/2016")
		RG1->RG1_DFIMPG := CTOD("31/10/2016")

		MsUnlock()


		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg7()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return




User Function RH_IMPSRC()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")


	cPerg :=  padr("RH_IMPSRC",len(SX1->X1_GRUPO)," ")
	ValidPerg9()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao de Dados Para a Tabela SRC"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo importar Valores PLR"
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPRG1")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _SRCEND_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _SRCEND_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| RunProc9() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function RunProc9()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",250,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,09,06)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return            //
	//Endif
	msgalert("aqui")

	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_cMat:=Substr(linha_STR,09,6)
		_xFilial:=substr(linha_STR,1,4)
		_cCC:=POSICIONE("SRA",1,_xFilial+_cMat,"RA_CC")
		_nValor:=VAL(substr(linha_STR,71,7))

		Reclock("SRC",.T.)
		SRC->RC_FILIAL:=_xFilial
		SRC->RC_MAT := _cMat
		SRC->RC_CC := _cCC
		SRC->RC_VALOR := _nValor
		SRC->RC_TIPO1 := 'V'
		SRC->RC_ROTEIR:= 'PLR'
		SRC->RC_TIPO2 := 'C'
		SRC->RC_PD := '047'
		SRC->RC_DATA := CTOD("30/11/2017")
		SRC->RC_DTREF := CTOD("30/11/2017")
		SRC->RC_PROCES:="00005"
		SRC->RC_SEMANA:="01"                                
		MsUnlock()

		Reclock("SRC",.T.)
		SRC->RC_FILIAL:=_xFilial
		SRC->RC_MAT := _cMat
		SRC->RC_CC := _cCC
		SRC->RC_VALOR := _nValor
		SRC->RC_TIPO1 := 'V'
		SRC->RC_ROTEIR:= 'PLR'
		SRC->RC_TIPO2 := 'A'
		SRC->RC_PD := '961'
		SRC->RC_DATA := CTOD("30/11/2017")
		SRC->RC_DTREF := CTOD("30/11/2017")
		SRC->RC_PROCES:="00005"
		SRC->RC_SEMANA:="01"                                
		MsUnlock()


		Reclock("SRC",.T.)
		SRC->RC_FILIAL:=_xFilial
		SRC->RC_MAT := _cMat
		SRC->RC_CC := _cCC
		SRC->RC_VALOR := _nValor
		SRC->RC_TIPO1 := 'C'
		SRC->RC_ROTEIR:= 'PLR'
		SRC->RC_TIPO2 := 'I'
		SRC->RC_PD := '962'
		SRC->RC_DATA := CTOD("30/11/2017")
		SRC->RC_DTREF := CTOD("30/11/2017")
		SRC->RC_PROCES:="00005"
		SRC->RC_SEMANA:="01"                                
		MsUnlock()


		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg9()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Caminho do Arquivo ?","","","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return

///importa ficha meddico

User Function RH_IMPTM5()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_IMPSRC",len(SX1->X1_GRUPO)," ")
	//ValidPerg9()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Importacao das Fichas Medicas"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo reabrir as fichas Medicas"
	@ 33, 014 SAY "da empresa TNH"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_IMPSRC")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _TM5END_Ok()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function FARM_Ok
Static Function _TM5END_Ok()
	oDlg1:End() //Close(oDlg1)
	Processa( {|| _Proc9() } )// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Processa( {|| Execute(RunProc) } )
Return

// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function RunProc
Static Function _Proc9()
	_cArquivo := ALLTRIM(MV_PAR01)
	_nArq := fOpen(_cArquivo,0)

	ProcRegua(RecCount())

	aCampos := {}
	AADD(aCampos,{"LINHA_STR"  ,"C",250,0})

	cArqTra := CriaTrab(aCampos)
	DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
	cArqTra1:=Substr(cArqTra,1,7)+"1"

	DbSelectArea(cArqTra)
	Index on SUBSTR(LINHA_STR,01,40)to &cArqTra1
	APPEND FROM &mv_par01 SDF

	_xValor:=0
	_xValor1:=0

	//IF getmv("MV_FOLMES") <> "201602"
	//   Aviso("Este processo nao deve ser gerado neste periodo")
	//   Return            //
	//Endif


	DbSelectArea(cArqTra)
	DbSeek(" ",.T.)

	Do While !Eof()

		_crg:=ALLTRIM(Substr(linha_STR,79,10))
		_cFuncao:=strzero(Val(Substr(linha_STR,61,05)),5,0)
		_cCC:=Substr(linha_STR,70,07)
		_Nomefun:=Substr(linha_STR,01,40)

		//	cQuery := " SELECT * FROM " + RetSqlName('SRA') +" AS SRA "
		//	cQuery += " WHERE D_E_L_E_T_ <> '*'
		//	cQuery += " AND RA_RG = '" + _crg + "'"

		//	TCQUERY cQuery NEW ALIAS "_TRB"

		//	If !eof()

		//		_cNome:=_trb->ra_nome
		//		_cMat:=_trb->ra_mat
		//		_xFilial:=_trb->ra_filial


		//	Else

		//		msgalert("Não concontrado referencia para " + _NomeFun)

		//	Endif

		//	_TRB -> (DbCloseArea())


		DbSelectArea("TM0")
		DbSetOrder(6)
		DbSeek(xFilial("TM0")+_crg)

		//	cQuery := " SELECT * FROM " + RetSqlName('TM0') +" AS TM0 "
		//	cQuery += " WHERE D_E_L_E_T_ <> '*'
		//	cQuery += " AND TM0_RG = '" + _crg + "'"
		//	TCQUERY cQuery NEW ALIAS "_TRB"


		If Found()
			_cMat:=TM0->TM0_MAT

			Reclock("TM0",.f.)
			TM0->TM0_MAT:= " "
			TM0->TM0_CANDID := _cMat
			TM0->TM0_CODFUN := _cFuncao
			TM0->TM0_CC := _cCC
			MsUnlock()
		Endif	

		//    _TRB -> (DbCloseArea())	

		DbSelectArea(cArqTra)
		DbSkip()

	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Arquivo de Trabalho                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArqTra)
	DbCloseArea()
	cDelArq:=cArqTra+".DBF"
	Ferase(cDelArq)
	cDelArq:=cArqTra1+".CDX"
	Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ



User Function RH_GERAEX()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPERG,_CARQUIVO,_NARQ,_LINHA,_XFILIAL,CALIAS")
	SetPrvt("AREGS,I,J,")

	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Importa arquivo texto para o SIGAADV                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

	cPerg :=  padr("RH_GERAEX",len(SX1->X1_GRUPO)," ")
	ValPerg9()
	Pergunte(cPerg,.F.)

	#IFDEF WINDOWS
	@ 96, 042 TO 323, 505 DIALOG oDlg1 TITLE "Rotina de Geracao Exames Admissionais"
	@ 08, 010 TO 084, 222
	@ 23, 014 SAY "Este programa tem como objetivo gerar exames admissionais"
	@ 33, 014 SAY "a partir dos exames da funcao"
	@ 91, 140 BMPBUTTON TYPE 5 ACTION Pergunte("RH_GERAEX")
	@ 91, 168 BMPBUTTON TYPE 1 ACTION _Proc100()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    @ 91, 168 BMPBUTTON TYPE 1 ACTION Execute(FARM_Ok)
	@ 91, 196 BMPBUTTON TYPE 2 ACTION oDlg1:End() //Close(oDlg1)
	ACTIVATE DIALOG oDlg1
	#ENDIF


	Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	oDlg1:End() //Close(oDlg1)

Static Function _Proc100()

	Local nIdade:=0
	Local _dData:= dDataBase
	//ProcRegua(RecCount())
	cQuery := " SELECT * FROM " + RetSqlName('TM0') +" AS TM0 "
	cQuery += " WHERE D_E_L_E_T_ <> '*'
	cQuery += " AND TM0_CANDID <> ' '"


	TCQUERY cQuery NEW ALIAS "_TRB"
	count to _nLastRec
	ProcRegua(_nLastRec)

	_trb -> (dbgoTop ())

	Do while !eof()

		_cfuncao:=_TRB->TM0_CODFUN
		_cNunfic:=_TRB->TM0_NUMFIC
		_cCandid:=_TRB->TM0_CANDID
		_cFilFun:=_TRB->TM0_FILFUN
		_cCC    :=_TRB->TM0_CC
		
		
		_dData:=STOD(_TRB->TM0_DTNASC)// CHAMADO 526

		nIdade:=GRetIdad(_dData) // CHAMADO 526
		
		cQuery := "SELECT * FROM " + RetSqlName('TN0') +" TN0, " + RetSqlName('TN2') +" TN2 , " + RetSqlName('TMQ') +" TMQ "
		cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
		cQuery += " AND TN2.D_E_L_E_T_ <> '*'
		cQuery += " AND TN0_CODFUN = '" + _cFuncao+ "'"
		cQuery += " AND TN0_CC     = '" + _cCC+ "'"
		cQuery += " AND TN0_FILIAL = TN2_FILIAL 
		cQuery += " AND TN0_FILIAL = '" + xFilial("TN0") + "'"
		cQuery += " AND TN0_NUMRIS = TN2_NUMRIS"
		cQuery += " AND TN0_AGENTE = TN2_AGENTE"
		cQuery += " AND TN0_DTELIM = ' '"
		cQuery += " AND TMQ.D_E_L_E_T_ <> '*'"
		cQuery += " AND TN2.TN2_FAIXA= TMQ.TMQ_FAIXA"
		cQuery += " AND " + cValToChar(nIdade) + " <= TMQ.TMQ_1ATE" // CHAMADO 526
		cQuery += " AND " + cValToChar(nIdade) + " >= TMQ.TMQ_1DE" // CHAMADO 526


		TCQUERY cQuery NEW ALIAS "_TRB1"

		_trb1 -> (dbgoTop ())

		Do while !eof()

			DbSelectArea("TM5")
			DbSetOrder(6)
			DbSeek(xFilial("TM5")+_cNunfic+_TRB1->TN2_EXAME)

			If !found()

				Reclock("TM5",.T.)
				TM5->TM5_MAT:= " "
				TM5->TM5_NUMFIC := _cNunfic
				TM5->TM5_EXAME  := _TRB1->TN2_EXAME
				TM5->TM5_DTPROG := MV_PAR01
				TM5->TM5_FILFUN := _cFilFun
				TM5->TM5_ORIGEX := '2'
				TM5->TM5_NATEXA := '1'
				TM5->TM5_INDRES := '1'
				TM5->TM5_CODFUN := _cfuncao
				TM5->TM5_CC     := _cCC
				TM5->TM5_CBO    := POSICIONE("SRJ",1,xFilial("SRJ")+_cFuncao,"RJ_CODCBO")

				MsUnlock()

			Endif

			DbSelectArea("_trb1")
			DbSkip()

		Enddo
		_TRB1 -> (DbCloseArea())

		DbSelectArea("_trb")
		DbSkip()

	Enddo

	_TRB -> (DbCloseArea())

	oDlg1:End()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValPerg9()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Data Programacao Exame ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return

/////

Static function GRetIdad(dtNasc,dtBase)
	/**
	* Verifica Idade
	* Recebe data de nascimento e data atual
	* Retorna idade
	* Desenv: - TOTVSBH
	*/
	Local cMesDiaNasc := ''
	Local cMesDiaBase := ''
	Local nIdade := 0

	//Trata parametros nulos
	Default dtNasc := dDataBase
	Default dtBase := dDataBase

	cMesDiaNasc     := STRZERO(MONTH(dtNasc),2)+""+STRZERO(DAY(dtNasc),2)   
	cMesDiaBase     := STRZERO(MONTH(dtBase),2)+""+STRZERO(DAY(dtBase),2)
	nIdade          := YEAR(dtBase)-YEAR(dtNasc)

	If ( nIdade > 0 ) .AND. (cMesDiaNasc > cMesDiaBase)
		nIdade--      
	EndIf   

return(nIdade)
