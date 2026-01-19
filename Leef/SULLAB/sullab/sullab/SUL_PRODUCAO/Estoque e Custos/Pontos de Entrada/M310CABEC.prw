#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
User Function M310CABEC
	Local cProg := PARAMIXB[1]
	Local aCabec := PARAMIXB[2]
//	Local aPar := PARAMIXB[3]
	Local nPosC5FRETE:=0
//	Local cPRAVALEST := SUPERGETMV ("MV_AVALEST",.T.,3)
	If cProg == 'MATA410'
		U_UPSX6("MV_AVALEST",2)
		nPosC5FRETE:=0
		if (nPosC5FRETE := aScan( aCabec, { |x| AllTrim( x[1] ) == "C5_TPFRETE" } )) == 0
			aadd(aCabec,{'C5_TPFRETE','F',Nil})
		else	
			aCabec[nPosC5FRETE][2]:='F'
		endif
//		u_zArrToTxt(aCabec, .T., "\spool\aCabecm310itens.txt")
	else
		U_UPSX6("MV_AVALEST",3)
	Endif
Return(aCabec)

User function UPSX6(xPara,XCont)
	Local x_xArea:=GETAREA()
	dbSelectArea( "SX6" )
	dbSetOrder( 1 )
	If SX6->( dbSeek( xfilial() + xPara) )
	else
		If SX6->( dbSeek( space(len(xfilial())) + xPara) )
		endif
	EndIf
	if !SX6->(Eof())
		RecLock( "SX6", .F. )
		SX6->X6_CONTEUD := cvaltochar(XCont)
		MsUnLock()
        SX6->(dbCommit())
	endif
	Restarea(x_xArea)
Return

