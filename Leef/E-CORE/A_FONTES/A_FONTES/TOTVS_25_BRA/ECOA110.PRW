#INCLUDE "rwmake.ch"
#Include 'Totvs.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOA110  ³ Autor ³Manoel Mariante        ³ Data ³nov/2017  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera Planilha com Comissoes Calculadas                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOA110()

Private cPerg:= PadR( "ECOA110", 10 )
Private cCRLF:=chr(13)+chr(10)

u_MyPutSx1( cPerg ,{"01","Data Inicio           ? " ,"Do Cliente            ? ","Start Date            ? "  ,"mv_ch1","D", 8,0,"G","   " ,"mv_par01"})
u_MyPutSx1( cPerg ,{"02","Data Final            ? " ,"Do Cliente            ? ","End Date              ? "  ,"mv_ch2","D", 8,0,"G","   " ,"mv_par02"})
u_MyPutSx1( cPerg ,{"03","Comissionado          ? " ,"Do Cliente            ? ","Comissionee           ? "  ,"mv_ch2","C",99,0,"G","SB1" ,"mv_par03"})
u_MyPutSx1( cPerg ,{"04","Account ID            ? ","Do Cliente            ? ","Account ID              ? " ,"mv_ch2","C",99,0,"G","SZ3" ,"mv_par04"})
u_MyPutSx1( cPerg ,{"05","Moeda                  ? ","Do Cliente            ? ","Currency               ? " ,"mv_ch2","N", 1,0,"C","   " ,"mv_par05",1,"R$ Reais","R$ Reais","R$ Reais","US$ Dolar","US$ Dolar","US$ Dolar"})
u_MyPutSx1( cPerg ,{"06","Grupo de Empresas      ? ","Do Cliente            ? ","Company Group         ? "  ,"mv_ch2","C",99,0,"G","SM0" ,"mv_par06"})
u_MyPutSx1( cPerg ,{"07","Arquivo de Saida       ? ","Do Cliente            ? ","Output File           ? "  ,"mv_ch2","C",99,0,"G","   " ,"mv_par07"})

PERGUNTE(cPerg,.f.)

aSays:={}
aBotao:={}

cCadastro:="Commissions Worksheet"

Aadd(aSays,"Commissions Worksheet")

Aadd(aBotao,{5,.t.,{ || PERGUNTE(cPerg,.t.)                        } } )
Aadd(aBotao,{1,.t.,{ || Processa({|| OkProc() },"Processing...") } } )
Aadd(aBotao,{2,.t.,{ || fechaBatch()                                } } )

FormBatch( cCadastro, aSays, aBotao)



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OKProc   º Autor ³ AP6 IDE            º Data ³  28/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao chamada pelo botao OK na tela inicial de processamenº±±
±±º          ³ to. Executa a leitura do arquivo texto.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OkProc()
Local nDc
Local nK
cQuery:=""
cAuxCodEmp:=""
nQuantos:=0
cQuery:=" "

DbSelectArea("SM0")
SM0RECNO:=SM0->(RECNO())
dbSetOrder(1)
DbGoTop()

