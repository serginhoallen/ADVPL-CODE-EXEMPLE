
#Include "PROTHEUS.CH"
#Include "TOPCONN.CH"
#Include "Totvs.ch"
#include "fileio.ch"

USER Function ECOR001()
PRIVATE aCabec := {}
PRIVATE aDados := {}
PRIVATE cPerg 	 := "ECOR001"



If cPerg == "ECOR001"
	If !SX1->( dbSeek( cPerg ) )
		//---------------------------------------MV_PAR01--------------------------------------------------
		aHelpPor := {"Contrato Inicial"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"01","Contrato de:"," "," ","mv_ch1","C",15,0,0,"G","","","","S","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		//---------------------------------------MV_PAR02--------------------------------------------------
		aHelpPor := {"Contrato Final"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"02","Contrato ate:"," "," ","mv_ch2","C",15,0,0,"G","","","","S","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
	   	//---------------------------------------MV_PAR03--------------------------------------------------
		aHelpPor := {"Revisao Inicial"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"03","Revisao de:"," "," ","mv_ch3","C",3,0,0,"G","","","","S","MV_PAR03","","","","   ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		//---------------------------------------MV_PAR04--------------------------------------------------
		aHelpPor := {"Revisao Final"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"04","Revisao ate:"," "," ","mv_ch4","C",3,0,0,"G","","","","S","mv_par04","","","","ZZZ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		
	    //---------------------------------------MV_PAR05--------------------------------------------------
		aHelpPor := {"Competencia Inicial (Ex.: 01/1999)"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"05","Compet. de:"," "," ","mv_ch5","C",7,0,0,"G","","","","S","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
		
		//---------------------------------------MV_PAR06--------------------------------------------------
		aHelpPor := {"Competencia Final (Ex.: 01/1999)"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"06","Compet ate:"," "," ","mv_ch6","C",7,0,0,"G","","","","S","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	

	
	    //---------------------------------------MV_PAR07--------------------------------------------------
		aHelpPor := {"Tipo Receita/Despesa?"}
		aHelpEng := {""}
		aHelpSpa := {""}
		
		PutSX1(cPerg,"07","Receita/Despesa:"," "," ","mv_ch7","N",1,0,1,"C","","","","S","mv_par07","Receita","Receita","Receita","","Despesa","Despesa","Despesa","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	

	
	EndIf
EndIf

Pergunte(cPerg,.T.)

Processa( {|| gerarel() },"Gerando Medicoes por Copetencia" )
geraXLS()
           

return


static function gerarel()

cQuery:=" "
cQuery := " SELECT "  

cQuery += " CN9_NUMERO, "
cQuery += " CN9_REVISA, "
IF MV_PAR07==1
	cQuery += " (CNA_CLIENT) CNA_CLIFOR, "
	cQuery += " (A1_NOME)    CNA_NOME  , "
ELSE
	cQuery += " (CNA_FORNEC) CNA_CLIFOR, "
	cQuery += " (A2_NOME)    CNA_NOME  , "
ENDIF
cQuery += " CNF_PRUMED, "
cQuery += " CNF_DTVENC, "
cQuery += " CN9_DTINIC, "
cQuery += " CN9_DTFIM,  "
cQuery += " CNF_COMPET, "
cQuery += " CNF_VLPREV, "
cQuery += " CNF_VLREAL, "
cQuery += " CNF_SALDO   "

cQuery += " FROM CN9010 CN9 "

cQuery += " INNER JOIN CNA010 CNA ON (CNA.CNA_CONTRA=CN9.CN9_NUMERO AND CNA.CNA_REVISA=CN9.CN9_REVISA "
cQuery += " 						  AND CNA.CNA_FILIAL=CN9.CN9_FILIAL AND CNA.D_E_L_E_T_<>'*') "     
						  
cQuery += " INNER JOIN CNF010 CNF ON (CNA.CNA_CONTRA=CNF.CNF_CONTRA AND CNA.CNA_REVISA=CNF.CNF_REVISA "
cQuery += " 						  AND CNA.CNA_FILIAL=CNF.CNF_FILIAL AND CNA.CNA_CRONOG=CNF.CNF_NUMERO " 
cQuery += " 						  AND CNF.D_E_L_E_T_<>'*')  "


IF MV_PAR07==1
	cQuery += " INNER JOIN SA1010 SA1 ON (CNA.CNA_CLIENT=SA1.A1_COD "
    cQuery += " 						  AND CNA.CNA_LOJACL=SA1.A1_LOJA AND SA1.D_E_L_E_T_<>'*') "

ELSE
	cQuery += " INNER JOIN SA2010 SA2 ON (CNA.CNA_FORNEC=SA2.A2_COD "
    cQuery += " 						  AND CNA.CNA_LJFORN=SA2.A2_LOJA AND SA2.D_E_L_E_T_<>'*') "
ENDIF

						  
cQuery += " WHERE "

cQuery += "     CN9.CN9_NUMERO BETWEEN '"+(MV_PAR01)+"' AND '"+(MV_PAR02)+"' 
cQuery += " AND	CN9.CN9_REVISA BETWEEN '"+(MV_PAR03)+"' AND '"+(MV_PAR04)+"' 
cQuery += " AND CN9.CN9_FILIAL = '"+xFilial("CN9")+"'" 
cQuery += " AND SUBSTRING(CNF.CNF_COMPET,1,2) BETWEEN '"+(SUBSTR(MV_PAR05,1,2))+"' AND '"+(SUBSTR(MV_PAR06,1,2))+"'
cQuery += " AND SUBSTRING(CNF.CNF_COMPET,4,4) BETWEEN '"+(SUBSTR(MV_PAR05,4,4))+"' AND '"+(SUBSTR(MV_PAR06,4,4))+"'					  
cQuery += " AND CN9.CN9_SITUAC ='05' "
cQuery += " AND CN9.D_E_L_E_T_<>'*' " 

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry( ,, cQuery ),"TMPCN9",.F.,.T.)


If !ApOleClient("MSExcel")
  MsgAlert("Microsoft Excel não instalado!")
  Return 
EndIf



aadd(aCabec,"Contrato")
aadd(aCabec,"Revisao")
IF MV_PAR07==1
	aadd(aCabec,"Cod. Cliente")
	aadd(aCabec,"Nome")
ELSE
	aadd(aCabec,"Cod. Fornecedor")
	aadd(aCabec,"Nome")
ENDIF
aadd(aCabec,"Dt. Ini. Contrato")
aadd(aCabec,"Dt. Fim Contrato")
aadd(aCabec," Prev. Medicao")
aadd(aCabec,"Venc. Medicao")
aadd(aCabec,"Compet.")
aadd(aCabec,"Vlr. Previsto")
aadd(aCabec,"Vlr. Realizado")
aadd(aCabec,"Saldo")



ProcRegua(TMPCN9->(RECCOUNT()))
dbGoTop()
While !TMPCN9->(Eof())
       
	   IncProc("Montando Medicoes do contrato: "+TMPCN9->CN9_NUMERO)
       AAdd(aDados, {TMPCN9->CN9_NUMERO,;
       				 TMPCN9->CN9_REVISA,;
       				 TMPCN9->CNA_CLIFOR,;
       	 		     TMPCN9->CNA_NOME,;
       	 		     SUBSTR(TMPCN9->CN9_DTINIC,7,2)+"/"+SUBSTR(TMPCN9->CN9_DTINIC,5,2)+"/"+SUBSTR(TMPCN9->CN9_DTINIC,1,4),;
                     SUBSTR(TMPCN9->CN9_DTFIM,7,2)+"/"+SUBSTR(TMPCN9->CN9_DTFIM,5,2)+"/"+SUBSTR(TMPCN9->CN9_DTFIM,1,4),;
       	 		     SUBSTR(TMPCN9->CNF_PRUMED,7,2)+"/"+SUBSTR(TMPCN9->CNF_PRUMED,5,2)+"/"+SUBSTR(TMPCN9->CNF_PRUMED,1,4),;
       	 		     SUBSTR(TMPCN9->CNF_DTVENC,7,2)+"/"+SUBSTR(TMPCN9->CNF_DTVENC,5,2)+"/"+SUBSTR(TMPCN9->CNF_DTVENC,1,4),;
                     TMPCN9->CNF_COMPET,;
                     TRANSFORM(TMPCN9->CNF_VLPREV, '@E 999,999,999,999,999.99'),;
                     TRANSFORM(TMPCN9->CNF_VLREAL, '@E 999,999,999,999,999.99'),;
                     TRANSFORM(TMPCN9->CNF_SALDO,  '@E 999,999,999,999,999.99')})

TMPCN9->(dbSkip())

End




TMPCN9->(dbCloseArea())



return

static function geraXLS()


If !ApOleClient("MSExcel")
	MsgAlert("Microsoft Excel não instalado!")
	Return
EndIf



MsgRun("Aguarde.....", "Exportando os Registros para o Excel",{||DlgToExcel({ {"ARRAY", "Medicoes por Copetencia", aCabec, aDados}  })})

return
