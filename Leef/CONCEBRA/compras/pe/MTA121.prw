#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA120    ºAutor  ³Microsiga           º Data ³  06/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada depois da inclusao do pedido de compras   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Demonstrar o usuário que lançou o pedido de Compras        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MTA121()


Local nOpcao     := PARAMIXB[1]
Local nConfirma  := PARAMIXB[2]

/* recolocado no fonte fLeadTime
if nOpcao == 3 .and. nConfirma == 1
	SC7->( recLock("SC7",.F.) )
	SC7->C7_XUID  := AllTrim(RetCodUsr()) 				 //Codigo do usuario logado
	
	SC7->C7_XUSER := Alltrim(UsrFullName(RetCodUsr()))   //Nome do usuario logado
	SC7->( msUnlock() )
	
EndIf*/
if Select("QryPC") <> 0
	QryPC->(dbCloseArea())
endif

BEGINSQL Alias "QryPC"
	SELECT C7_FILIAL,C7_NUM,C7_ITEM
	FROM  %table:SC7% SC7, %table:SD1% SD1
	WHERE SC7.%notdel% AND SD1.%notdel%
	AND SC7.C7_NUM = SD1.D1_PEDIDO
	AND SC7.C7_FILIAL = SD1.D1_FILIAL
	AND SC7.C7_ITEM   = SD1.D1_ITEMPC
	AND SD1.D1_DOC = %Exp:SF1->F1_DOC%
	AND SD1.D1_SERIE = %Exp:SF1->F1_SERIE%
	AND SD1.D1_FILIAL = %xfilial:SD1%
	AND SD1.D1_FORNECE = %Exp:SF1->F1_FORNECE%
	AND SD1.D1_LOJA = %Exp:SF1->F1_LOJA%
ENDSQL
aStru := AC9->(DbStruct())

While !eof()
	cQuery := "SELECT TOP 1 * FROM " + RetSQLName("AC9")
	cQuery += " WHERE D_E_L_E_T_ = ' ' "
	cQuery += "   AND AC9_ENTIDA = 'SC7' "
	cQuery += "   AND LEFT(AC9_CODENT,8) = '"+ QryPC->C7_FILIAL+QryPC->C7_NUM + "' "
	
	if Select("TRBAC9") <> 0
		trbac9->(dbCloseArea())
	endif
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBAC9", .F., .T.)
	aEval(aStru, {|e| If(e[2] != "C", TCSetField("TRBAC9", e[1], e[2],e[3],e[4]),Nil)})
	
	DBSelectArea("TRBAC9")
	DBGotop()
	
	While !eof()
		
		DBSelectArea("AC9")
		DBSetOrder(2) // Filial + Codigo da Entidade
		IF !DBSeek(xFilial("AC9")+ "SF1" + SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_FORMUL)
			
			Reclock("AC9",.T.)
			For i1 :=  1 to Len(aStru)
				
				if aStru[i1,1] != "AC9_ENTIDA"
					xField := if(aStru[i1,1] == "AC9_CODENT",SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_FORMUL,TRBAC9->( FieldGet(i1)))
					AC9->(FieldPut(FieldPos(aStru[i1,1]),xField))
				else
					AC9->AC9_ENTIDA := "SF1"
				endif
				
			Next
			MsUnlock()
			
		ENDIF
		DBSelectArea("TRBAC9")
		DBSkip()
	Enddo
	
	DBSelectArea("QryPC")
	DBSkip()
Enddo


Return()

