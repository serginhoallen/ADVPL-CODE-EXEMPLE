#include "rwmake.ch"

user function a650proc()
// ROGERIO 16/07/2008

MsAguarde( { || Processa() }, "Processando...")

Return


Static Function Processa()

Local aArea    := GetArea()
Local aAreaSC2 := SC2->(GetArea())
Local aAreaSB1 := SB1->(GetArea())
Local aAreaSC6 := SC6->(GetArea())
Local nQtdKgT  := 0
Local PesoTot  := 0
Local x        := 0
Local xDens    := 0
Local nB1Qb    := 0

IF !pergunte("QUALOP")
    RETURN
ENDIF
    
DBSELECTAREA("SC2")
IF !DBSEEK(XFILIAL("SC2")+MV_PAR01)
	MSGALERT("OP NAO ENCONTRADA")
	RETURN
ENDIF

// limpeza das embalagens anteriores - ini
dbselectarea("SZ5")
dbsetorder(3)
if dbseek(xfilial("SZ5")+MV_PAR01)
   while sz5->z5_num = mv_par01 .and. .not. eof()
	reclock("SZ5",.f.)
	dbdelete()
	msunlock()
	dbcommit()
	dbskip()
   end	
endif

DBSELECTAREA("SZ9")
dbsetorder(2)
IF DBSEEK(XFILIAL("SZ9")+MV_PAR01)
   while sz9->z9_num = mv_par01 .and. .not. eof()
	reclock("SZ9",.f.)
	dbdelete()
	msunlock()
	dbcommit()
	DBSKIP()
   end	
endif
// limpeza das embalagens anteriores - fim

