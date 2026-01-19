#INCLUDE "rwmake.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDI330   º Autor ³ Fabricio Cargnin   º Data ³  09/10/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Inventário de armazém de processo                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VEDI330
	*********************
	//Local cVldAlt := ".F." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

	Private cString := "ZZP"

	dbSelectArea("ZZP")
	dbSetOrder(1)
	
	AxCadastro(cString,"Inv.Armazem Processo",cVldExc,'U_VEDI330V()')

Return


User Function VDI330V()
	***********************
	Local nSaldoB2
	Local cLocProp:=GetMV("MV_LOCPROC")
	Local dDataFech	:=If(Empty(M->ZZP_DATA),LastDay(GETMV("MV_ULMES")+1),M->ZZP_DATA)
	Local nToler    :=SuperGetMV("VD_330ITOL",.F.,20)/100
	Local lRet:=.T.
	SB2->(DBSetOrder(1))
	SB2->(DBSeek(xFilial('SB2')+M->ZZP_COD+cLocProp))

	nSaldoB2:=CalcEst(SB2->B2_COD,SB2->B2_LOCAL,dDataFech)[1]

	If (ABS(nSaldoB2-M->ZZP_QUANT)/nSaldoB2)>nToler
		If Aviso("Tolerancia","A quantidade informada para o final do período é maior que a tolerância configurada! Saldo em estoque em "+DTOC(dDataFech)+;
				" é de "+Transf(nSaldoB2,"@E 9,999,999.99")+". Confirma o inventário de "+Transf(ABS(nSaldoB2-M->ZZP_QUANT),"@E 9,999,999.99")+"?",;
				{"Sim","Nao"})<>1
			lRet:=.F.
		Endif
	Endif

Return lRet

User Function VEDI330V()
	Local lRetorno:=.F.
    dbSelectArea("ZZP")
    
    If(INCLUI)
        lRetorno:=fExisteReg(M->ZZP_COD,M->ZZP_DATA,NIL)
	Else
        lRetorno:=fExisteReg(M->ZZP_COD,M->ZZP_DATA,ZZP->(Recno()))
	EndIf
    If(lRetorno)
		Aviso("Inv.Armazem Processo","Por favor, verifique o produto ou data, esse produto já existe para este mês e ano.",{"Ok"})
	EndIf
Return /*cValToChar(*/!lRetorno//)

Static Function fExisteReg(cProduto,dData,cRecno)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("ZZP")+" "
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	ZZP_COD='"+cProduto+"' "
	cQuery+=" 	AND "
	cQuery+=" 	MONTH(ZZP_DATA)='"+cValToChar(Month(dData))+"' "
	cQuery+=" 	AND "
	cQuery+=" 	YEAR(ZZP_DATA)='"+cValtoChar(Year(dData))+"' "
	cQuery+=" 	AND "
	cQuery+=" 	ZZP_FILIAL='"+xFilial("ZZP")+"' "
    If(!Empty(cRecno))
        cQuery+=" 	AND "
	    cQuery+=" 	R_E_C_N_O_<>'"+cValToChar(cRecno)+"' "
    EndIf
	If Select("QRYZZP") > 0
		dbSelectARea("QRYZZP")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZZP"

	lRetorno:=(QRYZZP->(!Eof()))

Return lRetorno
