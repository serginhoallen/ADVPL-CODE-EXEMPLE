#INCLUDE "PROTHEUS.CH"
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSldHol  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/01/07	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para calcular o saldo banco de horas para relatorio de¦¦¦ 
¦¦¦holerite para os valores baixados				  					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fSldHol( gwFilial, gwMat,dAdmissa,dDataIni, dDataFim,lSexagenal,lGravaZZD)
	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	local gwDtAnt := {}
	local gwDatas := {}

	local aDadosAnt := {}
	local aSaldoAnt := {}

	local Ant50   := 0
	local Ant100  := 0 
	local AntDesc := 0

	local nSaldoAnt := 0

	local xCount := 1

	local aRet := {}

	local aPeriodos := {}

	aPeriodos := Monta_Per( dDataIni , dDataFim , gwFilial,gwMat, dAdmissa )

	for xCount := 1 to len(aPeriodos)

		dPerIni := aPeriodos[xCount][1]
		dPerFim := aPeriodos[xCount][2]
		gwDatas := {}

		gwPeriodo := AnoMes(MonthSum(dPerIni,1))

		cQuery := "SELECT SPI.PI_DATA" + cEoL
		cQuery += "FROM "+RetSqlName("SPI")+" SPI"+cEoL 
		cQuery += "INNER JOIN "+RetSqlName("SP9")+" SP9 ON SPI.PI_PD = SP9.P9_CODIGO AND SPI.D_E_L_E_T_ = SP9.D_E_L_E_T_"+cEoL
		cQuery += "WHERE SPI.D_E_L_E_T_ <> '*' "+cEoL
		cQuery += "AND SPI.PI_FILIAL = '"+gwFilial+"' AND SPI.PI_MAT = '"+gwMat+"'"+cEoL
		cQuery += "AND SPI.PI_DATA BETWEEN '"+DtoS(dPerIni)+"' AND '"+DtoS(dPerFim)+"'"+cEoL
		//cQuery += "AND SPI.PI_STATUS = ' '"+cEoL
		cQuery += "ORDER BY SPI.PI_DATA, SPI.PI_PD, SPI.R_E_C_N_O_, SPI.D_E_L_E_T_"+cEoL

		MemoWrite("C:\temp\fEscBH.TXT",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XSPI") > 0
			XSPI->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XSPI"

		dbSelectArea("XSPI") 
		XSPI->(dbGoTop())

		while !XSPI->(EoF())

			if XSPI->PI_DATA <= DtoS(dPerFim)
				if aScan(gwDatas,{|x| x == XSPI->PI_DATA}) == 0
					aAdd(gwDatas,XSPI->PI_DATA)
				endif
			endif

			XSPI->(DbSkip())
		enddo

		aRet := fSldMHol( gwFilial, gwMat,gwDatas,lSexagenal,gwPeriodo)

	next xCount

return aRet



static function fSldMHol( gwFilial, gwMat,gwDatas,lSexagenal,gwPeriodo)

	local aDias := {}
	local aRet := {}
	local aSaldo := {}

	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	local nValor50 := 0
	local nValor100 := 0
	local nValorDesc := 0

	local Saldo50 := 0
	local Saldo100 := 0

	local aSDias := {}

	local DebitoDes := 0
	
	local xCount := 1
	
	Private Debito50  := 0
	Private Debito100 := 0

	Private Credito50  := 0
	Private Credito100 := 0

	Private SaldoDes := 0

	if Empty(gwDatas)
		return {}
	endif

	for xCount := 1 to len(gwDatas)

		cQuery := "SELECT SPI.PI_FILIAL, SPI.PI_MAT, SPI.PI_DATA,SPI.PI_PD,SP9.P9_BHPERC,SP9.P9_XPDHE,SP9.P9_DESC,SPI.PI_QUANT,SP9.P9_TIPOCOD" + cEoL
		cQuery += "FROM "+RetSqlName("SPI")+" SPI"+cEoL 
		cQuery += "INNER JOIN "+RetSqlName("SP9")+" SP9 ON SPI.PI_PD = SP9.P9_CODIGO AND SPI.D_E_L_E_T_ = SP9.D_E_L_E_T_"+cEoL
		cQuery += "WHERE SPI.D_E_L_E_T_ <> '*' "+cEoL
		cQuery += "AND SPI.PI_FILIAL = '"+gwFilial+"' AND SPI.PI_MAT = '"+gwMat+"'"+cEoL
		cQuery += "AND SPI.PI_DATA = '"+gwDatas[xCount]+"'"+cEoL
		//cQuery += "AND SPI.PI_STATUS = ' '"+cEoL
		cQuery += "ORDER BY SPI.PI_DATA, SPI.PI_PD, SPI.R_E_C_N_O_, SPI.D_E_L_E_T_"+cEoL

		MemoWrite("C:\temp\fSaldoMes.TXT",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("ASPI") > 0
			ASPI->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "ASPI"

		dbSelectArea("ASPI") 
		ASPI->(dbGoTop())

		/*Faço o total por dia 50,100,Atraso*/
		nValor50 := 0
		nValor100 := 0
		nValorDesc := 0
		while !ASPI->(EoF()) .AND. ASPI->PI_DATA = gwDatas[xCount]
			If ASPI->P9_TIPOCOD ==  "1"

				if ASPI->PI_XQTDANT == 0
					nValor := ASPI->PI_QUANT
				else
					nValor := ASPI->PI_XQUANT
				endif

				if alltrim(ASPI->P9_XPDHE) == '294'
					nValor50 := __TimeSum(nValor50,nValor) 
				endif
				if alltrim(ASPI->P9_XPDHE) == '295'
					nValor100 := __TimeSum(nValor100,nValor)
				endif 
			Elseif ASPI->P9_TIPOCOD == "2"
				if alltrim(ASPI->P9_XPDHE) == '473'
					if ASPI->PI_XQTDANT == 0
						nValor := ASPI->PI_QUANT
					else
						nValor := ASPI->PI_XQUANT
					endif
				
					nValorDesc := __TimeSum(nValorDesc,nValor)
					SaldoDes := __TimeSum(SaldoDes,nValor)
				endif 
			Endif

			ASPI->(DbSkip())
		enddo

		aAdd(aDias,{gwDatas[xCount],iif(lSexagenal,nValor50, fConvHr(nValor50,'D')),iif(lSexagenal,nValor100,fConvHr(nValor100,'D')),iif(lSexagenal,nValorDesc,fConvHr(nValorDesc,'D'))})
	next xCount


	if !Empty(aDias)
		aAnt := fPAtHol(gwFilial,gwMat,gwPeriodo)
		Ant50  := aAnt[1]
		Ant100 := aAnt[2]
		AntDes := aAnt[3]

		SaldoDes :=  __TimeSum(SaldoDes,AntDes)
		aDias[1][2] :=  __TimeSum(aDias[1][2],Ant50)
		aDias[1][3] :=  __TimeSum(aDias[1][3],Ant100)

	else
		return {}
	endif

	for xCount := 1 to len(aDias)

		Hora50 := aDias[xCount][2]
		Hora100 := aDias[xCount][3]
		DebitoDia := aDias[xCount][4]

		Credito50 := __TimeSum(Credito50,Hora50)
		Credito100:= __TimeSum(Credito100,Hora100)

		aRet := fSaldo(Hora50,Hora100)

		Debito50 := aRet[1]
		Debito100 := aRet[2]

		Saldo50 := __TimeSub(Credito50,Debito50)
		Saldo100 := __TimeSub(Credito100,Debito100)

		DebitoDes := __TimeSub(DebitoDia,Debito100)
		DebitoDes := __TimeSub(DebitoDes,Debito50)

		if !lSexagenal
			Credito50 :=  fConvHr( Credito50 , "D" )
			Debito50 := fConvHr(Debito50 , "D" )
			Saldo50 := fConvHr(Saldo50, "D")

			Credito100 := fConvHr( Credito100 , "D" )
			Debito100:= fConvHr( Debito100 , "D" )
			Saldo100 := fConvHr(Saldo100,"D")

			SaldoDes := fConvHr(SaldoDes,"D")
			DebitoDes := fConvHr(DebitoDes,"D")
		endif

		aAdd(aSDias,{aDias[xCount][1],{Saldo50,Credito50,Debito50},{Saldo100,Credito100,Debito100},{SaldoDes,0,DebitoDes}})
	next xCount

return {aDias,aSDias,{Ant50,Ant100,AntDes}}

static function fPAtHol(gwFilial,gwMat,gwPeriodo)
	local aRet := {}
	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	cQuery := "SELECT TOP 1 ZZD.ZZD_S050,ZZD.ZZD_S100,ZZD.ZZD_SDES" +cEol
	cQuery += "FROM " +RetSqlName("ZZD")+" ZZD"+cEol
	cQuery += "WHERE ZZD.D_E_L_E_T_ <> '*'"+cEol
	cQuery += "AND ZZD.ZZD_FILIAL = '"+gwFilial+"' AND ZZD.ZZD_MAT = '"+gwMat+"'"+cEol
	cQuery += " AND ZZD.ZZD_STATUS = ' ' AND ZZD.ZZD_PERIOD < '"+gwPeriodo+"'"+cEol
	cQuery += "ORDER BY ZZD.ZZD_FILIAL,ZZD.ZZD_MAT, ZZD.ZZD_PERIOD DESC"
	MemoWrite("C:\temp\fPosAnt.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZD") > 0
		XZZD->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZD"

	dbSelectArea("XZZD") 
	XZZD->(dbGoTop())

	if !XZZD->(EoF())
		Ant50 := XZZD->ZZD_S050
		Ant100 := XZZD->ZZD_S100
		AntDes := XZZD->ZZD_SDES
		aRet := {Ant50,Ant100,AntDes}
	else
		aRet := {0,0,0}
	endif


return aRet



static function	fSaldo(Hora50,Hora100)

	if Hora50 <> 0
		if Hora50 >= SaldoDes
			Debito50 :=  __TimeSum(Debito50,SaldoDes)
			SaldoDes := 0
		elseif Hora50 < SaldoDes
			SaldoDes := __TimeSub(SaldoDes,Hora50)
			Debito50 :=   __TimeSum(Debito50,Hora50)
		endif
	endif

	if Hora100 <> 0
		if Hora100 >= SaldoDes
			Debito100 :=  __TimeSum(Debito100,SaldoDes)
			SaldoDes := 0
		elseif Hora100 < SaldoDes
			SaldoDes := __TimeSub(SaldoDes,Hora100)
			Debito100 :=   __TimeSum(Debito100,Hora100)
		endif
	endif

return	{Debito50,Debito100,SaldoDes}

Static Function Monta_Per( dDataIni , dDataFim , cFil , cMat,dAdmissa )

	Local aPeriodos := {}
	Local dPerIni   := Ctod("//")
	Local dPerFim   := Ctod("//")

	DbSelectArea("ZPO")
	ZPO->( dbSetOrder( 1 ) )
	ZPO->( dbGoTop( 1 ) )
	While ZPO->( !Eof() )

		dPerIni := ZPO->ZPO_DATAINI
		dPerFim := ZPO->ZPO_DATAFI  

		//-- Filtra Periodos de Apontamento a Serem considerados em funcao do Periodo Solicitado
		If dPerFim < dDataIni .OR. dPerIni > dDataFim                                                      
			ZPO->( dbSkip() )  
			Loop  
		EndIf

		//-- Somente Considera Periodos de Apontamentos com Data Final Superior a Data de Admissao
		If ( dPerFim >= dAdmissa )
			aAdd( aPeriodos , { dPerIni , dPerFim , Max( dPerIni , dDataIni ) , Min( dPerFim , dDataFim ) } )
		Else
			Exit
		EndIf

		ZPO->( dbSkip() )

	End While



Return( aPeriodos )
