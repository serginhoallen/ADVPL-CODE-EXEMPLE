#include "rwmake.ch"
#include "topconn.ch"

user function _RH_COMIDA()

_cAlias :=Alias()


_Total := 0
_Valor1:= 0
_Desc  := 0
_nFerias:=0
_nDom:= 0
_nDesSab:=0
_Sab:=0
_Dom:=0
_nDiastrab:=0
_n130 := 0
_n117 := 0

//msgalert("entrei")

_n090:=fBuscaPD("090","H") // Dias Trabalhados
_n503:=(fBuscaPD("503","H")*(-1)) //Faltas
_n252:=fBuscaPD("252","H") / 7.333  //Atestado tranformado em dias
_n261:=fBuscaPD("261","H") // Ferias
_n131:=fBuscaPD("131","H") // Licenca maternidade
_n117:=fBuscaPD("117","H") // Afastamentos
_n130:=fBuscaPD("130","H") // Afastamentos

//---------------------------  Transforma os dias de atestado sempre inteiro
_xInteiro := int (_n252)  // Trunca (não arredonda)
if _xInteiro < _n252
	_xValor = _xInteiro + 1
else
	_xValor = _xInteiro
endif
_n252:=_xValor
//---------------------------
_cMat:=SRA->RA_MAT
_cNome:=SRA->RA_NOME
_cCC:=SRA->RA_CC
_cCic:=SRA->RA_CIC
_cSind:=SRA->RA_SINDICA
_cHrsMes:=SRA->RA_HRSMES
_dAdmissa:=SRA->RA_ADMISSA
_dDemissa:=SRA->RA_DEMISSA
_cTpAfast:=SRA->RA_SITFOLH
_cDescCC:=POSICIONE("CTT",1,xFilial("CTT")+_cCC,"ctt_desc01")
_MesAno:=GETMV("MV_FOLMES")
_cCalc:=POSICIONE("SZU",1,xFilial("SZU")+_cCc+_MESANO,"ZU_RECALC")	//ALTERADO POR DARIO JR EM 03/07/2018, DE: _cCalc:=POSICIONE("SZU",1,xFilial("SZV")+_cMat+_MESANO,"ZU_RECALC")
_rCalc:=POSICIONE("SZV",1,xFilial("SZV")+_cMat+_MESANO,"ZV_RECAL")
_dias:=Posicione("SZU",1,xFilial("SZU")+_cCC,"ZU_QTE")
_xData:= ddatabase
_sAfas:="N"
_cOK:="N"
_Total:= 0
_PgSab:=Posicione("SZU",1,xFilial("SZU")+_cCC,"ZU_SABADO")
//_Feriado:=Val(Posicione("SZU",1,xFilial("SZU")+_cCC,"ZU_FERIADO"))
_Feriado:=0
_cCalcc:=""
_ccSind:=""
_cCalCC:=IIF(POSICIONE("SZU",1,xFilial("SZU")+SRA->RA_CC,"ZU_CC") <> "","S","N")

DbSelectArea("SZU")
DbSetOrder(2)
Dbseek(xFilial("SZU")+_cCC+_cSind,.f.)

If Found()
	_cCalcc:="S"
	_ccSind:=SZU->ZU_SINDICA
	_nValor:=SZU->ZU_VALOR
Else
	_cCalcc:="N"
Endif

If _ccSind == _cSind
	_xSind:="S"
Else
	_xSind:="N"
Endif

//Ferias

