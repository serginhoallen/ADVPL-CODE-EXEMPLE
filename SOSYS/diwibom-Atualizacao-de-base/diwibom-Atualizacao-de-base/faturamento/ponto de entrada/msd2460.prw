#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MSD2460  ³ Autor ³ Marcos / Silvio       ³ Data ³ 25.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada usado na gravacao dos itens da nf         ³±±
L±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 28/02/06 ³ Eleandro      ³ Atualizar o acumulado de venda - SZY       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MSD2460()

Local _aAmb     := U_SalvaAmb()
Local _aAreaSA1 := {}
Local _aAreaSZY := {}
Local _aAreaSZN := {}
Local _aAreaSZM := {}
Local _aAreaSD2 := {}
Local _aAreaT   := {}
Local _cCodCli  := sd2->d2_cliente
Local _cLojCli  := sd2->d2_loja
Local _cAno     := strzero(year(sd2->d2_emissao),4)
Local _cMes     := strzero(month(sd2->d2_emissao),2)
Local _cCodGru  := sd2->d2_grupo
Local _cCodSub  := FBUSCACPO("SB1",1,xFilial("SB1")+sd2->d2_cod,"B1_SUBGPO")
Local _nQtLitr  := sd2->d2_quant * FBUSCACPO("SB1",1,xFilial("SB1")+sd2->d2_cod,"B1_DCONV") //Troca_Segunda_Unidade sd2->d2_qtsegum //20230606 - Troca_Segunda_Unidade
Local _nQtCaix  := sd2->d2_quant
Local _nValor   := sd2->d2_total
Local _Calcula  := ALLTRIM(FBUSCACPO("SF4",1,xFilial("SF4")+sd2->d2_tes, "F4_CALCLIT"))
Local _lCondic  := iif(_Calcula == "S",.T.,.F.)
Local _cVended  := sf2->f2_vend1
Local _cProdut  := sd2->d2_cod


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina que grava dados itens nota       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aAreaSD2 := GetArea()
Reclock("SD2",.F.)
SD2->D2_DESCRI := SC6->C6_DESCRI         // descricao do produto
SD2->D2_DESCLI := SC6->C6_DESCLI         // desconto concedido ao cliente
SD2->D2_DESPRM := SC6->C6_DESPRM         // desconto promocional
SD2->D2_DESIND := SC6->C6_DESIND         // desconto indenizacao
//20130829 - Código promoção
SD2->D2_CODPROM := SC6->C6_CODPROM        // código promoção

//20160225
SD2->D2_CODBONI := SC6->C6_CODBONI


Msunlock("SD2")
RestArea(_aAreaSD2)

