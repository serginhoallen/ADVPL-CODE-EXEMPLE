#INCLUDE "PROTHEUS.CH"
#Include "TopConn.ch"

User Function jobm215()

	Local PARAMIXB := .T. // aqui precisa ser .T. para indicar para a rotina que é execução automática
	Local aEmp     := {'01','0101'} // empresa e filial onde será executada a rotina
	Local aTables  := {'SA1','SB2','SC0','SC6','SC7','SC9','SD1','SD4','SE2','VCB'}
	Local cUserj   := "jobest"
	Local cPsw     := "A123456a"

	RpcClearEnv() // fecha algum ambiente aberto anteriormente
	RpcSetType(3) // indica que é uma execução automática, portando não deve consumir licenças
	RpcSetEnv(aEmp[1], aEmp[2], cUserj, cPsw ,'EST', ,aTables) // prepara o ambiente no módulo estoque para a empresa indicada no vetor aEmp
	OpenSxs() // abre o dicionário de dados
	InitPublic() // inicia as variáveis públicas
	SetsDefault() // configura os valores default (set dele, set century, etc)
   conout(" JOBEST mata215 entrou")
      // executa automaticamente o procedimento, sem que haja
      // necessidade de interação com o usuário
	MSExecAuto({|x| mata215(x)}, PARAMIXB)
    conout(" JOBEST mata215 Executado")
Return
