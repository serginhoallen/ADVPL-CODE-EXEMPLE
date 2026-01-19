Static Function xFSAtuSX3(cLfAlias)
	Local aEstrut   := {}
	Local aSX3      := {}
	Local cAlias    := ""
	Local cAliasAtu := ""
	Local cSeqAtu   := ""
	Local nI        := 0
	Local nJ        := 0
	Local nPosArq   := 0
	Local nPosCpo   := 0
	Local nPosOrd   := 0
	Local nPosSXG   := 0
	Local nPosTam   := 0
	Local nPosVld   := 0
	Local nSeqAtu   := 0
	Local nTamSeek  := Len( SX3->X3_CAMPO )




	AutoGrLog( STR0055 + " SX3" + CRLF ) //"Ínicio da Atualização"

	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
				{ "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
				{ "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
				{ "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
				{ "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
				{ "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
				{ "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

	//
	// Campos Tabela YA2
	//
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'FILIAL'															, ; //X3_CAMPO
	    TamSX3("E1_FILIAL")[3]																		, ; //X3_TIPO
		TamSX3("E1_FILIAL")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_FILIAL")[2]																		, ; //X3_DECIMAL
		"Filial"	                                                            , ; //X3_TITULO
		"Filial"						    									, ; //X3_TITSPA
		"Filial"															    , ; //X3_TITENG
		"Filial do Sistema"												        , ; //X3_DESCRIC
		"Filial do Sistema"												        , ; //X3_DESCSPA
		"Filial do Sistema"												        , ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		''																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'PREFIXO'															, ; //X3_CAMPO
	    TamSX3("E1_PREFIXO")[3]																		, ; //X3_TIPO
		TamSX3("E1_PREFIXO")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_PREFIXO")[2]																		, ; //X3_DECIMAL
		"Prefixo"	                                                                , ; //X3_TITULO
		"Prefixo"		    				    									, ; //X3_TITSPA
		"Prefixo"			    												    , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME


	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'NUM'															, ; //X3_CAMPO
	    TamSX3("E1_NUM")[3]																		, ; //X3_TIPO
		TamSX3("E1_NUM")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_NUM")[2]																		, ; //X3_DECIMAL
		"Titulo"	                                                                , ; //X3_TITULO
		"Titulo"						    									    , ; //X3_TITSPA
		"Titulo"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'PARCELA'															, ; //X3_CAMPO
	    TamSX3("E1_PARCELA")[3]																		, ; //X3_TIPO
		TamSX3("E1_PARCELA")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_PARCELA")[2]																		, ; //X3_DECIMAL
		"Parcela"	                                                                , ; //X3_TITULO
		"Parcela"						    									    , ; //X3_TITSPA
		"Parcela"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'TIPO'															, ; //X3_CAMPO
	    TamSX3("E1_TIPO")[3]																		, ; //X3_TIPO
		TamSX3("E1_TIPO")[1]																		, ; //X3_TAMANHO
		TamSX3("E1_TIPO")[2]																		, ; //X3_DECIMAL
		"Tipo"	                                                                , ; //X3_TITULO
		"Tipo"						    									    , ; //X3_TITSPA
		"Tipo"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'FORNECE'															, ; //X3_CAMPO
	    TamSX3("E2_FORNECE")[3]																		, ; //X3_TIPO
		TamSX3("E2_FORNECE")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_FORNECE")[2]																		, ; //X3_DECIMAL
		"Fornecedor"	                                                                , ; //X3_TITULO
		"Fornecedor"						    									    , ; //X3_TITSPA
		"Fornecedor"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'LOJA'															, ; //X3_CAMPO
	    TamSX3("E2_LOJA")[3]																		, ; //X3_TIPO
		TamSX3("E2_LOJA")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_LOJA")[2]																		, ; //X3_DECIMAL
		"Loja"	                                                                , ; //X3_TITULO
		"Loja"						    									    , ; //X3_TITSPA
		"Loja"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'VENCTO'															, ; //X3_CAMPO
	    TamSX3("E2_VENCTO")[3]																		, ; //X3_TIPO
		TamSX3("E2_VENCTO")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_VENCTO")[2]																		, ; //X3_DECIMAL
		"Vecimento"	                                                                , ; //X3_TITULO
		"Vecimento"						    									    , ; //X3_TITSPA
		"Vecimento"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'VENCREA'															, ; //X3_CAMPO
	    TamSX3("E2_VENCREA")[3]																		, ; //X3_TIPO
		TamSX3("E2_VENCREA")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_VENCREA")[2]																		, ; //X3_DECIMAL
		"Vencimento Real"	                                                                , ; //X3_TITULO
		"Vencimento Real"						    									    , ; //X3_TITSPA
		"Vencimento Real"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'VENCNEW'															, ; //X3_CAMPO
	    TamSX3("E2_VENCREA")[3]																		, ; //X3_TIPO
		TamSX3("E2_VENCREA")[1]																		, ; //X3_TAMANHO
		TamSX3("E2_VENCREA")[2]																		, ; //X3_DECIMAL
		"Novo Vecimento  "	                                                                , ; //X3_TITULO
		"Novo Vecimento  "						    									    , ; //X3_TITSPA
		"Novo Vecimento  "															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'RECNO'															, ; //X3_CAMPO
	    'N'	, ; //X3_TIPO
		9	, ; //X3_TAMANHO
		0	, ; //X3_DECIMAL
		"Registro SE2"	                                                                , ; //X3_TITULO
		"Registro SE2"						    									    , ; //X3_TITSPA
		"Registro SE2"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'USUARIO'															, ; //X3_CAMPO
	    'C'					, ; //X3_TIPO
		15		, ; //X3_TAMANHO
		0										, ; //X3_DECIMAL
		"Novo Vecimento  "	                                                                , ; //X3_TITULO
		"Novo Vecimento  "						    									    , ; //X3_TITSPA
		"Novo Vecimento  "															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'DATAALT'															, ; //X3_CAMPO
	    'D'					, ; //X3_TIPO
		8		, ; //X3_TAMANHO
		0										, ; //X3_DECIMAL
		"Data da Alteracao"	                                                                , ; //X3_TITULO
		"Data da Alteracao"						    									    , ; //X3_TITSPA
		"Data da Alteracao"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	aAdd( aSX3, { ;
		cLfAlias																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		right(cLfAlias,2) +'_'+'HORAALT'															, ; //X3_CAMPO
	    'C'					, ; //X3_TIPO
		8		, ; //X3_TAMANHO
		0										, ; //X3_DECIMAL
		"Hora da Alteracao"	                                                                , ; //X3_TITULO
		"Hora da Alteracao"						    									    , ; //X3_TITSPA
		"Hora da Alteracao"															        , ; //X3_TITENG
		""												                        , ; //X3_DESCRIC
		""												                        , ; //X3_DESCSPA
		""						   						                        , ; //X3_DESCENG
		''   																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																	    , ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		} ) //X3_PYME
	nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
	nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

	aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

	oProcess:SetRegua2( Len( aSX3 ) )

	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	cAliasAtu := ""

	For nI := 1 To Len( aSX3 )

		//
		// Verifica se o campo faz parte de um grupo e ajusta tamanho
		//
		If !Empty( aSX3[nI][nPosSXG] )
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					AutoGrLog( STR0061 + aSX3[nI][nPosCpo] + STR0062 + ; //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
					STR0063 + SXG->XG_GRUPO + "]" + CRLF ) //" por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf

		SX3->( dbSetOrder( 2 ) )

		If !( aSX3[nI][nPosArq] $ cAlias )
			cAlias += aSX3[nI][nPosArq] + "/"
			aAdd( aArqUpd, aSX3[nI][nPosArq] )
		EndIf

		If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
			Conout("Campo --> " + AllToChar(aSX3[nI][nPosCpo]))
			//
			// Busca ultima ocorrencia do alias
			//
			If ( aSX3[nI][nPosArq] <> cAliasAtu )
				cSeqAtu   := "00"
				cAliasAtu := aSX3[nI][nPosArq]

				dbSetOrder( 1 )
				SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
				dbSkip( -1 )

				If ( SX3->X3_ARQUIVO == cAliasAtu )
					cSeqAtu := SX3->X3_ORDEM
				EndIf

				nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
			EndIf

			nSeqAtu++
			cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

			RecLock( "SX3", .T. )
			For nJ := 1 To Len( aSX3[nI] )
				If nJ == nPosOrd  // Ordem
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
					Conout("Campo --> " + AllToChar(aEstrut[nJ][1]))
				ElseIf aEstrut[nJ][2] > 0
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

			AutoGrLog( STR0064 + aSX3[nI][nPosCpo] ) //"Criado campo "

		EndIf

		oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."

	Next nI

	AutoGrLog( CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

