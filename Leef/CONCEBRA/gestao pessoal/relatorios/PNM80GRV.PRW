#include "protheus.ch"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PNM80GRV  ºAutor ³ Diego Bueno        º Data ³  07/01/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada na Gravação do banco de horas              ±±
±±º          ³ Utilizado para segragar HE 50% e HE 100% na verba de saldo º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

http://tdn.totvs.com/pages/releaseview.action?pageId=6082550

*/

User Function PNM80GRV()
	Local aArea	  	:= GetArea()
	Local gwRotina := MV_PAR33 //Parametro customizado para decidir qual fechamento - 1. Mensal 2.Semestral

	//Local cEveProv	:= Paramixb[1] //Evento de Provento do Banco de Horas
	//Local cEveDesc	:= Paramixb[2] //Evento de Desconto do Banco de Horas
	//Local aSPI		:= Paramixb[3] //Array com os Valores do Banco de Horas
	//Local aDelSPI	:= Paramixb[4] //Array com os Registros a serem Baixados
	//Local dDataGrv	:= Paramixb[5] //Data Para a Gravacao dos Valores nos Resultados
	//Local cEveResc	:= Paramixb[6] //Evento de Base para total de meses do B.Horas 

	Local lAddNew	:= .T.
	// Local cQry	    := ""

	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	Local aSaldo := {}

	local Saldo50 := 0
	local Saldo100 := 0
	Local SaldoDes := 0

	local gwPerIni 
	local gwPerFim

	local gwFilial := SRA->RA_FILIAL
	local gwMat := SRA->RA_MAT
	local gwAdmi := SRA->RA_ADMISSA

	local dPerIni //Data Inicial Periodo da Matricula
	local dPerFim //Data Final Periodo da Matricula

	local gwPeriodos := {}

	// local gwTipo

	local gwDtPgmto := dDtPagto
	local xCount := 1

	local dPerIFim := StoD("")

	if gwRotina == 1
		gwPerIni := dDataBase
		gwPerFim := dDataBase

		//Carregar os periodos da matricula para os parametros do relatórios
		gwPeriodos := Monta_Per( gwPerIni , gwPerFim , gwFilial, gwMat, gwAdmi )

		//Para o caso de nao conseguir carregar nenhum periodo retornar sem fazer nada
		if Empty(gwPeriodos)
			restArea(aArea)
			return .F.
		endif

		dPerIni := gwPeriodos[1][1]
		dPerFim := gwPeriodos[1][2]

	elseif gwRotina == 2

		gwPerIni := DPERINIP //parametros de chamada da funcao Provento Data Inicial
		gwPerFim := DPERFIMP //parametros de chamada da funcao Provento Data Final

		//Carregar os periodos da matricula para os parametros do relatórios
		gwPeriodos := Monta_Per( gwPerIni , gwPerFim , gwFilial, gwMat, gwAdmi )

		//Para o caso de nao conseguir carregar nenhum periodo retornar sem fazer nada
		if Empty(gwPeriodos)
			restArea(aArea)
			return .F.
		endif

		//Ordenar os periodos
		aSort(gwPeriodos,,,{|x,y| x[1] < y[1]})

		dPerIni  := gwPeriodos[1][1]
		dPerIFim := gwPeriodos[1][2]
		dPerFim := gwPeriodos[len(gwPeriodos)][2]
	endif


	//Na tabela SPB (Resultados), devera ser gravado o evento da folha que for
	//definido para o Banco de Horas. 
	//Deverao ser criados eventos especificos de acordo com a faixa de Hora Extra (70%, 80%, etc),
	//caso os eventos de hora extras tenham que ser desmembrados.
	//Antes da gravacao do campo PB_HORAS, o conteudo do array aSPI devera ser alterado para
	//decimal, pode-se utilizar a seguinte funcao: fConvHr( aSPI[ nX , 2 ] , "D" )


	//Carregar o maior periodo com saldo de banco de horas
	cQuery := "SELECT MAX(ZZD_PERIOD) ZZD_PERIOD" + cEol
	cQuery += "FROM "+ RetSqlName("ZZD") +" ZZD" + cEol
	cQuery += "WHERE ZZD.D_E_L_E_T_ <> '*'" +cEol
	cQuery += "AND ZZD.ZZD_FILIAL = '"+gwFilial+"' AND ZZD.ZZD_MAT = '"+gwMat+"'"+cEol
	cQuery += "AND ZZD.ZZD_DATAIN >= '"+DtoS(dPerIni)+"' AND ZZD.ZZD_DATAFI <='"+DtoS(dPerFim)+"'" + cEol
	cQuery += "AND ZZD.ZZD_DTBAIX = '' AND ZZD.ZZD_STATUS = ''"  +cEol

	MemoWrite("C:\temp\PNM80GRV.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZD") > 0
		XZZD->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZD"

	dbSelectArea("XZZD") 
	XZZD->(dbGoTop())

	if !XZZD->(EoF())
		gwZZDPer := XZZD->ZZD_PERIOD
	endif

	//Para o caso de nao conseguir carregar o saldo retornar sem fazer nada
	if Empty(gwZZDPer)
		restArea(aArea)
		return .F.
	endif

	//Para o caso fechamento mensal
	if gwRotina == 1
		gwOp := 1

		aRet1 := u_fCarSld(gwFilial,gwMat,gwAdmi,dPerIni,dPerFim,gwZZDPer,gwOp)

		/*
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
		*/

		if !Empty(aRet1)
			Saldo50 := aRet1[1][5] //Folha50
			Saldo100 := aRet1[2][5] //Folha100
			SaldoDes := 0

			//Para o Caso de não conseguir carregar o saldo retornar sem fazer nada
		else
			restArea(aArea)
			return .F.
		endif
		//Para o caso fechamento semestral
	elseif gwRotina == 2
		gwOp := 2

		aRet1 := u_fCarSld(gwFilial,gwMat,gwAdmi,dPerIni,dPerFim,gwZZDPer,gwOp)

		if !Empty(aRet1) 

			Folha50  := aRet1[1][5]
			FSaldo50 := aRet1[1][4]
			Saldo50  := __TimeSum(FSaldo50,Folha50)

			Folha100  := aRet1[2][5]
			FSaldo100 := aRet1[2][4]
			Saldo100  := __TimeSum(FSaldo100,Folha100)

			SaldoDes  := (-1)*aRet1[3][4]


			//Para o Caso de não conseguir carregar o saldo retornar sem fazer nada
		else
			restArea(aArea)
			return .F.
		endif
	endif


	if Saldo50 <> 0
		aAdd(aSaldo,{Saldo50,"294"})
	endif

	if Saldo100 <> 0
		aAdd(aSaldo,{Saldo100,"295"})
	endif

	if SaldoDes <> 0
		aAdd(aSaldo,{SaldoDes,"473"})
	endif

	//Escrita da tabela SPB
	Begin Transaction //Transacao das tabelas

		SPB->(DbSetOrder(1))

		for xCount := 1 to len(aSaldo)
			lAddNew := ! SPB->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + aSaldo[xCount][2] ) )		
			If ! Empty(aSaldo[xCount][2]) .And. RecLock( "SPB" , lAddNew )			
				SPB->PB_FILIAL := SRA->RA_FILIAL 			
				SPB->PB_CC     := SRA->RA_CC				
				SPB->PB_MAT    := SRA->RA_MAT				
				SPB->PB_PD     := aSaldo[xCount][2]
				SPB->PB_HORAS  := fConvHr(aSaldo[xCount][1],'D') //Converter para centesimal
				SPB->PB_DATA   := gwDtPgmto				
				SPB->PB_TIPO1  := "H"				
				SPB->PB_TIPO2  := "G"				
				SPB->PB_VALOR  := 0			
				SPB->( MsUnlock() )	
			Endif
		next xCount

		//Baixar a SPI e ZZD
		lRet := fBaixaBH(gwRotina,dPerIni,dPerIFim,dPerFim,gwZZDPer,Saldo50,Saldo100,SaldoDes)

		//Escrecer o evento de Baixa da Folha 40%
		if gwRotina == 1
			lRet := fEscSPI(gwRotina,dPerIni,dPerIFim,dPerFim,gwZZDPer,Saldo50,Saldo100,SaldoDes)
		endif 

	End Transaction

	RestArea( aArea )
