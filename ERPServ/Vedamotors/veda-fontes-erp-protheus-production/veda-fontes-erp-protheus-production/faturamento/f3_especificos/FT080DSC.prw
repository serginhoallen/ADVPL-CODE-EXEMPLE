User Function FT080DSC()

Local _valores := ParamIxb
Local nPreco := _valores[2]

//Arredonda para o campo do call center, se executado pelo Call Center
if funname() == 'TMKA271'
	nPreco := A410Arred(_valores[2],"UB_VRUNIT",1)
endif

return ( nPreco )