#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TOPCONN.ch'
#include 'TBICONN.ch'

/*/{Protheus.doc} KLLTI001
Rotina de importação de chamados SysAid

@type function
@author Rafael Scheibler
@since 01/07/2021
@version P12.1.25

@return char
/*/

User function KLLTI001()

Local lExecuta := .f.
Local nOpcao   := 0

Private oDlg
Private oSay
Private oGet
Private cGet
Private oButton1
Private oButton2
Private oButton3


Private _lReturn	:= .F. //Usada na validação de senha
Private	oTButton1 	:= Nil
Private	oTButton2 	:= Nil

IF "Administrador" $ cUserName
	lExecuta := .t.
ENDIF

if lExecuta

	DEFINE MSDIALOG oDlg TITLE "Importando - Dados SysAid" FROM 000, 000  TO 200, 420 COLORS 0, 16777215 PIXEL

	@ 028, 011 SAY oSay PROMPT "Caminho Arq:" SIZE 104, 011 OF oDlg COLORS 0, 16777215 PIXEL
	@ 025, 060 MSGET oGet VAR cGet SIZE 097, 012 OF oDlg COLORS 0, 16777215 PIXEL
	@ 028, 160 BUTTON oButton1 PROMPT "..." SIZE 019, 010 OF oDlg PIXEL action PesqArq()
	@ 074, 045 BUTTON oButton2 PROMPT "Processar" SIZE 050, 015 OF oDlg PIXEL Action (oDlg:End(), nOpcao:= 1)
	@ 074, 118 BUTTON oButton3 PROMPT "Limpar Campo" SIZE 050, 015 OF oDlg PIXEL Action (_Limpa())

	ACTIVATE MSDIALOG oDlg CENTERED

	if nOpcao == 1
		Processa( {|| xImport() }, "Aguarde...", "Carregando registros SysAid...",.F.)

		if !EMPTY(cGet) //APAGO ARQUIVO PARA EVITAR LIXO
			If FERASE(cGet) == -1
				MsgStop('Falha na deleção do Arquivo')
			Else
				//MsgStop('Arquivo deletado com sucesso.')
			Endif
		Endif

	endif

else
	Alert("Esta rotina somente pode ser executada pelo Administrador.")
endif

Return


//PESQUISA ARQUIVO
Static Function PesqArq()

Private cNomArq:= ""

