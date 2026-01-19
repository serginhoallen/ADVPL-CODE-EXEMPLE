#Include "PROTHEUS.CH"

/*/
Browse com as provas dos funcionarios e chefias.
/*/

User Function IPS067

	Private cCadastro := "Teste Demissional"
	
	Private aRotina := { { "Pesquisar" , "AxPesqui", 0, 1 } ,;
			             { "Visualizar", "AxVisual", 0, 2 } ,;
			             { "Incluir"   , "AxInclui", 0, 3 } ,;
			             { "Alterar"   , "AxAltera", 0, 4 } ,;
			             { "Excluir"   , "AxDeleta", 0, 5 } ,;
			             { "Legenda"   , "U_IPS67Leg", 0, 5 } }

	Private cDelFunc := ".T."

	AcessaPerg("IPS067")
	Set Key VK_F12 To IpsPerg()
	Pergunte("IPS067",.F.)

	dbSelectArea("ZZG")
	dbSetOrder(1)
	
	mBrowse( 6,1,22,75,"ZZG",,,,,,U_IPS67Leg())
	Set Key VK_F12 To

Return

/*
Faz a montagem da legenda.
*/

User Function IPS67Leg( nReg )

	Local uRetorno := .T.
	Local aLegenda := { 	{ "BR_VERDE"   , "Nao Respondido"         },; 
							{ "BR_AMARELO" , "Respondido Funcionario" },;
							{ "BR_PRETO"   , "Respondido Chefia"      },;
							{ "BR_VERMELHO", "Respondido Ambos"       },; 
							{ "BR_AZUL"    , "Em Andamento"           } }
	
	If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
		uRetorno := {}
		Aadd(uRetorno, { "ZZG_STATUS == '0'", aLegenda[1][1] } )
		Aadd(uRetorno, { "ZZG_STATUS == '1'", aLegenda[2][1] } )
		Aadd(uRetorno, { "ZZG_STATUS == '2'", aLegenda[3][1] } )
		Aadd(uRetorno, { "ZZG_STATUS == '3'", aLegenda[4][1] } )
		Aadd(uRetorno, { "ZZG_STATUS == '4'", aLegenda[5][1] } )
	Else
		BrwLegenda( cCadastro, "Legenda", aLegenda )
	Endif

	//opcoes do campo ZZG_STATUS
	//0=Nao Resp;1=Resp.Func.;2=Resp.Chef.;3=Resp.Ambos;4=Em Andamento
Return uRetorno


/*
Ajusta as perguntas
*/
Static Function AcessaPerg( _cPerg )

	//cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,cVar01,cDef01,cDefSpB1,cDefEng1,cCnt01, cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3, cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5, aHelpPor,aHelpEng,aHelpSpa,cHelp
	PutSx1( _cPerg, "01", "Inclui apenas demitidos ?", " ", " ", "mv_ch1", "C", 01, 0, 0, "C",  "Pertence('12')", "", "", "", "mv_par01", "Sim", "", "", "", "Nao", "", "", "", "", "", "", "", "", "", "", "", "", "", "")
	
Return


/*
Executa o pergunte no F12
*/
Static Function IpsPerg()
pergunte(PADR("IPS067",10),.T.)
