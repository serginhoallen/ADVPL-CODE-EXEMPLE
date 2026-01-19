#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³M410AGRV  ºAutor  ³Microsiga           º Data ³  18/11/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para verificar existencia de guindaste no PV             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function M410AGRV


Local aArea	     := GetArea()
Local aAreaSBP	 := SBP->(GetArea())
Local aAreaSB1	 := SB1->(GetArea())
Local aAreaSG1	 := SG1->(GetArea())
Local nPosCod    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_PRODUTO' } )
Local nPosQTD    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_QTDVEN' } )
Local nPosPRC    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_PRCVEN' } )
Local nPosVAL    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_VALOR' } )
Local nPosTES    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_TES' } )
Local nPosENT    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_ENTREG' } )
Local nPosENT    := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'C6_CF' } )
Local lExiGuin   := .f.

//nao tenho como formar um codigo de produto somando os 2 itens pois ultrapassa os 30 caracteres...
//verifica quem pode ser configurador de produtos pelo código BP_BASE, guarda todos em um array
aFamilia := {}
dbSelectArea('SBP')
dbSetOrder(1)
If dbSeek(xFilial('SBP'),.f.)
	While !EOF() .and. xFilial('SBP') == SBP->BP_FILIAL
		
		aAdd(aFamilia, Alltrim(SBP->BP_BASE))
		dbSkip()
	End
EndIf


