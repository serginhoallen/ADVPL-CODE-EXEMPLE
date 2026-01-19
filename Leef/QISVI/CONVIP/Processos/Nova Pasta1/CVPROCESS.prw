#Include "tbiconn.ch"
#Include "tbicode.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "RWMAKE.CH"

/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CVPROCESS บAutor  ณ Alexandre Lima    บ Data ณ 02/09/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa de JOBs                                            ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
*/

User Function CVPROCESS(_aParam)

If _aParam == Nil
	_aParam := {"01", "01"}
EndIf

// Inicializa um novo Environment
RPCSETTYPE(3)
Prepare Environment Empresa _aParam[1] Filial _aParam[2]

While (nH := fcreate('E_Finan.lck')) == -1
	// Pega semแforo
	Sleep(250)
	if killapp()
		conout("KILLAPP() em semaforo de JOB (soeujob.lck)")
		Return
	endif
Enddo

RpcSetEnv(_aParam[1],_aParam[2],,,'FIN') // comentar ao ser executado via remote do protheus, comando funciona apenas chamado via job

ConOut("[ Convip ] - Importando dados ..."+Dtoc(date())+" - "+Time())

CVPROCE()
 
cFim := "JOB Finalizado as " + Time()
rpcClearEnv() // <== comentar ao ser executado via remote do protheus, comando funciona apenas chamado via job
fClose(nH) 		// Solta semแforo
CONOUT("Execucao via Scheduler foi finalizada!!!")

// Finaliza o environment

RESET ENVIRONMENT

Return

Static Function CVPROCE()

_cFilSE5 := ""
_cFilSE5 := _cFilSE5 + "E5_NATUREZ = 'DESP BANC '"

dbSelectArea("SE5")
IndRegua("SE5",CriaTrab(,.F.),"E5_NUMERO",,_cFilSE5,"Selecionando SE5...")
dbGotop()
ProcRegua(LastRec())

While !EOF()

	RecLock("SE5",.F.)
		delete
	MsUnLock()

	dbSkip()
	IncProc(21,05)
End

dbSelectArea("SE5")
RetIndex()
/*
_cFilSE5 := ""
_cFilSE5 := _cFilSE5 + "E5_RECPAG = 'P' .AND. E5_TIPODOC = 'ES' "

dbSelectArea("SE5")
IndRegua("SE5",CriaTrab(,.F.),"E5_NUMERO",,_cFilSE5,"Selecionando SE5...")
dbGotop()
ProcRegua(LastRec())

While !EOF()

	RecLock("SE5",.F.)
		delete
	MsUnLock()

	dbSkip()
	IncProc(21,05)
End
*/
dbSelectArea("SE5")
RetIndex()
_cFilSC5 := ""
_cFilSC5 := _cFilSC5 + "C5_FILIAL = '01' .AND. C5_EMISSAO >= CTOD('01/06/2011') .AND. C5_TIPO == 'N'"

dbSelectArea("SC5")
IndRegua("SC5",CriaTrab(,.F.),"C5_NUM",,_cFilSC5,"Selecionando SC5...")
dbGotop()
ProcRegua(LastRec())

While !EOF()

	_cVendedor := Posicione("SA1",1,xfilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A1_VEND")

	If !Empty(_cVendedor)
		RecLock("SC5",.F.)
			SC5->C5_VEND1 := _cVendedor
		MsUnLock()
    EndIf
	dbSkip()
	IncProc(21,05)
End

dbSelectArea("SC5")
RetIndex()

_cFilSF2 := ""
_cFilSF2 := _cFilSF2 + "F2_FILIAL = '01' .AND. F2_EMISSAO >= CTOD('01/06/2011') .AND. F2_TIPO == 'N'"

dbSelectArea("SF2")
IndRegua("SF2",CriaTrab(,.F.),"F2_DOC",,_cFilSF2,"Selecionando SF2...")
dbGotop()
ProcRegua(LastRec())

While !EOF()

	_cVendedor := Posicione("SA1",1,xfilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,"A1_VEND")

	If !Empty(_cVendedor)
		RecLock("SF2",.F.)
			SF2->F2_VEND1 := _cVendedor
		MsUnLock()
    EndIf
	dbSkip()
	IncProc(21,05)
End

dbSelectArea("SF2")
RetIndex()


Return