cQuery+=" select * from ( "+cCRLF
cQuery+=" SELECT EMPRESA COMPANY "+cCRLF
cQuery+=" ,ACCOUNT_MASTER "+cCRLF
cQuery+=" ,sz3_master.Z3_DESCRIC DS_ACCOUNT_MASTER "+cCRLF
cQuery+=" ,VENDEDOR CD_COMMISSIONEE "+cCRLF
cQuery+=" ,b1_desc DS_COMMISSIONEE"+cCRLF
cQuery+=" ,conta_pai CD_PL_ACCOUNT_MASTER"+cCRLF
cQuery+=" ,cta_pai_desc DSPLMAS_ACCO_MAST"+cCRLF
cQuery+=" ,CONTA PL_ACCOUNT"+cCRLF
cQuery+=" ,cta_desc DSPLACCOUNT_DESC"+cCRLF
cQuery+=" ,left(DATA,6) as YEAR_MONTH"+cCRLF
cQuery+=" ,DATA DATE "+cCRLF
cQuery+=" ,HISTORICO ENTRY_DESCRIPTION"+cCRLF
cQuery+=" ,OPERACAO OPERATION_TYPE"+cCRLF
cQuery+=" ,case OPERACAO when 'D' then -valor else valor end AMOUNT"+cCRLF
cQuery+=" ,CAST(case OPERACAO when 'D' then -VALOR * PERCENTUAL /100 else VALOR * PERCENTUAL /100 end AS DECIMAL(20,10) ) COMMISS_AMOUNT"+cCRLF
cQuery+=" ,PERCENTUAL COMMISS_PERCENTAGE"+cCRLF
cQuery+=" ,MOEDA CURRENCY"+cCRLF
cQuery+=" ,ACCOUNT_ID "+cCRLF
cQuery+=" ,sz3_master.z3_descric ACCOUNT_ID_DESC"+cCRLF
cQuery+=" ,COUNTRY"+cCRLF
cQuery+=" ,REGION"+cCRLF
cQuery+=" ,CV0_region.CV0_DESC REGION_DESC"+cCRLF
cQuery+=" ,ROLE"+cCRLF
cQuery+=" ,CV0_role.CV0_DESC ROLE_DESC"+cCRLF
cQuery+=" ,EMPLOYEE"+cCRLF
cQuery+=" ,CV0_employee.CV0_DESC EMPLOYEE_DESC"+cCRLF
cQuery+=" ,CATEGORY"+cCRLF
cQuery+=" ,CV0_category.CV0_DESC CATEGORY_DESC"+cCRLF
cQuery+=" ,OPERATION"+cCRLF
cQuery+=" ,BUDGET_CLASS"+cCRLF
cQuery+=" ,BUDGET_UNIT"+cCRLF
cQuery+=" ,AMF_DESCRI CLIENT_NAME"+cCRLF
cQuery+=" ,ITEM_CONTABIL OFFICE"+cCRLF
cQuery+=" ,CTD_DESC01 OFFICE_DESC"+cCRLF
cQuery+=" ,CLASSE_VALOR AREA"+cCRLF
cQuery+=" ,CTH_DESC01 AREA_DESC"+cCRLF
cQuery+=" ,COST_CENTER"+cCRLF
cQuery+=" ,CTT_DESC01 DS_COST_CENTER"+cCRLF
cQuery+=" ,TIPO_LANCAMENTO ENTRY_TYPE"+cCRLF
cQuery+=" ,Z5_DTINI Z5_START_DATE"+cCRLF
cQuery+=" ,Z5_DTFIM Z5_DATE"+cCRLF
cQuery+=" ,recno_ct2"+cCRLF
cQuery+=" ,recno_sz5"+cCRLF
cQuery+=" ,recno_sz3"+cCRLF
cQuery+="FROM ("+cCRLF

lPrim:=.t.

