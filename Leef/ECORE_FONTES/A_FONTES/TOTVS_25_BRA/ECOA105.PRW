#INCLUDE "rwmake.ch"
#Include 'Totvs.ch' 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOA105  ³ Autor ³ Gregory Araujo        ³ Data ³nov/2017  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera Automaticamente Commission Rules                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOA105()

Private cPerg := PadR( "ECOA105", 10 )
Private cCRLF:=chr(13)+chr(10)

u_MyPutSx1( cPerg ,{"01","Data Inicio           ? " ,"Do Cliente            ? ","Start Date            ? "  ,"mv_ch1","D", 8,0,"G","   " ,"mv_par01"})
u_MyPutSx1( cPerg ,{"02","Data Final            ? " ,"Do Cliente            ? ","End Date              ? "  ,"mv_ch2","D", 8,0,"G","   " ,"mv_par02"})
u_MyPutSx1( cPerg ,{"03","Comissionado          ? " ,"Do Cliente            ? ","Comissionee           ? "  ,"mv_ch2","C",20,0,"G","SB1" ,"mv_par16"})
u_MyPutSx1( cPerg ,{"04","Centros de Custo      ? " ,"Do Cliente            ? ","Cost Center           ? "  ,"mv_ch2","C",99,0,"G","CTT" ,"mv_par04"})
u_MyPutSx1( cPerg ,{"05","Area (Classe de Valor)? " ,"Do Cliente            ? ","Area                  ? "  ,"mv_ch2","C",99,0,"G","CTH" ,"mv_par05"})
u_MyPutSx1( cPerg ,{"06","Office (Item Contabil)? " ,"Do Cliente            ? ","Office                ? "  ,"mv_ch2","C",99,0,"G","CTD" ,"mv_par06"})
u_MyPutSx1( cPerg ,{"07","Country (Ent Ctb 05)  ? " ,"Do Cliente            ? ","Country (Ent Ctb 05)  ? "  ,"mv_ch2","C",99,0,"G","PL05","mv_par07"})
u_MyPutSx1( cPerg ,{"08","Region (Ent Ctb 06)   ? " ,"Do Cliente            ? ","Region (Ent Ctb 06)   ? "  ,"mv_ch2","C",99,0,"G","PL06","mv_par08"})
u_MyPutSx1( cPerg ,{"09","Role (Ent Ctb 07)     ? " ,"Do Cliente            ? ","Role (Ent Ctb 07)     ? "  ,"mv_ch2","C",99,0,"G","PL07","mv_par09"})
u_MyPutSx1( cPerg ,{"10","Employee (Ent Ctb 08) ? " ,"Do Cliente            ? ","Employee (Ent Ctb 08) ? "  ,"mv_ch2","C",99,0,"G","PL08","mv_par10"})
u_MyPutSx1( cPerg ,{"11","Category (Ent Ctb 09) ? " ,"Do Cliente            ? ","Category (Ent Ctb 09) ? "  ,"mv_ch2","C",99,0,"G","PL09","mv_par11"})
u_MyPutSx1( cPerg ,{"12","Account ID            ? ","Do Cliente             ? ","Account ID            ? " ,"mv_ch2","C",99,0,"G","SZ3" ,"mv_par12"})
u_MyPutSx1( cPerg ,{"13","Classe Orçamen Debit   ? ","Do Cliente            ? ","Budget Class Debit  ? "    ,"mv_ch2","C",99,0,"G","AK6" ,"mv_par13"})
u_MyPutSx1( cPerg ,{"14","Operação Crédito       ? ","Do Cliente            ? ","Operation Credit?"         ,"mv_ch2","C",99,0,"G","AKF" ,"mv_par14"})
u_MyPutSx1( cPerg ,{"15","Unid Orçament (Cliente)? ","Do Cliente            ? ","Budget Unit (Client) ? "   ,"mv_ch2","C",99,0,"G","AMF" ,"mv_par15"})
u_MyPutSx1( cPerg ,{"16","Grupo de Empresas      ? ","Do Cliente            ? ","Company Group         ? "  ,"mv_ch2","C",99,0,"G","SM0" ,"mv_par16"})

PERGUNTE(cPerg,.f.)

aSays:={}
aBotao:={}

cCadastro:="Automatic generation of the Commission Rules table"

Aadd(aSays,"Automatic generation of the Commission Rules table")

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
cQuery:=""
cAuxCodEmp:=""
nQuantos:=0

