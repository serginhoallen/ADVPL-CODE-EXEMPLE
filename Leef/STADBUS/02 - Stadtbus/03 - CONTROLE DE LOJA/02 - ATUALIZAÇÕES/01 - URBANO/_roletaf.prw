#include "rwmake.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ _roletaf ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcoes genericas fechamento de caixa                      ³±±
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

/*/{Protheus.doc} _Roletaf
Funcoes genericas fechamento de caixa 
@author Stadtbus
@since 01/08/2006
@version 1.0
@return lret, Retorna o resultado da função
@table SZ5,ST9,SZ3
/*/
User function _Roletaf()

Local cQuery := ""                       
Local Ali := GetArea()                    
Local Als := GetArea()
local _lRet := .t.

if m -> z5_roletaf < m -> z5_roletai 

   msginfo("Confira a numeracao da roleta final, nao pode ser inferior a inicial !","Aviso") 
   
   return(.f.)
   
endif

cQuery := " SELECT MAX(Z5_DATA) DATAFIM FROM "+RetSqlName("SZ5")+" SZ5 "
cQuery += " WHERE "+RetSqlCond("SZ5")+" "
cQuery += " AND Z5_CARRO = '"+M->Z5_CARRO+"' "

TCquery ChangeQuery(cQuery) New Alias Ali

If M->Z5_DATA < StoD(Ali->DATAFIM)
	
	cQuery := " SELECT MAX(T9_ZROLETA) ROLETAF FROM "+RetSqlName("ST9")+" ST9 "
	cQuery += " WHERE "+RetSqlCond("ST9")+" " 
	cQuery += " AND T9_CODBEM = '"+M->Z5_CARRO+"' "
	
	TCquery ChangeQuery(cQuery) New Alias Als
	
	If M->Z5_ROLETAF > Als->ROLETAF
		
		msginfo("Número da roleta final, não pode ser maior que a do último lançamento quando a data de fechamento que está sendo lançada for menor que a data de fechamento do último lançamento.","Atenção!")
		
		If RetCodUsr() != '000022'
			
			Als->(dbCloseArea())
			Ali->(dbCloseArea())
			return(.f.)
		Endif
		
	Endif
	Als->(dbCloseArea())
Endif

Ali->(dbCloseArea())

RestArea(Ali)
RestArea(Als)

return _lRet
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/

user function _Roletai()

local _lRet := .t.

local _roleta := posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZROLETA" )

if m -> z5_roletai != posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZROLETA" )

   msginfo("Numero da roleta nao confere com o ultimo fechamento !","Informe ->" + str(_roleta,10) )     
     
   return(.f.)
   
endif

return _lRet
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/

user function _difvales()

local _dife := 0

//  =  Vale transporte informado 
// (-) Vales transportes
// (-) Passagem escolar
// (-) Vale transporte do concorrente
// (-) Passagem escolar do concorrente
// ------> Diferenca dos vales 

_dife :=  (M->Z5_VT_ELET + M->Z5_PE_ELET + m->z5_vt + m->z5_pe + m->z5_vtURC + m->z5_peURC + IIF((CEMPANT + CFILANT) $ "01010106",0,m->z5_integr) + m->z5_vttc + IIF((CEMPANT + CFILANT) $ "01010106",m->z5_petc2,m->z5_petc)) - m->z5_vtinfor

return (_dife)
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/

user function _vlrcaixa(_cFilAt)

local _caixa := 0

_tponib := posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZTIPONI" )
_vlpass := iif(_tponib=="1", getmv("ML_PASURBO") , getmv("ML_PASURBM") )
_vlpassVT := iif(_tponib=="1", getmv("EV_VTURBO") , getmv("EV_VTURBM") )


If (CEMPANT + CFILANT) $ "01010100"	// Matriz
	_caixa  := (M->Z5_QTPSG * _vlpass)
	_caixa  := _caixa - (M->Z5_VTINFOR * _vlpass)
	_caixa  := _caixa - (M->Z5_ISENTOS * _vlpass)
	//_caixa  := _caixa - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
