#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³M410AGRV  ºAutor  ³Microsiga           º Data ³  18/11/2013                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para verificar existencia de guindaste no PV                                                            º±±
±±º          ³                                                                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                                                                        º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
|||-------------+--------------------------------------------------------------------------------------------------------|||
|||                           ULTIMAS ALTERACOES                                                                         |||
|||-------------+--------+-----------------------------------------------------------------------------------------------|||
||| Programador | Data   | Motivo da Alteracao                                                                           |||
|||-------------+--------+-----------------------------------------------------------------------------------------------|||
||| Régis Franz |26/04/18| Utilizar as rotinas automaticas MSExecAuto do Protheus para inclusao automática de produtos e |||
|||             |        | suas respectivas estruturas.                                                                  |||
|||-------------+--------+-----------------------------------------------------------------------------------------------|||
||| Diognes Bar |29/07/19| Correção do erro do tamanho do campo B1_CODCONF Tambem foi adicionado a mesma correcao para o |||
|||             |        | A correcao eh a penas uma proteção para casos futuros onde ha a possibilidade de aumentarem o |||
|||             |        | tamanho do campo B1_COD.                                                                      |||
|||             |        | Obs: o campo B1_CODCONF DEVE ter o dobro do tamanho do campo B1_COD pois ele aglutina dois    |||
|||             |        | produtos.                                                                                     |||
|||-------------+--------+-----------------------------------------------------------------------------------------------|||
||| Diognes Bar |30/07/19| Adicao de comentarios com conouts para manutencao da rotina.                                  |||
|||-------------+--------+-----------------------------------------------------------------------------------------------|||
*/
User Function M410AGRV

	Local aArea	     	:= GetArea()
	Local aAreaSBP	 	:= SBP->(GetArea())
	Local aAreaSB1	 	:= SB1->(GetArea())
	Local aAreaSG1	 	:= SG1->(GetArea())
	Local nPosCod    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_PRODUTO'	} )
	Local nPosQTD    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_QTDVEN'		} )
	Local nPosPRC    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_PRCVEN'		} )
	Local nPosVAL    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_VALOR'		} )
	Local nPosTES    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_TES' 		} )
	Local nPosENT    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_ENTREG' 	} )
	Local nPosENT    	:= aScan(aHeader,{|x|Alltrim(x[2])=='C6_CF'			} )
	Local lExiGuin   	:= .F.
	Local lExibeErro 	:= .T.
	Local aLog       	:= ""
	Local cLog       	:= ""
	Local aCab		 	:= {}
	Local aItem		 	:= {}
	Local aGets		 	:= {}
	Local n				:= 0
	Local i				:= 0

	//nao tenho como formar um codigo de produto somando os 2 itens pois ultrapassa os 30 caracteres...
	//verifica quem pode ser configurador de produtos pelo código BP_BASE, guarda todos em um array - TODAS AS FAMILIAS NO ARRAY?
	aFamilia := {}
	dbSelectArea('SBP')
	dbSetOrder(1)
	If dbSeek(xFilial('SBP'),.f.)
		While !EOF() .and. xFilial('SBP') == SBP->BP_FILIAL	//
			aAdd(aFamilia, Alltrim(SBP->BP_BASE))
			dbSkip()
		End
	EndIf


	If Len(aFamilia) > 0

		//depois percorre todos os itens do aCols, se 2 em sequencia forem de do configurador entao é um guindaste
		lEhGuin   := .F.
		cCodGuin1 := ''
		cCodGuin2 := ''
		cDesGui3  := ''
		cDesGui4  := ''
		nPosG1    := 0
		nPosG2    := 0
		nPosFam   := 0

		//conout(cCodGuin1);conout(nPosG1);conout(nPosFam)
		//conout(cCodGuin2);conout(nPosG2);conout(lEhGuin)
		//faz 1 para cada acols
		If Len(aCols) > 1
			For i:= 1 to Len(aCols) //Step 2
				If !aCols[ i, Len( aHeader )+1 ]
					If Empty(cCodGuin1)
						For n:= 1 to Len(aFamilia)
							If SubStr(aCols[i][nPosCod],1,Len(aFamilia[n])) $ aFamilia[n] //PROCURA A FAMILIA NO aCols
								cCodGuin1 := Alltrim(aCols[i][nPosCod]) // Qdo acha atribui ao codigo 1 depois segue
								nPosG1    := i // posição da SG1 - 1 por exemplo
								nPosFam   := n // Posição da familia encontrada
							EndIf
						Next n
					EndIf
					If Empty(cCodGuin2)
						If i+1 <= Len(aCols) .and. Len(aCols) > 1
							For n:= 1 to Len(aFamilia)
								If SubStr(aCols[i+1][nPosCod],1,Len(aFamilia[n])) $ aFamilia[n] //verifica o codigo 2
									cCodGuin2 := Alltrim(aCols[i+1][nPosCod]) // atribui o codigo 2
									nPosG2    := i+1 //aumenta a posição na G1 (2)
									lEhGuin   := .t. // se achou familia, entra aqui .T.
								EndIf
							Next n
						EndIf
					EndIf
					If lEhGuin
						//Exit
						//agora testa se existe algum produto com estes 2 codigo inteiro atraves do campo perso B1_CODCONF - FOI CRIADA JA ESSA COMBINAÇAO?
						cQuery  := " SELECT COUNT(*) NCOUNT, B1_COD "
						cQuery  += " FROM "  + RetSqlName("SB1") + " (NOLOCK)"
						cQuery  += " WHERE B1_FILIAL    = '" + xFilial('SB1') 	    + "' AND "
						cQuery  += "       B1_CODCONF   = '" + cCodGuin1+cCodGuin2	+ "' AND "
						cQuery  += "	   D_E_L_E_T_ <> '*' "
						cQuery  += " GROUP BY B1_COD "
						//conout(cQuery)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SB1TMP",.T.,.T.)
						lExiGuin  := .F.
						cCod      := SB1TMP->B1_COD
						If SB1TMP->NCOUNT > 0
							lExiGuin := .T. // ja existe combinação criada

							dbSelectArea('SB1')
							dbSetOrder(1)
							dbSeek(xFilial('SB1')+cCod,.f.)
							cDeschia := SB1->B1_DESCHIA

							If RIGHT(ALLTRIM(cDeschia),1)=='*' .OR. LEFT(ALLTRIM(cDeschia),1)=='*'//cDeschia = "*" 

								//declarando variaveis de descrição
								cDesGuin1 := ''
								cDesGuin2 := ''
								cDesGui3  := ''
								cDesGui4  := ''

								//Posiciona no primeiro produto
								dbSelectArea('SB1')
								dbSetOrder(1)
								dbSeek(xFilial('SB1')+cCodGuin1,.f.)
								cDesGuin1 := SUBSTR(Alltrim(SB1->B1_DESCEXT),1,250)
								cDesGui3  := AllTrim( SB1->B1_DESCHIA )

								dbSeek(xFilial('SB1')+cCodGuin2,.f.)
								cDesGuin2 := SUBSTR(Alltrim(SB1->B1_DESCEXT),1,250)
								cDesGui4  := AllTrim( SB1->B1_DESCHIA )

								//alert("M->B1_COD " + M->B1_COD + " - SB1->B1_COD " + SB1->B1_COD )
								dbSeek(xFilial('SB1')+cCod,.f.)
								if (SB1->( RecLock( 'SB1', .F. ) ))
									SB1->B1_DESCEXT	  := SubStr(cDesGuin1 + ' ' + cDesGuin2	, 1, TamSX3("B1_DESCEXT")[1]) //SubStr(AllTrim( __cDescPro ),1,(TamSX3("B1_DESCEXT")[1]))
									SB1->B1_DESCHIA   := ALLTRIM(cDesGui3) + '*' + ALLTRIM(cDesGui4)
									MsUnlock()

								else
									Alert(" erro")
								endif
							endif
						EndIf
						SB1TMP->( dbCloseArea() )
						//conout(lExiGuin)
						//se nao existe, entao vamos cadastrar este produto, criar estrutura e amarrar estes 2 itens
						If !lExiGuin

							//verifica proximo numero vago estruturado... PA + 999999
							cQuery	:= "select max( B1_COD ) B1_COD"
							cQuery	+= " from " + RetSqlName( 'SB1' ) + " SB1"
							cQuery	+= " where B1_FILIAL = '" + xFilial( 'SB1' ) + "'"
							cQuery	+= " and SubString(B1_COD,1,2) = 'PA'"
							cQuery	+= " and ( B1_COD < 'PA999999' OR B1_COD < 'PAZZZZZZ') "
							cQuery	+= " and SB1.D_E_L_E_T_ = ' '"
							//conout(cQuery)
							dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'SB1TMP', .f., .t. )

							cCod	:= If( Empty( SB1TMP->B1_COD ), 'PA000001', 'PA' + Soma1( SubStr(Alltrim(SB1TMP->B1_COD),3) , 6)  )

							SB1TMP->( dbCloseArea() )

							cGrupo := ''
							cDesGuin1 := ''
							cDesGuin2 := ''
							cDesGui3  := ''
							cDesGui4  := ''



							dbSelectArea('SB1')
							dbSetOrder(1)
							dbSeek(xFilial('SB1')+cCodGuin1,.f.)
							cDesGuin1 := SUBSTR(Alltrim(SB1->B1_DESCEXT),1,250)
							cDesGui3  := AllTrim( SB1->B1_DESCHIA )

							dbSeek(xFilial('SB1')+cCodGuin2,.f.)
							cDesGuin2 := SUBSTR(Alltrim(SB1->B1_DESCEXT),1,250)
							cDesGui4  := AllTrim( SB1->B1_DESCHIA )

							dbSelectArea('SBP')
							dbSetOrder(1)
							dbSeek(xFilial('SBP')+aFamilia[nPosFam],.f.)

							dbSelectArea('SBY')
							dbSetOrder(1)
							cGrupo := ''
							If dbSeek(xFilial('SBY')+Padr(aFamilia[nPosFam],26)+"B1_GRUPO",.f.)
								cGrupo := StrTran(Alltrim(SBY->BY_EXPRES),'"','')
							EndIf
							//conout(cDesGuin1);conout(cDesGui3);conout(cDesGuin2);conout(cDesGui4)
							// cadastro de produtos...
							aRotAuto:= {{'B1_COD' 	 , cCod    																, Nil},;
								{'B1_DESC'   , SBP->BP_DESCR    													, Nil},;
								{'B1_TIPO'   , 'PA'             													, Nil},;
								{'B1_UM'     , 'UN'             													, Nil},;
								{'B1_LOCPAD' , SuperGetMV("ES_LOCPA", ,"30")										, Nil},;
								{'B1_GRUPO'  , If(Empty(cGrupo),'6001',cGrupo)										, Nil},;
								{'B1_POSIPI' , '84269900'       													, Nil},;
								{'B1_GRTRIB' , '001'            													, Nil},;
								{'B1_ORIGEM' , '0'              													, Nil},;
								{'B1_MSBLQL' , '2'              													, Nil},;
								{'B1_MRP'    , 'S'              													, Nil},;
								{'B1_GUINUM' , 'S'              													, Nil},;
								{'B1_CODCONF', SubStr(cCodGuin1 + cCodGuin2			, 1, TamSX3("B1_CODCONF")[1])	, Nil},;
								{'B1_DESCEXT', SubStr(cDesGuin1 + ' ' + cDesGuin2	, 1, TamSX3("B1_DESCEXT")[1])	, Nil},;
								{'B1_DESCHIA', ALLTRIM(cDesGui3) + '*' + ALLTRIM(cDesGui4)                          , Nil}} // Leef-Machado-Removida restricao de tamanho 12/08/19
							//varinfo('aRotAuto',aRotAuto)
							lMsErroAuto    := .F.
							lAutoErrNoFile := .T.

							MSExecAuto({|x,y| Mata010(x,y)}, aRotAuto, 3)

							lContinua  := .T.
							lExibeErro := .T.

							// Desconsidera o warnign "Erro no Gatillho: B1_DESC"
							//						  "Variable is not an object"
							If lMsErroAuto
								aLog := GetAutoGRLog()
								aEval(aLog,{|x| cLog += x + CRLF})
								If "B1_DESC" $ cLog
									lExibeErro := .F.
								EndIf
							EndIf

							If lMsErroAuto .AND. lExibeErro
								lAutoErrNoFile := .F.
								aEval(aLog, {|x| AutoGrLog(x)})
								Mostraerro()
							Else

								//Se OK no Cad Produto, vai para estrutura amarra os 2 itens
								//Criar Estrutura
								aCab := {{"G1_COD"	 , cCod	, NIL},;
									{"ATUREVSB1", "N"	, NIL},;
									{"NIVEL1"	 , "N"	, NIL},;
									{"NIVALT"	 , "N"	, NIL},;  // a variavel NIVALT é utilizada para recalcular ou nao a estrutura
								{"G1_QUANT" , 1	, NIL}}

								aItem := {}

								aGets := {}
								aAdd(aGets,	{"G1_COD"		, cCod				, NIL})
								aAdd(aGets,	{"G1_COMP"		, cCodGuin1 		, NIL})
								aAdd(aGets,	{"G1_QUANT"		, 1					, NIL})
								aAdd(aGets,	{"G1_INI"		, CTOD("01/01/2001"), NIL})
								aAdd(aGets,	{"G1_OBSERV"	, DTOC(DATE())		, NIL})
								aAdd(aGets,	{"G1_FIM"		, CTOD("31/12/2049"), NIL})
								aAdd(aGets,	{"G1_REVFIM"	, "ZZZ"				, NIL})
								aAdd(aGets,	{"G1_FIXVAR"	, "V"				, NIL})
								aAdd(aItem, aGets)

								aGets := {}
								aAdd(aGets,	{"G1_COD"		, cCod				, NIL})
								aAdd(aGets,	{"G1_COMP"		, cCodGuin2 		, NIL})
								aAdd(aGets,	{"G1_QUANT"		, 1					, NIL})
								aAdd(aGets,	{"G1_INI"		, CTOD("01/01/2001"), NIL})
								aAdd(aGets,	{"G1_OBSERV"	, DTOC(DATE())		, NIL})
								aAdd(aGets,	{"G1_FIM"		, CTOD("31/12/2049"), NIL})
								aAdd(aGets,	{"G1_REVFIM"	, "ZZZ"				, NIL})
								aAdd(aGets,	{"G1_FIXVAR"	, "V"				, NIL})
								aAdd(aItem, aGets)
								//varinfo('aCab',aCab)
								//varinfo('aGets',aGets)
								lMsErroAuto := .F.

								MSExecAuto({|x,y,z| mata200(x,y,z)}, aCab, aItem, 3) // Inclusão

								If lMsErroAuto
									Mostraerro()
								EndIf

							EndIf

							dbSelectArea('SB1')
							dbSetOrder(1)
							dbSeek(xFilial('SB1')+cCod,.f.)

							GDFieldPut("C6_PRODUTO",cCod         											 ,nPosG1)
							GDFieldPut("C6_DESCRI" ,SB1->B1_DESC 											 ,nPosG1)
							GDFieldPut("C6_UM"     ,SB1->B1_UM   											 ,nPosG1)
							GDFieldPut("C6_SEGUM"  ,SB1->B1_SEGUM											 ,nPosG1)

							GDFieldPut("C6_QUANT"  ,aCols[nPosG1][nPosQTD]+aCols[nPosG2][nPosQTD] ,nPosG1)
							GDFieldPut("C6_PRCVEN" ,aCols[nPosG1][nPosPRC]+aCols[nPosG2][nPosPRC] ,nPosG1)
							GDFieldPut("C6_VALOR"  ,aCols[nPosG1][nPosVAL]+aCols[nPosG2][nPosVAL] ,nPosG1)

							aCOLS[nPosG2][Len(aHeader)+1] := .T.


						Else


							dbSelectArea('SB1')
							dbSetOrder(1)
							dbSeek(xFilial('SB1')+cCod,.f.)

							GDFieldPut("C6_PRODUTO",cCod         												,nPosG1)
							GDFieldPut("C6_DESCRI" ,SB1->B1_DESC 												,nPosG1)
							GDFieldPut("C6_UM"     ,SB1->B1_UM   												,nPosG1)
							GDFieldPut("C6_SEGUM"  ,SB1->B1_SEGUM												,nPosG1)

							GDFieldPut("C6_QUANT"  ,aCols[nPosG1][nPosQTD]+aCols[nPosG2][nPosQTD]	,nPosG1)
							GDFieldPut("C6_PRCVEN" ,aCols[nPosG1][nPosPRC]+aCols[nPosG2][nPosPRC]	,nPosG1)
							GDFieldPut("C6_VALOR"  ,aCols[nPosG1][nPosVAL]+aCols[nPosG2][nPosVAL]	,nPosG1)

							aCOLS[nPosG2][Len(aHeader)+1] := .T.


						EndIf


						//depois de fazer a primeira passada se fizer guindaste devo zerar
						lEhGuin   := .F.
						cCodGuin1 := ''
						cCodGuin2 := ''
						cDesGui3  := ''
						cDesGui4  := ''
						nPosG1    := 0
						nPosG2    := 0
						nPosFam   := 0

					EndIf
				EndIf
			Next i
		EndIf
	EndIf

	RestArea(aAreaSG1)
	RestArea(aAreaSB1)
	RestArea(aAreaSBP)
	RestArea(aArea)
Return()
