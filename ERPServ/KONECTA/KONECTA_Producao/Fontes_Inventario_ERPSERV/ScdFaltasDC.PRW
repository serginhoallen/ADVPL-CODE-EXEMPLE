#Include "protheus.ch"
#include "rwmake.ch"     
#include "topconn.ch"

User Function ScdFaltasDC(aParam)

Private _lJob 		:= .f.
Private _cEmp 		:= ""
Private _cFil 		:= ""

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]
EndIf

//SETANDO O AMBIENTE GPE NA EMPRESA PASSADA NO PARAMETRO DO SCHEDULE
RpcSetEnv(_cEmp, _cFil,, 'GPE' ) 
fGerX__()

Return 

Static Function fGerX__()

Local cQuery_    := ""
Local nData
Local aEventos
Local cPdFalta
Local cPDHe1   := "132"
Local cPDHe2   := "135"
Local cPDHe3   := "136"
Local cPdHe4   := "BH6"
Local cPDHe5   := "BH8"
Private aBlqBnf_ 	:= {}
Private cPathArq
Private cUpd__ 		:= ""
Private dDtaFim_ 	:= dDataBase - 1
Private dDtaIni_ 	:= dDtaFim_ - 40
Private cEventos 

Private dPerIni  := Ctod("//")
Private dPerFim  := Ctod("//")

If _cEmp == "02"
	cPathArq := "\system\integracao\retorno\Konecta_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"
ElseIf _cEmp == "03"   
	cPathArq := "\system\integracao\retorno\Comdata_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"
EndIF

fErase(cPathArq)
nHandle	:= MSFCREATE(cPathArq)
IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	ConOut(cMsg) 
	Return
EndIF

cRegistro := 'FILIAL£MATRICULA£CPF£NOME£DDD£TELEFONE£EMAIL£ENDERECO£NUMERO£COMPLEMENTO£BAIRRO£CIDADE£ESTADO£CEP£DTA ADMISSAO£COD_FUNCAO£DESC_FUNCAO£COD_TURNO£DESC_TURNO£COD_CC£DESC_CC£DIA INICIAL£QUANTIDADE FALTA£DIAS CONSECUTIVOS'
cRegistro := cRegistro+CHR(13)+CHR(10)
Fwrite(nHandle,cRegistro,Len(cRegistro))


cQuery_ := "SELECT RA_FILIAL,RA_MAT,RA_CC,RA_NOME,RA_CIC,RA_CODFUNC,RA_TNOTRAB,RA_SEQTURN,RA_ADMISSA,RA_NUMCELU,RA_DDDCELU,RA_EMAIL,RA_LOGRDSC,RA_LOGRNUM,RA_BAIRRO,RA_COMPLEM,RA_MUNICIP,RA_ESTADO,RA_CEP FROM " + RETSQLNAME("SRA") 
cQuery_ += " WHERE RA_SITFOLH <> 'D' "
cQuery_ += " AND RA_CATFUNC = 'M' "
cQuery_ += " AND D_E_L_E_T_ <> '*' "
cQuery_ += " ORDER BY RA_FILIAL,RA_MAT "

cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf
dDFim_ := dDtaFim_
dDIni_ := dDtaIni_
	
TCQUERY cQuery_ NEW ALIAS "ARQTRB" 

cFilAntX_ := "@!#"
DbSelectArea("SRA")
DbSetOrder(1)

DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 
	
	aEventos := {}

	cFilFunc := ARQTRB->RA_FILIAL
	cMatFunc := ARQTRB->RA_MAT 
    cCcFunc  := ARQTRB->RA_CC
	cTurno   := ARQTRB->RA_TNOTRAB
	cSeque   := ARQTRB->RA_SEQTURN
	dAdmissa := Stod(ARQTRB->RA_ADMISSA)

	If cFilAntX_ <> ARQTRB->RA_FILIAL 

		IF ( Empty( dPerIni ) .or. Empty( dPerFim ) )
			lContinua := PerAponta( @dPerIni , @dPerFim , dDatabase , NIL , cFilFunc )
		EndIF

		cFilAntX_ := ARQTRB->RA_FILIAL 
		cPdFalta := Posicione("SP9",2,xFilial("SP9",cFilfunc)+"010A","P9_CODIGO")
		cPdDsr   := Posicione("SP9",2,xFilial("SP9",cFilfunc)+"002A","P9_CODIGO")
    	cEventos := "('"+cPdFalta+"','"+cPdDsr+"','132','135','136','BH6','BH7','BH8')"
	EndIf 

	fBuscaEventos(cFilFunc,cMatFunc,@aEventos)

    // Verifica se o funcionário tem falta no intervalo do periodo 
	aSort(aEventos,,,{ |x,y| x[2] < y[2] })
	If Ascan(aEventos, { |x| x[1] == cPdFalta }) > 0

		aTabCalend := {}
		aTabPadrao := {}
		aExceper   := {}
		aTurnos    := {}
		DbSelectArea("SRA")
		DbSeek(cFilFunc+cMatfunc)

        If dAdmissa > dDtaIni_ 
           dDIni_ := dAdmissa
		Else 
		   dDIni_ := dDtaIni_
		EndIf    


		lCriou := CriaCalend(dDIni_	,; //Periodo Inicial
							dDFim_	,; //Periodo Final (Com um Dia a Mais para a Obtencao da Proxima Sequencia)
							cTurno	,; //Turno de Trabalho
							cSeque	,; //Sequencia de Turno
							@aTabPadrao	,; //Tabela de Horario Padrao
							@aTabCalend	,; //Calendario de Marcacoes
							cFilFunc	,; //Filial do Funcionario
							cMatFunc	,; //Matricula do Funcionario
							cCCFunc ; //Se executa a funcao se sincronismo do calendario
						)
		nDFalta := nDFalCo := 0
		
		dUltDia := dDFim_

		For nData := dDFim_ to dDIni_ Step -1

			// Verifica se teve falta no dia, se sim, soma quantidade
			If  Ascan(aEventos,{ |x| x[1] == cPdFalta .and. x[2] = nData }) > 0 
			    nDFalta ++
                dUltDia := nData
			else
                // Se nao for Falta no dia, Verifica se é DSR 
				If  Ascan(aEventos,{ |x| x[1] == cPdDsr .and. x[2] = nData }) > 0
					// Se nao for dia trabalhado na Tabela, verifica se teve Hora Extra
					If Ascan(aEventos,{ |x| ( x[1] = cPdHe1 .or. x[1] = cPdHe2 .or. x[1] = cPdHe3 .or. x[1] = cPdHe4 .or. x[1] = cPdHe5 ) .and. x[2] = nData }) > 0 
						dUltDia := nData +1
						Exit
       				EndIF
				ElseIf ( nPosCal := Ascan(aTabCalend,{ |x| x[1] == nData .and. x[4] = '1E'}) ) > 0
					cTipoDia := aTabcalend[nPosCal,6]
					If (!cTipoDia $ "D*C*F*N" ) .or. (cTipoDia = "N" .and. aTabCalend[nPoscal,25] $"A*F")
						Exit 
					Else 
						// Se nao for dia trabalhado na Tabela, verifica se teve Hora Extra
						If Ascan(aEventos,{ |x| ( x[1] = cPdHe1 .or. x[1] = cPdHe2 .or. x[1] = cPdHe3 .or. x[1] = cPdHe4 .or. x[1] = cPdHe5 ) .and. x[2] = nData }) > 0 
							dUltDia := nData +1
							Exit
						EndIF
					EndIF 
                EndIf
			EndIf 	
				
		Next 

        nDFalCo :=  dDFim_ - dULtDia +1
		If nDfalta > 0
			cEnd := UPPER(ALLTRIM(ARQTRB->RA_LOGRDSC))
			cEnd := StrTran(cEnd,"Ã","A")
			cEnd := StrTran(cEnd,"Â","A")
			cEnd := StrTran(cEnd,"Á","A")
			cEnd := StrTran(cEnd,"À","A")
			cEnd := StrTran(cEnd,"Ç","C")
			cEnd := StrTran(cEnd,"Í","I")
			cEnd := StrTran(cEnd,"Ô","O")
			cEnd := StrTran(cEnd,"Ú","U")
			cEnd := StrTran(cEnd,"É","E")
			cEnd := StrTran(cEnd,"Ê","E")
			cEnd := StrTran(cEnd,"£","")

			cCid := UPPER(ALLTRIM(ARQTRB->RA_MUNICIP))
			cCid := StrTran(cCid,"Ã","A")
			cCid := StrTran(cCid,"Â","A")
			cCid := StrTran(cCid,"Á","A")
			cCid := StrTran(cCid,"À","A")
			cCid := StrTran(cCid,"Ç","C")
			cCid := StrTran(cCid,"Í","I")
			cCid := StrTran(cCid,"Ô","O")
			cCid := StrTran(cCid,"Ú","U")
			cCid := StrTran(cCid,"É","E")
			cCid := StrTran(cCid,"Ê","E")
			cCid := StrTran(cCid,"£","")

			sUltDia := Dtos(dUltDia)
			sUltDia := Substr(sUltDia,7,2)+"/"+Substr(sUltDia,5,2)+"/"+Substr(sUltDia,1,4)

			If nDFalCo >= 7
				aADd(aBlqBnf_,{ARQTRB->RA_FILIAL,ARQTRB->RA_MAT,ARQTRB->RA_CIC,ARQTRB->RA_NOME,nDFalta,nDFalCo})
			EndIf

				cRegistro := ARQTRB->RA_FILIAL+"£"+;
							ARQTRB->RA_MAT+"£"+;
							ARQTRB->RA_CIC+"£"+;
							ALLTRIM(ARQTRB->RA_NOME)+"£"+;
							ALLTRIM(ARQTRB->RA_DDDCELU)+"£"+;
							ALLTRIM(ARQTRB->RA_NUMCELU)+"£"+;
							ALLTRIM(ARQTRB->RA_EMAIL)+"£"+;
							cEnd+"£"+;
							ALLTRIM(ARQTRB->RA_LOGRNUM)+"£"+;
							StrTran(ALLTRIM(ARQTRB->RA_COMPLEM),"£","")+"£"+;
							StrTran(ALLTRIM(ARQTRB->RA_BAIRRO),"£","")+"£"+;
							cCid+"£"+;
							StrTran(ARQTRB->RA_ESTADO,"£","")+"£"+;
							ARQTRB->RA_CEP+"£"+;
							Substr(ARQTRB->RA_ADMISSA,7,2)+"/"+Substr(ARQTRB->RA_ADMISSA,5,2)+"/"+Substr(ARQTRB->RA_ADMISSA,1,4)+"£"+;
							ARQTRB->RA_CODFUNC+"£"+;
							ALLTRIM(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ))+"£"+;
							ARQTRB->RA_TNOTRAB+"£"+;
							ALLTRIM(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + ARQTRB->RA_TNOTRAB ))+"£"+;
							ALLTRIM(ARQTRB->RA_CC)+"£"+;
							ALLTRIM(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ))+"£"+;
							sUltDia+"£"+;
							Str(nDFalta,3)+"£"+;
							Str(nDFalCo,3)

				cRegistro := cRegistro+CHR(13)+CHR(10)

				Fwrite(nHandle,cRegistro,Len(cRegistro))
			
			EndIf 			 

		EndIf 

    DbSelectArea("ARQTRB")
	DbSkip()

