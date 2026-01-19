#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AJUFRQ   ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava frequencia de visita no cadastro do cliente          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*

Rotina utilizada de tres formas
- Executada pelo menu, com informação de parametros, onde pode ser executada para todos os clientes
- No ponto de entrada da confirmaçaõ do cadastro de pontos por setor, onde irá ajustar os clientes vinculados a rota especifica
- No ponto de entrada após alteração de cliente, onde irá ajustar os campos de frequencia referente aquele cliente.
*/
User Function AJUFRQ(_cRota, _cCli)
	
	Local cMsgFim := ""
	
	If _cRota == Nil .and. _cCli == Nil // quanto executado pelo Menu
		cPerg := "AJUFRQ    "
		ValidPerg()
		
		If !Pergunte(cPerg,.T.)      // Pergunta no SX1
			Return
		Else
			_cRota := mv_par01
			_cCli  := mv_par02
			cMsgFim := "Ajuste Frequencia realizado
			
		Endif
		
	Endif
	
	
	
	/*
	select A1_COD, A1_LOJA, A1_NOME, DA7_CLIENT, DA7_LOJA, DA7_PERCUR , DA7_ROTA
	From SA1010 SA1
	left Join DA7010 DA7  on
	(SA1.A1_COD = DA7.DA7_CLIENT
	and SA1.A1_LOJA = DA7.DA7_LOJA
	AND DA7.D_E_L_E_T_ = '')
	where SA1.D_E_L_E_T_ = ' '
	and DA7.DA7_CLIENT IS NOT NULL
	order by  A1_COD, A1_LOJA,DA7_PERCUR
	*/
	_cQuery := " select A1_COD, A1_LOJA, A1_NOME, DA7_PERCUR , DA7_ROTA "
	_cQuery += " From "+RetSqlName("SA1")+" SA1 "
	_cQuery += " LEFT JOIN "+RetSqlName("DA7")+" DA7  ON "
	_cQuery += " (SA1.A1_COD = DA7.DA7_CLIENT  "
	_cQuery += " and SA1.A1_LOJA = DA7.DA7_LOJA "
	_cQuery += " AND DA7.D_E_L_E_T_ = '' ) "
	_cQuery += " where SA1.D_E_L_E_T_ = ' ' "
	If !Empty(_cRota) //quanto for na confirmação
		_cQuery += " and (Substring(DA7_ROTA,1,3) = '"+Substr(_cRota,1,3)+"'  or A1_VEND = '"+Substr(_cRota,1,3)+"')"
		//_cQuery += " and DA7.DA7_CLIENT IS NOT NULL" // quando executamento no ponto de entrada, busca apenas os clientes vinculados a rota
	Endif
	if !Empty(_cCli) // na exclusão de linhas ou na confirmação do cliente
		_cQuery += " and SA1.A1_COD = '"+_cCli+"'" //roda para cliente especifico
	Endif
	
	_cQuery += " order by  A1_COD, A1_LOJA,DA7_PERCUR "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), "_DA7",.F.,.F.)
	
	_cCliente :=  _DA7->A1_COD+ _DA7->A1_LOJA
	_tsemana0 := 0   // total semana 0
	_tsemana1 := 0   // total semana 1
	_tsemana2 := 0   // total semana 2
	_tsemana3 := 0   // total semana 3
	_tbisema  := 0   // total bisemana
	_tquinz0  := 0   // total quinzena 0
	_tquinz1  := 0   // total quinzena 1
	_cDiaSem  := ""
	
	While !_DA7->(eof ())
		
		If substr(_DA7->da7_percur,4	,1) $ "0/1/2/3/4"
			_tsemana0:=_tsemana0+1
			
			If Substr(_DA7->da7_percur,4,1) == "0"
				_cDiaSem := _cDiaSem + "SEG/"
			EndIf
			
			If Substr(_DA7->da7_percur,4,1) == "1"
				_cDiaSem := _cDiaSem + "TER/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "2"
				_cDiaSem := _cDiaSem + "QUA/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "3"
				_cDiaSem := _cDiaSem + "QUI/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "4"
				_cDiaSem := _cDiaSem + "SEX/"
			EndIf
			
		EndIf
		
		
		If substr(_DA7->da7_percur,4,1) $ "5/6/7/8/9"
			_tsemana1:=_tsemana1+1
			
			If substr(_DA7->da7_percur ,4 ,1) == "5"
				_cDiaSem := _cDiaSem + "SEG/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "6"
				_cDiaSem := _cDiaSem + "TER/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "7"
				_cDiaSem := _cDiaSem + "QUA/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "8"
				_cDiaSem := _cDiaSem + "QUI/"
			EndIf
			
			If substr(_DA7->da7_percur ,4 ,1) == "9"
				_cDiaSem := _cDiaSem + "SEX/"
			EndIf
			
		EndIf
		
		
		_DA7->(DbSkip())
		
		If  _cCliente <>  _DA7->A1_COD+ _DA7->A1_LOJA .or. _DA7->(eof ())
			
			If !(_tsemana0 == 0 .and. _tsemana1 == 0) //não encontrou rota
				_cFrequen:=""
				_cDescri :=""
				Do Case
				Case _tsemana0 == 1 .And. _tsemana1 == 0
					_cFrequen := "3"   // quinzenal 0
					_cDescri  := "QUINZENAL 0"
				Case _tsemana1 == 1 .And. _tsemana0 == 0
					_cFrequen := "4"   // quinzenal 1
					_cDescri  := "QUINZENAL 1"
				Case _tsemana0+_tsemana1 == 2
					_cFrequen := "1"   // semanal
					_cDescri  := "SEMANAL"
				Case _tsemana0+_tsemana1 > 2
					_cFrequen := "2"   // bisemanal
					_cDescri  := "BISEMANAL"
				EndCase
				
				If _cFrequen<>""
					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(xFilial("SA1")+_cCliente)
						
						RecLock("SA1",.f.)
						SA1->A1_FREQUEN := _cFrequen
						SA1->A1_DFREQUE := _cDescri
						SA1->A1_DIASEM  := _cDiaSem
						MsUnlock("SA1")
					Endif
				Endif
			Else
				//limpa os campos quando não encontrar a rota
				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(xFilial("SA1")+_cCliente)
					
					RecLock("SA1",.f.)
					SA1->A1_FREQUEN := ""
					SA1->A1_DFREQUE := ""
					SA1->A1_DIASEM  := ""
					MsUnlock("SA1")
				Endif
			Endif
			_cCliente :=  _DA7->A1_COD+ _DA7->A1_LOJA
			_tsemana0 := 0   // total semana 0
			_tsemana1 := 0   // total semana 1
			_tsemana2 := 0   // total semana 2
			_tsemana3 := 0   // total semana 3
			_tbisema  := 0   // total bisemana
			_tquinz0  := 0   // total quinzena 0
			_tquinz1  := 0   // total quinzena 1
			_cDiaSem  := ""
		Endif
		
		
	EndDo
	_DA7->(DbCloseArea())
	
	if !Empty(cMsgFim)
		MsgAlert(cMsgFim)
	Endif
	
return


/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function ValidPerg()
	///////////////////////////
	cAlias := Alias()
	aRegs  :={}
	
	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Setor    ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","DA7_1",""})
	AADD(aRegs,{cPerg,"02","Cliente  ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
Return