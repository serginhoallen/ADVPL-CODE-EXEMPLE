#Include "PROTHEUS.CH"
#Include "RWMAKE.ch"
#Include "TOPCONN.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CRIASTRUCT บAutor ณ Felipe S. Raota     บ Data ณ  26/01/12 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria a estrutura de pastas para armazenar XML's.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gen้rico - TRS                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*/{Protheus.doc} criaStruct
Cria a estrutura de pastas para armazenar XML's. 
@author Stadtbus
@since 26/01/2012
@version 1.0
/*/User Function criaStruct()

Local _cPath    := '\XmlNfe\'
Local _nQtd     := 90
Local _aDatas   := {}
Local _dDataAtu := DaySum(dDataBase, 1)
Local _cErro    := ""

// Verifica exist๊ncia do diret๓rio padrใo.
If !ExistDir(_cPath)
	MsgInfo('Diret๓rio padrใo para armazenamento dos arquivos .XML, nใo foi encontrada.')
	Return
Endif

For _x:=1 to _nQtd

	AADD(_aDatas, { Alltrim(Str(Year(_dDataAtu))), StrZero(Month(_dDataAtu),2), StrZero(Day(_dDataAtu),2) })
	
	_dDataAtu := DaySum(_dDataAtu, 1)
Next

// Para cada registro, cria a estrutura de diret๓rios.

For _x:= 1 to len(_aDatas)
	
	// ANO
	If _criaPasta( _cPath + _aDatas[_x,1] + '\' )
		
		// MES
		
		If _criaPasta( _cPath + _aDatas[_x,1] + '\' + _aDatas[_x,2] + '\')
			
			// DIA
			
			If _criaPasta( _cPath + _aDatas[_x,1] + '\' + _aDatas[_x,2] + '\' + _aDatas[_x,3] + '\')
				
				If !_criaPasta(_cPath + _aDatas[_x,1] + '\' + _aDatas[_x,2] + '\' + _aDatas[_x,3] + '\Erro\')
					EXIT
				Endif
				
				If !_criaPasta(_cPath + _aDatas[_x,1] + '\' + _aDatas[_x,2] + '\' + _aDatas[_x,3] + '\Processado\')
					EXIT
				Endif
				
			Else
				EXIT
			Endif
		
		Else
			EXIT
		Endif
		
	Else
		EXIT
	Endif

Next

Return

//************************************
//*Verifica exist๊ncia e cria a pasta.
//************************************

Static Function _criaPasta(_cDir)

Local _lRet := .F.

If !ExistDir( _cDir )

	If MakeDir( _cDir ) == 0
		
		_lRet := .T.
	Else
		
		_lRet := .F.
	Endif
	
Else
	
	_lRet := .T.
Endif

Return _lRet