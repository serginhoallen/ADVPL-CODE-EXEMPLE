#include "rwmake.ch"

User Function MT100TOK()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100TOK ³ Autor ³    Jeferson Rech      ³ Data ³ Out/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ P.E. Validacao Tudo Ok na NF de Entrada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Local _aSaveArea:= SaveArea1({"SB1","SF4"})
Local _lRet     := ParamIxb[1]
Local _xFim     := chr(13)+chr(10)
Local _cNumnf   := sd1->d1_doc
Local _cSernf   := sd1->d1_serie
Local _cFornf   := sd1->d1_fornece
Local _cLojnf   := sd1->d1_loja
Local _xMsgAF   := ""
Local _lConse   := .F.

//não dar erro na inutilização
If alltrim(FunName()) <> "MATA103"
	Return(.T.)
ENDIF 

// Nao valida na digitacao de NF manual pelo modulo de livros fiscais / Sigaloja
If (Alltrim(FunName()) $ "MATA920/LOJA920")
	Return(_lRet)
Endif


For _nLinha := 1 to Len(aCols)
	
	// Valida se a Linha Nao estiver deletada
	If !GDDeleted( _nLinha ) .And. _lRet
		_xCOD     := GDFieldGet( "D1_COD"     , _nLinha )
		_xTES     := GDFieldGet( "D1_TES"     , _nLinha )
		_xCF      := GDFieldGet( "D1_CF"      , _nLinha )
		
		// Nao Consiste na Opcao Retornar (Apenas no TudoOk Mesmo)
        If !("MSGETDAUTO" $ upper (_Pcham()))// .Or. !("A103DEVOL" $ upper(_Pcham()))
			// Valida Especie / NF de Entrada For Proprio
			If Alltrim(cEspecie) <> "SPED" .And. _lRet
				If cFormul == "S"
					MsgBox("Para NFs de Entrada Formulario Proprio = Sim, obrigatoriamente a Especie da NF deve ser 'SPED'."+_xFim+" Necessario Verificar Especie da NF.","ATENCAO!!!","STOP")
					_lRet := .F.
				Endif
			Endif
			
			// Valida Especie / NF de Entrada Nao For Proprio
			//If Alltrim(cEspecie) == "SPED" .And. _lRet
			//	If cFormul == "N"
			//		MsgBox("Para NFs de Entrada Formulario Proprio = NAO, a Especie da NF NAO deve ser 'SPED'. Sugestao: 'NF'."+_xFim+" Necessario Verificar Especie da NF.","ATENCAO!!!","STOP")
			//		_lRet := .F.
			//	Endif
			//Endif
		Endif
	Endif
	
	
	
	
	//20161116 - Verifica se existem conservadora vinculadas ao cliente antes de iniciar a geraçaõ do documento
	_xCOD     := GDFieldGet( "D1_COD"     , _nLinha )
	_xDESCRI  := GDFieldGet( "D1_DESCRI"     , _nLinha )
	_xNFORI   := GDFieldGet( "D1_NFORI"     , _nLinha )
	
	If !empty(_xNFORI) .and. alltrim(_xCOD) == "999935" 
			
			//se a descrição conter as palavar conservadora/carrino/quiosque
			If "CONSERVADORA" $ ALLTRIM(_xDESCRI) .or. ;
			 	"CARRINHO" $ ALLTRIM(_xDESCRI) .or. ;
			 	"QUISOQUE" $ ALLTRIM(_xDESCRI) 
	
			 	
			 	_lConse   := .T.
			 	//SELECIONA AS CONSERVADORAS DO CLIENTE
				cTmpAlias := GetNextAlias()
				_xMsgAF := ""
				
				_sQuery := ""
				_sQuery += " SELECT ST9.T9_CODBEM, "
				_sQuery += "        ST9.T9_NOME "
				_sQuery += "   FROM "+RetSqlName("ST9")+" ST9 "
				_sQuery += "  WHERE ST9.D_E_L_E_T_ = '' "
				_sQuery += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
				_sQuery += "    AND ST9.T9_CLIENTE = '"+CA100FOR+"' " //variaveis da tela
				_sQuery += "    AND ST9.T9_LOJACLI = '"+CLOJA+"' "
				_sQuery += " ORDER BY ST9.T9_CODBEM "
				
				_sQuery := ChangeQuery(_sQuery)
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.F.)
				
				While !(cTmpAlias)->(Eof())
					
					_xMsgAF += alltrim(_xCOD)+" - "+alltrim((cTmpAlias)->T9_CODBEM) + "- " +(cTmpAlias)->T9_NOME + _xFim
					
					(cTmpAlias)->(DbSkip())
				EndDo
				(cTmpAlias)->(DbCloseArea())
	
			Endif
	
	Endif
	
	
Next _nLinha


If _lConse 
	If Empty(_xMsgAF)
		_lRet := MsgYesNo("Não foram encontradas consevadoras vinculadas a cliente. Deseja continuar?","Conservadoras")
	Elseif !Empty(_xMsgAF)
		_lRet := MsgYesNo("Foram encontradas as seguintes consevadoras vinculadas a cliente:"+_xFim+ _xMsgAF +_xFim+" Deseja continuar?","Conservadoras")
	Endif
Endif


RestArea1(_aSaveArea)
Return(_lRet)

// Programa...: _PCham
// Autor......: Robert Koch
// Data.......: 09/07/2003
// Cliente....: Generico
// Descricao..: Retorna pilha de chamadas de funcoes (formato string)
//
static Function _PCham()
local _i      := 0
local _sPilha := ""
do while procname (_i) != ""
	_sPilha += chr (13) + chr (10) + procname (_i)
	_i++
enddo
return _sPilha
