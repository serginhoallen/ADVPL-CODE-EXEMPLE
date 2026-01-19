#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
#include "rwmake.ch"
#include "Protheus.ch"
#include "totvs.ch"




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB111FAT  บAutor  ณEzequiel Pianegonda บ Data ณ  28/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณJOB que gera os arquivos do projeto DMS controlando a       บฑฑ
ฑฑบ          ณfrequencia de geracao e jogando para o FTP.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB111FAT(nOpc)
Local oDlg:= Nil
Local oBtn1:= Nil
Local oBtn2:= Nil
Local oCheck1:= Nil
Local oCheck2:= Nil
Local oCheck3:= Nil
Local oCheck4:= Nil
Local oCheck5:= Nil
Local oCheck6:= Nil
Local oCheck7:= Nil
Local oCheck8:= Nil
Local lCheck1:= .T.
Local lCheck2:= .T.
Local lCheck3:= .T.
Local lCheck4:= .T.
Local lCheck5:= .T.
Local lCheck6:= .T.
Local lCheck7:= .T.
Local lCheck8:= .T.
Local aAux:= {}
Local _dDtIni := ctod("")
Local _dDtFin := ctod("") 

If Type("nOpc") != "U"
	//processamento via menu
	
	//antes de gerar os arquivos verifico se devo ajustar a SB2
	//ajusto apenas no ultimo dia do mes pois o estoque e o valor deve ser enviado igual todo o mes (FB106FAT)
    

	//If LastDay(dDataBase) == dDataBase
	//	TCSqlExec("UPDATE "+RetSqlName("SB2")+" SET B2_DQTDDMS = B2_QATU*B1_QE, B2_DCUSDMS = B2_VATU1 FROM "+RetSqlName("SB2")+", "+RetSqlName("SB1")+" WHERE B2_COD = B1_COD AND B2_LOCAL = B1_LOCPAD")
	//EndIf

	_dDtIni := DDataBase
	_dDtFin := DDataBase
	
	nOpc:= 0
	DEFINE DIALOG oDlg TITLE "Projeto DMS - Gerar arquivos de importa็ใo via FTP" FROM 0, 0 TO 300, 400 PIXEL
	@ 010, 010 CheckBox oCheck1 Var lCheck1 Prompt 'ImportRegionUser'  Size 130, 008 PIXEL OF oDlg
	@ 020, 010 CheckBox oCheck2 Var lCheck2 Prompt 'ImportQuota'  Size 130, 008 PIXEL OF oDlg
	@ 030, 010 CheckBox oCheck3 Var lCheck3 Prompt 'ImportStore'  Size 130, 008 PIXEL OF oDlg
	@ 040, 010 CheckBox oCheck4 Var lCheck4 Prompt 'ImportCabinet'  Size 130, 008 PIXEL OF oDlg
	@ 050, 010 CheckBox oCheck5 Var lCheck5 Prompt 'ImportCabinetInventory'  Size 130, 008 PIXEL OF oDlg
	@ 060, 010 CheckBox oCheck6 Var lCheck6 Prompt 'ImportStock'  Size 130, 008 PIXEL OF oDlg
	@ 070, 010 CheckBox oCheck7 Var lCheck7 Prompt 'ImportVisitInstance'  Size 130, 008 PIXEL OF oDlg
	@ 080, 010 CheckBox oCheck8 Var lCheck8 Prompt 'ImportOrderInvoice/ImportOrderItemInvoiceItem'  Size 130, 008 PIXEL OF oDlg
	@ 090, 010 SAY "Periodo: " PIXEL OF oDlg  
	@ 090, 040 Get _dDtIni			Size 055,08 PIXEL Of oDlg 
	@ 100, 040 Get _dDtFin			Size 055,08 PIXEL Of oDlg 
	
	oBtn1:= TButton():New(10, 150, "OK", oDlg,{|| nOpc:= 1, Close(oDlg)}, 40, 10,,, .F., .T., .F.,, .F.,,, .F.)
	oBtn2:= TButton():New(25, 150, "Cancelar", oDlg,{|| nOpc:= 0, Close(oDlg)}, 40, 10,,, .F., .T., .F.,, .F.,,, .F.)
	
	oBtn3:= TButton():New(115, 010, "Atu. Estoque Inicial DMS (Atual)", oDlg,{|| nOpc:= 2, Close(oDlg)}, 120, 10,,, .F., .T., .F.,, .F.,,, .F.)
	oBtn4:= TButton():New(130, 010, "Atu. Estoque Inicial DMS (Final M๊s Anterior)", oDlg,{|| nOpc:= 3, Close(oDlg)}, 120, 10,,, .F., .T., .F.,, .F.,,, .F.)	
	
	ACTIVATE DIALOG oDlg CENTERED
	
	If nOpc = 1
	
		While _dDtIni <= _dDtFin
		
			dDatabase := _dDtIni
			
			//20200114 - Criado bot๕es para usuแrio atualizar estoque dms
			//20191101 - Processo estava executando depois de utilizar o campo B2_DQTDDMS, onde ้ atualizado por essa rotina
			//If LastDay(dDataBase) == dDataBase .and. MsgYesNo("Copiar posicao de estoque para campos de fechamento do DMS", "Stock DMS")
			//	CopiaEstoq()
			//Endif
			
			If lCheck1
				MsAguarde({|| u_fb101fat(_dDtIni)}, "Aguarde", 'ImportRegionUser - '+DTOC(DDatabase))
			EndIf
			If lCheck2
				MsAguarde({|| u_fb102fat(_dDtIni)}, "Aguarde", 'ImportQuota - '+DTOC(DDatabase))
			EndIf
			If lCheck3
				MsAguarde({|| u_fb103fat(_dDtIni)}, "Aguarde", 'ImportStore - '+DTOC(DDatabase))
			EndIf
		  //	If lCheck4
			 //	MsAguarde({|| u_fb104fat()}, "Aguarde", 'ImportCabinet')
			//EndIf
			If lCheck5
				MsAguarde({|| u_fb105fat(_dDtIni)}, "Aguarde", 'ImportCabinetInventory - '+DTOC(DDatabase))
			EndIf
			If lCheck6             
				MsAguarde({|| u_fb106fat(_dDtIni)}, "Aguarde", 'ImportStock - '+DTOC(DDatabase))
			EndIf
			If lCheck7
				MsAguarde({|| u_fb107fat(_dDtIni)}, "Aguarde", 'ImportVisitInstance - '+DTOC(DDatabase))
			EndIf
			If lCheck8
				aAux:= MsAguarde({|aAux| aAux:= u_fb108fat(_dDtIni)}, "Aguarde", 'ImportOrderInvoice - '+DTOC(DDatabase))
				sleep(1000)
				aAux:= MsAguarde({|aAux| aAux:= u_fb109fat(_dDtIni)}, "Aguarde", 'ImportOrderInvoice - '+DTOC(DDatabase))
				sleep(1000)
				aAux:= MsAguarde({|aAux| aAux:= u_fb110fat(_dDtIni)}, "Aguarde", 'ImportOrderInvoice - '+DTOC(DDatabase))
			EndIf
			
			
