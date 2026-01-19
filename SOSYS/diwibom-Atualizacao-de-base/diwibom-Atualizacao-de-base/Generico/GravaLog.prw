#Include "FILEIO.CH"
#Include "PROTHEUS.CH"


/*--------------------------------------------------------------------------------------------------*
| Func:  GravaLog()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  05/05/2020                                                   								|
| Desc:  Rotina Geração e Gravação de Log em Arquivo												|
|					    																			|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/
/*
User Function GravaLog(_sLocalPath,_sTexto)
	Local _nHdl    := 0
	
	Conout(_sTexto)
//	If alltrim(cEmpAnt) == '01'		

		If File(_sLocalPath)
			_nHdl = fOpen(_sLocalPath, 1)
		Else
			_nHdl = fCreate(_sLocalPath, 0)
		EndIf
		
		fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
		fWrite(_nHdl, DTOS(Date())+" - "+Time()+" - " + _sTexto + chr (13) + chr (10))     //fWrite(_nHdl, _sTexto + chr (13) + chr (10))
		fClose(_nHdl)
//	EndIf

Return
*/

User Function GravaLog(_sDir,_sArqLog,_sTexto)
	Local _nHdl    := 0
	Local _sDir    := _sDir+"\"+DTOS(DATE())
    Local _sArqLog := _sDir+"\"+_sArqLog

	If !ExistDir(_sDir,nil,.F.)
        MakeDir(_sDir)
    EndIf 

	//conout(_sTexto)

	If file(_sArqLog) 
		_nHdl = fOpen(_sArqLog, 1) 
	Else 
		_nHdl = fCreate(_sArqLog, 0) 
	Endif 
	
	fSeek(_nHdl, 0, 2) // Encontra final do arquivo     
	fWrite(_nHdl, DTOS(Date())+" - "+Time()+" - " + _sTexto + chr (13) + chr (10)) 
	fClose(_nHdl)

Return


/*
Static Function _GeraLog(_sTexto)
    Local _nHdl    := 0
    Local _sDir    := "\logAutomacaoFinanceira\"+DTOS(DATE())
    Local _sArqLog := _sDir+"\log_compensacao.log"  
           
    If !ExistDir(_sDir,nil,.F.)
        MakeDir(_sDir)
    EndIf 
    
    Conout(_sTexto)
    If file(_sArqLog)         
        _nHdl = fOpen(_sArqLog, 1)     
    Else         
        _nHdl = fCreate(_sArqLog, 0)     
    Endif    
    
    fSeek(_nHdl, 0, 2)      // Encontra final do arquivo     
    fWrite(_nHdl, DTOS(Date())+" - "+Time()+" - " + _sTexto + chr (13) + chr (10))    
    fClose(_nHdl)

Return
*/
