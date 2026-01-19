#Include 'Protheus.ch'

User Function HDPEST02()


	Local _cMes := Strzero(MONTH(DDatabase),2)
	Local lValid := .T.
	Local nHandle := FT_FUse("C:\temp\hda\Transf_"+_cMes+".csv")
	Local cLin := ""
	Local aTrans := {}
	Local cArmTranf := "97"
	
	Private lMsErroAuto := .F.
	Private aAuto := {}
	
	
	If nHandle > -1
		FT_FGoTop()
		
		While !FT_FEOF()
			
			cLin := FT_FReadLn()
			
			
			If !Empty(cLin)
				_aTemp := Separa(cLin,";")
				If aScan(aTrans,{|x| x[1] == _aTemp[1]}) == 0 //já existe o produto lançado
					AADD(aTrans, _aTemp)
				Else
					msgAlert("Produto "+alltrim(_aTemp[1]) + " está duplicado, registro será desconsiderado.","Duplicado")
				Endif
			Endif
			
			FT_FSKIP()
		
		EndDo
	EndIf
	FT_FUSE()

	//Inciaa transferencia e todos os produtos
	
	
	
	cNumDoc := "TR"+_cMes+"0000"
	
	For nx := 1 to Len(aTrans)

		
		
		cNumDoc 	:= Soma1(cNumDoc)
		aAuto := {}
	
	
		lMsErroAuto := .F.
		aadd(aAuto,{cNumDoc,dDataBase})
	
		cProduto 	:= Padr(aTrans[nx][1],TamSx3("B1_COD")[1])
		
		//ConOut(cProduto)
		DbSelectArea("SB1")
		DbSetOrder(1)
		MsSeek(xfilial("SB1")+cProduto)
		
		DbSelectArea("SB2")
		If !SB2->(DBSEEK(xFilial("SB2") +  cProduto + cArmTranf ))
			CriaSB2( SB1->B1_COD, cArmTranf)
		Endif
		
		DbSelectArea("SB9")
		If !DbSeek(xFilial("SB9")+cProduto)
			 
			If Reclock("SB9", .T.) //Gera registro na SB9
				SB9->B9_FILIAL	:= xFilial("SB9")
				SB9->B9_COD		:= cProduto
				SB9->B9_DATA	:= CTOD("")
				SB9->B9_LOCAL	:= cArmTranf
				SB9->B9_QINI	:= 0
				SB9->B9_VINI1	:= 0
				MsUnlock()
			EndIf
			DbCloseArea("SB9")
		EndIf
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		MsSeek(xfilial("SB1")+cProduto)
		
		cProduto 	:= SB1->B1_COD
		cDescProd   := SB1->B1_DESC
		cUm         := SB1->B1_UM
		nQuant      := Val(StrTran(aTrans[nx][2],",","."))
		cArmOri     := "01"
		cArmDest    := cArmTranf
				
		aItem := {}
		
		//Itens
		aadd(aItem,cProduto)  			//D3_COD				Código do Produto Origem
		aadd(aItem,cDescProd)   		//D3_DESCRI				Descrição do Produto Origem
		aadd(aItem,cUm)  				//D3_UM					Unidade de Medida Origem
		aadd(aItem,cArmOri)     		//D3_LOCAL				Armazém de Origem
		aadd(aItem,criavar("D3_LOCALIZ"))//D3_LOCALIZ			Endereço de Origem
		aadd(aItem,cProduto)    		//D3_COD				Código do Produto de Destino
		aadd(aItem,cDescProd)   		//D3_DESCRI				Descrição do Produto de Destino
		aadd(aItem,cUm)  				//D3_UM					Unidade de Medida de Destino
		aadd(aItem,cArmDest)    		//D3_LOCAL				Armazém de Destino
		aadd(aItem,criavar("D3_LOCALIZ"))			//20160510    //D3_LOCALIZ			Endereço de Destino
		aadd(aItem,"")          		//D3_NUMSERI			Número de Série
		aadd(aItem,criavar("D3_LOTECTL"))				//D3_LOTECTL  			Lote de Origem
		aadd(aItem,"")         			//D3_NUMLOTE
		aadd(aItem,criavar("D3_DTVALID"))			//D3_DTVALID			Validade Origem
		aadd(aItem,0)					//D3_POTENCI			Potência
		aadd(aItem,nQuant) 				//D3_QUANT				Quantidade
		aadd(aItem,0)					//D3_QTSEGUM			Segunda Quantidade
		aadd(aItem,criavar("D3_ESTORNO"))	//D3_ESTORNO			Estorno
		//aadd(aItem,"")         		//D3_NUMSEQ 			Número de Sequência
		aadd(aItem,criavar("D3_NUMSEQ"))    //D3_NUMSEQ 			Número de Sequência //criavar("D3_NUMSEQ")
		aadd(aItem,criavar("D3_LOTECTL"))				//D3_LOTECTL			Lote de Destino
		aadd(aItem,criavar("D3_DTVALID"))			//D3_DTVALID			Validade de Destino
		aadd(aItem,criavar("D3_ITEMGRD"))	//D3_ITEMGRD			Item Grade
		
		
		//Alimenta aAuto com itens
		aadd(aAuto,aItem)
	//Next
		
		DBSELECTAREA("SD3")
			
		MSExecAuto({|x,y| mata261(x,y)},aAuto,3) //INCLUSAO
			
		If !lMsErroAuto		//INCLUIU
			//ConOut("OK")
			//msgAlert("Transferencia OK")
			LogErro(cProduto+ " -  "+ "OK")
		Else
			MostraErro()
			//ConOut("Falhou")
			LogErro(cProduto+ " -  "+ "Falhou")
			//msgAlert("Transferencia Falhou")
				
		Endif
			
	Next

	msgAlert("Processo Encerrado")
Return



//armazena mensagens de erro mostradas na tela do coletor, para futura analise
Static function LogErro(_sTexto)
	
	_sArqLog := "C:\temp\hda\Transf_erros.log"
	
	if file (_sArqLog)
		_nHdl = fopen(_sArqLog, 1)
	else
		_nHdl = fcreate(_sArqLog, 0)
	endif
	fseek (_nHdl, 0, 2)  // Encontra final do arquivo
	fwrite (_nHdl, TIME() + " - "+ _sTexto + chr (13) + chr (10))
	fclose (_nHdl)
	
	
Return
