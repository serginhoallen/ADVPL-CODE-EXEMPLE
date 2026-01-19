		//Processo para salvar relatório como imagem
		
		aCaminho        := {"\\192.168.1.8\teste.jpg"}
		filepath        := "\192.168.1.8"
		nwidthpage      := 630
		nheightpage     := 870
		
		aFiles := Directory(aCaminho[1])
		For i:=1 to Len(aFiles)
			fErase("\\192.168.1.8\"+aFiles[1])
		Next i
		
		oPrint:SaveAllAsJpeg(filepath,nwidthpage,nheightpage,100)   //Gera arquivos JPEG na Pasta \Protheus_data\Images\
		
		aFiles := {}
		aFiles := Directory(aCaminho[1])
		
		//Visualizacao e finalizacao do relatorio
		
		oPrint:Setup()
		oPrint:Preview()
		oPrint:EndPage()
		MS_FLUSH()
		
		If MV_PAR03 = 1               //Envia E-mail
			EMAIL()
		EndIF
		
		Return