Elseif (CEMPANT + CFILANT) $ "01010103;01010104"	// Bage *** Campo Bom
	//_caixa  := (((m-> z5_roletaf - m-> z5_roletai - m-> z5_vtinfor) * _vlpass) - (m-> z5_isentos * _vlpass)) + ((_vlpass - getmv("ML_PASURBO")) * m->z5_vt)
	_caixa  := (M->Z5_QTPSG * _vlpass)           
	_caixa  := _caixa  - (m-> z5_vtinfor * _vlpass)
	_caixa  := _caixa  - (m-> z5_isentos * _vlpass)
	_caixa  := _caixa  - (M->Z5_PE_100X  * _vlpass)
	//_caixa  := _caixa - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
	//_caixa  := _caixa  + ((_vlpass - getmv("ML_PASURBO")) * m->z5_vt)

	If SZ3->Z3_TIPO == "R"
		If SubStr(M->Z5_LINHA,1,1) = 'R'
			_vlpass := GETMV("EV_VLRUR30")
			_caixa  := ((M->Z5_QTPSG - (M->Z5_QTRUR0 + M->Z5_QTRUR30)) * _vlpass)
			_caixa  := _caixa + (m->z5_qtrur0*m->z5_vlrur0)
			_caixa  := _caixa + (m->z5_qtrur30*m->z5_vlrur30)
			//_caixa  := _caixa + (m->z5_URCINT*m->z5_vlVTURC)
			//_caixa  := _caixa + (m->z5_URCMEIA*m->z5_vlPEURC)
		Else
			_vlpass := GETMV("EV_VLVTURC")
			_caixa  := (M->Z5_QTPSG * _vlpass)
			_caixa  := _caixa  - (m-> z5_vtinfor * _vlpass)
			//_caixa  := _caixa - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
			//_caixa  := _caixa + (m->z5_qtrur0*m->z5_vlrur0)
			//_caixa  := _caixa + (m->z5_qtrur30*m->z5_vlrur30)
			//_caixa  := _caixa + (m->z5_URCINT*m->z5_vlVTURC)
			//_caixa  := _caixa + (m->z5_URCMEIA*m->z5_vlPEURC)
		EndIf
	EndIf
Elseif (CEMPANT + CFILANT) $ "01010105|01010107|01170100|" // Cachoeirinha *** Rosario do Sul
	// Alterado por Dario Jr 03/04/2012
	If _cFilAt == "05" .And. _tponib == "2"
		Alert("Não é permitido lançamento de passe escolar em Micro ônibus")
		M->Z5_PE := 0
		M->Z5_PETC2 := 0
		return(M->Z5_VLRCAIX)
	Endif
	_caixa  := (M->Z5_QTPSG * _vlpass)
	_caixa  := _caixa - (_vlpass * m->Z5_VTINFOR)
	_caixa  := _caixa - (_vlpass * m->z5_ID_100X)
	_caixa  := _caixa - (_vlpass * m->z5_PE_100X)
	_caixa  := _caixa - (m-> z5_isentos * _vlpass)
Elseif (CEMPANT + CFILANT) $ "01010106" // Botucatu
	// Alterado por Felipe - 20/03/12
	_caixa  := (M->Z5_QTPSG * _vlpass)
	_caixa  := _caixa - (m-> z5_isentos * _vlpass)
	_caixa  := _caixa - (m-> z5_integr * _vlpass)
	_caixa  := _caixa - (_vlpassVT * m->z5_vtinfor)
