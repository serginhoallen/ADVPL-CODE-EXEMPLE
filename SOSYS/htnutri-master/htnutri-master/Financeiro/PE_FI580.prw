//{HT} ================================================================================
//{HT} 000024 = User Function F580ADDB()
//{HT} ================================================================================
#Include "Protheus.ch"
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณF580AADDB  บAutor ณJorge Silva         บ Data ณ  25/09/09   บฑฑ
//ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDesc.     ณPonto de Entrada chamado da rotina de Liberacao p/ Baixa.   บฑฑ
//ฑฑบ          ณQuando essa rotina for acionada ira montar a mesma tela     บฑฑ
//ฑฑบ          ณdo botao Automatica, porem ira habilitar uma ordenacao.     บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Financeiro da Helmut                                       บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
//
//em 11/02/2010 modifiquei para que mostre o SALDO do titulo, e nใo seu valor.
//Machado
//
//*/
User Function F580ADDB()
   //=====================================================//
   //NOMEAR: PE_F58~1.PRW
   //NOMEFU: F580ADDB()
   //INICIO: 00/00/00
   //APL001: Adiciona o botao para chamar a rotina personalizada - chama f580b1
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local aRotina := {}
   u_ponto("F580ADDB")
   If FunName() <> "FINA580"
      Return( {} )
   EndIf
   If ParamIxb <> NIL
      aRotina := aClone( ParamIxb[1] )
      AADD( aRotina, { "Autom Helmut T", "U_F580B1()", 0, 2 } ) // rotina sem filtros para tita
      AADD( aRotina, { "Autom Helmut H", "U_F580BH()", 0, 2 } ) // rotina completa para homero
   EndIf
   U_datainc()  // fun็ใo para popular E2_DATAINC que esteja vazio. // machado 03/04/14
Return( aRotina )
