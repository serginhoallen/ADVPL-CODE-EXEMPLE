#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "FILEIO.CH"


/*/{Protheus.doc} FB501FIN
Rotina que Le um arquivo CSV e apaga registros da SE2.
Criado para apagar registros criados manualmente em duplicidade.
@type function
@author Claudio H. Ferreira	
@since 30/08/2017
/*/
User Function FB501FIN()
Local cCadastro := "Atualiza Registros SE2 (Contas a Pagar)"
	Local aSays     := {}
	Local aButtons  := {}
	Local nOpca     := 0
	Local aPerg := aRet := {}
	Private aDados  := {}
	Private cCaminho := Space(60)
	Private cEnter := CHR(13) + CHR(10)

	AADD(aSays,"   Este programa tem como objetivo realizar atualizacao dos 		 ")
	AADD(aSays,"   registros da SE2 (contas a pagar)						         ")
	AADD(aSays,"   Estrutura do arquivo: Codigo-Nome;Prf-Numero Parcela;Tp;Natureza; ")
	AADD(aSays,"   Data de Emissao;Data de Vencto;Vencto Real;Valor Original		 ")

	//AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := 1, If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )
	If nOpca == 1

		aAdd( aPerg, {6,  "Caminho do Arquivo: ", cCaminho,   "", '.T.', '.T.',60,.T., "Arquivos .CSV |*.CSV"})

		If ParamBox(aPerg ,"Atualiza CEST (B1_CEST",aRet)
			if msgYesNo("Confirma a Atualiza Registros SE2 (Contas a Pagar) ?")
				Processa( { |lEnd| _Continua(aRet[1]) }, "Processando. Aguarde!" )
			endif
		EndIf

	Endif

Return


/*/{Protheus.doc} _Continua
Impressao do  Purchasing Reporting	. Auxiliar.
@author Clแudio Henrique Ferreira
@since 27/01/2017
@version P11 
/*/
Static  Function _Continua(cArquivo)
	Local cLinha    := ""
	Local aDados    := {}
	Local lContinua := .T.
	Local aLog      := {}
	Local cDrive := ""
	Local cDiretorio := ""
	Local cNome := ""
	Local cExtensao := ""
	Local aLinha := {}
	Local i
	Local aDados := {}
	Private _aLog :=  {{.T.,"Inicio do processo ...",time()}}  

	//Valida arquivo
	If !file(cArquivo)
		Aviso("Arquivo","Arquivo nใo selecionado ou invalido.",{"Sair"},1)
		Return
	EndIf

	FT_FUSE( cArquivo ) //abre o arquivo

	FT_FGOTOP()

	While !FT_FEOF() //varre o arquiv

		cLinha := ALLTRIM(FT_FREADLN())

		aadd(aLinha, StrTokArr(cLinha,';')) 

		FT_FSKIP()
	End

	FT_FUSE()
u_showarray(aLinha)
	for i := 1 to len(aLinha)

		DBSelectArea("SE2")
		SE2->(DbSetOrder(1))
		If SE2->(MsSeek(xFilial("SE2")  + Substr(alinha[i,2], 1,3) + Substr(alinha[i,2], 5,9) + "  " + alinha[i,3] + " " + Substr(alinha[i,1], 1,6)+ Substr(alinha[i,1], 8,4)))
	
			RecLock("SE2",.F.)
			SE2->(DbDelete())
			SE2->(MsUnlock())
			AADD(_aLog,{.T.,"Titulo " +SE2->E2_PREFIXO + SE2->E2_NUM + " APAGADO com sucesso. "  ,time()})

		else
			AADD(_aLog,{.F.,"Titulo " + Substr(alinha[i,2], 1,3) + Substr(alinha[i,2], 5,9) + "  " + alinha[i,3] + Substr(alinha[i,1], 1,6)+ Substr(alinha[i,1], 8,4) + " NAO ENCONTRADO. "  ,time()})
		ENDIF
	Next i

	AADD(_aLog,{.T.,"Fim do processo ... "  ,time()})

	Mostralog()
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMostralog บAutor  ณClaudio H. Ferreira    ณ Data ณ15/01/2015ณฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMostra o log de erros da movimenta็ใo                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MostraLog()
	Local oOK  := LoadBitmap( nil, "OK_15" )
	Local oNO  := LoadBitmap( nil, "NOCHECKED_15" )
	Local cTime:= ""

	DEFINE FONT oFont NAME "Mono AS" SIZE 6,15
	DEFINE MSDIALOG oDlg TITLE "Processo concluํdo" From 3, 0 to 340, 480 PIXEL
	@ 5, 5 LISTBOX oList FIELDS HEADER "","Log da movimenta็ใo","Hora" SIZE 233, 145 OF oDlg PIXEL
	oList:SetArray(_aLog)
	oList:bLine:= {|| {if(_aLog[oList:nat,1],oOK,oNO),Padr(_aLog[oList:nat,2],60),alltrim(_aLog[oList:nat,3])}}
	oList:oFont := oFont
	oList:SetFocus()

	DEFINE SBUTTON FROM 153,175 TYPE 1  ACTION oDlg:End() ENABLE OF oDlg PIXEL                                                               			// Apaga
	DEFINE SBUTTON FROM 153,145 TYPE 13 ACTION (cFile:= cGetFile("Arquivos Texto (*.TXT) |*.txt|", ""),IIF(cFile == "", .t., GravaLog(cFile))) ENABLE OF oDlg PIXEL     	// Salva e Apaga   // "Salvar Como..."
	ACTIVATE MSDIALOG oDlg CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaLog  บAutor  ณClaudio H. Ferreira    ณ Data ณ15/01/2015ณฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o log em um arquivo texto                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaLog(_sArqLog)
	Local _nHdl    := 0
Local i
	If file (_sArqLog)
		_nHdl = fOpen(_sArqLog, 1)
	Else
		_nHdl = fCreate(_sArqLog, 0)
	Endif

	fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
	for i:= 1 to len(_aLog)
		fWrite(_nHdl, _aLog[i,2]+"  "+_aLog[i,3]+ chr (13) + chr (10))
	next
	fClose(_nHdl)

	