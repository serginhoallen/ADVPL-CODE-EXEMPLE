//{IX} ================================================================================
//{IX} 000011 = user function RefazSC9(cPedido,cItem)
//{IX} 000238 = static function JaFezC9(cPedido, cFilSC9,cItem)
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
// leef - machado - 23/12/22
// funcao para refazer a SC9, eliminando quebras e removendo lotes.
// para posterior integração spark/carlos.
//*******************************************************
user function RefazSC9(cPedido,cItem)
	local aAreaC9 := getarea()
	local cFilSC6 := xfilial("SC6")
	local cFilSC9 := xFilial("SC9")
	local cFilSC0 := xFilial("SC0")
	local aItemC9 := {}
	local aLinhaC9:= {}
	local nf      := 0
	local nc      := 0
	local z,cLock
	local cCampo  := ""
	local nC9Recno:= 0
	private nPosArr := 0
	private nPosPed := 0
	private nPosQtd := 0
	private nPosQt2 := 0
	private nPosLot := 0
	private nPosRes := 0
	private nPosRec := 0
	private nPosQRe := 0
	private nPosFil := 0
	private nPosLoc := 0
	private nPosBli := 0
	private nPosCre := 0
	private nPosEst := 0
	private nPosSeq := 0
	private nPosIte := 0
	private nPosVez := 0
	DEFAULT CPEDIDO := SC5->C5_NUM
	DEFAULT cItem   := ""
	if SuperGetMV("MV_SPARK",.F.)
		cLock := "AGLPED-"+cPedido+"/"+cItem
		If LockByName(cLock,.F.,.F.)
			if Empty(cPedido) .or. Empty(cItem)
				ConOut("ALERT: RefazSC9 foi abortada!")
				for z:=1 to 5
					conout(procname(z))
				next
				return
			endif
			//------------------------
			//conout("******************Refazsc9 pedido "+cPedido+" - "+GetEnvServer())
			for z:=1 to 5
				//conout(procname(z))
			next
			//------------------------
			//conout("  ENTROU NA REFAZ SC9 AS "+TIME())
			if JaFezC9(cPedido, cFilSC9,cItem)
				//conout("JA FEZ O REFAZ, IGNORA E VOLTA")
				RETURN
			endif
			//
			dbselectarea("SC6")
			dbsetorder(1)  // filial+num+item
			if !dbseek(cFilSc6+cPedido)
				restarea(aAreaC9)
				RETURN
			endif
			dbselectarea("SC9")
			nPosRec:=fcount()+1
			nPosVez:=nPosRec+1
			// obtem posicao dos campos
			for nf:=1 to fcount()
				cCampo:=alltrim(fieldname(nf))
				if     cCampo=="C9_PEDIDO"
					nPosPed:=nf
				ELSEIF cCampo=="C9_PRODUTO"
					nPosPrd:=nf
				ELSEIF cCampo=="C9_SEQUEN"
					nPosSeq:=nf
				ELSEIF cCampo=="C9_ITEM"
					nPosIte:=nf
				ELSEIF cCampo=="C9_QTDLIB"
					nPosQtd:=nf
				ELSEIF cCampo=="C9_QTDLIB2"
					nPosQt2:=nf
				ELSEIF cCampo=="C9_LOTECTL"
					nPosLot:=nf
				ELSEIF cCampo=="C9_RESERVA"
					nPosRes:=nf
				ELSEIF cCampo=="C9_QTDRESE"
					nPosQRe:=nf
				ELSEIF cCampo=="C9_FILIAL"
					nPosFil:=nf
				ELSEIF cCampo=="C9_LOCAL"
					nPosLoc:=nf
				ELSEIF cCampo=="C9_BLINF"
					nPosBli:=nf
				ELSEIF cCampo=="C9_BLCRED"
					nPosCre:=nf
				ELSEIF cCampo=="C9_BLEST"
					nPosEst:=nf
				endif
			next
			dbselectarea("SC9")
			dbsetorder(1)  // filial+pedido+item+produto
			dbseek(cFilSC9+cPedido+cItem)
			BEGIN TRANSACTION
				do while sc9->c9_filial==cFilSC9 .and. sc9->c9_pedido=cPedido .and. SC9->C9_ITEM = cItem .and. !eof()
					If sc9->c9_local == "01"  .and. Empty(SC9->C9_BLCRED) .and. Empty(SC9->C9_BLEST)
						DbSelectArea("SC6")
						DbSetOrder(1)  // filial+num+item+produto
						dbseek(cFilSC6+sc9->c9_pedido+sc9->c9_item+SC9->C9_PRODUTO)
						if !empty(sc6->c6_reserva)
							reclock("SC6", .f.)
							sc6->c6_reserva:=""
							MSUNLOCK()
						endif
						nPosArr :=ascan(aItemC9, {|x| x[nPosPed]==sc9->c9_pedido .and. x[nPosIte]==sc9->c9_item })
						aLinhaC9:={}
						nC9Recno:=sc9->(Recno())
						DbSelectArea("SB2")
						dbsetorder(1)  // filial+cod+local
						dbseek(sc9->c9_filial+sc9->c9_produto+sc9->c9_local)
						// se houver reserva, libera.
						dbselectarea("SC9")
						if !empty(sc9->c9_reserva)
							//conout("Desfaz Reserva "+sc9->c9_reserva)
							cC9Reserva:=sc9->c9_reserva
							RecLock("SC9", .f.)
							sc9->c9_reserva:=""
							MsUnlock()
							//
							DbSelectArea('SC0')
							DbSetOrder(1)
							DbSeek(cFilSC0+cc9reserva)
							C0QTDORIG:=SC0->C0_QTDORIG
							IF a430reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
									SC0->C0_NUM,;
									SC0->C0_PRODUTO,;
									SC0->C0_LOCAL,;
									SC0->C0_QUANT,;
									{ SC0->C0_NUMLOTE,;
									SC0->C0_LOTECTL,;
									SC0->C0_LOCALIZ,;
									SC0->C0_NUMSERI})
								dbselectarea("SC0")
								msunlock()
								DbSelectArea("SB2")
								MsUnlock()
							else
								lf_conout("exclusao da reserva anterior falhou "+cC9Reserva)
								RETURN
							endif
						endif
						// obtem array com copia de campos e acumulados.
						dbselectarea("SC9")
						if nPosArr==0
							for nf:=1 to fcount()
								aadd(aLinhaC9, fieldget(nf) )
							next
							aadd(aLinhaC9, nC9Recno )
							aadd(aLinhaC9, 1        )
							aadd(aItemC9 , aLinhaC9 )
						else
							// acumulo
							aItemC9[nPosArr][nPosQtd]:=aItemC9[nPosArr][nPosQtd]+sc9->C9_QTDLIB
							aItemC9[nPosArr][nPosQt2]:=aItemC9[nPosArr][nPosQt2]+sc9->C9_QTDLIB2
							aItemC9[nPosArr][nPosQRe]:=aItemC9[nPosArr][nPosQRe]+sc9->C9_QTDRESE
							aItemC9[nPosArr][nPosVez]:=aItemC9[nPosArr][nPosVez]+1
						endif
						//---------------------------------------
						//Leef - Carlos - 21/08/2023
						dbselectarea("SC9")
						dbgoto(nC9Recno)
						DbSelectArea("SC6")
						DbSetOrder(1)  // filial+num+item+produto
						if dbseek(cFilSC6+sc9->c9_pedido+sc9->c9_item+SC9->C9_PRODUTO)

							DBSelectArea("SB8")
							DBSetOrder(6)  // B8_FILIAL, B8_PRODUTO, B8_LOCAL, B8_LOTECTL
							if dbseek( xFilial("SB8") + SC9->C9_PRODUTO +SC9->C9_LOCAL + SC9->C9_LOTECTL )
								GravaB8Emp("-",SC9->C9_QTDLIB,SC6->C6_TPOP,!Empty(SC9->C9_PEDIDO),SC9->C9_QTDLIB2)
								Conout("***Entrou no IF SB8")
							ENDIF

							DBSelectArea("SBF")
							DBSetOrder(2) // BF_FILIAL, BF_PRODUTO, BF_LOCAL, BF_LOTECTL, BF_NUMLOTE, BF_PRIOR, BF_LOCALIZ, BF_NUMSERI
							if DBSeek( xFilial("SBF") + SC9->C9_PRODUTO + SC9->C9_LOCAL + SC9->C9_LOTECTL)
								GravaBFEmp("-",SC9->C9_QTDLIB,SC6->C6_TPOP,!Empty(SC9->C9_PEDIDO),SC9->C9_QTDLIB2)
								CONOUT("********Entrou no if SBF ")
							Endif
							//---------------------------------------
							// já mato o registro
							dbselectarea("SC9")
							dbgoto(nC9Recno)
							if !deleted()
								reclock("SC9",.f.)
								sc9->c9_transp:='rsc9'
								dbdelete()
								MsUnlock()
							endif
						Endif
					endif
					dbselectarea("SC9")
					dbskip()
				enddo
				//---------------------------------------
				// limpo campos
				for nf:=1 to len(aItemC9)
					aItemC9[nf][nPosRes]:= ""
					if empty(aItemC9[nf][nPosEst]) .and. empty(aItemC9[nf][nPosCre])
						aItemC9[nf][nPosQRe]:= 0
					endif
					aItemC9[nf][nPosLot]:= ""
				next
				//---------------------------------------
				// agora reincluo com as novas quantidades
				dbselectarea("SC9")
				for nf:=1 to len(aItemC9)
					if aItemC9[nf][nPosVez]==1
						// só tem uma ocorrencia, aproveita o registro pra não criar sugeira
						dbgoto(aItemC9[nf][nPosRec])
						reclock("SC9", .f.)
						DBrecall()
						MSUNLOCK()
						reclock("SC9", .f.)
						sc9->c9_reserva:=""
						sc9->c9_lotectl:=""
					else
						reclock("SC9", .t.)
						for nc:=1 to len(aItemC9[nf])-2  // ...,recno,vezes}
							fieldput(nc, aItemC9[nf][nc])
						NEXT
					endif
					sc9->c9_blinf:="AG"+dtos(date())+" "+left(time(),5)+" "+GetEnvServer()
					sc9->c9_lfagl:="S"
					MsUnlock()
				next
				// LIBERA AREAS
				dbselectarea("SC0")
				msunlock()
				DbSelectArea("SB2")
				MsUnlock()
			END TRANSACTION
		Endif
		UnLockByName(cLock,.F.,.F.)
	Endif
	restarea(aAreaC9)
RETURN
//*******************************************************
static function JaFezC9(cPedido, cFilSC9,cItem)
	// verifica se a aglutinação já foi feita.
	local lret  :=.f.
	local aAreaQ:=getarea()
	local cqry  :="SELECT 1 FROM "+retsqlname("SC9")+" WHERE C9_PEDIDO='"+cPedido+"' AND C9_FILIAL='"+cFilSC9+"' AND D_E_L_E_T_<>'*' AND C9_LFAGL='S'"
	cQry  += iif(!empty(cItem)," AND C9_ITEM = '"+cItem +"' ","")
	tcquery cqry new alias "QSC9"
	dbgotop()
	lRet:=!eof()
	dbclosearea()
	restarea(aAreaQ)
return lRet
//*******************************************************
