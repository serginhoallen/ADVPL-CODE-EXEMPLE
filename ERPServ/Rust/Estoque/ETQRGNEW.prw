#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ETQRGNEW ºAutor  ³Cesar Chena/ Paulo  º Data ³  01/02/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Etiquetas ZEBRA, tamanhos Pequeno e Grande                 º±±
±±º          ³ para produtos Gail e Resinar                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rust Engenharia e Resinar Materiais Compostos              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ETQRGNEW(_CTIPO,_NOPINI,_NOPFIM,_CPRODINI,_CPRODFIM,_CREIMP,_CQUANTREIMP)

	Local aEmp     := {}
	Local nLoop    := 0
	Local _cUmPv   := ""
	Local _cVolume := 0
	Local _NQTD    := 0
	Local _LOTE_A  := ""
	Local _LOTE_B  := ""
	Local _LOTE_C  := ""

	Set Century on

	If !Pergunte("ETQZEBNEW",.T.)
		Return
	Endif

	_CTIPO   := MV_PAR01 // GRANDE OU PEQUENA
	_NQTDETQ := MV_PAR02 // QTDE DE ETIQUETAS A IMPRIMIR
	_NOP     := MV_PAR03 // NUM OP
	_cCaixa  := MV_PAR06 // UNID. MEDIDA DO PRODUTO NA ETIQUETA
	_cEmp    := MV_PAR07 // UNID. MEDIDA DO PRODUTO NA ETIQUETA
	_CPROD   := "" // COD.PRODUTO
	//_FABRIC  := MV_PAR07 // DATA FABRICACAO
	//_VALID   := MV_PAR08 // DATA VALIDADE
	//_LOTE_A  := MV_PAR09 // LOTE COMP A
	//_LOTE_B  := MV_PAR10 // LOTE COMP B
	//_LOTE_C  := MV_PAR11 // LOTE COMP C

	_NIMP    := 0    // ACUMULADOR DE ETIQUETAS JA IMPRESSAS

	If _cEmp == 1

		aadd(aEmp,"RESINAR MATERIAIS COMPOSTOS LTDA")
		aadd(aEmp,"Rua Bahia, 92 | Diadema | Sao Paulo | CEP: 09941-740")
		aadd(aEmp,"Fone (+55)11 3140-1515")
		aadd(aEmp,"CNPJ: 68.271.717-0001-01")
		aadd(aEmp,"Quimico Responsavel: Edno Bocardo")
		aadd(aEmp,"CRQ 01103757 1a Regiao")
		aadd(aEmp,"INDUSTRIA BRASILEIRA")
		aadd(aEmp,"WWW.RESINAR.COM.BR")
		aadd(aEmp,"")

	Else

		aadd(aEmp,"GRESSIT REVESTIMENTOS INDUSTRIA E COMERCIO LTDA")   //aadd(aEmp,"GAIL GUARULHOS INDUSTRIA E COMERCIO LTDA")  25/02/14 GEORGE
		aadd(aEmp,"Rua Cavadas, 988 | Guarulhos | Sao Paulo | Brasil")
		aadd(aEmp,"SAC (+55)11 2423-2600 | Fax (+55)11 2421-3700")
		aadd(aEmp,"CNPJ: 62.708.862/0001-20 | Industria Brasileira")
		aadd(aEmp,"Made in Brazil | Fabricado por: CNPJ: 68.271.717/0001-01")
		aadd(aEmp,"Quimico Responsavel Edno Bocardo - CRQ 01103757 1a Regiao")
		aadd(aEmp,"")
		aadd(aEmp,"WWW.GAIL.COM.BR")
		aadd(aEmp,"DESDE 1812")

	EndIf

	If MsgYesNo(oemtoansi("Impressora está pronta?"))

		DbSelectArea("SC2")
		DbSetOrder(1)
		If Dbseek(XFILIAL("SC2")+_NOP,.F.)

			//_NQTD    := SC2->C2_QUANT // QTDE DO PRODUTO NA ETIQUETA
			_UN      := SC2->C2_UM // UNID. MEDIDA DO PRODUTO NA ETIQUETA
			_CPROD   := SC2->C2_PRODUTO // COD.PRODUTO
			_FABRIC  := SC2->C2_EMISSAO // DATA FABRICACAO

			DbSelectArea("SC6")
			DbSetOrder(7)
			If DBSEEK(XFILIAL("SC6")+SC2->C2_NUM+SC2->C2_ITEM,.f.)

				if _cCaixa == 2

					dbselectarea("SB1")
					SB1->(DBSETORDER(1))
					SB1->(DbGotop())
					SB1->(DBSEEK(XFILIAL("SB1")+_CPROD))

					_NQTD    := MV_PAR04 // QTDE DO PRODUTO NA ETIQUETA
					_cVolume := MV_PAR05 // QTDE DO PRODUTO EM VOLUME         GEORGE 10/01/12
					If _UN <> 'KT'
						_LOTE_A  := POSICIONE("SZ2",1,XFILIAL("SZ2")+SC2->(C2_NUM+C2_ITEM+"002"),"Z2_LOTE") // LOTE COMP A
					EndIf
					_LOTE_B  := POSICIONE("SZ2",1,XFILIAL("SZ2")+SC2->(C2_NUM+C2_ITEM+"003"),"Z2_LOTE") // LOTE COMP B
					_LOTE_C  := POSICIONE("SZ2",1,XFILIAL("SZ2")+SC2->(C2_NUM+C2_ITEM+"004"),"Z2_LOTE") // LOTE COMP C
					_UN      := "KG"


				else

					_LOTE_A  := POSICIONE("SZ2",1,XFILIAL("SZ2")+_NOP,"Z2_LOTE") // LOTE COMP A
					//_cUmPv   := POSICIONE("SB1",1,XFILIAL("SB1")+SC6->C6_PRODUTO,"B1_UM")
					//_cXcomp  := POSICIONE("SB1",1,XFILIAL("SB1")+SC6->C6_PRODUTO,"B1_XCOMP")

					dbselectarea("SB1")
					SB1->(DBSETORDER(1))
					SB1->(DbGotop())
					SB1->(DBSEEK(XFILIAL("SB1")+_CPROD))

					If Alltrim(SB1->B1_XCOMP) == 'A'
						_cUmPv := SC6->C6_EMBL
					elseIf Alltrim(SB1->B1_XCOMP) == 'B'
						_cUmPv := SC6->C6_EMBL2
					else
						_cUmPv := SB1->B1_UM
					EndIf

					DO CASE

					CASE _cUmPv $ SB1->B1_RLEMB01

						_cVolume := SB1->B1_XVOL01
						_NQTD   := SB1->B1_XPESO01

					CASE _cUmPv $ SB1->B1_RLEMB02

						_cVolume := SB1->B1_XVOL02
						_NQTD   := SB1->B1_XPESO02

					CASE _cUmPv $ SB1->B1_RLEMB03

						_cVolume := SB1->B1_XVOL03
						_NQTD   := SB1->B1_XPESO03

					CASE _cUmPv $ SB1->B1_RLEMB04

						_cVolume := SB1->B1_XVOL04
						_NQTD   := SB1->B1_XPESO04

					CASE _cVolume == 0 .AND. _NQTD == 0

						If Alltrim(_cUmPv) == 'KT'

							_cVolume := SB1->B1_XVOL01
							_NQTD   := SB1->B1_XPESO01

						Elseif Alltrim(_cUmPv) == 'KC'

							_cVolume := SB1->B1_XVOL02
							_NQTD   := SB1->B1_XPESO02

						EndIf

					END

				ENDIF

				_VALID   := DaySum(_FABRIC,SB1->B1_PRVALID) // DATA VALIDADE

				While _NIMP < _NQTDETQ

					dbselectarea("SAH")
					DBSETORDER(1)
					If !DBSEEK(XFILIAL("SAH")+SB1->B1_UM,.f.)
						msgstop(oemtoansi("Unid.Medida não encontrada!"))
					Endif


					IF  _CTIPO=1 //.and. SAH->AH_TAMETIQ="P" 	////////////////////// ETIQUETA PEQUENA  //////////////////////////////////////////////////////////

						cPorta:="LPT1"

						MSCBPRINTER("ZEBRA",cPorta, , ,.F., , , , , ,.T.)
						MSCBBEGIN(1,6,)

						MSCBSAY(67,50,aEmp[1],"R","0","016,019")
						MSCBSAY(65,50,aEmp[2],"R","0","016,017")
						MSCBSAY(63,50,aEmp[3],"R","0","016,017")
						MSCBSAY(61,50,aEmp[4],"R","0","016,017")
						MSCBSAY(59,50,aEmp[5],"R","0","016,017")
						MSCBSAY(57,50,aEmp[6],"R","0","016,017")
						MSCBSAY(55,50,aEmp[7],"R","0","016,017")
						MSCBSAY(53,50,aEmp[8],"R","0","016,017")
						MSCBSAY(51,50,aEmp[9],"R","0","016,020")


						MSCBSAY(45,10,SB1->B1_ESPECIF,"R","0","024,033")

						MSCBSAY(40,05,"Codigo:","R","0","021,025")
						MSCBSAY(40,15,_CPROD,"R","0","019,020")

						MSCBSAY(37,05,"Quantidade:","R","0","021,025")
						MSCBSAY(37,21,STR(_NQTD,9,3)+" "+_UN,"R","0","019,020")

						MSCBSAY(34,05,"Grupo Embalagem:","R","0","021,025")
						MSCBSAY(34,30,SB1->B1_XGREMB,"R","0","019,020")

						MSCBSAY(40,40,"Fabricacao:","R","0","021,025")
						MSCBSAY(40,55,DTOC(_FABRIC),"R","0","019,020")

						MSCBSAY(37,40,"Validade:","R","0","021,025")
						MSCBSAY(37,55,DTOC(_VALID),"R","0","019,020")

						MSCBSAY(34,40,"Classe de Risco:","R","0","021,025")
						MSCBSAY(34,61,SB1->B1_CLARISC,"R","0","019,020")

						If !EMPTY(_LOTE_A)
							MSCBSAY(40,75,"Lote:","R","0","021,025")
							MSCBSAY(40,83,_LOTE_A,"R","0","019,020")
						Endif

						if _cCaixa == 2

							If !EMPTY(_LOTE_B)
								MSCBSAY(32,72,"Lote:","R","0","021,025")
								MSCBSAY(37,83,_LOTE_B,"R","0","019,020")
							Endif

							If !EMPTY(_LOTE_C)
								MSCBSAY(29,72,"Lote:","R","0","021,025")
								MSCBSAY(34,83,_LOTE_C,"R","0","019,020")
							Endif

						EndIf

						MSCBSAY(27,19,"NAO TRANSPORTAR JUNTO A ALIMENTOS E MEDICAMENTOS","R","0","021,025")
						MSCBSAY(10,14,RTRIM(SB1->B1_XNEMB)+" "+RTRIM(SB1->B1_XDCLASS)+" "+RTRIM(SB1->B1_ONU),"R","0","019,023")

						MSCBSAY(20,07,"Composicao:","R","0","019,023")
						MSCBSAY(20,30,SB1->B1_COMPOSI,"R","0","020,019")

						MSCBSAY(15,07,"Preparacao e Uso:","R","0","019,023")
						MSCBSAY(15,30,"Conforme descrito na embalagem do produto ou Boletim tecnico","R","0","020,019")  // George 16/10/2014

						MSCBBOX(06,04,32,103)
						MSCBLineV(14,04,103,3)
						MSCBLineV(25,04,103,3)
						MSCBLineH(14,29,25,3)

						MSCBEND()
						MSCBCLOSEPRINTER()



					ELSEIF _CTIPO=2 //.and. SAH->AH_TAMETIQ="G"    ////////////////////// ETIQUETA GRANDE  /////////////////////////////////////////////////////////////////

						cPorta:="LPT2"
						MSCBPRINTER("ZEBRA","LPT2", , ,.F., , , , , ,.T.)
						MSCBBEGIN(1,6,)

						If _cEmp == 1

							MSCBSAY(130,110,aEmp[1],"R","0","028,029")
							MSCBSAY(127,110,aEmp[2],"R","0","019,020")
							MSCBSAY(124,110,aEmp[3],"R","0","019,020")
							MSCBSAY(121,110,aEmp[4],"R","0","019,020")
							MSCBSAY(118,110,aEmp[5],"R","0","019,020")
							MSCBSAY(115,110,aEmp[6],"R","0","019,020")
							MSCBSAY(112,110,aEmp[7],"R","0","019,020")
							MSCBSAY(109,110,aEmp[8],"R","0","022,022")
							MSCBSAY(105,110,aEmp[9],"R","0","022,022")

						else

							MSCBSAY(130,085,aEmp[1],"R","0","028,029")
							MSCBSAY(127,085,aEmp[2],"R","0","019,020")
							MSCBSAY(124,085,aEmp[3],"R","0","019,020")
							MSCBSAY(121,085,aEmp[4],"R","0","019,020")
							MSCBSAY(118,085,aEmp[5],"R","0","019,020")
							MSCBSAY(115,085,aEmp[6],"R","0","019,020")
							MSCBSAY(112,085,aEmp[7],"R","0","019,020")
							MSCBSAY(109,085,aEmp[8],"R","0","022,022")
							MSCBSAY(105,085,aEmp[9],"R","0","022,022")

						EndIf

						MSCBSAY(94,(45-len(RTRIM(SB1->B1_ESPECIF))/2),SB1->B1_ESPECIF,"R","0","034,045")

						MSCBSAY(87,15,"Codigo:","R","0","027,031")
						MSCBSAY(87,30,_CPROD,"R","0","022,027")

						MSCBSAY(81,15,"Quantidade:","R","0","027,031")
						MSCBSAY(81,37,STR(_NQTD,9,3)+" "+_UN,"R","0","022,027")
						MSCBSAY(78,37,STR(_cVolume,9,3)+" L","R","0","022,027")      // GEORGE 10/01/12

						MSCBSAY(74,15,"Grupo Embalagem:","R","0","027,031")
						MSCBSAY(74,46,SB1->B1_XGREMB,"R","0","022,027")

						MSCBSAY(87,75,"Fabricacao:","R","0","027,031")
						MSCBSAY(87,95,DTOC(_FABRIC),"R","0","022,027")

						MSCBSAY(81,75,"Validade:","R","0","027,031")
						MSCBSAY(81,95,dtoc(_valid),"R","0","022,027")

						MSCBSAY(74,75,"Classe de Risco:","R","0","027,031")
						MSCBSAY(74,102,SB1->B1_CLARISC,"R","0","022,027")

						If !EMPTY(_LOTE_A)
							MSCBSAY(87,132,"Lote:","R","0","027,031")
							MSCBSAY(87,144,_LOTE_A,"R","0","022,027")
						Endif

						if _cCaixa == 2

							If !EMPTY(_LOTE_B)
								MSCBSAY(80,132,"Lote:","R","0","027,031")
								MSCBSAY(81,144,_LOTE_B,"R","0","022,027")
							Endif

							If !EMPTY(_LOTE_C)
								MSCBSAY(74,132,"Lote:","R","0","027,031")
								MSCBSAY(74,144,_LOTE_C,"R","0","022,027")
							Endif

						EndIf

						MSCBSAY(65,53,"NAO TRANSPORTAR JUNTO A ALIMENTOS E MEDICAMENTOS","R","0","030,030")

						MSCBSAY(60,50,SB1->B1_XNEMB+"    "+ SB1->B1_XDCLASS+"    "+SB1->B1_ONU,"R","0","027,026")

						MSCBSAY(53,13,"Relacao de Mistura:","R","0","027,031")

						MSCBSAY(53,47,SB1->B1_RELMIST,"R","0","022,027")



						MSCBSAY(46,13,"Composicao:","R","0","027,031")
						MSCBSAY(46,47,SB1->B1_COMPOSI,"R","0","021,027")

						MSCBSAY(29,13,"Preparacao:","R","0","027,031")

						cMemo     := SB1->B1_MODOPRE
						nMemCount := MlCount(cMemo,100)
						If nMemCount > 0
							Li:=39
							For nLoop := 1 To 5
								cLinha := MemoLine( OEMTOANSI(cMemo), 100,nLoop,,.T.)
								// retira acentos e cedilha do texto
								cLinha := STRTRAN(cLinha,"ã","a")
								cLinha := STRTRAN(cLinha,"õ","o")
								cLinha := STRTRAN(cLinha,"ç","c")
								cLinha := STRTRAN(cLinha,"á","a")
								cLinha := STRTRAN(cLinha,"é","e")
								cLinha := STRTRAN(cLinha,"â","a")
								cLinha := STRTRAN(cLinha,"í","i")
								cLinha := STRTRAN(cLinha,"ó","o")
								cLinha := STRTRAN(cLinha,"ú","u")
								// ----------------------------------

								MSCBSAY(Li,47,cLinha,"R","0","021,022")
								Li:=Li-5
							Next nLoop
						EndIf

						MSCBSAY(12,13,"Indicacao e Uso:","R","0","027,032")
						//MSCBSAY(14,47,"Conforme boletim tecnico, FISPQ, ficha de emergencia do produto ou consulte o departamento tecnico","R","0","021,024")
						MSCBSAY(14,47,"Recomendamos que os materiais sejam transportados e armazenados em ambientes temperaturas maxima de ","R","0","021,024")
						//MSCBSAY(10,47," e ou comercial da RESINAR MATERIAIS COMPOSTOS LTDA. para esclarecimento de duvidas.","R","0","021,024")
						MSCBSAY(10,47,"25 C. Caso necessite de informacoes tecnicas favor entrar em contato com o departamento comercial.","R","0","021,024")

						MSCBBOX(08,12,71,180)
						MSCBLineH(08,45,59,3)    // x y X
						MSCBLineV(59,12,180,3)
						MSCBLineV(50,12,180,3)
						MSCBLineV(44,12,180,3)
						MSCBLineV(18,12,180,3)   // y x x

						MSCBEND()
						MSCBCLOSEPRINTER()

					ELSEIF _CTIPO=4	////////////////////// ETIQUETA GALÃO  ///////////////////////////

						cPorta:="LPT1"
						MSCBPRINTER("ZEBRA","LPT1", , ,.F., , , , , ,.T.)
						MSCBBEGIN(1,6,)

						MSCBSAY(73,(45-len(RTRIM(SB1->B1_ESPECIF))/2),SB1->B1_ESPECIF,"R","0","034,045")

						MSCBSAY(87,15,"Codigo:","R","0","027,031")
						MSCBSAY(87,30,_CPROD,"R","0","022,027")

						MSCBSAY(81,15,"Quantidade:","R","0","027,031")
						MSCBSAY(81,37,STR(_NQTD,9,3)+" "+_UN,"R","0","022,027")
						MSCBSAY(78,37,STR(_cVolume,9,3)+" L","R","0","022,027")      // GEORGE 10/01/12

						MSCBSAY(74,15,"Grupo Embalagem:","R","0","027,031")
						MSCBSAY(74,46,SB1->B1_XGREMB,"R","0","022,027")

						MSCBSAY(87,75,"Fabricacao:","R","0","027,031")
						MSCBSAY(87,95,DTOC(_FABRIC),"R","0","022,027")

						MSCBSAY(81,75,"Validade:","R","0","027,031")
						MSCBSAY(81,95,dtoc(_valid),"R","0","022,027")

						MSCBSAY(74,75,"Classe de Risco:","R","0","027,031")
						MSCBSAY(74,102,SB1->B1_CLARISC,"R","0","022,027")

						If !EMPTY(_LOTE_A)
							MSCBSAY(87,132,"Lote:","R","0","027,031")
							MSCBSAY(87,144,_LOTE_A,"R","0","022,027")
						Endif

						if _cCaixa == 2

							If !EMPTY(_LOTE_B)
								MSCBSAY(80,132,"Lote:","R","0","027,031")
								MSCBSAY(81,144,_LOTE_B,"R","0","022,027")
							Endif

							If !EMPTY(_LOTE_C)
								MSCBSAY(74,132,"Lote:","R","0","027,031")
								MSCBSAY(74,144,_LOTE_C,"R","0","022,027")
							Endif

						EndIf

						MSCBSAY(65,53,"NAO TRANSPORTAR JUNTO A ALIMENTOS E MEDICAMENTOS","R","0","030,030")

						MSCBSAY(60,50,SB1->B1_XNEMB+"    "+ SB1->B1_XDCLASS+"    "+SB1->B1_ONU,"R","0","027,026")

						MSCBSAY(53,13,"Relacao de Mistura:","R","0","027,031")

						MSCBSAY(53,47,SB1->B1_RELMIST,"R","0","022,027")



						MSCBSAY(46,13,"Composicao:","R","0","027,031")
						MSCBSAY(46,47,SB1->B1_COMPOSI,"R","0","021,027")

						MSCBSAY(29,13,"Preparacao:","R","0","027,031")

						cMemo     := SB1->B1_MODOPRE
						nMemCount := MlCount(cMemo,100)
						If nMemCount > 0
							Li:=39
							For nLoop := 1 To 5
								cLinha := MemoLine( OEMTOANSI(cMemo), 100,nLoop,,.T.)
								// retira acentos e cedilha do texto
								cLinha := STRTRAN(cLinha,"ã","a")
								cLinha := STRTRAN(cLinha,"õ","o")
								cLinha := STRTRAN(cLinha,"ç","c")
								cLinha := STRTRAN(cLinha,"á","a")
								cLinha := STRTRAN(cLinha,"é","e")
								cLinha := STRTRAN(cLinha,"â","a")
								cLinha := STRTRAN(cLinha,"í","i")
								cLinha := STRTRAN(cLinha,"ó","o")
								cLinha := STRTRAN(cLinha,"ú","u")
								// ----------------------------------

								MSCBSAY(Li,47,cLinha,"R","0","021,022")
								Li:=Li-5
							Next nLoop
						EndIf

						MSCBSAY(05,13,"Indicacao e Uso:","R","0","027,032")
						//MSCBSAY(14,47,"Conforme boletim tecnico, FISPQ, ficha de emergencia do produto ou consulte o departamento tecnico","R","0","021,024")
						MSCBSAY(14,47,"Recomendamos que os materiais sejam transportados e armazenados em ambientes temperaturas maxima de ","R","0","021,024")
						//MSCBSAY(10,47," e ou comercial da RESINAR MATERIAIS COMPOSTOS LTDA. para esclarecimento de duvidas.","R","0","021,024")
						MSCBSAY(10,47,"25 C. Caso necessite de informacoes tecnicas favor entrar em contato com o departamento comercial.","R","0","021,024")

						MSCBBOX(08,12,71,180)
						MSCBLineH(08,45,59,3)    // x y X
						MSCBLineV(59,12,180,3)
						MSCBLineV(50,12,180,3)
						MSCBLineV(44,12,180,3)
						MSCBLineV(18,12,180,3)   // y x x

						MSCBEND()
						MSCBCLOSEPRINTER()
					ENDIF

					// IMPRIME AS ETIQS DOS COMPONENTES DO KIT
					//	Estrutura(SZ9->Z9_PRODUTO)

					//dbselectarea("SB1")
					_NIMP++

				END

			EndIf

		Else

			msgstop(oemtoansi("Pedido de Venda não encontrado!"))

		ENDIF

	EndIf

	Set Century Off

	dbselectarea("SB1")
	dbclosearea()

	dbselectarea("SAH")
	dbclosearea()

	dbselectarea("SC2")
	dbclosearea()

	dbselectarea("SZ2")
	dbclosearea()

Return