Elseif (CEMPANT + CFILANT) $ "01010109" // Stadtbus - Luiz Eduardo Magalhães
	//aLERT("001")
	// Alterado por Dario Jr - 26/11/13
	_vlpass	:=	0
	If M->Z5_TLINHA = "3"
		If M->Z5_QTDSEC = "00"
			_vlpass	:=	GETMV("GT_LJ00000")
		ElseIf M->Z5_QTDSEC = "01"
			_vlpass	:=	GETMV("GT_LJ00001")
		ElseIf M->Z5_QTDSEC = "02"
			_vlpass	:=	GETMV("GT_LJ00002")
		ElseIf M->Z5_QTDSEC = "03"
			_vlpass	:=	GETMV("GT_LJ00003")
		ElseIf M->Z5_QTDSEC = "04"
			_vlpass	:=	GETMV("GT_LJ00004")
		EndIf

		Do Case
			Case !Empty(M->Z5_TRECHO1)
				_caixa  +=	(M->Z5_TRECHO1 * GETMV("GT_LJ00001"))
				_caixa  +=	((M->Z5_QTPSG - M->Z5_TRECHO1) * _vlpass)
				//aLERT("002")
			Case !Empty(M->Z5_TRECHO2)
				_caixa  +=	(M->Z5_TRECHO2 * GETMV("GT_LJ00002"))
				_caixa  +=	((M->Z5_QTPSG - M->Z5_TRECHO2) * _vlpass)
			Case !Empty(M->Z5_TRECHO3)
				_caixa  +=	(M->Z5_TRECHO3 * GETMV("GT_LJ00003"))
				_caixa  +=	((M->Z5_QTPSG - M->Z5_TRECHO3) * _vlpass)
			Case !Empty(M->Z5_TRECHO4)
				_caixa  +=	(M->Z5_TRECHO4 * GETMV("GT_LJ00004"))
				_caixa  +=	((M->Z5_QTPSG - M->Z5_TRECHO4) * _vlpass)
			OtherWise
				_caixa  := (M->Z5_QTPSG * _vlpass)
				_caixa  := _caixa  - (m-> z5_vtinfor * _vlpass)
				//_caixa  := _caixa - (m-> z5_isentos * _vlpass)
				_caixa  := _caixa - (m-> z5_integr * _vlpass)
		EndCase

		//If	M->Z5_DIFPASS > 0
		//aLERT("003")
		_caixa  := _caixa - (M->Z5_ISENTOS * _vlpass)
		//EndIf

		//_caixa  :=	(M->Z5_TRECHO1 * GETMV("GT_LJ00001")) +;
		//			(M->Z5_TRECHO2 * GETMV("GT_LJ00002")) +;
		//			(M->Z5_TRECHO3 * GETMV("GT_LJ00003")) +;
		//			(M->Z5_TRECHO4 * GETMV("GT_LJ00004"))
	ElseIf	M->Z5_TLINHA = "2"
		_vlpass	:=	GETMV("ML_PASURBM")
		_caixa  := (m-> z5_roletaf - m-> z5_roletai - m-> z5_vtinfor) * _vlpass
	Else
		_vlpass	:=	GETMV("ML_PASURBO")
		_caixa  := (m-> z5_roletaf - m-> z5_roletai - m-> z5_vtinfor) * _vlpass
	EndIf
ElseIf	(CEMPANT + CFILANT) $ "01010110" // Stadtbus - Teutônia
	_caixa  := (M->Z5_QTPSG * _vlpass)
	_caixa  := _caixa - (m-> z5_isentos * _vlpass)
	_caixa  := _caixa - (m-> z5_integr * _vlpass)
	_caixa  := _caixa - (_vlpassVT * m->z5_vtinfor)
Else
	_caixa  := (m-> z5_roletaf - m-> z5_roletai - m-> z5_vtinfor) * _vlpass
EndIf

If Empty(_caixa)
		//aLERT("004")
	_caixa  := ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
EndIf

return (_caixa)
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
user function _difvalor()

Local _difvalor	:=	0
Local _difvalor	:=	0

//Essa regra foi alterada provisoriamente por TCX112 - conforme solicitação do usuario Wanderlei - 03/12/2011
//If (CEMPANT + CFILANT) $ '0105'
//	_tponib := '1'//posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZTIPONI" )                                
//Else
	_tponib := posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZTIPONI" )
//Endif

_vlpass := iif(_tponib=="1", getmv("ML_PASURBO") , getmv("ML_PASURBM") )