DbSelectArea("SM0")
SM0RECNO:=SM0->(RECNO())
dbSetOrder(1)
DbGoTop()

While !Eof() //busca por todas as empresas      
	If cAuxCodEmp==M0_CODIGO
		dbSkip()
		Loop
	End                     
	cAuxCodEmp:=M0_CODIGO  
	
	if  !SM0->M0_CODIGO $ MV_PAR16
		dbSkip()
		Loop
	End                     
	                     
	cCt2Table:="CT2"+SM0->M0_CODIGO+"0"   

	cQuery:=" SELECT DISTINCT CASE Z3_MASTER WHEN '' THEN Z3_CODIGO ELSE Z3_MASTER END ACCOUNT_ID"+cCRLF
	cQuery+=" from "+cCt2Table+" ct2, sz3010 sz3"+cCRLF
	cQuery+=" where ct2.D_E_L_E_T_=''"+cCRLF
	cQuery+=" AND CT2_EC10D<>''"+cCRLF
	cQuery+=" AND CT2_DATA BETWEEN '"+dtos(MV_PAR01)+"' AND '"+dtos(MV_PAR02)+"'"+cCRLF
	cQuery+=" AND SZ3.D_E_L_E_T_='' "+cCRLF
	cQuery+=" AND Z3_COMISSI='1' "	
	cQuery+=" AND SZ3.Z3_CODIGO=CT2_EC10D "+cCRLF
	cQuery+= u_MyWhere(MV_PAR04,"CT2_CCD")
	cQuery+= u_MyWhere(MV_PAR05,"CT2_CLVLDB")
	cQuery+= u_MyWhere(MV_PAR06,"CT2_ITEMD") 
	cQuery+= u_MyWhere(MV_PAR07,"CT2_EC05DB")
	cQuery+= u_MyWhere(MV_PAR08,"CT2_EC06DB")
	cQuery+= u_MyWhere(MV_PAR09,"CT2_EC07DB")
	cQuery+= u_MyWhere(MV_PAR10,"CT2_EC08DB")
	cQuery+= u_MyWhere(MV_PAR11,"CT2_EC09DB")
	cQuery+= u_MyWhere(MV_PAR12,"CT2_EC10D")
	cQuery+= u_MyWhere(MV_PAR13,"CT2_CLORCD")
	cQuery+= u_MyWhere(MV_PAR14,"CT2_OPERD")
	cQuery+= u_MyWhere(MV_PAR15,"CT2_UNORCD")
	cQuery+=" AND not exists ("+cCRLF
	cQuery+=  " select 1 from sz5010 sz5"+cCRLF
	cQuery+=" where sz5.z5_ec10 = CASE Z3_MASTER WHEN '' THEN Z3_CODIGO ELSE Z3_MASTER END "+cCRLF
	cQuery+=  " and ct2_data between sz5.z5_dtini and sz5.z5_dtfim "+cCRLF
	cQuery+=  " and Z5_VEND='"+MV_PAR03+"'  "+cCRLF
	cQuery+=  " and D_E_L_E_T_='') "+cCRLF
	
	cQuery+=" UNION"
	
	cQuery+=" SELECT DISTINCT CASE Z3_MASTER WHEN '' THEN Z3_CODIGO ELSE Z3_MASTER END ACCOUNT_ID "+cCRLF
	cQuery+=" from "+cCt2Table+" ct2, sz3010 sz3"+cCRLF
	cQuery+=" where ct2.D_E_L_E_T_=''"+cCRLF
	cQuery+=" AND CT2_EC10C<>''"+cCRLF
	cQuery+= u_MyWhere(MV_PAR04,"CT2_CCD")
	cQuery+= u_MyWhere(MV_PAR05,"CT2_CLVLCR")
	cQuery+= u_MyWhere(MV_PAR06,"CT2_ITEMC") 
	cQuery+= u_MyWhere(MV_PAR07,"CT2_EC05CR")
	cQuery+= u_MyWhere(MV_PAR08,"CT2_EC06CR")
	cQuery+= u_MyWhere(MV_PAR09,"CT2_EC07CR")
	cQuery+= u_MyWhere(MV_PAR10,"CT2_EC08CR")
	cQuery+= u_MyWhere(MV_PAR11,"CT2_EC09CR")
	cQuery+= u_MyWhere(MV_PAR12,"CT2_EC10C")
	cQuery+= u_MyWhere(MV_PAR13,"CT2_CLORCC")
	cQuery+= u_MyWhere(MV_PAR14,"CT2_OPERC")
	cQuery+= u_MyWhere(MV_PAR15,"CT2_UNORCC")
	cQuery+=" AND CT2_DATA BETWEEN '"+dtos(MV_PAR01)+"' AND '"+dtos(MV_PAR02)+"'"+cCRLF
	cQuery+=" AND SZ3.D_E_L_E_T_=''"+cCRLF
	cQuery+=" AND SZ3.Z3_CODIGO=ct2_EC10C"+cCRLF
	cQuery+=" AND Z3_COMISSI='1' "	
	cQuery+=" and not exists ("+cCRLF
	cQuery+=" select 1 from sz5010 sz5"+cCRLF
	cQuery+=" where sz5.z5_ec10 = CASE Z3_MASTER WHEN '' THEN Z3_CODIGO ELSE Z3_MASTER END "+cCRLF
	cQuery+=  " and ct2_data between sz5.z5_dtini and sz5.z5_dtfim "+cCRLF
	cQuery+=  " and Z5_VEND='"+MV_PAR03+"'  "+cCRLF
	cQuery+=  " and D_E_L_E_T_='') "+cCRLF
	
	MemoWrite("\ecoa105.sql",cQuery)
	
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.F.,.T. )
	dbSelectArea("TMP")
	While !Eof()
	
		dbSelectArea("SZ5")
		recLock("SZ5",.t.)
		SZ5->Z5_FILIAL:=xFilial("SZ5")
		SZ5->Z5_VEND  :=MV_PAR03
		SZ5->Z5_EC10  :=TMP->ACCOUNT_ID
		SZ5->Z5_DTINI :=MV_PAR01
		SZ5->Z5_DTFIM :=MV_PAR02
		SZ5->Z5_DTINCL:=dDataBase
		msUnlock()
		nQuantos++
		
		dbSelectArea("TMP")
		dbSkip()
	End
	dbSelectArea("TMP")
	dbCloseArea()
	
	dbSelectArea("SM0")
	dbskip()
