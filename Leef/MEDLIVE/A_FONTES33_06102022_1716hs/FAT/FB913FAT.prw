#Include 'Protheus.ch'
#Include "TBIConn.ch"
#Include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB913FAT  บAutor  ณClaudio H. Ferreira บ Data ณ  22/12/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de que gerencia Processos para inategracao Fidelize   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FB913FAT(aParam,cPar02)

	Local _FDLFTP 	:= ''
	Local _FDLPORT 	:= ''
	Local _FDLUSER 	:= ''
	Local _FDLPASS  := ''
	Local _FDLDOWN  := ''
	Local _FDLUP 	:= ''
	Local _lAutoFide:= .F.
	Local _lAutoTdFa:= .F.
	Local nEmpresa  := 0

	Local aDados := {"",_FDLFTP, _FDLPORT, _FDLUSER , _FDLPASS, _FDLDOWN , _FDLUP}
	//Local aDados := {"","ftpwebol.fidelize.com.br", 21,"edi_medlive", "30ed9a", "pedidos/" , "/respostas/"}

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		//ConOut("##Iniciando processo de controle do schedule - FB913FAT")

		If ValType(aParam) == "C"
			aParam := {aParam,cPar02}
		EndIf

		RpcSetType(3)
		RpcSetEnv(aParam[1],aParam[2],,,"FAT")

	EndIf

	// -- verifica qual EDI ira executar
	while !_lAutoFide .or. !_lAutoTdFa

		if  !_lAutoFide
			_FDLFTP 	:= getMV("MV_FDLFTP")
			_FDLPORT 	:= getMV("MV_FDLPORT")
			_FDLUSER 	:= getMV("MV_FDLUSER")
			_FDLPASS 	:= getMV("MV_FDLPASS")
			_FDLDOWN 	:= getMV("MV_FDLDOWN")
			_FDLUP  	:= getMV("MV_FDLUP")
			_lAutoFide := .T.

			aDados := {"",_FDLFTP, Val(_FDLPORT),_FDLUSER , _FDLPASS, _FDLDOWN , _FDLUP}

			//ConOut(_FDLUP)

			nEmpresa := 1

			// Gera็ใo de arquivo de retorno de nota autmแtico
			U_FB919FAT()

			//Download e upload
			U_FB911FAT(aDados,nEmpresa)

			// Chama processo de importa็ใo de pedidos
			U_FB101EDI(nEmpresa)


		elseif !_lAutoTdFa
			_FDLFTP 	:= getMV('MV_TFFTP')
			_FDLPORT 	:= getMV('MV_TFPORT')
			_FDLUSER 	:= getMV('MV_TFUSER')
			_FDLPASS 	:= getMV('MV_TFPASS')
			_FDLDOWN 	:= getMV('MV_TFDOWN')
			_FDLUP  	:= getMV('MV_TFUP')
			_lAutoTdFa  := .T.

			aDados := {"",_FDLFTP, Val(_FDLPORT),_FDLUSER , _FDLPASS, _FDLDOWN , _FDLUP}

			nEmpresa := 2
			// -- geracao de arquivo de retorno de nota automatico
			U_FB919FAT()
			
			//Download e upload
			U_FB911FAT(aDados,nEmpresa)

			// Chama processo de importa็ใo de pedidos
			U_FB101EDI(nEmpresa)

		endif

	endDo


	//ConOut("##Terminado processo de controle do schedule - FB913FAT")
Return

