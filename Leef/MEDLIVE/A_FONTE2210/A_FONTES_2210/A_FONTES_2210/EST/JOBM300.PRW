#include "rwmake.ch"
#include "TbiConn.ch"
User Function jobm300()
	Local PARAMIXB := .T.      //-- Caso a rotina seja rodada em batch(.T.), senão (.F.)
	Local aEmp     := {"01","0101"}  //-- "Empresa","Filial"
	Local aTables  := {"SB1","SB2","SB9","SD1","SD2","SD3","SF4"}
	Local cUserj   := "jobest"
	Local cPsw     := "A123456a"
	//Variáveis para controlar o TXT
	Local aLogAuto := {}
	Local cLogTxt  := ""
	Local cArquivo := "C:\Temp\JOBM300.txt"
	Local nAux     := 0
	//Variáveis de controle do ExecAuto
	Private lMSHelpAuto     := .T.
	Private lAutoErrNoFile  := .T.
	Private lMsErroAuto     := .F.

	RpcClearEnv() // fecha algum ambiente aberto anteriormente
	RpcSetType(3) // indica que é uma execução automática, portando não deve consumir licenças
	if RpcSetEnv(aEmp[1], aEmp[2], cUserj, cPsw ,'EST', ,aTables) // prepara o ambiente no módulo estoque para a empresa indicada no vetor aEmp
		conout("RPCSETENV OK")
	else
		conout("RPCSETENV falhou")
	endif
    conout(" JOBEST mata300 entrou")
	
	MSExecAuto({|x| mata300(x)},PARAMIXB)
	If lMsErroAuto //Se houve erro
		conout(" JOBEST mata300 ERRO NA EXECUCAO")
		aLogAuto := GetAutoGRLog()//Pegando log do ExecAuto

		For nAux := 1 To Len(aLogAuto)//Percorrendo o Log e incrementando o texto (para usar o CRLF você deve usar a include "Protheus.ch")
			cLogTxt += aLogAuto[nAux] + CRLF
		Next
		MemoWrite(cArquivo, cLogTxt)//Criando o arquivo txt
		DisarmTransaction()
	else
		conout(" JOBEST mata300 Executado COM SUCESSO")
	EndIf
Return
