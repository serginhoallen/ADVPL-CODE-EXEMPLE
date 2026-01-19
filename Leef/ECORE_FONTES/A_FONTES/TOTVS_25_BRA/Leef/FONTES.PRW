#include "totvs.ch"

/*/{Protheus.doc} fontes
Comparador dos fontes do ambiente
@type function
@version 1.0 
@author Leef Tecnologia em Negócios | Juliano Carvalho Dorneles
@since 25/09/2024
@return variant, nill
/*/
User function fontes()

	FwMsgRun(Nil,{|| analisa() },'Leef',"Comparando fontes do RPO com arquivos do myprojects... Aguarde")

return

Static function analisa()

	//Declaração de variáveis
	local aFunc1 as array
	local aType1 as array
	local aFile1 as array
	local aLine1 as array
	local aDate1 as array
	local aTime1 as array
	local aFunc2 as array
	local aType2 as array
	local aFile2 as array
	local aLine2 as array
	local aDate2 as array
	local aTime2 as array
	local aRet   as array
	local nHandler as numeric
	local aSrc as array
	local nI as numeric
	local nX as numeric
	local cCRLF as character
	local cDir	as character
	Local cFile := "Leef - Comparador de fontes.csv"

	//Diretório dos fontes do cliente
	cDir := "C:\Leef\A_FONTES\"
	alert("Diretório para analise dos fontes: " + cDir)
	aType1 := {}
	aFile1 := {}
	aLine1 := {}
	aDate1 := {}
	aTime1 := {}

	aFunc1 := GetFuncArray('U_*', @aType1, @aFile1, @aLine1, @aDate1, @aTime1)

	aFunc2 := {}
	aType2 := {}
	aFile2 := {}
	aLine2 := {}
	aDate2 := {}
	aTime2 := {}
	aRet:= {}
	for nI := 1 to Len(aFunc1)
		aSrc := GetSrcArray(aFile1[nI], 3)

		if !Empty(aSrc)
			aSize(aSrc, 0)
			aAdd(aFunc2, aFunc1[nI])
			aAdd(aType2, aType1[nI])
			aAdd(aFile2, aFile1[nI])
			aAdd(aLine2, aLine1[nI])
			aAdd(aDate2, aDate1[nI])
			aAdd(aTime2, aTime1[nI])
		endif
	next

	aSize(aFunc1, 0)
	aSize(aType1, 0)
	aSize(aFile1, 0)
	aSize(aLine1, 0)
	aSize(aDate1, 0)
	aSize(aTime1, 0)

	nHandler := FCreate(cFile)

	if nHandler >= 0
		cCRLF := Chr(13) + Chr(10)
		FWrite(nHandler, "Função;Fonte;Tipo;Linha;Data;Hora" + cCRLF)
		for nI := 1 to Len(aFunc2)
			aRet:= u_zRecurDir(cDir,aFile2[nI])
			if Len(aRet) > 0
				for nX := 1 to Len(aRet)
					FWrite(nHandler, aFunc2[nI] + ";" + aFile2[nI] + ";" + aType2[nI] + ";" + aLine2[nI] + ";" + DtoC(aDate2[nI]) + ";" + aTime2[nI] + ";" + DtoC(aRet[nx][3])+ ";" + cValtochar(aRet[nx][2])+ ";" + aRet[nx][1]+ ";" + aRet[nx][4]+ ";" + aRet[nx][5]+ cCRLF)
				next
				aRet:={}
			else
				FWrite(nHandler, aFunc2[nI] + ";" + aFile2[nI] + ";" + aType2[nI] + ";" + aLine2[nI] + ";" + DtoC(aDate2[nI]) + ";" + aTime2[nI] + semfonte(ALLTRIM(aFile2[nI])) + cCRLF)
			endif
		next
		FClose(nHandler)
		alert("Arquivo criado em: Protheus_data\System\"+cFile)
	else
		MsgStop("Erro na criação do arquivo:" + cValToChar(FError()))
	endif

	aSize(aFunc2, 0)
	aSize(aType2, 0)
	aSize(aFile2, 0)
	aSize(aLine2, 0)
	aSize(aDate2, 0)
	aSize(aTime2, 0)

return
User Function zRecurDir(cPasta, cMascara)
	Local aArea      := GetArea()
	Local cTempoIni  := Time()
	Local cTempoFim  := ""
	Local aArquivos  := {}
	Local aPastas    := {}
	Local aTemp      := {}
	Local aArqOrig   := {}
	Local nAtual     := 1
	Local nAux       := 0
	Local nTamanho   := 0
	Local nTamAux    := 0
	Default cPasta   := ""
	Default cMascara := ""
	Default dAPartir := sToD("")

	//Se tiver pasta e máscara
	If ! Empty(cPasta) .And. ! Empty(cMascara)

		//Caso não tenha "\" no fim adiciona, por exemplo, "C:\TOTVS" -> "C:\TOTVS\"
		cPasta += Iif(SubStr(cPasta, Len(cPasta), 1) != "\", "\", "")

		//Pega as pastas da raíz
		aPastas := Directory(cPasta + "*.*", "D")

		//Percorre todas as pastas do Array (Conforme ele for sendo atualizado, volta pro laço)
		While nAtual <= Len(aPastas)

			//Se não tiver ponto no nome, e for do tipo D (Diretório)
			If ! "." $ Alltrim(aPastas[nAtual][1]) .And. aPastas[nAtual][5] == "D"

				//Se não tiver a pasta raíz no nome, adiciona, por exemplo, "SubPasta" -> "C:\TOTVS\SubPasta"
				If ! cPasta $ aPastas[nAtual][1]
					aPastas[nAtual][1] := cPasta + aPastas[nAtual][1]
				EndIf

				//Caso não tenha "\" no fim adiciona, por exemplo, "C:\TOTVS" -> "C:\TOTVS\"
				aPastas[nAtual][1] += Iif(SubStr(aPastas[nAtual][1], Len(aPastas[nAtual][1]), 1) != "\", "\", "")

				//Pega todas as pastas dentro dessa
				aTemp := Directory(aPastas[nAtual][1] + "*.*", "D")

				//Percorre as subpastas dentro, e adiciona o texto a esquerda, por exemplo, "PastaX" -> "C:\TOTVS\SubPasta\PastaX"
				For nAux := 1 To Len(aTemp)
					aTemp[nAux][1] := aPastas[nAtual][1] + aTemp[nAux][1]
				Next

				//Pega o tamanho das subpastas, e o tamanho atual das pastas
				nTamanho := Len(aTemp)
				nTamAux  := Len(aPastas)

				//Redimensiona o array das pastas, aumentando conforme o tamanho das subpastas
				aSize(aPastas, Len(aPastas) + nTamanho)

				//Copia as subpastas para dentro da pasta a partir da última posição
				aCopy(aTemp, aPastas, , , nTamAux + 1)
			EndIf
			nAtual++
		end

		//Pega o tamanho das pastas
		nTamanho := Len(aPastas)

		//Percorre todas as pastas
		For nAtual := 1 To nTamanho

			//Se tiver pasta a ser validada
			If nAtual <= Len(aPastas)

				//Se tiver ponto no nome, ou for diferente de D (Diretório)
				If "." $ Alltrim(aPastas[nAtual][1]) .Or. aPastas[nAtual][5] != "D"

					//Exclui aposição atual do Array
					aDel(aPastas, nAtual)

					//Redimensiona o Array, diminuindo 1 posição
					aSize(aPastas, Len(aPastas) - 1)

					//Altera variáveis de controle, diminuindo elas
					nTamanho--
					nAtual--
				EndIf
			EndIf
		Next

		//Ordena o Array por ordem alfabética
		aSort(aPastas)

		//Pega os arquivos da pasta raíz
		aArquivos := Directory(cPasta + cMascara)

		//Percorre todos os arquivos
		For nAtual := 1 To Len(aArquivos)

			//Se a pasta não tiver no nome do arquivo, adiciona, por exemplo, "arquivo.xml" -> "C:\TOTVS\arquivo.xml"
			If ! cPasta $ aArquivos[nAtual][1]
				aArquivos[nAtual][1] := cPasta + aArquivos[nAtual][1]
			EndIf
		Next

		//Percorre todas as pastas / subpastas encontradas
		For nAtual := 1 To Len(aPastas)
			//Se a pasta realmente existe
			If ExistDir(aPastas[nAtual][1])

				//Caso não tenha "\" no fim adiciona, por exemplo, "C:\TOTVS" -> "C:\TOTVS\"
				aPastas[nAtual][1] += Iif(SubStr(aPastas[nAtual][1], Len(aPastas[nAtual][1]), 1) != "\", "\", "")

				//Pega todos os arquivos dessa subpasta filtrando a máscara
				aTemp := Directory(aPastas[nAtual][1] + cMascara)

				//Percorre todos os arquivos encontrados
				For nAux := 1 To Len(aTemp)

					//Adiciona o caminho completo da subpasta, por exemplo, "arquivo2.xml" -> "C:\TOTVS\SubPasta\arquivo2.xml"
					aTemp[nAux][1] := aPastas[nAtual][1] + aTemp[nAux][1]
				Next

				//Pega o tamanho do array dos arquivos encontrados, e o tamanho do array de arquivos que serão retornados
				nTamanho := Len(aTemp)
				nTamAux  := Len(aArquivos)

				//Aumento o tamanho do array de Arquivos, com o tamanho dos encontrados
				aSize(aArquivos, Len(aArquivos) + nTamanho)

				//Copia o conteúdo dos enontrados para dentro do array de Arquivos
				aCopy(aTemp, aArquivos, , , nTamAux + 1)
			EndIf
		Next

		//Copia para um novo array de backup
		aArqOrig := aClone(aArquivos)

		//Se tiver data de filtragem
		If ! Empty(dAPartir)

			//Enquanto houver arquivos
			nAtual := 0
			While nAtual <= Len(aArquivos)
				nAtual++

				//Se existir arquivos válidos a serem processados
				If Len(aArquivos) >= nAtual

					//Se na pasta atual, a data do arquivo NÃO for maior que a data de corte
					If ! aArquivos[nAtual][3] >= dAPartir

						//Deleta a posição atual o array de Arquivos
						aDel(aArquivos, nAtual)

						//Redimensiona o Array, diminuindo uma posição
						aSize(aArquivos, Len(aArquivos) - 1)

						nAtual--
					EndIf
				EndIf
			EndDo
		EndIf
	EndIf

	//Finaliza o tempo, e mostra uma saída no console.log
	cTempoFim := Time()
	ConOut("zRecurDir:" + CRLF +;
		"Buscando arquivos '" + cMascara + "', " +;
		"Dentro da pasta '" + cPasta + "', " +;
		"Considerando a partir de '" + dToC(dAPartir) + "'!" + CRLF + CRLF +;
		"Inicio: " + cTempoIni + CRLF +;
		"Término: " + cTempoFim + CRLF +;
		"Diferença: " + ElapTime(cTempoIni, cTempoFim) + CRLF +;
		"Arquivos encontrados: " + cValToChar(Len(aArqOrig)) + CRLF +;
		"Arquivos filtrados: " + cValToChar(Len(aArquivos)))

	RestArea(aArea)
Return aArquivos


Static Function semfonte(cPar)

	Local cName:=''
	Local cCentral:= "A103CND2.PRX/CRIATBLXML.PRX/CRIATBLXML.PRX/PRTCTESEF.PRW/F4NFORI.PRX/FONTES.PRW/FTXREAD.PRW/GMCOMC01.PRW/GMCOMC02.PRW/GMCOMC03.PRW/GMCOMC04.PRW/GMCOMC05.PRW/GMCOMC06.PRW/GMCOMC07.PRW/GMCOMC08.PRW/GMCOMR01.PRW/GMCOMR02.PRW/GMCOMR03.PRW/GMCOMR04.PRW/GMCOMR05.PRW/GMCOMR06.PRW/GMCOMR07.PRW/GMCOMR08.PRW/GMCOMR09.PRW/GMCOMR03.PRW/GMCOMR07.PRW/GMCOMR08.PRW/GMCOMR09.PRW/GMCOMRDF.PRW/GMGETXML.PRW/GRAVASX1.PRW/M103FILB.PRW/MA103BUT.PRX/MA116BUT.PRX/MA140BUT.PRX/ML235G2.PRW/MLA103BT.PRW/MLA103CD.PRW/MLA103CL.PRW/MLA103DN.PRW/MLA103DP.PRW/MLA103FL.PRW/MLA103FN.PRW/MLA103GR.PRW/MLA103BT.PRW/MLA103MG.PRW/MLA103MN.PRW/MLA116BT.PRW/MLA116GR.PRW/MLA116GV.PRW/MLA116OK.PRW/MLA140BT.PRW/MLA140CP.PRW/XMLDCONDOR.PRW/MLCFGMX1.PRW/MLCFGPFX.PRW/MLCHGEMP.PRW/MLCNFCOM.PRW/MLCNFFIS.PRW/XMLDCONDOR.PRW/XMLDCONDOR.PRW/CRIATBLXML.PRX/CRIATBLXML.PRX/CRIATBLXML.PRX/XMLDCONDOR.PRW/XMLDCONDOR.PRW/MLXMLMNU.PRW/MLF4NFOR.PRW/XMLDCONDOR.PRW/MLGRFXML.PRW/MYEMAIL.PRW/MYEMAIL.PRW/XMLMT103.PRX/XMLDCONDOR.PRW/XMLMT103.PRX/MLOADXML.PRW/MLPNFCFC.PRW/MLPNFCFC.PRW/MLPNFCFC.PRW/MLPNFLOT.PRW/MLPNFLOT.PRW/MLPRMBOX.PRW/MLPROCP3.PRW/MLPUTSX1.PRW/XMLDCONDOR.PRW/XMLCFTES.PRW/XMLCFTES.PRW/CRIATBLXML.PRX/MLXMLMNU.PRW/MLXMLMNU.PRW/MYEMAIL.PRW/MLTSNFSE.PRW/XMLTSSFN.PRW/XMLDCONDOR.PRW/MLA103DN.PRW/MLVLDGFE.PRW/XMLDCONDOR.PRW/XMLDCONDOR.PRW/XMLDCONDOR.PRW/XMLDCONDOR.PRW/MLXMLMNU.PRW/MYEMAIL.PRW/MLXMLR02.PRW/MLXMLRP3.PRW/XMLMT103.PRX/CRIATBLXML.PRX/XMLDCONDOR.PRW/MT100GRV.PRX/MT103BDP.PRX/MT103CLAS.PRX/MT103DNF.PRX/MT103FIN.PRX/MT103MSG.PRX/MLA103MN.PRW/MT116AGR.PRX/MT116GRV.PRX/MT116OK.PRX/MT140CPO.PRX/MT235G2.PRX/MTA103MNU.PRX/MTPROCP3.PRX/MYEMAIL.PRW/PRTCCE.PRW/PRTCTEOS.PRW/MLXMLMNU.PRW/XMLDCONDOR.PRW/XMLDCONDOR.PRW/XMLBLQCD.PRW/XMLBLQCD.PRW/XMLBXCTE.PRW/XMLBXNFE.PRW/XMLBXNSE.PRW/XMLCADA2.PRW/XMLCDSFM.PRW/XMLCFTES.PRW/XMLCFTES.PRW/XMLCFTES.PRW/XMLCNVCF.PRW/XMLCNVCF.PRW/XMLCTE17.PRW/XMLCTE12.PRW/XMLCTE17.PRW/XMLDCONDOR.PRW/XMLBXNSE.PRW/XMLMDFE.PRW/XMLMDFE.PRW/XMLMDFE.PRW/XMLMDFE.PRW/XMLMDFE.PRW/XMLMDFE6.PRW/XMLMDFE.PRW/XMLRTNAT.PRW/CRIATBLXML.PRX/XMLTSSFN.PRW/XMLDCONDOR.PRW/XMLBXNFE.PRW/XPSWDESP.PRW/FONTES.PRW/"

	//Centralxml
	if cPar $ cCentral
		cName:= ";Patch CentralXML;"

	else
		cName :=";sem fonte nos diretórios;"
	endif

Return cName
