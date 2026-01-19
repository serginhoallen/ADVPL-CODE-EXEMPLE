#INCLUDE "rwmake.ch"
#INCLUDE "tbiconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณDAL033 บ Autor ณ Leonardo J Koerich Jr  บ Data ณ  05/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Alterar conteudo do parametro mv_datafin                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafis                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function DAL033A(xEmp,xFil)

xEmp := "01"
xFil := "01"

U_DAL033(xEmp,xFil)

Return

User Function DAL033(xCodEmp,xCodFil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local dData  := CTOD("")
Local __AUTO := IIF((xCodEmp<>Nil).and.(xCodFil<>Nil),.T.,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ INICIA TABELAS                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If __AUTO
	ConOut("")
	ConOut("Preparando Ambiente da Empresa")
	ConOut("")
	PREPARE ENVIRONMENT EMPRESA xCodEmp FILIAL xCodFil MODULO "CFG"
	ConOut("")
	ConOut("")
	ConOut("Alteracao do parametro MV_DATAFIN!!")
	dData := dDataBase
	Confirma(dData,__AUTO)
Else
	
	dbSelectArea("SX6")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SX6")+"MV_DATAFIN",.T.)
		dData := STOD(SX6->X6_CONTEUD)
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Montagem da tela de processamento.                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	@ 200,001 TO 390,380 DIALOG oDlg TITLE OemToAnsi("Data de Encerramento")
	@ 002,010 TO 050,180
	@ 10,018 Say " Este programa ira alterar o conteudo do parametro" Color 255
	@ 18,018 Say " referente a Ultima data de encerramento de operacoes financeiras" Color 255
	@ 36,018 Say "Data --> " Color 16711680
	@ 36,045 Get dData Size 40,10
	
	@ 70,128 BMPBUTTON TYPE 01 ACTION Confirma(dData,__AUTO)
	@ 70,158 BMPBUTTON TYPE 02 ACTION Close(oDlg)
	
	Activate Dialog oDlg Centered
	
Endif

Return

Static Function Confirma(dData,__AUTO)

dbSelectArea("SX6")
dbSetOrder(1)
dbGoTop()
If dbSeek(xFilial("SX6")+"MV_DATAFIN",.T.)
	RecLock("SX6",.F.)
	SX6->X6_CONTEUD := DTOS(dData)
	MsUnLock("SX6")
	If __AUTO
		ConOut("Alteracao realizada com sucesso!!")
		ConOut("")
		ConOut("")
	Else
		MsgBox("Alteracao realizada com sucesso!!","Informacao","INFO")
		Close(oDlg)
	Endif
Else
	If __AUTO
		ConOut("Alteracao cancelada!!")
		ConOut("")
		ConOut("")
	Else
		MsgBox("Alteracao cancelada!!","Informacao","ALERT")
		Close(oDlg)
	Endif
Endif

Return
