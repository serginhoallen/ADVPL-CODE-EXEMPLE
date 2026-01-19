#include 'protheus.ch'
#include 'parmtype.ch'

user function DWPOMS04()

	Local _cCamArq := "\roteiros\way\" // arqway.csv"
	Local _cNome := ""
	Local _cPula := CHR(13)+CHR(10)
	Local cTmpAlias  := GetNextAlias()
	Private cPerg     := PADR("DWPOMS04",LEN(SX1->X1_GRUPO))


	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	Endif


	_sQuery := ""
	_sQuery := " SELECT A3_COD, A3_NOME, A3_ATIWAY "
	_sQuery += "   FROM "+RetSqlName("SA3")+" SA3 "
	_sQuery += "  WHERE A3_FILIAL     = '"+xfilial("SA3")+"' "
	_sQuery += "    AND SA3.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA3.A3_COD BETWEEN '"+AllTrim(mv_par01)+"' AND '"+AllTrim(mv_par02)+"' "
	_sQuery += " ORDER BY A3_COD
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

	Do While !(cTmpAlias)->(EOF())
	
	
		/*nSem:= Val(Left(retSem(mv_par03),2))
		cValSem := Alltrim(str(IIF((nSem%2 == 0),1,0)))*/
		cSem := retSem(mv_par03)
		nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(mv_par03), 4)+'0101'))==1, 1, 0)
		//nValSem := Alltrim(str(IIF((nSem%2 == 0),1,0)))
		
		//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao invés de 1.
		nValSem := Alltrim(str(nSem%2 ))
		
		
		
		_Dia := DOW(mv_par03) 
		
		_sSemR := ""
		
		If cValSem == "0"
			Do Case
				Case _Dia == 2 //segunda
					_sSemR := 0
				Case _Dia == 3 //terça
					_sSemR := 1
				Case _Dia == 4 //Quarta
					_sSemR := 2
				Case _Dia == 5 //quinta
					_sSemR := 3
				Case _Dia == 6 //exta
					_sSemR := 4
			End Case
	
		ElseIf cValSem == "1"

			do Case
				Case _Dia == 2 //segunda
					_sSemR := 5
				Case _Dia == 3 //terça
					_sSemR := 6
				Case _Dia == 4 //Quarta
					_sSemR := 7
				Case _Dia == 5 //quinta
					_sSemR := 8
				Case _Dia == 6 //exta
					_sSemR := 9
			End Case
		EndIf
	
		//DEFINE O ROTEIRO CONFORME A SELECAO DO USUARIO
	
		// Carga dos Dados
		
		_sQuery := ""
		_sQuery := " SELECT DA7_PERCUR,DA7_ROTA,DA7.DA7_CLIENT AS CLIENTE,"
		_sQuery += "        DA7.DA7_LOJA   AS LOJA "
		_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
		_sQuery += "        "+RetSqlName("DA7")+" DA7 "
		_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
		_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
		_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
		_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
		_sQuery += "    AND SUBSTRING(DA6.DA6_ROTA,1,3)   BETWEEN '"+alltrim((cTmpAlias)->A3_COD)+"'  and '"+alltrim((cTmpAlias)->A3_COD)+"'" 
		_sQuery += "    AND SUBSTRING(DA6.DA6_ROTA,4,1)   = '" + alltrim(str(_sSemR)) + "' "
		_sQuery += " ORDER BY DA7_PERCUR, "
		_sQuery += "          DA7_SEQUEN "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"ROT",.F.,.T.)
	
		_cStr := ""
		If !ROT->(EOF())
	
			Do While !ROT->(EOF())
	
				_cStr += alltrim((cTmpAlias)->A3_ATIWAY)+";"
				_cStr += ROT->CLIENTE+";"
				_cStr += "0"+";"
				_cStr += "0"+";"
				_cStr += "0"+";"
				_cStr += "0"
				_cStr += _cPula
	
				ROT->(DbSkip())
	
			EndDo
			
			_cArqVen := _cCamArq+"way_ativo_"+alltrim((cTmpAlias)->A3_COD)+".csv"
				
			If !Empty(_cStr)
				MemoWrite(_cArqVen, _cStr)
			Endif
		
		Endif
	
	
		ROT->(DbCloseArea())		
		
		(cTmpAlias)->(DbSkip())
		
	End Do
	(cTmpAlias)->(DbCloseArea())
	
	MsgAlert("Processo finalizado. Verifique pasta da WAY","Gerado")
return





Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02          DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   		DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
	AADD(_aRegs,{cPerg, "01", "Rota de:                     ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "", 			   "mv_par01", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",     ""})
	AADD(_aRegs,{cPerg, "02", "Rota até:                    ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "", 			   "mv_par02", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",     ""})
	AADD(_aRegs,{cPerg, "03", "Data :                       ", "",    "",    "mv_ch3", "D", 01, 0,  0,     "G", "", 			   "mv_par03", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
																										   			

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}    //               1         2         3         4             1         2         3         4             1         2         3         4
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD (_aHelps, {"01", {"Informar Data Inicial         ","",""}})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For _j := 1 to FCount ()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut(_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock("SX1", .F.)
			dbdelete()
			msunlock()
		endif
		dbskip()
	enddo

	// Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
		PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	Restarea(_aArea)

Return