If _cCalCC == "S" .and. _xSind == "S" .AND. _cHrsMes == 220

	If _cTpAfast == "F"
		If Diastrab > 0
			_cCalc:="S"
			_sAfas:="S"
			_dini := firstday(ddatabase)
			_dfim := lastday(ddatabase)
			
			//terminou dentro do mes
			_cQuery := " SELECT R8_DATAINI, R8_DATAFIM "
			_cQuery += " FROM " + RETSQLNAME ("SR8") + " AS SR8  "
			_cQuery += " WHERE R8_TIPO = 'F' AND SR8.D_E_L_E_T_ <> '*' "
			_cQuery += " AND   R8_MAT = '" + _cMat + "'"
			_cQuery += " AND   R8_DATAFIM BETWEEN '" + dtos(_dIni) + "' AND '" + dtos(_dFim) + "'"
			tcquery _cQuery new alias _trb1
			tcsetfield("_trb1","R8_DATAINI","D")
			tcsetfield("_trb1","R8_DATAFIM","D")
			
			_dfimF :=_trb1->r8_datafim
			_dfimFF:=_trb1->r8_datafim
			_TRB1-> ( DBCloseArea() )
			
			//iniciou dentro do mes
			
			_dini:=firstday(ddatabase)
			_dfim:=lastday(ddatabase)
			_cQuery := " SELECT R8_DATAINI, R8_DATAFIM "
			_cQuery += " FROM " + RETSQLNAME ("SR8") +" AS SR8  "
			_cQuery += " WHERE R8_TIPO = 'F' AND SR8.D_E_L_E_T_ <> '*' "
			_cQuery += " AND   R8_MAT = '"+ _cMat +"'"
			_cQuery += " AND   R8_DATAINI BETWEEN '"+dtos(_dIni)+"' AND '"+dtos(_dFim)+"'"
			tcquery _cQuery new alias _trb2
			tcsetfield("_trb2","R8_DATAINI","D")
			tcsetfield("_trb2","R8_DATAFIM","D")
			_diniI:=_trb2->r8_dataini
			_diniII:=_trb2->r8_dataini
			_TRB2->(DBCloseArea())
			
			
			// aqui eu sei exatamente o periodo de ferias
			If empty(_dfimF)
				_dFimF:=lastday(ddatabase)
			Endif
			
			If empty(_dIniI)
				_dIniI:=firstday(ddatabase)
			Endif
			//---------------------------------------------
			
			//            If _dIniI >= firstday(ddatabase) //Ferias inicia dentro do mes ex: 21/12
			//               _dIni:=firstday(ddatabase)    //trabalho de 01/12
			//               _dFimF:= _dIni - 1            // ate 20/12
			//            Endif
			
			//            If _dIniI < firstday(ddatabase) //Ferias inicia no mes anterior ex: 20/11 ate 20/12
			//               _dIni:= _dFimf + 1           //trabalho de 21/12
			//               _dFimF:=lastday(ddatabase)   // ate 31/12
			//            Endif
			
			//Testa Feriados
			
			_diniX:=_diniI
			_diFimX:=_dFimF
			
			If SZU->ZU_FERIADO == "S"
				Do while _diniX <= _diFimX
					
					DbSelectArea("SP3")
					DbSetOrder(1)
					DbSeek(xFilial("SP3")+dtos(_diniX),.f.)
					If Found()
						If _diniX < _diniI .or. _diniX > _dFimF
							_Feriado:=_Feriado + 1
						Endif
					Else
						//Feriado Fixo
						DbSelectArea("SP3")
						DbSetOrder(2)
						DbSeek(xFilial("SP3")+substr(dtos(_diniX),5,4)+"S",.f.)
						If Found()
							If _diniX < _diniI .or. _diniX > _dFimF
								_Feriado:=_Feriado + 1
							Endif
						Endif
					Endif
					_diniX:=_diniX + 1
				EndDo
			Endif
			
			Do while _diniI <= _dFimF
				If dow(_diniI) == 7
					_Sab:=_Sab + 1
				Endif
				If dow(_diniI) == 1
					_Dom:=_Dom + 1
				Endif
				
				_diniI:=_diniI + 1
			EndDo
			
			If _PgSab == "S"
				_tFer:= _n261 - _Dom
				_Total:=(val(_dias) - (_n503 + _n252) - _tFer) - _Feriado
			Else
				_tFer:=_n261 - _Sab - _Dom
				_Total:=(val(_dias) - (_n503 + _n252) - _tFer ) - _Feriado
			Endif
			
		Endif
	Endif	
	If _cTpAfast == "A"
		
		If Diastrab > 0
			_cCalc:="S"
			_sAfas:="S"
			_dini:=firstday(ddatabase)
			_dfim:=lastday(ddatabase)
			
			//terminou dentro do mes
			_cQuery := " SELECT R8_DATAINI, R8_DATAFIM "
			_cQuery += " FROM " + RETSQLNAME ("SR8") +" AS SR8  "
			_cQuery += " WHERE R8_TIPO <> 'F' AND SR8.D_E_L_E_T_ <> '*' "
			_cQuery += " AND   R8_MAT = '"+ _cMat +"'"
			_cQuery += " AND   R8_DATAFIM BETWEEN '"+dtos(_dIni)+"' AND '"+dtos(_dFim)+"'"
			tcquery _cQuery new alias _trb1
			tcsetfield("_trb1","R8_DATAINI","D")
			tcsetfield("_trb1","R8_DATAFIM","D")
			
			_dfimF:=_trb1->r8_datafim
			_dfimFF:=_trb1->r8_datafim
			_TRB1->(DBCloseArea())
			
			//iniciou dentro do mes
			
			_dini:=firstday(ddatabase)
			_dfim:=lastday(ddatabase)
			_cQuery := " SELECT R8_DATAINI, R8_DATAFIM "
			_cQuery += " FROM " + RETSQLNAME ("SR8") +" AS SR8  "
			_cQuery += " WHERE R8_TIPO <> 'F' AND SR8.D_E_L_E_T_ <> '*' "
			_cQuery += " AND   R8_MAT = '"+ _cMat +"'"
			_cQuery += " AND   R8_DATAINI BETWEEN '"+dtos(_dIni)+"' AND '"+dtos(_dFim)+"'"
			tcquery _cQuery new alias _trb2
			tcsetfield("_trb2","R8_DATAINI","D")
			tcsetfield("_trb2","R8_DATAFIM","D")
			_diniI:=_trb2->r8_dataini
			_diniII:=_trb2->r8_dataini
			_TRB2->(DBCloseArea())
			
			
			If empty(_dfimF)
				_dFimF:=lastday(ddatabase)
			Endif
			
			If empty(_dIniI)
				_dIniI:=firstday(ddatabase)
			Endif
			
			//Testa Feriados
			
			_diniX:=_dini
			_diFimX:=_dFim
			
			Do while _diniX <= _diFimX
				
				DbSelectArea("SP3")
				DbSetOrder(1)
				DbSeek(xFilial("SP3")+dtos(_diniX),.f.)
				If Found()
					If _diniX < _diniI .or. _diniX > _dFimF
						_Feriado:=_Feriado + 1
					Endif
				Else
					//Feriado Fixo
					DbSelectArea("SP3")
					DbSetOrder(2)
					DbSeek(xFilial("SP3")+substr(dtos(_diniX),5,4)+"S",.f.)
					If Found()
						If _diniX < _diniI .or. _diniX > _dFimF
							_Feriado:=_Feriado + 1
						Endif
					Endif
				Endif
				_diniX:=_diniX + 1
			EndDo
			
