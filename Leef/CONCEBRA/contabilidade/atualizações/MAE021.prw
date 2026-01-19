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
USER Function MAE021()
**********************
       
  cPerg := Padr("MAE021",10,"")
  aSx1  := {}
  
  Aadd(aSx1,{"GRUPO","ORDEM","PERGUNT"                       ,"VARIAVL","TIPO","TAMANHO","DECIMAL","GSC","VALID"      ,"VAR01"   ,"F3"  ,"DEF01" ,"DEF02" ,"DEF03"  ,"DEF04"  ,"DEF05"   ,"HELP"      })
  Aadd(aSx1,{cPerg  ,"01"   ,"Local de Gravacao............?","mv_ch1" ,"C"   ,30       ,0        ,"G"  ,"NaoVazio"   ,"mv_par01",""    ,""      ,""      ,""       ,""       ,""        ,""          })
  Aadd(aSx1,{cPerg  ,"02"   ,"Filial De....................?","mv_ch2" ,"C"   ,02       ,0        ,"G"  ,""           ,"mv_par02","XM0" ,""      ,""      ,""       ,""       ,""        ,".RHFILDE." })
  Aadd(aSx1,{cPerg  ,"03"   ,"Filial Ate...................?","mv_ch3" ,"C"   ,02       ,0        ,"G"  ,"NaoVazio"   ,"mv_par03","XM0" ,""      ,""      ,""       ,""       ,""        ,".RHFILAT." })
  Aadd(aSx1,{cPerg  ,"04"   ,"Data De......................?","mv_ch4" ,"D"   ,08       ,0        ,"G"  ,""           ,"mv_par04",""    ,""      ,""      ,""       ,""       ,""        ,""          })
  Aadd(aSx1,{cPerg  ,"05"   ,"Data Ate.....................?","mv_ch5" ,"D"   ,08       ,0        ,"G"  ,"NaoVazio"   ,"mv_par05",""    ,""      ,""      ,""       ,""       ,""        ,""          })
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

  
  
  Processa({|| fmae021()  , "Aguarde a geracão do Arquivo de Movimentos...  [Proc 1/2]"})
  

Return                 

********************************
Static Function fmae021()
********************************
LOCAL cRaca    := ""  
Local cCodFunc := "" 
Local cDescFunc:= "" 
 
   nArqTxt := MsFCreate(UPPER(cPath+Alltrim("MOVIMENTOS.CSV")))
  
   If nArqTxt == -1
      MsgStop("Erro na criação do arquivo "+Alltrim(mv_par01)+" : " + Alltrim(Str(fError())))
      Return
   EndIF

   ProcRegua(SRA->(RecCount()))
   
   //CABECALHO                            
	     
	     cDetArq := "Filial"                                                                   +";"
         cDetArq += "Data"                                                                     +";"
         cDetArq += "Lote"                                                                     +";"
         cDetArq += "Tipo"                                                                     +";"   // Nome Beneficiario   
         cDetArq += "Conta Debito"                                                             +";"       
         cDetArq += "Conta Credito"                                                            +";"                                              
         cDetArq += "Codigo C.Custo Debito"                                                    +";"
  	     cDetArq += "Codigo C.Custo Credito"                                                   +";"                                              
  	     cDetArq += "Historico"                                                                +";"                                                	     
  	     cDetArq += "Valor"                                                                    +";"                                                	     
	                                                
         
    cquery := " SELECT CT2_FILIAL,CT2_DATA,CT2_LOTE, "
	cquery := cquery + " CASE WHEN CT2_DC = '1' THEN 'DEBITO' WHEN CT2_DC = '2' THEN 'CREDITO' WHEN CT2_DC = '3' THEN 'PARTIDA DOBRADA' END DC, "
	cquery := cquery + " CT2_DEBITO,CT2_CREDIT,CT2_CCD,CT2_CCC,dbo.FN_JUNTA_HIST_CT22(CT2_FILIAL,CT2.CT2_DATA,CT2.CT2_LOTE,CT2.CT2_SBLOTE,CT2.CT2_DOC,CT2.CT2_SEQLAN,'"+cempant+"') AS HIST,CT2_VALOR "
	cquery := cquery + " FROM " + RetSQLName("CT2")+ " CT2 "
	cquery := cquery + " WHERE CT2.D_E_L_E_T_=' ' AND CT2.CT2_DC <> '4' "
	IF MV_PAR04 <> ctod('  /  /  ')  .and. MV_PAR05 <> ctod('  /  /  ')
		cquery := cquery + " AND CT2_DATA >= '" + Dtos(MV_PAR04) + "' AND CT2_DATA <= '" + Dtos(MV_PAR05) + "' "
	Endif
	IF MV_PAR02 <> ' '  .and. MV_PAR03 <> ' '
		cquery := cquery + " AND CT2_FILIAL >= '" +MV_PAR02+ "' AND CT2_FILIAL <= '" +MV_PAR03+ "' "
	Endif

	cquery := cquery + " ORDER BY CT2_FILIAL,CT2_DATA "
	//	cQuery := ChangeQuery(cQuery)

	If Select("MAE0211") <> 0
		dbSelectarea("MAE0211")
		dbCloseArea("MAE0211")
	End

	//TCQuery Abre uma workarea com o resultado da query
	TCQUERY cQuery ALIAS MAE0211 NEW

	dbSelectarea("MAE0211")
	dbGoTop()
	//If MAE0211->(eof())
	 //	MsgBox("Não há registros para selecionar!","Atencao","INFO")
		//Return 
	//Else         
         
   fWrite(nArqTxt,cDetArq+Chr(13)+Chr(10)) 
   dbSelectarea("MAE0211")
   dbGoTop()	     
   While MAE0211->(!Eof())
    
	     cDetArq := PadR(MAE0211->CT2_FILIAL,02,"")                                             +";"
         cDetArq += fGravaData(STOD(MAE0211->CT2_DATA))                                         +";"                                              
	     cDetArq += PadR(MAE0211->CT2_LOTE,06,"")                                              	+";"
         cDetArq += PadR(MAE0211->DC,20,"")                                                 	+";"
         cDetArq += PadR(MAE0211->CT2_DEBITO,20,"")                                             +";"
         cDetArq += PadR(MAE0211->CT2_CREDITO,20,"")                                            +";"
         cDetArq += PadR(MAE0211->CT2_CCD,09,"")                                                +";"
         cDetArq += PadR(MAE0211->CT2_CCC,09,"")                                                +";"
         cDetArq += PadR(MAE0211->HIST,120,"")                                              +";"
  	     cDetArq += TRANSFORM(MAE0211->CT2_VALOR,"@E 999,999,999.99")                           +";"
  	     
	     fWrite(nArqTxt,cDetArq+Chr(13)+Chr(10))

                
         MAE0211->(DbSkip())         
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
