#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPURACF     º Autor ³ Josue Valente    º Data ³  01/MAR/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para Renumerar cadastro de Clientes e Fornecedores. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER LTDA                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPURACF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private _nCount	:= 0

/*

	If MsgYesNo("Renumerar Clientes?","ATENCAO")
	
        _nCount	:= 1

		dbSelectArea("SA1")
		dbSetOrder(2)
		dbGotop()

		Do While !Eof()
		     
			If SA1->A1_COD <= "999999"

 				RecLock("SA1",.F.)
 			
 					SA1->A1_COD		:= StrZero(_nCount,6)
 					SA1->A1_LOJA	:= "01"  
 				
 				MsUnlock()
            
 			Endif
 
 			dbSkip()			
 			_nCount ++			
		
		EndDo
	
	Endif

	If MsgYesNo("Renumerar Fornecedores?","ATENCAO")
	
        _nCount	:= 1

		dbSelectArea("SA2")
		dbSetOrder(2)
		dbGotop()

		Do While !Eof()
		     
			If SA2->A2_COD <= "999999"

 				RecLock("SA2",.F.)
 			
 					SA2->A2_COD		:= StrZero(_nCount,6)
 					SA2->A2_LOJA	:= "01"  
 				
 				MsUnlock()
 			
			Endif
			
			dbSkip()
 			_nCount ++			
		
		EndDo
	
	Endif

	If MsgYesNo("Renumerar Naturezas?","ATENCAO")
	
        _nCount	:= 1
		_cLetra	:= ""

		dbSelectArea("SED")
		dbSetOrder(3)
		dbGotop()

		_cLetra := SubStr(SED->ED_DESCRIC,2,1)

		Do While !Eof()
		     
				If _cLetra <> SubStr(SED->ED_DESCRIC,2,1)
					_cLetra := SubStr(SED->ED_DESCRIC,2,1)
					_nCount	:= 1
				Endif

 				RecLock("SED",.F.)
 			
 					SED->ED_CODIGO	:= _cLetra + StrZero(_nCount,5)
 				
 				MsUnlock()
			
			dbSkip()
 			_nCount ++			
		
		EndDo
	
	Endif
*/

	If MsgYesNo("Reclassificar TES?","ATENCAO")
	
        _nCount	:= 1
		_cTipo	:= ""
		_lRet	:= .T.
		                      
		_nCod	:= "A01"

		dbSelectArea("SF4")
		dbSetOrder(5)
		dbGotop()

		Do While !Eof()

 			RecLock("SF4",.F.)
 		       	SF4->F4_CODIGO := _nCod	//StrZero(_nCod,3)
 			MsUnlock()

			_nCod	:= SOMA1(_nCod)
        	
        	dBSkip()

        EndDo

		dbGotop()

		Do While !Eof()
		     
			If SubStr(SF4->F4_FINALID,1,4) <> _cTipo

				If SubStr(SF4->F4_FINALID,1,4) == "COM "
					
					_nCount	:= 1
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "DEV " .and. SF4->F4_TIPO = "E"
					
					_nCount	:= 101
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "ENT " .and. SF4->F4_TIPO = "E"
					
					_nCount	:= 201
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif					

				If SubStr(SF4->F4_FINALID,1,4) == "RET " .and. SF4->F4_TIPO = "E"
					
					_nCount	:= 301
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif			

				If SubStr(SF4->F4_FINALID,1,4) == "COMP"
					
					_nCount	:= 401
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "REM " .and. SF4->F4_TIPO = "E"
									
					_nCount	:= 450
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "DEV " .and. SF4->F4_TIPO = "S"
					
					_nCount	:= 601
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "REM " .and. SF4->F4_TIPO = "S"
					
					_nCount	:= 701
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "RET " .and. SF4->F4_TIPO = "S"
					
					_nCount	:= 801
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

				If SubStr(SF4->F4_FINALID,1,4) == "VEN "
					
					_nCount	:= 901
					_cTipo	:= SubStr(SF4->F4_FINALID,1,4)

				Endif

			Endif

 			RecLock("SF4",.F.)

 				SF4->F4_CODIGO := StrZero(_nCount,3)	//SubStr(SF4->F4_TEXTO,1,3)			
 				
 			MsUnlock()
			
			dbSkip()
 			_nCount ++			

		EndDo
	
	Endif

	MsgInfo("Processamento Concluido!","AVISO")

Return()