If Len(aFamilia) > 0
	
	//depois percorre todos os itens do aCols, se 2 em sequencia forem de do configurador entao é um guindaste
	lEhGuin   := .F.
	cCodGuin1 := ''
	cCodGuin2 := ''
	nPosG1    := 0
	nPosG2    := 0
	nPosFam   := 0
	If Len(aCols) > 1
		For i:= 1 to Len(aCols) //Step 2
			If !aCols[ i, Len( aHeader )+1 ]
				
				If Empty(cCodGuin1)
					For n:= 1 to Len(aFamilia)
						If SubStr(aCols[i][nPosCod],1,Len(aFamilia[n])) $ aFamilia[n]
							cCodGuin1 := Alltrim(aCols[i][nPosCod])
							nPosG1    := i
							nPosFam   := n
						EndIf
					Next n
				EndIf
				
				If Empty(cCodGuin2)
					If i+1 <= Len(aCols) .and. Len(aCols) > 1
						For n:= 1 to Len(aFamilia)
							If SubStr(aCols[i+1][nPosCod],1,Len(aFamilia[n])) $ aFamilia[n]
								cCodGuin2 := Alltrim(aCols[i+1][nPosCod])
								nPosG2    := i+1
								lEhGuin   := .t.
							EndIf
						Next n
					EndIf
				EndIf
				
				If lEhGuin
					//Exit
					
					
					//agora testa se existe algum produto com estes 2 codigo inteiro atraves do campo perso B1_CODCONF
					cQuery  := " SELECT COUNT(*) NCOUNT, B1_COD "
					cQuery  += " FROM "  + RetSqlName("SB1")
					cQuery  += " WHERE B1_FILIAL    = '" + xFilial('SB1') 	    + "' AND "
					cQuery  += "       B1_CODCONF   = '" + cCodGuin1+cCodGuin2	+ "' AND "
					cQuery  += "	   D_E_L_E_T_ <> '*' "
					cQuery  += " GROUP BY B1_COD "
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SB1TMP",.T.,.T.)
					
					lExiGuin  := .F.
					cCod      := SB1TMP->B1_COD
					If SB1TMP->NCOUNT > 0
						lExiGuin := .T.
					EndIf
					SB1TMP->( dbCloseArea() )
					
					//se nao existe, entao vamos cadastrar este produto, criar estrutura e amarrar estes 2 itens
					If !lExiGuin
						
						//verifica proximo numero vago estruturado... PA + 999999
						cQuery	:= "select max( B1_COD ) B1_COD"
						cQuery	+= " from " + RetSqlName( 'SB1' ) + " SB1"
						cQuery	+= " where B1_FILIAL = '" + xFilial( 'SB1' ) + "'"
						cQuery	+= " and SubString(B1_COD,1,2) = 'PA'"
						cQuery	+= " and ( B1_COD < 'PA999999' OR B1_COD < 'PAZZZZZZ') "
						cQuery	+= " and SB1.D_E_L_E_T_ = ' '"
						
						dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'SB1TMP', .f., .t. )
						
						cCod	:= If( Empty( SB1TMP->B1_COD ), 'PA000001', 'PA' + Soma1( SubStr(Alltrim(SB1TMP->B1_COD),3) , 6)  )
						
						SB1TMP->( dbCloseArea() )
						
						cGrupo := ''
						cDesGuin1 := ''
						cDesGuin2 := ''
						
						dbSelectArea('SB1')
						dbSetOrder(1)
						dbSeek(xFilial('SB1')+cCodGuin1,.f.)
						cDesGuin1 := Alltrim(SB1->B1_DESCEXT)
						
						dbSeek(xFilial('SB1')+cCodGuin2,.f.)
						cDesGuin2 := Alltrim(SB1->B1_DESCEXT)
						
						dbSelectArea('SBP')
						dbSetOrder(1)
						dbSeek(xFilial('SBP')+aFamilia[nPosFam],.f.)
						
						dbSelectArea('SBY')
						dbSetOrder(1)
						cGrupo := ''
						If dbSeek(xFilial('SBY')+Padr(aFamilia[nPosFam],26)+"B1_GRUPO",.f.)
							cGrupo := StrTran(Alltrim(SBY->BY_EXPRES),'"','')
						EndIf
						
						// cadastro de produtos...
						aRotAuto:= {{ 'B1_COD' , cCod    , Nil }, ;
						{ 'B1_DESC'   , SBP->BP_DESCR    , Nil }, ;
						{ 'B1_TIPO'   , 'PA'             , Nil }, ;
						{ 'B1_UM'     , 'UN'             , Nil }, ;
						{ 'B1_LOCPAD' , SuperGetMV("ES_LOCPA", ,"30") , Nil }, ;
						{ 'B1_GRUPO'  , If(Empty(cGrupo),'6001',cGrupo)     , Nil }, ;
						{ 'B1_POSIPI' , '84269900'       , Nil }, ;
						{ 'B1_GRTRIB' , '001'            , Nil }, ;
						{ 'B1_ORIGEM' , '0'              , Nil }, ;
						{ 'B1_MSBLQL' , '2'              , Nil }, ;
						{ 'B1_MRP'    , 'S'              , Nil }, ;
						{ 'B1_GUINUM' , 'S'              , Nil }, ;
						{ 'B1_CODCONF', cCodGuin1+cCodGuin2 , Nil } , ;
						{ 'B1_DESCEXT', cDesGuin1+' '+cDesGuin2, Nil } }
						
						lMsErroAuto := .f.
						
						MSExecAuto( { |x,y| MatA010( x, y )}, aRotAuto, 3 )
						
						lContinua := .t.
						
						If lMsErroAuto
							
							Mostraerro()
							
						Else
							
							//Se OK no Cad Produto, vai para estrutura amarra os 2 itens
							//Criar Estrutura
							
							RecLock('SG1',.T.)
							SG1->G1_FILIAL  := xFilial("SG1")
							SG1->G1_COD     := cCod
							SG1->G1_COMP    := cCodGuin1
							SG1->G1_QUANT   := 1
							SG1->G1_INI     := CTOD('')  //DATE()
							SG1->G1_OBSERV  := DTOC(DATE())
							SG1->G1_FIM     := CTOD("31/12/2049")
							SG1->G1_REVFIM  := "ZZZ"
							SG1->G1_FIXVAR  := "V"
							MsUnLock()
							
							RecLock('SG1',.T.)
							SG1->G1_FILIAL  := xFilial("SG1")
							SG1->G1_COD     := cCod
							SG1->G1_COMP    := cCodGuin2
							SG1->G1_QUANT   := 1
							SG1->G1_INI     := CTOD('')  //DATE()
							SG1->G1_OBSERV  := DTOC(DATE())
							SG1->G1_FIM     := CTOD("31/12/2049")
							SG1->G1_REVFIM  := "ZZZ"
							SG1->G1_FIXVAR  := "V"
							MsUnLock()
							
						EndIf
						
						
						dbSelectArea('SB1')
						dbSetOrder(1)
						dbSeek(xFilial('SB1')+cCod,.f.)
						
						GDFieldPut("C6_PRODUTO",cCod         ,nPosG1)
						GDFieldPut("C6_DESCRI" ,SB1->B1_DESC ,nPosG1)
						GDFieldPut("C6_UM"     ,SB1->B1_UM   ,nPosG1)
						GDFieldPut("C6_SEGUM"  ,SB1->B1_SEGUM,nPosG1)
						
						GDFieldPut("C6_QUANT"  ,aCols[nPosG1][nPosQTD]+aCols[nPosG2][nPosQTD] ,nPosG1)
						GDFieldPut("C6_PRCVEN" ,aCols[nPosG1][nPosPRC]+aCols[nPosG2][nPosPRC] ,nPosG1)
						GDFieldPut("C6_VALOR"  ,aCols[nPosG1][nPosVAL]+aCols[nPosG2][nPosVAL] ,nPosG1)
						
						aCOLS[nPosG2][Len(aHeader)+1] := .T.
						
						
					Else
					
					
						dbSelectArea('SB1')
						dbSetOrder(1)
						dbSeek(xFilial('SB1')+cCod,.f.)
						
						GDFieldPut("C6_PRODUTO",cCod         ,nPosG1)
						GDFieldPut("C6_DESCRI" ,SB1->B1_DESC ,nPosG1)
						GDFieldPut("C6_UM"     ,SB1->B1_UM   ,nPosG1)
						GDFieldPut("C6_SEGUM"  ,SB1->B1_SEGUM,nPosG1)
						
						GDFieldPut("C6_QUANT"  ,aCols[nPosG1][nPosQTD]+aCols[nPosG2][nPosQTD] ,nPosG1)
						GDFieldPut("C6_PRCVEN" ,aCols[nPosG1][nPosPRC]+aCols[nPosG2][nPosPRC] ,nPosG1)
						GDFieldPut("C6_VALOR"  ,aCols[nPosG1][nPosVAL]+aCols[nPosG2][nPosVAL] ,nPosG1)
						
						aCOLS[nPosG2][Len(aHeader)+1] := .T.
					
					
					EndIf
				
				
				    //depois de fazer a primeira passada se fizer guindaste devo zerar
					lEhGuin   := .F.
					cCodGuin1 := ''
					cCodGuin2 := ''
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