DbSelectArea("SC2")
DbSetOrder(1)
DbSeek(xFilial("SC2") + MV_PAR01 )
While !SC2->(Eof()) .And. SC2->(C2_FILIAL + C2_NUM ) == xFilial("SC2") + MV_PAR01

	If SC2->C2_UM <> "KG"
		DbSkip()
		Loop
	EndIf

	PESOTOT  := 0

	dbSelectArea("SC6")
	dbSetOrder(7)
	If dbSeek(xFilial("SC6")+SC2->C2_NUM)
		while sc6->c6_numop = SC2->C2_NUM
			if substr(sc6->c6_produto,1,2) $ '90|92|93|94|95'        // George - 07/11/13
				EMBALAG := SC6->C6_Embl
				xDens   := GetAdvFVal("SB1","B1_XDENS",xFilial("SB1") + SC2->C2_PRODUTO, 1, 0)
				sx5->(dbseek(XFILIAL("SX5")+"ZU"+EMBALAG))
				nQtdKgT := val(substr(sx5->x5_descri,1,6)) * SC6->C6_QTDCLI * xDens
				
				dbselectarea("SZ5")
	            dbsetorder(3)
				if !dbseek(xfilial("SZ5")+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN+SC6->c6_num+EMBALAG+SC2->C2_PRODUTO)
					reclock("SZ5",.t.)
					Z5_PROD	:= SC2->c2_PRODUTO
					z5_pedido   := SC6->c6_num
					z5_tpemb    := EMBALAG
					z5_qtemb    := SC6->C6_XEMBLIB
					z5_pesolib  := SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI)
					z5_sldemb   := SC6->C6_XEMBLIB
					z5_sldpeso  := SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI)
					z5_num      := SC2->C2_NUM
					z5_item     := SC2->C2_ITEM
					z5_sequen   := SC2->C2_SEQUEN
					z5_ord      := substr(tabela("ZU",embalag),8,2)
					msunlock()
					dbcommit()
					reclock("SZ5",.f.)
					z5_capemp   := (nQtdKgT / SC6->C6_QTDCLI)
					msunlock()
					dbcommit()
					PESOTOT += SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI)

					for x := 1 to sz5->z5_qtemb
						dbselectarea("SZ9")
						reclock("SZ9",.t.)
						// rogerio criar o z9_produto
						z9_produto:= Sz5->Z5_PROD
						z9_num    := sz5->z5_num
						z9_tpemb  := sz5->z5_tpemb
						z9_capemb := sz5->z5_capemp
						z9_ord    := sz5->z5_ord
						z9_seq    := strzero(x,4)
						msunlock()
						dbcommit()
					next

					dbselectarea("SZ5")
					dbsetorder(1)
					if dbseek(xfilial("SZ5")+mv_par01)
						while sz5->z5_num = mv_par01 .and. .not. eof()
							reclock("SZ5",.f.)
							z5_qtdtot := pesotot
							msunlock()
							dbcommit()
							dbskip()
						end
					endif
				EndIf
			
			elseif substr(SC6->C6_PRODUTO,1,2) $ '91'

				nB1Qb := GetAdvFVal("SB1","B1_QB",xFilial("SB1") + SC6->C6_PRODUTO, 1, 0)
				
				dbselectarea("SG1")
				dbseek(xfilial("SG1")+SC6->C6_PRODUTO)
				while sg1->g1_cod = SC6->C6_PRODUTO

					If SG1->G1_COMP <> SC2->C2_PRODUTO
						DbSkip()
						Loop
					EndIf
					
					dbselectarea("SZ5")
				    dbsetorder(3)
					sb1->(dbseek(xfilial("SB1")+Sg1->g1_comp))
					embalag := iif(SB1->B1_XCOMP="A",sc6->c6_embl,sc6->c6_embl2)
					percentual := sg1->g1_quant
					xDens   := GetAdvFVal("SB1","B1_XDENS",xFilial("SB1") + SC6->C6_PRODUTO, 1, 0)
					sx5->(dbseek(XFILIAL("SX5")+"ZU"+SC6->C6_EMBL))
					nQtdKgT := val(substr(sx5->x5_descri,1,6)) * SC6->C6_QTDCLI * xDens

					if !dbseek(xfilial("SZ5")+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN+SC6->c6_num+EMBALAG+sg1->g1_comp)
						reclock("SZ5",.t.)
						Z5_PROD		:= Sg1->g1_comp
						z5_pedido   := SC6->c6_num
						z5_tpemb    := embalag
						z5_qtemb    := SC6->C6_XEMBLIB
						If nB1Qb == 1
							z5_pesolib  := SC6->C6_XEMBLIB * percentual
						Else
							z5_pesolib  := SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI) / 100 * percentual
						EndIf
						z5_sldemb   := SC6->C6_XEMBLIB
						If nB1Qb == 1
							z5_sldpeso  := SC6->C6_XEMBLIB * percentual
						Else
							z5_sldpeso  := SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI) / 100 * percentual
						EndIf
						z5_num      := SC2->C2_NUM
						z5_item     := SC2->C2_ITEM
						z5_sequen   := SC2->C2_SEQUEN
						z5_ord      := substr(tabela("ZU",embalag),8,2)
						msunlock()
						dbcommit()
						reclock("SZ5",.f.)
						If nB1QB == 1 // para estrutura em kilo e prod.pai embalagem
							z5_capemp   := percentual
						Else // para estrutura em percentual e prod.pai granel
							z5_capemp   := (SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI) / 100 * percentual / SC6->C6_QTDCLI)
						EndIf
						msunlock()
						dbcommit()
						If nB1Qb == 1
							PESOTOT += SC6->C6_XEMBLIB * percentual
						Else
							PESOTOT += SC6->C6_XEMBLIB * (nQtdKgT / SC6->C6_QTDCLI) / 100 * percentual
						EndIf
						for x := 1 to sz5->z5_qtemb
							dbselectarea("SZ9")
							reclock("SZ9",.t.)
							// rogerio criar o z9_produto
							z9_produto:= Sz5->Z5_PROD
							z9_num    := sz5->z5_num
							z9_tpemb  := sz5->z5_tpemb
							z9_capemb := sz5->z5_capemp
							z9_ord    := sz5->z5_ord
							z9_seq    := strzero(x,4)
							msunlock()
							dbcommit()
						next
					else
						return
					endif

					dbselectarea("SZ5")
					reclock("SZ5",.f.)
					z5_qtdtot := z5_pesolib
					msunlock()
					dbcommit()
					
					DbSelectArea("SG1")
					DbSkip()
				EndDo
			endif
			dbselectarea("SC6")
			dbskip()
		end
	else
		msgalert("nao ha pedidos de venda")
		return
	endif
	
	DbSelectArea("SC2")
	DbSkip()