Return ( .F. )


static function fEscSPI(gwRotina,dPerIni,dPerIFim,dPerFim,gwZZDPer,Saldo50,Saldo100)
	local lRet := .F.
	local aArea := getArea()
	local EventFol := GetMV("MV_XEVFOL",,"038")
	local PerVal := 1

	DbSelectArea("SP9")
	SP9->(DbSetOrder(1))//P9_FILIAL, P9_CODIGO, R_E_C_N_O_, D_E_L_E_T_
	if SP9->(DbSeek(xFilial("SP9")+EventFol))
		PerVal := SP9->P9_BHPERC/100
	endif	

	QtdFol := __TimeSum(Saldo50,Saldo100)
	
	//Calculo hora valorizada
	QtdVal := fConvHr(QtdFol,'D')
	QtdVal := QtdVal*PerVal
	QtdVal := fConvHr(QtdVal,'H')

	SPIFilial 	:= SRA->RA_FILIAL
	SPIMat 	  	:= SRA->RA_MAT
	SPIData 	:= dPerFim
	SPIEvent 	:= EventFol
	SPICCus 	:= SRA->RA_CC
	SPIQuant 	:= QtdFol
	SPIQVal 	:= QtdVal
	SPIFlag 	:= "G"
	SPIDept 	:= fGetDept(SPIFilial,SPIMat)

	DbSelectArea("SPI")

	IF SPI->( RecLock("SPI",.T.) )
		SPI->PI_FILIAL	:= SPIFilial
		SPI->PI_MAT 	:= SPIMat
		SPI->PI_DATA 	:= SPIData
		SPI->PI_PD		:= SPIEvent
		SPI->PI_CC		:= SPICCus
		SPI->PI_QUANT	:= SPIQuant
		SPI->PI_QUANTV	:= SPIQVal
		SPI->PI_FLAG	:= SPIFlag
		SPI->PI_DEPTO	:= SPIDept
		SPI->(MsUnlock())

		lRet := .T.
	EndIF

	restArea(aArea)