If (CEMPANT + CFILANT) $ "01010103" // Stadtbus - Bagé
	// Alterado por Dario Jr - 05/12/13
	If M->Z5_TLINHA = "3"
		If SubStr(M->Z5_LINHA,1,1) = 'R'
			_vlpass	:=	GETMV("EV_VLRUR30")	//	Valor da Passagem de ônibus rural para distância acima de 30Km
			nValArre:=	IIF(M->Z5_DIFPASS = 0 , (M->Z5_VLRARR * (-1)) , (M->Z5_VLRARR * (-1)))
			_difvalor  :=	(nValArre 	+	((M->Z5_QTRUR0  * GETMV("EV_VLRUR0"))	+ ;
											(M->Z5_QTRUR30 * GETMV("EV_VLRUR30"))))
		ElseIf M->Z5_LINHA = '104'
			_difvalor  :=	 (M->Z5_QTPSG  * M->Z5_VLPSG)  -;
							((M->Z5_VTURC * M->Z5_VLVTURC) +;
							 (M->Z5_PEURC * M->Z5_VLPEURC) +;
							 (M->Z5_URCINT* M->Z5_VLPSG))
			If Empty(M->Z5_DIFVALE)
				_difvalor  := 0
			ElseIf Empty(M->Z5_VTURC) .Or. Empty(M->Z5_URCINT) .Or. Empty(M->Z5_PEURC) .And. _difvalor > 0
				_difvalor := (_difvalor * (-1))
			EndIf
		Else
			_vlpass	:=	GETMV("EV_VLVTURC")	//	Valor da passagem urbana (onibus)
			nValArre:=	IIF(M->Z5_DIFPASS = 0 , (M->Z5_VLRARR * (-1)) , (M->Z5_VLRARR * (-1)))
			_difvalor  :=	((	(M->Z5_VTINFOR * _vlpass)	+;
								(M->Z5_URCINT  * _vlpass)	))
			_difvalor  :=	_difvalor  - (M->Z5_DIFPASS *  _vlpass)
			//_difvalor  :=	_difvalor  - M->Z5_VLRCAIX
			_difvalor  :=	_difvalor  + M->Z5_VLRARR
		EndIf
		
		If M->Z5_VLRCAIX = 0 .And. M->Z5_LINHA <> '104'
			_difvalor := M->Z5_VLRCAIX - (M->Z5_QTPSG * _vlpass)
		ElseIf M->Z5_DIFPASS = 0 .And. M->Z5_LINHA <> '104'
			_difvalor := (_difvalor * (-1))
		EndIf

	Else
		_vlpass	:=	GETMV("ML_PASURBO")
		_difvalor  := (M->Z5_QTPSG * _vlpass)
		_difvalor  := _difvalor - (M->Z5_VTINFOR * _vlpass)
		_difvalor  := _difvalor - (M->Z5_ISENTOS * _vlpass)
		_difvalor  := _difvalor - (M->Z5_PE_100X * _vlpass)
		_difvalor  := _difvalor - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
		_difvalor  := _difvalor * (-1)
	EndIf
EndIf

If (CEMPANT + CFILANT) $ "01010109" // Stadtbus - Luiz Eduardo Magalhães
	// Alterado por Dario Jr - 26/11/13
	If M->Z5_TLINHA = "3"
		If M->Z5_QTDSEC = "00"
			_vlpass	:=	GETMV("GT_LJ00000")	//	Valor da passagem na secao 0 (trecho único)
		ElseIf M->Z5_QTDSEC = "01"
			_vlpass	:=	GETMV("GT_LJ00001")	//	Valor da passagem na secao 1 (trecho 1)
		ElseIf M->Z5_QTDSEC = "02"
			_vlpass	:=	GETMV("GT_LJ00002")	//	Valor da passagem na secao 2 (trecho 2)
		ElseIf M->Z5_QTDSEC = "03"
			_vlpass	:=	GETMV("GT_LJ00003")	//	Valor da passagem na secao 3 (trecho 3)
		ElseIf M->Z5_QTDSEC = "04"
			_vlpass	:=	GETMV("GT_LJ00004")	//	Valor da passagem na secao 4 (trecho 4)
		EndIf
		nValArre	:=	(M->Z5_VLRARR * (-1))
		If M->Z5_QTDSEC = "00"
			_difvalor	:=	(nValArre +((M->Z5_QTPSG   * GETMV("GT_LJ00000"))))
			_difvalor	:= _difvalor - (M->Z5_VTINFOR * _vlpass)
			_difvalor	:= _difvalor - (M->Z5_ISENTOS * _vlpass)
		Else
			_difvalor	:=	(nValArre +((M->Z5_TRECHO1 * GETMV("GT_LJ00001"))+;
										(M->Z5_TRECHO2 * GETMV("GT_LJ00002"))+;
										(M->Z5_TRECHO3 * GETMV("GT_LJ00003"))+;
										(M->Z5_TRECHO4 * GETMV("GT_LJ00004"))))

		
			_difvalor  := (M->Z5_ISENTOS * _vlpass) - _difvalor
		
			If M->Z5_VLRCAIX = 0
				_difvalor := M->Z5_VLRCAIX - (M->Z5_QTPSG * _vlpass)
			ElseIf M->Z5_DIFPASS = 0
				_difvalor := (_difvalor * (-1))
			ElseIf M->Z5_DIFPASS > 0
				If M->Z5_DIFPASS = M->Z5_ISENTOS
					_difvalor  := _difvalor - (M->Z5_DIFPASS * _vlpass)
				Else
					_difvalor  := ((_difvalor - (M->Z5_DIFPASS * _vlpass)))
				EndIf
			EndIf
		EndIf
	ElseIf	M->Z5_TLINHA = "2"
		_vlpass	:=	GETMV("ML_PASURBM")
		_difvalor  := (M->Z5_QTPSG * _vlpass)
		_difvalor  := _difvalor - (M->Z5_VTINFOR * _vlpass)
		_difvalor  := _difvalor - (M->Z5_ISENTOS * _vlpass)
		_difvalor  := _difvalor - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
		_difvalor  := _difvalor * (-1)
	Else
		_vlpass	:=	GETMV("ML_PASURBO")
		_difvalor  := (M->Z5_QTPSG * _vlpass)
		_difvalor  := _difvalor - (M->Z5_VTINFOR * _vlpass)
		_difvalor  := _difvalor - (M->Z5_ISENTOS * _vlpass)
		_difvalor  := _difvalor - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
		_difvalor  := _difvalor * (-1)
	EndIf
