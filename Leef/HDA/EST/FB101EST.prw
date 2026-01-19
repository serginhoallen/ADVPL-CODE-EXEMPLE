#include "totvs.ch"
#Include "protheus.ch"
#Include "topconn.ch"
#Include "rwmake.ch"
#Include "fileio.ch"

User Function _101EST(aDadEtq)
	
	Local aDadEtq := {}
	Local nI		
	Local nTpEtq := 3
	Local nCopias := 3
	//1=Lote(Grande), 2=Prod acabado,3=Lote(Pequena)
	If MsgYesNo("Lote Pequena?")
		nTpEtq  := 3
	Else	
		nTpEtq  := 1
	EndIf	
		
	dbSelectArea("SB1")	
	SB1->(dbSetOrder(1))
	SB1->(dbSeek(xFilial("SB1") + '005000010101010101040302010101'))
		
	dbSelectArea("CB0")
	CB0->(dbSetOrder(1))
	CB0->(dbSeek(xFilial("CB0") + '0000002618'))
	
	// Etiquetas Lote
	// Desc, CodBar, Lote
	If nTpEtq == 1
		For nI := 1 To nCopias
			aAdd(aDadEtq,{Alltrim(SB1->B1_HDESCR),Alltrim(CB0->CB0_CODETI),Alltrim(CB0->CB0_LOTE)})
		Next
	ElseIf nTpEtq == 2
			
	// Etiqueta 2
		aAdd(aDadEtq,   {CB0->CB0_CODETI}) // Codigo produto	
			
		
	/*
		aAdd(aDadEtq,{Alltrim("001STD010101010101010101010101"),; // Codigo produto
					  Alltrim("35W"),;    // Potencia
					  Alltrim("220Vac"),; // Tensao
					  Alltrim("60Hz"),;   // Frequencia
					  Alltrim("IP20"),;   // Grau de protecao
					  Alltrim("220Vac"),; 
-40 a 50
					  Alltrim(CB0->CB0_CODETI)})	// Codigo de barras
		*/
	Else
		For nI := 1 To nCopias
			aAdd(aDadEtq, {Alltrim(CB0->CB0_CODETI),Alltrim(SB1->B1_COD)} ) // Codigo produto
			
			//aAdd(aDadEtq,{CB0->CB0_CODETI})
		Next nI			
	EndIf	
					
	U_FB101EST(aDadEtq,nTpEtq)
					
Return