/*			If LastDay(dDataBase) == dDataBase .and. MsgYesNo("Copiar posicao de estoque para campos de fechamento do DMS", "Stock DMS")
				CopiaEstoq()
			Endif*/
			
			_dDtIni := _dDtIni + 1
		Enddo	
		
		EnviaFtp()
		MsgInfo("Processo finalizado!")
	
	ElseIf 	nOpc = 2
		
		If MsgYesNo("Copiar posicao de estoque ATUAL para campos de fechamento do DMS", "Stock DMS")
			conout("ImportStock - " +DTOS(dDatabase) + " - Copiando estoque para campod B2_DCUSDMS e B2_DQTDDMS. (Opcao Atual)")
			TCSqlExec("UPDATE "+RetSqlName("SB2")+" SET B2_DQTDDMS = B2_QATU*B1_QE, B2_DCUSDMS = B2_VATU1 FROM "+RetSqlName("SB2")+", "+RetSqlName("SB1")+" WHERE B2_COD = B1_COD AND B2_LOCAL = B1_LOCPAD")
		Endif
		
	ElseIf 	nOpc = 3
		
		If MsgYesNo("Copiar posicao de estoque FINAL DO MES ANTERIOR, para campos de fechamento do DMS", "Stock DMS")
			conout("ImportStock - " +DTOS(dDatabase) + " - Copiando estoque para campod B2_DCUSDMS e B2_DQTDDMS. (Opcao Final Mes Anterior)")	
			TCSqlExec("UPDATE "+RetSqlName("SB2")+" SET B2_DQTDDMS = B2_QFIM*B1_QE, B2_DCUSDMS = ROUND(B2_VFIM1,4) FROM "+RetSqlName("SB2")+", "+RetSqlName("SB1")+" WHERE B2_COD = B1_COD AND B2_LOCAL = B1_LOCPAD")
		EndIf
			
	Endif
	
