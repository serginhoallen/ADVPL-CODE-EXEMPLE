/*/

Autor	  : Diego Folchini de Oliveira
-----------------------------------------------------------------------------
Data      : 23/04/2012
-----------------------------------------------------------------------------
Descricao : Geração de Arquivo Generica
-----------------------------------------------------------------------------
Partida   : Menu de Usuario

/*/

#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "vkey.ch"

**********************
USER Function MAE035()
**********************
       
  cPerg := Padr("MAE035",10,"")
  aSx1  := {}
  
  Aadd(aSx1,{"GRUPO","ORDEM","PERGUNT"                       ,"VARIAVL","TIPO","TAMANHO","DECIMAL","GSC","VALID"      ,"VAR01"   ,"F3"  ,"DEF01" ,"DEF02" ,"DEF03"  ,"DEF04"  ,"DEF05"   ,"HELP"      })
  Aadd(aSx1,{cPerg  ,"01"   ,"Local de Gravacao............?","mv_ch1" ,"C"   ,30       ,0        ,"G"  ,"NaoVazio"   ,"mv_par01",""    ,""      ,""      ,""       ,""       ,""        ,""          })
  Aadd(aSx1,{cPerg  ,"02"   ,"Filial De....................?","mv_ch2" ,"C"   ,02       ,0        ,"G"  ,""           ,"mv_par02","XM0" ,""      ,""      ,""       ,""       ,""        ,".RHFILDE." })
  Aadd(aSx1,{cPerg  ,"03"   ,"Filial Ate...................?","mv_ch3" ,"C"   ,02       ,0        ,"G"  ,"NaoVazio"   ,"mv_par03","XM0" ,""      ,""      ,""       ,""       ,""        ,".RHFILAT." })
  Aadd(aSx1,{cPerg  ,"04"   ,"Data De......................?","mv_ch4" ,"D"   ,08       ,0        ,"G"  ,""           ,"mv_par04",""    ,""      ,""      ,""       ,""       ,""        ,""          })
  Aadd(aSx1,{cPerg  ,"05"   ,"Data Ate.....................?","mv_ch5" ,"D"   ,08       ,0        ,"G"  ,"NaoVazio"   ,"mv_par05",""    ,""      ,""      ,""       ,""       ,""        ,""          })
  Aadd(aSx1,{cPerg  ,"06"   ,"Conta De.....................?","mv_ch6" ,"C"   ,20       ,0        ,"G"  ,""           ,"mv_par06","CT1" ,""      ,""      ,""       ,""       ,""        ,""          })
  Aadd(aSx1,{cPerg  ,"07"   ,"Conta Ate....................?","mv_ch7" ,"C"   ,20       ,0        ,"G"  ,"NaoVazio"   ,"mv_par07","CT1" ,""      ,""      ,""       ,""       ,""        ,""          })
  fCriaSx1()
    
  If !Pergunte(cPerg,.T.)
     Return
  Endif   
                           
  cPath := Alltrim(mv_par01) 
  cPath := If(Right(cPath,1) == "\",cPath,cPath+"\")
  
  If ! ":" $ cPath
     MsgStop("Caminho Inválido !!!")
     Return
  Endif

  
  
  Processa({|| fmae035()  , "Aguarde a geracão do Arquivo de Movimentos...  [Proc 1/2]"})
  

Return                 

********************************
Static Function fmae035()
********************************
LOCAL cRaca    := ""  
Local cCodFunc := "" 
Local cDescFunc:= "" 
 
   nArqTxt := MsFCreate(UPPER(cPath+Alltrim("Razao_contabil.CSV")))
  
   If nArqTxt == -1
      MsgStop("Erro na criação do arquivo "+Alltrim(mv_par01)+" : " + Alltrim(Str(fError())))
      Return
   EndIF

   ProcRegua(SRA->(RecCount()))
   
   //CABECALHO                            
	     
	     cDetArq := "Empresa"                                                             +";"
         cDetArq += "Data"                                                                +";"
         cDetArq += "Conta Debito"                                                        +";"
         cDetArq += "Conta Credito"                                                       +";"   // Nome Beneficiario   
         cDetArq += "Tipo"                                                                +";"       
         cDetArq += "Natureza"                                                            +";"                                              
         cDetArq += "Historico"                                                           +";"
  	     cDetArq += "Valor Debito"                                                        +";"                                              
   	     cDetArq += "Valor Credito"                                                       +";"                                                	     
  	     cDetArq += "Tipo Lanc"                                                           +";"                                                	     
  	     cDetArq += "Documento"                                                           +";"                                                	       	     
   	     cDetArq += "Lote"                                                                +";"                                                	     
  	     cDetArq += "LP"                                                                  +";"                                                	       	     
  	     cDetArq += "Classe Debito"                                                       +";"                                                	       	     
   	     cDetArq += "Classe Credito"                                                      +";"                                                	       	     
   	     cDetArq += "Centro Credito"                                                      +";"                                                	       	        	     
   	     cDetArq += "Centro Debito"                                                       +";"                                                	       	        	        	     
  	     cDetArq += "Item Credito"                                                        +";"                                                	     
  	     cDetArq += "Item Debito"                                                         +";"                                                	       	     
  	     cDetArq += "Sub-Lote"                                                            +";"                                                	     
  	     cDetArq += "Filial"                                                              +";"                                                	     
	                                                
    cquery := "     SELECT "
	cquery := cquery + " 'VSL' AS empr, "
	cquery := cquery + " SUBSTRING(CT2_DATA,7,2)+'/'+SUBSTRING(CT2_DATA,5,2)+'/'+SUBSTRING(CT2_DATA,1,4) DATA_MOVIMENTO, "
	cquery := cquery + " CT2_DEBITO AS CONTA_DEBITO, "
	cquery := cquery + " CT2_CREDIT AS CONTA_CREDIT, "
	cquery := cquery + " CASE CT1_NORMAL WHEN 1 THEN 'DEV' ELSE 'CRED' END TIPO, "
	cquery := cquery + " CASE SUBSTRING(CT2_DEBITO,1,1) WHEN '1' THEN 'ATIVO' WHEN '2' THEN 'PASSIVO' WHEN '3' THEN 'RECEITA' WHEN '4' THEN 'DESPESA' END NAT, "
	cquery := cquery + " dbo.FN_JUNTA_HIST_CT22(CT2_FILIAL,CT2.CT2_DATA,CT2.CT2_LOTE,CT2.CT2_SBLOTE,CT2.CT2_DOC,CT2.CT2_SEQLAN,'"+cempant+"') HIST, "
	cquery := cquery + " CT2_VALOR AS DEBITO, "
	cquery := cquery + " 0 AS CREDITO, "
	cquery := cquery + " 'DB' AS LCTO, "
	cquery := cquery + " CT2_DOC, " 
	cquery := cquery + " CT2_LOTE, "
	cquery := cquery + " CT2_LP, "
	cquery := cquery + " CT2_CLVLDB, "
	cquery := cquery + " CT2_CLVLCR, "
	cquery := cquery + " CT2_CCC, "
	cquery := cquery + " CT2_CCD, "
	cquery := cquery + " CT2_ITEMC, "
	cquery := cquery + " CT2_ITEMD, "
	cquery := cquery + " CT2_SBLOTE, "
	cquery := cquery + " CT2_FILIAL  "
	cquery := cquery + " FROM " + RetSQLName("CT2")+ " CT2, CT1010 CT1 "
	cquery := cquery + " WHERE CT2_DEBITO = CT1_CONTA AND "
	cquery := cquery + " CT2.D_E_L_E_T_= ' ' AND CT1.D_E_L_E_T_=' ' AND CT2_DC IN ('1','3') AND CT2_TPSALD = '1' "
	IF MV_PAR06 <> ' '  .and. MV_PAR07 <> ' '
		cquery := cquery + " AND (CT2_DEBITO >= '"+mv_par06+"' and CT2_DEBITO <=  '"+mv_par07+"') "
	Endif
	IF MV_PAR04 <> ctod('  /  /  ')  .and. MV_PAR05 <> ctod('  /  /  ')
		cquery := cquery + " AND CT2_DATA >= '" + Dtos(MV_PAR04) + "' AND CT2_DATA <= '" + Dtos(MV_PAR05) + "' "
	Endif
	IF MV_PAR02 <> ' '  .and. MV_PAR03 <> ' '
		cquery := cquery + " AND CT2_FILIAL >= '" +MV_PAR02+ "' AND CT2_FILIAL <= '" +MV_PAR03+ "' "
	Endif
	cquery := cquery + " UNION ALL
	cquery := cquery + " SELECT "
	cquery := cquery + " 'VSL' AS empr, "
	cquery := cquery + " SUBSTRING(CT2_DATA,7,2)+'/'+SUBSTRING(CT2_DATA,5,2)+'/'+SUBSTRING(CT2_DATA,1,4) DATA_MOVIMENTO, "
	cquery := cquery + " CT2_DEBITO AS CONTA_DEBITO, "
	cquery := cquery + " CT2_CREDIT AS CONTA_CREDITO, "
	cquery := cquery + " CASE CT1_NORMAL WHEN 1 THEN 'DEV' ELSE 'CRED' END TIPO, "
	cquery := cquery + " CASE SUBSTRING(CT2_CREDIT,1,1) WHEN '1' THEN 'ATIVO' WHEN '2' THEN 'PASSIVO' WHEN '3' THEN 'RECEITA' WHEN '4' THEN 'DESPESA' END NAT, "
	cquery := cquery + " dbo.FN_JUNTA_HIST_CT22(CT2_FILIAL,CT2.CT2_DATA,CT2.CT2_LOTE,CT2.CT2_SBLOTE,CT2.CT2_DOC,CT2.CT2_SEQLAN,'"+cempant+"') HIST, "
	cquery := cquery + " 0 AS DEBITO, "
	cquery := cquery + " CT2_VALOR AS CREDITO, "
	cquery := cquery + " 'CR' AS LCTO, "
	cquery := cquery + " CT2_DOC, "
	cquery := cquery + " CT2_LOTE, "
	cquery := cquery + " CT2_LP, "
	cquery := cquery + " CT2_CLVLDB, "
	cquery := cquery + " CT2_CLVLCR, "
	cquery := cquery + " CT2_CCC, "
	cquery := cquery + " CT2_CCD, "
	cquery := cquery + " CT2_ITEMC, "
	cquery := cquery + " CT2_ITEMD, "
	cquery := cquery + " CT2_SBLOTE, "
	cquery := cquery + " CT2_FILIAL "
	cquery := cquery + " FROM " + RetSQLName("CT2")+ " CT2, CT1010 CT1 "
	cquery := cquery + " WHERE CT2_CREDIT = CT1_CONTA AND "
	cquery := cquery + " CT2.D_E_L_E_T_= ' ' AND CT1.D_E_L_E_T_=' ' AND CT2_DC IN ('2','3') AND CT2_TPSALD = '1' "

	IF MV_PAR06 <> ' '  .and. MV_PAR07 <> ' '
		cquery := cquery + " AND (CT2_CREDIT >= '"+mv_par06+"' and CT2_CREDIT <=  '"+mv_par07+"') "
	Endif
	IF MV_PAR04 <> ctod('  /  /  ')  .and. MV_PAR05 <> ctod('  /  /  ')
		cquery := cquery + " AND CT2_DATA >= '" + Dtos(MV_PAR04) + "' AND CT2_DATA <= '" + Dtos(MV_PAR05) + "' "
	Endif
	IF MV_PAR02 <> ' '  .and. MV_PAR03 <> ' '
		cquery := cquery + " AND CT2_FILIAL >= '" +MV_PAR02+ "' AND CT2_FILIAL <= '" +MV_PAR03+ "' "
	Endif
	cquery := cquery + " ORDER BY DATA_MOVIMENTO "
     
	//	cQuery := ChangeQuery(cQuery)

	If Select("MAE035") <> 0
		dbSelectarea("MAE035")
		dbCloseArea("MAE035")
	End

	//TCQuery Abre uma workarea com o resultado da query
	TCQUERY cQuery ALIAS MAE035 NEW

	dbSelectarea("MAE035")
	dbGoTop()
	//If MAE0211->(eof())
	 //	MsgBox("Não há registros para selecionar!","Atencao","INFO")
		//Return 
	//Else         
         
   fWrite(nArqTxt,cDetArq+Chr(13)+Chr(10)) 
   dbSelectarea("MAE035")
   dbGoTop()	     
   While MAE035->(!Eof())
    
	     If cempant = "01"
	     	cDetArq := PadR("MAE",03,"")                                         +";"
		 ElseIf cempant = "02"                                                              
 		     	cDetArq := PadR("VSL",03,"")                                         +";"
 		     ElseIf cempant = "03"                                                               
 		     	cDetArq := PadR("NTL",03,"")                                         +";"                                       
	     EndIf 		     	
         cDetArq += PadR(MAE035->DATA_MOVIMENTO,10,"")                               +";"                                              
	     cDetArq += PadR(MAE035->CONTA_DEBITO,20,"")                                 +";"
	     cDetArq += PadR(MAE035->CONTA_CREDITO,20,"")                                +";"	     
         cDetArq += PadR(MAE035->TIPO,3,"")                                          +";"
         cDetArq += PadR(MAE035->NAT,10,"")                                          +";"
         cDetArq += PadR(MAE035->HIST,200,"")                                        +";"
  	     cDetArq += TRANSFORM(MAE035->DEBITO,"@E 999,999,999.99")                    +";"
  	     cDetArq += TRANSFORM(MAE035->CREDITO,"@E 999,999,999.99")                   +";"  	     
         cDetArq += PadR(MAE035->LCTO,02,"")                                         +";"
         cDetArq += PadR(MAE035->CT2_DOC,06,"")                                      +";"
         cDetArq += PadR(MAE035->CT2_LOTE,06,"")                                     +";"
         cDetArq += PadR(MAE035->CT2_LP,03,"")                                       +";"
         cDetArq += PadR(MAE035->CT2_CLVLDB,09,"")                                   +";"
         cDetArq += PadR(MAE035->CT2_CLVLCR,09,"")                                   +";"                                    
         cDetArq += PadR(MAE035->CT2_CCC,09,"")                                      +";"                                    
         cDetArq += PadR(MAE035->CT2_CCD,09,"")                                      +";"                                                      
         cDetArq += PadR(MAE035->CT2_ITEMC,09,"")                                    +";"                                             
         cDetArq += PadR(MAE035->CT2_ITEMD,09,"")                                    +";"                                             
         cDetArq += PadR(MAE035->CT2_SBLOTE,03,"")                                   +";"                                                               
         cDetArq += PadR(MAE035->CT2_FILIAL,2,"")                                    +";"
  	     
	     fWrite(nArqTxt,cDetArq+Chr(13)+Chr(10))

                
         MAE035->(DbSkip())         
   End

   FClose(nArqTxt)

Return             



*********************************
Static Function fGravaData(dData)
*********************************

  cData := GravaData(dData,.F.,5)
  cRet  := Subs(cData,1,2)+"."+Subs(cData,3,2)+"."+Subs(cData,5,4)
Return(cRet)

**************************
Static Function fCriaSx1()
**************************
 
 SX1->(DbSetOrder(1))

 If SX1->(!DbSeek(cPerg+aSx1[Len(aSx1),2]))
	SX1->(DbSeek(cPerg))
	While SX1->(!Eof()) .And. Alltrim(SX1->X1_GRUPO) == Alltrim(cPerg)
		  SX1->(Reclock("SX1",.F.,.F.))
		  SX1->(DbDelete())
		  SX1->(MsunLock())
		  SX1->(DbSkip())
	End
	For X1:=2 To Len(aSX1)
		SX1->(RecLock("SX1",.T.))
		For Z:=1 To Len(aSX1[1])
		    cCampo := "X1_"+aSX1[1,Z]
			SX1->(FieldPut(FieldPos(cCampo),aSx1[X1,Z]))
		Next
		SX1->(MsunLock())
	Next
 Endif
