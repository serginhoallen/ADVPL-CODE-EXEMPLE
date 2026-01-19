#include "protheus.ch"
#include "rwmake.ch"
#include "topconn.ch"
#include "TOTVS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GPER040  ³ Autor ³ Fábio Gomes           ³ Data ³24/01/2011³±±
±±³          ³          ³ Ajuste³ Marllon Figueiredo    ³ Data ³05/08/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ IMPRESSAO DE CONTRA-CHEQUE COM ESPELHO DE PONTO            ³±±
±±³          ³ Modelo grafico                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GPER040()

	Local   _aSays	   := {}
	Local   _aButtons  := {}
	Local   _cCadastro := OemtoAnsi("Impressão de Demonstrativo de Pagamento")
	Local   _cPerg     := 'IPS064'

	// Ajuste das perguntas no SX1 //
	AjustaSX1( _cPerg )
	Pergunte( _cPerg, .F. )
	
	AADD( _aSays,OemToAnsi("Esta rotina tem por finalidade efetuar a impressão do demonstrativo de paga-") )
	AADD( _aSays,OemToAnsi("mento de salários, com espelho de ponto. Verifique os parâmetros antes de   ") )
	AADD( _aSays,OemToAnsi("gerar o relatório! Imprime folha, adiantamento, 13o salário e extras.       ") )
	
	AADD( _aButtons, { 5, .T., { || Pergunte( _cPerg, .T. ) } } )
	AADD( _aButtons, { 1, .T., { |o| Processa( { || PrepRel() }, "Impressão de Demonstrativo de Pagamento", "Preparando dados..." ) } } )
	AADD( _aButtons, { 2, .T., { |o| FechaBatch() } } )
	
	FormBatch( _cCadastro, _aSays, _aButtons )

Return Nil

Static Function PrepRel()

	Local lPrimVez     := .T.
	Local cAcessaSRA   := &("{ || " + ChkRH("GPER030","SRA","2") + "}")
	Local cNroHoras    := &("{ || If( TMPGPE->QTDSEM > 0, TMPGPE->QTDSEM, TMPGPE->HORAS ) }")
	Local cFilialAnt   := "  "

	Private oPrint
	Private lPrint     := .F.
	Private cMesAnoRef := StrZero( Month( mv_par01 ), 2 ) + StrZero( Year( mv_par01 ), 4 )
	Private cMesArqRef := Iif( mv_par02 == 4, "13" + Right( cMesAnoRef, 4 ), cMesAnoRef )
	Private Desc_msg1  := Space(01)
	Private Desc_Fil   := Desc_End := Desc_cc := Desc_func := Desc_Comp := Desc_Est := Desc_Cid := ""
	Private aLanca     := {}
	Private aProve     := {}
	Private aDesco     := {}
	Private aBases     := {}
	Private aInfo      := {}
	Private aCodFol    := {}
	Private TOTVENC    := TOTDESC := 0	
	Private cPaponta   := GetMv("MV_PAPONTA")
	Private cPerApon   := ""						
	Private dPerIni    := CTOD("//")
	Private dPerFim    := CTOD("//")
	//Private cFolMes    := CFOLMES//GetMv("MV_FOLMES")
	Private nAteLim , nBaseFgts , nFgts , nBaseIr , nBaseIrFe
	Private lPerAtu    := .T.
    Private lImpPonto  := mv_par15 == 1
    Private aCodBenef  := Array(0)

	If( SubStr( cPaponta, 1, 2 ) == "01" ) // Periodo de mesmo mes.
		cPerApon +=	StrZero( Year( mv_par01 ), 4 )
		cPerApon +=	StrZero( Month( mv_par01 ), 2 )
		cPerApon +=	SubStr( cPaponta, 1, 2 )
		cPerApon +=	StrZero( Year( mv_par01 ), 4 )
		cPerApon +=	StrZero( Month( mv_par01 ), 2 )
		cPerApon +=	SubStr( cPaponta, 4, 2 )
	Else	// Periodo tem mes diferente e pode ter ano diferente.
		cPerApon +=	StrZero( If( Month( mv_par01 ) == 1, Year( mv_par01 ) - 1, Year( mv_par01 ) ), 4 )
		cPerApon +=	StrZero( If( Month( mv_par01 ) == 1, 13, Month( mv_par01 ) ) - 1, 2 )
		cPerApon +=	SubStr( cPaponta, 1, 2 )
		cPerApon +=	StrZero( Year( mv_par01 ), 4 )
		cPerApon +=	StrZero( Month( mv_par01 ), 2 )
		cPerApon +=	SubStr( cPaponta, 4, 2 )
	EndIf
	
	dPerIni := STOD( SubStr( cPerApon, 1, 8 ) )
	dPerFim := STOD( SubStr( cPerApon, 9, 8 ) )
    
	_cRot := IBA30ROT()
	_cQuery    := " SELECT RCH.RCH_STATUS  " + Chr(13)
	_cQuery    += " FROM " + RetSqlName("RCH") + " RCH " + Chr(13)
	_cQuery    += " WHERE RCH.RCH_STATUS='5' " + Chr(13)
	_cQuery    += " AND RCH.RCH_PER =  '" + StrZero( Year( mv_par01 ), 4 )+StrZero( Month( mv_par01 ), 2 ) + "' " + Chr(13)
	_cQuery    += " AND RCH.D_E_L_E_T_ <> '*' " + Chr(13)
	_cQuery    += " AND RCH.RCH_ROTEIR = '"+ _cRot + "' "
	//_cQuery    += " AND RCH.RCH_PROCES = '"+ mv_par22 + "' "
	
	//alert(_cQuery)
	If Select("TMPPER") <> 0
		TMPPER->(DbCloseArea())
	EndIf

	cQuery := changequery(_cQuery)
	TcQuery cQuery New Alias "TMPPER"

	DbSelectArea("TMPPER")
	TMPPER->(DbGotop())

	If TMPPER->( !EOF() )
		lPerAtu    := .F. // #15410 Fechado, pois tem status 5. 27/11/2017
	Else
		lPerAtu    := .T. // #15410 Aberto, status <> 5. 27/11/2017
	EndIf


	//lPerAtu := If(SubStr( DTOS( mv_par01 ), 1, 6 ) < cFolMes,.F.,.T.)
	
	DbSelectArea("SRA")
	If MV_PAR16 = 1
		dbSetOrder(1)     // matricula
	ElseIf MV_PAR16 = 2
		dbSetOrder(8)     // centro de custo
	ElseIf MV_PAR16 = 3
		dbSetOrder(3)     // nome
	EndIf
	
	// selecao dos registros
	BeginSql Alias 'TMP'
		SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_CC
		FROM %Table:SRA% SRA
		WHERE
		RA_FILIAL >= %xfilial:SRA% and 
		RA_FILIAL <= %xfilial:SRA% and 
		RA_CC >= %exp:MV_PAR05% and 
		RA_CC <= %exp:MV_PAR06% and 
		RA_MAT >= %exp:MV_PAR07% and 
		RA_MAT <= %exp:MV_PAR08% and 
		RA_NOME >= %exp:MV_PAR09% and 
		RA_NOME <= %exp:MV_PAR10% and 
		SRA.%notdel%             
		ORDER BY %Order:SRA%
	EndSql
	
	//Do While ! SRA->( EOF() ) .And. SRA->RA_FILIAL + SRA->RA_MAT <= mv_par04 + mv_par08
	SRA->( dbSetOrder(1) )
	Do While ! TMP->( Eof() )

		SRA->( dbSeek( TMP->RA_FILIAL + TMP->RA_MAT, .T. ) )
	
		// verifica se esta dentro dos parametros de nome e centro de custo.
		//If  ( SRA->RA_NOME < mv_par09 ).Or.( SRA->RA_NOME > mv_par10 ).Or. ;
		//	( SRA->RA_CC   < mv_par05 ).Or.( SRA->RA_CC   > mv_par06 ).Or. ;
		//	( SRA->RA_MAT  < mv_par07 ).Or.( SRA->RA_MAT  > mv_par08 )
		//	DbSelectArea("SRA")
		//	SRA->( dbSkip() )
		//	Loop
		//EndIf

		// Tratar a situacao do funcionario.
		cSitFunc := SRA->RA_SITFOLH
		dDtPesqAf:= CTOD( "01/" + Left( cMesAnoRef, 2 ) + "/" + Right( cMesAnoRef, 4 ), "DDMMYY" )
		If cSitFunc == "D" .And. ( !Empty(SRA->RA_DEMISSA) .And. MesAno(SRA->RA_DEMISSA) > MesAno(dDtPesqAf) )
			cSitFunc := " "
		Endif
        
		// Se situacao ou categoria nao estiverem nos parametros, pula o registro.
		If !( cSitFunc $ mv_par12 ) .OR.  ! ( SRA->RA_CATFUNC $ mv_par13 )
			//DbSelectArea("SRA")
			//SRA->( dbSkip() )
			dbSelectArea("TMP")
			TMP->( dbSkip() )
			Loop
		Endif
		
		// Se demitido e data da demissao diferente de data de referencia, pula o registro.
		If cSitFunc $ "D" .And. Mesano( SRA->RA_DEMISSA ) # Mesano( mv_par01 )
			//DbSelectArea("SRA")
			//SRA->( dbSkip() )
			dbSelectArea("TMP")
			TMP->( dbSkip() )
			Loop
		Endif
		
		// Consiste controle de acessos e filiais validas
		If !( SRA->RA_FILIAL $ fValidFil() ) .Or. !Eval( cAcessaSRA )
			//DbSelectArea("SRA")
			//SRA->( dbSkip() )
			dbSelectArea("TMP")
			TMP->( dbSkip() )
			Loop
		EndIf

		// Zera Lancamentos
		aLanca:={}
		aProve:={}
		aDesco:={}
		aBases:={}
		nAteLim := nBaseFgts := nFgts := nBaseIr := nBaseIrFe := nFaixaIr := 0.00
		TOTVENC := TOTDESC := 0

		If SRA->RA_Filial # cFilialAnt
			If !Fp_CodFol( @aCodFol, SRA->RA_FILIAL ) .Or. !fInfo( @aInfo, SRA->RA_FILIAL )
				Exit
			Endif

			// Dados da Filial
			Desc_Fil := aInfo[3]
			Desc_End := aInfo[4]
			Desc_CGC := aInfo[8]
			Desc_Est := Substr( fDesc( "SX5", "12" + aInfo[ 6 ], "X5DESCRI()" ), 1, 12 )
			Desc_Comp:= aInfo[14]
			Desc_Cid := aInfo[05]
			
			// Mensagem no recibo
			If mv_par11 # SPACE(1)
				If FPHIST82( SRA->RA_FILIAL, "06", SRA->RA_FILIAL + mv_par11 )
					Desc_msg1 := Left( SRX->RX_TXT, 30 )
				ElseIf FPHIST82( SRA->RA_FILIAL, "06", "  " + mv_par11 )
					Desc_msg1 := Left( SRX->RX_TXT, 30 )
				Endif
			Endif
			
			dbSelectArea("SRA")
			cFilialAnt := SRA->RA_FILIAL
		Endif

