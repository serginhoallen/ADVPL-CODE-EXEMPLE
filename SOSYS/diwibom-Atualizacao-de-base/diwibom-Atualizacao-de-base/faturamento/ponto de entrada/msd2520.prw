#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MSD2520  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Fev/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada apos Exclusao do Item (SD2) da NF de Saida³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MSD2520()

Local _aArea    := GetArea()
Local _cCodCli  := sd2 -> d2_cliente
Local _cLojCli  := sd2 -> d2_loja
Local _cAno     := strzero(  year(sd2 -> d2_emissao) , 4)
Local _cMes     := strzero( month(sd2 -> d2_emissao) , 2)
Local _cCodGru  := sd2 -> d2_grupo
Local _cCodSub  := FBUSCACPO("SB1",1,xFilial("SB1") + sd2 -> d2_cod , "B1_SUBGPO")
Local _nQtLitr  := sd2->d2_quant * FBUSCACPO("SB1",1,xFilial("SB1")+sd2->d2_cod,"B1_DCONV") //Troca_Segunda_Unidade sd2->d2_qtsegum //20230606 - Troca_Segunda_Unidade
Local _nQtCaix  := sd2 -> d2_quant
Local _nValor   := sd2 -> d2_total
Local _Calcula  := ALLTRIM(FBUSCACPO("SF4",1,xFilial("SF4") + sd2 -> d2_tes , "F4_CALCLIT"))
Local _lCondic  := iif(_Calcula == "S" , .t. , .f. )
Local _cVended  := sf2 -> f2_vend1
Local _cProdut  := sd2 -> d2_cod

//20171412
Begin Transaction

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina que retorna o acumulado de venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if _lCondic
		dbselectarea("SZY")
		dbsetorder(1)
		if dbseek(xFilial("SZY") + _cCodcli + _cLojCli + _cAno + _cMes + _cCodGru + _cCodSub )
			// retorna acumula totais de venda
			reclock("SZY", .f. )
			szy -> zy_litros -= _nQtLitr
			szy -> zy_valor  -= _nValor
			msunlock()
			// caso tenha ficado zerado o registro deleta
			if szy -> zy_litros == 0
				dbselectarea("SZY")
				reclock("SZY", .f. )
				dbdelete()
				msunlock()
			endif
			U_FB115FAT(_cCodcli, _cLojCli)
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina que grava metas atingidas vendedor + mesano + grupo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbselectarea("SZN")
   dbsetorder(1)
   if dbseek(xFilial("SZN") + _cMes + _cAno + _cVended + _cCodGru ) .and. _lCondic

      if szn -> zn_ating > 0      
         reclock("SZN", .f. )
         szn -> zn_ating -= _nQtLitr
         msunlock("SZN")
      endif   

   endif

  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina que grava metas atingidas vendedor + anomes + produto ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbselectarea("SZM")
   dbsetorder(1)
   if dbseek(xFilial("SZM") + _cVended + _cAno + _cMes + _cProdut ) .and. _lCondic

      if szm -> zm_aticxs > 0
         reclock("SZM", .f. )     
         szm -> zm_aticxs -= _nQtCaix       
         msunlock()
      endif   
     
   endif 
		

End Transaction

restArea(_aArea)


if FwCodEmp() == "01" //20201217 - Marchi - Só deve executar para a empresa 01 (Diwibom)
//----------------------------------------------------------------------------
//atualizacao de litros no cadastro de clientes
_aArea := GetArea()


	//_cCodCli := A1_COD
	//_cLojCli := A1_LOJA
	_xLitros := _nQtLitr
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+_cCodCli+_cLojCli)
	If Found()
		RecLock("SA1",.F.)
		Do Case
			Case _cAno == "2003"
				msgalert("2003")//SA1->A1_LITRAG7 := _xLitros
			Case _cAno == "2004"
				msgalert("2004")//SA1->A1_LITRAG8 := _xLitros
			Case _cAno == "2005"
				msgalert("2005")//SA1->A1_LITRAG9 := _xLitros
			Case _cAno == "2006"
				msgalert("2006")//SA1->A1_LITRAGA := _xLitros
			Case _cAno == "2007"
				SA1->A1_LITRAGB := SA1->A1_LITRAGB - _xLitros
			Case _cAno == "2008"
			   SA1->A1_LITRAGC := SA1->A1_LITRAGC - _xLitros
			Case _cAno == "2009"
			   SA1->A1_LITRAGD := SA1->A1_LITRAGD - _xLitros
		   Case _cAno == "2010"
			   SA1->A1_LITRAGE -= _xLitros
			Case _cAno == "2011"
			   SA1->A1_LITRAGF -= _xLitros
			Case _cAno == "2012"
			   SA1->A1_LITRAGG -= _xLitros
			Case _cAno == "2013"
			   SA1->A1_LITRAGH -= _xLitros
			Case _cAno == "2014"
			   SA1->A1_LITRAGI -= _xLitros
			Case _cAno == "2015"
			   SA1->A1_LITRAGJ -= _xLitros
			Case _cAno == "2016"
			   SA1->A1_LITRAGK -= _xLitros
			Case _cAno == "2017"
			   SA1->A1_LITRAGL -= _xLitros
			Case _cAno == "2018" //20180208
			   SA1->A1_LITRAGM -= _xLitros	
			Case _cAno == "2019" //20190103
			   SA1->A1_LITRAGN -= _xLitros		   	   
			Case _cAno == "2020" //20200116
			   SA1->A1_LITRAG3 -= _xLitros	
			Case _cAno == "2021" //20210210 - Marchi
			   SA1->A1_LITRAG2 -= _xLitros		   	   
			Case _cAno == "2022" //20220414 - Marcelo
			   SA1->A1_LITRAG1 -= _xLitros		   	   
			Case _cAno == "2023" //20230214 - Marcelo
			   SA1->A1_LITRAG4 -= _xLitros		

		EndCase
		MsUnlock()
	Endif

RestArea(_aArea)

endIf
return(.T.)
