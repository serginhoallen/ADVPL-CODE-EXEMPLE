#Include 'Protheus.ch'

/*/{Protheus.doc} U_XMLCTE09
Ponto de entrada da Central XML que permite editar valores do vetor da SD1 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 26/10/2020
@return return_type, return_description
/*/
Function U_XMLCTE09()
	// Recebe o registro posicionada da SF2 
	Local	aNfOri		:= ParamIxb

	Local	nPosTes		:=	aScan(aItem,{|x| AllTrim(x[1]) == "D1_TES"})
	Local	nPosOper	:= 	aScan(aItem,{|x| AllTrim(x[1]) == "D1_OPER"})
	Local	nPosCodPrd	:= 	aScan(aItem,{|x| AllTrim(x[1]) == "D1_COD"})
	Local	nPosClVl	:=  aScan(aItem,{|x| AllTrim(x[1]) == "D1_CLVL"})
	Local	nPosCC		:=  aScan(aItem,{|x| AllTrim(x[1]) == "D1_CC"})
	Local	nLenItem	:=  Len(aItem)
	Local	nValIcmCte	:=  Iif(Len(aInfIcmsCte) > 0 .And. aInfIcmsCte[1,1] == "ICM" ,aInfIcmsCTe[1,5], 0 )
	Local 	nZ,nY
	Local	aNewItem	:= {}
	Local 	cTesItem	:= "044"

	// Variável aInfIcmsCte existe por causa da função sfVldAlqIcms que alimenta o array Private
	//aInfIcmsCte	:= {{"ICM","ICMS",nBaseIcms,nAliqIcms,nValIcms}}
	If nValIcmCte > 0 
		cTesItem	:= "337"
	Endif 

	// Se não preencheu o campo TES - Por não ter TES inteligente configurado ou TES Padrão de entrada vazio no cadastro de produto
	If nPosTes == 0
		Aadd(aItem,{"D1_TES"  	,cTesItem  	,Nil})	
		nPosTes		:=	aScan(aItem,{|x| AllTrim(x[1]) == "D1_TES"})
		nLenItem	:= Len(aItem)
	Else 
		aItem[nPosTes,2]		:= cTesItem			
	Endif

	If nPosOper <> 0			
		aDel(aItem,nPosOper)
		aSize(aItem,nLenItem-1)
		nLenItem	:= Len(aItem)
		
		// Ajusta as posições depois de sofre alteração 
		nPosTes		:=	aScan(aItem,{|x| AllTrim(x[1]) == "D1_TES"})
		nPosOper	:= 	aScan(aItem,{|x| AllTrim(x[1]) == "D1_OPER"})
		nPosCodPrd	:= 	aScan(aItem,{|x| AllTrim(x[1]) == "D1_COD"})
		nPosClVl	:=  aScan(aItem,{|x| AllTrim(x[1]) == "D1_CLVL"})
		nPosCC		:=  aScan(aItem,{|x| AllTrim(x[1]) == "D1_CC"})
	Endif

	If nPosTes <> 0	
		// Ajusta o código do produto 
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+"M00017")
		aItem[nPosCodPrd,2]		:= SB1->B1_COD				 	
		
		// Posiciona na nota original referenciada e permite que se customize o preenchimento de alguns campos 
		DbSelectArea("SF2")
		DbSetOrder(1)
		If DbSeek(aNfOri[1]+aNfOri[2]+aNfOri[3]+aNfOri[4]+aNfOri[5])
			
			// Centro de Custo
			If nPosCC <> 0
			//	aItem[nPosCC,2]		:= "4.7.05.001.01.006"
			Else 
			//	Aadd(aItem,{"D1_CC" 	,"4.7.05.001.01.006"           				,Nil})
			//	nLenItem	:= Len(aItem)
			Endif		
		Else
			// Centro de Custo
			If nPosCC <> 0
			//	aItem[nPosCC,2]		:= "4.7.05.001.01.006"
			Else 
			//	Aadd(aItem,{"D1_CC" 	,"4.7.05.001.01.006"		        		,Nil})
			//	nLenItem	:= Len(aItem)
			Endif		
		Endif		
	Endif

Return