/*/{Protheus.doc} FB101EST
Impressão de etiquetas PA.
No Protheus_data foi criada as pasta bat\img. Nesta pasta estão contidos os arquivos necesários para a impressao da etiquetas do produto acabado.
* Os arquivos "fb101est.bat" e "fb101est.tmp" não devem ser removidos ou renomeados, ele servem de base para a impressão da etiqueta de PA.
** As pastas com as numerações contidas neste diretório, podem ser apagadas sempre que necessário.

*** As etiquetas 1=Lote(Grande) e 3=Lote(Pequena) foram descontinuadas, pois, não sera utilizado mais o controle de lote e sublote.

@type function
@author Bruno Silva.
@since 13/10/2016
@version 1.0
@param aDadEtq, array, Dados da etiq.
@param nTpEtq, numérico, Codigo etiq.: 1=Lote(Grande), 2=Prod acabado,3=Lote(Pequena)
@param cNomArq, caracter, Nome do arquivo que sera gerado.
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB101EST(aDadEtq,nTpEtq,cNomArq)
		
	Local _nHdl     := 0   // "Handle" para arquivo	
	Local cQry	
	Local _cCmd := ""
	Local nCop
	Local nI
	Local nPos
	Local aDescPrd := {}
	Local cModEtq 
	Local nTent := 0
	Local cIpNum
	Local cPasta
	Default cNomArq := ""
		
	Private cEnt	  := CHR(13) + CHR(10)
	Private _cComando := ""		
		
	//-- Etiqueta  Lote Grande
	If nTpEtq == 1
		cModEtq := "L"  // L=Lote Normal;P=Lote Pequena;A=Prod. Acabado;T=Transporte
		
		cIpNum  := StrTran(Right(Alltrim(GetClientIP()),3),".","") //ultimos digitos do IP local		
		cPasta  := cIpNum
		// Cria pasta no servidor
		If ! ExistDir( "\BAT\" + cIpNum )
			MakeDir( "\BAT\" + cIpNum )
			//WinExec("copy \\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\img\fb101est.bat \\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\img\"+ cIpNum)
			__CopyFile("\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\fb101est.bat", "\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\"+cIpNum+"\fb101est.bat")		
		EndIf
				
		nPos := 1 // posicao da coluna
		For nI := 1 To Len(aDadEtq)					
			
			lPrint := nI == Len(aDadEtq) .Or. nPos == 3
		
			If nPos == 1
				_cComando := 'I8,A,001' + cEnt
				_cComando += 'Q184,024' + cEnt
				_cComando += 'q831' + cEnt
				_cComando += 'rN' + cEnt
				_cComando += 'S2' + cEnt
				_cComando += 'D15' + cEnt
				_cComando += 'ZT' + cEnt
				_cComando += 'JF' + cEnt
				_cComando += 'O' + cEnt
				_cComando += 'R0,0' + cEnt
				_cComando += 'f100' + cEnt
				_cComando += 'N' + cEnt
			EndIf	
				
			If nPos == 1
				// 1							
				_cComando += 'A829,161,2,2,1,1,N,"' + SubStr(aDadEtq[nI,1],1,20) +'"'+ cEnt  // "1DescricaoDoProduto1"
				If Len(aDadEtq[nI,1]) > 20
					_cComando += 'A829,140,2,2,1,1,N,"' + SubStr(aDadEtq[nI,1],21,20) +'"'+ cEnt //1DescricaoDoProduto2
				EndIf	
				_cComando += 'B825,117,2,1,2,6,56,B,"'+ aDadEtq[nI,2] +'"'+ cEnt // 1234567890
				_cComando += 'A776,29,2,2,1,1,N,"'    + aDadEtq[nI,3] +'"'+ cEnt // 1CB0_LOTE1	
				nPos := 2
			ElseIf nPos == 2
				// 2
				_cComando += 'A541,161,2,2,1,1,N,"' + SubStr(aDadEtq[nI,1],1,20) +'"'+ cEnt // "2DescricaoDoProduto1"
				If Len(aDadEtq[nI,1]) > 20
					_cComando += 'A541,140,2,2,1,1,N,"' + SubStr(aDadEtq[nI,1],20,40) +'"'+ cEnt // "2DescricaoDoProduto2"
				EndIf					
				_cComando += 'B534,117,2,1,2,6,56,B,"'+ aDadEtq[nI,2] +'"'+ cEnt // "2234567890"
				_cComando += 'A487,23,2,2,1,1,N,"'+ aDadEtq[nI,3] +'"'+ cEnt     // "2CB0_LOTE1" 
				nPos := 3
			ElseIf nPos == 3
				// 3
				_cComando += 'A246,161,2,2,1,1,N,"' + SubStr(aDadEtq[nI,1],1,20) +'"'+ cEnt // 3DescricaoDoProduto1
				If Len(aDadEtq[nI,1]) > 20
					_cComando += 'A246,139,2,2,1,1,N,"' + SubStr(aDadEtq[nI,1],20,40) +'"'+ cEnt	 // 3DescricaoDoProduto2
				EndIf					
				_cComando += 'B240,117,2,1,2,6,56,B,"'+ aDadEtq[nI,2] +'"'+ cEnt // 3234567890				
				_cComando += 'A193,22,2,2,1,1,N,"'+ aDadEtq[nI,3] +'"'+ cEnt		// 3CB0_LOTE1
				nPos := 1
			EndIf	
			
			If lPrint			
				_cComando += 'P1'+ cEnt
					
				MemoWrite("C:\TEMP\cComando.txt", _cComando)								
				ferase ("\bat\"+cIpNum+"\FB101EST.TMP")
				Sleep(GetMV("FB_ETQTP1I"))												
				_nHdl = fcreate("\bat\"+cIpNum+"\FB101EST.TMP", 0)		
				fwrite (_nHdl, _cComando)
				fclose (_nHdl)
				//_cCmd := " start /min " 									
				//_cCmd := "\\" + Alltrim(GetMV("MV_HETQIPL")) + "\bat\FB101EST.bat " + Alltrim(GetMV("MV_HETQLOT"))  //"\\192.168.10.53\TLP2844"
				//_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\FB101EST.bat " + U_FBZEBIMP(cModEtq,.F.) //"\\192.168.10.53\TLP2844"
				_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\"+ cIpNum+"\FB101EST.bat " + cIpNum +" "+ U_FBZEBIMP(cModEtq,.F.)  //"\\192.168.10.53\TLP2844"
				//        \\192.168.10.20\bat\FB101EST.bat \\192.168.10.53\TLP2844"				
				WinExec(_cCmd)
				MemoWrite("C:\TEMP\Winexec.txt", _cCmd)

				Sleep(GetMV("FB_ETQTP1F"))
			EndIf		
		Next
	
	//-- Etiqueta  Lote Pequena
	ElseIf nTpEtq == 3							
		cModEtq := "P" // L=Lote Normal;P=Lote Pequena;A=Prod. Acabado;T=Transporte
		cFileiras := U_FBZEBIMP(cModEtq,.T., funname())
		nPos := 1 // posicao da coluna
		
		cIpNum  := StrTran(Right(Alltrim(GetClientIP()),3),".","") //ultimos digitos do IP local		
		cPasta  := cIpNum
		// Cria pasta no servidor
		If ! ExistDir( "\BAT\" + cIpNum )
			MakeDir( "\BAT\" + cIpNum )
			//WinExec("copy \\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\img\fb101est.bat \\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\img\"+ cIpNum)
			__CopyFile("\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\fb101est.bat", "\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\"+cIpNum+"\fb101est.bat")		
		EndIf
				
		For nI := 1 To Len(aDadEtq)								
			lPrint := nI == Len(aDadEtq) .Or. nPos == 3		
			If nPos == 1
				_cComando := 'I8,A,001' + cEnt
				_cComando += 'Q56,024' + cEnt
				_cComando += 'q831' + cEnt
				_cComando += 'rN' + cEnt
				_cComando += 'S2' + cEnt
				_cComando += 'D15' + cEnt
				_cComando += 'ZT' + cEnt
				_cComando += 'JF' + cEnt
				_cComando += 'O' + cEnt
				_cComando += 'R160,0' + cEnt
				_cComando += 'f100' + cEnt
				_cComando += 'N' + cEnt				
			EndIf
			
			If 	cFileiras == "1"
				nPos := 2
				lPrint := .T.
			EndIf

			If nPos == 1
				_cComando += 'B474,40,2,1,1,3,21,N,"'+ aDadEtq[nI,1] +'"'+ cEnt
				_cComando += 'A476,14,2,1,1,1,N,"'+ aDadEtq[nI,1] +'"'+ cEnt															  								
				nPos := 2
			ElseIf nPos == 2
				If cFileiras == "1"
					_cComando += 'B310,40,2,1,1,3,21,N,"'+ aDadEtq[nI,2] +'"'+ cEnt				
					_cComando += 'A310,14,2,1,1,1,N,"'+ aDadEtq[nI,2] +'"'+ cEnt
				Else		
					_cComando += 'B310,40,2,1,1,3,21,N,"'+ aDadEtq[nI,1] +'"'+ cEnt				
					_cComando += 'A310,14,2,1,1,1,N,"'+ aDadEtq[nI,1] +'"'+ cEnt
				EndIf								
				nPos := 3
			ElseIf nPos == 3
				_cComando += 'B122,40,2,1,1,3,21,N,"' + aDadEtq[nI,1] + '"'+ cEnt
				_cComando += 'A124,14,2,1,1,1,N,"' + aDadEtq[nI,1] + '"'+ cEnt						
				nPos := 1
			EndIf	
			
			If lPrint	
				nPos := 1		
				_cComando += 'P1'+ cEnt

				MemoWrite("C:\TEMP\cComando.txt", _cComando)							
				//ferase("\bat\FB101EST.TMP")
				ferase ("\bat\"+cIpNum+"\FB101EST.TMP")
				Sleep(GetMV("FB_ETQTP3I"))
				//_nHdl = fcreate("\bat\FB101EST.TMP", 0)
				_nHdl = fcreate("\bat\"+cIpNum+"\FB101EST.TMP", 0)
				fwrite (_nHdl, _cComando)
				
				fclose (_nHdl)
				 											
				//_cCmd := "\\" + Alltrim(GetMV("MV_HETQIPL")) + "\bat\FB101EST.bat " + Alltrim(GetMV("MV_HETQLOP"))  //"\\192.168.10.53\TLP2844"
				//_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\FB101EST.bat " + U_FBZEBIMP(cModEtq,.F., funname())  //"\\192.168.10.53\TLP2844"
				_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\"+ cIpNum+"\FB101EST.bat " + cIpNum +" "+ U_FBZEBIMP(cModEtq,.F., funname())  //"\\192.168.10.53\TLP2844"
				//        \\192.168.10.20\bat\FB101EST.bat \\192.168.10.53\TLP2844"
				WinExec(_cCmd)
								
				MemoWrite("C:\TEMP\Winexec.txt", _cCmd)
				
				Sleep(GetMV("FB_ETQTP3F"))
			EndIf		
		Next
	
	
	//-- Prod acabado		
	ElseIf nTpEtq == 2				
		cModEtq := "A"  // L=Lote Normal;P=Lote Pequena;A=Prod. Acabado;T=Transporte
		cIpNum  := StrTran(Right(Alltrim(GetClientIP()),3),".","") //ultimos digitos do IP local		
		cPasta  := cIpNum
		cNomArq := "FB101EST_" + cNomArq
		// Cria pasta no servidor
		If ! ExistDir( "\BAT\IMG\" + cIpNum)
			MakeDir( "\BAT\IMG\" + cIpNum)			
			__CopyFile("\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\img\fb101est.bat", "\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\img\"+cIpNum+"\fb101est.bat")		
		EndIf
		For nI := 1 To Len(aDadEtq)
			nTent := 0
			
			// Exclui e inclui arquivo base para impressao		
			If File("\BAT\IMG\"+ cIpNum+"\"+ cNomArq +".TMP")	
				ferase ("\BAT\IMG\"+ cIpNum+"\"+ cNomArq +".TMP")
				Sleep(500)
			EndIf	
			
			// Para esta impressao de etiqueta, foi necessario gerar o arquivo já com as imagens,
			// na sequencia coloco as linhas que gerarao as informações dinamicas.		
			
			//aDescPrd := fBuscaDesc(aDadEtq[nI,1])		
			//20170818
			aDescPrd := fMontaDesc(aDadEtq[nI,1])
						
			__CopyFile("\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\OK\FB101EST.TMP", "\\"+ Alltrim(GetServerIP())+"\"+ U_FBPASTAC() +"\IMG\"+cIpNum+"\"+ cNomArq +".TMP")
			Sleep(100)			
			nHandle := fOpen("\BAT\IMG\"+cIpNum+"\"+ cNomArq +".TMP" , FO_READWRITE + FO_SHARED )
			nTent := 0
			While nHandle == -1 .And. nTent < 50
				nHandle := fOpen("\BAT\IMG\"+cIpNum+"\"+ cNomArq +".TMP" , FO_READWRITE + FO_SHARED )
				Sleep(100)
				nTent ++				
			EndDo					
			If nHandle == -1
				Alert("Arquivo de impressão não encontrado: '\BAT\IMG\"+cIpNum+"\"+ cNomArq +".TMP'")
			Else																    			   		
				FSeek(nHandle, 0,FS_END)         // Posiciona no fim do arquivo	   		
	   			FWrite(nHandle, 'A759,374,2,4,1,1,N,"' + aDadEtq[nI,1] + '"'+ cEnt) // Código do produto	   			
	   			FWrite(nHandle, 'A758,342,2,4,1,1,N,"' + Posicione("SB1",1,xFilial("SB1")+aDadEtq[nI,1],"B1_HDESCR") + '"'+ cEnt) // Descrição Reduzida
	   			If !Empty(aDescPrd[1])	   				 	   				   				   			
					FWrite(nHandle, 'A761,306,2,3,1,1,N,"Potência:"'+ cEnt)
					FWrite(nHandle, 'A629,306,2,3,1,1,N,"' + aDescPrd[1] + '"'+ cEnt) // Potencia	
				Endif
				if !Empty(aDescPrd[6])
					FWrite(nHandle, 'A761,280,2,3,1,1,N,"Temp:"'+ cEnt)
					FWrite(nHandle, 'A686,281,2,3,1,1,N,"' + aDescPrd[6] + '"'+ cEnt) // Temp	
				Endif
				if !Empty(aDescPrd[2])
					FWrite(nHandle, 'A761,254,2,3,1,1,N,"Tensão:"'+ cEnt)
					FWrite(nHandle, 'A656,255,2,3,1,1,N,"' + aDescPrd[2] + '"'+ cEnt) // Tensão
				Endif
				if !Empty(aDescPrd[3])	
					FWrite(nHandle, 'A761,227,2,3,1,1,N,"Frequência:"'+ cEnt)
					FWrite(nHandle, 'A600,228,2,3,1,1,N,"' + aDescPrd[3] + '"'+ cEnt) // Frequencia
				Endif	
				If !Empty(aDescPrd[4])
					FWrite(nHandle, 'A761,200,2,3,1,1,N,"Grau de proteção:"'+ cEnt)
					FWrite(nHandle, 'A518,201,2,3,1,1,N,"' + aDescPrd[4] + '"'+ cEnt) // Grau protecao
				Endif	
				if !Empty(aDescPrd[5])
					FWrite(nHandle, 'A761,174,2,3,1,1,N,"Ta:"'+ cEnt)
					FWrite(nHandle, 'A711,174,2,3,1,1,N,"' + aDescPrd[5] + '"'+ cEnt)	// Ta
				Endif
				If!Empty(aDescPrd[7])													
					FWrite(nHandle, 'A760,149,2,3,1,1,N,"Lente:"'+ cEnt)
					FWrite(nHandle, 'A672,149,2,3,1,1,N,"' + aDescPrd[7] + '"' + cEnt)  // Lente
				Endif
				
				FWrite(nHandle, 'A761,124,2,4,1,1,N,"www.hda.ind.br"'+ cEnt)		
				FWrite(nHandle, 'B758,100,2,1,5,15,60,B,"' + aDadEtq[nI,2] + '"' + cEnt) // Código de barras	
				
																							
				/*FWrite(nHandle, 'A250,100,2,2,1,1,N,"Lote:"' + cEnt)
				FWrite(nHandle, 'A250,82,2,2,1,1,N,"' + Posicione("CB0",1,xFilial("CB0")+aDadEtq[nI,2],"CB0_LOTE") + '"' + cEnt)
				FWrite(nHandle, 'A250,56,2,2,1,1,N,"Sublote:"' + cEnt)				
				FWrite(nHandle, 'A250,38,2,1,2,2,N,"' + Posicione("CB0",1,xFilial("CB0")+aDadEtq[nI,2],"CB0_SLOTE") + '"' + cEnt)			*/
				
				_dDataLote := Ctod("")
				_dDataLote := Posicione("CB0",1,xFilial("CB0")+aDadEtq[nI,2],"CB0_DTNASC")
				If Empty(_dDataLote)
					_dDataLote := Date()
				Endif
				
				FWrite(nHandle, 'A250,110,2,2,1,1,N,"Lote:"' + cEnt)
				FWrite(nHandle, 'A250,92,2,1,2,2,N,"' + Left(Posicione("CB0",1,xFilial("CB0")+aDadEtq[nI,2],"CB0_OP"),6) + '"' + cEnt)
				FWrite(nHandle, 'A250,56,2,2,1,1,N,"Data:"' + cEnt)		
				FWrite(nHandle, 'A250,38,2,1,2,2,N,"' + DTOS(_dDataLote) + '"' + cEnt)				
												
				FWrite(nHandle, 'P1' + cEnt)	   			
	    		fClose(nHandle)	
	    		Sleep(050)	 			 																		
				_cCmd := "\\" + Alltrim(GetServerIP()) + "\"+ U_FBPASTAC() +"\img\"+ cIpNum+"\FB101EST.bat " + cIpNum +" "+ cNomArq +".TMP "+ U_FBZEBIMP(cModEtq,.F.)  //"\\192.168.10.53\TLP2844"
				//        \\192.168.10.20\bat2\img\22\FB101EST.bat 20 FB101EST_OP.tmp \\192.168.10.53\TLP2844"														 
				WinExec(_cCmd)				
				MemoWrite("C:\TEMP\Winexec.txt", _cCmd)
				//Sleep(GetMV("FB_ETQTP2F"))
			EndIf			
		Next nI
	EndIf	
