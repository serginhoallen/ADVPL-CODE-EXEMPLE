#Include 'Protheus.ch'

// Programa...: TRB2TXT
// Autor......: Robert Koch - Modificado Marcio Santos
// Data.......: 18/09/2009  - 10/05/2013
// Cliente....: Generico
// Descricao..: Exporta arquivo (DBF/DTC/TOP/...) para TXT e abre no bloco de notas.
//
// Historico de alteracoes:
//

// --------------------------------------------------------------------------
// Modificado para o SPED CONTABIL

user function TRABR2TXT (_sAlias, nGeraTxt,_conta,_tpArq)
	local _aAreaAnt  := U_ML_SRArea ()
	local cExt       := ".TXT"
	local _sNomeArq  := CriaTrab ({}, .F.)
	local _sArq      := MsDocPath () + "\" + _sNomeArq + cExt
	local _sTmpPath  := AllTrim (GetTempPath ())
	local oExcelApp  := NIL
	local _nCampo    := 0
	local _nHdl      := 0
	local _sCrLf     := chr (13) + chr (10)
	local _xDado     := NIL
	local _aEstrut   := (_sAlias) -> (dbstruct ())
	local _lTemLetra := .F.
	local lNomeCol   := .F.
	local cCaSep    := "|"
	local _cLoja     := NIL
	Local _cCodigo   := NIL
	
	if nGeraTxt == 1 // 1 = sim, 2 nao
		
		
		// Cria arquivo temporario onde serao gerados os dados.
		_nHdl := MsfCreate (_sArq, 0)
		
		// Passa os dados para o arquivo criado
		(_sAlias) -> (dbgotop ())
		
		do while ! (_sAlias) -> (eof ())
			
			/*
			|I510|CONTA           |CONTA                                             |C|9|0|12|
			|I510|CODIGO          |CODIGO                                            |C|6|0|7|
			|I510|LOJA            |LOJA                                              |C|2|0|5|
			|I510|NOME            |NOME                                              |C|40|0|40|
			|I510|DATAX           |ENTRADA                                           |C|10|0|10|
			|I510|PREFIXO         |PREFIXO                                           |C|3|0|4|
			|I510|NUMERO          |NUMERO                                            |C|9|0|9|
			|I510|PARCELA         |PARCELA                                           |C|1|0|4|
			|I510|EMISSAO         |EMISSAO                                           |C|10|0|10|
			|I510|VENCIEMNTO      |VENCIMENTO                                        |C|10|0|10|
			|I510|VALOR           |VALOR                                             |N|10|2|10|
			|I510|HISTORICO       |HISTORICO                                         |C|40|0|41|
			|I510|DC              |DC                                                |C|1|0|3|
			|I550|112010001|002699|01|SUPERMERCADO MOMBACH LTDA               |08/01/2014|   |000329039||08/01/2014|23/01/2014|878,07|Emissao de titulo                       |D|
			*/
			
			
			
			_cLin := PADR(Alltrim(_conta),9," ") + cCaSep
			_cLin += PADR((_sAlias)->CODIGO,6," ") + cCaSep
			_cLin += PADR((_sAlias)->LOJA,2," ") + cCaSep
			_cLin += PADR(POSICIONE("SA1",1,xfilial("SA1")+(_sAlias)->CODIGO+(_sAlias)->LOJA,"A1_NOME"),40," ") + cCaSep
			_cLin += DTOC((_sAlias)->DATAX) + cCaSep
			_cLin += PADR(Substr((_sAlias)->NUMERO,1,3),3," ") + cCaSep // prefixo
			_cLin += PADR(Substr((_sAlias)->NUMERO,4,9),9," ") + cCaSep//numero
			_cLin += PADR(Substr((_sAlias)->NUMERO,13,1),1," ") + cCaSep//parcela
			_cLin += DTOC((_sAlias)->EMISSAO) + cCaSep
			_cLin += DTOC((_sAlias)->VENCREA) + cCaSep
			_cLin += strtran(alltrim(str((_sAlias)->VALOR)),".",",") + cCaSep
			_cLin += PADR((_sAlias)->HISTOR,40," ") + cCaSep
			_cLin += PADR((_sAlias)->DC,1," ")
			
			fWrite (_nHdl, _cLin +_sCrLf)
			
			(_sAlias) -> (dbskip ())
		enddo
		fClose (_nHdl)
		
		// Copia o arquivo para a pasta temporaria da estacao e deleta-o da pasta de documentos
		CpyS2T (_sArq, _sTmpPath, .T.)
		delete file (_sArq)
		
		winexec ("cmd /c start " + _sTmpPath + _sNomeArq + cExt)
		msgalert(_sTmpPath + _sNomeArq + cExt)
		
		U_ML_SRArea (_aAreaAnt)
		//		msgalert("Arquivo gerado com sucesso!")
		
	endIf
return





