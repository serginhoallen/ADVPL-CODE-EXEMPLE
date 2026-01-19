#include "rwmake.ch"
#include "topconn.ch"

user function _DEMREF()

_cAlias :=Alias()
_MesAno:=GETMV("MV_FOLMES")
_cSind:=SRA->RA_SINDICA
_cCC:=SRA->RA_CC
_PgSab:=Posicione("SZU",1,xFilial("SZU")+_cCC,"ZU_SABADO")
_dias:=Posicione("SZU",1,xFilial("SZU")+_cCC,"ZU_QTE")
_cMat:=SRA->RA_MAT
_cDescCC:=POSICIONE("CTT",1,xFilial("CTT")+_cCC,"ctt_desc01")
_Valor1:= 0
_nValor:= 0
_Sab := 0
_Dom := 0
_Feriado := 0
_dias:=((SRA->RA_DEMISSA - FIRSTDAY(DDATABASE))+1)
//Demitidos

//DbSelectaREA("SRA")
//DbSetOrder(1)
//DbSeek(xFilial("SRA"),.f.)

//Do While !eof()

//	If SRA->RA_SITFOLH <> "D"
//		DbSelectArea("SRA")
//		DbSkip()
//		Loop
//	Endif

//  If SRA->RA_DEMISSA < FIRSTDAY(DDATABASE)
//		DbSelectArea("SRA")
//		DbSkip()
//		Loop
//	Endif

_dDemissa:=SRA->RA_DEMISSA
_cCC:=SRA->RA_CC
_dGera:=POSICIONE("SRR",1,xFilial("SRR")+SRA->RA_MAT+"R","RR_DATA")
_n503:= POSICIONE("SRR",1,xFilial("SRR")+SRA->RA_MAT+"R"+DTOS(_dGera)+"503","RR_HORAS")//Faltas
_n252:= POSICIONE("SRR",1,xFilial("SRR")+SRA->RA_MAT+"R"+DTOS(_dGera)+"252","RR_HORAS")//Atestado tranformado em dias

DbSelectArea("SZU")
DbSetOrder(1)
Dbseek(xFilial("SZU")+_cCC,.f.)

If Found()
	_cCalcc:="S"
	_ccSind:=SZU->ZU_SINDICA
	_cFeriado:=SZU->ZU_FERIADO
	_nValor:=SZU->ZU_VALOR
Else
	_cCalcc:="N"
	_ccSind:=" "
Endif

If _ccSind == _cSind
	_xSind:="S"
Else
	_xSind:="N"
Endif

If _cCalcc == "S" .AND. _xSind == "S" .AND. SRA->RA_HRSMES == 220
	
	_dini:=firstday(ddatabase)
	_dfim:=lastday(ddatabase)
	_dFimF:=_dDemissa
	_dIniI:=firstday(ddatabase)
	
	//Testa Feriados
	
	_diniX:=firstday(ddatabase)
	_diFimX:=_dDemissa
	
	If _cFeriado == "S"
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
		_Total:=_dias - (_n503 + _n252) - _Dom - _Feriado
	Else
		_Total:=_dias - (_n503 + _n252) - _Feriado - _Sab - _Dom
	Endif
	
	//--------------------------------------
	DbSelectArea("SZV")
	DBSetOrder(1)
	DbSeek(xFilial("SZV")+_cMat+_MESANO,.F.)
	
	If Found()
		Reclock("SZV",.F.)
		_cCalc := SZV->ZV_RECAL
	Else
		Reclock("SZV",.T.)
		_cCalc := "S"
	Endif
	
	If _cCalc <> "N"
		
		SZV->ZV_FILIAL:= xFilial("SZV")
		SZV->ZV_MAT   := SRA->RA_MAT
		SZV->ZV_NOME  := SRA->RA_NOME
		SZV->ZV_CC    := SRA->RA_CC
		SZV->ZV_DESCCC:= _cDescCC
		SZV->ZV_CIC   := SRA->RA_CIC
		SZV->ZV_ADMISSA:= SRA->RA_ADMISSA
		SZV->ZV_SIND   := SRA->RA_SINDICA
		SZV->ZV_TPAFAST:= SRA->RA_SITFOLH
		SZV->ZV_DEMISSA := SRA->RA_DEMISSA
		SZV->ZV_FALTAS := alltrim(str(_n503))
		SZV->ZV_ATEST  := alltrim(str(_n252))
		//	SZV->ZV_FERIAS :=
		SZV->ZV_TOTAL  := alltrim(str(_Total))
		SZV->ZV_VALOR  := _nValor * _Total
		SZV->ZV_desc   := 0
		SZV->ZV_MESREF := _Mesano
		
	Endif
	msunlock()
Endif
//	DbSelectArea("SRA")
//	DbSkip()
//EndDo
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
