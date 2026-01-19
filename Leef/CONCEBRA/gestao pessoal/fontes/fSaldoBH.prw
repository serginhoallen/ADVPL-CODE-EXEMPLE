#INCLUDE "PROTHEUS.CH"
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSaldoBH  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/01/07	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para calcular o saldo banco de horas				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

//A funcao fConvHr() poderá ser utilizada para efetuar a conversão de tipo
//O segundo parâmetro função FConvHr() E o tipo desejado, sendo "D" para Decimal e "H" para sexagesimal

user function fSaldoBH( gwFilial, gwMat,dAdmissa,dDataIni, dDataFim,lSexagenal,lGravaZZD)
	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	local gwDatas := {}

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
		cQuery += "AND SPI.PI_STATUS = ' ' AND SPI.PI_XBXPAR <> 'T'"+cEoL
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

		aRet := u_fSaldoMes( gwFilial, gwMat,gwDatas,lSexagenal,gwPeriodo)

		if !Empty(aRet) .AND. lGravaZZD 
			aMSaldo := aRet[3]
			aResultado := aRet[4]
			aFSaldo := aRet[5]
			fEscZZD(gwFilial, gwMat,gwPeriodo,dPerIni,dPerFim,aMSaldo,aResultado,aFSaldo)
		endif

	next xCount

return aRet



