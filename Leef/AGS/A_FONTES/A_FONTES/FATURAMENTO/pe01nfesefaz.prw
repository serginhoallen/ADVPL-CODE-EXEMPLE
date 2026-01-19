//{IX} ================================================================================
//{IX} 000022 = User Function PE01NFESEFAZ()
//{IX} ================================================================================
#include 'protheus.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ PE       ³ Autor ³ Jeferson Silva        ³ Data ³20/11/2012³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Ponto de entrada para tratamento dos dados do XML da nota  ³±±
//±±³          ³ fiscal eletronica. Disparado de NFESEFAZ.PRW               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Uso       ³ Especifico para o cliente Argos - Protheus 11              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// Leef Tecnologia - Paulo Machado - 21/06/18
// ajuste do parametro aParam para compatibilidade com NFE 4.0
// para AGS
// ==========================================================================
User Function PE01NFESEFAZ()
   // ===================================================================================================================================== //
   // nfe 3.10   01    02       03       04    05    06        07    08      09       10        11       12                                                    13      14   15
   // aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque                                            , aTotal, aDI, aExp}
   // nfe 4.0    01    02       03       04    05    06        07    08      09       10        11       12       13         14      15      16     17  18     19     20
   // aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol,aNfVinc,aTotal,aDI,aExp, aDetPag, aObsCont}
   // ===================================================================================================================================== //
   Local aArea     := GetArea()
   Local aAreaSF2  := SF2->( GetArea() )
   Local aAreaSD2  := SD2->( GetArea() )
   Local aAreaSF1  := SF1->( GetArea() )
   Local aAreaSD1  := SD1->( GetArea() )
   Local aAreaSF4  := SF4->( GetArea() )
   Local aAreaSE1  := SE1->( GetArea() )
   Local aAreaSB1  := SB1->( GetArea() )
   Local aAreaCD5  := CD5->( GetArea() )
   Local aAreaSC6  := SC6->( GetArea() )
   Local aAreaSC5  := SC5->( GetArea() )
   Local aProd     := PARAMIXB[1]
   Local cMensCli  := PARAMIXB[2]
   Local cMensFis  := PARAMIXB[3]
   Local aDest  := PARAMIXB[4]
   Local aNota     := PARAMIXB[5]
   Local aInfoItem := PARAMIXB[6]
   Local aDupl     := PARAMIXB[7]
   Local aTransp   := PARAMIXB[8]
   Local aEntrega  := PARAMIXB[9]
   Local aRetirada := PARAMIXB[10]
   Local aVeiculo  := PARAMIXB[11]
   Local aReboque  := PARAMIXB[12]
   Local aNfVincRur:= PARAMIXB[13]
   Local aEspVol   := PARAMIXB[14]
   Local aNfVinc  := PARAMIXB[15]