Return	


// Funcao que retorna os dados da descricao do produto.
Static Function fBuscaDesc(cCodPro)

	//Local aDescRet := {"Potencia","Tensao","Frequencia","Grau","Ta","Temp/Cor","Lente"}
	Local aDescRet := {"","","","","","",""}
	Local cB1Base := ""
	Local cQry
	Local nTam := 0
	Local aDescPro := {}
	Local aSBS := {}
	Local nI
	
	//Default cCodPro := "001000010101010101010101010101"
	Default cCodPro := "001000010101020101010302010101"
	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1") + cCodPro))	
		cB1Base := Alltrim(SB1->B1_BASE)
		nTam := Len(cB1Base)+1
		
		// Busca estruturação da familia
		cQry := " SELECT * " 
		cQry += " FROM "+ RetSQLName("SBQ") +" SBQ "
		cQry += " WHERE SBQ.D_E_L_E_T_ = '' "
		cQry += " AND BQ_FILIAL = '"+ xFilial("SBQ") +"' "
		cQry += " AND BQ_BASE = '"+ cB1Base +"' "
		cQry += " ORDER BY BQ_ITEM "
		
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "_SBQ", .F., .T.)
		dbSelectArea("_SBQ")
		_SBQ->(dbGoTop())			
		While ! _SBQ->(EOF())			
			cQry := " SELECT BS_DESCR "
			cQry += " FROM "+ RetSQLName("SBS") +" SBS "
			cQry += " WHERE SBS.D_E_L_E_T_ = '' "
			cQry += " AND BS_FILIAL = '"+ xFilial("SBS") +"' "
			cQry += " AND BS_BASE = '"+ cB1Base +"' "
			cQry += " AND BS_ID = '"+ _SBQ->BQ_ID + "' "
			cQry += " AND BS_CODIGO = '"+ SubStr(cCodPro, nTam, _SBQ->BQ_TAMANHO) +"' "	
			
			nTam += _SBQ->BQ_TAMANHO
			aSBS := U_Qry2Array(cQry)
			If Len(aSBS) > 0
				aAdd(aDescPro, { Alltrim(_SBQ->BQ_CARACT), Alltrim(aSBS[1,1]) }) 
			EndIf
			
			_SBQ->(dbSkip())
		EndDo
		_SBQ->(dbCloseArea())
		
		For nI := 1 To Len(aDescPro)	
			If aDescPro[nI,1] == "POTENCIA"
				aDescRet[1] := aDescPro[nI,2]			
			ElseIf aDescPro[nI,1] == "DADOS TECNICOS"
				aDescRet[2] := SubStr(aDescPro[nI,2],6 ,11)
				aDescRet[3] := SubStr(aDescPro[nI,2],25,7)
				aDescRet[4] := SubStr(aDescPro[nI,2],1 ,4)
				aDescRet[5] := SubStr(aDescPro[nI,2],18,6)		
			ElseIf aDescPro[nI,1] == "COR"
				aDescRet[6] := aDescPro[nI,2]	
			ElseIf aDescPro[nI,1] $ "LENTE"
				aDescRet[7] := aDescPro[nI,2]			
			EndIf	
		Next nI	

	EndIf
	
	//Potência: 35W
	
	//Tensão: 220Vac +/- 5%
	//Freqüência: 60Hz
	//Grau de proteção: IP20
	//ta : -40 a 50°C
	
	//IP66 120-277 VAC 80000H 50/60HZ                                  