EndIf


//   (-) Arrecadado 
//   (-) Calculo do valor do caixa
//  ===> Diferença dos valores

If !(CEMPANT + CFILANT) $ "01010109|01010103"
	_difvalor := round(m -> z5_vlrarr - m -> z5_vlrcaix , 2)
	If Empty(_difvalor)
		_difvalor  := (M->Z5_QTPSG * _vlpass)
		_difvalor  := _difvalor - (M->Z5_VTINFOR * _vlpass)
		_difvalor  := _difvalor - (M->Z5_ISENTOS * _vlpass)
		If (CEMPANT + CFILANT) = '01010106'
			_difvalor  := _difvalor - (M->Z5_INTEGR * _vlpass)
		EndIf
		_difvalor  := _difvalor - ((M->Z5_VLRARR/M->Z5_VLPSG) * _vlpass)
		_difvalor  := _difvalor - (M->Z5_ID_100X * _vlpass)
		_difvalor  := _difvalor - (M->Z5_PE_100X * _vlpass)
		_difvalor  := _difvalor * (-1)
	EndIf
EndIf




return (_difvalor)
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/

user function _vlpsg ()

//Essa regra foi alterada provisoriamente por TCX112 - conforme solicitação do usuario Wanderlei - 03/12/2011
//If (CEMPANT + CFILANT) $ '0105'
//_tponib := '1'//posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZTIPONI" )                               
//Else
	_tponib := posicione("ST9",1,xFilial("ST9") + m -> z5_carro , "T9_ZTIPONI" )
//Endif
//fim                                                                          

_vlpass := iif(_tponib=="1", getmv("ML_PASURBO") , getmv("ML_PASURBM") )


If (CEMPANT + CFILANT) $ "01010103" // Stadtbus - Bagé
	// Alterado por Dario Jr - 05/12/13
	If M->Z5_TLINHA = "3"
		If SubStr(M->Z5_LINHA,1,1) = 'R'
			_vlpass	:=	GETMV("EV_VLRUR30")	//	Valor da Passagem de ônibus rural para distância acima de 30Km
		Else
			_vlpass	:=	GETMV("EV_VLVTURC")	//	Valor da passagem urbana (onibus)
		EndIf
	Else
		_vlpass := iif(_tponib=="1", getmv("ML_PASURBO") , getmv("ML_PASURBM") )
	EndIf
ElseIf (CEMPANT + CFILANT) $ "01010109" // Stadtbus - Luiz Eduardo Magalhães
	// Alterado por Dario Jr - 26/11/13
	If M->Z5_TLINHA = "3"
		If		M->Z5_QTDSEC = "00"
			_vlpass	:=	GETMV("GT_LJ00000")
		ElseIf	M->Z5_QTDSEC = "01"
			_vlpass	:=	GETMV("GT_LJ00001")
		ElseIf	M->Z5_QTDSEC = "02"
			_vlpass	:=	GETMV("GT_LJ00002")
		ElseIf	M->Z5_QTDSEC = "03"
			_vlpass	:=	GETMV("GT_LJ00003")
		ElseIf	M->Z5_QTDSEC = "04"
			_vlpass	:=	GETMV("GT_LJ00004")
		EndIf
	ElseIf	M->Z5_TLINHA = "2"
		_vlpass	:=	GETMV("ML_PASURBM")
	Else
		_vlpass	:=	GETMV("ML_PASURBO")
	EndIf
EndIf

return(_vlpass)

/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
/************************************************************************************************************/
USER FUNCTION SZ5_WHEN(cCampo)

Local lWhen	:=	.F.

Do Case
	Case cCampo	=	'Z5_ISENTOS'
		If (CFILANT $ '01010109' .AND. SZ3->Z3_TIPO = 'R') .OR. (!CFILANT $ "010101|010102|010108|010109|010110")
			lWhen	:=	.T.
		EndIf
End Case


RETURN(lWhen)