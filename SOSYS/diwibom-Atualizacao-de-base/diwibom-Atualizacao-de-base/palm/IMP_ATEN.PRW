#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMP_ATN   ºAutor  ³Jose Luis Vergani   º Data ³  30/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que realiza a importacao dos motivos de nao atendi-º±±
±±º          ³mento, atendimentos fora de roteiro e clientes visitados e  º±±
±±º          ³atendidos pelo vendedor.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Utilizacao                                                 º±±
±±º_cVendedor³ Codigo do vendedor referente a importacao                  º±±
±±º_cSequen  ³ Sequencia que define o arquivo a ser importado             º±±
±±º_aArqTrb  ³ Array com relacao de arquivos temporarios                  º±±
±±º_cDir     ³ Endereco dos arquivos a serem importados                   º±±
±±º_lImpInd  ³ Variavel booleana que define se o relatorio sera impresso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Imp_ATN(_cVendedor, _cSequen, _aArqTrb, _cDir , _lImpAtn)
   
Local _aArea     := GetArea()
Local _aAreaTrb7 := {}
Local _aAreaTrb8 := {}
Local _aAreaTrbE := {}
Local _aAreaTmp  := {}

//Cria Arquivo Trabalho - Motivos Nao Atendimento
_aAreaTrb7 := GetArea()
_cArquivo   := _cDir+"\MOTI"+Alltrim(_cVendedor)+"."+mv_par02
If File(alltrim(_cArquivo))
   
   cArqTrb14 := GetNextAlias()
   
   u_ArqTrb ("Cria", cArqTrb14, {{"MOTI01","C", 08,0}, ;  // Codigo do Cliente
	   								   {"MOTI02","C", 08,0}, ;  // Data de Atendimento (AAAAMMDD)
		   							   {"MOTI03","C", 04,0}, ;  // Hora do Atendimento (HHMM)
			   						   {"MOTI04","C", 02,0}}, ; // Codigo do Motivo
                                 {"MOTI01"}, ;
                                 _aArqTrb )

	DbSelectArea(cArqTrb14)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
	
	//Importando motivos de nao atendimento
	DbSelectArea(cArqTrb14)
	(cArqTrb14)->(DbGoTop())
	Do While !(cArqTrb14)->(EOF())
		
		INCPROC("Importando Motivos de Nao Atendimento...")
		
		DbSelectArea("SZT")
		RecLock("SZT",.T.)
		SZT->ZT_FILIAL  := xFilial("SZT")
		SZT->ZT_VEND    := _cVendedor
		SZT->ZT_CLIENTE := RIGHT((cArqTrb14)->MOTI01,6)
		SZT->ZT_LOJA    := "01"
		SZT->ZT_DATA    := STOD((cArqTrb14)->MOTI02)
		SZT->ZT_HORA    := LEFT((cArqTrb14)->MOTI03,02)+":"+Right((cArqTrb14)->MOTI03,02)
		SZT->ZT_MOTIVO  := (cArqTrb14)->MOTI04
		MsUnlock("SZT")
		
		(cArqTrb14)->(DbSkip())
	EndDo
   RestArea(_aAreaTrb7)
   	
Endif

//Motivos de atendimentos fora do roteiro
_cArquivo   := _cDir+"\MOROT"+Alltrim(_cVendedor)+"."+mv_par02
If File(alltrim(_cArquivo))

   cArqTrb17 := GetNextAlias()
   
	u_ArqTrb ("Cria", cArqTrb17, {{"ATEN01","C", 08,0}, ;  // Codigo do Cliente
										   {"ATEN02","C", 08,0}, ;  // Data de Atendimento (AAAAMMDD)
										   {"ATEN03","C", 04,0}, ;  // Hora do Atendimento (HHMM)
										   {"ATEN04","C", 50,0}}, ; // Descricao do motivo do atendimento fora do roteiro
	                              {"ATEN01"}, ;
	                              _aArqTrb)

	DbSelectArea(cArqTrb17)
	Append From &_cArquivo SDF
	fErase(_cArquivo)

	//Importando motivos atendimento fora roteiro
	_aAreaTrb8 := GetArea()
	DbSelectArea(cArqTrb17)
	(cArqTrb17)->(DbGoTop())
	Do While !(cArqTrb17)->(Eof())
		
		INCPROC("Importando Atendimentos fora de roteiro...")
		
		DbSelectArea("SZV")
		RecLock("SZV",.T.)
		SZV->ZV_FILIAL  := xFilial("SZV")
		SZV->ZV_VEND    := _cVendedor
		SZV->ZV_CLIENTE := RIGHT((cArqTrb17)->ATEN01,6)
		SZV->ZV_LOJA    := "01"
		SZV->ZV_DATA    := STOD((cArqTrb17)->ATEN02)
		SZV->ZV_HORA    := LEFT((cArqTrb17)->ATEN03,02)+":"+RIGHT((cArqTrb17)->ATEN03,02)
		SZV->ZV_DESCRMV := (cArqTrb17)->ATEN04
		MsUnlock("SZV")
	
		(cArqTrb17)->(DbSkip())
	EndDo
	RestArea(_aAreaTrb8)
	
	_lImpAtn := .T.
	
Endif

//Cria Arquivo Trabalho - Clientes visitados e atendidos
_cArquivo   := _cDir+"\CVIAT"+Alltrim(_cVendedor)+"."+mv_par02
If File(alltrim(_cArquivo))
   
   cArqTrb18 := GetNextAlias()

	u_ArqTrb ("Cria", cArqTrb18, {{"CVIAT01","C",008,0},;  // Data Do atendimento
										   {"CVIAT02","N",003,0},;  // Total de clientes visitados
										   {"CVIAT03","N",003,0}},; // Total de clientes atendidos
										   {"CVIAT01"}, ;
								         _aArqTrb)
	DbSelectArea(cArqTrb18)
	AppEnd From &_cArquivo SDF
	fErase(_cArquivo)

	//Importacao Do clientes visitados e atendidos
	_aAreaTrbE := GetArea()
	
	DbSelectArea(cArqTrb18)
	(cArqTrb18)->(DbGoTop())
	Do While !(cArqTrb18)->(EOF())
		
		IncProc("Importando as informacoes de visitas de clientes...")
		
		_data := STOD((cArqTrb18)->CVIAT01)
		
		_aAreaTmp := GetArea()
		DbSelectArea("SZX")
		DbSetOrder(1)
		If DbSeek(xFilial("SZX")+_cVendedor+DTOS(_data))
			reclock("SZX",.F.)
		Else
			reclock("SZX",.T.)
		EndIf
		SZX->ZX_FILIAL := xFilial("SZX")
		SZX->ZX_VEND   := _cVendedor
		SZX->ZX_DATA   := _data
		SZX->ZX_CLIVIS := (cArqTrb18)->CVIAT02
		SZX->ZX_CLIATE := (cArqTrb18)->CVIAT03
		msunlock("SZX")
		RestArea(_aAreaTmp)
		
		(cArqTrb18)->(DbSkip())
	EndDo
	RestArea(_aAreaTrbE)
	
EndIf

RestArea(_aArea)

Return