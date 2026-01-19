#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/* *************************************'************************************************************
********************************** IMPORTAÇÃO COORDENADAS ******************************************
****** DATA: 03/06/2015 ****************************************************************************
**************************************************************************************************** */
/* Histórico de modificações
Data     Modificação

*/

User Function DW_IMPCOOR()
Local _cErros := ""
Local _cFim   :=  CHR(13)+CHR(10)

	cFile:= cGetFile("Arquivos CSV (*.CSV) |*csv|", "Seleção de Arquivo" , 0 , "SERVIDOR\" , .T. , )
	
	IF Empty(cFile)
		Return
	Endif
	
	Processa({|| Importa(cFile) ,"Importando planilha..."})

Return


Static Function Importa(cFile)
  
	FT_FUSE(cFile)
	CursorWait()   
	ProcRegua(FT_FLASTREC())
	
	
	FT_FGOTOP()
	_cConta := 1
	_Lin1 := 1
	While !FT_FEOF()
	    
		IncProc()
		cLinha := FT_FReadLN()
		
		If !Empty(cLinha)
			if _Lin1 <> 1
				_Ret := IncProd(STRTOKARR(cLinha, ','))
				If !Empty(_Ret)
					_cErros += _Ret + _cFim	
				Endif      
			endif
			_Lin1 :=2
		Endif	
		FT_FSKIP()
	End
	FT_FUSE()
	
	CursorArrow()

Return

Static Function IncProd(aLinha)
	
	//cod,latitude,longitude
	
	vazio:=Empty(aLinha)
	
	if vazio==.T.
		Return
	endif
	
	nQntCol:=len(aLinha)
	
	if nQntCol == 3
		
		_sCodCLi := aLinha[1]
		_nLat	 := Val(aLinha[2])
		_nLong	 := Val(aLinha[3])
			
		Incproc("Analisando... "+_sCodCLi)
			
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1") + _sCodCLi ) 
		If found() 
			_latitude  := NOROUND(SA1->A1_DLATI,6)  
			_longitude := NOROUND(SA1->A1_DLONG,6) 
		
		  		if _latitude <> _nLat .or. _longitude <> _nLong
					RecLock("SA1",.F.)
						SA1->A1_DLATI := _latitude
						SA1->A1_DLONG := _longitude
					MsUnlock()
				endif
				
		endif
	
	Endif
Return
