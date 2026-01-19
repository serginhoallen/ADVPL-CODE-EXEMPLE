#INCLUDE "PROTHEUS.CH"
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ FECHASLD  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/01/07	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para fechamento customizado e geracao da tabela de    ¦¦¦
¦¦¦saldos ZZD     	  													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function FECHASLD()
	local cPerg
	

	local gwFilDe
	local gwFilAte
	local gwMatDe
	local gwMatAte
		
	local cQuery := ""
	Local cEol := chr(13)+chr(10)
	
	Private lGravaZZD := .T.
	Private lSexagenal := .T.
	Private dDataIni
	Private dDataFim
		
	cPerg := "FECHASLD"
	ValPer01(cPerg)

	if!(Pergunte(cPerg,.T.))
		return
	endif

	gwFilDe := MV_PAR01
	gwFilAte := MV_PAR02
	gwMatDe := MV_PAR03
	gwMatAte := MV_PAR04
	dDataIni := MV_PAR05
	dDataFim := MV_PAR06

	cQuery  := "SELECT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_ADMISSA " +cEol
	cQuery  += "FROM " + RetSqlName("SRA") + " SRA" + cEol
	//cQuery += "INNER JOIN " +RetSqlName("SPI")+" SPI ON SPI.PI_FILIAL = SRA.RA_FILIAL AND SPI.PI_MAT = SRA.RA_MAT  AND SPI.D_E_L_E_T_ = SRA.D_E_L_E_T_" + cEol
	cQuery  += "WHERE SRA.D_E_L_E_T_ <> '*' " + cEol
	cQuery  += "AND SRA.RA_FILIAL BETWEEN '"+gwFilDe+"' AND '"+gwFilAte+"'" + cEol
	cQuery  += "AND SRA.RA_MAT BETWEEN '"+gwMatDe+"' AND '"+gwMatAte+"'"+ cEol
	cQuery += "AND SRA.RA_DEMISSA = ''"+ cEol
	cQuery += "AND SRA.RA_ACUMBH = 'S'"+ cEol
	//cQuery += "AND SPI.PI_DATA BETWEEN '"+DtoS(dDataIni)+"' AND '"+DtoS(dDataFim)+"'"+ cEol
	//cQuery += "GROUP BY SRA.RA_FILIAL, SRA.RA_MAT,SRA.RA_ADMISSA"+ cEol

	MemoWrite("C:\temp\FECHASLD.sql",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSRA") > 0                       
		XSRA->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSRA" 

	Processa( {|| gwProcessa() },"Aguarde Processando Saldos" ) 

return

Static Function gwProcessa()
	
	ProcRegua(Reccount()) 
	
	While !XSRA->(EoF())
		IncProc("Processando matricula: "+SRA->RA_MAT)
		U_fSaldoBH( XSRA->RA_FILIAL, XSRA->RA_MAT,StoD(XSRA->RA_ADMISSA),dDataIni, dDataFim,lSexagenal,lGravaZZD)
		XSRA->(DbSkip())
	enddo

return

Static Function ValPer01(cPerg)
	cPerg 	:=	PADR(cPerg,10)

	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)


	u_xputSx1(     cPerg,"01","Filial De          ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"02","Filial Ate         ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"03","Matricula De    ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"04","Matricula Ate  ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"05","Data Inicial    ?","."     ,"."       ,"mv_CH4","D",08,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"06","Data Final   ?","."     ,"."       ,"mv_CH5","D",08,0,0,"G","","   ","","","MV_PAR06","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)


return
