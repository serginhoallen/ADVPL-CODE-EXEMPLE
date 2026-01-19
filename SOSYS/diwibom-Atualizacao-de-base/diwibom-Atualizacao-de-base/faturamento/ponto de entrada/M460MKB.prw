#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function M460MKB()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  M460MKB ³ Autor ³    Jeferson Rech      ³ Data ³ Nov/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ P.E. Condicao de Marcacao - Geracao NF Saida               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Local _aArea    := GetArea()
Local _xRet     := ""
Local _cQuery   := ""
Local lUpdate   := SuperGetMV( "DW_USRFAT", .F., .F. )

    /*
        DWT Luciano Souza - 20221213
        Como estavamos tendo um problema de  "deadlock"  nesse ponto pelo retorno do chamado: 15791217
        E,  pelo fonte PE  M460FIL.PRW,  onde o campo C9_USRIMP é utilizado,  e mais nenhum lugar

        Tratamos da mesma forma.
        Que,  atualmente (13/12/2022),  om parametro está desativado,  ou seja,  sem uso.
    */
    If lUpdate

        _cQuery := " UPDATE "+RetSqlName("SC9")+" "
        _cQuery += " SET C9_USRIMP = (SELECT SC5.C5_USRIMP "
        _cQuery += " 				FROM "+RetSqlName("SC5")+" SC5 "
        _cQuery += " 				WHERE    SC5.C5_FILIAL     = C9_FILIAL "
        _cQuery += " 				AND      SC5.C5_NUM        = C9_PEDIDO "
        _cQuery += " 				AND      SC5.D_E_L_E_T_    = ' ' )  "
        _cQuery += " WHERE C9_FILIAL='"+xFilial("SC9")+"' "
        _cQuery += " AND C9_NFISCAL ='"+Space(Len(SC9->C9_NFISCAL))+"' "
        _cQuery += " AND C9_BLCRED  <> '10'  "
        _cQuery += " AND C9_BLEST   <> '10'  "                   
        _cQuery += " AND C9_USRIMP = ' ' "
        _cQuery += " AND "+RetSqlName("SC9")+".D_E_L_E_T_ = ' ' "


        TCSQLEXEC(_cQuery)
    EndIf               

RestArea(_aArea)
Return(_xRet)
