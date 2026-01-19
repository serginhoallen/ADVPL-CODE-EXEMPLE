#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: SF2520E      || Autor: Luciano Corrêa        || Data: 30/12/13  ||
||-------------------------------------------------------------------------||
|| Descrição: PE na Exclusão de Documento de Saída                         ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function SF2520E()

Local aArea		:= GetArea()
Local cQuery

// verifica se tem RA pendente para ajustar o fluxo de caixa por natureza....

// identifica a primeira parcela da NF...
SE1->( dbSetOrder( 1 ) )	// E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

lFound	:= .f.

If SE1->( dbSeek( xFilial( 'SE1' ) + SF2->F2_PREFIXO + SF2->F2_DUPL + '01' + 'NF', .f. ) )
	
	lFound	:= .t.
Else
	If SE1->( dbSeek( xFilial( 'SE1' ) + SF2->F2_PREFIXO + SF2->F2_DUPL + Space( 2 ) + 'NF', .f. ) )
		
		lFound	:= .t.
	EndIf
EndIf

If lFound
	
	SD2->( dbSetOrder( 3 ) )
	SD2->( dbSeek( SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA, .f. ) )
	
	// verifica se teve RA vinculado ao pedido utilizado...
	cQuery	:= "select SE5.R_E_C_N_O_ RECSE5"
	cQuery	+= " from " + RetSqlName( 'FIE' ) + " FIE," + RetSqlName( 'SE5' ) + " SE5"
	cQuery	+= " where FIE_FILIAL = '" + xFilial( 'FIE' ) + "'"
	cQuery	+= " and FIE_CART = 'R'"
	cQuery	+= " and FIE_PEDIDO = '" + SD2->D2_PEDIDO + "'"		// considera que há somente 1 pedido na NF...
	cQuery	+= " and FIE.D_E_L_E_T_ = ' '"
	cQuery	+= " and E5_FILIAL = '" + xFilial( 'SE5' ) + "'"
	cQuery	+= " and E5_PREFIXO = FIE_PREFIX"
	cQuery	+= " and E5_NUMERO = FIE_NUM"
	cQuery	+= " and E5_PARCELA = FIE_PARCEL"
	cQuery	+= " and E5_TIPO = FIE_TIPO"
	cQuery	+= " and E5_CLIFOR = FIE_CLIENT"
	cQuery	+= " and E5_LOJA = FIE_LOJA"
	cQuery	+= " and E5_MOTBX = 'CMP'"		// quando há RA vinculado, a compensação é realizada automaticamente...
	cQuery	+= " and SE5.D_E_L_E_T_ = ' '"
	
	dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'SE5TMP', .f., .t. )
	
	TCSetField( 'SE5TMP', 'RECSE5', 'N', 9, 0 )
	
	While SE5TMP->( !Eof() )
		
		SE5->( dbGoTo( SE5TMP->RECSE5 ) )
		
		If Left( SE5->E5_DOCUMEN, 17 ) == SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
			
			// abate a natureza e vencimento atuais no fluxo de caixa por natureza....
			FIV->( dbSetOrder( 1 ) )	// FIV_FILIAL+FIV_NATUR+FIV_MOEDA+FIV_TPSALD+FIV_CARTEI+DTOS(FIV_DATA)
			If FIV->( dbSeek( xFilial( 'FIV' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( SE1->E1_VENCREA ), .f. ) )
				
				FIV->( RecLock( 'FIV', .f. ) )
				FIV->FIV_VALOR	+= SE5->E5_VALOR
				FIV->( MsUnlock() )
			EndIf
			
			FIW->( dbSetOrder( 1 ) )	// FIW_FILIAL+FIW_NATUR+FIW_MOEDA+FIW_TPSALD+FIW_CARTEI+DTOS(FIW_DATA)
			If FIW->( dbSeek( xFilial( 'FIW' ) + SE1->E1_NATUREZ + StrZero( SE1->E1_MOEDA, 2 ) + '2' + 'R' + DtoS( LastDay( SE1->E1_VENCREA ) ), .f. ) )
				
				FIW->( RecLock( 'FIW', .f. ) )
				FIW->FIW_VALOR	+= SE5->E5_VALOR
				FIW->( MsUnlock() )
			EndIf
		EndIf
		
		SE5TMP->( dbSkip() )
		
	End
	
	SE5TMP->( dbCloseArea() )
	
End

RestArea( aArea )

Return