//			msgalert(_diniI)
//			msgalert(_dFimF)
			
			_nqtedt:=((_dFimF -_diniI  )-1)
			
			Do while _diniI <= _dFimF
				If dow(_diniI) == 7
					_Sab:=_Sab + 1
				Endif
				If dow(_diniI) == 1
					_Dom:=_Dom + 1
				Endif
				
				_diniI:=_diniI + 1
			EndDo
			
//			msgalert(_dom)
//			msgalert(_Sab)
			
			
			If _PgSab == "S"
				_tFer:= _Dom
				_Total:=(val(_dias) - _nqtedt)+ (_n503 + _n252 + _tFer + _Feriado)
			Else                    
				_tFer:=_n261 - _Sab - _Dom
				_Total:=(val(_dias) - _nqtedt)+ (_n503 + _n252 + _tFer + _Feriado)
			Endif
            
//            msgalert(_total)
			
			/* RETIRADO DIA 22/09
			If _PgSab == "S"
			msgalert("s")
			msgalert(_pgsab)
			_tFer:=IIF(_n261 > 0,(_n261 - _Dom),_Dom)
			_tFer:= _n130 + _n117 - _Dom
			_Total:=(val(_dias) - (_n503 + _n252) - _tFer) - _Feriado - _n131
			msgalert(_Total)
			Else
			msgalert("n")
			msgalert(_pgsab)
			//				_tFer:=IIF(_n261 > 0, (_n261 - _Sab - _Dom),_Sab + _Dom)
			_tFer:= _n130 + _n117 - (_Sab + _Dom)
			_Total:=(val(_dias) - (_n503 + _n252 ) - _tFer ) - _Feriado - _n131
			msgalert(_Total)
			Endif
			*/
			
		Endif
	Endif	

    If empty(_cTpAfast) //funcionarios ativos
    	
		_dini:=iif(_dAdmissa < firstday(ddatabase),firstday(ddatabase),_dAdmissa)
		_dfim:=lastday(ddatabase)
		_dFimF:=lastday(ddatabase)
		//		_dIniI:=firstday(ddatabase)
		_dIniI:=iif(_dAdmissa < firstday(ddatabase),firstday(ddatabase),_dAdmissa)
		
		If _dAdmissa > firstday(ddatabase)
			
			_diasaa:=0
			
			Do while _diniI <= _dFimF
				_diasaa:=_diasaa + 1
				_diniI:=_diniI + 1
			EndDo
			_dias:=alltrim(str(_diasaa))
		Endif
		
		
		//Testa Feriados
		
		_diniX:=_dini
		_diFimX:=_dFim
		
		If SZU->ZU_FERIADO == "S"
			Do while _diniX <= _diFimX
				
				DbSelectArea("SP3")
				DbSetOrder(1)
				DbSeek(xFilial("SP3")+dtos(_diniX),.f.)
				If Found()
					If _diniX < _diniI .or. _diniX > _dFimF
						_Feriado:=_Feriado + 1
					Endif
				Else
					//Feriado Fixo
					DbSelectArea("SP3")
					DbSetOrder(2)
					DbSeek(xFilial("SP3")+substr(dtos(_diniX),5,4)+"S",.f.)
					If Found()
						If _diniX < _diniI .or. _diniX > _dFimF
							_Feriado:=_Feriado + 1
						Endif
					Endif
				Endif
				_diniX:=_diniX + 1
			EndDo
		Endif
		
		_dFimF:=lastday(ddatabase)
		_dIniI:=iif(_dAdmissa < firstday(ddatabase),firstday(ddatabase),_dAdmissa)
		
		Do while _diniI <= _dFimF
			If dow(_diniI) == 7
				_Sab:=_Sab + 1
			Endif
			If dow(_diniI) == 1
				_Dom:=_Dom + 1
			Endif
			
			_diniI:=_diniI + 1
		EndDo
		
		If _dAdmissa <= firstday(ddatabase)
			
			If _PgSab == "S"
				_Total:=(val(_dias)) - (_n503 + _n252)
			Else
				_Total:=(val(_dias)) - (_n503 + _n252) - _Feriado
			Endif
			
		Else
			
			If _PgSab == "S"
				_tFer:=abs(_n261 - _Dom)
				_Total:=(val(_dias) - (_n503 + _n252) - _tFer) - _Feriado
			Else
				_tFer:=abs(_n261 - _Sab - _Dom)
				_Total:=(val(_dias) - (_n503 + _n252) - _tFer ) - _Feriado
			Endif
		Endif
	Endif
	
	//Demitidos
	
	If SRA->RA_SITFOLH == "D" .and. _dDemissa >= firstday(ddatabase)
		
		
		_dini:=firstday(ddatabase)
		_dfim:=lastday(ddatabase)
		_dFimF:=_dDemissa
		_dIniI:=firstday(ddatabase)
		
		//Testa Feriados
		
		_diniX:=firstday(ddatabase)
		_diFimX:=_dDemissa
		
		If SZU->ZU_FERIADO == "S"
			Do while _diniX <= _diFimX
				
				DbSelectArea("SP3")
				DbSetOrder(1)
				DbSeek(xFilial("SP3")+dtos(_diniX),.f.)
				If Found()
					If _diniX < _diniI .or. _diniX > _dFimF
						_Feriado:=_Feriado + 1
					Endif
				Else
					//Feriado Fixo
					DbSelectArea("SP3")
					DbSetOrder(2)
					DbSeek(xFilial("SP3")+substr(dtos(_diniX),5,4)+"S",.f.)
					If Found()
						If _diniX < _diniI .or. _diniX > _dFimF
							_Feriado:=_Feriado + 1
						Endif
					Endif
				Endif
				_diniX:=_diniX + 1
			EndDo
		Endif
		
		Do while _diniI <= _dFimF
			If dow(_diniI) == 7
				_Sab:=_Sab + 1
			Endif
			If dow(_diniI) == 1
				_Dom:=_Dom + 1
			Endif
			
			_diniI:=_diniI + 1
		EndDo
		
		If _PgSab == "S"
			_Total:=(val(_dias)) - (_n503 + _n252)
		Else
			_Total:=(val(_dias)) - (_n503 + _n252) - _Feriado
		Endif
		
	Endif

	//--------------------------------------
	DbSelectArea("SZV")
	DBSetOrder(5)
	DbSeek(xFilial("SZV")+_cMat+_MESANO,.F.)
	
	If Found()
		
		If SZV->ZV_RECAL == "S"
			Reclock("SZV",.F.)
			SZV->ZV_FILIAL := xFilial("SZV")
			SZV->ZV_MAT    := _cMat
			SZV->ZV_NOME   := _cNome
			SZV->ZV_CC     := _cCC
			SZV->ZV_DESCCC := _cDescCC
			SZV->ZV_CIC    := _cCIC
			SZV->ZV_ADMISSA:= _dAdmissa
			SZV->ZV_SIND   := _cSind
			SZV->ZV_TPAFAST:= _cTpAfast
			SZV->ZV_DEMISSA:= _dDemissa
			SZV->ZV_SIND   := _cSind
			SZV->ZV_FALTAS := alltrim(str(_n503))
			SZV->ZV_ATEST  := alltrim(str(_n252))
			SZV->ZV_FERIAS := alltrim(str(_nFerias))
			SZV->ZV_TOTAL  := alltrim(str(_Total))
			SZV->ZV_VALOR  := _nValor*_Total
			If		alltrim(_cCC) = '10170201'		//	C.C. da Bahia
				SZV->ZV_desc   := (_nValor*_Total)*.05//.20
			ElseIf	alltrim(_cCC) $ ('10160205*10160206')		//	C.C. de Porto Alegre
				SZV->ZV_desc   := (_nValor*_Total)*.20
			ElseIf	alltrim(_cCC) = '10200205'		//	C.C. de Cachoeirinha
				SZV->ZV_desc   := (_nValor*_Total)*.20
			ElseIf	alltrim(_cCC) = '10280205'		//	C.C. de Canoas
				SZV->ZV_desc   := (_nValor*_Total)*.20
			Else
				SZV->ZV_desc   := (_nValor*_Total)*.18//.175//.20
			EndIf
			SZV->ZV_MESREF := _Mesano
			SZV->ZV_RECAL  := "S"
			msunlock()
		Endif
	Else
		Reclock("SZV",.T.)
		SZV->ZV_FILIAL := xFilial("SZV")
		SZV->ZV_MAT    := _cMat
		SZV->ZV_NOME   := _cNome
		SZV->ZV_CC     := _cCC
		SZV->ZV_DESCCC := _cDescCC
		SZV->ZV_CIC    := _cCIC
		SZV->ZV_ADMISSA:= _dAdmissa
		SZV->ZV_SIND   := _cSind
		SZV->ZV_TPAFAST:= _cTpAfast
		SZV->ZV_DEMISSA:= _dDemissa
		SZV->ZV_SIND   := _cSind
		SZV->ZV_FALTAS := alltrim(str(_n503))
		SZV->ZV_ATEST  := alltrim(str(_n252))
		SZV->ZV_FERIAS := alltrim(str(_nFerias))
		SZV->ZV_TOTAL  := alltrim(str(_Total))
		SZV->ZV_VALOR  := _nValor*_Total
		If		alltrim(_cCC) = '10170201'		//	C.C. da Bahia
			SZV->ZV_desc   := (_nValor*_Total)*.05//.20
		ElseIf	alltrim(_cCC) $ ('10160205*10160206')		//	C.C. de Porto Alegre
			SZV->ZV_desc   := (_nValor*_Total)*.20
		ElseIf	alltrim(_cCC) = '10200205'		//	C.C. de Cachoeirinha
			SZV->ZV_desc   := (_nValor*_Total)*.20
		Else
			SZV->ZV_desc   := (_nValor*_Total)*.18//.20
		EndIf
		//SZV->ZV_desc   := (_nValor*_Total)*.15//.20
		SZV->ZV_MESREF := _Mesano
		SZV->ZV_RECAL  := "S"
		msunlock()
	Endif
Endif

/*
msgalert(xFilial("SZV"))
msgalert(_cMat)
msgalert(_cNome)
msgalert(_cCC)
msgalert(_cDescCC)
msgalert(_cCIC)
msgalert(_dAdmissa)
msgalert(_cSind)
msgalert(_cTpAfast)
msgalert(_dDemissa)
msgalert(_cSind)
msgalert(alltrim(str(_n503)))
msgalert(alltrim(str(_n252)))
msgalert(alltrim(str(_nFerias)))
msgalert(alltrim(str(_Total)))
msgalert(_nValor*_Total)
*/

If Select("SZU")	> 0
	dbSelectArea("SZU")
	dbCloseArea()
EndIf
If Select("SZV")	> 0
	dbSelectArea("SZV")
	dbCloseArea()
EndIf
DbselectArea(_cAlias)
Return