End     

dbSelectArea("SM0")
dbGoTo(SM0RECNO)  

If nQuantos=0
	MSGBOX("No records were found to be included in the Commission Rules","Attention")
Else
	MSGBOX(Alltrim(Str(nQuantos,9))+" records were included in the Commission Rules","Attention")
End

	

Return

//--------------------------------------------------------------------------------------------
User Function MyWhere(cVar,cCampo)
//--------------------------------------------------------------------------------------------
	Local aSqlWhere:={}
	Local lSegParte:=.F.
	Local cWhere1:=""
	Local cWhere2:=""  
	Local cRetorno:=""
	Local lEhDifer:=.F.
	Local nK
	
	cVar:=Alltrim(cVar)
	If Empty(cVar)
		return ""
	End
	If Right(cVar,1) $ ',/|\'
		cVar:=Substr(cVar,1,Len(cVar)-1)
	End
	
	While Len(cVar)>0
		cParte:=Left(cVar,1)
		cVar:=Substr(cVar,2)
		
		If cParte $ ',/|\' 
			If lSegParte
				If !lEhDifer 
					Aadd(aSqlWhere,{.f.,cCampo+" BETWEEN '"+cWhere1+"' AND '"+cWhere2+"'"})
				Else
					Aadd(aSqlWhere,{.t.,cCampo+" NOT BETWEEN '"+cWhere1+"' AND '"+cWhere2+"'"})
				End
			Else       
				If lEhDifer
					Aadd(aSqlWhere,{.T.,cCampo+" NOT LIKE '%"+cWhere1+"%'"})
				Else
					Aadd(aSqlWhere,{.F.,cCampo+" = '"+cWhere1+"'"})
				End
			End          
			
			cWhere1  :=""
			cWhere2  :=""
			lSegParte:=.f.
			lEhDifer :=.F.
			
		ElseIf cParte $ '!'
			lEhDifer:=.t. 
		ElseIf cParte $ '>' 
			lSegParte:=.t.
		ElseIf Empty(cParte)
			loop
		else       
			If lSegParte
				cWhere2+=cParte
			Else    
				cWhere1+=cParte
			End
		end               
	End      
	
	If !Empty(cWhere1)
			If lSegParte
				If !lEhDifer
					Aadd(aSqlWhere,{.f.,cCampo+" BETWEEN '"+cWhere1+"' AND '"+cWhere2+"'"})
				Else
					Aadd(aSqlWhere,{.t.,cCampo+" NOT BETWEEN '"+cWhere1+"' AND '"+cWhere2+"'"})
				End
			Else       
				If lEhDifer
					Aadd(aSqlWhere,{.T.,cCampo+" NOT LIKE '%"+cWhere1+"%'"})
				Else
					Aadd(aSqlWhere,{.F.,cCampo+" = '"+cWhere1+"'"})
				End
			End          
    End
	//somente clausulas positivas		
    For nK:=1 to Len(aSqlWhere)
    	IF aSqlWhere[nK,1]
    		Loop
    	End
    	If Empty(cRetorno)
		    cRetorno+='AND ( '
		ELSE
			cRetorno+='OR '
		end                  
		cRetorno+=aSqlWhere[nK,2]
	Next
	If !Empty(cRetorno)
		cRetorno+=")"+Chr(13)+Chr(10)
	End

	//somente clausulas negativas
	cRetNOT:=""
    For nK:=1 to Len(aSqlWhere)
    	IF !aSqlWhere[nK,1]
    		Loop
    	End
		cRetNOT+=" AND "+aSqlWhere[nK,2]+Chr(13)+Chr(10)
	Next