While !Eof() //busca por todas as empresas
	If cAuxCodEmp==M0_CODIGO
		dbSkip()
		Loop
	End
	cAuxCodEmp:=M0_CODIGO
	
	if !SM0->M0_CODIGO $ MV_PAR06
		dbSkip()
		Loop
	End
	
	cCt2Table:="CT2"+SM0->M0_CODIGO+"0"
	
	If !lPrim
		cQuery+=" UNION ALL"+cCRLF
	End
	lPrim:=.f.
	
	For nDc:=1 to 2
		If nDc==1
			cDC:='C'
		Else
			cQuery+=" UNION ALL"+cCRLF
			cDc:='D'
		End
		
		cQuery+=" SELECT "+cCRLF
		cQuery+=" '"+cAuxCodEmp+"' EMPRESA"+cCRLF
		cQuery+=" , "+MyFieldDC("TIPO_LANC",cDC)+" TIPO_LANCAMENTO"+cCRLF
		cQuery+=" , "+MyFieldDC("CONTA",cDc) +" CONTA"+cCRLF
		cQuery+=" , "+IF(MV_PAR05=1,"ct1_filha.ct1_desc01 ","ct1_filha.ct1_desc02") +" cta_desc"+cCRLF
		cQuery+=" , ct1_pai.ct1_conta conta_pai"+cCRLF
		cQuery+=" , "+IF(MV_PAR05=1,"ct1_pai.ct1_desc01 ","ct1_pai.ct1_desc02") +" cta_pai_desc"+cCRLF
		cQuery+=" , CT2_HIST HISTORICO"+cCRLF
		cQuery+=" , Z5_VEND VENDEDOR"+cCRLF
		cQuery+=" , CT2_DATA DATA"+cCRLF
		cQuery+=" , SZ5.Z5_DTINI"+cCRLF
		cQuery+=" , SZ5.Z5_DTFIM"+cCRLF
		cQuery+=" , ct2.R_E_C_N_O_ recno_ct2"+cCRLF
		cQuery+=" , sz5.R_E_C_N_O_ recno_sz5"+cCRLF
		cQuery+=" , sz3.R_E_C_N_O_ recno_sz3"+cCRLF
		cQuery+=" , '"+cDC+"' OPERACAO"+cCRLF
		cQuery+=" , CT2_VALOR valor"+cCRLF
		cQuery+=" , Z5_PERCENT PERCENTUAL"+cCRLF
		cQuery+=" , CT2_MOEDLC MOEDA"+cCRLF
		cQuery+=" , "+MyFieldDC("EC10",cDc)+" ACCOUNT_ID "+cCRLF
		cQuery+=" , Z3_DESCRIC"+cCRLF
		cQuery+=" , CASE Z3_MASTER WHEN '' THEN Z3_CODIGO ELSE Z3_MASTER END ACCOUNT_MASTER"+cCRLF
		cQuery+=" , "+MyFieldDC("EC05",cDc) +" COUNTRY"+cCRLF
		cQuery+=" , "+MyFieldDC("EC06",cDc) +" REGION"+cCRLF
		cQuery+=" , "+MyFieldDC("EC07",cDc) +" ROLE"+cCRLF
		cQuery+=" , "+MyFieldDC("EC08",cDc) +" EMPLOYEE"+cCRLF
		cQuery+=" , "+MyFieldDC("EC09",cDc) +" CATEGORY"+cCRLF
		cQuery+=" , "+MyFieldDC("OPER",cDc) +" OPERATION"+cCRLF
		cQuery+=" , "+MyFieldDC("CLORC",cDc) +" BUDGET_CLASS"+cCRLF
		cQuery+=" , "+MyFieldDC("UNIORC",cDc) +" BUDGET_UNIT"+cCRLF
		cQuery+=" , "+MyFieldDC("ITEM",cDc) +" ITEM_CONTABIL"+cCRLF
		cQuery+=" , "+MyFieldDC("CLVL",cDc) +" CLASSE_VALOR"+cCRLF
		cQuery+=" , "+MyFieldDC("CC",cDc) +" COST_CENTER"+cCRLF
		
		cQuery+=" FROM SZ5010 SZ5, "+cCt2Table+" CT2 "+cCRLF
		
		cQuery+="LEFT JOIN CT1010 ct1_filha ON "+cCRLF
		cQuery+=MyFieldDC("CONTA",cDc)+" = ct1_filha.ct1_conta "+cCRLF
		cQuery+=" and ct1_filha.D_E_L_E_T_ = ''"+cCRLF
		
		cQuery+="LEFT JOIN CT1010 ct1_pai ON "+cCRLF
		cQuery+="ct1_filha.ct1_ctasup = ct1_pai.ct1_conta"+cCRLF
		cQuery+=" and ct1_pai.D_E_L_E_T_ = ''"+cCRLF
		
		cQuery+=",SZ3010 SZ3 "+cCRLF
		
		cQuery+=" WHERE CT2.D_E_L_E_T_=''"+cCRLF
		cQuery+=" AND SZ3.D_E_L_E_T_=''"+cCRLF
		cQuery+=" AND Z3_CODIGO="+MyFieldDC("EC10",cDc)+cCRLF
		IF cAuxCodEmp=='01'
			cQuery+=" AND CT2_MOEDLC='"+if(MV_PAR05=1,'01','02')+"'"+cCRLF
		ELSEIF cAuxCodEmp=='02'
			cQuery+=" AND CT2_MOEDLC='"+if(MV_PAR05=1,'02','01')+"'"+cCRLF
		END
		cQuery+=" AND LEFT("+MyFieldDC("CONTA",cDc)+",1)='3' "+cCRLF
		cQuery+= u_MyWhere(MV_PAR04,"Z5_EC10")
		cQuery+=" AND SZ5.D_E_L_E_T_=''"+cCRLF
		cQuery+=" AND Z5_EC10=CASE Z3_MASTER WHEN '' THEN Z3_CODIGO ELSE Z3_MASTER END "+cCRLF
		cQuery+=" AND Z5_FILIAL=''"+cCRLF
		cQuery+=" AND CT2_DATA BETWEEN Z5_DTINI AND Z5_DTFIM"+cCRLF
		cQuery+=" AND CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"+cCRLF
		cQuery+=" AND Z3_FILIAL = '"+XfILIAL('SZ3')+"'"+cCRLF
		
	NEXT
	
	dbSelectArea("SM0")
	dbSkip()
End

cQuery+=") as tbl"+cCRLF