return lRet


static function fBaixaBH(gwRotina,dPerIni,dPerIFim,dPerFim,gwZZDPer,Saldo50,Saldo100,SaldoDes)
	local aArea := getArea()
	local aAreaSPI := getArea("SPI")
	local lRet := .T.
	Local cEol := chr(13)+chr(10)

	local nValor50
	local nValor100
	local diff


	//Baixar SPI
	//O Conteudo do aDelSPI devera ser baixado ou deletado, de acordo com a opcao escolhida nos
	//parametros da rotina (Lançamentos B.H. ?). No caso de baixa, o campo PI_DTBAIX deve receber o
	//conteudo do parametro da rotina (Data de Pagto. Folha ?) e o campo PI_STATUS deve receber "B".


	cQry:="	SELECT SPI.R_E_C_N_O_,SPI.PI_XBXPAR,SP9.P9_BHPERC,SP9.P9_XPDHE,SP9.P9_DESC,SP9.P9_TIPOCOD "  +cEol
	cQry+="	 FROM " + RetSqlName("SPI") + " SPI " + cEol 
	cQry+="	INNER JOIN " + RetSqlName("SP9") + " SP9 ON P9_FILIAL = '" + xFilial("SP9") + "' " + cEol 
	cQry+="		AND P9_CODIGO = PI_PD  " + cEol
	cQry+="		AND SP9.D_E_L_E_T_ = SPI.D_E_L_E_T_ " + cEol 
	cQry+="	 WHERE SPI.D_E_L_E_T_ <> '*'  "  + cEol
	cQry+="		AND PI_STATUS = ' ' " + cEol
	cQry+="		AND PI_DTBAIX = ' ' " + cEol
	cQry+="		AND ( P9_TIPOCOD = '1' OR P9_TIPOCOD = '2' ) " + cEol 
	cQry+="		AND PI_FILIAL = '" + SRA->RA_FILIAL + "' " + cEol
	cQry+="		AND PI_MAT = '" + SRA->RA_MAT + "' " + cEol
	cQry+="		AND SPI.PI_DATA BETWEEN '"+DtoS(dPerIni)+"' AND '"+DtoS(dPerFim)+"'"+cEoL
	cQry+="ORDER BY SPI.PI_DATA, SPI.PI_PD, SPI.R_E_C_N_O_, SPI.D_E_L_E_T_"+cEoL

	MemoWrite("C:\temp\pnm80grvB.sql",cQry)

	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"
	TcSetField("TRB","R_E_C_N_O_","N",17,0)

	//Baixar para FOL
	if gwRotina == 1

		DbSelectArea("ZZD")
		ZZD->(DbSetOrder(1)) //ZZD_FILIAL, ZZD_MAT, ZZD_PERIOD, R_E_C_N_O_, D_E_L_E_T_
		ZZD->(DbGoTop())

		if ZZD->(DbSeek(SRA->RA_FILIAL + SRA->RA_MAT+gwZZDPer));
		.AND. Empty(ZZD->ZZD_FOLSTS) .AND. Empty(ZZD->ZZD_BXAFOL)
			Reclock("ZZD",.F.)
			ZZD->ZZD_FOLSTS := 'B'
			ZZD->ZZD_BXAFOL := dDataBase
			ZZD->(MsUnlock())
			ZZD->(DbSkip())
		endif

		While ! TRB->(EOF())
			if TRB->PI_XBXPAR <> 'T' .and. alltrim(TRB->P9_XPDHE) <> '473'

				SPI->( dbGoto( TRB->R_E_C_N_O_ ) )
				//Hora extra 50
				if alltrim(TRB->P9_XPDHE) == '294' .AND. Saldo50 > 0
					if SPI->PI_XQTDANT == 0
						nValor50 := SPI->PI_QUANT
					else
						nValor50 := SPI->PI_XQUANT
					endif

					diff := __TimeSub(Saldo50,nValor50)
					if diff >= 0 
						IF RecLock("SPI",.F.)
							SPI->PI_XQUANT := nValor50
							//SPI->PI_DTBAIX 	:= dDataBase
							//SPI->PI_STATUS := "B"
							SPI->PI_XBXPAR := "T"
							SPI->PI_XDTPAR := dDataBase		
							Saldo50 := __TimeSub(Saldo50,nValor50)
							SPI->( MsUnlock() )	
						EndIF
					else
						IF RecLock("SPI",.F.)	
							SPI->PI_XQUANT := diff*(-1)
							SPI->PI_STATUS 	:= ""
							SPI->PI_XBXPAR 	:= "P"
							SPI->PI_XDTPAR 	:= dDataBase
							SPI->PI_XQTDANT := nValor50 
							Saldo50 := 0		
							SPI->( MsUnlock() )	
						EndIF
					endif
					//Hora extra 100	 
				elseif alltrim(TRB->P9_XPDHE) == '295' .AND. Saldo100 > 0
					if SPI->PI_XQTDANT == 0
						nValor100 := SPI->PI_QUANT
					else
						nValor100 := SPI->PI_XQUANT
					endif

					diff := __TimeSub(Saldo100,nValor100)
					if diff >= 0 
						IF RecLock("SPI",.F.)	
							SPI->PI_XQUANT := nValor100
							// Valéria - Data: 01/09/2020
							// SPI->PI_DTBAIX 	:= dDataBase
							// SPI->PI_STATUS := "B"
							SPI->PI_XBXPAR := "T"
							SPI->PI_XDTPAR := dDataBase		
							Saldo100 := __TimeSub(Saldo100,nValor100)
							SPI->( MsUnlock() )	
						EndIF
					else
						IF RecLock("SPI",.F.)	
							SPI->PI_XQUANT := diff*(-1)
							SPI->PI_STATUS 	:= ""
							SPI->PI_XBXPAR 	:= "P"
							SPI->PI_XDTPAR 	:= dDataBase
							SPI->PI_XQTDANT := nValor100
							Saldo100 := 0		
							SPI->( MsUnlock() )	
						EndIF
					endif 
				endif
			endif
			TRB->(DbSkip())
		End	

		//Baixa para BHO
	elseif gwRotina == 2

		//Carregar o menor periodo nao baixado
		cQuery := "SELECT MIN(ZZD_PERIOD) ZZD_PERIOD" + cEol
		cQuery += "FROM "+ RetSqlName("ZZD") +" ZZD" + cEol
		cQuery += "WHERE ZZD.D_E_L_E_T_ <> '*'" +cEol
		cQuery += "AND ZZD.ZZD_FILIAL = '"+SRA->RA_FILIAL+"' AND ZZD.ZZD_MAT = '"+SRA->RA_MAT+"'"+cEol
		// cQuery += "AND ZZD.ZZD_DATAIN >= '"+DtoS(dPerIni)+"' AND ZZD.ZZD_DATAFI <='"+DtoS(dPerIFim)+"'" + cEol
		cQuery += "AND ZZD.ZZD_DATAIN >= '"+DtoS(dPerIni)+"' AND ZZD.ZZD_DATAFI <='"+DtoS(dPerFim)+"'" + cEol
		cQuery += "AND ZZD.ZZD_DTBAIX = '' AND ZZD.ZZD_STATUS = ''"  +cEol

		MemoWrite("C:\temp\fBaixaBH.TXT",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XZZD2") > 0
			XZZD2->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XZZD2"

		dbSelectArea("XZZD2") 
		XZZD2->(dbGoTop())

		if !XZZD2->(EoF())
			gwZZDPIni := XZZD2->ZZD_PERIOD
		endif


		DbSelectArea("ZZD")
		ZZD->(DbSetOrder(2)) //ZZD_FILIAL, ZZD_MAT, ZZD_PERIOD, R_E_C_N_O_, D_E_L_E_T_
		ZZD->(DbGoTop())

		if ZZD->(DbSeek(SRA->RA_FILIAL + SRA->RA_MAT+gwZZDPIni))
			While ZZD->(!EoF()) .AND. ZZD->ZZD_FILIAL == SRA->RA_FILIAL .AND.  ZZD->ZZD_MAT == SRA->RA_MAT;
			.AND. ZZD->ZZD_PERIOD <= gwZZDPer .AND. Empty(ZZD->ZZD_STATUS) .AND. ZZD->ZZD_DTBAIXA == StoD('')
				Reclock("ZZD",.F.)
				ZZD->ZZD_STATUS := 'B'
				ZZD->ZZD_DTBAIX := dDataBase
				// Valéria - Data: 01/09/20
				// Ajusta os campos para ficar na Folha, pois é fechamento e não fica nada em Saldo
				If ZZD->ZZD_PERIOD == gwZZDPer
					ZZD->ZZD_RBH050 := 0
					ZZD->ZZD_RBH100 := 0
					ZZD->ZZD_RF050  := __TimeSum(ZZD->ZZD_RF050, ZZD->ZZD_FS050) 
					ZZD->ZZD_RF100  := __TimeSum(ZZD->ZZD_RF100, ZZD->ZZD_FS100)
					ZZD->ZZD_RDES   := __TimeSum(ZZD->ZZD_FDES , ZZD->ZZD_RDES)
					ZZD->ZZD_FS050  := 0
					ZZD->ZZD_FS100  := 0
					ZZD->ZZD_FDES   := 0 
				EndIf
				ZZD->(MsUnlock())
				ZZD->(DbSkip())
			enddo
		endif

		While ! TRB->(EOF())	
			SPI->( dbGoto( TRB->R_E_C_N_O_ ) )	
			IF RecLock("SPI",.F.)								
				SPI->PI_DTBAIX := dDataBase			
				SPI->PI_STATUS := "B"		
				SPI->( MsUnlock() )	
			EndIF	
			TRB->(DbSkip())
		End	
	endif

	RestArea( aAreaSPI )
	restArea(aArea)
return lRet


//Carregar periodos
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
			ZPO->( dbSkip() ) 
			Loop
		EndIf

		ZPO->( dbSkip() )

	End While



Return( aPeriodos )

static function fGetDept(SRAFil,SRAMat)
	local cDpt := ""
	local cQuery := ""
	Local cEol := chr(13)+chr(10)
	local aArea := getArea() 

	cQuery := "SELECT SRA.RA_DEPTO " +cEol
	cQuery += "FROM "+RetSqlName("SRA")+" SRA" +cEol
	cQuery += "WHERE SRA.D_E_L_E_T_ <> '*'" +cEol
	cQuery += "AND SRA.RA_FILIAL = '"+SRAFil+"' AND SRA.RA_MAT = '"+SRAMat+"'" +cEol

	MemoWrite("C:\temp\fGetDept.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSRA") > 0
		XSRA->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSRA"

	if !XSRA->(EoF())
		cDpt := XSRA->RA_DEPTO
	endif
	
	restArea(aArea)
return cDpt

/*
static function fRetPer(gwData)
local cQuery := ""
Local cEol := chr(13)+chr(10)
Local gwPeriodo := {}

cQuery := "SELECT *" + cEol
cQuery += "FROM " + RetSqlName("ZPO") + " ZPO" + cEol
cQuery += "WHERE ZPO.D_E_L_E_T_ <> '*'" + cEol
cQuery += "AND ZPO.ZPO_DATAIN <='"+DtoS(dDataBase)+"' AND ZPO.ZPO_DATAFI >= '"+DtoS(dDataBase)+"'" + cEol

MemoWrite("C:\temp\fRetPer.TXT",cQuery)

cQuery := ChangeQuery(cQuery)

if Select("XZPO") > 0
XZPO->(DbCloseArea())
endif

TcQuery cQuery New Alias "XZPO"

if !XZPO->(EoF())
aAdd(gwPeriodo,StoD(XZPO->ZPO_DATAIN))
aAdd(gwPeriodo,StoD(XZPO->ZPO_DATAFI))
endif


return gwPeriodo
*/

