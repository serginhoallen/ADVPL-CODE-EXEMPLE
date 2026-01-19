/*
SIGAPCP - Planejamento e Controle da Produção

Ponto de Entrada:


A680PERG - Confirmação de Apontamento

Idiomas:
Espanhol, Inglês

País(es):


Todos

Banco(s) de Dados:


Todos

Sistema(s) Operacional(is):


Todos
Ponto de Entrada
Descrição:

EM QUE PONTO: O ponto de entrada 'A680PERG' é executado na função A680AskUlt (Tela para confirmação de último apontamento), que permite realizar a validação da pergunta.
Localização: Function A680AskUlt() - Responsável pela confirmação de último apontamento.

Programa Fonte:


MATA680.PRX

Sintaxe:


A680PERG - Confirmação de Apontamento ( ) --> lRet
Retorno:

lRet(logico)

Retorno da validação da pergunta.

*/
User Function A680PERGLocal

lRet := .F.

alert('deu!')


Return lRet