cQuery+=" left join CTT010 ctt_centro_custo on ctt_centro_custo.CTT_CUSTO  = tbl.COST_CENTER"+cCRLF
cQuery+=" and ctt_centro_custo.ctt_filial = '"+xFilial("CTT")+"'"+cCRLF
cQuery+=" and ctt_centro_custo.D_E_L_E_T_ = ''"+cCRLF

cQuery+=" left join CTd010 ctd_office on ctd_office.CTd_item = tbl.ITEM_CONTABIL"+cCRLF
cQuery+=" and ctd_office.ctd_filial = '"+xFilial("CTD")+"'"+cCRLF
cQuery+=" and ctd_office.D_E_L_E_T_ = ''"+cCRLF

cQuery+=" left join CTH010 cth_area on cth_area.CTH_CLVL = tbl.CLASSE_VALOR"+cCRLF
cQuery+=" and cth_area.cth_filial = '"+xFilial("CTH")+"'"+cCRLF
cQuery+=" and cth_area.D_E_L_E_T_ = ''"+cCRLF

cQuery+=" left join CV0010 CV0_region on CV0_region.CV0_CODIGO =  tbl.region"+cCRLF
cQuery+=" and CV0_region.CV0_PLANO = '06'"+cCRLF
cQuery+=" AND CV0_region.CV0_FILIAL = '"+xFilial("CV0")+"'"+cCRLF
cQuery+=" AND CV0_region.D_E_L_E_T_ = ''"+cCRLF
cQuery+=" and CV0_region.cv0_classe <> ''"+cCRLF

cQuery+=" left join CV0010 CV0_role on CV0_role.CV0_CODIGO =  tbl.role"+cCRLF
cQuery+=" and CV0_role.CV0_PLANO = '07'"+cCRLF
cQuery+=" AND CV0_role.CV0_FILIAL = '"+xFilial("CV0")+"'"+cCRLF
cQuery+=" AND CV0_role.D_E_L_E_T_ = ''"+cCRLF
cQuery+=" and CV0_role.cv0_classe <> ''"+cCRLF

cQuery+=" left join CV0010 CV0_employee on CV0_employee.CV0_CODIGO =  tbl.employee"+cCRLF
cQuery+=" and CV0_employee.CV0_PLANO = '08'"+cCRLF
cQuery+=" AND CV0_employee.CV0_FILIAL = '"+xFilial("CV0")+"'"+cCRLF
cQuery+=" AND CV0_employee.D_E_L_E_T_ = ''"+cCRLF
cQuery+=" and CV0_employee.cv0_classe <> ''"+cCRLF

cQuery+=" left join CV0010 CV0_category on CV0_category.CV0_CODIGO =  tbl.category"+cCRLF
cQuery+=" and CV0_category.CV0_PLANO = '09'"+cCRLF
cQuery+=" AND CV0_category.CV0_FILIAL = '"+xFilial("CV0")+"'"+cCRLF
cQuery+=" AND CV0_category.D_E_L_E_T_ = ''"+cCRLF
cQuery+=" and CV0_category.cv0_classe <> ''"+cCRLF

cQuery+=" left join SB1010 sb1 on tbl.VENDEDOR = sb1.B1_COD"+cCRLF
cQuery+=" and sb1.B1_FILIAL = '"+xFilial("SB1")+"'"+cCRLF
cQuery+=" and sb1.D_E_L_E_T_ = ''"+cCRLF

cQuery+=" LEFT JOIN SZ3010 sz3_master ON tbl.account_master = sz3_master.Z3_CODIGO
cQuery+=" and sz3_master.D_E_L_E_T_ = ''"+cCRLF

cQuery+=" left join AMF010 uni_orc on tbl.BUDGET_UNIT = uni_orc.AMF_CODIGO  "+cCRLF
cQuery+=" and uni_orc.D_E_L_E_T_= '' "+cCRLF

cQuery+=" ) as tbl2"+cCRLF

If !Empty(MV_PAR03)
	cQuery+=" where "+cCRLF
	cQuery+= StrTran(u_MyWhere(MV_PAR03,"CD_COMMISSIONEE"),"AND ","")
END

//cQuery+="order by DS_COMMISSIONEE asc, ACCOUNT_MASTER, CD_PL_ACCOUNT_MASTER, CD_PL_ACCOUNT , DATE, COMPANY, CURRENCY, ENTRY_TYPE"+cCRLF

MemoWrite("\ecoa110.sql",cQuery)

dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.F.,.T. )

dbSelectArea('TMP')
dbGoTop()

