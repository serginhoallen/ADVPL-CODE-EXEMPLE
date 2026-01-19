#INCLUDE "PROTHEUS.CH"
#Include "TopConn.ch"
// chamado pelo JOBEST.BAT via TaskManager do Windows
User Function jobm215()

	Local PARAMIXB := .T. // aqui precisa ser .T. para indicar para a rotina que é execução automática
	Local aEmp     := {'01','0101'} // empresa e filial onde será executada a rotina
	Local aTables  := {'SA1','SB2','SC0','SC6','SC7','SC9','SD1','SD4','SE2','VCB'}
	Local cUserj   := "jobest"
	Local cPsw     := "A123456a"
	//Variáveis para controlar o TXT
	Local aLogAuto := {}
	Local cLogTxt  := ""
	Local cArquivo := "C:\Temp\JOBM215.txt"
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
	//OpenSxs() // abre o dicionário de dados
	//InitPublic() // inicia as variáveis públicas
	//SetsDefault() // configura os valores default (set dele, set century, etc)
	conout(" JOBEST mata215 entrou")
    CONOUT("Filial da SB2  "+xFilial("SB2"))
	MSExecAuto({|x| mata215(x)}, PARAMIXB)
	
	If lMsErroAuto //Se houve erro
	   conout(" JOBEST mata215 ERRO NA EXECUCAO")  

		aLogAuto := GetAutoGRLog()//Pegando log do ExecAuto

		For nAux := 1 To Len(aLogAuto)//Percorrendo o Log e incrementando o texto (para usar o CRLF você deve usar a include "Protheus.ch")
			cLogTxt += aLogAuto[nAux] + CRLF
		Next

		MemoWrite(cArquivo, cLogTxt)//Criando o arquivo txt
		DisarmTransaction()
	else
	   conout(" JOBEST mata215 Executado COM SUCESSO")   	
	EndIf
Return
