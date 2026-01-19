#INCLUDE "RWMAKE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMP_ROT   ºAutor  ³Jose Luis Vergani   º Data ³  30/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que realiza a importacao das alteracoes de rotei-  º±±
±±º          ³ros                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Utilizacao                                                 º±±
±±º_cVendedor³ Codigo do vendedor referente a importacao                  º±±
±±º_cSequen  ³ Sequencia que define o arquivo a ser importado             º±±
±±º_aArqTrb  ³ Array com relacao de arquivos temporarios                  º±±
±±º_cDir     ³ Endereco dos arquivos a serem importados                   º±±
±±º_lImpRot  ³ Variavel booleana que define se o relatorio sera impresso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Imp_ROT(_cVendedor, _cSequen, _aArqTrb, _cDir, _lImpRot)

Local _aArea      := GetArea()
Local _aAreaTmp   := {}
Local _aAreaTrbD  := {}

Private cArqTrb13 := GetNextAlias()

//Cria Arquivo Trabalho - Roteiro Dos vEndeDores
u_ArqTrb ("Cria", cArqTrb13, {{"ROTEI01","C",008,0},;  // Codigo Do Cliente
									   {"ROTEI02","C",001,0},;  // dia da semana (1=Dom, 2=Seg, 3=Ter, 4=Qua,...)
									   {"ROTEI03","C",003,0},;  // Sequencia de visita no dia
									   {"ROTEI04","C",001,0}},; // Codigo Do roteiro
	                           {"ROTEI01"}, ;
   	                        _aArqTrb)

_cArquivo   := _cDir+"\ROTE"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	DbSelectArea(cArqTrb13)
	AppEnd From &_cArquivo SDF
   fErase(_cArquivo)
EndIf

//Roteiro dos vendedores
_aAreaTrbD := GetArea()

_deleta := 1
DbSelectArea(cArqTrb13)
(cArqTrb13)->(dbgotop())
Do While !(cArqTrb13)->(EOF())

   IncProc("Importando as alteracoes de roteiro...")
   
	_cCliente := RIGHT((cArqTrb13)->ROTEI01,6)  // Codigo Do cliente
	_cDiaSema := (cArqTrb13)->ROTEI02           // Dia da semana (1=Domingo, 2=Segunda, 3=Terca, 4=Quarta, 5=Quinta, 6=Sexta, 7=Sabado)
	_cSequenc := (cArqTrb13)->ROTEI03           // Sequencia de visita
	_cCodRote := (cArqTrb13)->ROTEI04           // Codigo do roteiro 0,1,2,3
	_dia      := ""
	
	DO CASE
	   CASE _cDiaSema == "2"    // Segunda
			If _cCodRote == "0"
				_dia := "0"
			ElseIf _cCodRote == "1"
				_dia := "5"
			ElseIf _cCodrote == "2"
				_dia := "A"
			ElseIf _cCodrote == "3"
				_dia := "F"
			EndIf
		CASE _cDiaSema == "3"    // Terca
			If _cCodRote == "0"
				_dia := "1"
			ElseIf _cCodRote == "1"
				_dia := "6"
			elseIf _cCodrote == "2"
				_dia := "B"
			elseIf _cCodrote == "3"
				_dia := "G"
			EndIf
		CASE _cDiaSema == "4"    // Quarta
			If _cCodRote == "0"
				_dia := "2"
			ElseIf _cCodRote == "1"
				_dia := "7"
			ElseIf _cCodrote == "2"
				_dia := "C"
			ElseIf _cCodrote == "3"
				_dia := "H"
			EndIf
		CASE _cDiaSema == "5"    // Quinta
			If _cCodRote == "0"
				_dia := "3"
			ElseIf _cCodRote == "1"
				_dia := "8"
			ElseIf _cCodrote == "2"
				_dia := "D"
			ElseIf _cCodrote == "3"
				_dia := "I"
			EndIf
		CASE _cDiaSema == "6"    // Sexta
			If _cCodRote == "0"
				_dia := "4"
			ElseIf _cCodRote == "1"
				_dia := "9"
			ElseIf _cCodrote == "2"
				_dia := "E"
			ElseIf _cCodrote == "3"
				_dia := "J"
			EndIf
	ENDCASE
	
	If _deleta == 1
	
		// deleta o roteiro atual
		_aAreaTmp := GetArea()
		DbSelectArea("DA7")
		DbSetOrder(1)
		DbSeek(xFilial("DA7")+alltrim(_cVendedor)+_dia)
		Do While !EOF() .And. DA7_FILIAL == xFilial("DA7") .And. ALLTRIM(DA7_PERCUR) == (alltrim(alltrim(_cVendedor)+_dia))
			
			Reclock("DA7",.F.)
			DbDelete()
			msunlock("DA7")
			
			DbSelectarea("DA7")
			DbSkip()
		EndDo
		RestArea(_aAreaTmp)
		
		_deleta := 2
		
	EndIf
	
	// cria nova sequencia do roteiro enviada pelo vendeDor
	_aAreaTmp := GetArea()
	DbSelectArea("DA7")
	DbSetOrder(2)
	If DbSeek(xFilial("DA7")+alltrim(_cVendedor)+_dia)
		Reclock("DA7",.T.)
		DA7->DA7_FILIAL := xFilial("DA7")
		DA7->DA7_PERCUR := trim(alltrim(_cVendedor)+_dia)
		DA7->DA7_ROTA   := trim(alltrim(_cVendedor)+_dia)
		DA7->DA7_SEQUEN := strzero(val(_cSequenc), 6)
		DA7->DA7_CLIENT := _cCliente
		DA7->DA7_LOJA   := "01"
		MsUnlock("DA7")
	EndIf
	RestArea(_aAreaTmp)
	
	(cArqTrb13)->(dbskip())

EndDo

RestArea(_aAreaTrbD)

RestArea(_aArea)

_lImpRot := .T.
		
Return