user function fSaldoMes( gwFilial, gwMat,gwDatas,lSexagenal,gwPeriodo)

	//Modificacao para dividir entre FOL e BH
	local nPerBHO := GetMv("MV_XPBHO",,60)/100
	local nPerFOL := GetMv("MV_XPFOL",,40)/100

	local aDias := {}
	local aRet := {}
	local aSaldo := {}
	local aMSaldo := {}

	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	local nValor50 := 0
	local nValor100 := 0
	local nValorDesc := 0
	local Saldo50 := 0
	local SaldoD50 := 0
	local Saldo100 := 0
	local SaldoD100 := 0

	local aSDias := {}
	local aTDias := {}
	local aFDias := {}
	local DebitoDes := 0
	local xCount := 1

	//Resultado
	local aResultado := {}

	local Res50 := 0
	local Folha50 := 0
	local Mes50 := 0
	local ResD050 := 0

	local Res100 := 0
	local Folha100 := 0
	local Mes100 := 0
	local ResD100 := 0
	local ResDES := 0

	//Mes
	local MesS50 := 0
	local MesC50 :=0
	local MesD50 := 0

	local MesS100 := 0
	local MesC100 := 0
	local MesD100 := 0

	local MesDes := 0

	//Finais
	Local Final50 := 0
	Local Final100 := 0
	Local FinalDES := 0
	local aFSaldo := {}

	Private Debito50  := 0
	Private DebitoD50 := 0
	Private Debito100 := 0
	Private DebitoD100 := 0

	Private Credito50  := 0
	Private Credito100 := 0

	Private SaldoDes := 0



	if Empty(gwDatas)

		//Calculo dos Resultados
		aAnt := U_fPosAnt(gwFilial,gwMat,gwPeriodo)

		if !Empty(aAnt)
			Ant50  := aAnt[1]
			Ant100 := aAnt[2]
			AntDes := aAnt[3]

		else
			return {}
		endif

		aFSaldo := {Ant50,Ant100,AntDes}

		aResultado := {{Res50,ResD050,Folha50,Mes50},;
		{Res100,ResD100,Folha100,Mes100},;
		{ResDES}}

		aMSaldo := {{MesS50,MesC50,MesD50},;
		{MesS100,MesC100,MesD100},;
		{MesDes}}

		return {aDias,aSDias,aMSaldo,aResultado,aFSaldo}
	endif

	for xCount := 1 to len(gwDatas)

		cQuery := "SELECT SPI.PI_FILIAL, SPI.PI_MAT, SPI.PI_DATA,SPI.PI_PD,SP9.P9_BHPERC,SP9.P9_XPDHE,SP9.P9_DESC,SPI.PI_QUANT,PI_XQUANT,PI_XQTDANT,SP9.P9_TIPOCOD" + cEoL
		cQuery += "FROM "+RetSqlName("SPI")+" SPI"+cEoL 
		cQuery += "INNER JOIN "+RetSqlName("SP9")+" SP9 ON SPI.PI_PD = SP9.P9_CODIGO AND SPI.D_E_L_E_T_ = SP9.D_E_L_E_T_"+cEoL
		cQuery += "WHERE SPI.D_E_L_E_T_ <> '*' "+cEoL
		cQuery += "AND SPI.PI_FILIAL = '"+gwFilial+"' AND SPI.PI_MAT = '"+gwMat+"'"+cEoL
		cQuery += "AND SPI.PI_DATA = '"+gwDatas[xCount]+"'"+cEoL
		cQuery += "AND SPI.PI_STATUS = ' ' AND SPI.PI_XBXPAR <> 'T'"+cEoL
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

		for xCount := 1 to len(aDias)

			Hora50 := aDias[xCount][2]
			Hora100 := aDias[xCount][3]
			DebitoDia := aDias[xCount][4]

			Credito50 := __TimeSum(Credito50,Hora50)
			Credito100:= __TimeSum(Credito100,Hora100)

			aRet := fSaldo(Hora50,Hora100)

			Debito50 := aRet[1]
			DebitoD50 := aRet[2]
			Debito100 := aRet[3]
			DebitoD100 := aRet[4]

			Saldo50 := __TimeSub(Credito50,Debito50)
			SaldoD50 := __TimeSub(Hora50,DebitoD50)
			Saldo100 := __TimeSub(Credito100,Debito100)
			SaldoD100 := __TimeSub(Hora100,DebitoD100)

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
			//aAdd(aTDias,{aDias[xCount][1],SaldoD50,SaldoD100})
			aAdd(aSDias,{aDias[xCount][1],{Saldo50,Credito50,Debito50},{Saldo100,Credito100,Debito100},{SaldoDes,0,DebitoDes}})
		next xCount
	endif

	//Calculo do Mes
	UltimoDia := aSDias[Len(aSDias)]

	MesS50 := UltimoDia[2][1]
	MesC50 := UltimoDia[2][2]
	MesD50 := UltimoDia[2][3]

	MesS100 := UltimoDia[3][1]
	MesC100 := UltimoDia[3][2] 
	MesD100 := UltimoDia[3][3] 

	MesDes := UltimoDia[4][1]


	aMSaldo := {{MesS50,MesC50,MesD50},;
	{MesS100,MesC100,MesD100},;
	{MesDes}}

	//Calculo dos Resultados
	aAnt := U_fPosAnt(gwFilial,gwMat,gwPeriodo)

	if !Empty(aAnt)
		Ant50  := aAnt[1]
		Ant100 := aAnt[2]
		AntDes := aAnt[3]

	else
		return {}
	endif


	Res50 := MesS50
	Res100 := MesS100

	//Se o saldo mes esta negativo nao precisa calcular resultados
	if MesDes > 0
		Res50 := 0
		Res100 := 0
		ResDES := MesDes
		//Calcular os resultados
	else
		if AntDes > 0
			Res50 := 0
			Res100 := 0

			SaldoDes := AntDes

			aRet := fSaldo(MesS50,MesS100)

			ResD050 := aRet[2]
			ResD100 := aRet[4]

			Res50 := __TimeSub(MesS50,ResD050)
			Res100 := __TimeSub(MesS100,ResD100)
			ResDES := SaldoDes
		endif

	endif

	if Res50 > 0 
		Folha50 :=  fConvHr(fConvHr(Res50,'D')*nPerFOL,'H')
		Mes50  :=  fConvHr(fConvHr(Res50,'D')*nPerBHO,'H')
	else
		Folha50 := 0
		Mes50 := 0
	endif 

	if Res100 > 0
		Folha100 := fConvHr(fConvHr(Res100,'D')*nPerFOL,'H')
		Mes100 :=  fConvHr(fConvHr(Res100,'D')*nPerBHO,'H')
	else
		Folha100 := 0
		Mes100 :=  0
	endif

	aResultado := {{Res50,ResD050,Folha50,Mes50},;
	{Res100,ResD100,Folha100,Mes100},;
	{ResDES}}

	//Calculo dos Saldos Finais
	Credito50 := 0
	Credito100 := 0
	Debito50 := 0
	Debito100 := 0
	DebitoD50 := 0
	DebitoD100 := 0
	SaldoDes := 0

	if MesDes > 0
		SaldoDes := __TimeSum(AntDes,ResDES)
	else
		SaldoDes := ResDES
	endif

	Credito50 := __TimeSum(Mes50,Ant50)
	Credito100 := __TimeSum(Mes100,Ant100)

	if SaldoDes <> 0
		aRet := fSaldo(Credito50,Credito100)
		DebitoD50 := aRet[2]
		DebitoD100 := aRet[4]
	endif

	Final50 := __TimeSub(Credito50,DebitoD50)
	Final100 := __TimeSub(Credito100,DebitoD100)

	FinalDES := SaldoDes

	aFSaldo := {Final50,Final100,FinalDES}

