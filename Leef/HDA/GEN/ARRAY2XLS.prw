#Include 'Protheus.ch'


User Function ARRAY2XLS(aCab, aItens)

// --------------------------------------------------------------------------
// Parametros: - alias do arquivo a exportar
//             - .T.=Gera campos caracter com tamanho fixo; .F.=gera como numeros
	
	local _aAreaAnt  := U_ML_SRArea ()
	local _sNomeArq  := CriaTrab ({}, .F.)
	local _sArq      := MsDocPath () + "\" + _sNomeArq
	local _sTmpPath  := AllTrim (GetTempPath ())
	local oExcelApp  := NIL
	local _nCampo    := 0
	local _nHdl      := 0
	local _sCrLf     := chr (13) + chr (10)
	local _xDado     := NIL
	local _sProg     := ""
	local _sTipoArq  := "CSV"
	local _sCSV      := ""
	local _sHTM      := ""
	Local _aArray := {}
	local nx
	
	aCab := iif(aCab == NIL, aClone(_aArray), aCab)
	
		
	// Define o programa a ser chamado e o tipo do arquivo.
	If empty (_sProg) .and. ApOleClient ('MsExcel')
		_sProg := "MsExcel"
	endif

	
	// Cria arquivo temporario onde serao gerados os dados.
	_sArq += "." + _sTipoArq
	_nHdl := MsfCreate (_sArq, 0)
	
	// Monta nomes de colunas no arquivo. Depois grava um dos dois.
	for _nCampo = 1 to len(aCab)
	
		_sCSV += aCab[_nCampo] +IIF(len(aCab)=_nCampo,"",";")
		
	next
	
	_sCSV += _sCrLf
	
	
	
	// Monta nomes de colunas no arquivo, tanto em CSV como em HTML. Depois grava um dos dois.
	for nx = 1 to len (aItens)
	
		For _nCampo = 1 to Len(aItens[nx])
		
			If ValType(aItens[nx][_nCampo]) = 'N'
				_xDado = cvaltochar (aItens[nx][_nCampo])
				// Valores numericos ficam com ponto decimal, mas o Excel quer virgula.
				_xDado = strtran (_xDado, ".", ",")
				
			Else
				_xDado = Alltrim(aItens[nx][_nCampo])
			Endif
	
			_sCSV += _xDado  +IIF(Len(aItens[nx]) = _nCampo,"",";")
			
		Next
			
		_sCSV += _sCrLf
		
	next
	
	
	fWrite (_nHdl, _sCSV)
	
	fClose (_nHdl)
	
	// Copia o arquivo para a pasta temporaria da estacao e deleta-o da pasta de documentos
	CpyS2T (_sArq, _sTmpPath, .T.)
	delete file (_sArq)
	
	MSGALERT(_sTmpPath + _sNomeArq + "." + _sTipoArq)
	If _sProg == 'MsExcel'
		oExcelApp := MsExcel():New()
		oExcelApp:WorkBooks:Open (_sTmpPath + _sNomeArq + "." + _sTipoArq) // Abre uma planilha
		oExcelApp:SetVisible(.T.)

	else
		winexec ("cmd /c start " + _sTmpPath + _sNomeArq + "." + _sTipoArq)
	endif
	
	U_ML_SRArea (_aAreaAnt)
return