Return aDescRet








// Funcao que retorna os dados da descricao do produto, baseados na descrição do produto
Static Function fMontaDesc(cCodPro)

	
	Local aDescRet := {"","","","","","",""}
	Local cB1Base := ""
	Local cQry
	Local nTam := 0
	Local aDescPro := {}
	Local aSBS := {}
	Local nI
	
	Local _cPotencia := ""
	Local _cTemp     := ""
	Local _cLente    := ""
	Local _cGrau     := ""
	Local _cTensao   := ""
	Local _cFreq     := ""
	Local _cTa		 := SPACE(30)
	
	/*
	003100G3-1083                 
	LUM INDUSTRIAL HDA LED HP 100W 5700K HIGHBAY60X60 IP66 120-277V 50/60HZ                                                 
	
	Potencia 100W 
	Temp: 5700K 
	Lente: HIGHBAY60X60
	Grau de Proteção: IP66 
	Tensão: 120-277V 
	Frequencia:= 50/60HZ
	Ta : 80000H - Padrao
	*/
	
	If Empty(cCodPro)
		Return aDescRet
	Endif
	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1") + cCodPro))	
		
		_aSep := Separa(Alltrim(SB1->B1_DESC) , ' ',.T.)
		
		//Verifica campos criados com informações.
		//Se não existir busca 
		
		//campo descrição da etiqueta - B1_HDESCR + campos que serão criados
		
		//Mostrar tela com o que foi identificado
		
		//gravar novamente 
		//20170828		
		If !Empty(SB1->B1_HPOTENC)
			_cPotencia := PADR(SB1->B1_HPOTENC,30)	
		Else
			_nPPotencia := aScan(_aSep,{ |x| "W" $ UPPER(x)})
			If _nPPotencia > 0
				_cPotencia	:= PADR(_aSep[_nPPotencia],30)
			Else
				_cPotencia	:= PADR("",30)
			Endif
		EndIf
		
		If !Empty(SB1->B1_HTEMPER)
			_cTemp 	   := PADR(SB1->B1_HTEMPER,30)
		Else
			_nPTemp    := aScan(_aSep,{ |x| "K" $ UPPER(x)  })
			If _nPTemp >0 
				_cTemp     := PADR(_aSep[_nPTemp],30)
			Else
				_cTemp     := PADR("",30)
			Endif
		EndIf
		
		If !Empty(SB1->B1_HLENTE)
			_cLente	   := PADR(SB1->B1_HLENTE,30)
		Else
			_nPLente   := aScan(_aSep,{ |x|  "HIGHBAY" $ UPPER(x) .or.  "STREET" $ UPPER(x)  .or. "ELIPTICA" $ UPPER(x) })
			If _nPLente > 0
				_cLente    := PADR(_aSep[_nPLente],30)
			Else
				_cLente    := PADR("",30)
			Endif
		EndIf
		
		If !Empty(SB1->B1_HGRAU)
			_cGrau     := PADR(SB1->B1_HGRAU,30)
		Else
			_nPGrau    := aScan(_aSep,{ |x| "IP6" $ UPPER(x) })
			If _nPGrau
				_cGrau     := PADR(_aSep[_nPGrau],30)
			Else
				_cGrau     := PADR("",30)
			Endif
		EndIf
		
		If !Empty(SB1->B1_HTENSAO)
			_cTensao   := PADR(SB1->B1_HTENSAO,30)
		Else
			_nPTensao  := aScan(_aSep,{ |x| "V" $ UPPER(x) .and.  "-" $ UPPER(x)  })
			if _nPTensao >0 
				_cTensao   := PADR(_aSep[_nPTensao],30)
			Else	
				_cTensao   := PADR("",30)
			Endif
		EndIf
		
		If !Empty(SB1->B1_HFREQUE)
			_cFreq     := PADR(SB1->B1_HFREQUE,30)
		Else
			_nPFreq     := aScan(_aSep,{ |x| "HZ" $ UPPER(x) .and. "/" $ UPPER(x) })
			If _nPFreq >0 
				_cFreq     := PADR(_aSep[_nPFreq],30)
			Else
				_cFreq     := PADR("",30)
			Endif
		EndIf
		
		If !Empty(SB1->B1_HTA)
			_cTa     := PADR(SB1->B1_HTA,30)
		Else
			_cTa	:=	PADR("80000H - Padrao",30)
		EndIf
		
		
		
		If (Empty(_cPotencia)) .OR. (Empty(_cTemp)) .OR. (Empty(_cLente)) .OR. (Empty(_cGrau)) .OR. (Empty(_cTensao)) .OR. (Empty(_cFreq)) .OR. (Empty(_cTa))
			lConf = .T.
      
      		DEFINE MSDIALOG oDlg2 TITLE "Impressão de Etiquetas" From 9,0 To 28,56 OF oMainWnd

		    @ 001.0,002 SAY "Potência: "                            Size 050,12 Of oDlg2
			@ 001.0,010 MSGet _cPotencia                            Size 120,12 Of oDlg2
			@ 002.0,002 SAY "Temperatura: "                         Size 050,12 Of oDlg2
			@ 002.0,010 MSGet _cTemp                             	Size 120,12 Of oDlg2
			@ 003.0,002 SAY "Lente: "               	            Size 050,12 Of oDlg2
			@ 003.0,010 MSGet _cLente                              	Size 120,12 Of oDlg2
			@ 004.0,002 SAY "Grau de Proteção: " 	                Size 050,12 Of oDlg2
			@ 004.0,010 MSGet _cGrau                             	Size 120,12 Of oDlg2
			@ 005.0,002 SAY "Tensão: " 		                        Size 050,12 Of oDlg2
			@ 005.0,010 MSGet _cTensao                              Size 120,12 Of oDlg2
			@ 006.0,002 SAY "Frequência: "                          Size 050,12 Of oDlg2
			@ 006.0,010 MSGet _cFreq                              	Size 120,12 Of oDlg2
			@ 007.0,002 SAY "Ta: "		                            Size 050,12 Of oDlg2
			@ 007.0,010 MSGet _cTa                             		Size 120,12 Of oDlg2
			@ 109.1,160 BUTTON " Confirma "                      	Size 040,15 ACTION ( lConf := .T. , Close(oDlg2) )
			ACTIVATE MSDIALOG oDlg2 CENTERED			
		EndIf
		
		RecLock("SB1",.F.)
		SB1->B1_HPOTENC		:= _cPotencia
		SB1->B1_HTEMPER		:= _cTemp	
		SB1->B1_HLENTE		:= _cLente
		SB1->B1_HGRAU		:= _cGrau		
		SB1->B1_HTENSAO		:= _cTensao
		SB1->B1_HFREQUE		:= _cFreq
		SB1->B1_HTA			:= _cTa		
		MSUNLOCK()		
		
				
		aDescRet[1] := Alltrim(_cPotencia)
		aDescRet[2] := Alltrim(_cTensao)
		aDescRet[3] := Alltrim(_cFreq)
		aDescRet[4] := Alltrim(_cGrau)
		aDescRet[5] := Alltrim(_cTa)
		aDescRet[6] := Alltrim(_cTemp)
		aDescRet[7] := Alltrim(_cLente)

	EndIf
		                     
Return aDescRet