return {aDias,aSDias,aMSaldo,aResultado,aFSaldo}


static function	fSaldo(Hora50,Hora100)
	DebitoD50 := 0
	DebitoD100 := 0

	if Hora50 <> 0
		if Hora50 >= SaldoDes
			Debito50 :=  __TimeSum(Debito50,SaldoDes)
			DebitoD50 := SaldoDes //Debito Diario 50
			SaldoDes := 0
		elseif Hora50 < SaldoDes
			SaldoDes := __TimeSub(SaldoDes,Hora50)
			Debito50 := __TimeSum(Debito50,Hora50)
			DebitoD50 := Hora50
		endif
	endif

	if Hora100 <> 0
		if Hora100 >= SaldoDes
			Debito100 :=  __TimeSum(Debito100,SaldoDes)
			DebitoD100 := SaldoDes
			SaldoDes := 0
		elseif Hora100 < SaldoDes
			SaldoDes := __TimeSub(SaldoDes,Hora100)
			Debito100 :=   __TimeSum(Debito100,Hora100)
			DebitoD100 := Hora100
		endif
	endif

return	{Debito50,DebitoD50,Debito100,DebitoD100,SaldoDes}

static function fEscZZD(gwFilial, gwMat,gwPeriodo,dDataIni,dDataFim,aMSaldo,aResultado,aFSaldo)


	//Calculo Mes
	//050
	local MesS050  := aMSaldo[1][1]
	local MesC050  := aMSaldo[1][2]
	local MesD050  := aMSaldo[1][3]
	//100
	local MesS100  := aMSaldo[2][1]
	local MesC100  := aMSaldo[2][2]
	local MesD100  := aMSaldo[2][3]
	//Des
	local MesSDES  := aMSaldo[3][1]


	//Resultado
	//50
	local ResS050 := aResultado[1][1]
	local ResD050 := aResultado[1][2]
	local ResF050 := aResultado[1][3]
	local ResBH050 := aResultado[1][4]
	//100
	local ResS100 := aResultado[2][1]
	local ResD100 := aResultado[2][2]
	local ResF100 := aResultado[2][3]
	local ResBH100 := aResultado[2][4]
	//DES
	local ResDES := aResultado[3][1]


	//Calculo Final
	local FinS050 := aFSaldo[1]
	local FinS100 := aFSaldo[2]
	local FinFDES := aFSaldo[3]


	//Saldo Anterior
	local Ant50 := 0
	local Ant100 := 0
	local AntDes := 0

	aAnt := U_fPosAnt(gwFilial,gwMat,gwPeriodo)

	if !Empty(aAnt)
		Ant50  := aAnt[1]
		Ant100 := aAnt[2]
		AntDes := aAnt[3]
	endif

	Begin Transaction


		DbSelectArea("ZZD")
		ZZD->(DbSetOrder(1))//ZZD_FILIAL, ZZD_MAT, ZZD_PERIOD, R_E_C_N_O_, D_E_L_E_T_
		ZZD->(DbGoTop())

		if ZZD->(DbSeek(gwFilial + gwMat + gwPeriodo ))
			if (Empty(ZZD->ZZD_STATUS) .AND. Empty(ZZD->ZZD_DTBAIX)) .AND. (Empty(ZZD->ZZD_FOLSTS) .AND. Empty(ZZD->ZZD_BXAFOL))
				RecLock( "ZZD" , .F. )   	
				ZZD->(dbDelete())
				ZZD->(MsUnlock())
			else
				DisarmTransaction()
				return
			endif 
		endif

		RecLock( "ZZD" , .T. )   	
		ZZD->ZZD_FILIAL := gwFilial
		ZZD->ZZD_MAT := gwMat
		ZZD->ZZD_PERIOD := gwPeriodo
		ZZD->ZZD_DATAIN := dDataIni
		ZZD->ZZD_DATAFI := dDataFim
		//Calculo Mes
		//50
		ZZD->ZZD_MS050 := MesS050
		ZZD->ZZD_MC050 := MesC050
		ZZD->ZZD_MD050 := MesD050
		//100
		ZZD->ZZD_MS100 := MesS100
		ZZD->ZZD_MC100 := MesC100
		ZZD->ZZD_MD100 := MesD100
		//DES
		ZZD->ZZD_MDES := MesSDES		

		//Calculo Resultado
		//50
		ZZD->ZZD_RS050 := ResS050
		ZZD->ZZD_RD050 := ResD050
		ZZD->ZZD_RBH050 := ResBH050
		ZZD->ZZD_RF050 := ResF050
		//100
		ZZD->ZZD_RS100 := ResS100
		ZZD->ZZD_RD100 := ResD100
		ZZD->ZZD_RBH100 := ResBH100
		ZZD->ZZD_RF100 := ResF100
		//DES
		ZZD->ZZD_RDES := ResDES

		//Calculo Final
		//50
		ZZD->ZZD_FS050 := FinS050
		//100
		ZZD->ZZD_FS100 := FinS100
		//DES
		ZZD->ZZD_FDES := FinFDES

		//Saldo Anterior
		ZZD->ZZD_ANT050 := Ant50
		ZZD->ZZD_ANT100 := Ant100
		ZZD->ZZD_ANTDES := AntDes
		ZZD->ZZD_STATUS := ""
		ZZD->(MsUnlock())	


	End Transaction