_aAreaT := GetArea()
//20171214
//Begin Transaction

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina que grava acumulado de venda     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if _lCondic
	
		_aAreaSZY := GetArea()
		
		dbselectarea("SZY")
		dbsetorder(1)
		if dbseek(xFilial("SZY") + _cCodcli + _cLojCli + _cAno + _cMes + _cCodGru + _cCodSub )
			// acumula totais de venda
			reclock("SZY", .f. )
			szy->zy_litros += _nQtLitr
			szy->zy_valor  += _nValor
			msunlock("SZY")
		else
			// cria novo registro de totais de venda
			dbselectarea("SZY")
			reclock("SZY",.T.)
			szy -> zy_filial := xFilial("SZY")
		   	szy -> zy_cli    := _cCodCli
			szy -> zy_loja   := _cLojCli
			szy -> zy_ano    := _cAno
			szy -> zy_mes    := _cMes
			szy -> zy_grupo  := _cCodGru
			szy -> zy_subgpo := _cCodSub
			szy -> zy_nomcli := posicione("SA1",1,xFilial("SA1")+_cCodcli+_cLojCli,"A1_NOME")
			szy -> zy_litros := _nQtLitr
			szy -> zy_valor  := _nValor
			szy -> zy_ref    := "S"
			msunlock("SZY")
		endif
		
		U_FB115FAT(_cCodcli, _cLojCli)
      
      RestArea(_aAreaSZY)

	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina que grava metas atingidas vendedor + mesano + grupo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aAreaSZN := GetArea()
   dbselectarea("SZN")
   dbsetorder(1)
   if dbseek(xFilial("SZN") + _cMes + _cAno + _cVended + _cCodGru ) .and. _lCondic
      
      reclock("SZN", .f. )
      szn -> zn_ating += _nQtLitr
      msunlock("SZN")

   endif
   RestArea(_aAreaSZN)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina que grava metas atingidas vendedor + anomes + produto ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aAreaSZM := GetArea()
   dbselectarea("SZM")
   dbsetorder(1)
   if dbseek(xFilial("SZM") + _cVended + _cAno + _cMes + _cProdut ) .and. _lCondic

      reclock("SZM", .f. )     
      szm -> zm_aticxs += _nQtCaix       
      msunlock("SZM")
     
   endif
   RestArea(_aAreaSZM)
   	
   	If FwCodEmp() == "01" //20201217 - Marchi - Só deve executar para a empresa 01 (Diwibom)
		_aAreaSA1 := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+_cCodCli+_cLojCli)
		   RecLock("SA1",.F.)
			Do Case
				Case _cAno == "2003"
					SA1->A1_LITRAG7 := SA1->A1_LITRAG7 + _nQtLitr
				Case _cAno == "2004"
					SA1->A1_LITRAG8 := SA1->A1_LITRAG8 + _nQtLitr
				Case _cAno == "2005"
					SA1->A1_LITRAG9 := SA1->A1_LITRAG9 + _nQtLitr
				Case _cAno == "2006"
					SA1->A1_LITRAGA := SA1->A1_LITRAGA + _nQtLitr
				Case _cAno == "2007"
					SA1->A1_LITRAGB := SA1->A1_LITRAGB + _nQtLitr
				Case _cAno == "2008"
				   SA1->A1_LITRAGC := SA1->A1_LITRAGC + _nQtLitr
				Case _cAno == "2009"
				   SA1->A1_LITRAGD := SA1->A1_LITRAGD + _nQtLitr
			   Case _cAno == "2010"
				   SA1->A1_LITRAGE += _nQtLitr
				Case _cAno == "2011"
				   SA1->A1_LITRAGF += _nQtLitr
				Case _cAno == "2012"
				   SA1->A1_LITRAGG += _nQtLitr			   
				Case _cAno == "2013"
				   SA1->A1_LITRAGH += _nQtLitr
				Case _cAno == "2014"
				   SA1->A1_LITRAGI += _nQtLitr
				Case _cAno == "2015"
				   SA1->A1_LITRAGJ += _nQtLitr
				Case _cAno == "2016"
				   SA1->A1_LITRAGK += _nQtLitr
				Case _cAno == "2017"
				   SA1->A1_LITRAGL += _nQtLitr
				Case _cAno == "2018" //20180208
				   SA1->A1_LITRAGM += _nQtLitr
				Case _cAno == "2019" //20190103
				   SA1->A1_LITRAGN += _nQtLitr
				Case _cAno == "2020" //20200116
				   SA1->A1_LITRAG3 += _nQtLitr
				Case _cAno == "2021" //20210210 - Marchi
				   SA1->A1_LITRAG2 += _nQtLitr
				Case _cAno == "2022" //20220414 - Marcelo
				   SA1->A1_LITRAG1 += _nQtLitr
				Case _cAno == "2023" //20230214 - Marcelo
				   SA1->A1_LITRAG4 += _nQtLitr				   
				otherwise
					
			EndCase
		   MsUnlock("SA1")
		Endif
		RestArea(_aAreaSA1)
	EndIf

//End Transaction

RestArea(_aAreaT)

//atualizacao de litros no cadastro de clientes

//testa para avisar cliente para criar campo
_cdia := SubStr(Dtos(dDatabase),7,2)
_cmes := SubStr(Dtos(dDatabase),5,2)
_cAno := SubStr(Dtos(dDatabase),1,4)

if _cmes == "12" .and. _cdia >= '15'
//	msgalert("Atencao! Deve ser criado o campo de litros para o próximo ano!")
endif

U_SalvaAmb(_aAmb)

Return