user function TRABR2CTB (_sAlias,_conta,_tpArq)
	
	local _aAreaAnt  := U_ML_SRArea ()
	
	local _nCampo    := 0
	local _nHdl      := 0
	local _xDado     := NIL
	local _aEstrut   := (_sAlias) -> (dbstruct ())
	local _lTemLetra := .F.
	local lNomeCol   := .F.
	local cCaSep    := "|"
	local _cLoja     := NIL
	Local _cCodigo   := NIL
	Local _cNumLot   := "ECDCLI"
	Local _cSubLot   := "001"
	Local _cDocLan   := "000000"
	
	If _tpArq = "cli"
		_cNumLot := "C17" //"C16" //ECD Clientes 2016
	Elseif _tpArq = "for"
		_cNumLot := "F17" //"F16"
	Endif
	
	
	// Passa os dados para o arquivo criado
	(_sAlias) -> (dbgotop ())
	_cCliente := (_sAlias)->CODIGO+(_sAlias)->LOJA
	_lTrocaDC := (_sAlias)->DC
	_dDataLan := CTOD("")
	nLinha := "000"
	aItens := {}
	
	do while ! (_sAlias) -> (eof ())
		
		
		If _lTrocaDC <> (_sAlias)->DC  .or. (_sAlias)->CODIGO+(_sAlias)->LOJA <> _cCliente   // se trocar tem que fazer novo lan็amento
			
			_cDocLan := Soma1(_cDocLan)
			nLinha := "000"
			
			If _tpArq = "cli"
				_cNumLot := "C"+ Substr(DTOS(_dDataLan),5,4) +_lTrocaDC// EC0519D //EC0519C //ECD Clientes 2016
			Elseif _tpArq = "for"
				_cNumLot := "F"+ Substr(DTOS(_dDataLan),5,4) +_lTrocaDC// EF0519C //EF0519D 
			Endif
			
			aCab := {}
			aAdd(aCab,  {'DDATALANC'     ,_dDataLan        ,NIL} )
			aAdd(aCab,  {'CLOTE'         ,_cNumLot         ,NIL} )
			aAdd(aCab,  {'CSUBLOTE'      ,_cSubLot         ,NIL} )
			aAdd(aCab,  {'CDOC'          ,_cDocLan         ,NIL} )
			aAdd(aCab,  {'CPADRAO'       ,''               ,NIL} )
			aAdd(aCab,  {'NTOTINF'       ,0                 ,NIL} )
			aAdd(aCab,  {'NTOTINFLOT'    ,0                 ,NIL} )
			
			GravaCTB(aCab,aItens)
			
			aItens := {}
			
		Endif
		
		
		//acumula no array de itens
		
		_dDataLan := (_sAlias)->DATAX
		//Exemplo  "002019-119488-01-00: Emissao de Titulos / ADILSON VITOR DOS SANTOS & CIA LTDA ME"
		_cHist   := PADR(Substr((_sAlias)->NUMERO,1,3),3," ") +"-"
		_cHist   +=	PADR(Substr((_sAlias)->NUMERO,4,9),9," ") +"-"
		_cHist   +=	PADR(Substr((_sAlias)->NUMERO,13,1),1," ")+ ": "
		_cHist   +=	Alltrim((_sAlias)->HISTOR) + " / "
		_cHist   :=	PADR(_cHist, 40," ")
		_cHist   +=	Alltrim((_sAlias)->CODIGO+(_sAlias)->LOJA)+ "-"
		_cHist   +=	Alltrim(POSICIONE("SA1",1,xfilial("SA1")+(_sAlias)->CODIGO+(_sAlias)->LOJA,"A1_NOME"))
		
				
		//separa hist๓rio para fazer as linhas de continuacao
		_cTmpHis := _cHist
		_aHist    := {}
		_nTanI := 1
		_nTanF := 1
		//"   -000479430- : Baixa de Titulos / 00594201-RESTAURANTE DO CASTELHANO EIRELI ME"
		While _nTanF < Len(_cHist)
			_nTanF := _nTanI+39//tamanho do campo de historico
			
			AADD(_aHist , SUBSTR(_cHist, _nTani, _nTanF))
			_nTani := _nTanF+1
			
		Enddo
		
		//iif((_sAlias)->DC = 'D' ,'1','2')  
		//{iif((_sAlias)->DC = 'D' , 'CT2_DEBITO','CT2_CREDIT')  ,_conta  , NIL},;
		
		For nx:=1 to len(_aHist)
			nLinha := Soma1(nLinha)
			If nx == 1
				aAdd(aItens,{  {'CT2_FILIAL'      ,xFilial("CT2")                , NIL},;
					{'CT2_LINHA'      , nLinha                                   , NIL},;
					{'CT2_MOEDLC'     ,'01'                                      , NIL},;
					{'CT2_DC'         ,iif((_sAlias)->DC = 'D' ,'1','2')           , NIL},;
					{iif((_sAlias)->DC = 'D' , 'CT2_DEBITO','CT2_CREDIT')  ,_conta  , NIL},;
					{'CT2_VALOR'      , (_sAlias)->VALOR                         , NIL},;
					{'CT2_ORIGEM'     ,'DIARIO_AUXILIAR'                         , NIL},;
					{'CT2_HP'         ,''                                        , NIL},;
					{'CT2_TPSALD'     ,iif(_tpArq = "cli" ,'C','F')              , NIL},;
					{'CT2_CONVER'    ,'15555'                                    , NIL},;
					{'CT2_HIST'       ,_aHist[nx]                                , NIL}})
				
			Else
				aAdd(aItens,{  {'CT2_FILIAL'      ,xFilial("CT2")      , NIL},;
					{'CT2_LINHA'      , nLinha          , NIL},;
					{'CT2_MOEDLC'     ,'01'           , NIL},;
					{'CT2_DC'         ,'4'         , NIL},;
					{'CT2_DEBITO'     ,' '         , NIL},;
					{'CT2_CREDIT'     ,' '          , NIL},;
					{'CT2_VALOR'      , 0         , NIL},;
					{'CT2_ORIGEM'     ,'DIARIO_AUXILIAR'    , NIL},;
					{'CT2_HP'         ,''               , NIL},;
					{'CT2_TPSALD'     ,iif(_tpArq = "cli" ,'C','F')              , NIL},;
					{'CT2_HIST'       ,_aHist[nx]    , NIL} } )
				
			Endif
		Next
		
		
		/*
		_cLin := PADR(Alltrim(_conta),9," ") + cCaSep
		_cLin += PADR((_sAlias)->CODIGO,6," ") + cCaSep
		_cLin += PADR((_sAlias)->LOJA,2," ") + cCaSep
		_cLin += PADR(POSICIONE("SA1",1,xfilial("SA1")+(_sAlias)->CODIGO+(_sAlias)->LOJA,"A1_NOME"),40," ") + cCaSep
		_cLin += DTOC((_sAlias)->DATAX) + cCaSep
		_cLin += PADR(Substr((_sAlias)->NUMERO,1,3),3," ") + cCaSep // prefixo
		_cLin += PADR(Substr((_sAlias)->NUMERO,4,9),9," ") + cCaSep//numero
		_cLin += PADR(Substr((_sAlias)->NUMERO,13,1),1," ") + cCaSep//parcela
		_cLin += DTOC((_sAlias)->EMISSAO) + cCaSep
		_cLin += DTOC((_sAlias)->VENCREA) + cCaSep
		_cLin += strtran(alltrim(str((_sAlias)->VALOR)),".",",") + cCaSep
		_cLin += PADR((_sAlias)->HISTOR,40," ") + cCaSep
		_cLin += PADR((_sAlias)->DC,1," ")
		*/
		
		
		
		_lTrocaDC := (_sAlias)->DC
		_cCliente := (_sAlias)->CODIGO+(_sAlias)->LOJA
		
		(_sAlias) -> (dbskip ())
		
		
		if (_sAlias) -> (EOF()) //acabou
			_cDocLan := Soma1(_cDocLan)
			nLinha := "000"
			
			
			If _tpArq = "cli"
				_cNumLot := "C"+ Substr(DTOS(_dDataLan),5,4) +_lTrocaDC// EC0519D //EC0519C //ECD Clientes 2016
			Elseif _tpArq = "for"
				_cNumLot := "F"+ Substr(DTOS(_dDataLan),5,4) +_lTrocaDC// EF0519C //EF0519D 
			Endif
			
			aCab := {}
			aAdd(aCab,  {'DDATALANC'     ,_dDataLan        ,NIL} )
			aAdd(aCab,  {'CLOTE'         ,_cNumLot         ,NIL} )
			aAdd(aCab,  {'CSUBLOTE'      ,_cSubLot         ,NIL} )
			aAdd(aCab,  {'CDOC'          ,_cDocLan         ,NIL} )
			aAdd(aCab,  {'CPADRAO'       ,''               ,NIL} )
			aAdd(aCab,  {'NTOTINF'       ,0                 ,NIL} )
			aAdd(aCab,  {'NTOTINFLOT'    ,0                 ,NIL} )
			
			GravaCTB(aCab,aItens)
			
			
			aItens := {}
		Endif
		
		
	enddo
	
	U_ML_SRArea (_aAreaAnt)
	
	
	
return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GravaCTB     บAutor  ณFelipe Cunha    บ Data ณ  29/11/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para base de teste de Pedido de compras, NFE      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaCTB(aCab,aItens)
	Local aArea         := GetArea()

	Private lMsErroAuto     := .F.
	
	MSExecAuto({|x, y,z| CTBA102(x,y,z)}, aCab ,aItens, 3)
	
	
	cPath := ""
	if lMsErroAuto
		MostraErro(cPath,NomeAutoLog())
	
		_Log("Data :"+ DTOC(aCab[1][2]) + " - HIST: " + aItens[1][11][2])
		
	Endif
	
	RestArea(aArea)
Return




Static Function _Log(_sTexto)

   Local _nHdl    := 0
   Local _sArqLog := "\logs\ML_510_CTB.log"
                                                                                                              
   If file (_sArqLog)
      _nHdl = fOpen(_sArqLog, 1)
   Else
      _nHdl = fCreate(_sArqLog, 0)
   Endif
                               
   fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
   fWrite(_nHdl, _sTexto + chr (13) + chr (10))
   fClose(_nHdl)
                              
Return