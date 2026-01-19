#include "rwmake.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ _finterm ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcoes genericas intermunicipais                          ³±±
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

user function _Finterm()

local _qtde := 0

// Se Nao for Interface
If !("SZE" $ FunName())
	// Quantidade = (z7_fin - z7_ini)
	if !empty(m -> z7_fin) .and. !empty(m -> z7_ini)
		_qtde := val( m -> z7_fin ) - val (m -> z7_ini ) + 1
	endif
Else
	// Quantidade = (zE_fin - zE_ini)
	if !empty(m -> zE_fin) .and. !empty(m -> zE_ini)
		_qtde := val( m -> zE_fin ) - val (m -> zE_ini ) + 1
	endif
Endif
return (_qtde)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao do valor da tarifa                                    ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
user function _Ftarifa()

local _tarifa := 0

// Se Nao for Interface
If !("SZE" $ FunName())
	// Valor tarifa = (z7_total / z7_quant)
	_tarifa := round(m -> z7_total / m -> z7_quant , 4 )
Else
	// Valor tarifa = (zE_total / zE_quant)
	_tarifa := round(m -> zE_total / m -> zE_quant , 4 )
Endif

return(_tarifa)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao do valor total da passagem                            ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
user function _Ftotalp()

local _tpsg := 0

// Se Nao for Interface
If !("SZE" $ FunName())
	_tpsg := ( m -> z7_total + m -> z7_taxa + m -> z7_pedagio + m -> z7_seguro ) - m -> z7_desc
Else
	_tpsg := ( m -> zE_total + m -> zE_taxa + m -> zE_pedagio + m -> zE_seguro ) - m -> zE_desc
Endif
return (_tpsg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao que valida a hora inicial                             ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
user function _Fhorain()

// Se Nao for Interface
If !("SZE" $ FunName())
	if len( alltrim( m -> z7_hrini)) < 4
		msginfo("Formato de hora invalido !!","Aviso")
		return(.f.)
	endif
	
	if val( SubStr(alltrim( m -> z7_hrini ),1,2 ) ) > 24
		msginfo("Formato de hora invalido > 24 hs !!","Aviso")
		return(.f.)
	endif
	
	if val( SubStr(alltrim( m -> z7_hrini ),4,2 ) ) > 59
		msginfo("Formato de minutos invalido > 59 min !!","Aviso")
		return(.f.)
	endif
	
	_xRET := m -> z7_hrini
	
Else
	if len( alltrim( m -> zE_hrini)) < 4
		msginfo("Formato de hora invalido !!","Aviso")
		return(.f.)
	endif
	
	if val( SubStr(alltrim( m -> zE_hrini ),1,2 ) ) > 24
		msginfo("Formato de hora invalido > 24 hs !!","Aviso")
		return(.f.)
	endif
	
	if val( SubStr(alltrim( m -> zE_hrini ),4,2 ) ) > 59
		msginfo("Formato de minutos invalido > 59 min !!","Aviso")
		return(.f.)
	endif
	
	_xRET := m -> zE_hrini
Endif
return( _xRET )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao que valida a hora final                               ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
user function _Fhorafi()

// Se Nao for Interface
If !("SZE" $ FunName())
	if len( alltrim( m -> z7_hrfin)) < 4
		msginfo("Formato de hora invalido !!","Hora final invalida")
		return(.f.)
	endif
	
	if val( SubStr( alltrim( m -> z7_hrfin ) , 1, 2 ) ) > 24
		msginfo("Formato de hora invalido > 24 hs !!","Aviso")
		return(.f.)
	endif
	
	if val( SubStr( alltrim( m -> z7_hrfin ) , 4, 2 ) ) > 59
		msginfo("Formato de hora invalido > 59 min !!","Aviso")
		return(.f.)
	endif
	_xRET := m -> z7_hrfin
	
Else
	if len( alltrim( m -> zE_hrfin)) < 4
		msginfo("Formato de hora invalido !!","Hora final invalida")
		return(.f.)
	endif
	
	if val( SubStr( alltrim( m -> zE_hrfin ) , 1, 2 ) ) > 24
		msginfo("Formato de hora invalido > 24 hs !!","Aviso")
		return(.f.)
	endif
	
	if val( SubStr( alltrim( m -> zE_hrfin ) , 4, 2 ) ) > 59
		msginfo("Formato de hora invalido > 59 min !!","Aviso")
		return(.f.)
	endif
	_xRET := m -> zE_hrfin
Endif
return( _xRET )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao que valida a hora registrada                          ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
user function _Fhorare()

// Se Nao for Interface
If !("SZE" $ FunName())
	if len( alltrim( m -> z7_hrreg)) < 4
		msginfo("Formato de hora invalido !!","Hora registrada invalida")
		return(.f.)
	endif
	
	if val( substr ( alltrim( m -> z7_hrreg ) , 1, 2 ) ) > 24
		msginfo("Formato de hora invalido > 24 hs !!","Aviso")
		return(.f.)
	endif
	
	if val( substr ( alltrim( m -> z7_hrreg ) , 4, 2 ) ) > 59
		msginfo("Formato de hora invalido > 59 min !!","Aviso")
		return(.f.)
	endif
	
	_xRET := m -> z7_hrreg
	
Else
	if len( alltrim( m -> zE_hrreg)) < 4
		msginfo("Formato de hora invalido !!","Hora registrada invalida")
		return(.f.)
	endif
	
	if val( substr ( alltrim( m -> zE_hrreg ) , 1, 2 ) ) > 24
		msginfo("Formato de hora invalido > 24 hs !!","Aviso")
		return(.f.)
	endif
	
	if val( substr ( alltrim( m -> zE_hrreg ) , 4, 2 ) ) > 59
		msginfo("Formato de hora invalido > 59 min !!","Aviso")
		return(.f.)
	endif
	
	_xRET := m -> zE_hrreg
Endif
return( _xRET )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao que valida a chave 3                                  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿

user function _Fvalcha3()

local _aArea := getarea()

// Se Nao for Interface
If !("SZE" $ FunName())
	
	dbselectarea("SZ7")
	dbsetorder(3)
	if dbseek(xFilial("SZ7") + m -> z7_serie + m -> z7_ini )
		msginfo("Serie/Numero inicial ja informados !!!","Verifique!")
	endif
	
	restarea(_aArea)
	
	dbselectarea("SZ7")
	dbsetorder(1)
	
	_xRET := m -> z7_sit
	
Else
	dbselectarea("SzE")
	dbsetorder(3)
	if dbseek(xFilial("SzE") + m -> zE_serie + m -> zE_ini )
		msginfo("Serie/Numero inicial ja informados !!!","Verifique!")
	endif
	
	restarea(_aArea)
	
	dbselectarea("SzE")
	dbsetorder(1)
	
	_xRET := m -> zE_sit
Endif
return( _xRET )