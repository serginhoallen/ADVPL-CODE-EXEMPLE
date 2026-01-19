//------------------------------------------------------------------------
// Rotina | SDK06      | Autor | João Miguel Gonçalves | Data | 18/04/2014
//------------------------------------------------------------------------
// Descr. | Rotina para criar os parâmetros Filial de/até no grupo de 
//        | perguntas MNT700.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDK06()
	Local nOpc := 0
	Local cMsg := ''
	Local cTitulo := ''
	cTitulo := 'Compatibilizador'
	cMsg := 'Esta rotina irá compatibilizar os parâmetros do grupo MNT700 que pertencem a rotina de Consistências Lógicas (MNTA700), '
	cMsg += 'neste processo será verificado se existem os parâmetros [ Filial de ] e [ Filial até ], '
	cMsg += 'caso não exista este dois parâmetros, esta rotina irá criá-los agora.'
	nOpc := Aviso( cTitulo, cMsg, { 'Prosseguir', 'Voltar' }, 2, 'Consistências Lógicas' )
	If nOpc == 1
		FWMsgRun(,{|| SDK06Proc()},,'Aguarde, compatibilizando...')
	Endif
Return
//------------------------------------------------------------------------
// Rotina | SDK06Proc  | Autor | João Miguel Gonçalves | Data | 18/04/2014
//------------------------------------------------------------------------
// Descr. | Rotina de processamento para criar os parâmetros no SX1
//        | conforme grupo MNT700.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function SDK06Proc()
	Local i := 0
	Local nSizeFil := 0
	Local lExist := .F.	
	Local cSeq := ''
	Local cMvCh := ''
	Local cMvPar := ''
   Local cMvPar01 := ''
   Local cMvPar02 := ''
	Local cX1_GRUPO := ''
	Local cX1_ORDEM := ''
	Local cX1_VALID := ''
	Local cX1_VARIAVL := '0'
	Local cMVSDK06 := ''
	Local cX6_CONTEUD := ''	
	Local aP := {}
	Local aHelp := {}
	cMVSDK06 := 'MV_SDK06'
	nSizeFil   := Iif( FindFunction( 'FWSizeFilial' ), FWSizeFilial(), Len( TQP->TQP_FILIAL ) )
	cX1_GRUPO  := PadR( 'MNT700', Len( SX1->X1_GRUPO ) )
	SX1->( dbSetOrder( 1 ) )
	SX1->( dbSeek( cX1_GRUPO ) )
	While .NOT. SX1->( EOF() ) .And. SX1->X1_GRUPO == cX1_GRUPO
		If 'FILIAL' $ Upper( RTrim( SX1->X1_PERGUNT ) )
			lExist := .T.
		Endif
		cX1_ORDEM := SX1->X1_ORDEM
		cX1_VARIAVL := Soma1( cX1_VARIAVL )
		SX1->( dbSkip() )
	End
	If .NOT. lExist
		cSeq := Soma1( cX1_ORDEM )
		cMvPar01 := 'mv_par' + cSeq
		cSeq := Soma1( cSeq )
		cMvPar02 := 'mv_par' + cSeq
		cX1_VALID := '(' + cMvPar02 + '>=' + cMvPar01 + ')'
		AAdd( aP, { 'Filial de' , 'C', nSizeFil, 0, 'G', ''       , 'SM0_01', '', '', '', '', '' } )
		AAdd( aP, { 'Filial ate', 'C', nsizeFil, 0, 'G', cX1_VALID, 'SM0_01', '', '', '', '', '' } )
		AAdd( aHelp, { 'Informe a partir de qual filial quer',' processar.' } )
		AAdd( aHelp, { 'Informe até qual filial quer processar.' } )
		For i := 1 To Len( aP )
			cX1_ORDEM := Soma1( cX1_ORDEM )
			cMvPar := 'mv_par' + cX1_ORDEM
			cX1_VARIAVL := Soma1( cX1_VARIAVL )
			cMvCh := 'mv_ch' + cX1_VARIAVL
			PutSx1( 	cX1_GRUPO,;
						cX1_ORDEM,;
						aP[i,1],aP[i,1],aP[i,1],;
						cMvCh,;
						aP[i,2],;
						aP[i,3],;
						aP[i,4],;
						0,;
						aP[i,5],;
						aP[i,6],;
						aP[i,7],;
						'',;
						'',;
						cMvPar,;
						aP[i,8],aP[i,8],aP[i,8],;
						'',;
						aP[i,9],aP[i,9],aP[i,9],;
						aP[i,10],aP[i,10],aP[i,10],;
						aP[i,11],aP[i,11],aP[i,11],;
						aP[i,12],aP[i,12],aP[i,12],;
						aHelp[i],;
						{},;
						{},;
						'')
			cX6_CONTEUD += Upper( cMvPar ) + '|'
		Next i	
		cX6_CONTEUD := SubStr( cX6_CONTEUD, 1, Len( cX6_CONTEUD )-1 )
		If .NOT. GetMV( cMVSDK06, .T. ) 
			CriarSX6( cMVSDK06, 'C', 'NOME DA VARIAVEL P/ FILIAL DE/ATE NO MNT700 DO SX1 PARA SER UTILIZADO NO PONTO DE ENTRADA MNTA7003. Rotina SDK06.prw', cX6_CONTEUD)
		Endif
		MsgInfo( 'Compatibilização efetuada.', 'Compatibilizador' )
	Else
		MsgInfo( 'Não houve compatibilização.', 'Compatibilizador' )
	Endif
Return

//-----------------------------------------------------------------------
// Rotina | SDK06Upd   | Autor | João Miguel Gonçalves| Data | 25.03.2014
//-----------------------------------------------------------------------
// Descr. | Rotina de update.
//-----------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//-----------------------------------------------------------------------
User Function SDK06Upd()
	Local cModulo := 'MNT'
	Local bPrepar := {|| U_UpdSDK06() }
	Local nVersao := 1
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return
//-----------------------------------------------------------------------
// Rotina | UpdSDK06   | Autor | João Miguel Gonçalves| Data | 25.03.2014
//-----------------------------------------------------------------------
// Descr. | Rotina auxiliar do update.
//-----------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//-----------------------------------------------------------------------
User Function UpdSDK06()
	aSX3 := {}
	aHelp := {}
	// SX3
	AAdd(aSX3,{"TQP",NIL,"TQP_BRANCH","C",Len(TQP->TQP_FILIAL),0,;
	"Filial Placa","Filial Placa","Filial Placa",;
	"Filial da placa veículo","Filial da placa veículo","Filial da placa veículo",;
	"@!","","€€€€€€€€€€€€€€ ","","",0,"þÀ","","","U","N","V","R","","","","","","","","","","","","","","","N","N","",""})

	//Help
	AAdd(aHelp,{"TQP_BRANCH","Filial da placa do veículo, campo específico para a rotina de consistências lógicas."})
Return