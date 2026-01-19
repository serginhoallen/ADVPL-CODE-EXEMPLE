


User Function IPSF290()

	Private cCadastro
	Private aRotina 
    Private cAlias := 'ZFL' 
    
	DbSelectArea('ZFL') 
	

	cCadastro := 'Log Campo Registro Coleta'   

	aRotina   := {{"Pesquisar  " ,"AXPESQUI",0,1},; 
	              {"Visualizar " ,'AXVISUAL' ,0,2} } 
	
	mBrowse(06,01,22,75,"ZFL" ,,,,,,)
	

Return  