//                                   1   2          3       4     5      6        7      8       9       10        11        12       13         14     15      16    17  18     19       20                                    
// nfesefaz             aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol,aNfVinc,aTotal,aDI,aExp,aDetPag,aObsCont}      21    22   23    
//PADRAO NOVO nfesefaz 	aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol,aNfVinc,aDetPag,aObsCont,aProcRef,aMed,aLote,aTotal,aDI,aExp}
  
	Local aDetPag		:= PARAMIXB[16]
	Local aObsCont    := PARAMIXB[17]
	Local aProcRef    := PARAMIXB[18]
	Local aMed        := PARAMIXB[19]
	Local aLote       := PARAMIXB[20]
   Local aTotal      := PARAMIXB[21]   // 16 
   Local aDI         := PARAMIXB[22]    // 17 
   Local aExp        := PARAMIXB[23]    // 18  

   Local cTipo     := aNota[4]
   Local aTes      := {}
   Local nValII := 0
   Local nValAFRMM := 0
   Local nValPis := 0
   Local nValCof := 0
   If cTipo = '1' // Notas de Saidas
      If !SF2->F2_TIPO $ "DB"
         // alterado por Luciano em 16/04/13, clientes/fornecedores estrangeiros não possuem CNPJ, portanto a posição 1 do array aDest não estará preenchida...
         //SA1->(DbSetOrder(3))
         //SA1->(DbSeek(xFilial("SA1")+aDest[1]))
         SA1->( dbSetOrder( 1 ) )
         SA1->( dbSeek( xFilial( "SA1" ) + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )
         // Concatenar os campos endereço, nº e complemento do cadastro de clientes/fornecedores.
         aDest[3] := SA1->A1_END
         aDest[4] := SA1->A1_NR_END
         aDest[5] := SA1->A1_COMPLEM
         If !Empty(aEntrega)
            aEntrega[2] := SA1->A1_END
            aEntrega[3] := SA1->A1_NR_END
            aEntrega[4] := SA1->A1_COMPLEM
         Endif
         If !Empty(aRetirada)
            aRetirada[2] := SA1->A1_END
            aRetirada[3] := SA1->A1_NR_END
            aRetirada[4] := SA1->A1_COMPLEM
         Endif
      Else
         // alterado por Luciano em 16/04/13, clientes/fornecedores estrangeiros não possuem CNPJ, portanto a posição 1 do array aDest não estará preenchida...
         //SA2->(DbSetOrder(3))
         //SA2->(DbSeek(xFilial("SA2")+aDest[1]))
         SA2->( dbSetOrder( 1 ) )
         SA2->( dbSeek( xFilial( "SA2" ) + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )
         // Concatenar os campos endereço, nº e complemento do cadastro de clientes/fornecedores.
         aDest[3] := SA2->A2_END
         aDest[4] := SA2->A2_NR_END
         aDest[5] := SA2->A2_COMPLEM
         If !Empty(aEntrega)
            aEntrega[2] := SA2->A2_END
            aEntrega[3] := SA2->A2_NR_END
            aEntrega[4] := SA2->A2_COMPLEM
         Endif
         If !Empty(aRetirada)
            aRetirada[2] := SA2->A2_END
            aRetirada[3] := SA2->A2_NR_END
            aRetirada[4] := SA2->A2_COMPLEM
         Endif
      EndIf
      SC6->(dbSetOrder(4))
      SC6->(MsSeek(xFilial("SC6")+SF2->F2_DOC+SF2->F2_SERIE))
      
//      SC5->(dbSetOrder(1))
//      SC5->(MsSeek(xFilial("SC5")+SC6->C6_NUM))
//      cMensCli += " Pedido: "+SC5->C5_NUM
      
      //tarasconi em 30.12.2013 - adição mensagem código SUFRAMA DO CLIENTE
      If !Empty(aDest[15])
         cMensCli += " Numero SUFRAMA: " + aDest[15]
      EndIf
      // Acrescentar nas observações da NF de remessa em garantia (saída), o numero da OS
      PEDC6:=""
      For nK:=1 to Len(aInfoItem)
         // Acrescentar nas observações Nº de Série dos Guindastes
         dbSelectArea("SC6")
         dbSetOrder(1)
         dbSeek(xFilial("SC6")+aInfoItem[nK,1]+aInfoItem[nK,2])
         If !Empty(SC6->C6_NSGUI)
            cMensCli += " Nº de Série do Guindaste: "+Alltrim(SC6->C6_NSGUI)
         Endif
         // Acrescentar nas observações mensagens fiscais o codigo da ONU (B1_MSGONU)
         if  SC6->C6_NUM$PEDC6
         else
            PEDC6+=";"+SC6->C6_NUM
         	SC5->(dbSetOrder(1))
         	SC5->(MsSeek(xFilial("SC5")+SC6->C6_NUM))
         	cMensCli += " Pedido: "+SC5->C5_NUM+" "
         	If !Empty(SC5->C5_NUMOS)
         		cMensCli += " OS: "+SC5->C5_NUMOS
         	Endif
         	//Acrescentar nas observações dados do arrendatário em operações de Leasing (informações de Nome e CNPJ)
         	If !Empty(SC5->C5_CLIARRE)
         		cMenscli += " Arrendatário: " + Posicione("SA1",1,xFilial("SA1")+SC5->C5_CLIARRE+SC5->C5_LJARRE,"Alltrim(A1_NOME)")
         		cMenscli += " CNPJ Arrend.: " + Posicione("SA1",1,xFilial("SA1")+SC5->C5_CLIARRE+SC5->C5_LJARRE,"Alltrim(A1_CGC)")
         	Endif
         	// Acrescentar nas observações campo específico de observação do Pedido de Venda
         	cMensCli += " "
         	cObs1  := SC5->C5_OBSERV1
         	_nLinhas:= MlCount(cObs1,100)
         	For _nX := 1 To _nLinhas
         		cMensCli += Alltrim(MemoLine(cObs1,100,_nX)) + ' '
         	Next _nX
         endif
         dbSelectArea("SB1")
         dbSetOrder(1)
         dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
         If !Empty(SB1->B1_MSGONU)
            cMensFis += " Cod ONU: "+Formula(B1_MSGONU)
         Endif
         dbSelectArea("SF4")
         dbSetOrder(1)
         dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
         // Acrescentar nas observações mensagens fiscais (F4_MSGFIS1 F4_MSGFIS2)
         dbSelectArea("SF4")
         dbSetOrder(1)
         dbSeek(xFilial("SF4")+SC6->C6_TES)
         IF aScan(aTes,F4_MSGFIS1) == 0.And.!Empty(F4_MSGFIS1)
            Aadd(aTes,F4_MSGFIS1)
            cMensFis += "  " + Formula(F4_MSGFIS1)
         End
         IF aScan(aTes,F4_MSGFIS2) == 0.And.!Empty(F4_MSGFIS2)
            Aadd(aTes,F4_MSGFIS2)
            cMensFis += "  " + Formula(F4_MSGFIS2)
         End
      Next
      /*########################### BLOCO PARA ALIMENTAR A OBS PEDIDO DE COMPRA BN #####################*/
      /*POR ASSIS em 26/03/21 */
      aAreGER := GetArea()
   	cQuery := ""
      cQuery := "SELECT C7_FILIAL, C7_NUM FROM " + RetSQLName('SC7') + " SC7" 
      cQuery += " WHERE 	SC7.C7_FILIAL  = '" + xFilial('SC7') + "' AND"
	   cQuery += "     	SC7.C7_NFENVBN = '" + SF2->F2_DOC  + "' AND "
	   cQuery += "         SC7.C7_SRENVBN = '" + SF2->F2_SERIE + "' AND " 
      cQuery += "  		SC7.D_E_L_E_T_ <> '*'"
      cQuery := ChangeQuery(cQuery)
	   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "C7TMP", .F., .T.) 
      dbSelectArea("C7TMP")
   	C7TMP->(dbGoTop())
 	   cPedsComp := ""
	   aPedCom   := {} 
	   cPedCompra := ""
	   While !(C7TMP->(EOF()))
		   if aSCAN(aPedCom,C7TMP->C7_NUM ) == 0
		      AADD( aPedCom , C7TMP->C7_NUM )
		   endif   
		   C7TMP->(DbSkip())
	   EndDo
	   C7TMP->(dbCloseArea())
	   RestArea(aAreGER)
	   for npc:= 1 to Len(aPedCom) 
		   cPedsComp := cPedsComp + aPedCom[npc] 
		   if npc < Len(aPedCom)
			   cPedsComp := cPedsComp + ", "
		   endif
	   next
      if len(cPedsComp) > 0
	      cPedCompra := "Pedido(s) de compra: " + cPedsComp
         cMenscli += cPedCompra
      endif
      /*################################################################################################*/
      nAuxValFINAME := 0
      nAuxValDupl   := 0
      lTemFINAME    :=.F.
      cAuxNatFINAME := GetMV("ES_NATFINA")
      For nK:=1 to Len(aDupl)
         dbSelectArea("SE1")
         dbSetOrder(1)
         dbSeek(xFilial("SE1")+aDupl[nk,1])
         If Alltrim(SE1->E1_NATUREZ) $ Alltrim(cAuxNatFINAME)
            nAuxValFINAME += IIF(SE1->E1_VLRREAL > 0,SE1->E1_VLRREAL,SE1->E1_VLCRUZ)
            lTemFINAME := .T.
         Else
            nAuxValDupl   += IIF(SE1->E1_VLRREAL > 0,SE1->E1_VLRREAL,SE1->E1_VLCRUZ)
         Endif
      Next
      IF lTemFINAME
         aDupl := {}
         If !Empty( nAuxValDupl ) // verifica, pois pode ser 100% finame...
            aadd(aDupl,{aNota[2],aNota[3],nAuxValDupl})
         EndIf
         aadd(aDupl,{aNota[2],aNota[3],nAuxValFINAME})
      Endif
      nValPrint := 0
      nValNPrint := 0
      nDupNPrint := 0
      For nK:=1 to Len(aDupl)
         If nK <= 9
            nValPrint += aDupl[ nK, 3 ]
         Else
            nValNPrint += aDupl[ nK, 3 ]
            nDupNPrint ++
         EndIf
      Next nK
      If nValNPrint > 0
         cMenscli += " ** Além das duplicatas apresentadas existem outras " + AllTrim( Str( nDupNPrint, 0 ) ) + " que totalizam R$ " + AllTrim( Transform( nValNPrint, '@E 999,999,999.99' ) ) + ' **'
      EndIf
      //tarasconi em 06.05.2014 - tratamento para envio do codigo do cliente ao lado da descricao do item atraves do SA7
      SA1->( dbSetOrder( 1 ) )
      SA1->( dbSeek( xFilial( "SA1" ) + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )
      If SA1->A1_CODDAN == 'S'
         For ll:= 1 to Len(aProd)
            //--A7_FILIAL + A7_CLIENTE + A7_LOJA + A7_PRODUTO
            SA7->(dbSetOrder(1))
            If SA7->(MsSeek( xFilial("SA7") + SF2->F2_CLIENTE + SF2->F2_LOJA + aProd[ll][2] )) .and. !empty(SA7->A7_CODCLI)
               aProd[ll][4]  := Alltrim(aProd[ll][4]) + ' (' + Alltrim(SA7->A7_CODCLI) + ')'
            EndIf
         Next ll
      EndIf
   Else  // Notas de Entrada
      If !SF1->F1_TIPO $ "DB"
         SA2->( dbSetOrder( 1 ) )
         SA2->( dbSeek( xFilial( "SA2" ) + SF1->F1_FORNECE + SF1->F1_LOJA, .f. ) )
         // Concatenar os campos endereço, nº e complemento do cadastro de clientes/fornecedores.
         aDest[3] := SA2->A2_END
         aDest[4] := SA2->A2_NR_END
         aDest[5] := SA2->A2_COMPLEM
         If !Empty(aEntrega)
            aEntrega[2] := SA2->A2_END
            aEntrega[3] := SA2->A2_NR_END
            aEntrega[4] := SA2->A2_COMPLEM
         Endif
         If !Empty(aRetirada)
            aRetirada[2] := SA2->A2_END
            aRetirada[3] := SA2->A2_NR_END
            aRetirada[4] := SA2->A2_COMPLEM
         Endif
      Else
         // alterado por Luciano em 16/04/13, clientes/fornecedores estrangeiros não possuem CNPJ, portanto a posição 1 do array aDest não estará preenchida...
         //SA1->(DbSetOrder(3))
         //SA1->(DbSeek(xFilial("SA1")+aDest[1]))
         SA1->( dbSetOrder( 1 ) )
         SA1->( dbSeek( xFilial( "SA1" ) + SF1->F1_FORNECE + SF1->F1_LOJA, .f. ) )
         // Concatenar os campos endereço, nº e complemento do cadastro de clientes/fornecedores.
         aDest[3] := SA1->A1_END
         aDest[4] := SA1->A1_NR_END
         aDest[5] := SA1->A1_COMPLEM
         If !Empty(aEntrega)
            aEntrega[2] := SA1->A1_END
            aEntrega[3] := SA1->A1_NR_END
            aEntrega[4] := SA1->A1_COMPLEM
         Endif
         If !Empty(aRetirada)
            aRetirada[2] := SA1->A1_END
            aRetirada[3] := SA1->A1_NR_END
            aRetirada[4] := SA1->A1_COMPLEM
         Endif
      EndIf
      If Len(aDi) > 0 .and. Len(aDi[ 1 ]) > 0 .and. !Empty(aDi[1,4,3])
         cMensCli += ' Numero DI: '+aDi[1,4,3]+'  Data DI: '+Dtoc(aDi[1,5,3])
         cMensCli += '  Local Desembaraco: '+Alltrim(aDi[1,6,3])+' - '+aDi[1,7,3]+'  Data Desembaraco: '+Dtoc(aDi[1,8,3])
         // inserido por Luciano Correa em 04/01/13 para somar valor do II de todos os itens...
         For nK := 1 to Len( aDI )
            nValII  += aDI[ nK, 19, 3 ]
            nValAFRMM += aDI[ nK, 37, 3 ]
         Next nK
         // inserido por Luciano Correa em 08/06/15...
         aVTrans  := RetSx3Box( Posicione( 'SX3', 2, 'CD5_VTRANS', 'X3CBox()' ),,, 1 )
         aInterm  := RetSx3Box( Posicione( 'SX3', 2, 'CD5_INTERM', 'X3CBox()' ),,, 1 )
         cMensCli += '  Via Transporte: '+Alltrim(aVTrans[ aScan( aVTrans, { |x| x[ 2 ] == Alltrim(aDi[1,36,3]) } ), 3 ])
         If nValAFRMM > 0
            cMensCli += '  Valor do AFRMM: R$ '+AllTrim(Transform(nValAFRMM,"@e 999,999,999,999.99"))+' '
         EndIf
         cMensCli += '  Forma Import: '+Alltrim(aInterm[ aScan( aInterm, { |x| x[ 2 ] == aDi[1,38,3] } ), 3 ])
         cMensCli += '  Valor do II: R$ '+AllTrim(Transform(nValII,"@e 9,999,999,999,999.99"))+' '
         // inserido por Luciano Corrêa em 04/01/13 para imprimir valores de Pis e Cofins....
         CD5->( dbSetOrder( 4 ) ) // CD5_FILIAL+CD5_DOC+CD5_SERIE+CD5_FORNEC+CD5_LOJA+CD5_ITEM
         CD5->( dbSeek( SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA, .f. ) )
         While CD5->( !Eof() ) .and. CD5->CD5_FILIAL == SF1->F1_FILIAL ;
            .and. CD5->CD5_DOC == SF1->F1_DOC ;
            .and. CD5->CD5_SERIE == SF1->F1_SERIE ;
            .and. CD5->CD5_FORNEC == SF1->F1_FORNECE ;
            .and. CD5->CD5_LOJA == SF1->F1_LOJA
            nValPis += CD5->CD5_VLPIS
            nValCof += CD5->CD5_VLCOF
            CD5->( dbSkip() )
         End
         If !Empty( nValPis )
            cMensCli += '  Valor do PIS: R$ '+AllTrim(Transform(nValPis,"@e 9,999,999,999,999.99"))+' '
         EndIf
         If !Empty( nValCof )
            cMensCli += '  Valor do COFINS: R$ '+AllTrim(Transform(nValCof,"@e 9,999,999,999,999.99"))+' '
         EndIf
      EndIf
   Endif
   // atualiza dados para o NFESEFAZ
   PARAMIXB[1]  := aProd
   PARAMIXB[2]  := cMensCli
   PARAMIXB[3]  := cMensFis
   PARAMIXB[4]  := aDest
   PARAMIXB[5]  := aNota
   PARAMIXB[6]  := aInfoItem
   PARAMIXB[7]  := aDupl
   PARAMIXB[8]  := aTransp
   PARAMIXB[9]  := aEntrega
   PARAMIXB[10] := aRetirada
   PARAMIXB[11] := aVeiculo
   PARAMIXB[12] := aReboque
   PARAMIXB[13] :=aNfVincRur
   PARAMIXB[14] :=aEspVol
   PARAMIXB[15] :=aNfVinc
	PARAMIXB[16] :=aDetPag	
   PARAMIXB[17] := aObsCont    
	PARAMIXB[18] := aProcRef
	PARAMIXB[19] := aMed
	PARAMIXB[20] :=aLote
   PARAMIXB[21] :=aTotal
   PARAMIXB[22] :=aDI
   PARAMIXB[23] :=aExp
   RestArea( aAreaSC6 )
   RestArea( aAreaSC5 )
   RestArea( aAreaSF2 )
   RestArea( aAreaSD2 )
   RestArea( aAreaSF1 )
   RestArea( aAreaSD1 )
   RestArea( aAreaSF4 )
   RestArea( aAreaSE1 )
   RestArea( aAreaSB1 )
   RestArea( aAreaCD5 )
   RestArea( aArea )
Return( PARAMIXB )