EndDo

dbselectarea("SZ5")
dbsetorder(1)
if dbseek(xfilial("SZ5")+mv_par01)
	indice := iif(sz5->z5_qtdtot>=200,1,2)
else
	return
endif

dbselectarea("SC2")
DBSETORDER(6)
dbgotop()                               

IF DBSEEK(XFILIAL("SC2")+MV_PAR01+"01001")
	WHILE SC2->C2_NUM = MV_PAR01 .and. .not. sc2->(eof())

		If SC2->C2_UM <> "KG"
			DbSkip()
			Loop
		EndIf
		
		// para pular as ops que sao de 99
		if substr(SC2->c2_produto,1,2) $ "99|91" 
			dbskip()
			loop
		endif
		
		SB1->(DBSEEK(XFILIAL("SB1")+SC2->c2_produto))
		
		
		SALDOOP := IIF(INDICE=1,SC2->C2_QUANT*(( 1 - (sb1->b1_xperda / 100 ))),SC2->C2_QUANT-0.9) // PARA CONSIDERAR 900 GRAMAS PARA 1 KILO OU -0,004% // ROGERIO
		
		DBSELECTAREA("SZ9")
		dbsetorder(2)
		dbgotop()
		
		IF DBSEEK(XFILIAL("SZ9")+MV_PAR01+SC2->c2_produto)

			WHILE SALDOOP >= 0 .and. .not. sz9->(eof())
				    
			    IF SZ9->Z9_CAPEMB > Round (saldoop+0.04,3) .or. SC2->c2_produto <> sz9->z9_produto
					dbskip()
					loop
			    ENDIF
			    
//				if z9_NUMOP <> SPACE(11) .or. z9_produto <> sc2->c2_produto .or. z9_num <> mv_par01
//					dbskip()
//					loop
//				endif         

				if z9_NUMOP = SPACE(11) .and. z9_produto = sc2->c2_produto .and. z9_num = mv_par01
					RECLOCK("SZ9",.F.)
					Z9_NUMOP := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
					MSUNLOCK()
					DBCOMMIT()
					SALDOOP -= SZ9->Z9_CAPEMB
				Elseif "KT"$upper(STRTRAN(sc2->c2_produto,"KT","KT")) .OR."KC"$upper(STRTRAN(sc2->c2_produto,"KC","KC"))
						// GRAVA OP TB PARA KITS
						RECLOCK("SZ9",.F.)
						Z9_NUMOP := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
						MSUNLOCK()
						DBCOMMIT()
						SALDOOP -= SZ9->Z9_CAPEMB
				endif

				DBSKIP()
			END
	
		else
		    return
		ENDIF
		DBSELECTAREA("SC2")
		DBSKIP()
	END
ENDIF

SC2->(RestArea(aAreaSC2))
SB1->(RestArea(aAreaSB1))
SC6->(RestArea(aAreaSC6))
RestArea(aArea)

return

// rogerio verificar se vai precisar usar
// nao custa nada deixar aqui
User Function capemb(produto,embl,quant)
Private VarProd := produto
Private VarEmbl := embl
Private VarQuant:= quant
Private Retorno := 0
if quant <> 0
	sb1->(dbsetorder(1))
	sb1->(DBSEEK(XFILIAL("SB1")+varprod))
	sx5->(dbseek(XFILIAL("SX5")+"ZU"+VarEmbl))
	retorno := val(substr(sx5->x5_descri,1,6)) * VarQuant * sb1->b1_xdens
endif
return(retorno)