ENDDO	

If Select("ARQTRB") >0 //FECHA O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

	
Fclose(nHandle)
Conout("Fim da execução as: " + Time())
ConOut("Arquivo Gerado no Diretorio: " + cPathArq)


Return


Static Function fBuscaEventos(cFilFunc,cMatFunc,aEventos)

cQuery_ := " SELECT PC_PD ,PC_DATA FROM "+RetSqlName("SPC")
cQuery_ += " WHERE PC_FILIAL = '"+cFilFunc+"' and PC_MAT = '"+cMatFunc+"' "
cQuery_ += " AND PC_DATA >= '" + Dtos(dDtaIni_) + "' " 
cQuery_ += " AND PC_DATA <= '" + Dtos(dDtaFim_) + "' " 
cQuery_ += " AND PC_PD IN"+cEventos 
cQuery_ += " AND PC_ABONO = '' "
cQuery_ += " AND D_E_L_E_T_ = ' '  "

cQuery_ := CHANGEQUERY(cQuery_) 
	           
If Select("SPCNEW") > 0
   SPCNew->(DbCloseArea())
EndIF                    	
	   
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery_),"SPCNEW",.T.,.T.)

While !Eof()

    aAdd(aEventos,{SPCNEW->PC_PD,Stod(SPCNEW->PC_DATA)})
	SPCNEW->(DbSkip())
	
