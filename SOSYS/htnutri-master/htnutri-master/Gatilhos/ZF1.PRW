//{HT} ================================================================================
//{HT} 000015 = User Function HTFF001()
//{HT} 000057 = USER FUNCTION HTAVEPRO()
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa   ³RetNumPes³ Autores ³ Fernando Mazzarolo     ³ Data ³24/10/2008³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao  ³ Retorna o Proximo numero de Pesagem                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function HTFF001()
   //=====================================================//
   //NOMEAR: ZF1.PRW
   //NOMEFU: HTFF001()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local _cNum := ""
   DbSelectArea("ZF1")
   _cNum := Replicate("0", Len( ZF1->ZF1_Num ) )
   cQuery := "SELECT MAX(ZF1_NUM) NUMPESAGEM "
   cQuery += "  FROM " + RetSQLName("ZF1")
   cQuery += " WHERE ZF1_FILIAL  = '" + xFilial("ZF1") + "'"
   cQuery += "   AND D_E_L_E_T_ <> '*' "
   //MemoWrite( "HTF001.SQL", cQuery )
   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
   If !EoF() .And. !Empty( TW1->NUMPESAGEM )
      _cNum := TW1->NUMPESAGEM
   EndIf
   TW1->( DbCloseArea() )
   _cNum := Soma1( _cNum )
Return( _cNum )