cNomArq := tFileDialog( "All files (*.*) | All Text files (*.csv) ",'Selecao de Arquivos',, "C:\", .F., GETF_MULTISELECT )
cGet:=Alltrim(cNomArq)

Return .T.

//LIMPA CAMPO
Static Function _Limpa()

	cGet := Space(130)

Return()

//ROTINA DE PROCESSAMENTO DO CSV
Static Function xImport()
Local oFile
Local nLinha := 0
Local aDadImp := {}

Local i

Local lGravou := .f.
Local cLInha  := ""

//Classe FW para leitura de CSV
//Antiga classe possui limitação de 1022bytes por linha
if EMPTY(cGet)
	Alert("Não há arquivo para ler ...")
	RETURN
endif

oFile := FWFileReader():New(cGet)

if (oFile:Open())
	
	While (oFile:hasLine())
		nLinha ++
		cLinha := Alltrim(oFile:GetLine())

		//Tratamentos de campos
		cLinha := STRTRAN(cLinha,',,','|.|')      //Preenche as colunas vazias
		cLinha := STRTRAN(cLinha,'","','|')       //Troca a vírgula e " por pipe
		cLinha := STRTRAN(cLinha,'",','|default') //ultima coluna do template
		cLinha := STRTRAN(cLinha,'"','')    //Remove a primeira aspa dupla

		AADD(aDadImp,StrTokArr(cLinha,"|")) //Criação do Array de dados
	EndDo
    oFile:Close()

endif

ProcRegua(Len(aDadImp)-1) //-1 cabeçalho

IF len(aDadImp) >= 2
	For i:=2 to len(aDadImp) //Primeira linha tem cabeçalhos

		IncProc()

		_cNumero := PadL(aDadImp[i,1],TAMSX3("ZZT_NUM")[1],"0")
		_cTipo   := IIF("INCIDENT" $ UPPER(aDadImp[i,3]), "1", "2" )
		_cStatus := xTranST(aDadImp[i,7])
		_cAtend  := UPPER(aDadImp[i,10])
		_cData   := ctod(substr(strtran(aDadImp[i,13],'-','/'),1,10))
		_cHora   := substr(aDadImp[i,13],12,5)

		DBSelectArea("ZZT")
		DBSetOrder(1) //Filial+Numero

		IF !DBSEEK(xFilial("ZZT")+_cNumero)
			Reclock("ZZT",.T.)
		ELSE
			Reclock("ZZT",.F.)
		ENDIF
			ZZT->ZZT_FILIAL := xFilial("ZZT")
			ZZT->ZZT_NUM    := _cNumero
			ZZT->ZZT_TIPO   := _cTipo
			ZZT->ZZT_CAT    := UPPER(aDadImp[i,4])
			ZZT->ZZT_SCAT   := UPPER(aDadImp[i,5])
			ZZT->ZZT_TNCAT  := ""
			ZZT->ZZT_TITULO := aDadImp[i,6]
			ZZT->ZZT_STATUS := _cStatus
			ZZT->ZZT_SOLIC  := UPPER(aDadImp[i,8])
			ZZT->ZZT_ATEND  := _cAtend
			ZZT->ZZT_PRIOR  := aDadImp[i,11]
			ZZT->ZZT_DATA   := _cData
			ZZT->ZZT_HORA   := _cHora
			MsUnlock()

			lGravou := .t.

	Next
ENDIF

if lGravou
	Alert("Importação finalizada - Dados alterados ... ")
else
	Alert("Importação sem gravação de dados ...")
endif

Return


//ROTINA PREENCHIMENTO DE STATUS
User Function xSysSt()

Local aArea   := GetArea()
Local cOpcoes := ""
 
//Montando as opções de retorno
cOpcoes += "01=Novo;"
cOpcoes += "02=Fechado;"
cOpcoes += "03=Em Análise;"
cOpcoes += "04=Reaberto;"
cOpcoes += "05=Resp. Usuário;"
cOpcoes += "06=Aguarda Usuário;"
cOpcoes += "07=Pausado;"
cOpcoes += "08=Em Atendimento;"
cOpcoes += "09=Na Fila;"
cOpcoes += "10=Exc. Duplicado;"
cOpcoes += "11=Exc. Fechado;"
cOpcoes += "12=Fechado (via telefone);"
cOpcoes += "13=Aguardando;"
cOpcoes += "14=Rejeitado;"
cOpcoes += "15=Em Aprovação"
cOpcoes += "00=ERRO LEITURA"
 
RestArea(aArea)
Return cOpcoes


//Transforma um status em Caractere
Static Function xTranST(cTxt)

Local cRet := "0"
Local xTxt := ALLTRIM(cTxt)

DO CASE

	CASE "NOVO" $ UPPER(xTxt)
		cRet := "01"
	CASE "FECHADO" $ UPPER(xTxt)
		cRet := "02"
	CASE "EM ANÁLISE" $ UPPER(xTxt)
		cRet := "03"
	CASE "RE-OPENED" $ UPPER(xTxt)
		cRet := "04"
	CASE "USER RESPONDED" $ UPPER(xTxt)
		cRet := "05"
	CASE "WAITING ON USER" $ UPPER(xTxt)
		cRet := "06"
	CASE "HOLD" $ UPPER(xTxt)
		cRet := "07"
	CASE "IN PROCESS" $ UPPER(xTxt)
		cRet := "08"
	CASE "IN QUEUE" $ UPPER(xTxt)
		cRet := "09"
	CASE "MERGE D" $ UPPER(xTxt)
		cRet := "10"
	CASE "MERGE C" $ UPPER(xTxt)
		cRet := "11"
	CASE "CLOSED (VIA PHONE)" $ UPPER(xTxt) 
		cRet := "12"
	CASE "WAITING" $ UPPER(xTxt) .AND. !"USER" $ UPPER(xTxt)
		cRet := "13"
	CASE "REJECTED" $ UPPER(xTxt)
		cRet := "14"
	CASE "PROCESSO DE APR" $ UPPER(xTxt)
		cRet := "15"
	OTHERWISE
		cRet := "00"
		Alert("Revise o Status - " + xTxt )

ENDCASE

Return cRet
