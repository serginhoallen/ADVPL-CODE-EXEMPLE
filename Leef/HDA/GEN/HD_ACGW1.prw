//20171127 - xCadatro para alteração de documentos de carga
User Function HD_ACGW1()

	Private cString
	Private cString := "GW1"

	cVldAlt := ".T." 
	cVldExc := ".T." 

	dbSelectArea("GW1")
	dbSetOrder(1)

	AxCadastro(cString,"Cadastro de Documentos de carga",cVldAlt,cVldExc)

Return