return

user function fPosAnt(gwFilial,gwMat,gwPeriodo)
	local aRet := {}
	local cQuery := ""
	Local cEol := chr(13)+chr(10)


	cQuery := "SELECT TOP 1 ZZD.ZZD_FS050,ZZD.ZZD_FS100,ZZD.ZZD_FDES" +cEol
	cQuery += "FROM " +RetSqlName("ZZD")+" ZZD"+cEol
	cQuery += "WHERE ZZD.D_E_L_E_T_ <> '*'"+cEol
	cQuery += "AND ZZD.ZZD_FILIAL = '"+gwFilial+"' AND ZZD.ZZD_MAT = '"+gwMat+"'"+cEol
	cQuery += " AND ZZD.ZZD_STATUS = ' ' AND ZZD.ZZD_PERIOD < '"+gwPeriodo+"'"+cEol
	cQuery += "ORDER BY ZZD.ZZD_FILIAL,ZZD.ZZD_MAT, ZZD.ZZD_PERIOD DESC"+cEol

	MemoWrite("C:\temp\fPosAnt.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZD") > 0
		XZZD->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZD"

	dbSelectArea("XZZD") 
	XZZD->(dbGoTop())

	if !XZZD->(EoF())
		Ant50 	:= XZZD->ZZD_FS050
		Ant100 	:= XZZD->ZZD_FS100
		AntDes 	:= XZZD->ZZD_FDES
		AntF50 	:= 0
		AntF100 := 0
		aRet := {Ant50,Ant100,AntDes,AntF50,AntF100}
	else
		aRet := {0,0,0,0,0}
	endif