Return cretorno+cRetNot

//---------------------------------------------------------------------------------------------
User Function MyPutSx1(cPerg,aPerg)
Local nI
//---------------------------------------------------------------------------------------------
	IF len(aPerg)<11
		ALERT('Parametros de SX1 incompletos')
		Return
	End     
	For nI := 1 To Len( aPerg )
       	lNovo:=.T. 
		dbSelectArea("SX1")
        dbSetOrder(1)
        IF DbSeek(cPerg+aPerg[1])
	        lNovo:=.F. 
		End
        
        If (SX1->X1_PERGUNT  == aPerg[2] .and. ;   
	        SX1->X1_TIPO    == aPerg[6] .And. ;  
	        SX1->X1_TAMANHO == aPerg[7] .And. ;
	        SX1->X1_F3	    == aPerg[10]) 
        	Loop
        End

		SX1->( RecLock( 'SX1', lNovo ) )
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := aPerg[1]
		SX1->X1_PERGUNT := aPerg[2]
		SX1->X1_PERSPA  := aPerg[3]
		SX1->X1_PERENG  := aPerg[4]
		SX1->X1_VARIAVL := aPerg[5]
		SX1->X1_TIPO    := aPerg[6]
		SX1->X1_TAMANHO := aPerg[7]
		SX1->X1_DECIMAL := aPerg[8]
		SX1->X1_GSC     := aPerg[9]
		SX1->X1_F3	    := aPerg[10]
		SX1->X1_VAR01   := aPerg[11]
		
		SX1->X1_PRESEL  := IF(len(aPerg)>=12, aPerg[12] , 0)
		SX1->X1_DEF01   := IF(len(aPerg)>=13, aPerg[13] , " ")
		SX1->X1_DEFSPA1 := IF(len(aPerg)>=14, aPerg[14] , " ")
		SX1->X1_DEFENG1 := IF(len(aPerg)>=15, aPerg[15] , " ")
		SX1->X1_DEF02   := IF(len(aPerg)>=16, aPerg[16] , " ")
		SX1->X1_DEFSPA2 := IF(len(aPerg)>=17, aPerg[17] , " ")
		SX1->X1_DEFENG2 := IF(len(aPerg)>=18, aPerg[18] , " ")
		SX1->X1_DEF03   := IF(len(aPerg)>=19, aPerg[19] , " ")
		SX1->X1_DEFSPA3 := IF(len(aPerg)>=20, aPerg[20] , " ")
		SX1->X1_DEFENG3 := IF(len(aPerg)>=21, aPerg[21] , " ")
		SX1->X1_DEF04   := IF(len(aPerg)>=22, aPerg[22] , " ")
		SX1->X1_DEFSPA4 := IF(len(aPerg)>=23, aPerg[23] , " ")
		SX1->X1_DEFENG4 := IF(len(aPerg)>=24, aPerg[24] , " ")
		SX1->X1_DEF05   := IF(len(aPerg)>=25, aPerg[25] , " ")
		SX1->X1_DEFSPA5 := IF(len(aPerg)>=26, aPerg[26] , " ")
		SX1->X1_DEFENG5 := IF(len(aPerg)>=27, aPerg[27] , " ")
		SX1->( MsUnlock() )
	Next


Return

