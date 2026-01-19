#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_PLM   ³ Autor ³ Jose Vergani          ³ Data ³ 03/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importacao de dados para palmtop vendedores                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_PLMPLM()

Local _cTmp1        := ""
Local _cTmp2        := ""
Local _cTmp3        := ""
Local _cTmp4        := ""
Local _cTmp5        := ""
Local _cTmp6        := ""
Local _cTmp7        := ""

Private aPedRej     := {}
Private _xEvan      := 0
Private _aArqTrb    := {}
Private _cVendedor  := ""
Private _cSequen    := ""
Private _xOldCod    := ""
Private cPerg       := Padr("MLIPV",Len(SX1->X1_GRUPO))

//variaveis de arquivos - verifica a existencia de cada arquivo antes da importacao
Private _lArqInd    := .F. //indica que o arquivo de indenizacoes
Private _lArqPed    := .F. //indica que o arquivo de pedidos
Private _lArqCli    := .F. //indica que o arquivo de clientes
Private _lArqCns    := .F. //indica que o arquivo de os de cons.
Private _lArqMov    := .F. //indica que o arquivo de mov. de cons.
Private _lArqRot    := .F. //indica que o arquivo de roteiro
Private _lArqAtn    := .F. //indica que o arquivo de atend. de clientes
Private _lArqInv    := .F. //indica que o arquivo de invent. de cons.

//variaveis de relatorio
Private _lImpInd    := .F. //indica impressao relatorio de indenizacoes
Private _lImpPed    := .F. //indica impressao relatorio de pedidos
Private _lImpCli    := .F. //indica impressao relatorio de clientes
Private _lImpProsp  := .F. //indica impressao relatorio de clientes prospectados
Private _lImpConc   := .F. //indica impressao relatorio de clientes da concorrencia
Private _lImpCns    := .F. //indica impressao relatorio de os de cons.
Private _lImpMov    := .F. //indica impressao relatorio de mov. de cons.
Private _lImpRot    := .F. //indica impressao relatorio de roteiro
Private _lImpAtn    := .F. //indica impressao relatorio de atend. de clientes
Private _lImpInv    := .F. //indica impressao relatorio de invent. de cons.

//GUARDA AS AREAS DOS ARQUIVOS
Private _aAreaTrb1 := {}
Private _aAreaTrb2 := {}

Public cArqTrb00   := ""
Public cArqTrb01   := ""
Public cArqTrb02   := ""
Public cArqTrb03   := ""
Public cArqTrb04   := ""
Public cArqTrb05   := ""
Public cArqTrb06   := ""
Public cArqTrb07   := ""
Public cArqTrb08   := ""
Public cArqTrb09   := ""
Public cArqTrb10   := ""
Public cArqTrb11   := ""
Public cArqTrb12   := ""
Public cArqTrb13   := ""
Public cArqTrb14   := ""
Public cArqTrb15   := ""
Public cArqTrb16   := ""
Public cArqTrb17   := ""
Public cArqTrb18   := ""

Public _xMailCoord := ""

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