/*/ *********************************** Inicia valores de SRC, SRD ******************************* /*/
        //----------------------------------------------------
		crlf:=chr(13)+chr(10)
		V13T   :=if(lPerAtu, "RC_PD", "RD_PD" )
		v13cond:=''
        // machado 03/12/20 chamado 50703 - foi implementado filtro com base nas verbas
        // V131   :="'020','202','233','274','277','282'"
		// V132   :="'015','016','074','077','093','099','104','119','162','202','233','234','282'"
        // chamado 57947 - 02/12/21 e 06/12/21 - foi alterado filtro para basear nos roteiros
        if sra->ra_tpcontr<>'3' // intermitente mostra tudo.
           IF     MV_PAR02==3   // 13 primeira
              v13cond:=" AND ("+Iif( lPerAtu, "RC", "RD" ) +"_ROTEIR='131')"
   	       elseif mv_par02==4   // 13 segdunda
              v13cond:=" AND ("+Iif( lPerAtu, "RC", "RD" ) +"_ROTEIR='132')"
           else                 // demais
              v13cond:=" AND ("+Iif( lPerAtu, "RC", "RD" ) +"_ROTEIR IN ('FOL','AUT'))"
           ENDIF
		Endif   
		//================================================
		//----------------------------------------------------
		If( mv_par02 == 1 .OR. mv_par02 == 2 .OR. mv_par02 == 3 .or. mv_par02 == 4 )
			cQuery := "SELECT "+Iif( lPerAtu, "RC", "RD" ) +"_FILIAL FILIAL,"+crlf
			cQuery += " "+Iif( lPerAtu, "RC", "RD" ) +"_MAT MAT,"+crlf
			cQuery += " "+Iif( lPerAtu, "RC", "RD" ) +"_QTDSEM QTDSEM,"+crlf
			cQuery += " "+Iif( lPerAtu, "RC", "RD" ) +"_HORAS HORAS,"+crlf
			cQuery += " "+Iif( lPerAtu, "RC", "RD" ) +"_PD PD,"+crlf
			cQuery += " "+Iif( lPerAtu, "RC", "RD" ) +"_VALOR VALOR"+crlf
			cQuery += " FROM "+ RetSqlName( Iif( lPerAtu, "SRC", "SRD" ) )+crlf
			cQuery += " WHERE "+ Iif( lPerAtu, "RC", "RD" ) +"_MAT = '" + SRA->RA_MAT +"'"+crlf
		   	cQuery += " AND "+ Iif( lPerAtu, "RC", "RD" ) +"_SEMANA = '" + mv_par14 +"'"+crlf
		   	cQuery += " AND "+ Iif( lPerAtu, "RC", "RD" ) +"_FILIAL = '" + SRA->RA_FILIAL +"'"+crlf
			if !empty(v13cond)
               CqUERY += V13COND+crlf  // machado 03/12/20 
			endif   
			if lPerAtu   
				//cQuery += " AND RC_DTREF = '"+ DTOS( mv_par01 ) +"'"
			Else
				If( mv_par02 == 4 )
					cQuery += " AND RD_DATARQ = '"+ SubStr( DTOS( mv_par01 ), 1, 4 ) + "13'"
				Else
					cQuery += " AND RD_DATARQ = '"+ SubStr( DTOS( mv_par01 ), 1, 6 ) +"'"
				EndIf
			EndIf
			
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY "+Iif( lPerAtu, "RC", "RD" ) +"_PD ASC"

		/*Elseif mv_par02 == 4

			cQuery := "SELECT RI_FILIAL, RI_MAT, RI_DATA, RI_PD, RI_VALOR, RI_HORAS, RI_CC"
			If( lPerAtu )
				cQuery += " FROM "+ RetSqlName("SRI")
			Else
				cQuery += " FROM RI" + cEmpAnt + Substr(StrZero( Year( mv_par01 ), 4 ),3,2) + '13'   //StrZero( Month( mv_par01 ), 2 )
			EndIf
			cQuery += " WHERE RI_FILIAL = '"+ SRA->RA_FILIAL +"'"
			cQuery += " AND RI_CC = '"+ SRA->RA_CC +"'"
			cQuery += " AND RI_MAT = '"+ SRA->RA_MAT +"'"
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY RI_PD ASC"
*/
		Elseif mv_par02 == 5

			cQuery := "SELECT R1_FILIAL, R1_MAT, R1_DATA, R1_PD, R1_VALOR, R1_HORAS, R1_SEMANA"
			cQuery += " FROM "+ RetSqlName("SR1")
			cQuery += " WHERE R1_FILIAL = '"+ SRA->RA_FILIAL +"'"
			cQuery += " AND R1_MAT = '"+ SRA->RA_MAT +"'"
			If( mv_par14 # "99" )
				cQuery += " AND R1_SEMANA = '"+ mv_par14 + "'"
			Endif
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY R1_PD  ASC"

		EndIf	
		//MemoWrite( "C:\TEMP\GPER040.TXT", cQuery )
		cQuery := ChangeQuery(cQuery)		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPGPE",.F.,.T.)

		// Inicio de informacoes de lancamentos
		If mv_par02 == 1 .OR. mv_par02 == 2 .or. mv_par02 == 3

			While !TMPGPE->( Eof() ) // !Tt(TMPGPE->PD)
				If ( mv_par02 == 1 ) .And. ( TMPGPE->PD == aCodFol[ 7, 1 ] ) // Desconto de Adto
					fSomaPdRec( "P", aCodFol[ 6, 1 ], Eval( cNroHoras ), TMPGPE->VALOR )
					TOTVENC += TMPGPE->VALOR
				Elseif ( mv_par02 == 1 ) .And. ( TMPGPE->PD == aCodFol[ 12, 1 ] )
					fSomaPdRec( "D", aCodFol[ 9, 1 ], Eval( cNroHoras ), TMPGPE->VALOR )
					TOTDESC += TMPGPE->VALOR
				Elseif ( mv_par02 == 1 ) .And. ( TMPGPE->PD == aCodFol[ 8, 1 ] )
					fSomaPdRec( "P", aCodFol[ 8, 1 ], Eval( cNroHoras ), TMPGPE->VALOR )
					TOTVENC += TMPGPE->VALOR
				Else
					If PosSrv( TMPGPE->PD, SRA->RA_FILIAL, "RV_TIPOCOD" ) == "1"
						If ( mv_par02 # 1) .Or. ( mv_par02 == 1 .And. SRV->RV_ADIANTA == "S" )
							nHoras := Eval( cNroHoras )
							fSomaPdRec( "P", TMPGPE->PD, nHoras, TMPGPE->VALOR )
							TOTVENC += TMPGPE->VALOR
						Endif
					Elseif SRV->RV_TIPOCOD == "2"	
						If ( mv_par02 # 1 ) .Or. ( mv_par02 == 1 .And. SRV->RV_ADIANTA == "S" )
							fSomaPdRec( "D", TMPGPE->PD, Eval( cNroHoras ), TMPGPE->VALOR )
							TOTDESC += TMPGPE->VALOR
						Endif
					Elseif SRV->RV_TIPOCOD == "3"
						If ( mv_par02 # 1 ) .Or. ( mv_par02 == 1 .And. SRV->RV_ADIANTA == "S" )
							fSomaPdRec( "B", TMPGPE->PD, Eval( cNroHoras ), TMPGPE->VALOR )
						Endif
					Endif
				Endif

				If mv_par02 = 1	
					If TMPGPE->PD == aCodFol[ 10, 1 ]
						nBaseIr := TMPGPE->VALOR
					Endif
				ElseIf TMPGPE->PD == aCodFol[ 13, 1 ]
					nAteLim += TMPGPE->VALOR
				Elseif TMPGPE->PD $ aCodFol[ 108, 1 ] + '*' + aCodFol[ 17, 1 ]
				    MAC:=aCodFol[ 108, 1 ] + '*' + aCodFol[ 17, 1 ]
					nBaseFgts += TMPGPE->VALOR
				Elseif TMPGPE->PD $ aCodFol[ 109, 1 ] + '*' + aCodFol[ 18, 1 ]
				    MAC:=aCodFol[ 109, 1 ] + '*' + aCodFol[ 18, 1 ]
					nFgts += TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 15, 1 ]
					nBaseIr += TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 16, 1 ]
					nBaseIrFe += TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 66, 1 ]
					nFaixaIr += TMPGPE->HORAS
				Endif

				dbSelectArea("TMPGPE")
				TMPGPE->( dbSkip() )
					
			Enddo

		/*Elseif mv_par02 == 3
			// Busca os codigos de pensao definidos no cadastro beneficiario.
			//fBusCadBenef( @aCodBenef, "131",{ aCodfol[ 172, 1 ] } )
			While !TMPGPE->( Eof() )
				If TMPGPE->PD == aCodFol[ 22, 1 ]
					fSomaPdRec( "P", TMPGPE->PD, Eval( cNroHoras ), TMPGPE->VALOR )
					TOTVENC += TMPGPE->VALOR
				Elseif Ascan( aCodBenef, { |x| x[1] == TMPGPE->PD } ) > 0
					fSomaPdRec( "D", TMPGPE->PD, Eval( cNroHoras ), TMPGPE->VALOR )
					TOTDESC += TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 108, 1 ] .Or. TMPGPE->PD == aCodFol[ 109, 1 ] .Or. TMPGPE->PD == aCodFol[ 173, 1 ]
					fSomaPdRec( "B", TMPGPE->PD, Eval( cNroHoras ), TMPGPE->VALOR )
				Endif
				
				If TMPGPE->PD == aCodFol[ 108, 1 ]
					nBaseFgts := TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 109, 1 ]
					nFgts     := TMPGPE->VALOR
				Endif
				
				dbSelectArea("TMPGPE")
				TMPGPE->( dbSkip() )
				
			Enddo*/

		Elseif mv_par02 == 4

			While !TMPGPE->( Eof() )

				If PosSrv( TMPGPE->PD , SRA->RA_FILIAL , "RV_TIPOCOD" ) == "1"
					fSomaPdRec( "P", TMPGPE->PD, TMPGPE->HORAS, TMPGPE->VALOR )
					TOTVENC += TMPGPE->VALOR
				Elseif SRV->RV_TIPOCOD == "2"
					fSomaPdRec( "D", TMPGPE->PD, TMPGPE->HORAS, TMPGPE->VALOR )
					TOTDESC += TMPGPE->VALOR
				Elseif SRV->RV_TIPOCOD == "3"
					fSomaPdRec( "B", TMPGPE->PD, TMPGPE->HORAS, TMPGPE->VALOR )
				Endif
				//-------------------------------------------
				If TMPGPE->PD == aCodFol[ 19, 1 ]
					nAteLim += TMPGPE->VALOR
				Elseif TMPGPE->PD $ aCodFol[ 108, 1 ]
					nBaseFgts += TMPGPE->VALOR
				Elseif TMPGPE->PD $ aCodFol[ 109, 1 ]
					nFgts += TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 27, 1 ]
					nBaseIr += TMPGPE->VALOR
				Elseif TMPGPE->PD == aCodFol[ 71, 1 ]
					nFaixaIr := TMPGPE->HORAS
				Endif
				//-------------------------------------------
				TMPGPE->( dbSkip() )

			Enddo

		Elseif mv_par02 == 5

			While !TMPGPE->( Eof() )

				If PosSrv( TMPGPE->R1_PD, SRA->RA_FILIAL, "RV_TIPOCOD" ) == "1"
					fSomaPdRec( "P", TMPGPE->R1_PD, TMPGPE->R1_HORAS, TMPGPE->R1_VALOR )
					TOTVENC += TMPGPE->R1_VALOR
				Elseif SRV->RV_TIPOCOD == "2"
					fSomaPdRec( "D", TMPGPE->R1_PD, TMPGPE->R1_HORAS, TMPGPE->R1_VALOR )
					TOTDESC += TMPGPE->R1_VALOR
				Elseif SRV->RV_TIPOCOD == "3"
					fSomaPdRec( "B", TMPGPE->R1_PD, TMPGPE->R1_HORAS, TMPGPE->R1_VALOR )
				Endif

				TMPGPE->( dbSkip() )
				
			Enddo
		Endif

		TMPGPE->( dbCloseArea() )
		
