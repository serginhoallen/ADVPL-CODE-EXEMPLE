#include "protheus.ch"
#include "topconn.ch"


User Function MT680VAL()
************************
Local lRet  :=.T.
Local cChave:=""
Local lInfMat:=.F.
Local i
Local nQtdCons, nSaldoB2:=0
Local cRecTerceiros:="/000018/" /// No apontamento da operação U9 (Serviços realizados por terceirização não requisita materiais empenhados que são lançadas via NF e movimentados via RE5)

/* Fabricio 28/05/20
If Type("_CE7cPT")<>"U"   //// 	Tipo do apontamento selecionado no portal (Total ou Parcial)
///   Conout("Chamada MT680VAL H6_PT = "+M->H6_PT)
   M->ved:=_CE7cPT
Endif
*/

If Funname()=="MATA681" .and.Type("a_VDMatriculas") == "A"
	
	SRA->(DBSetOrder(1))
	If !Empty(M->H6_OPERADO).and.!SRA->(DBSeek(xFilial("SRA")+Alltrim(M->H6_OPERADO)))
		If len(a_VDMatriculas)>0
			For i:=1 to len(a_VDMatriculas)
				If !Empty(a_VDMatriculas[i])
					lInfMat:=.T.
				Endif 
			Next i 
		Else
			lInfMat:=.F.
		Endif
		If !lInfMat
			Alert('Matrículas dos operadores não informada! Favor informar  a(s) matrícula(s) do(s) operadore(s) no campo Operador ou na opção "Ações Relacionadas"...')
			lRet:=.F.
		Endif
	Endif
Endif

If lRet

	ZH6->(DBSetOrder(3))  /// ZH6_FILIAL+ZH6_OP+ZH6_OPERAC+ZH6_RECURS+ZH6_IDENT+ZH6_MAT+ZH6_TIPO                                                                                              
	ZH6->(DBSeek(xFilial("ZH6")+PADR(M->H6_OP,13)+M->H6_OPERAC+M->H6_RECURSO+Criavar("ZH6_IDENT")))
	
	While ZH6->(!Eof()) .and.M->(PADR(H6_OP,13)+H6_OPERAC)+M->H6_RECURSO==ZH6->(PADR(ZH6_OP,13)+ZH6_OPERAC+ZH6_RECURS).and.Empty(ZH6->ZH6_IDENT) 
		If cChave==ZH6->(ZH6_FILIAL+ZH6_OP+ZH6_OPERAC+ZH6_RECURS+ZH6_IDENT+ZH6_MAT+ZH6_TIPO)
			Reclock("ZH6",.F.)
			ZH6->(DBDelete())
			ZH6->(MSUnlock())
			U_VDEnvMail("A OP/Operacao "+ZH6->ZH6_OP+"/"+ZH6->ZH6_OPERAC+" CORRIGIDO ",	"Op com ZH6 duplicado CORRIGIDO","fabriciocargnin@engeplus.com.br",,,"OP ZH6 CORRIGIDA")
			
		Else
			cChave:=ZH6->(ZH6_FILIAL+ZH6_OP+ZH6_OPERAC+ZH6_RECURS+ZH6_IDENT+ZH6_MAT+ZH6_TIPO)
	    Endif
	    ZH6->(DBSkip())
	End

Endif

If lRet /// .and.lValMatRq   ////lRet   /// Valida quantidades a consumir dos materiais na última operação

	If fLastOper(M->H6_OP, M->H6_OPERAC) .and. !(M->H6_RECURSO$cRecTerceiros) /// Recurso terceiros não consome MP pois foi consumida pelo apontamento da NF via RE5 - PE A250FSD4
		
		cQuerySD4:=" SELECT D4_COD, D4_LOCAL, D4_QTDEORI, D4_QUANT, C2_QUANT, C2_QUJE, " 
		cQuerySD4+="  (SELECT SUM(D3_QUANT) D3_QUANT FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL=D4_FILIAL AND D3_COD=D4_COD AND D3_OP=D4_OP AND D3_ESTORNO<>'S' AND SD3.D_E_L_E_T_<>'*' ) D3_QUANT "
		cQuerySD4+=" FROM "+RetSqlTab("SD4")
		cQuerySD4+=" INNER JOIN "+RetSqlTab("SC2")+"  ON C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM='"+Subs(M->H6_OP,1,6)+"' AND C2_ITEM='"+Subs(M->H6_OP,7,2)+"' AND C2_SEQUEN='"+Subs(M->H6_OP,9,3)+"' AND "+RetSqlDel("SC2")
		cQuerySD4+=" WHERE "+RetSqlCond("SD4")
		cQuerySD4+="   AND D4_OP='"+M->H6_OP+"' AND D4_COD NOT LIKE 'MOD%' AND D4_QUANT>0 "
	
		If Select("TSD4") <> 0
			TSD4->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuerySD4),"TSD4",.T.,.F.)
				
		While TSD4->(!Eof())  /// Incluir mesma regra da A250FSD4
			
			If TSD4->D3_QUANT<TSD4->D4_QTDEORI
			
				nQtdCons:=MIN((TSD4->(D4_QTDEORI/C2_QUANT)*M->H6_QTDPROD),TSD4->D4_QUANT) /// Consumir no máximo a quantidade total empenhada (conceito Protheus)
				
				SB2->(DBSetOrder(1))
				SB2->(DBSeek(xFilial('SB2')+TSD4->(D4_COD+D4_LOCAL)))
				
				nSaldoB2:=CalcEst(SB2->B2_COD,SB2->B2_LOCAL,M->H6_DTAPONT+1)[1]
	
				If nSaldoB2<nQtdCons 
					lRet:=.f.
					Aviso("Saldo Negativo","Não existe saldo suficiente em estoque do produto "+Alltrim(TSD4->D4_COD)+" para este apontamento. (Qtd Necessária "+Alltrim(Transf(nQtdCons,"@E 9,999,999.99"))+")",{"OK"})
				ElseIf (SB2->(B2_QATU-B2_RESERVA))<nQtdCons
						lRet:=.f.
						Aviso("Saldo Negativo","Não existe saldo suficiente em estoque do produto "+Alltrim(TSD4->D4_COD)+" para este apontamento. (Qtd Necessária "+Alltrim(Transf((SB2->(B2_QATU-B2_RESERVA)),"@E 9,999,999.99"))+")",{"OK"})
				Endif
			
			Endif
			TSD4->(DBSkip())
		End
		
	Endif

Endif

Return lRet

Static Function fLastOper(cOP, cOperac)
***************************************
Local cQuerySG2
Local lRet:=.F.

cQuerySG2:=" SELECT MAX(G2_OPERAC) G2_OPERAC FROM "+RetSqlTab("SG2")
cQuerySG2+=" INNER JOIN "+RetSqlTab("SC2")+"  ON C2_FILIAL='"+xFilial("SC2")+"' AND C2_NUM='"+Subs(cOp,1,6)+"' AND C2_ITEM='"+Subs(cOp,7,2)+"' AND C2_SEQUEN='"+Subs(cOp,9,3)+"' AND "+RetSqlDel("SC2")
cQuerySG2+=" WHERE "+RetSqlFil("SG2")+" AND "
cQuerySG2+=" 	G2_PRODUTO=C2_PRODUTO AND "
cQuerySG2+=" 	G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END)  AND "+RetSqlDel("SG2")

If Select("SG2VAL") <> 0
	SG2VAL->(dbCloseArea())
Endif

TCQuery cQuerySG2 Alias "SG2VAL" New

lRet:=SG2VAL->G2_OPERAC==cOperac

Return lRet

