#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F240FIL ³ Autor ³ Diego Bueno            ³ Data ³ 01/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Adiciona filtro na criacao de bordero                      ³±±
±±³          ³  
                                     			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL												          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGACOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Triunfo Concebra                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±22
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function F240FIL()
Local cQry  := "'1' == '1'" 
Local aArea := GetArea()
// CPORT240 - Codigo do Banco
// cModPgto - Modelo de Pagamento - tabela 58
// Tipo de Pagamento - tabela Z3

if Type("lGwF240TDOK") <> 'L'
	Public lGwF06 := .T.	
endif

if Aviso("ATENÇÃO!","Bordero para Pagamento por remessa de arquivo CNAB?",{"Não","Sim"}) == 1
	lGwF240TDOK := .F.	
	return cQry
endif

if cModPgto == '30' //Titulos mesmo Banco - banco favorecido igual ao banco pagador
	cQry := "!Empty( E2_CODBAR) .And. Substr( E2_CODBAR,1,3) == '"+CPORT240+"' "

   
elseIf cModPgto == '31' //Titulos Outros Bancos - banco favorecido diferente do banco pagador
	cQry := "!Empty( E2_CODBAR) .And. Substr( E2_CODBAR,1,3) != '"+CPORT240+"' .AND. (Posicione('SA2',1,xFilial('SA2')+E2_FORNECE+E2_LOJA,'A2_XCONCE') != 'S' )" 
   
elseIf cModPgto == '01'  //Credito em Conta Corrente 
   cQry := "Empty(E2_CODBAR) .And. ( ( E2_FORBCO  == '"+CPORT240+"' .And. !Empty(E2_FORBCO) ) .Or. (Posicione('SA2',1,xFilial('SA2')+E2_FORNECE+E2_LOJA,'A2_BANCO') == '"+CPORT240+"' ) ) "
   
elseIf cModPgto == '03'  //Pagamento DOC/TED (Outro titular)
   cQry := "Empty(E2_CODBAR) .And. ( ( E2_FORBCO  <> '"+CPORT240+"' .And. !Empty(E2_FORBCO) ) .Or. (Posicione('SA2',1,xFilial('SA2')+E2_FORNECE+E2_LOJA,'A2_BANCO') <> '"+CPORT240+"' .And. !Empty(Posicione('SA2',1,xFilial('SA2')+E2_FORNECE+E2_LOJA,'A2_BANCO')) ) )"

elseif cModPgto $ '13'  //Pagamento a Concessionárias
   cQry := "(Posicione('SA2',1,xFilial('SA2')+E2_FORNECE+E2_LOJA,'A2_XCONCE') == 'S' )"
elseif cModPgto $ '11'  //Pagamento a Tributos
	cQry := "!Empty( E2_CODBAR)
  // cQry := " 1 = 1 " 
endIf


RestArea(aArea)
return cQry