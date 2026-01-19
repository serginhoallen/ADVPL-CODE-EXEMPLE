#include 'protheus.ch'
#include 'parmtype.ch'

User Function HD_CNBEND(tipo)
	// função para retornar endereço de cobrança, quando estiver preenchido no cadastro do cliente 

	//20190204
	dbselectarea("SC5")
	SC5->(dbsetorder(1))
	SC5->(dbseek(xfilial("SC5") + SE1->E1_PEDIDO))		

	if UPPER(tipo) == 'END'
		if !empty(SC5->C5_ENDCOB)
			_ret := SubStr(SC5->C5_ENDCOB,1,40)
		elseif !empty(SE1->E1_ENDCOB)
			_ret := SubStr(SE1->E1_ENDCOB,1,40)		
		elseif !empty(SA1->A1_ENDCOB)
			_ret := SubStr(SA1->A1_ENDCOB,1,40)
		else
			_ret := SubStr(SA1->A1_END,1,40)
		endif
	endif  
	if UPPER(tipo) == 'MUN'
		if !empty(SC5->C5_MUNCOB)
			_ret := SubStr(SC5->C5_MUNCOB,1,15)
		elseif !empty(SE1->E1_MUNCOB)
			_ret := SubStr(SE1->E1_MUNCOB,1,15)		
		elseif !empty(SA1->A1_MUNC)
			_ret := SubStr(SA1->A1_MUNC,1,15) 
		else
			_ret := SubStr(SA1->A1_MUN,1,15) 
		endif
	endif   
	if UPPER(tipo) == 'EST'
		if !empty(SC5->C5_ESTCOB)
			_ret := SC5->C5_ESTCOB
		elseif !empty(SE1->E1_ESTCOB)
			_ret := SE1->E1_ESTCOB
		elseif !empty(SA1->A1_ESTC)
			_ret := SA1->A1_ESTC
		else
			_ret := SA1->A1_EST
		endif
	endif    
	if UPPER(tipo) == 'CEP'
		if !empty(SC5->C5_CEPCOB)
			_ret := SubStr(SC5->C5_CEPCOB,1,8)
		elseif !empty(SE1->E1_CEPCOB)
			_ret := SubStr(SE1->E1_CEPCOB,1,8)		
		elseif empty(SA1->A1_CEPC)
			_ret := SubStr(SA1->A1_CEP,1,8) 
		else
			_ret := SubStr(SA1->A1_CEPC,1,8) 
		endif
	endif
	if UPPER(tipo) == 'BAI'
		if !empty(SC5->C5_BAIRROC)
			_ret := SubStr(SC5->C5_BAIRROC,1,40)
		elseif !empty(SE1->E1_BAIRROC)
			_ret := SubStr(SE1->E1_BAIRROC,1,40)		
		elseif !empty(SA1->A1_BAIRRO)
			_ret := SubStr(SA1->A1_BAIRRO,1,40)
		else
			_ret := SubStr(SA1->A1_BAIRROC,1,40)
		endif
	endif 	
return _ret