//{IX} ===========================================
//{IX} 000013 = User Function MT100TOK()
//{IX} ===========================================
#include "PROTHEUS.CH"
#include 'rwmake.ch'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "RPTDEF.CH"  	
#INCLUDE "FWPrintSetup.ch"

#define  CRLF    (chr(13)+chr(10))
#define  CLR_BLACK
#define  CLR_WHITE
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ºPrograma  ³PE_Mt100TOk ºAutor ³Microsiga           º Data ³  05/11/13  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³PE para validação do Documento de Entrada                   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ MP 11                                                      º±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MT100TOK()         

   Local lRet  := .t.
   Local aArea  := GetArea()
   Local aAreaSF4 := SF4->(GetArea())
   Local aAreaSA2 := SA2->(GetArea())
   Local aAreaSC2 := SC2->(GetArea())
   Local aAreaSG1 := SG1->(GetArea())
   Local aAreaSG2 := SG2->(GetArea())
   Local aAreaSB1 := SB1->(GetArea())
   Local nPosCod := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_COD' } )
   Local nPosLocal := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_LOCAL' } )
   Local nPosQuant := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_QUANT' } )
   Local nPosCF := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_CF' } )
   Local nPosTES := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_TES' } )
   Local nPosOP := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_OP' } )
   Local nPosOPER := aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_OP_OPER' } )
   Local cOPBN  := ''
   Local cOPReq := ''
   Local cQrySG2 := ''
   Local cQrySH6 := ''
   Local nQtdReq := 0
   Local aQtdReq := {}
   Local cQuery      
   Local FilD4:=xFilial("SD4")  
   Local oBrush1 := TBrush():New( , CLR_BLACK)
   Local oBrush2 := TBrush():New( , CLR_WHITE) 
   Local nOP := 0
   Local nOpNAp := 0
   Local cObrig := 0
   
   SetPrvt("oDlg1","oSay1","oBtn1","oBtn2","oLBox1")
   //Preciso testar se é uma NF de Retorno de Beneficamento.
   
   For i := 1 to Len( aCols )
      If !aCols[ i, Len( aHeader )+1 ]
         //Tarasconi em 17.02.2014 - tratamento para apagar a OP para nao gerar requisicao automática RE5
         SB1->( dbSetOrder( 1 ) )
         SB1->( dbSeek( xFilial( 'SB1' ) + aCols[i][nPosCod], .f. ) )
         If SB1->B1_TIPO <> 'BN' .and. !Empty(aCols[i][nPosOP])
            aCols[i][nPosOP] := Space(Len(SD1->D1_OP))
         EndIf
         //Tarasconi em 31.07.2014 - tratamento para validar tipo BN
         If SB1->B1_TIPO == 'BN' .and. Empty(aCols[i][nPosOP])
            ApMsgStop( 'Produto Tipo BN sem OP. É necessário ter OP para produtos tipo BN!', cCadastro )
            lRet := .f.
         EndIf
         If Alltrim(aCols[i][nPosCF]) $ "1902/2902/1925/2925" //Se for retorno de Beneficiamento, devemos trocar o local padrão para o do fornecedor.
            SF4->( dbSetOrder( 1 ) )
            SF4->( dbSeek( xFilial( 'SF4' ) + aCols[ i, nPosTES ], .f. ) )
            If SF4->F4_PODER3 <> 'D'
               ApMsgStop( 'Retorno de Beneficiamento deve ter Poder de Terceiros com Devolução. Verifique a TES !', cCadastro )
               lRet := .f.
            ElseIf SF4->F4_PODER3 == 'D'
               SA2->( dbSetOrder( 1 ) )
               SA2->( dbSeek( xFilial( 'SA2' ) + cA100For + cLoja, .f. ) )
               aCols[i][nPosLocal] := SA2->A2_LOCBN
            EndIf
         Else
            SA2->( dbSetOrder( 1 ) )
            SA2->( dbSeek( xFilial( 'SA2' ) + cA100For + cLoja, .f. ) )
            If aCols[i][nPosLocal] $ SA2->A2_LOCBN
               ApMsgStop( 'Local informado para o produto não pode ser igual ao local de Retorno de Beneficiamento. Verifique o Local !', cCadastro )
               lRet := .f.
            EndIf
         EndIf
         If !Empty(aCols[i][nPosOP]) .and. Alltrim(aCols[i][nPosCF]) $ "1124/2124/1125/2125"
			
            SC2->( dbSetOrder( 1 ) )
            SC2->( dbSeek( xFilial( 'SC2' ) + aCols[ i, nPosOP ], .f. ) )
            If !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)
               //verificar a Q de serviço e bater com a estrutura pois podemos ter NFs parciais de serviço.
               SG1->( dbSetOrder(1) )
               If SG1->( !dbSeek(xFilial('SG1')+SC2->C2_PRODUTO+"BN"+SC2->C2_PRODUTO,.f.) )
                  ApMsgStop( 'Serviço não informado no cadastro de estrutura: BN' + SC2->C2_PRODUTO , cCadastro )
                  lRet := .F.
               EndIf
               //JP Para validar a Operação de Beneficiamento (RECURSO 699) 19/02/21
               if !Empty(aCols[i][nPosOPER])
			         beginSql alias 'TMPSG2'

				      select G2_OPERAC

				      from %table:SG2% SG2

				      where G2_FILIAL = %xFilial:SG2%
				      and G2_CODIGO = %exp:SC2->C2_ROTEIRO%
                  and G2_PRODUTO = %exp:SC2->C2_PRODUTO%
                  and G2_RECURSO = %exp:'699'%
				      and SG2.%notdel%
			         endSql

			         aQuery := getLastQuery()
			         cQuery := aQuery[2]

			         dbSelectArea('TMPSG2')
                  
                  if aCols[i][nPosOPER] <> TMPSG2->G2_OPERAC
                     ApMsgStop( 'Operação informada não é válida ' + aCols[i][nPosOPER] , +'Correta '+TMPSG2->G2_OPERAC )
                     lRet := .F.


			         endif

			         dbSelectArea('TMPSG2')
			         dbCloseArea()
               endif
               //tarasconi em 03.07.2014 - tratamento para o seguinte caso:    a fazer no futuro, quando a base teste estiver OK
               //ao lançar a NF de beneficiamento, ele vai lanar o apontamento da OP
               //ao lançar os itens ele pegou 1 quantidade de cada PC, com isso a rotina valida linha a linha, nao dando incosistencia
               //If ( aCols[ i, nPosQuant ] > SC2->C2_QUANT )
               //Soma Q do mesmo produto
               nQSoma := 0
               For xx := 1 to Len(aCols)
                  If !aCols[ xx, Len( aHeader )+1 ]
                     // alterado por Luciano Correa em 12/08/14...
                     //If aCols[ i, nPosCod ] == aCols[ xx, nPosCod ]
                     If aCols[ i, nPosCod ] == aCols[ xx, nPosCod ] .and. aCols[ i, nPosOP ] == aCols[ xx, nPosOP ]
                        nQSoma += aCols[ xx, nPosQuant ]
                     EndIf
                  EndIf
               Next xx
               //If ( aCols[ i, nPosQuant ] > SC2->C2_QUANT )
               If ( nQSoma > SC2->C2_QUANT )
                  //ApMsgStop( 'OP: ' +aCols[ i, nPosOP ] + ' Quantidade digitada maior que a OP! Componente: ' + Alltrim(TB1->D4_COD) + ' / Armazem: ' + TB1->D4_LOCAL + ' / Quantidade Req: ' + AllTrim( Transform(nQtdReq, "@E 999,999.99") ) + ' / Empenho OPs: ' + AllTrim( Transform(TB1->D4_QUANT, "@E 999,999.99")), cCadastro )
                  ApMsgStop( 'OP: ' +aCols[ i, nPosOP ] + ' Quantidade digitada maior que o saldo da OP!', cCadastro )
                  lRet := .F.
               EndIf
            EndIf

			//nPosOPER
			cQrySG2 := "Select G2_OPERAC, G2_RECURSO, G2_OBRIG "+ CRLF
			cQrySG2 += " FROM " + RetSqlName('SG2') + ' SG2 ' + CRLF
			cQrySG2 += " WHERE "+ CRLF
			cQrySG2 += " G2_FILIAL = '" + xFilial('SG2') + "'" + CRLF
			cQrySG2 += " 	AND G2_CODIGO = '" + SC2->C2_ROTEIRO + "'" + CRLF
			cQrySG2 += " 	AND G2_PRODUTO = '"+SC2->C2_PRODUTO+"'" + CRLF 
			cQrySG2 += " 	AND G2_OPERAC < '"+aCols[ i, nPosOPER ]+"'" + CRLF  
			cQrySG2 += "	AND D_E_L_E_T_ = ''" + CRLF 
            //MemoWrite("C:\leef\sg2_"+cValTochar(i)+".txt", cQrySG2)  
			cQrySG2 := ChangeQuery(cQrySG2)
			
			If Select('T_SG2') > 0 
				dbSelectArea('T_SG2') 
				dbCloseArea() 
			EndIf 
			
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQrySG2), 'T_SG2', .F., .F.) 
			
			dbSelectArea("T_SG2")
			//dbGoTop()
			while !T_SG2->(EOF())
				
				if T_SG2->G2_OBRIG == 'S'

					cQrySH6 := "Select COUNT(R_E_C_N_O_) CONT "+ CRLF
					cQrySH6 += " FROM " + RetSqlName('SH6') + ' SH6 ' + CRLF
					cQrySH6 += " WHERE "+ CRLF
					cQrySH6 += " H6_FILIAL = '" + xFilial('SH6') + "'" + CRLF
					cQrySH6 += " 	AND H6_OP = '" + aCols[ i, nPosOP ] + "'" + CRLF 
					cQrySH6 += " 	AND H6_OPERAC = '"+T_SG2->G2_OPERAC+"'" + CRLF 
					cQrySH6 += "	AND D_E_L_E_T_ = ''" + CRLF 
					
					//MemoWrite("C:\leef\sh6_"+T_SG2->G2_OPERAC+".txt", cQrySH6)  
					cQrySH6 := ChangeQuery(cQrySH6)
					
					If Select('T_SH6') > 0 
						dbSelectArea('T_SH6') 
						dbCloseArea() 
					EndIf 
					
					dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQrySH6), 'T_SH6', .F., .F.) 
					
					If T_SH6->CONT == 0 .and. T_SG2->G2_OPERAC <> '01'
						
							//ApMsgStop( 'Não é possível incluir o Doc pois a Ordem de produção possui operações anteriores obrigatórias não apontadadas.' , cCadastro )
							ApMsgStop( 'Não é possível incluir o Doc pois a Ordem de produção possui operações anteriores não apontadadas.' , cCadastro )
							lRet := .F.
					EndIf
					nOP++
				EndIf
				T_SG2->(DbSkip())
			EndDo
			T_SG2->(dbCloseArea())
        EndIf
      EndIf
   Next i
   //Se for OP BN, então devo consistir se o saldo no armazem do fornecedor atende o apontamento de uma OP BN.
   For i := 1 to Len( aCols )
      If !aCols[ i, Len( aHeader )+1 ]
         // alterado por Luciano Correa em 31/01/2014, o teste deve ser o mesmo utilizado no PE_MT100AGR
         If !Empty(aCols[i][nPosOP]) .and. Alltrim(aCols[i][nPosCF]) $ "1124/2124/1125/2125"
            SC2->( dbSetOrder( 1 ) )
            SC2->( dbSeek( xFilial( 'SC2' ) + aCols[ i, nPosOP ], .f. ) )
            If !Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)
               cQuery := " SELECT D4_FILIAL, D4_COD, D4_LOCAL, SUM(D4_QUANT) D4_QUANT, count(*) NREGS" + CRLF
               cQuery += " FROM  " + RetSqlName("SD4") + " SD4"    + CRLF
               cQuery += " WHERE  SD4.D4_FILIAL = '"+ xFilial("SD4") +"'"  + CRLF
               cQuery += "  AND SD4.D4_OP  = '" +  aCols[ i, nPosOP ]  + "'" + CRLF
               cQuery += "  AND SD4.D4_COD not like 'MOD%'"    + CRLF
               cQuery += "  AND SD4.D4_QUANT  > 0"      + CRLF
               cQuery += "  AND SD4.D_E_L_E_T_  <> '*'"     + CRLF
               cQuery += " GROUP BY D4_FILIAL, D4_COD, D4_LOCAL"   + CRLF
               dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TB1", .F., .T.)
               //TCSetField("TB1","D4_DTVALID","D",8,0)
               While TB1->(!EOF())
                  // calcula a quantidade proporcional a ser requisitada...
                  //nQtdReq	:= TB1->D4_QUANT / SC2->C2_QUANT *  aCols[ i, nPosQuant ]   //nQSoma JP 17/02/2021
						nQtdReq	:= (TB1->D4_QUANT / (SC2->C2_QUANT-SC2->C2_QUJE)) *  aCols[ i, nPosQuant ]   // JP 17/02/2021 alterado o calulo estava calculando a menor
						//Alert("Req = "+str(nQtdReq,2))
                  // original: nQtdReq := TB1->D4_QUANT / SC2->C2_QUANT * aCols[ i, nPosQuant ]
                  If Empty( aQtdReq ) .or. ( nPos := aScan( aQtdReq, { | x | x[ 1 ] == TB1->D4_COD .and. x[ 2 ] == TB1->D4_LOCAL } ) ) <= 0
                     aAdd( aQtdReq, { TB1->D4_COD, TB1->D4_LOCAL, nQtdReq } )
                  Else
                     aQtdReq[ nPos, 3 ] += nQtdReq
                  EndIf
                  TB1->( dbSkip() )
               End
               If Empty( aQtdReq )
                  MsgStop( "Não existem empenhos para a OP  " + aCols[i][nPosOP] ,"ATENCAO!" )
                  lRet := .f.
               EndIf
               TB1->( dbCloseArea() )
               // relaciona OPs...
               If At( aCols[ i, nPosOP ], cOPBN ) == 0
                  cOPBN += aCols[ i, nPosOP ] + "/"
               EndIf
            EndIf
         EndIf
      EndIf
   Next i
   For i := 1 to Len( aQtdReq )
      dbselectarea("SB2")
      dbSetOrder( 1 )
      dbSeek( xFilial( 'SB2' ) + aQtdReq[ i, 1 ] + aQtdReq[ i, 2 ], .f. )
      If ( round(SB2->B2_QATU - SB2->B2_QACLASS - SB2->B2_RESERVA,2) < round(aQtdReq[ i, 3 ],2) )
         cOPReq := ''
         cQuery := "select distinct D4_OP" + CRLF
         cQuery += " from " + RetSqlName("SD4") + " SD4" + CRLF
         cQuery += " where D4_FILIAL = '" + xFilial("SD4") + "'" + CRLF
         cQuery += " and D4_OP in " + FormatIn( Alltrim( cOPBN ) , '/' ) + CRLF
         cQuery += " and D4_COD = '" + aQtdReq[ i, 1 ] + "'" + CRLF
         cQuery += " and D4_LOCAL = '" + aQtdReq[ i, 2 ] + "'" + CRLF
         cQuery += " and D4_QUANT > 0" + CRLF
         cQuery += " and SD4.D_E_L_E_T_ = ' '" + CRLF
         dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TB1", .F., .T.)
         While TB1->(!EOF())
            cOPReq += '/' + AllTrim( TB1->D4_OP )
            TB1->( dbSkip() )
         End
         TB1->( dbCloseArea() )
         ApMsgStop( 'Saldo em estoque insuficiente para atender uma das seguintes OPs: ' + SubStr( cOPReq, 2 ) + ' / Componente: ' + Alltrim( aQtdReq[ i, 1 ] ) + ' / Armazem: ' + aQtdReq[ i, 2 ] + ' / Quantidade Est: ' + AllTrim( Transform(SB2->(B2_QATU-B2_QACLASS-B2_RESERVA), "@E 999,999.99") ) + ' / Quantidade Req: ' + AllTrim( Transform(aQtdReq[ i, 3 ], "@E 999,999.99")), cCadastro )
         lRet := .F.
      EndIf
   Next i
   // ========================================================================
   // Leef Tecnologia - Paulo Machado - 09/10/18   
   // Chamado 34404 - Angelica
   // Validacao realizada quando clicar no botao OK, na Inclusao do documento de entrada
   // cVerifica se o item tem faz parte de estrutura, e fazendo, se o saldo sera suficiente para atender empenho
   // caso nao for, impede inclusao da NF.
   // =========================================================================
   errlf:={}
   if lRet  
      nPosOP:=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_OP' })
      for e:=1 to len(acols) 
         if !empty(aCols[e][nPosOp])
            dbselectarea("SD4")
            dbsetorder(2) // filial+op
            dbseek(filD4+acols[e][nPosOp])
            do while !eof() .and. filD4+acols[e][nPosOp]==sd4->d4_filial+sd4->d4_op
               dbselectarea("SB2")
               dbsetorder(1)  // filial+cod+local
               dbseek(sd4->d4_filial+sd4->d4_cod+sd4->d4_local)
               if found()
                  if (sd4->d4_quant>sb2->b2_qatu)
                     aadd(errlf, sd4->d4_cod+" / "+sd4->d4_local+" Req: "+str(sd4->d4_quant,10,2)+" Disp: "+str(sb2->b2_qatu,10,2))
                  endif   
               endif           
               dbselectarea("SD4")
               dbskip()
            enddo
         endif
      next
   endif         
   if len(errlf)>0
      oDlg1 := MSDialog():New( 092,232,486,784,"Saldo Insuficiente",,,.F.,,,,,,.T.,,,.T. )
      oSay1 := TSay():New( 012,016,{||"Verifique os saldo dos seguintes produtos antes de confirmar a nota :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,248,008)
      oBtn1 := TButton():New( 172,064,"OK Prosseguir",oDlg1,{||lRet:=.t., oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
      oBtn2 := TButton():New( 172,160,"Interromper"  ,oDlg1,{||lRet:=.f., oDlg1:End()} ,037,012,,,,.T.,,"",,,,.F. )
      oLBox1:= TListBox():New( 020,004,,,260,148,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
      for e:=1 to len(errlf)
         oLBox1:Add(errlf[e])                    
      next
      oDlg1:Activate(,,,.T.)
   endif
   // Fim Leef - 09/10/18
   // ========================================================================
   RestArea(aArea)
   RestArea(aAreaSF4)
   RestArea(aAreaSA2)
   RestArea(aAreaSC2)
   RestArea(aAreaSG1)
   RestArea(aAreaSB1)
Return( lRet )
//***********************************************