/*/ *********************************** Fim valores de SRC, SRD ******************************* /*/

		If lPrimVez
			lPrimVez := .F.
			oPrint:=TMSPrinter():New("Demonstrativo de Pagamento")
			oPrint:SetLandscape()
			oPrint:Setup()
		EndIf
	
		Impress( oPrint )
	
		lPrint := .T.
	
		//dbSelectArea("SRA")
		//SRA->( dbSkip() )
		dbSelectArea("TMP")
		TMP->( dbSkip() )

	EndDo
	
	If lPrint
		oPrint:Preview()
	EndIf
	
	FechaBatch()

	dbSelectArea("TMP")
	dbCloseArea()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ IPS064  ³ Autor ³ JEAN REHERMANN        ³ Data ³ 10/04/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESSAO DE CONTRA-CHEQUE SEM ESPELHO DE PONTO            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Impress(oPrint)

	Local aArea     := GetArea()
	Local oFont6    := TFont():New("Arial",9, 6,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont8    := TFont():New("Arial",9, 8,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont9    := TFont():New("Arial",9, 9,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont10   := TFont():New("Arial",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFontNum  := TFont():New("Courier New",,11,,.T.,,,,.T.,.F.)
//	Local oFontPd   := TFont():New("Courier New",,10,,.F.,,,,.T.,.F.)
	Local oFontPd   := TFont():New("Courier New",,9,,.F.,,,,.T.,.F.)
	Local oFont8n   := TFont():New("Arial",9, 8,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont9n   := TFont():New("Arial",9, 9,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont10n  := TFont():New("Arial",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
	Local _nX
	
	// salvo a filial de entrada
	// e posiciono o SIGAMAT para impressao correta do cabecalho
	aAreaSM0 := SM0->( GetArea() )
	SM0->( dbSeek(cEmpAnt+SRA->RA_FILIAL) )
	// --------------------------------------------------------------- fim
	
	oPrint:StartPage()	 // Inicia uma nova página
	
	// Imprime as duas secoes (caixas)
	oPrint:Box(0050,0050,2250,1500)
	oPrint:Box(0050,1700,2250,3200)
	
	// Imprime LOGOTIPO
	// tratamento do logotipo para as diversas empresas (Grupo)
  
	If cEmpAnt = "01"
	oPrint:SayBitmap (0055 ,0055, "LGMID01.bmp",350,200)
	oPrint:SayBitmap (0055 ,1705, "LGMID01.bmp",350,200)  
	Else 
	oPrint:SayBitmap (0055 ,0055, "lgrl01.bmp",350,200)
	oPrint:SayBitmap (0055 ,1705, "lgrl01.bmp",350,200)
	EndIf
	// Imprime linhas no cabecalho
	oPrint:Line(0050,1100,0110,1100)
	oPrint:Line(0110,1100,0110,1500)
	oPrint:Line(0190,0420,0190,1500)
	oPrint:Line(0190,2070,0190,3200)
	If( !lImpPonto )
		oPrint:Line(0050,2750,0110,2750)
		oPrint:Line(0110,2750,0110,3200)
    EndIf
    
	// Imprime as linhas horizontais
	oPrint:Line(0290,0050,0290,1500)  //
	oPrint:Line(0330,0050,0330,1500)  //
	oPrint:Line(1500,0050,1500,1500)
	oPrint:Line(1620,0050,1620,1500)
	oPrint:Line(1740,0050,1740,1500)
	oPrint:Line(1940,0050,1940,1500)
	
	oPrint:Line(0290,1700,0290,3200)  //
	oPrint:Line(0330,1700,0330,3200)  //
	oPrint:Line(1500,1700,1500,3200)
	If( !lImpPonto )
		oPrint:Line(1620,1700,1620,3200)
		oPrint:Line(1740,1700,1740,3200)
		oPrint:Line(1940,1700,1940,3200)
    EndIf
    
	// Imprime as linhas verticais
	oPrint:Line(0290,0170,1500,0170)
	oPrint:Line(0290,0800,1740,0800)
	oPrint:Line(0290,1000,1620,1000)
	oPrint:Line(0290,1250,1620,1250)
	oPrint:Line(1500,0450,1740,0450)
	oPrint:Line(1620,1100,1740,1100)
	If( lImpPonto )
		oPrint:Line(0290,1900,1500,1900)
		oPrint:Line(0290,2150,1500,2150)
	Else
		oPrint:Line(0290,1820,1500,1820)
		oPrint:Line(0290,2450,1740,2450)
		oPrint:Line(0290,2650,1620,2650)
		oPrint:Line(0290,2900,1620,2900)
		oPrint:Line(1500,2100,1740,2100)
		oPrint:Line(1620,2750,1740,2750)
	Endif
	
	// Imprime labels
	oPrint:Say(0070,0420,"Demonstrativo de Pagamento de Salário",oFont9n)
	oPrint:Say(0060,1120,"MÊS/ANO",oFont6)
	oPrint:Say(0120,0420,SM0->M0_NOMECOM,oFont10n)
	oPrint:Say(0150,0420,"C.N.P.J.",oFont8)
	oPrint:Say(0150,0530,Transform(SM0->M0_CGC, '@R 99.999.999/9999-99'),oFont8n)           
	oPrint:Say(0195,0425,"NOME",oFont6)
	oPrint:Say(0195,1220,"ADMISSÃO",oFont6)
	oPrint:Say(0225,0425,"C.CUSTO",oFont6)
	oPrint:Say(0255,0425,"CARGO",oFont6)
	oPrint:Say(0255,1220,"SALÁRIO",oFont6)

	If( lImpPonto )
		oPrint:Say(0070,2070,"Cartão Ponto - Período de apuração: "+ DTOC( dPerIni ) +" a "+ DTOC( dPerFim ),oFont9n)
		oPrint:Say(0195,2075,"NOME",oFont6)
		oPrint:Say(0195,2770,"TURNO",oFont6)
		oPrint:Say(0120,2070,SM0->M0_NOMECOM,oFont10n)
		oPrint:Say(0150,2070,"C.N.P.J.",oFont8)
		oPrint:Say(0150,2180,Transform(SM0->M0_CGC, '@R 99.999.999/9999-99'),oFont8n)           
	Else
		oPrint:Say(0070,2070,"Demonstrativo de Pagamento de Salário",oFont9n)
		oPrint:Say(0060,2770,"MÊS/ANO",oFont6)
		oPrint:Say(0120,2070,SM0->M0_NOMECOM,oFont10n)
		oPrint:Say(0150,2070,"C.N.P.J.",oFont8)
		oPrint:Say(0150,2180,Transform(SM0->M0_CGC, '@R 99.999.999/9999-99'),oFont8n)           
		oPrint:Say(0195,2075,"NOME",oFont6)
		oPrint:Say(0195,2870,"ADMISSÃO",oFont6)
		oPrint:Say(0225,2070,"C.CUSTO",oFont6)
		oPrint:Say(0255,2070,"CARGO",oFont6)
		oPrint:Say(0255,2870,"SALÁRIO",oFont6)
	EndIf
	
	oPrint:Say(0297,0080,"CÓD.",oFont8)
	oPrint:Say(0297,0190,"DESCRIÇÃO",oFont8)
	oPrint:Say(0297,0810,"REFERÊNCIA",oFont8)
	oPrint:Say(0297,1030,"VENCIMENTOS",oFont8)
	oPrint:Say(0297,1290,"DESCONTOS",oFont8)
	If( lImpPonto )
		oPrint:Say(0297,1730,"DATA",oFont8)
		oPrint:Say(0297,1920,"SITUAÇÃO",oFont8)
		oPrint:Say(0297,2190,"MARCAÇÕES",oFont8)
	Else
		oPrint:Say(0297,1730,"CÓD.",oFont8)
		oPrint:Say(0297,1840,"DESCRIÇÃO",oFont8)
		oPrint:Say(0297,2460,"REFERÊNCIA",oFont8)
		oPrint:Say(0297,2680,"VENCIMENTOS",oFont8)
		oPrint:Say(0297,2940,"DESCONTOS",oFont8)
	EndIf
	
	oPrint:Say(1505,0055,"SALÁRIO BASE",oFont6)
	oPrint:Say(1505,0459,"SALÁRIO CONTR. INSS",oFont6)
	oPrint:Say(1505,0805,"FAIXA IRRF",oFont6)
	oPrint:Say(1505,1008,"TOT. VENCIMENTOS",oFont6)
	oPrint:Say(1505,1255,"TOT. DESCONTOS",oFont6)
	oPrint:Say(1625,0055,"BASE CÁLC.FGTS",oFont6)
	oPrint:Say(1625,0459,"FGTS DO MÊS",oFont6)
	oPrint:Say(1625,0805,"BASE CÁLC.IRRF",oFont6)
	oPrint:Say(1625,1110,"VALOR LÍQUIDO A RECEBER",oFont6)
    
	oPrint:Say(1795,0150,"BANCO DEPOSITÁRIO",oFont8n)
	oPrint:Say(1795,0700,"AGÊNCIA",oFont8n)
	oPrint:Say(1795,0900,"CONTA",oFont8n)
	If( !lImpPonto )
		oPrint:Say(1505,1705,"SALÁRIO BASE",oFont6)
		oPrint:Say(1505,2109,"SALÁRIO CONTR. INSS",oFont6)
		oPrint:Say(1505,2455,"FAIXA IRRF",oFont6)
		oPrint:Say(1505,2658,"TOT. VENCIMENTOS",oFont6)
		oPrint:Say(1505,2905,"TOT. DESCONTOS",oFont6)
		oPrint:Say(1625,1705,"BASE CÁLC.FGTS",oFont6)
		oPrint:Say(1625,2109,"FGTS DO MÊS",oFont6)
		oPrint:Say(1625,2455,"BASE CÁLC.IRRF",oFont6)
		oPrint:Say(1625,2760,"VALOR LÍQUIDO A RECEBER",oFont6)
		oPrint:Say(1795,1800,"BANCO DEPOSITÁRIO",oFont8n)
		oPrint:Say(1795,2350,"AGÊNCIA",oFont8n)
		oPrint:Say(1795,2550,"CONTA",oFont8n)
	EndIf
	
    If( !lImpPonto )
		oPrint:Say(1970,0060,"R E C I B O  D E  Q U I T A Ç Ã O",oFont8n)
		oPrint:Say(2000,0060,"CONFIRMO O RECEBIMENTO DA IMPORTÂNCIA DE R$ "+ALLTRIM( TRANSFORM(TOTVENC-TOTDESC, "@E 999,999.99") + " RELATIVO A QUITAÇÃO DE SALÁRIO." ),oFont8n)
		oPrint:Say(2150,0250,"_____/_____/_______ , _______________________________________________",oFont9)
		oPrint:Say(2200,0350,"Data",oFont8)
		oPrint:Say(2200,0630,SRA->RA_MAT + " - " + SRA->RA_NOME,oFont8)

		oPrint:Say(1970,1710,"R E C I B O  D E  Q U I T A Ç Ã O",oFont8n)
		oPrint:Say(2000,1710,"CONFIRMO O RECEBIMENTO DA IMPORTÂNCIA DE R$ "+ALLTRIM( TRANSFORM(TOTVENC-TOTDESC, "@E 999,999.99") + " RELATIVO A QUITAÇÃO DE SALÁRIO." ),oFont8n)
		oPrint:Say(2150,1950,"_____/_____/_______ , _______________________________________________",oFont9)
		oPrint:Say(2200,2050,"Data",oFont8)
		oPrint:Say(2200,2310,SRA->RA_MAT + " - " + SRA->RA_NOME,oFont8)
	Else
		oPrint:Say(1970,0060,"R E C I B O  D E  Q U I T A Ç Ã O",oFont8n)
		oPrint:Say(2000,0060,"CONFIRMO O RECEBIMENTO DA IMPORTÂNCIA DE R$ "+ALLTRIM( TRANSFORM(TOTVENC-TOTDESC, "@E 999,999.99") + " RELATIVO A QUITAÇÃO DE SALÁRIO." ),oFont8n)
		oPrint:Say(2150,0250,"_____/_____/_______ , _______________________________________________",oFont9)
		oPrint:Say(2200,0350,"Data",oFont8)
		oPrint:Say(2200,0630,SRA->RA_MAT + " - " + SRA->RA_NOME,oFont8)
	EndIf
	
	// Impressao dos dados do funcionario
	oPrint:Say(0195,0525,SRA->RA_MAT + " - " + SRA->RA_NOME,oFont8)
	oPrint:Say(0195,1330,DtoC( SRA->RA_ADMISSA ),oFont8)           

	oPrint:Say(0225,0525,Alltrim(SRA->RA_CC)+' - '+Alltrim(Posicione("CTT",1,xFilial("CTT")+SRA->RA_CC,"CTT_DESC01")),oFont8)
	//oPrint:Say(0255,0525,Alltrim(SRA->RA_CODFUNC)+' - '+Alltrim(Posicione("SRJ",1,xFilial("SRJ")+SRA->RA_CODFUNC,"RJ_DESC")),oFont8)
	oPrint:Say(0255,0525,Alltrim(SRA->RA_CARGO)+' - '+Alltrim(Posicione("SQ3",1,xFilial("SQ3")+SRA->RA_CARGO,"Q3_DESCSUM")),oFont8)

	oPrint:Say(0255,1330,Transform(RetSalario(), '@ER 999,999,999.99'),oFont8)

	oPrint:Say(0195,2170,SRA->RA_MAT + " - " + SRA->RA_NOME,oFont8)

	oPrint:Say(0070,1300,StrZero( Month( mv_par01 ), 2 ) + "/" + StrZero( Year( mv_par01 ), 4 ),oFont10)
	If( lImpPonto )
		oPrint:Say(0220,2770,SubStr( Posicione("SR6",1,xFilial("SR6")+SRA->RA_TNOTRAB,"R6_DESC"), 1, 21 ),oFont8)
		oPrint:Say(0225,2170,Alltrim(SRA->RA_CC)+' - '+Alltrim(Posicione("CTT",1,xFilial("CTT")+SRA->RA_CC,"CTT_DESC01")),oFont8)
		//oPrint:Say(0255,2170,Alltrim(SRA->RA_CODFUNC)+' - '+Alltrim(Posicione("SRJ",1,xFilial("SRJ")+SRA->RA_CODFUNC,"RJ_DESC")),oFont8)
		oPrint:Say(0255,2170,Alltrim(SRA->RA_CARGO)+' - '+Alltrim(Posicione("SQ3",1,xFilial("SQ3")+SRA->RA_CARGO,"Q3_DESCSUM")),oFont8)
	Else
		oPrint:Say(0070,2950,StrZero( Month( mv_par01 ), 2 ) + "/" + StrZero( Year( mv_par01 ), 4 ),oFont10)
		oPrint:Say(0195,2980,DtoC( SRA->RA_ADMISSA ),oFont8)
		oPrint:Say(0225,2170,Alltrim(SRA->RA_CC)+' - '+Alltrim(Posicione("CTT",1,xFilial("CTT")+SRA->RA_CC,"CTT_DESC01")),oFont8)
		//oPrint:Say(0255,2170,Alltrim(SRA->RA_CODFUNC)+' - '+Alltrim(Posicione("SRJ",1,xFilial("SRJ")+SRA->RA_CODFUNC,"RJ_DESC")),oFont8)
		oPrint:Say(0255,2170,Alltrim(SRA->RA_CARGO)+' - '+Alltrim(Posicione("SQ3",1,xFilial("SQ3")+SRA->RA_CARGO,"Q3_DESCSUM")),oFont8)
		oPrint:Say(0255,2980,Transform(RetSalario(), '@ER 999,999,999.99'),oFont8)
	EndIf
	oPrint:Say(1825,0150,Posicione("SA6", 1, xFilial("SA6")+SubStr(SRA->RA_BCDEPSA, 1, 3), "A6_NOME"),oFont9)
	oPrint:Say(1825,0700,SubStr(SRA->RA_BCDEPSA, 4, 5),oFont9)
	oPrint:Say(1825,0900,SRA->RA_CTDEPSA,oFont9)
	If( !lImpPonto )
		oPrint:Say(1825,1800,Posicione("SA6", 1, xFilial("SA6")+SubStr(SRA->RA_BCDEPSA, 1, 3), "A6_NOME"),oFont9)
		oPrint:Say(1825,2350,SubStr(SRA->RA_BCDEPSA, 4, 5),oFont9)
		oPrint:Say(1825,2550,SRA->RA_CTDEPSA,oFont9)
	Endif
	
	// Impressao dos totais
	oPrint:Say(1560,0200,Transform(Iif( SRA->RA_CATFUNC == 'H', SRA->RA_SALARIO * SRA->RA_HRSMES, SRA->RA_SALARIO ),"@E 999,999.99"),oFontNum)
	oPrint:Say(1560,0550,Transform(nAteLim,"@E 999,999.99"),oFontNum)
	oPrint:Say(1560,0755,Transform(nFaixaIr,"@E 999,999.99"),oFontNum)
	oPrint:Say(1560,1000,Transform(TOTVENC,"@E 999,999.99"),oFontNum)
	oPrint:Say(1560,1250,Transform(TOTDESC,"@E 999,999.99"),oFontNum)
	oPrint:Say(1680,0200,Transform(nBaseFgts,"@E 999,999.99"),oFontNum)
	oPrint:Say(1680,0550,Transform(nFgts,"@E 999,999.99"),oFontNum)
	oPrint:Say(1680,0860,Transform(nBaseIr,"@E 999,999.99"),oFontNum)
	oPrint:Say(1680,1200,Transform(TOTVENC-TOTDESC,"@E 999,999.99"),oFontNum)
	If( !lImpPonto )
		oPrint:Say(1560,1850,Transform(Iif( SRA->RA_CATFUNC == 'H', SRA->RA_SALARIO * SRA->RA_HRSMES, SRA->RA_SALARIO ),"@E 999,999.99"),oFontNum)
		oPrint:Say(1560,2200,Transform(nAteLim,"@E 999,999.99"),oFontNum)
		oPrint:Say(1560,2405,Transform(nFaixaIr,"@E 999,999.99"),oFontNum)
		oPrint:Say(1560,2650,Transform(TOTVENC,"@E 999,999.99"),oFontNum)
		oPrint:Say(1560,2900,Transform(TOTDESC,"@E 999,999.99"),oFontNum)
		oPrint:Say(1680,1850,Transform(nBaseFgts,"@E 999,999.99"),oFontNum)
		oPrint:Say(1680,2200,Transform(nFgts,"@E 999,999.99"),oFontNum)
		oPrint:Say(1680,2510,Transform(nBaseIr,"@E 999,999.99"),oFontNum)
		oPrint:Say(1680,2850,Transform(TOTVENC-TOTDESC,"@E 999,999.99"),oFontNum)
	EndIf

	_nLiPd := 340
	// Impressao das verbas de Proventos
	If( Len( aProve ) > 0 )
		For _nX := 1 To Len( aProve )
			oPrint:Say(_nLiPd,0075,SubStr( aProve[ _nX, 1 ], 1, 3 ),oFont8)
			oPrint:Say(_nLiPd,0180,SubStr( aProve[ _nX, 1 ], 4 ),oFont8)
			oPrint:Say(_nLiPd,0860, Transform(aProve[ _nX, 2 ],"@E 999.99"),oFontPd)
			oPrint:Say(_nLiPd,1050, Transform(aProve[ _nX, 3 ],"@E 99,999.99"),oFontPd)
			If( !lImpPonto )
				oPrint:Say(_nLiPd,1725,SubStr( aProve[ _nX, 1 ], 1, 3 ),oFont8)
				oPrint:Say(_nLiPd,1830,SubStr( aProve[ _nX, 1 ], 4 ),oFont8)
				oPrint:Say(_nLiPd,2510, Transform(aProve[ _nX, 2 ],"@E 999.99"),oFontPd)
				oPrint:Say(_nLiPd,2700, Transform(aProve[ _nX, 3 ],"@E 99,999.99"),oFontPd)
            EndIf
//			_nLiPd += 33
			_nLiPd += 28
		Next _nX
	EndIf
	// Impressao das verbas de Descontos
	If( Len( aDesco ) > 0 )
		For _nX := 1 To Len( aDesco )
			oPrint:Say(_nLiPd,0075,SubStr( aDesco[ _nX, 1 ], 1, 3 ),oFont8)
			oPrint:Say(_nLiPd,0180,SubStr( aDesco[ _nX, 1 ], 4 ),oFont8)
			oPrint:Say(_nLiPd,0860, Transform(aDesco[ _nX, 2 ],"@E 999.99"),oFontPd)
			oPrint:Say(_nLiPd,1300, Transform(aDesco[ _nX, 3 ],"@E 99,999.99"),oFontPd)
			If( !lImpPonto )
				oPrint:Say(_nLiPd,1725,SubStr( aDesco[ _nX, 1 ], 1, 3 ),oFont8)
				oPrint:Say(_nLiPd,1830,SubStr( aDesco[ _nX, 1 ], 4 ),oFont8)
				oPrint:Say(_nLiPd,2510, Transform(aDesco[ _nX, 2 ],"@E 999.99"),oFontPd)
				oPrint:Say(_nLiPd,2960, Transform(aDesco[ _nX, 3 ],"@E 99,999.99"),oFontPd)
            EndIf
//			_nLiPd += 33
			_nLiPd += 28
		Next _nX
	EndIf 
	
	// Impressao das marcacoes do ponto
	If( lImpPonto )
		cQuery := "SELECT * FROM "+ RetSqlName("RCG")
		cQuery += " WHERE RCG_DIAMES BETWEEN '"+ DTOS( dPerIni ) +"' AND '"+ DTOS( dPerFim ) +"'"
		cQuery += " AND RCG_FILIAL = '"+ xFilial("RCG") +"'"
		cQuery += " AND D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY RCG_DIAMES ASC"
		
		cQuery := ChangeQuery(cQuery)		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"RCGTMP",.F.,.T.)
		
		_nLiPd := 340
		
		While !RCGTMP->( Eof() )
	
			oPrint:Say( _nLiPd, 1720, DTOC(STOD(RCGTMP->RCG_DIAMES)), oFont9)
			oPrint:Say( _nLiPd, 1920, Iif( RCGTMP->RCG_TIPDIA == '1', "Trabalhado", Iif( RCGTMP->RCG_TIPDIA == '2', "Compensado", Iif( RCGTMP->RCG_TIPDIA == '3', "DSR", "Feriado" ) ) ), oFont9)
	
			_cMarca := ""
	
			cQuery := "SELECT "+Iif( lPerAtu, "P8", "PG" ) +"_HORA HORA"
			cQuery += " FROM "+ RetSqlName( Iif( lPerAtu, "SP8", "SPG" ) )
			cQuery += " WHERE "+ Iif( lPerAtu, "P8", "PG" ) +"_DATA = '"+ RCGTMP->RCG_DIAMES +"'"
			cQuery += " AND "+ Iif( lPerAtu, "P8", "PG" ) +"_MAT = '"+ SRA->RA_MAT +"'"	
			cQuery += " AND "+ Iif( lPerAtu, "P8", "PG" ) +"_FILIAL = '"+ xFilial("SP8") +"'"
			cQuery += " AND D_E_L_E_T_ <> '*' "
			cQuery += " ORDER BY "+ Iif( lPerAtu, "P8", "PG" ) +"_FILIAL,"
			cQuery += " "+ Iif( lPerAtu, "P8", "PG" ) +"_MAT,"
			cQuery += " "+ Iif( lPerAtu, "P8", "PG" ) +"_DATA,"
			cQuery += " "+ Iif( lPerAtu, "P8", "PG" ) +"_HORA ASC"
			
			cQuery := ChangeQuery(cQuery)		
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPPON",.F.,.T.)
		
			While !TMPPON->( Eof() )
				_cMarca += StrTran( STR( TMPPON->HORA, 5, 2 ), ".", ":" ) + " "
				TMPPON->( dbSkip() )
			EndDo
			TMPPON->( dbCloseArea() )
	
			If( Empty( _cMarca ) )
				_cMarca := "Sem marcações"
			EndIf
			
			oPrint:Say( _nLiPd, 2190, _cMarca, oFont9 )
			
			_nLiPd += 33
	
			dbSelectArea("RCGTMP")
			RCGTMP->( dbSkip() )
		EndDo
		RCGTMP->( dbCloseArea() )
	EndIf

/* // Nao utiliza banco de horas na IPS - Jean Rehermann - 14/05/2008
	nSaldo := 0
	dbSelectArea( "SPI" )
	dbSetOrder(2)
	dbSeek( SRA->RA_FILIAL + SRA->RA_MAT )
	While SPI->( !Eof() .and. PI_FILIAL + PI_MAT == SRA->( RA_FILIAL + RA_MAT ) )

		PosSP9(SPI->PI_PD,SRA->RA_FILIAL,"P9_TIPOCOD")
		
		If SPI->PI_DATA < DTOC( dPerFim )
			If SP9->P9_TIPOCOD $  "1*3"
				nValor := If( SPI->PI_STATUS == "B", 0, SPI->PI_QUANT )
				nSaldo := __TimeSum( nSaldo, nValor )
			Else
				nValor := If( SPI->PI_STATUS == "B", 0, SPI->PI_QUANT )
				nSaldo := __TimeSub( nSaldo, nValor )
			Endif
		Endif
		dbSelectArea( "SPI" )
		SPI->( dbSkip() )

	Enddo

	oPrint:Say(1750,1560,"Saldo banco de horas até "+ DTOC( dPerFim ) +" -> "+ StrTran( STR( nSaldo, 5, 2 ), ".", ":" ),oFont8)
*/	
	oPrint:EndPage() // Finaliza a página
	
	oFont6:End()
	oFont8:End()
	oFont9:End()
	oFont10:End()
	oFontNum:End()
	oFontPd:End()
	oFont8n:End()
	oFont9n:End()
	oFont10n:End()

	RestArea( aAreaSM0 )
	RestArea( aArea )

Return Nil


/*
Ajusta as perguntas
*/
Static Function AjustaSX1( _cPerg )

	Local _aArea := GetArea()

	//cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,cVar01,cDef01,cDefSpB1,cDefEng1,cCnt01, cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3, cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp
	PutSx1( _cPerg, "01", "Data de Referencia ?          ", " ", " ", "mv_ch1", "D", 08, 0, 0, "G",  "naovazio", ""   , "", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "02", "Tipo de Recibo ?              ", " ", " ", "mv_ch2", "N", 01, 0, 2, "C",  ""        , ""   , "", "", "mv_par02", "Adiantamento", "", "", "", "Folha", "", "", "1a Parc. 13o", "", "", "2a Parc. 13o", "", "", "Extras", "", "", "", "", "")
	PutSx1( _cPerg, "03", "Filial de ?                   ", " ", " ", "mv_ch3", "C", 02, 0, 0, "G",  "naovazio", "SM0", "", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "04", "Filial Ate ?                  ", " ", " ", "mv_ch4", "C", 02, 0, 0, "G",  "naovazio", "SM0", "", "", "mv_par04", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "05", "Centro de Custo de ?          ", " ", " ", "mv_ch5", "C", 09, 0, 0, "G",  ""        , "CTT", "", "", "mv_par05", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "06", "Centro de Custo Ate ?         ", " ", " ", "mv_ch6", "C", 09, 0, 0, "G",  "naovazio", "CTT", "", "", "mv_par06", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "07", "Matricula de ?                ", " ", " ", "mv_ch7", "C", 06, 0, 0, "G",  ""        , "SRA", "", "", "mv_par07", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "08", "Matricula Ate ?               ", " ", " ", "mv_ch8", "C", 06, 0, 0, "G",  "naovazio", "SRA", "", "", "mv_par08", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "09", "Nome de ?                     ", " ", " ", "mv_ch9", "C", 30, 0, 0, "G",  ""        , ""   , "", "", "mv_par09", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "10", "Nome Ate ?                    ", " ", " ", "mv_chA", "C", 30, 0, 0, "G",  "naovazio", ""   , "", "", "mv_par10", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "11", "Mensagem ?                    ", " ", " ", "mv_chB", "C", 01, 0, 0, "G",          "", ""   , "", "", "mv_par11", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "12", "Situacoes ?                   ", " ", " ", "mv_chC", "C", 05, 0, 0, "G", "fsituacao", ""   , "", "", "mv_par12", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "13", "Categorias ?                  ", " ", " ", "mv_chD", "C", 15, 0, 0, "G", "fcategoria",""   , "", "", "mv_par13", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "14", "Semana ?                      ", " ", " ", "mv_chE", "C", 02, 0, 0, "G",          "", ""   , "", "", "mv_par14", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "15", "Imprime Espelho de Ponto ?    ", " ", " ", "mv_chF", "N", 01, 0, 0, "C",          "", ""   , "", "", "mv_par15", "Sim", "", "", "", "Não", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	PutSx1( _cPerg, "16", "Ordem de Impressao ?          ", " ", " ", "mv_chG", "N", 01, 0, 0, "C",          "", ""   , "", "", "mv_par16", "Matricula", "", "", "", "Centro Custo", "", "", "Nome", "", "", "", "", "", "", "", "", "", "", "")
	
	RestArea( _aArea )

Return


// retorna o logotipo padrao do cliente
User Function SRRetLogo()

Local cLogo := 'logo_bianchini.bmp'  //u_HERCF060(1)

Return( cLogo )



// retorna o valor do salario da data de referencia do funcionario
Static Function RetSalario()
Local nSalario   := SRA->RA_SALARIO
                                   
// verifica no SR3 caso a competencia seja anterior
If ! lPerAtu
	SR3->( dbSeek(xFilial('SR3')+SRA->RA_MAT) )
	Do While ! SR3->( Eof() ) .and. xFilial('SR3')+SR3->R3_MAT == SR3->R3_FILIAL+SRA->RA_MAT
		If MV_PAR01 >= SR3->R3_DATA
			nSalario := SR3->R3_VALOR
		EndIf
		SR3->( dbSkip() )
	EndDo	
EndIf

Return( nSalario )

Static Function fSomaPdRec(cTipo,cPd,nHoras,nValor)

Local Desc_paga

Desc_paga := DescPd(cPd,Sra->Ra_Filial)  // mostra como pagto

If cTipo # 'B'
	//--Array para Recibo Pre-Impresso
	nPos := Ascan(aLanca,{ |X| X[2] = cPd })
	If nPos == 0
		Aadd(aLanca,{cTipo,cPd,Desc_Paga,nHoras,nValor})
	Else
		aLanca[nPos,4] += nHoras
		aLanca[nPos,5] += nValor
	Endif
Endif

//--Array para o Recibo Pre-Impresso
If cTipo = 'P'
	cArray := "aProve"
Elseif cTipo = 'D'
	cArray := "aDesco"
Elseif cTipo = 'B'
	cArray := "aBases"
Endif

nPos := Ascan(&cArray,{ |X| X[1] = cPd })
If nPos == 0
	Aadd(&cArray,{cPd+" "+Desc_Paga,nHoras,nValor })
Else
	&cArray[nPos,2] += nHoras
	&cArray[nPos,3] += nValor
Endif
Return

/*/{Protheus.doc} IBA30ROT
Pega a abreviação do roteiro em uso, conforme o conteúdo do parâmetro MV_PAR02.
Tarefa  #15410.
@type function
@author 27/11/2017
@since 17/08/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function IBA30ROT()

    Local _cRot := ""

    If MV_PAR02 == 1
        _cRot := "ADI"
    ElseIf MV_PAR02 == 2
        _cRot := "FOL"
    ElseIf MV_PAR02 == 3
        _cRot := "131"
    ElseIf MV_PAR02 == 4
        _cRot := "132"
    Else
        _cRot := "AUT"
    EndIf

Return(_cRot)
