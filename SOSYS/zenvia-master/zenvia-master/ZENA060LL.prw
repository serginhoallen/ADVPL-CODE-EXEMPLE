#INCLUDE "TOTVS.CH"
#include "tbiconn.ch" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO5     º Autor ³ AP6 IDE            º Data ³  04/10/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ZENA060SSL


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

Local lQuery    := .T.
Local cAliasSZ2 := GetNextAlias()

Local aHead := {}

Private cString := "SZ2"


/*
BeginSql Alias cAliasSZ2
	SELECT Z2_CD_CONT, Z2_NR_CTRO
	FROM %Table:SZ2% SZ2, %Table:SZ1% SZ1, %Table:Sa1% SA1
	WHERE
	SZ2.Z2_FILIAL = %xFilial:SZ2% AND SZ1.Z1_FILIAL = %xFilial:SZ1% AND SA1.A1_FILIAL = %xFilial:SA1% AND
	SA1.A1_COD = SZ1.Z1_CLIENTE AND
	SZ1.Z1_CODIGO = SZ2.Z2_NR_CTRO AND
	SA1.A1_COD = %Exp:SA1->A1_COD% AND
	SZ2.%NotDel% AND SZ1.%NotDel% AND SA1.%NotDel%
	ORDER BY %Order:SZ2% 
EndSql  
*/

cQuery := " SELECT Z2_CD_CONT, Z2_NR_CTRO "
cQuery += " FROM " + RetSQLName("SZ2") + " SZ2, " + RetSQLName("SZ1") + " SZ1, " + RetSQLName("SA1") + " SA1 "
cQuery += " WHERE Z2_FILIAL = '" + xFilial("SZ2") + "' AND "
cQuery += "       Z1_FILIAL = '" + xFilial("SZ1") + "' AND "
cQuery += "       A1_FILIAL = '" + xFilial("SA1") + "'"
cQuery += "   AND A1_COD    = Z1_CLIENTE "
cQuery += "   AND Z1_CODIGO = Z2_NR_CTRO "
cQuery += "   AND A1_COD = '" + A1_COD + "'"
cQuery += "   AND SZ2.D_E_L_E_T_<>'*'"
cQuery += "   AND SZ1.D_E_L_E_T_<>'*'"
cQuery += "   AND SA1.D_E_L_E_T_<>'*'"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery ), cAliasSZ2 , .F., .T. )


AAdd( aHead, { "CD_CONT", {|| (cAliasSZ2)->Z2_CD_CONT }, "C", Len( (cAliasSZ2)->Z2_CD_CONT ), 0, "" } )
AAdd( aHead, { "NR_CTRO", {|| (cAliasSZ2)->Z2_NR_CTRO }, "C", Len( (cAliasSZ2)->Z2_NR_CTRO ), 0, "" } )

cAliasSZ2 := Criatrab( aHead, .T. )


dbSelectArea("SZ2")
dbSetOrder(1)
                                                                
//SET FILTER TO SU5->U5_CODCONT == (cAliasSZ2)->Z2_CD_CONT
//SET FILTER TO SZ2->Z2_NR_CTRO == (cAliasSZ2)->Z2_NR_CTRO  //.AND.  SZ2->Z2_CD_CONT == (cAliasSZ2)->Z2_CD_CONT

MBrowse(,,,,cAliasSZ2,aHead,,,,,,"","") 
//AxCadastro( cAliasSZ2, "Cadastro de Contato", cVldExc, cVldAlt )

If Select( cAliasSZ2 ) > 0
	(cAliasSZ2)->( dbCloseArea() )
Endif

Return
	