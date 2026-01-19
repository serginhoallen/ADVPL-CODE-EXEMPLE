#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH  

#define EX_LEFT		001 
#define EX_CENTER	002
#define EX_RIGHT	003

#define EX_GENERAL 	001
#define EX_NUMBER	002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*
* Funcao		: AMBM015
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 03/03/2015
* Descrição		: Gera Planilha em Excel dos Embarques Diários e encaminha por e-mail.
*/ 
//Atualização 2021.05.10. Eurai Rapelli - #69227 - Ajuste Visualizacao Relatorio
//Atualização 2021.07.06. Eurai Rapelli - ##Logithink@22
User Function AMBM015()
	Private cMyEmpr 	:= "00"
	Private cMyFil1 	:= "14141"
	// Private cMyFil2 	:= "14145"
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	If	lIsBlind
		Prepare Environment Empresa cMyEmpr Filial cMyFil1

		SetModulo("SIGATMS","TMS")
	
		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("AMBM015 - Relatório de Embarques Diários")
		
		fRoda(15)
		
		ConOut("                                       ")
		ConOut("----------- Finalizar o Job -----------")
		ConOut("                                       ")
		                                               
		Reset Environment
	EndIf
Return() 

***************************************************************
//+-------------------------------------------
//|Função: AMBM019
//+-------------------------------------------
User Function AMBM019()
	Private cMyEmpr := "00"
	Private cMyFil1 := "14141"
	Private cMyFil2 := "14145"
	Private lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	If	lIsBlind
		Prepare Environment Empresa cMyEmpr Filial cMyFil1

		SetModulo("SIGATMS","TMS")
	
		ConOut("                                       ")
		ConOut("----------- Iniciando o Job -----------")
		ConOut("                                       ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("AMBM019 - Relatório Acumulado de Embarques")
		
		fRoda(19)
		
		ConOut("                                       ")
		ConOut("----------- Finalizar o Job -----------")
		ConOut("                                       ")
		                                               
		Reset Environment
	EndIf
Return()

***************************************************************
//+-------------------------------------------
//|Função: fRoda
//+-------------------------------------------
STATIC FUNCTION fRoda(nOp)
	Local cAssunto	:=	""
	Local cPara		:=	""
	Local	cCC      	:=	""
	Local	cDescrRel	:=	""
	Local   aMesExt   := {'Janeiro'  ,;
					 	 'Fevereiro',;
						 'Março'    ,;
						 'Abril'    ,;
						 'Maio'     ,;
						 'Junho'    ,;
						 'Julho'    ,;
						 'Agosto'   ,;
						 'Setembro' ,;
						 'Outubro'  ,;
						 'Novembro' ,;
						 'Dezembro'  }	
								 
	Private cMyPath 	:= ""
	Private cArqTxt 	:= ""
	Private aArray		:= {}
	Private dDtBanI	:= StoD(" ") 
	Private dDtBanF	:= StoD(" ")
	Private dDtBanI2	:= StoD(" ") 
	Private dDtBanF2	:= StoD(" ")
	
	If nOp == 15
		dDtBanI 	:= date() - 1
		dDtBanF 	:= date() - 1
		dDtBanI2 := date() 
		dDtBanF2 := date() 
		cDescrRel := "Emissões do dia : " + DtoC(dDtBanI)
	Else
		dDtBanI := FirstDate(MonthSub(date(), 1))   
		dDtBanF := LastDate(MonthSub(date(), 1))
		dDtBanI2 := dDtBanI 
		dDtBanF2 := dDtBanF 
		cDescrRel := "Emissões no mês de : " + AllTrim(aMesExt[Month(dDtBanI)]) 
	EndIf 
	
	fCarga()
	
	If Len(aArray) > 0
		Conout("Numero de registros selecionados: "+StrZero(Len(aArray),6))
		
		cMyPath := GetSrvProfString("StartPath","")+"\mailspool\"
		cArqTxt := cMyPath+"EmbarqDia.xls"
		
		fGeraExc(cDescrRel)
	Else
		Conout("Nenhum registro encontrado.")
		Return()
	EndIf
   
	//Envia o E-mail
	cQuery	:=	" Select * "
	cQuery	+=	" From " + RetSqlName("ZEE")
	cQuery	+=	" Where ZEE_ROTINA = 'AMBM0" + AllTrim(Str(nOp)) + "' AND D_E_L_E_T_= ' ' AND ZEE_MSBLQL = '2' "
		
	TcQuery ChangeQuery(cQuery) New Alias "EMAIL"
		
	Do while EMAIL->(!Eof())
	   
		cAssunto	:=	Alltrim(EMAIL->ZEE_ASSUNT) + " - " + cDescrRel
		cPara		:=	Alltrim(EMAIL->ZEE_PARA) 	
		cCC			:=	Alltrim(EMAIL->ZEE_COPIA)
			
		if	!Empty(cPara) .or. !Empty(cCC)
			// cPara		:=	'eurai.rapelli@logithink.it'	//HACK
			// cCC			:=	''							//HACK
			//TODO Teste
			//cPara := "fabio.assarice@grupoambipar.com.br"
			//cCC := ""
			U_fEnvMail(cPara,cCC,cAssunto,fGeraHtml(nOp),cArqTxt)
		endif         
			
		EMAIL->(dbskip())
	enddo
	EMAIL->(dbclosearea())	
RETURN() 
      
***************************************************************
//+-------------------------------------------
//|Função: fCarga - Carrega o Array principal com os registros
//+------------------------------------------- 
STATIC FUNCTION fCarga()
	Local cQuery	:=	""
	Local lCompl	:= .F. 
	Local cAMBM015A	:= GetMV('AM_BM015A',.F.,'14141/14142/14143/14144/14145/14150/14151/14152')
	
	cQuery := "SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_CLIDEV, DT6_LOJDEV, DT6_PESO, "
	cQuery += "DT6_DATEMI, DT6_CDRORI, DT6_CDRDES, DT6_VALMER, DT6_VALTOT, "
	cQuery += "DUYA.DUY_DESCRI DT6_REGORI, DUYA.DUY_EST   DT6_ESTORI, "
	cQuery += "DUYB.DUY_DESCRI DT6_REGDES, DUYB.DUY_EST   DT6_ESTDES, "
	cQuery += "SA1A.A1_NREDUZ  DT6_NOMREM, SA1B.A1_NREDUZ DT6_NOMDES, "
	cQuery += "SA1C.A1_NREDUZ  DT6_NOMDEV, DT6_VALIMP, DT6_VALFRE, DT6_DOCTMS, DIK.DIK_TXMOED, DT6.R_E_C_N_O_ MyRecno, DVA.DVA_KM "
	cQuery += "FROM "+RetSqlName("DT6")+" DT6 "
	
	cQuery += "JOIN "+RetSqlName("DUY")+" DUYA "
	cQuery += "ON DUYA.DUY_FILIAL = DT6_FILIAL "	//'"+xFilial("DUY")+"' "
	cQuery += "AND DUYA.DUY_GRPVEN = DT6_CDRORI "
	cQuery += "AND DUYA.D_E_L_E_T_=' ' "
	
	cQuery += "JOIN "+RetSqlName("DUY")+" DUYB "
	cQuery += "ON DUYB.DUY_FILIAL = DT6_FILIAL "	//'"+xFilial("DUY")+"' "
	cQuery += "AND DUYB.DUY_GRPVEN = DT6_CDRDES "
	cQuery += "AND DUYB.D_E_L_E_T_=' ' "
	
	cQuery += "JOIN "+RetSqlName("SA1")+" SA1A "
	cQuery += "ON SA1A.A1_FILIAL = DT6_FILIAL "	//'"+xFilial("SA1")+"' "
	cQuery += "AND SA1A.A1_COD   = DT6_CLIREM "
	cQuery += "AND SA1A.A1_LOJA  = DT6_LOJREM "
	cQuery += "AND SA1A.D_E_L_E_T_=' ' "
	
	cQuery += "JOIN "+RetSqlName("SA1")+" SA1B "
	cQuery += "ON SA1B.A1_FILIAL = DT6_FILIAL "	//'"+xFilial("SA1")+"' "
	cQuery += "AND SA1B.A1_COD   = DT6_CLIDES "
	cQuery += "AND SA1B.A1_LOJA  = DT6_LOJDES "
	cQuery += "AND SA1B.D_E_L_E_T_=' ' "
	
	cQuery += "JOIN "+RetSqlName("SA1")+" SA1C "
	cQuery += "ON SA1C.A1_FILIAL = DT6_FILIAL "	//'"+xFilial("SA1")+"' "
	cQuery += "AND SA1C.A1_COD   = DT6_CLIDEV "
	cQuery += "AND SA1C.A1_LOJA  = DT6_LOJDEV "
	cQuery += "AND SA1C.D_E_L_E_T_=' ' "
	
	cQuery += "LEFT JOIN "+RetSqlName("DIK")+" DIK "
	cQuery += "ON DIK.DIK_FILIAL = DT6_FILIAL "	//'"+xFilial("DIK")+"' "
	cQuery += "AND DIK.DIK_FILDOC= DT6_FILDOC "
	cQuery += "AND DIK.DIK_DOC   = DT6_DOC "
	cQuery += "AND DIK.DIK_SERIE = DT6_SERIE "
	cQuery += "AND DIK.D_E_L_E_T_=' ' "
	
	cQuery += "LEFT JOIN "+RetSqlName("DVA")+" DVA "
	cQuery += "ON DVA.DVA_FILIAL = DT6_FILIAL "	//'"+xFilial("DVA")+"' "
	cQuery += "AND DVA.DVA_CDRORI = DT6_CDRORI "
	cQuery += "AND DVA.DVA_CDRDES = DT6_CDRDES "
	cQuery += "AND DVA.D_E_L_E_T_=' ' "
	
	cQuery += "WHERE "
	// cQuery += "	DT6_FILIAL >= '"+SubStr(cMyFil1,1,2)+"' "
	// cQuery += "	AND DT6_FILIAL <= '"+cMyFil1+"' "
	// cQuery += "	AND DT6_FILDOC >= '"+SubStr(cMyFil1,1,2)+"' "	//%Exp:mv_par01%
	// cQuery += "	AND DT6_FILDOC <= '"+cMyFil2+"' "	//%Exp:mv_par02%
	cQuery += "	 DT6_FILDOC IN "+ FormatIn(cAMBM015A,'/') 	//%Exp:mv_par02%
	cQuery += "	AND DT6_DATEMI >= '"+DtoS(dDtBanI)+"' "		//%Exp:Dtos(mv_par03)%
	cQuery += "	AND DT6_DATEMI <= '"+DtoS(dDtBanF)+"' "		//%Exp:Dtos(mv_par04)%
	cQuery += "	AND DT6_DOCTMS <> '"+StrZero(1,Len(DT6->DT6_DOCTMS))+"' "
	cQuery += "	AND DT6_DOCTMS >= '2' "	//%Exp:mv_par05%
	cQuery += "	AND DT6_DOCTMS <= 'J' "	//%Exp:mv_par06%
	cQuery += "	AND DT6.D_E_L_E_T_=' ' "
	cQuery += "	AND NOT EXISTS ( SELECT  1 FROM "+RetSqlName("DV6")+" DV6 "
	
	cQuery += "WHERE  "
	// cQuery += "	DV6_FILIAL = '"+SubStr(cMyFil1,1,2)+"' "
	cQuery += "	DT6_FILDOC IN "+ FormatIn(cAMBM015A,'/') 
	cQuery += "	AND  DV6_CLIDEV = DT6_CLIDEV "
	cQuery += "	AND  DV6_LOJDEV = DT6_LOJDEV "
	cQuery += "	AND  DV6.DV6_INIVIG <= '"+DtoS(dDtBanI2)+"' "		//%Exp:Dtos(dDataBase)%
	cQuery += "	AND (DV6.DV6_FIMVIG  = '"+Space(Len(Dtos(DV6->DV6_FIMVIG)))+"' "
	cQuery += "    OR DV6.DV6_FIMVIG >= '"+DtoS(dDtBanF2)+"') "
	cQuery += "	AND  DV6.D_E_L_E_T_=' ' ) "
	
	cQuery += "ORDER BY DT6_FILDOC, DT6_REGORI, DT6_REGDES, DT6_DOC, DT6_SERIE "
	
	TCQUERY cQuery NEW ALIAS "QDT6"
	
	While !QDT6->(Eof())
	
		lCompl := AllTrim(QDT6->DT6_DOCTMS) == '8' 
	
		aAdd(aArray , {  	 Alltrim(QDT6->DT6_FILDOC),;
								 iif(AllTrim(QDT6->DT6_DOCTMS)=='1','Ordem de Coleta',iif(AllTrim(QDT6->DT6_DOCTMS)=='2','CT-e Normal',iif(AllTrim(QDT6->DT6_DOCTMS)=='5','Nota Fiscal',iif(AllTrim(QDT6->DT6_DOCTMS)=='B','Romaneio',iif(AllTrim(QDT6->DT6_DOCTMS)=='8','Complemento',iif(AllTrim(QDT6->DT6_DOCTMS)=='J','CRT',iif(AllTrim(QDT6->DT6_DOCTMS)=='L','CRT',iif(AllTrim(QDT6->DT6_DOCTMS)=='C','Estadia',"")))))))) ,;
								 Alltrim(QDT6->DT6_DOC),;
								 Alltrim(QDT6->DT6_REGORI),;
								 Alltrim(QDT6->DT6_ESTORI),;
								 Alltrim(QDT6->DT6_REGDES),;
								 Alltrim(QDT6->DT6_ESTDES),;
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,01)),;	//QDT6->DTR_CODVEI
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,02)),;	//QDT6->DA3_FROVEI
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,03)),;	//QDT6->DTR_CODRB1
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,04)),;	//QDT6->DA4_NOME
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,10)),;	//QDT6->DTC_DESPRO
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,11)),;	//QDT6->B5_ONU
								 Alltrim(U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,12)),;	//QDT6->DY3_CLASSE
								 Alltrim(QDT6->DT6_NOMREM),;
								 Alltrim(QDT6->DT6_NOMDES),;
								 Alltrim(QDT6->DT6_NOMDEV),;
								 DtoC(StoD(QDT6->DT6_DATEMI)),;
								 iif(!lCompl,U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,07),""),;			//QDT6->DTY_PRCTRA
								 QDT6->DT6_VALMER,;
								 QDT6->DT6_PESO,;
								 QDT6->DT6_VALFRE - U_EDIComp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,{'04','05','08','31','34','11','56'},.F.),;	//QDT6->DT6_FRESPD
			 					 U_EDIComp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,{'04','05','08','31','34','11','56'},.F.),;						//QDT6->DT8_VALPAS
			 					 QDT6->DT6_VALIMP,;
			 					 Iif(QDT6->DT6_DOCTMS=="J" .And. QDT6->DIK_TXMOED>0,QDT6->DT6_VALTOT * QDT6->DIK_TXMOED,QDT6->DT6_VALTOT),;		//QDT6->DT6_VALTOT
			 					 iif(!lCompl,U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,06),0),;	//QDT6->DTY_VALPDG
			 					 iif(!lCompl,U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,05),0),;	//QDT6->DTY_VALFRE
			 					 iif(!lCompl,((U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,06) / U_EDIComp( QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,{'04','05','08','31','34','11','56'},.F.)) * 100),0),;							//QDT6->PER_PDGAGR
								 iif(!lCompl,((U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,05) / (iif(QDT6->DT6_DOCTMS=="J",Iif(QDT6->DIK_TXMOED>0,QDT6->DT6_VALTOT * QDT6->DIK_TXMOED,QDT6->DT6_VALTOT),QDT6->DT6_VALFRE) - U_EDIComp( QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,{'04','05','08','31','34','11','56'},.F.))) * 100),0),;		//QDT6->PER_FRTAGR
						 		 iif(!lCompl,(((U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,05) + U_AMR15Cmp(QDT6->DT6_FILDOC,QDT6->DT6_DOC,QDT6->DT6_SERIE,06)) / iif(QDT6->DT6_DOCTMS=="J",Iif(QDT6->DIK_TXMOED>0,QDT6->DT6_VALTOT * QDT6->DIK_TXMOED,QDT6->DT6_VALTOT),QDT6->DT6_VALFRE)) * 100),0),;									//QDT6->PER_FRTGLO
						 		 QDT6->DVA_KM })
		
		dbSelectArea("QDT6")
		QDT6->(dbSkip())
	EndDo
	QDT6->(dbCloseArea())
