User Function C2PCPC01()

Local aParam := {}

Local _dData := ctod('  /  /    ')

If ParamBox(; 
	{ {1,"Nr.OP De",space(tamSx3('C2_NUM')[1]),"","","","",tamSx3('C2_NUM')[1],.F.},;
	  {1,"Nr.OP Ate",space(tamSx3('C2_NUM')[1]),"","","","",tamSx3('C2_NUM')[1],.F.},;
	  {1,"Local De",space(tamSx3('C2_LOCAL')[1]),"","","","",tamSx3('C2_LOCAL')[1],.F.},;
	  {1,"Local Ate",space(tamSx3('C2_LOCAL')[1]),"","","","",tamSx3('C2_LOCAL')[1],.F.},;
	  {1,"Data Produção",_dData,"","","","",80,.F.},;
	  {2,"Situação PCP",1, {" ","Suspensa", "Normal"}, 50,'.T.',.F.},; 
	  {1,"Pedido Venda",CriaVar("C2_PEDV2",.F.),"","","","",tamSx3('C2_PEDV2')[1],.F.},;
	  {1,"Cliente PCP",CriaVar("C2_CLIENT2",.F.),"","","","",tamSx3('C2_CLIENT2')[1],.F.},;
	  {1,"Nome Cliente",CriaVar("C2_NOMCLI",.F.),"","","","",80,.F.};
	},"Alteração de Ordem de Produção",@aParam,,,,,,,,.F.,.F.)
	
	
	if MsgYesNo(OemToAnsi("Confirma alteração da OP "+aparam[1]+" ?"), OemToAnsi("Atenção")) 
		lFez := .F.
		dbSelectarea('SC2');dbSetorder(1)
		dbSeek(xFilial('SC2')+aParam[1],.T.)
		while !eof() .and. SC2->C2_FILIAL == xFilial('SC2') .and. SC2->C2_NUM >= aParam[1] .and. SC2->C2_NUM <= aParam[2]
		
			if SC2->C2_LOCAL >= aParam[3] .and. SC2->C2_LOCAL <= aParam[4]
				lFez := .T.
				
				cSit := ''
				if alltrim(aParam[6]) == 'Suspensa'
					cSit := 'U'
				elseif alltrim(aParam[6]) == 'Normal'
					cSit := 'N'
				endif
				dbSelectArea('SC2')
				reclock('SC2',.F.)
				SC2->C2_DTPRO	:= aParam[5]
				SC2->C2_SIT		:= cSit
				SC2->C2_PEDV2	:= aParam[7]
				SC2->C2_CLIENT2	:= aParam[8]
				SC2->C2_NOMCLI	:= aParam[9]
				msUnlock('SC2')
			endif
		
			dbSelectarea('SC2')
			dbSkip()
		end
	    if !lFez
			Aviso( "Aviso!", "Ordens de Producao Não Encontradas Para Alteração!", { "Ok" }, 2 )
		else
			Aviso( "Aviso!", "Ordens de Producao Alteradas com Sucesso!", { "Ok" }, 2 )
		endif
	endif

EndIF

Return