//{IX} ================================================================================
//{IX} 000038 = User Function MA160BAR()
//{IX} 000047 = User Function MA161BAR()
//{IX} 000054 = User Function SalFam160()
//{IX} ================================================================================
#include 'totvs.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ?MT110TOK ?     Autor ?Bruno Silva            ?Data ?15/02/16  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ?TRS              ³Contato ?bruno.fernando@totvs.com.br           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ?PE para validações especificas do usuario.                        ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?Especifico para cliente Stadtbus.                                 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ? Data  ?Manutencao Efetuada                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?         ? /  /  ?                                                         ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
///*/{Protheus.doc} MA160BAR
//No inico da Função, antes de montar a ToolBar da cotação,
//deve ser usado para adicionar botões do usuario na toolbar da cotação. MATA160.
//Adiciona atalho "Estoque por Família" para exibir tela com os saldos.
//@type function
//@author totvs
//@since 15/02/2016
//@version 1.0
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///*/
// EM QUE PONTO : No inico da Fun??o, antes de montar a ToolBar da cota??o, deve ser usado para adicionar bot?es do 
// usuario na toolbar da cota??o atrav¨¦s do retorno de um Array com a estrutura do bot?o a adicionar.
User Function MA160BAR()
   Local _aArea   := GetArea()
   Local nRegSC8  := PARAMIXB[1]
   Local aButtons := {}
   aadd(aButtons,{'',{|| U_SalFam160() },'Estoque por Família','Estoque por Família'})
   RestArea(_aArea)
Return aButtons
/////////////////////////////////////////////////////////////////////////////////////
// Inserido por Dario Jr em 27/04/2018 - Adaptação para Protheus 12 (MATA161)
User Function MA161BAR()
   Local aButtons := {}
   aadd(aButtons,{'',{|| U_SalFam160() },'Estoque por Família','Estoque por Família'})
Return (aButtons )
// Fim de: Inserido por Dario Jr em 27/04/2018 - Adaptação para Protheus 12 (MATA161)
/////////////////////////////////////////////////////////////////////////////////////
// Chama tela de Saldos por família
User Function SalFam160()
   Local _aArea  := GetArea()
   Local cCodPrd := SC8->C8_PRODUTO
   Local _cTitle := "Estoque por Família"
   dbSelectArea("SB1")
   SB1->(dbSetOrder(1))
   If SB1->(dbSeek(xFilial("SB1") + cCodPrd ))
      Processa({|| U_FB102FAT() },"Buscando Informações...")
   Else
      If Empty(cCodPrd)
         MsgAlert("Informe o código do produto.", _cTitle)
      Else
         MsgAlert("Produto "+ Alltrim(cCodPrd) +" não encontrado.", _cTitle)
      EndIf
   EndIf
   RestArea(_aArea)
Return