RETURN()
                                                                     
***************************************************************
//+-------------------------------------------
//|Função: fGeraHtml - Gera HTML no pardrão Ambipar
//+------------------------------------------- 
Static Function fGeraHtml(nOP)
	Local cHtml		:= ""
	Local w			:= 0
   Local cCor		:= ""
	Local aTotal 	:= { 0, 0, 0, 0, 0, 0, 0, 0, 0 }   

	&& Cabeçalho
	cHtml	:=	'<html>' 																																		 
	cHtml	+=	'<title>.:: Totvs Protheus 11 - Relatório ::.</title>' 																	 
	cHtml	+=	'<style>' 																																		 
	cHtml	+=	'.TarjaTopoCor {' 																															 
	cHtml	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.texto-layer {' 																																 
	cHtml	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
	cHtml	+=	'}' 																																				 
	cHtml	+=	'.titulo {' 																																	 
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
	cHtml	+=	'}' 
	cHtml	+=	'.is-bolder {' 																																	 
	cHtml	+=	'	font-weight: bold;' 						 
	cHtml	+=	'}' 
	cHtml	+=	'.texto {' 																																		 
	cHtml	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
	cHtml	+=	'}' 
	cHtml	+=	'</style>' 																																		 
	cHtml	+=	'<head>' 																																		 
	cHtml	+=	'  <title>Relatório</title>' 																									 
	cHtml	+=	'  <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">' 												 
	cHtml	+=	'</head>' 																																		 
	cHtml	+=	'<body>' 																																		 
	cHtml	+=	'<table border="0" cellpadding="0" cellspacing="0" width="100%">' 															 
	cHtml	+=	'  <tbody>' 																																	 
	cHtml	+=	'    <tr>' 																																		 
	cHtml	+=	'      <td>'																																	 
	cHtml	+=	'      <img style="width=130; height=84" alt="Grupo Ambipar" src="http://www.grupoambipar.com.br/wp-content/uploads/2015/08/logo.jpg" border="0"></td>'					 
	cHtml	+=	'      </td>'																																	 
	cHtml	+=	'    </tr>' 																																	 
	cHtml	+=	'  </tbody>' 																																	 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'<table width="100%" border="0" cellpadding="0" cellspacing="0" height="10">' 											 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td height="1" class="TarjaTopoCor" colspan="3">' 																			 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
    
  	cHtml	+=	'<br>' 																																			 
	cHtml	+=	'<table width="100%" border="0" align="center" cellpadding="0" cellspacing="3">' 										     
	cHtml	+=	'  <tr>' 																																		 
	
	If dDtBanI == dDtBanF 
		cHtml	+=	'    <td class="titulo" align="center"><font size="5" color="#000000">RELATÓRIO DE EMBARQUES DIÁRIOS - ' + DtoC(dDtBanI) + '</font></td>'									 
	Else
		cHtml	+=	'    <td class="titulo" align="left"><font size="4" color="#000000">Segue anexo o Relatório Acumulado de Embarques de ' + DtoC(dDtBanI) + ' até ' + DtoC(dDtBanF) + '.</font></td>'
	EndIf
	
	cHtml	+=	'  </tr>' 																																		  
 	cHtml	+=	'</table>' 
   
  	If nOp == 15  
	  	cHtml	+=	'<br>' 																																		 
		cHtml	+=	'<table width="100%" border="1" align="center" bordercolor="#E5E5E5">' 																				     
		
		//#4F81BD - Título
		//#B8CCE4 - Cor Sim
		//#DCE6F1 - Cor Não
		 	  
		cHtml	+=	'  <tr bgcolor="#4F81BD">'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_FILDOC"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Tp. Doc.</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_DOC"   ))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Cidade de Origem</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2"> UF </font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Cidade de Destino</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2"> UF </font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Cav. Mec.</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Frota</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Carreta</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DA4_NOME"  ))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DTC_DESPRO"))+'</font></td>'
		//cHtml	+=	'    <td class="titulo" nowrap><font size="3">'+Alltrim(RetTitle("B5_ONU"))+'</font></td>'
		//cHtml	+=	'    <td class="titulo" nowrap><font size="3">'+Alltrim(RetTitle("DY3_CLASSE"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_NOMREM"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_NOMDES"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_NOMDEV"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_DATEMI"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DTY_PRCTRA"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_VALMER"))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_PESO"   ))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><b><font size="2">Frete</font></td></b>' //Atualização 2021.05.10. Eurai Rapelli - #69227 - Ajuste Visualizacao Relatorio
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Pedágio</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_VALIMP"   ))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">'+Alltrim(RetTitle("DT6_VALTOT"   ))+'</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">Pedagio Agregado</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><b><font size="2">Frete Agregado</font></td></b>' //Atualização 2021.05.10. Eurai Rapelli - #69227 - Ajuste Visualizacao Relatorio
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">% PDG / AGR</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">% FRT / AGR</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">% GLOBAL</font></td>'
		cHtml	+=	'    <td class="titulo" nowrap><font size="2">KM</font></td>' 																											 								 
		cHtml	+=	'  </tr>' 
		
		cCor := "#DCE6F1"
	 	For w := 1 to Len(aArray)
	 		cCor := iif(cCor == "#DCE6F1","#B8CCE4","#DCE6F1") 
			cCorFont := "#000000" //Preto
		
			If aArray[w,09] == "Agregado" .And. aArray[w,29] > 65 
				cCorFont := "##FF0000" //Vermelho 
			EndIF 
			
			If aArray[w,09] == "Terceiro" .And. aArray[w,29] > 75 
				cCorFont := "#FF0000" //Vermelho 
			EndIF
			
			cHtml +=	'  <tr bgcolor="' + cCor + '">'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,01]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,02]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,03]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,04]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,05]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,06]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,07]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,08]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,09]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,10]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,11]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,12]  + '</font> </td>'
			//cHtml +=	'    <td class="texto" nowrap><font size="3" color="'+ cCorFont +'">' + aArray[w,13]  + '</font> </td>'
			//cHtml +=	'    <td class="texto" nowrap><font size="3" color="'+ cCorFont +'">' + aArray[w,14]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,15]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,16]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,17]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,18]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap><font size="2" color="'+ cCorFont +'">' + aArray[w,19]  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,20],PesqPict("DT6",'DT6_VALMER'))  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,21],PesqPict("DT6",'DT6_PESO'))  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><b><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,22],PesqPict("DT6",'DT6_VALFRE'))  + '</font></b> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,23],PesqPict("DT8",'DT8_VALPAS'))  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,24],PesqPict("DT6",'DT6_VALIMP'))  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,25],PesqPict("DT6",'DT6_VALTOT'))  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,26],PesqPict("DTY",'DTY_VALPDG'))  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><b><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,27],PesqPict("DTY",'DTY_VALFRE'))  + '</font></b> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,28],"@e 999.99")  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,29],"@e 999.99")  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,30],"@e 999.99")  + '</font> </td>'
			cHtml +=	'    <td class="texto" nowrap align="right"><font size="2" color="'+ cCorFont +'">' + Transform(aArray[w,31],PesqPict("DVA","DVA_KM"))  + '</font> </td>' 																																 		 
			cHtml +=	'  </tr>' 																																 
			
			aTotal[01] +=  aArray[w,20]
			aTotal[02] +=  aArray[w,21]
			aTotal[03] +=  aArray[w,22]
			aTotal[04] +=  aArray[w,23]
			aTotal[05] +=  aArray[w,24]
			aTotal[06] +=  aArray[w,25]			
			aTotal[07] +=  aArray[w,26]
			aTotal[08] +=  aArray[w,27]
			aTotal[09] +=  aArray[w,31]
		Next w
		
		cHtml	+=	'  <tr bgcolor="#4F81BD">'
		cHtml	+=	'    <td class="titulo" nowrap align="left" colspan="17"><font size="3">TOTAL</font></td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[01],PesqPict("DT6",'DT6_VALMER'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[02],"@e 999,999,999.99")    		  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[03],PesqPict("DT6",'DT6_VALFRE'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[04],PesqPict("DT8",'DT8_VALPAS'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[05],PesqPict("DT6",'DT6_VALIMP'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[06],PesqPict("DT6",'DT6_VALTOT'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[07],PesqPict("DTY",'DTY_VALPDG'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[08],PesqPict("DTY",'DTY_VALFRE'))  + '</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">&nbsp;</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">&nbsp;</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">&nbsp;</font> </td>'
		cHtml +=	'    <td class="titulo" nowrap align="right"><font size="2">' + Transform(aTotal[09],PesqPict("DVA","DVA_KM"))  + '</font> </td>'
		cHtml +=	'  </tr>' 
		 	
		cHtml	+=	'</table>'																															 
	EndIf
		    
	&& Rodapé
	cHtml	+=	'<br>'
	cHtml	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtml	+=	'  <tr>' 																																		 
	cHtml	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>' 	 
	cHtml	+=	'  </tr>' 																																		 
	cHtml	+=	'</table>' 																																		 
	cHtml	+=	'</body>' 																																		 
	cHtml	+=	'</html>' 		