nCampos:=FCount()

If EOF()
	MSGBOX("Não existem dados para a geração da planilha")
	dbCloseArea()
	
	dbSelectArea("SM0")
	dbGoTo(SM0RECNO)
	return
end	
oExcel := FWMSEXCEL():New()
oExcel:AddworkSheet("Commission")

oExcel:AddTable ("Commission","Commission")

For nK:=1 to nCampos
	oExcel:AddColumn("Commission","Commission",FieldName(nK),2,1)
Next                     

While !eof()           
	aLinha:={}
	For nK:=1 to nCampos
		IF valtype(&(FieldName(nK)))='N'
			//cCSVLin+=STR(&("TMP->"+FieldName(nK)),11,2)
			Aadd(aLinha,&("TMP->"+FieldName(nK)))
		elseIF "DATE"$FieldName(nK)
			//cCSVLin+=DTOC(&("TMP->"+FieldName(nK)))
			Aadd(aLinha,stod(&("TMP->"+FieldName(nK))))
		ELSE
			//cCSVLin+=ALLTRIM(&("TMP->"+FieldName(nK)))
			Aadd(aLinha,&("TMP->"+FieldName(nK)))
		end 
		
		
	Next                     
	oExcel:AddRow("Commission","Commission",aLinha)	
	dbSkip()
End

/*oExcel:AddworkSheet("Teste - 2")
oExcel:AddTable("Teste - 2","List")
oExcel:AddColumn("Teste - 2","List","Col1",1)
oExcel:AddColumn("Teste - 2","List","Col2",2)
oExcel:AddColumn("Teste - 2","List","Col3",3)
oExcel:AddColumn("Teste - 2","List","Col4",1)
oExcel:AddRow("Teste - 2","List",{11,12,13,stod("20121212")})
oExcel:AddRow("Teste - 2","List",{21,22,23,stod("20121212")})
oExcel:AddRow("Teste - 2","List",{31,32,33,stod("20121212")})
oExcel:AddRow("Teste - 2","List",{41,42,43,stod("20121212")})
oExcel:AddRow("Teste - 2","List",{51,52,53,stod("20121212")})
*/
oExcel:Activate()
oExcel:GetXMLFile(MV_PAR07)

If File(mv_par07)
	MSGBOX("Planilha "+Alltrim(mv_par07)+" gerada.","Atenção")
Else
	MSGBOX("Planilha Não Gerada","Atenção")
End

dbCloseArea()

dbSelectArea("SM0")
dbGoTo(SM0RECNO)

Return

//-----------------------------------------------------------------
Static Function MyFieldDC(cID,cSinal)
//-----------------------------------------------------------------
If cId$"EC05/EC06/EC07/EC08/EC09"
	If cSinal='D'
		cCampo:="CT2_"+cId+"DB"
	eLSE
		cCampo:="CT2_"+cId+"CR"
	eND
Elseif cId="OPER"
	If cSinal='D'
		cCampo:="CT2_OPERD"
	eLSE
		cCampo:="CT2_OPERC"
	eND
Elseif cId="CLORC"         
	If cSinal='D'
		cCampo:="CT2_CLORCD"
	eLSE
		cCampo:="CT2_CLORCC"
	eND
Elseif cId="UNIORC"        
	If cSinal='D'
		cCampo:="CT2_UNORCD"
	eLSE
		cCampo:="CT2_UNORCC"
	eND
Elseif cId="ITEM"
	If cSinal='D'
		cCampo:="CT2_ITEMD"
	eLSE
		cCampo:="CT2_ITEMC"
	eND
Elseif cId="CLVL"
	If cSinal='D'
		cCampo:="CT2_CLVLDB"
	eLSE
		cCampo:="CT2_CLVLCR"
	eND
Elseif cId="CC"
	If cSinal='D'
		cCampo:="CT2_CCD"
	eLSE
		cCampo:="CT2_CCC"
	eND
ELSEIF cId=="TIPO_LANC"
	If cSinal='D'
		cCampo:="'Lançamento a Debito'"
	eLSE
		cCampo:="'Lançamento a Credito'"
	eND
ELSEIF cId=="CONTA"
	If cSinal='D'
		cCampo:="CT2_DEBITO"
	eLSE
		cCampo:="CT2_CREDIT"
	eND
ELSEIF cId=="EC10"
	If cSinal='D'
		cCampo:="CT2_EC10D"
	eLSE
		cCampo:="CT2_EC10C"
	eND
END                        
return cCampo
