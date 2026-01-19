// Programa:   M460Mark
// Descricao:  P.E. antes da geracao das NF de saida. Serve como validacao para impedir a geracao das notas.

//

// --------------------------------------------------------------------------
user function m460mark ()
local lRet      := .T.
local _aPendD04  := {}
local _aPed      := {}
local _aAreaAnt  := u_ml_srarea ()
local _sMarca    := ParamIXB [1]  // "marca" do markbrowse do SC9 (pedidos selecionados pelo usuario)
Local _cPerg1 := 'MT461A    '
Local _cPerg2 := 'MT460A    '
Local _lMarcou := ParamIXB[2]
pergunte(_cPerg1,.F.)


_aPed = _PedMarc2 () //retorna todos os pedidos marcados


if Len(_aPed) > 0 //todos os pedidos que estão marcados
	

	//Verifica os pedidos e procura por contratos errados.
	
	For nx := 1 to Len(_aPed)
		
		_cPedido  := _aPed[nx][2]
		_nSldBoni := 0
		_nx2 := 0
		    
		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+_aPed[nx][2])
		
		While nx <= Len(_aPed) .and. _cPedido == _aPed[nx][2]
		                                                                  
			DbSelectArea("SC6")
			DbSetOrder(1)
			If DbSeek(_aPed[nx][1]+_aPed[nx][2]+_aPed[nx][3]+_aPed[nx][5])
				_cTes := SC6->C6_TES
				_lBonif := fbuscacpo('SF4',1,xFilial('SF4') + _cTes,'F4_TPCONTA') == "53"
				
				If _lBonif
					_nSldBoni += SC6->C6_VALOR				
				Endif				
			
			Endif 
			 
			_nx2 := nx
			nx++ 
					
		Enddo
	    
	   	nx := _nx2
	   	
		If _nSldBoni > 0	
			 
			If !Empty(sc5->c5_ctrboni)                                                                                                         
				//Apura o saldo do contrato
				_nSldCont := 0
				_dDataFin := Ctod("")
				_dDataIni := Ctod("")
				DbSelectArea("SZR")
				DbSetOrder(2)
				If DbSeek(xFilial("SZR") + sc5->c5_cliente + sc5->c5_lojacli + sc5->c5_ctrboni)
					_nSldCont := SZR->ZR_SALDO
					_dDataFin := SZR->ZR_DTFIN
					_dDataIni := SZR->ZR_DTINI
				Endif
				
				
				
				If (_nSldBoni - SC5->C5_DESCONT) > _nSldCont
					msgAlert("Valor do pedido (R$ "+ Alltrim(transform(_nSldBoni - SC5->C5_DESCONT,"@E 999,999.99"))+") MAIOR que o SALDO (R$ "+ Alltrim(transform(_nSldCont,"@E 999,999.99"))+") do contrato de bonificacao. Pedido:"+SC5->C5_NUM, "Atenção!!! Bonificacao a Maior" )
					lRet := .F.  //bloqueia para não faturar
				ElseIf !(_dDataIni <= DDATABASE .and. DDATABASE <= _dDataFin )
					msgAlert("Data do pedido está fora do periodo do contrato de bonificacao. Pedido:"+SC5->C5_NUM, "Atenção!!! Contrato de Bonificacao Vencido" )
					lRet := .F.  //bloqueia para não faturar
				EndIf
				
		    Else
		    	//20201204
				If FwCodEmp() == '03'
					lRet := .T.  //WB
				else
					msgAlert("Pedido com itens bonificados mas não possui contrato informado. Pedido:"+SC5->C5_NUM, "Atenção!!! Bonificacao" )
					lRet := .F.  //DIWIBOM
				endif       
		    Endif
		Endif
	Next
	
Endif

U_ML_SRAREA (_aAreaAnt)
pergunte(_cPerg2,.F.)

return lRet




// --------------------------------------------------------------------------
// Verifica se todos os itens do pedido foram marcados.
Static Function _PedMarc ()
local _lRet      := .T.
local _sMarca    := ParamIXB [1]  // "marca" do markbrowse do SC9 (pedidos selecionados pelo usuario)
local _sQuery    := ""
local _aRetSql   := {}

_sQuery := ""
_sQuery += " SELECT DISTINCT(C9_PEDIDO) "
_sQuery +=   " FROM " + RETSQLName ("SC9") + " SC9 "
_sQuery +=  " WHERE SC9.C9_OK     = '" + _sMarca + "'"
_sQuery +=    " AND SC9.C9_FILIAL  = '" + xFilial ("SC9") + "'"
_sQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
_sQuery +=    " AND SC9.C9_NFISCAL = ''"

_aRetSql := U_Qry2Array(_sQuery)

return _aRetSql



// --------------------------------------------------------------------------
// Verifica se todos os itens do pedido foram marcados.
Static Function _PedMarc2()
local _lRet      := .T.
local _sMarca    := ParamIXB[1]
local _lMarca    := ParamIXB[2]
local _sQuery    := ""
local _aRetPed   := {}
local _aRetSQL   := {}

_sQuery := " SELECT C9_FILIAL,C9_PEDIDO,C9_ITEM,C9_SEQUEN,C9_PRODUTO "
_sQuery +=   " FROM " + RETSQLName ("SC9") + " SC9 "
_sQuery +=    " WHERE SC9.C9_FILIAL  = '" + xFilial ("SC9") + "'"
_sQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
_sQuery +=    " AND SC9.C9_NFISCAL = ''"
_sQuery +=    " AND SC9.C9_BLEST = '' AND SC9.C9_BLCRED = '' "
_sQuery +=    "	AND SC9.C9_PEDIDO BETWEEN '"+mv_par05+"' and '"+mv_par06+"' "
_sQuery +=    "	AND SC9.C9_CLIENTE BETWEEN '"+mv_par07+"' and '"+mv_par08+"' "
_sQuery +=    "	AND SC9.C9_LOJA BETWEEN '"+mv_par09+"' and '"+mv_par10+"' "
_sQuery +=    " AND SC9.C9_DATALIB BETWEEN '"+DTOS(mv_par11)+"' and '"+DTOS(mv_par12)+"' "
_sQuery +=    " order by C9_PEDIDO, C9_ITEM "

_aRetSql := U_Qry2Array(_sQuery)

For nx := 1 to Len(_aRetSql)
	
	
	//Posiciona no SC9
	DbSelectArea("SC9")
	DbSetOrder(1)//00 006779610501209655
	DbSeek(_aRetSql[nx][1]+_aRetSql[nx][2]+_aRetSql[nx][3]+_aRetSql[nx][4]+_aRetSql[nx][5] )
	If ! ((SC9->C9_OK != PARAMIXB[1] .And. PARAMIXB[2] .AND. !A460AVALIA()) .Or.(SC9->C9_OK == PARAMIXB[1] .And. !PARAMIXB[2]))
		//next
		nx++
		Loop
	Else
		
		AADD(_aRetPed, {_aRetSql[nx][1],_aRetSql[nx][2],_aRetSql[nx][3],_aRetSql[nx][4],_aRetSql[nx][5] })
	Endif
	
	
	
Next


Return _aRetPed