Return(cHtml)

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc(cDescrRel)
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	Local aTotal 	:= { 0, 0, 0, 0, 0, 0, 0, 0, 0 }   
	      
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_FILDOC"))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Tp. Doc."									, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_DOC"   ))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Cidade de Origem"			   			, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","UF"	  										, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Cidade de Destino"	  					, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","UF"								   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Cav. Mec."									, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Frota"										, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Carreta"										, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DA4_NOME"  ))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DTC_DESPRO"))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("B5_ONU"    ))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DY3_CLASSE"))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_NOMREM"))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_NOMDES"))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_NOMDEV"))		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_DATEMI"))		, EX_LEFT		, EX_DATETIME	)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DTY_PRCTRA"))		, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_VALMER"))		, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_PESO"  ))		, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Frete"			   						, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Pedágio"		   							, EX_RIGHT		, EX_NUMBER		) 
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_VALIMP"))		, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório",Alltrim(RetTitle("DT6_VALTOT"))		, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Pedagio Agregado"							, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","Frete Agregado"							, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","% PDG / AGR"								, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","% FRT / AGR"								, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","% GLOBAL"									, EX_RIGHT		, EX_NUMBER		)
	oExcel:AddColumn("Relatório","Relatório","KM"											, EX_RIGHT		, EX_NUMBER		)
	
	For w := 1 to Len(aArray)
				
		oExcel:AddRow("Relatório","Relatório" ,		{ 	aArray[w,01],;
														aArray[w,02],;
														aArray[w,03],;
														aArray[w,04],;
														aArray[w,05],;
														aArray[w,06],;
														aArray[w,07],;
														aArray[w,08],;
														aArray[w,09],;
														aArray[w,10],;
														aArray[w,11],;
														aArray[w,12],;
														aArray[w,13],;
														aArray[w,14],;
														aArray[w,15],;
														aArray[w,16],;
														aArray[w,17],;
														aArray[w,18],;
														aArray[w,19],;
														aArray[w,20],;
														aArray[w,21],;  
														aArray[w,22],;  
														aArray[w,23],; 
														aArray[w,24],;
														aArray[w,25],;
														aArray[w,26],;
														aArray[w,27],;
														aArray[w,28],;
														aArray[w,29],;
														aArray[w,30],;
														aArray[w,31] })	
  	
  		aTotal[01] +=  aArray[w,20]
		aTotal[02] +=  aArray[w,21]
		aTotal[03] +=  aArray[w,22]
		aTotal[04] +=  aArray[w,23]
		aTotal[05] +=  aArray[w,24]
		aTotal[06] +=  aArray[w,25]			
		aTotal[07] +=  aArray[w,26]
		aTotal[08] +=  aArray[w,27]
		aTotal[09] +=  aArray[w,31]  		
  	Next w
  	
  	//Pula linha
  	oExcel:AddRow("Relatório","Relatório" ,		{ 	"","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
  	
  	//Escreve os Totais
  	oExcel:AddRow("Relatório","Relatório" ,		{ 	"TOTAL",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	"",;
  																	aTotal[01],;
  																	aTotal[02],;
  																	aTotal[03],;
  																	aTotal[04],;
  																	aTotal[05],;
  																	aTotal[06],;
  																	aTotal[07],;
  																	aTotal[08],;
  																	"",;
  																	"",;
  																	"",;
  																	aTotal[09] })																

	oExcel:Activate()
	
	if File(cArqTxt)	
		fErase(cArqTxt)
	endif
	
	oExcel:GetXMLFile(cArqTxt)
RETURN()
