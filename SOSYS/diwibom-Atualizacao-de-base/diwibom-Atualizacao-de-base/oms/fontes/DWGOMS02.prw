#Include 'Protheus.ch'



/*Gatilho para sugerir código de produto de acordo com o preenchimento do Grupo do produto*/


User Function DWGOMS02()

Local _cGrupo     := M->B1_GRUPO
Local _cCodigo    := M->B1_COD

DbSelectArea("SBM")
DbSetOrder(1)
DbSeek(xFilial("SBM")+_cGrupo)


If !Empty(SBM->BM_CODPROD) 
	
	
	_cQuery := " select DISTINCT B1_COD "
	_cQuery += " from " + RetSqlname("SB1") 
	_cQuery += " where D_E_L_E_T_ = '' "
	_cQuery += " and B1_COD  BETWEEN '"+SBM->BM_CODPROD+"' and '"+SBM->BM_CODPRFI+"'"
	_cQuery += " and LEN(B1_COD) = " + cvaltochar(Len(alltrim(SBM->BM_CODPROD)))
	_cQuery += " Order by B1_COD " 
	_aRetQry = U_Qry2Array (_cQuery)
	
	//Verificar se existe um código vago entre a faixa de códigos
	
	_lContinua := .T.
	_lUsa := .F.
	nx := 1
	
	If Len(_aRetQry) > 0
	
		While _lContinua 
		
			//se o proximo é  
			If Alltrim(_aRetQry[nx][1]) ==  SBM->BM_CODPRFI// limite
				MsgAlert("Faixa de códigos chegou ao limite. Verifique o cadastro de grupos de produtos.","Códigos de Produtos")
				_lContinua := .F.
				Exit
			Else
				
				_cCodIni  := Alltrim(_aRetQry[nx][1])
				_cNovoCod := Soma1(Alltrim(_aRetQry[nx][1]))
				If (nx+1) > Len(_aRetQry) .or.  _cNovoCod <> Alltrim(_aRetQry[nx+1][1])
				 // se o proximo código for diferente a lista 
					_lContinua := .F.
					_lUsa := .T.
					Exit
				
				Endif
				
			Endif
			
			nx++
		Enddo
		

		If _lUsa	
			//_cNovoCod := Soma1(Alltrim(_aRetQry[1][1]))
			If MsgYesNo("Para este grupo deve-se utilizar o código "+_cNovoCod+", considerar sugestão?","Código de produto")
				_cCodigo := _cNovoCod
				//define nova faixa inicial
				Reclock("SBM")
					SBM->BM_CODPROD := _cCodIni
				MsUnlock()
				
			Endif
		Endif
	Else
		_cNovoCod := SBM->BM_CODPROD
		If MsgYesNo("Para este grupo deve-se utilizar o código "+_cNovoCod+", considerar sugestão?","Código de produto")
			_cCodigo := SBM->BM_CODPROD
		EndIf
	Endif
Endif

Return _cCodigo