_ValidPerg()
If Pergunte(cPerg,.T.)
	
	_cVendedor := mv_par01
	_cSequen   := mv_par02
	_cDir      := "\IMPORTA\"+Alltrim(_cVendedor)
	
	_aAreaTmp := GetArea()
	DbSelectArea("SA3")
	DbSetOrder(1)
	If (DbSeek(xFilial("SA3")+_cVendedor))
		If ALLTRIM(SA3->A3_SUPER) == "202"
			_xMailCoord := "jose@diwibom.com.br"//"josmar@diwibom.com.br"
		ElseIf ALLTRIM(SA3->A3_SUPER) == "201"
			_xMailCoord := "jose@diwibom.com.br"//"ageu@diwibom.com.br"
		ElseIf ALLTRIM(SA3->A3_SUPER) == "200"
			_xMailCoord := "jose@diwibom.com.br"//"antonio@diwibom.com.br"
		EndIf
	EndIf
	RestArea(_aAreaTmp)
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das indenizacoes enviadas pelo siste-º±±
	±±º          ³ma dos vendedores.                                          º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Arquivos  ³ Arquivos tratados nessa rotina:                            ³±±
	±±³          ³ INDIXXX.SEQ -> Cabecalho de Indenizacoes de Produtos       ³±±
	±±³          ³	INDPXXX.SEQ -> Itens das Indenizacoes de Produtos          ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par03 == 1
	   _cTmp1 := _cDir+"\INDP"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp2 := _cDir+"\INDI"+Alltrim(_cVendedor)+"."+_cSequen
		If File(_cTmp1) .Or. File(_cTmp2)
		   Processa( {||U_Imp_IND(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpInd)} )
		Else
		   MsgInfo("Nao ha Indenizações para Importar.")
		EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das informacoes de clientes enviadas º±±
	±±º          ³pelo sistema dos vendedores.                                º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ MCLIXXX.SEQ  -> Itens de Merchandisign X Cliente           ³±±
	±±³          ³	MOROTXXX.SEQ -> Motivos de Atendimento Fora do Roteiro     ³±±
	±±³          ³	CLINXXX.SEQ  -> Clientes Novos (Prospectados), Alteracao de³±±
	±±³          ³	                Clientes e Alteracao de Prospectados ja    ³±±
	±±³          ³	                Cadastrados                                ³±±
	±±³          ³	CONTEXXX.SEQ -> Contrato de Cliente da Concorrencia        ³±±
	±±³          ³	CLIXXX.SEQ   -> Clientes Exclusivos da Concorrencia Novos, ³±±
	±±³          ³	                Alterados ou Convertidos em Prospectados   ³±±
	±±³          ³	CONPRXXX.SEQ -> Conservadora para Prospectado ?            ³±±
	±±³          ³	VIPRXXX.SEQ  -> Visita a Cliente Prospectado ?             ³±±
	±±³          ³	XXXCCLIP.SEQ -> Concorrentes Alterados do Cliente          ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par04 == 1
	   _cTmp1 := _cDir+"\MCLI"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp2 := _cDir+"\MOROT"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp3 := _cDir+"\CLIN"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp4 := _cDir+"\CONTE"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp5 := _cDir+"\CLI"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp6 := _cDir+"\CONPR"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp7 := _cDir+"\"+Alltrim(_cVendedor)+"CCLIP"+"."+_cSequen
		If File(_cTmp1) .Or. File(_cTmp2) .Or. File(_cTmp3) .Or. File(_cTmp4) .Or. File(_cTmp5) .Or. File(_cTmp6) .Or. File(_cTmp7)
	      Processa( {||U_Imp_CLI(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpCli, _xMailCoord, @_lImpProsp, @_lImpConc)} )
		Else
	   	MsgInfo("Nao ha Informações de Clientes para Importar.")
	   EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das ordens de servico de conservado- º±±
	±±º          ³ras.                                                        º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ CONSXXX.SEQ  -> Ordens de Servico de Conservadoras         ³±±
   ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par06 == 1
	   _cTmp1 := _cDir+"\CONS"+Alltrim(_cVendedor)+"."+_cSequen
	   If File(_cTmp1)
			Processa( {||U_Imp_CONS(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpCns)} ) //FALTA NOVAS ROTINAS
	   Else
	   	MsgInfo("Nao ha Informações de Conservadoras para Importar.")
	   EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das informacoes de movimentacao de   º±±
	±±º          ³conservadoras enviadas pelos palmtops                       º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ MOCONXXX.SEQ  -> Movimentaçao de Conservadoras             ³±±
   ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par08 == 1
	   _cTmp1 := _cDir+"\MOCON"+Alltrim(_cVendedor)+"."+_cSequen
		If File(_cTmp1)
			Processa( {||U_Imp_MOV(_cVendedor,_cSequen, @_aArqTrb, _cDir, @_lImpMov)} )
		Else
		   MsgInfo("Nao ha Movimentações de Conservadoras para Importar.")
		EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das informacoes de alteracoes de ro- º±±
	±±º          ³teiro enviados pelos vendedores.                            º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ ROTEXXX.SEQ  -> Alteracoes de Roteiro de Clientes          ³±±
   ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par09 == 1
	   _cTmp1 := _cDir+"\ROTE"+Alltrim(_cVendedor)+"."+_cSequen
	   If File(_cTmp1)
		   Processa( {||U_Imp_ROT(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpRot)} )
	   Else
	      MsgInfo("Nao ha Alterações de Roteiros para Importar.")
	   EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das informacoes de visitas de clien- º±±
	±±º          ³tes motivos de nao atendimento e     
	±±º          ³atendimentos fora do roteiro enviados pelos vendedores.     º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ MOTIXXX.SEQ  -> Motivos de Nao Atendimento                 ³±±
	±±³          ³	MOROTXXX.SEQ -> Motivos de Atendimento Fora do Roteiro     ³±±
	±±³          ³	CVIATXXX.SEQ  -> Clientes Visitados e Atendidos            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par05 == 1
	   _cTmp1 := _cDir+"\MOTI"+Alltrim(_cVendedor)+"."+mv_par02
	   _cTmp2 := _cDir+"\MOROT"+Alltrim(_cVendedor)+"."+mv_par02
	   _cTmp3 := _cDir+"\CVIAT"+Alltrim(_cVendedor)+"."+mv_par02
	   If File(_cTmp1) .Or. File(_cTmp2) .Or. File(_cTmp3)
			Processa( {||U_Imp_ATN(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpAtn)} )
	   Else
	      MsgInfo("Nao ha Informações de Atendimento para Importar.")
	   EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao das informacoes de inventario das    º±±
	±±º          ³conservadoras enviado pelos palmtops                        º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ INCONXXX.SEQ  -> Inventario de Conservadoras               ³±±
   ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par10 == 1
	   _cTmp := _cDir+"\INCON"+Alltrim(_cVendedor)+"."+_cSequen
	   If File(_cTmp)
		   Processa( {||U_Imp_INV(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpInv)} )
	   Else
	   	MsgInfo("Não ha Informações de Inventario para Importar.")
	   EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Rotina para importacao dos pedidos de venda                 º±±
	±±º          ³Cabecalho e Itens                                           º±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Arquivos tratados nesta rotina                             ³±±
	±±³          ³ ITEMXXX.SEQ  -> Itens dos Pedidos de Venda                 ³±±
	±±³          ³	PEDXXX.SEQ   -> Cabecalho dos Pedidos de Venda             ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	If mv_par03 == 1
		_cTmp1 := _cDir+"\PED"+Alltrim(_cVendedor)+"."+_cSequen
	   _cTmp2 := _cDir+"\ITEM"+Alltrim(_cVendedor)+"."+_cSequen
		If File(_cTmp1) .Or. File(_cTmp2)
			Processa( {||U_Imp_Ped(_cVendedor, _cSequen, @_aArqTrb, _cDir, @_lImpPed)} )
		Else
		   MsgAlert("Não ha Pedidos para Importar.")
		EndIf
	EndIf
	
	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºDesc.     ³Chamada das rotinas de impressao das informacoes importadas º±±
	±±º          ³para o sistema                                              º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	
	//IMPRIME RELACAO DAS INDENIZACOES IMPORTADAS
	If (_lImpInd)
		DbSelectArea(cArqTrb01)
		(cArqTrb01)->(DbGoTop())
		If !(cArqTrb01)->(Eof())
			Rel_INDEN(ALLTRIM(_cVendedor))
		EndIf
	EndIf
	
	//IMPRIME RELACAO DE CADASTROS DE CLIENTES IMPORTADOS (CONCORRENCIA, ALTERADOS, PROSPECTS, ETC)
	If (_lImpCli)
		
		If (_lImpConc)
			DbSelectArea(cArqTrb03)
			(cArqTrb03)->(DbGoTop())
			If !(cArqTrb03)->(Eof())
				Rel_CONCO(ALLTRIM(_cVendedor))
			EndIf
		EndIf
		
		If (_lImpProsp)
			DbSelectArea(cArqTrb04)
			(cArqTrb04)->(DbGoTop())
			If !(cArqTrb04)->(Eof())
				REL_PROSP(ALLTRIM(_cVendedor))
			EndIf
		EndIf
	EndIf
	
	//IMPRIME A RELACAO DOS MOTIVOS DE ATENDIMENTO FORA DO ROTEIRO
	If (_lImpAtn)
		DbSelectArea(cArqTrb17)
		(cArqTrb17)->(DbGoTop())
		If !(cArqTrb17)->(Eof())
			REL_FROTE(ALLTRIM(_cVendedor))
		EndIf
	EndIf
	
	//IMPRIME RELACAO DAS OS DE CONSERVADORAS IMPORTADAS
	If (_lImpCns)
		DbSelectArea(cArqTrb13)
		(cArqTrb13)->(DbGoTop())
		If !(cArqTrb13)->(Eof())
			REL_OS(ALLTRIM(_cVendedor))
		EndIf
	EndIf
	
	//IMPRIME MOVIMENTACAO DE CONSERVADORAS IMPORTADAS
	If (_lImpMov)
		DbSelectArea(cArqTrb12)
		(cArqTrb12)->(Dbgotop())
		If !(cArqTrb12)->(EOF())
			REL_MVC(ALLTRIM(_cVendedor))
		EndIf
	EndIf
	
	//Imprime a relacao das inconsistencias do inventario das conservadoras
	If (_lImpInv)
		DbSelectArea(cArqTrb11)
		(cArqTrb11)->(DbGoTop())
		If !(cArqTrb11)->(EOF())
			REL_INCON(ALLTRIM(_cVendedor))
		EndIf
	EndIf

	//Imprime relacao dos pedidos importados
	If (_lImpPed)
		DbSelectArea(cArqTrb00)
		(cArqTrb00)->(DbGoTop())
		If !(cArqTrb00)->(EOF())
			REL_PED(ALLTRIM(_cVendedor))
		EndIf
	EndIf
	
	//FECHA O PONTO E PASSA A REGUA
	u_ArqTrb("FechaTodos",,,,_aArqTrb)
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_PLM    ºAutor  ³Jose Vergani        º Data ³  03/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcoes para impressao dos relatorios relativos a importa- º±±
±±º          ³ cao de dados via palmtops                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO DAS INDENIZACOES IMPORTADAS         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_INDEN(_cVendedor)