return aRet




Static Function Monta_Per( dDataIni , dDataFim , cFil , cMat,dAdmissa )

	Local aPeriodos := {}
	Local dPerIni   := Ctod("//")
	Local dPerFim   := Ctod("//")

	DbSelectArea("ZPO")
	ZPO->( dbSetOrder( 1 ) )
	ZPO->( dbGoTop() )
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

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCarSld  ¦ Autor ¦ Joao Elso     ¦ Data ¦ 2019/12/03 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Retorna um vetor com os saldos do banco de horas customizado¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros ¦															  ¦¦¦
¦¦¦gwFilial - Filial (RA_FILIAL)										  ¦¦¦
¦¦¦gwMat - Matricula (RA_MAT)											  ¦¦¦
¦¦¦gwAdmi - Data de Admissão (RA_ADMISSA)								  ¦¦¦
¦¦¦dPerIni - Data Inicio Periodo (ZPO_DATAINI)							  ¦¦¦
¦¦¦dPerFim - Data Fim Periodo (ZPO_DATAFI)								  ¦¦¦
¦¦¦gwZZDPer - Periodo ZZD (ZZD_PERIOD)									  ¦¦¦
¦¦¦gwOP - Operação														  ¦¦¦
¦¦¦		1 - Saldo Mensal												  ¦¦¦
¦¦¦		2 -	Saldo Semestral												  ¦¦¦
¦¦¦		3 -	Saldo Atual													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fCarSld(gwFilial,gwMat,gwAdmi,dPerIni,dPerFim,gwZZDPer,gwOp,lSexagenal)
	local aSaldo := {}

	local cQuery := ""
	local cEol := chr(13)+chr(10)

	local MSaldo50 	 
	local FSaldo50 	 
	local Folha50  	 
	local Debito50  
	local Credito50 

	local MSaldo100 
	local FSaldo100  
	local Folha100   
	local Debito100  
	local Credito100 

	local MSaldoDes
	local SaldoDes

	local Ant050
	local Ant100
	local AntDes

	local lGravaZZD := .F.
	local lSexagenal := .T.

	local aMSaldo := {}
	local aFSaldo := {}

	local aArea := getArea()
	local aRet := {}

	local lFechado := .F.

	//Carregar os valores de saldo para escrever na SPB
	cQuery := "SELECT *" + cEol
	cQuery += "FROM "+ RetSqlName("ZZD") +" ZZD" + cEol
	cQuery += "WHERE ZZD.D_E_L_E_T_ <> '*'" +cEol
	cQuery += "AND ZZD.ZZD_FILIAL = '"+gwFilial+"' AND ZZD.ZZD_MAT = '"+gwMat+"'"+cEol
	cQuery += "AND ZZD.ZZD_PERIOD = '"+gwZZDPer+"'" +cEol
	if gwOp == 1 .OR. gwOp == 2
		cQuery += "AND ZZD.ZZD_DTBAIX = '' AND ZZD.ZZD_STATUS = ''"  +cEol
	endif 
	if gwOp == 1
		cQuery += "AND ZZD.ZZD_BXAFOL = '' AND ZZD.ZZD_FOLSTS = ''"  +cEol
	endif

	MemoWrite("C:\temp\fCarSld.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSLD") > 0
		XSLD->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSLD"

	dbSelectArea("XSLD") 
	XSLD->(dbGoTop())

	//Valores de saldos da ZZD
	if !XSLD->(EoF())

		//Saldo fechado
		lFechado := !Empty(XSLD->ZZD_DTBAIX)

		//Calculo Mes
		//50
		MesS050 := XSLD->ZZD_MS050
		MesC050 := XSLD->ZZD_MC050		
		MesD050 := XSLD->ZZD_MD050
		//100
		MesS100  := XSLD->ZZD_MS100
		MesC100 := XSLD->ZZD_MC100
		MesD100  := XSLD->ZZD_MD100
		//DES

		//Resultado
		//50
		ResF050 := XSLD->ZZD_RF050
		ResBH050 := XSLD->ZZD_RBH050 
		//100
		ResF100   := XSLD->ZZD_RF100
		ResBH100 := XSLD->ZZD_RBH100 
		//Saldo Final
		FinS050 := XSLD->ZZD_FS050
		FinS100  := XSLD->ZZD_FS100


		//Saldo Anterior
		Ant50  := XSLD->ZZD_ANT050
		Ant100 := XSLD->ZZD_ANT100
		AntDes := XSLD->ZZD_ANTDES

		if gwOp == 2
			if !Empty(XSLD->ZZD_BXAFOL) .OR. !Empty(XSLD->ZZD_FOLSTS)
				FinS050 := 0
				FinS100 := 0
			endif
		endif

		MSaldoDes := XSLD->ZZD_MDES
		SaldoDes := XSLD->ZZD_FDES

		//Caso o fechamento customizado nao tenha sido executado
	else

		aRet := u_fSaldoBH( gwFilial, gwMat,gwAdmi,dPerIni,dPerFim,lSexagenal,lGravaZZD)
		aAnt := U_fPosAnt(gwFilial,gwMat,gwZZDPer)

		if !Empty(aRet) .and. !Empty(aAnt)

			aMSaldo := aRet[3]
			aResultado := aRet[4]
			aFSaldo := aRet[5]	

			//Calculo Mes
			//50
			MesS050 := aMSaldo[1][1]
			MesC050 := aMSaldo[1][2]	
			MesD050 := aMSaldo[1][3]
			//100
			MesS100  :=  aMSaldo[2][1]
			MesC100 := aMSaldo[2][2]
			MesD100  := aMSaldo[2][3]
			//DES
			MSaldoDes 	:= aMSaldo[3][1]
			//Resultado
			//50
			ResF050 :=  aResultado[1][3]
			ResBH050 := aResultado[1][4]
			//100
			ResF100   :=aResultado[2][3]
			ResBH100 := aResultado[2][4]
			//Saldo Final
			//50
			FinS050 := aFSaldo[1]
			//100
			FinS100  := aFSaldo[2]
			//DES
			SaldoDes 	:= aFSaldo[3]

			//Saldo Anterior
			Ant50  := aAnt[1]
			Ant100 := aAnt[2]
			AntDes := aAnt[3]

			if gwOp == 2
				if !Empty(XSLD->ZZD_BXAFOL) .OR. !Empty(XSLD->ZZD_FOLSTS)
					ResF050 := 0
					ResF100 := 0
				endif
			endif


			//Caso nao ache saldo retornar sem fazer nada
		else
			RestArea( aArea )
			return {}
		endif
	endif
	
	aAdd(aSaldo,;
	{"Hora Extra 50% ",; 	//Verba
	MesS050,;				//Saldo Mes
	ResBH050,; 			 	//Saldo Banco de Horas
	FinS050,;			  	//Saldo Final
	ResF050,;			  	//Folha
	MesD050,;			  	//Debito
	MesC050})			  	//Credito

	aAdd(aSaldo,;
	{"Hora Extra 100% ",;	//Verba
	MesS100,;				//Saldo Mes
	ResBH100,;				//Saldo Banco de Horas
	FinS100,;				//Saldo Final
	ResF100,;				//Folha
	MesD100,;				//Debito
	MesC100})			//Credito

	aAdd(aSaldo,;
	{"Atraso",;				//Verba
	(-1)*MSaldoDes,; 			//Saldo Mes
	0,; 						//Saldo Banco de Horas
	(-1)*SaldoDes,;				//Saldo Final
	0,;						//Folha
	MSaldoDes,;				//Debito
	0})						//Credito

	aAdd(aSaldo,;
	{"Anterior",;	//Verba
	Ant50,; 		//Anterior 50
	Ant100,;		//Anterior 100
	AntDes,;		//Anterior Desconto
	0,;
	0})

	aAdd(aSaldo,lFechado)		

	RestArea( aArea )

return aSaldo
