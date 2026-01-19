#Include 'Protheus.ch'

User Function GCTPEDCPO()
	Local aRet := {}
	Local aCampos := {}
	
	// aCampos := aClone( fCampos() )
	aCampos := fCampos()
	
	//não utilizar, Everson da Costa Almeida
	aRet := { 	{ "C5_FECENT", "C5_MENNOT1", "C5_MENNOTA", "C5_MAVISO", "C5_MAVISOF", "C5_TRANSP", "C5_EMPENH", "C5_NTEMPEN", "C5_DESCONT" },;
				  aCampos }

Return aRet

Static Function fCampos()
	
	Local aCampos := {}

	dbSelectArea( "SX3" )
	SX3->( dbSetOrder( 1 ) )
	
	SX3->( MsSeek( "SC6" ) )
	
	While !SX3->( EoF() ) .And. ( SX3->X3_ARQUIVO == "SC6" )
		
		If X3USO( SX3->X3_USADO ) .And. cNivel >= SX3->X3_NIVEL .And. UPPER(SX3->X3_VISUAL) != 'V'
			
			AADD( aCampos, SX3->X3_CAMPO /*nomecampo*/ )

		Endif
		
		SX3->( dbSkip() )
		
	End
	
Return aCampos