cString  := cArqTrb01
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2   := "indenizacoes importadas do palm"
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := {}
nLastKey := 0
cPerg    := ""
titulo   := "INDENIZACOES - ROTA: "+_cVendedor+" - IMPORTADAS"
wnrel    := "RELINDE"
nomeprog := "RELINDE"
nTipo    := 0
nLin     := 0
nTamNf   := 32

//                 10        20        30        40        50        60        70        80        90       100       110        120
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := "Indeniz. Cliente                                             Dt.Ped.   Motivo                                   Rota    "
Cabec2 := ""

wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDtInd(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptDtInd()

nTipo := IIf(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea(cArqTrb01)
(cArqTrb01)->(DbSetOrder(1))
Do While !(cArqTrb01)->(Eof())
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If li >= 58
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	Endif
	
	//NAO IMPORTOU AS INDENIZACOES
	If Empty((cArqTrb01)->INDP13)
		(cArqTrb01)->(DbSkip())
		Loop
	EndIf
	
	_cNomCli := ""
	_cVenCli := ""
	_aAreaTmp := GetArea()
	DbSelectArea("SA1")
	DbSetOrder(1)
	If (DbSeek(xFilial("SA1")+Substr((cArqTrb01)->INDP01,03,06)+"01"))
		_cNomcli := SA1->A1_NOME
		_cVenCli := SA1->A1_VEND
	EndIf
	RestArea(_aAreaTmp)
	
	@ li,000 PSAY (cArqTrb01)->INDP13                                       //COD INDENIZ.
	@ li,009 PSAY LEFT((cArqTrb01)->INDP01,06)+"-"+ALLTRIM(UPPER(_cNomCli)) //CLIENTE
	@ li,061 PSAY DTOC(STOD((cArqTrb01)->INDP03))                           //DATA
	
	_aAreaTemp := GetArea()
	DbSelectArea("SZ4")
	DbSetOrder(1)
	If (DbSeek(xFilial("SZ4")+(cArqTrb01)->INDP11))
		@ li,071 PSAY ALLTRIM(SZ4->Z4_DESCRI)                                //MOTIVO DA INDENIZACAO
	EndIf
	RestArea(_aAreaTemp)
	
	@ li,113 PSAY _cVenCli                                                  //VENDEDOR
	li:=li+1
	
	(cArqTrb01)->(DbSkip())
	
EndDo

If li == 8
	@ li,000 PSAY "NAO FORAM IMPORTADAS INDENIZACOES."
	li++
	@ li,000 PSAY "VERIFIQUE SE VOCE JA AS IMPORTOU. "
	li++
	@ li,000 PSAY "CASO CONTRARIO ENTRE EM CONTATO   "
	li++
	@ li,000 PSAY "COM O ADMINISTRADOR DO SISTEMA.   "
EndIf

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SEGUNDA  ROTINA -> IMPRESSAO DE CLIENTE DA CONCORRENCIA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_CONCO(_cVendedor)

cString  := cArqTrb03
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2   := "clientes exclusivos da concorrencia, alteados, convertidos importados do palm"
cDesc3   := ""
tamanho  := "P"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := { }
nLastKey := 0
cPerg    := ""
titulo   := "CLIENTES CONCORRENCIA - ROTA: "+_cVendedor+"- IMPORTADOS"
wnrel    := "REL_CONCO"
nomeprog := "REL_CONCO"
nTipo    := 0
nLin     := 0
nTamNf   := 32

//        10        20        30        40        50        60        70        80        90
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1 := "Informacoes do Cliente                                                         "
cabec2 := ""

wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptCONC(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptCONC()

tamanho:= "P"
nTipo  := IIf(aReturn[4]==1,15,18)
li     := 0
m_pag  := 1

li := 60

DbSelectArea(cArqTrb03)
(cArqTrb03)->(DbGoTop())
Do While !(cArqTrb03)->(Eof())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	@ li, 001 PSAY "( "+RIGHT((cArqTrb03)->CLI44,1)+") ("+LEFT((cArqTrb03)->CLI44,6)+") - "+(cArqTrb03)->CLI03
	li++
	
	(cArqTrb03)->(DbSkip())
	
Enddo

li++
@ li, 000 psay " Legenda "
li++
@ li, 000 psay " (C) Concorrencia "
li++
@ li, 000 psay " (A) Alterado"
li++
@ li, 000 psay " (K) Concorrente convertido para Kibon"
li++
@ li, 000 psay " (V) Verificar informacoes"

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TERCEIRA ROTINA -> IMPRESSAO DE PROSPECTS IMPORTADOS    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_PROSP(_cVendedor)

cString  := cArqTrb04
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2   := "prospects importados do palm"
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := { }
nLastKey := 0
cPerg    := ""
titulo   := "PROSPECTS - ROTA: "+_cVendedor+" - IMPORTADOS"
wnrel    := "REL_PROSP"
nomeprog := "REL_PROSP"
nTipo    := 0
nLin     := 0
nTamNf   := 32

//        10        20        30        40        50        60        70        80        90       100       110       120
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1 := "Razao Social                                          CNPJ                    Inscricao               Dt.Import.        "
cabec2 := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptPros(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptPros()

tamanho:= "M"
nTipo  := IIf(aReturn[4]==1,15,18)
li     := 0
m_pag  := 1

li := 60
DbSelectArea(cArqTrb04)
(cArqTrb04)->(DbGoTop())
Do While !(cArqTrb04)->(Eof())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	@ li, 000 PSAY "("+RIGHT((cArqTrb04)->CLIN40,1)+") " + "("+LEFT((cArqTrb04)->CLIN40,6)+") - " + ALLTRIM((cArqTrb04)->CLIN03)
	@ li, 054 PSAY (cArqTrb04)->CLIN12
	@ li, 078 PSAY (cArqTrb04)->CLIN11
	@ li, 102 PSAY DDATABASE
	li:=li+1
	
	(cArqTrb04)->(DbSkip())
	
Enddo

li++
@ li, 000 psay " Legenda: "
li++
@ li, 000 psay " (N) Inclusao de Prospect"
li++
@ li, 000 psay " (A) Alteracao de Cadastro de Cliente"
li++
@ li, 000 psay " (V) Verificar informacoes deste Cliente"

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QUARTA ROTINA -> IMPRESSAO DE ORDENS DE SERVICO DE CON- ³
//³ SERVADORAS. CORRETIVAS E PREVENTIVAS.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_OS(_cVendedor)

cString  := cArqTrb13
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2   := "ordens de servico para conservadoras gerados pelo PALMTOP"
cDesc3   := ""
tamanho  := "P"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := { }
nLastKey := 0
cPerg    := ""
titulo   := "ORDENS DE SERVICO - ROTA: "+_cVendedor+" - IMPORTADAS"
wnrel    := "REL_OS"
nomeprog := "REL_OS"
nTipo    := 0
nLin     := 0
nTamNf   := 32

           //        10        20        30        40        50        60        70        80        90
           //012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
Cabec1   := "Ord Servico   Cliente      Nome Do Cliente                    Data  O.S.        "
Cabec2   := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptOs(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptOs()

SetRegua(LastRec())

nTipo := IIf(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea(cArqTrb13)
Do While !(cArqTrb13)->(Eof())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	_cNomCli:=""
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+RIGHT((cArqTrb13)->CONS01,06))
		_cNomcli := SA1->A1_NOME
	EndIf
	
	@ li, 003 PSAY (cArqTrb13)->CONS32
	@ li, 014 PSAY RIGHT((cArqTrb13)->CONS01,06)
	@ li, 027 PSAY LEFT(_cNomCli,35)
	@ li, 069 PSAY DTOC(STOD((cArqTrb13)->CONS03))
	li++
	
	_cObserva := IIf((cArqTrb13)->CONS04 == 'S', 'As Tampas Grudam/Nao Abrem |'  , '')
	_cObserva += IIf((cArqTrb13)->CONS05 == 'S', 'Lampada VEK Vitrine |'         , '')
	_cObserva += IIf((cArqTrb13)->CONS06 == 'S', 'Lampada VEK Luminoso |'        , '')
	_cObserva += IIf((cArqTrb13)->CONS07 == 'S', 'Lampada Backlight |'           , '')
	_cObserva += IIf((cArqTrb13)->CONS08 == 'S', 'Rodizios |'                    , '')
	_cObserva += IIf((cArqTrb13)->CONS09 == 'S', 'Moldura do Gabinete Inferior |', '')
	_cObserva += IIf((cArqTrb13)->CONS10 == 'S', 'Puxador Superior da Tampa |'   , '')
	_cObserva += IIf((cArqTrb13)->CONS11 == 'S', 'Puxador Inferior da Tampa |'   , '')
	_cObserva += IIf((cArqTrb13)->CONS12 == 'S', 'Barulho No Equipamento |'      , '')
	_cObserva += IIf((cArqTrb13)->CONS13 == 'S', 'Gela Muito |'                  , '')
	_cObserva += IIf((cArqTrb13)->CONS14 == 'S', 'Gela Pouco |'                  , '')
	_cObserva += IIf((cArqTrb13)->CONS15 == 'S', 'Interruptor Da Lampada |'      , '')
	_cObserva += IIf((cArqTrb13)->CONS16 == 'S', 'Cabo de Forca |'               , '')
	_cObserva += IIf((cArqTrb13)->CONS17 == 'S', 'Degelo Bloqueado |'            , '')
	_cObserva += IIf((cArqTrb13)->CONS18 == 'S', 'Gelo no Gabinete |'            , '')
	_cObserva += IIf((cArqTrb13)->CONS19 == 'S', 'Flecha |'                      , '')
	_cObserva += IIf((cArqTrb13)->CONS10 == 'S', 'Vazamento de Agua |'           , '')
	_cObserva += IIf((cArqTrb13)->CONS21 == 'S', 'Grade do Motor |'              , '')
	_cObserva += IIf((cArqTrb13)->CONS22 == 'S', 'Fechadura das Tampas |'        , '')
	_cObserva += IIf((cArqTrb13)->CONS23 == 'S', 'Adesivar |'                    , '')
	_cObserva += IIf((cArqTrb13)->CONS24 == 'S', 'Revisao Preventiva |'          , '')
	_cObserva += IIf((cArqTrb13)->CONS25 == 'S', 'Esticador de Tampa |'          , '')
	_cObserva += IIf((cArqTrb13)->CONS26 == 'S', 'Gaxeta |'                      , '')
	_cObserva += IIf((cArqTrb13)->CONS27 == 'S', 'Acrilico do Backlight |'       , '')
	_cObserva += IIf((cArqTrb13)->CONS28 == 'S', 'Moldura do Gabinete Superior |', '')
	_cObserva += IIf((cArqTrb13)->CONS29 == 'S', 'Lateral do Backlight |'        , '')
	_cObserva += (cArqTrb13)->CONS30 + CHR(13) + CHR(10)
	
	@ li, 000 PSAY "Problemas: " + _cObserva
	li++
	
	(cArqTrb13)->(DbSkip())
	
Enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QUINTA ROTINA -> IMPRESSAO DE MOTIVOS DE NAO ATENDIMEN- ³
//³ TO DE CLIENTES.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_FROTE(_cVendedor)

cString  := cArqTrb17
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2   := "atendimentos fora do roteiro importados do palm"
cDesc3   := ""
tamanho  := "P"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := { }
nLastKey := 0
cPerg    := ""
titulo   := "ATENDIMENTOS FORA DE ROTEIRO - ROTA: "+_cVendedor
wnrel    := "REL_FROTE"
nomeprog := "REL_FROTE"
nTipo    := 0
nLin     := 0
nTamNf   := 32

         //        10        20        30        40        50        60        70        80
         //01234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1 := "Codigo  Nome do Cliente                  Motivo do Nao Atendimento              "
cabec2 := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFRote(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptFRote()

nTipo := IIf(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea(cArqTrb17)
Do While !(cArqTrb17)->(Eof())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	@ li, 000 PSAY SubStr((cArqTrb17)->ATEN01,3,6)
	@ li, 008 PSAY LEFT(fBuscaCpo("SA1",1,xFilial("SA1")+RIGHT((cArqTrb17)->ATEN01,6),"A1_NOME"),30)
	@ li, 040 PSAY LEFT((cArqTrb17)->ATEN04,38)
	li:=li+1
	@ li, 011 PSAY LEFT(fBuscaCpo("SA1",1,xFilial("SA1")+RIGHT((cArqTrb17)->ATEN01,6),"A1_MUN"),30)
	li:=li+1
	
	(cArqTrb17)->(DbSkip())
	
Enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SEXTA ROTINA -> IMPRESSAO DE INCONSISTENCIAS NO PROCES- ³
//³ SO DE INVENTARIO DE CONSERVADORAS PELO PALMTOP          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_INCON(_cVendedor)

cString  := cArqTrb11
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2   := "inconsistencias das conservadoras importadas do palm"
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := { }
nLastKey := 0
cPerg    := ""
titulo   := "INCONSISTENCIAS DAS CONSERVADORAS - ROTA: "+_cVendedor
wnrel    := "REL_INCON"
nomeprog := wnrel
nTipo    := 0
nLin     := 0
nTamNf   := 32

//                 10        20        30        40        50        60        70        80       90       100        110      120
//         01234567890123456789012345678901234567890123456789012345678901234567890123456789123456789012345678901234567890123456789
Cabec1 := "Sit  Cliente                                           Ativo     Marca       Modelo                            "
Cabec2 := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFCons(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptFCons()

nTipo := IIf(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea(cArqTrb11)
Do While !(cArqTrb11)->(Eof())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	
	_cDesMod := ""
	_cDesMod := TABELA("ZC",(cArqTrb11)->incon06)
	
	If (cArqTrb11)->incon07 == "S"
		@ li, 000 psay "ERR"
	Else
		@ li, 000 psay "OK"
	EndIf
	
	@ li, 005 psay RIGHT((cArqTrb11)->incon01,6)
	@ li, 013 psay LEFT(fBuscaCpo("SA1",1,xFilial("SA1")+RIGHT((cArqTrb11)->INCON01,06),"A1_NOME"),25)
	@ li, 042 psay (cArqTrb11)->incon02
	@ li, 052 psay LEFT(fBuscaCpo("ST7",1,xFilial("ST7")+(cArqTrb11)->incon05,"T7_NOME"),10)
	@ li, 064 psay _cDesMod
	if (cArqTrb11)->incon07 == "S"
		li++
		@ li, 005 psay "INCONSISTENCIA(S): "+(cArqTrb11)->incon09
		if ! empty((cArqTrb11)->incon04)
			li++
			@ li, 005 psay "OBSERVACAO GERAL : " + LEFT((cArqTrb11)->incon04,100)
		endif
	endif
	
	li:=li+1
	
	(cArqTrb11)->(dbskip())
	
EndDo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Impressao das movimentações de conservadoras importadas
//pelos palmtops Dos vEndeDores
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
Static Function Rel_MVC(_cVendedor)

cString  := cArqTrb12
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2   := "movimentacoes das conservadoras importadas Do palm"
cDesc3   := ""
tamanho  := "M"
aReturn  := {"ZebraDo", 1,"Administracao", 1, 2, 1, "",1}
aLinha   := {}
nLastKey := 0
cPerg    := ""
titulo   := "MOVIMENTAÇÃO DE CONSERVADORAS - ROTA: "+_cVendedor
wnrel    := "REL_MVC"
nomeprog := "REL_MVC"
nTipo    := 0
nLin     := 0
nTamNf   := 32

//                 10        20        30        40        50        60        70        80       90       100        110      120
//         01234567890123456789012345678901234567890123456789012345678901234567890123456789123456789012345678901234567890123456789
Cabec1 := "Cliente                                             Numero    Data Importação           "
Cabec2 := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
EndIf

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
EndIf

RptStatus({|| RptMvCon(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptMvCon()

nTipo := IIf(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea(cArqTrb12)
Do While !(cArqTrb12)->(EOF())
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	_cNomCli:=""
	_cNomCli:=fBuscaCpo("SA1",1,xFilial("SA1")+RIGHT((cArqTrb12)->MOCON01,06)+"01","A1_NOME")
	
	@ li, 000 PSAY RIGHT((cArqTrb12)->MOCON01,06)+" - "+ALLTRIM(_cNomCli)
	@ li, 052 PSAY (cArqTrb12)->MOCON42
	@ li, 062 PSAY DTOC(DDATABASE)
	li:=li+1
	
	(cArqTrb12)->(DbSkip())
	
EndDo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ IMPRESSAO DE PEDIDOS IMPORTADOS      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_Ped(_cVendedor)

cString  := cArqTrb00
cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2   := "pedidos gerados pelo PALMTOP"
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha   := { }
nLastKey := 0
cPerg    := ""
titulo   := "PEDIDOS - ROTA: "+_cVendedor+" - IMPORTADOS"
wnrel    := "REL_PED"
nomeprog := "REL_PED"
nTipo    := 0
nLin     := 0
nTamNf   := 32

//                 10        20        30        40        50        60        70        80       90       100        110      120
//         01234567890123456789012345678901234567890123456789012345678901234567890123456789123456789012345678901234567890123456789
Cabec1 := "Pedido    Informacoes do Cliente                             Municipio        Data Ped         Volumes          Peso  "
Cabec2 := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptDetail()

nTipo    := IIf(aReturn[4]==1,15,18)
li       := 0
m_pag    := 1
_nTotP   := 0
_nTotV   := 0
_nTotQ   := 0
li       := 60
_aInfPed := {}


//TRATAMENTO DO ARQUIVO PARA O CALCULO DE VOLUMES DOS PEDIDOS
DbSelectArea(cArqTrb00)
(cArqTrb00)->(DbGoTop())
Do While !(cArqTrb00)->(EOF())
   
   _aInfPed := Calc_Vol((cArqTrb00)->P01, (cArqTrb00)->P02, (cArqTrb00)->P03)
   
   RecLock(cArqTrb00,.F.)
   (cArqTrb00)->P09 := _aInfPed[1]
   (cArqTrb00)->P10 := _aInfPed[2]
   MsUnlock(cArqTrb00)
   
   (cArqTrb00)->(DbSkip())
EndDo

//
DbSelectArea(cArqTrb00)
(cArqTrb00)->(DbGoTop())
Do While !(cArqTrb00)->(EOF())
	
	If li>=58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	@ li, 000 PSAY (cArqTrb00)->P01
	@ li, 010 PSAY (cArqTrb00)->P02
	@ li, 017 PSAY (cArqTrb00)->P03
	@ li, 020 PSAY Substr((cArqTrb00)->P04,1,39)
	@ li, 061 PSAY Left(fBuscaCpo("SA1",1,xFilial("SA1")+(cArqTrb00)->P02+(cArqTrb00)->P03,"A1_MUN"),15)
	@ li, 078 PSAY (cArqTrb00)->P06
	@ li, 092 PSAY (cArqTrb00)->P09 PICTURE "@E 999,999.99"
	@ li, 106 PSAY (cArqTrb00)->P10 PICTURE "@E 999,999.99"
	
	If !EMPTY((cArqTrb00)->P08) .And. (LEN(ALLTRIM((cArqTrb00)->P08)) > 1)
	   li++
	   @ li, 000 PSAY "OBSERVACAO DO VENDEDOR: "+ALLTRIM((cArqTrb00)->P08)
	EndIf
	
	li++
	
	_nTotP ++
	_nTotV += (cArqTrb00)->P09
	_nTotQ += (cArqTrb00)->P10
	(cArqTrb00)->(DbSkip())
EndDo
li++
@ li, 000 psay "TOTAL PEDIDOS: "+TRANSFORM(_nTotP, "@E 99999" )
@ li, 092 psay _nTotV PICTURE "@E 999,999.99"
@ li, 106 psay _nTotQ PICTURE "@E 999,999.99"

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return

//CALCULA O TOTAL DE VOLUMES DOS PEDIDOS PARA IMPRESSAO NO RELATORIO
Static Function Calc_Vol(_cPedido, _cCliente, _cLojaCli)
Local _aArea  := GetArea()
Local cTrbArq := GetNextAlias()
Local _sQuery := ""
Local _aTmp   := {}

_sQuery := ""
_sQuery += " SELECT SC5.C5_PBRUTO PESO, "
_sQuery += "        SUM(SC6.C6_QTDVEN) QUANT "
_sQuery += "   FROM "+RetSQLName("SC5")+" SC5, "
_sQuery += "        "+RetSQLName("SC6")+" SC6 "
_sQuery += "  WHERE SC6.D_E_L_E_T_ = '' "
_sQuery += "    AND SC6.C6_FILIAL  = '"+xFilial("SC6")+"' "
_sQuery += "    AND SC6.C6_LOJA    = SC5.C5_LOJACLI
_sQuery += "    AND SC6.C6_CLI     = SC5.C5_CLIENTE
_sQuery += "    AND SC6.C6_NUM     = SC5.C5_NUM "
_sQuery += "    AND SC5.D_E_L_E_T_ = '' "
_sQuery += "    AND SC5.C5_FILIAL  = '"+xFilial("SC5")+"' "
_sQuery += "    AND SC5.C5_LOJACLI = '"+_cLojaCLi+"' "
_sQuery += "    AND SC5.C5_CLIENTE = '"+_cCliente+"' "
_sQuery += "    AND SC5.C5_NUM     = '"+_cPedido+"'"
_sQuery += " GROUP BY SC5.C5_PBRUTO "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cTrbArq,.F.,.F.)
If !(cTrbArq)->(Eof())
	AADD(_aTmp,(cTrbArq)->QUANT)
	AADD(_aTmp,(cTrbArq)->PESO)
EndIf
(cTrbArq)->(DbCloseArea())
RestArea(_aArea)

Return(_aTmp)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Evandro Mugnol       ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    PYME   GRPSXG   HELP  PICTURE     IDFIL
AADD(_aRegs,{cPerg, "01", "Codigo do vendedor ?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "02", "Sequencia Importacao ?        ", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "03", "Importa Vendas/Indenizacoes ? ", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",           "mv_par03", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "04", "Importa Clientes ?            ", "",    "",    "mv_ch4", "N", 01, 0,  0,     "C", "",           "mv_par04", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "05", "Importa Atendimentos ?        ", "",    "",    "mv_ch5", "N", 01, 0,  0,     "C", "",           "mv_par05", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "06", "Importa OS de Conservadoras ? ", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",           "mv_par06", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "07", "Valor Liberado de Indeniz. ?  ", "",    "",    "mv_ch7", "N", 05, 2,  0,     "G", "",           "mv_par10", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "08", "Importa Movim. de Conserv. ?  ", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",           "mv_par08", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "09", "Importa Roteiros ?            ", "",    "",    "mv_ch9", "N", 01, 0,  0,     "C", "",           "mv_par09", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "10", "Importa Inventario de Cons. ? ", "",    "",    "mv_cha", "N", 01, 0,  0,     "C", "",           "mv_par07", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Codigo da Rota para importação das in-  ", "formações enviadas pelo sistema dos ven-", "dedores.                                "}})
AADD (_aHelps, {"02", {"Seqüência numerica que compõe a nomen-  ", "clatura dos arquivos enviados. Exemplo: ", "PED008.000 ou PED009.111.               "}})
AADD (_aHelps, {"03", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações dos pedi- ", "dos de venda e indenizações.            "}})
AADD (_aHelps, {"04", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações relativas ", "a clientes: prospects, concorrencia, etc"}})
AADD (_aHelps, {"05", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações relativas ", "a atendimentos realizados.              "}})
AADD (_aHelps, {"06", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações das ordens", "de serviço de conservadoras.            "}})
AADD (_aHelps, {"07", {"Informe neste parâmetro o valor maximo  ", "para a liberação de indenizações automa-", "ticamente pelo sistema. Valor maximo li-","berado: R$ 50,00                        "}})
AADD (_aHelps, {"08", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações relativas ", "as movimentações de conservadoras.      "}})
AADD (_aHelps, {"09", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações das alte- ", "rações de roteiro efetuadas.            "}})
AADD (_aHelps, {"10", {"Informe 'Sim' neste parâmetro para que a", "rotina importe as informações relativas ", "ao inventario de conservadoras.         ","Esta rotina e executada anualmente.     "}})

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