End

cQuery  := " SELECT PH_PD,PH_DATA FROM "+RetSqlName("SPH")
cQuery  += " WHERE PH_FILIAL = '"+cFilFunc+"' "
cQuery  += " AND PH_MAT = '"+cMatFunc+"' "
cQuery  += " AND PH_PD IN"+cEventos
cQuery  += " AND PH_ABONO = '' "
cQuery  += " AND PH_DATA >= '"+ Dtos(dDtaIni_) +"' AND PH_DATA <= '"+Dtos(dDtaFim_)+"' "
cQuery  += " AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("SPHNEW") > 0
	SPHNEW->(DBCloseArea())
EndIf 

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), "SPHNEW", .F., .T. ) 

DBSelectArea("SPHNEW")
DbGotop()
While !eOF()

	If Ascan(aEventos,{ |x| x[2] == Stod(SPHNEW->PH_DATA)}) == 0
		aAdd(aEventos,{SPHNEW->PH_PD,Stod(SPHNEW->PH_DATA)})
	EndIf

	SPHNEW->(DbSkip())

EndDo 

RETURN

Static Function AjustaSx1(_aPerg) 
Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()

_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF
	
NEXT

RETURN

User Function fOpenArq()


	Local cSvAlias		:= Alias()
	Local cNewPathArq 
    Local Ret

	Default nOpcASO := 0
	
	cTipo	:= "Arquivo XML |*.XML|"
	cDescArq:= "SELECIONE O ARQUIVO *.xml"	  

	cNewPathArq	:= cGetFile( cTipo , cDescArq, , , , nOR(GETF_MULTISELECT, GETF_NETWORKDRIVE, GETF_LOCALHARD) )
	If !Empty( cNewPathArq )
		If Len( cNewPathArq ) > 75
			MsgAlert( "O endereco completo do local onde está o ultrapassou o limite") // "O endereco completo do local onde está o arquivo do Word excedeu o limite de 75 caracteres!"
			Return
		Else
			Aviso( "Arquivo selecionado|" , cNewPathArq , { "OK" } )
		EndIf
	Else
		Return (.t.)
	EndIf

	// Limpa o parametro para a Carga do Novo Arquivo
	Mv_par05 := cNewPathArq
    Ret  := cNewPathArq

	dbSelectArea( cSvAlias )

Return(Ret)

Static Function fContaFun(_cFilDe,_cFilAte,_cMatDe,_cMatAte)
local cQuery
local nCont := 0

cQuery := "SELECT COUNT(*) AS CONT FROM "+RetSqlName("SRA")
cQUery += " WHERE RA_FILIAL >= '"+_cFilDe+"' AND RA_FILIAL <='"+_cFilAte+"' "
cQUery += " AND RA_MAT >= '"+_cMatDe+"' AND RA_MAT <='"+_cMatAte+"' "
cQuery += " AND RA_CATFUNC = 'M' "
cQuery += " AND RA_DEMISSA = ' ' AND D_E_L_E_T_ <> '*' "

ChangeQuery(cQuery)

If Select("SRACOUNT") > 0
   SRACOUNT->(dbCloseArea())
ENDIF

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"SRACOUNT",.T.,.T.)

dbSelectArea("SRACOUNT")
nCont := SRACOUNT->CONT

RETURN(nCont)

*------------------------------------------*
//AJUSTANDO ARQUIVOS APOS GERACAO/GRAVACAO//
*------------------------------------------*
Static Function fAjusArq_()

Local cPath__ := "\system\integracao\retorno\Konecta_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"
Local cBckp__ := "\system\integracao\backup\Konecta_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"

//Local cPath__ := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\retorno\remessa_gestao2_"+dtos(Date())+"_001.TXT"
//Local cBckp__ := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\backup\remessa_gestao2_"+dtos(Date())+"_001.TXT"
                                                                                         
	__CopyFile(cPathArq,cBckp__)
	fRename(cPathArq,cPath__) 

Return