Else

	//processamento via job
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00'
	SetModulo("SIGAFAT","FAT")                  
	
	//antes de gerar os arquivos verifico se devo ajustar a SB2
	//ajusto apenas no ultimo dia do mes pois o estoque e o valor deve ser enviado igual todo o mes (FB106FAT)
	
	
	//If LastDay(dDataBase) == dDataBase
	//	TCSqlExec("UPDATE "+RetSqlName("SB2")+" SET B2_DQTDDMS = B2_QATU*B1_QE, B2_DCUSDMS = B2_VATU1 FROM "+RetSqlName("SB2")+", "+RetSqlName("SB1")+" WHERE B2_COD = B1_COD AND B2_LOCAL = B1_LOCPAD")
	//EndIf
	
	conout("Inicio job DMS "+Left(Time(), 5))
	conout("Proxima execu็ใo dia "+DtoC(GetMV("ML_DTDMS"))+" as "+GetMV("ML_HRDMS"))
	If GetMV("ML_DTDMS") <= dDataBase
		If Left(Time(), 5) > Left(GetMV("ML_HRDMS"), 5)
			//20191101 - Processo estava executando depois de utilizar o campo B2_DQTDDMS, onde ้ atualizado por essa rotina
			//20200707 - Marcelo, precisa mandar B2_DQTDDMS antes que seja atualizado pela rotina copiaestoque
			//CopiaEstoq()//apenas demois de ter rodado o ultimo dia do mes 
					
			Roda()                        

		    U_TSendMail("ti@diwibom.com.br","", "DMS gerado pelo Protheus", ;
			   "Gera็ใo dos arquivos para o DMS finalizada."+CHR(13)+CHR(13)+;
   				DTOC(dDataBase)+" - "+Time()) 

			CopiaEstoq()//apenas demois de ter rodado o ultimo dia do mes
			
			//PutMV("ML_DTDMS", dDataBase+1)
		
		EndIf	
	EndIf                            
	     
	//2020022 - Retirado atualiza็ใo do parametro apenas dentro do if acima. Pois se job nใo executasse no dia, ficava executar para os demais.
	If Left(Time(), 5) > Left(GetMV("ML_HRDMS"), 5) 
	  PutMV("ML_DTDMS", dDataBase+1)	
	Endif 
	
	conout("Fim job DMS "+Left(Time(), 5))
	RESET ENVIRONMENT
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRoda      บAutor  ณEzequiel Pianegonda บ Data ณ  28/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de processamento dos arquivos DMS.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Roda()

//ImportRegionUser - envio diario (se tiver alteracoes)
conout("ImportRegionUser")
u_fb101fat(dDatabase)

//ImportQuota - envio mensal, dia 06 de cada mes (completo)
If Right(DtoS(dDataBase), 2) == "06"
	conout("ImportQuota")
	u_fb102fat(dDatabase)
EndIf
 
//ImportStore - envio diario (se tiver alteracoes)
conout("ImportStore")
u_fb103fat(dDatabase)

//ImportCabinet - envio diario (se tiver alteracoes)
//conout("ImportCabinet")
//u_fb104fat()

//ImportCabinetInventory - envio diario (se tiver alteracoes)
conout("ImportCabinetInventory")
u_fb105fat(dDatabase)

//ImportStock - envio diario (completo)
conout("ImportStock")
u_fb106fat(dDatabase)

//ImportVisitInstance - envio diario (completo)
conout("ImportVisitInstance")
u_fb107fat(dDatabase)

//ImportOrderInvoice
conout("ImportOrderInvoice")
u_fb108fat(dDatabase)
sleep(1000)
u_fb109fat(dDatabase)
sleep(1000)
u_fb110fat(dDatabase)

conout("Envia ftp...")
EnviaFtp()   


Return
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEnviaFTP  บAutor  ณEzequiel Pianegonda บ Data ณ  28/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFazo envio do arquivo para o FTP.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                                     	

//Static Function EnviaFTP()
  //WinExec("S:\ERP\Protheus10\Protheus_Data\system\dms.bat")
//Return .T.  
Static Function EnviaFTP()
//Local nRet:= WinExec("S:\ERP\Protheus10\Protheus_Data\system\dms.bat")
//Local nRet:= WinExec("X:\ERP\Protheus11\Protheus_Data\system\dms.bat")           //2013
Local nRet:= WinExec("X:\ERP\Protheus12\Protheus_Data\system\dms.bat")           //2016

  If nRet == 0
    conout('Bat executado com sucesso.')
  Else
    conout('Erro ao executar o Bat, erro n๚mero: '+cValToChar(nRet))
  EndIf
Return .T.        


Static function CopiaEstoq()    
//copia estoque do momento para campos do DMS
//farแ a c๓pia ap๓s gera็ใo do dms do dia.
If LastDay(dDataBase) == dDataBase
	conout("ImportStock - " +DTOS(dDatabase) + " - Copiando estoque para campod B2_DCUSDMS e B2_DQTDDMS")
	//20180710 - Acrescido ROUND 4 no B2_VATU1
	//TCSqlExec("UPDATE "+RetSqlName("SB2")+" SET B2_DQTDDMS = B2_QATU*B1_QE, B2_DCUSDMS = B2_VATU1 FROM "+RetSqlName("SB2")+", "+RetSqlName("SB1")+" WHERE B2_COD = B1_COD AND B2_LOCAL = B1_LOCPAD")
	
	TCSqlExec("UPDATE "+RetSqlName("SB2")+" SET B2_DQTDDMS = B2_QFIM*B1_QE, B2_DCUSDMS = ROUND(B2_VFIM1,4) FROM "+RetSqlName("SB2")+", "+RetSqlName("SB1")+" WHERE B2_COD = B1_COD AND B2_LOCAL = B1_LOCPAD")
Endif

Return