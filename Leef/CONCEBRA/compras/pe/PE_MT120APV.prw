#include "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT120APV   ³ Autor ³ Diego Bueno     ³ Data ³ 20/08/15     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³ Ponto de Entrada MT120APV é responsável pela gravação do   ³±±
±±º          ³ Pedido de Compras e Autorização de Entrega.				  ³±±
±±º          ³															  ³±±
±±º          ³ LOCALIZAÇÃO:                                               ³±±
±±º          ³ É executado em 2 pontos distintos sendo:                   ³±±
±±º          ³                                                            ³±±
±±º          ³ 1a) No Pedido de Compras, na função: A120GRAVA             ³±±
±±º          ³ 		  Neste ponto, nenhum parâmetro é passado para        ³±±
±±º          ³        o Ponto de Entrada.                                 ³±±
±±º          ³                                                            ³±±
±±º          ³ 2a) Na Análise da Cotação, na função: MaAvalCOT            ³±±
±±º          ³       Neste ponto, serão passados os parâmetros:           ³±±
±±º          ³                                                            ³±±
±±º          ³       ParamIXB[1]                                          ³±±
±±º          ³       1a Posição: Fornecedor Vencedor                      ³±±
±±º          ³       2a Posição: Loja Fornecedor Vencedor                 ³±±
±±º          ³       3a Posição: Código da Condição de Pagamento          ³±±
±±º          ³       4a Posição: Filial de Entrega                        ³±±
±±º          ³                                                            ³±±
±±º          ³       ParamIXB[2] = Acols com campos e conteúdo da SC8     ³±±
±±º          ³                                                            ³±±
±±º          ³                                                            ³±±
±±º          ³ EM QUE PONTO: Após a gravação dos itens do pedido de       ³±±
±±º          ³ compras, dentro da condição que gera o Bloqueio do PC      ³±±
±±º          ³ na tabela SCR e pode ser utilizado para:                   ³±±
±±º          ³                                                            ³±±
±±º          ³ 1. Manipular o grupo de aprovação que será gravado         ³±±
±±º          ³ na tabela SCR conforme as necessidades do usuário          ³±±
±±º          ³ 2. e/ou Manipular o saldo do pedido, conforme as necessida-³±± 
±±º          ³ des do usuário, na alteração do pedido.                    ³±±
±±º          ³     Atenção: neste caso, deve-se restringir a execução da  ³±±
±±º          ³     rotina através da variável 'ALTERA' (vide exemplo 2).  ³±±
±±º          ³ Eventos                                                    ³±±
±±º          ³ ***** Atenção: ao executar o Ponto de Entrada, o mesmo     ³±±
±±º          ³  enviará ou não parâmetros de acordo com o local onde a    ³±±
±±º          ³   chamada foi originada *****                              ³±±
±±º          ³                                                            ³±±
±±º          ³ Utilizado para gravar o Grupo de Aprovação informado no    ³±±
±±º          ³ Centro de Custo da Solicitação de Compras.                 ³±±
±±³          ³                                                        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGACOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Triunfo Concebra                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MT120APV()
Local cAprov := NIL // Deve retornar NIL e não vazio para não atribuir string vazia a C7_APROV        

if "MATA160" $ funname() .And. Len(ParamIXB[2]) > 0 // executado pela rotina de analisa cotações
	cAprov := SC8->C8_APROV
endif

Return(cAprov)