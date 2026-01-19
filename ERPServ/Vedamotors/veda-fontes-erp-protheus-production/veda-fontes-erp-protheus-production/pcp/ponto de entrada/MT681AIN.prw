#include "protheus.ch"
#include "topconn.ch"        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT681AIN  บAutor  ณMicrosiga           บ Data ณ  03/15/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PE para alterar tipo de apontamento de produ็ใo no portal  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MT681AIN()
************************
Local _aArea := GetArea()

/// Inicio altera็ใo CE7 Fabricio
/* ///Fabricio 28/05/20
If cEmpAnt=="01".and.Type("_CE7cPT")<>"U"   //// 	Tipo do apontamento selecionado no portal (Total ou Parcial)
   Reclock("SH6",.F.)
///   SH6->H6_PT:="P"            
   SH6->H6_PT:=_CE7cPT
   SH6->(MSUnlock())
Endif
*/
//// Final altera็ใo CE7 Fabricio

Return


/*->>> Desabilitado por Fabricio Cargnin em 15/03/2017 : Rotina de retrabalho modelo antigo


        varinfo("MV_PAR01",MV_PAR01)
        varinfo("MV_PAR02",MV_PAR02)
        varinfo("MV_PAR03",MV_PAR03)
        varinfo("MV_PAR04",MV_PAR04)
        varinfo("MV_PAR05",MV_PAR05)
        varinfo("MV_PAR06",MV_PAR06)
        varinfo("MV_PAR07",MV_PAR07)
        varinfo("MV_PAR08",MV_PAR08)
        varinfo("MV_PAR09",MV_PAR09)

//Fazer backup dos parametros
xMV_PAR01 := mv_par01
xMV_PAR02 := mv_par02
xMV_PAR03 := mv_par03
xMV_PAR04 := mv_par04
xMV_PAR05 := mv_par05
xMV_PAR06 := mv_par06
xMV_PAR07 := mv_par07
xMV_PAR08 := mv_par08
xMV_PAR09 := mv_par09

if SH6->H6_APT == 'S'
	private l250auto:=.T.
	
	MsAguarde({|lEnd| c2Aprv( SH6->H6_OP ) },"Aguarde...","Apontamento com Aproveitamento - parte 1",.T.)
	//MsAguarde({|lEnd| c2CalcApr( SH6->H6_OP, SH6->H6_PRODUTO, SH6->H6_QTDPROD ) },"Aguarde...","Apontamento com Aproveitamento - parte 2",.T.)
	
	//c2Aprv( SH6->H6_OP )
	//c2CalcApr( SH6->H6_OP, SH6->H6_PRODUTO, SH6->H6_QTDPROD )
Endif


//Fazer backup dos parametros
MV_PAR01 := xMV_PAR01
MV_PAR02 := xMV_PAR02
MV_PAR03 := xMV_PAR03
MV_PAR04 := xMV_PAR04
MV_PAR05 := xMV_PAR05
MV_PAR06 := xMV_PAR06
MV_PAR07 := xMV_PAR07
MV_PAR08 := xMV_PAR08
MV_PAR09 := xMV_PAR09

RestArea(_aArea)





//*** VERIFICA SE O APONTAMENTO ษ COM APROVEITAMENTO
//*** SE FOR EXCLUI O EMPENHO SD4
//*** E REGISTRA UM MOVIMENTO EM SD3 COM APR-GERAL
Static Function c2Aprv( cOp )

Local lMsHelpAuto := .t. 	// se .t. direciona as mensagens de help para o arq. de log
Local lMsErroAuto := .f.	//necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros
	
		aEmp := {}
		
		cQry := ""
		cQry += "SELECT D4_COD FROM SD4010, SB1010 "
		cQry += "WHERE SD4010.D_E_L_E_T_ <> '*' AND SB1010.D_E_L_E_T_ <>'*'  "
		cQry += "AND B1_FILIAL = '" + xFilial("SB1") + "' AND D4_FILIAL = '" +  xFilial("SD4") + "'  "
		cQry += "AND B1_COD    = D4_COD  "
		cQry += "AND B1_TIPO   = 'MP' "
		cQry += "AND D4_OP = '" + cOp + "' "
		
		If Select("QRY") <> 0
			dbSelectArea("QRY")
			dbCloseArea("QRY")
		Endif	
		
		TCQUERY cQry NEW ALIAS "QRY"	
		
		DbSelectArea("QRY")
		DbGotop()
		
		//**** VERIFICA SE POSSUI EMPENHOS PARA ESTA OP COM MP AINDA NรO EXCLUอDAS
		//*** SE EXISTIR EXCLUI
		While !EOF()
		   conout(QRY->D4_COD+' - '+cOp)
			Begin Transaction 
				aEmp := {	{"D4_FILIAL" ,xFilial("SD4") ,Nil},;
					     	{"D4_COD" ,QRY->D4_COD,Nil},;
							{"D4_OP" ,cOp,Nil}}
					   	
				MSExecAuto({|x,y| mata380(x,y)},aEmp,5) 

				If lMsErroAuto
					DisarmTransaction()
					break
				EndIf

			End Transaction 

			If lMsErroAuto
				Mostraerro() 
				Return .f.
			EndIf 		
		    
			DbSelectArea("QRY")
			DbSkip()
		End
		//***********************************************************************************************************************************
Return

//**** CALCULA A QUANTIDADE E O VALOR PARA O PRODUTO APR-GERAL UTILIZADO PARA
//**** APONTAMENTOS COM APROVEITAMENTO
Static Function c2CalcApr( cOP, cProduto, nQtdProd )

	cQry :=  ""
	cQry += "SELECT G1_COD, G1_QUANT, G1_COMP, B1_CUSTD  FROM SG1010, SB1010 "
	cQry += "WHERE SG1010.D_E_L_E_T_ <> '*' AND SB1010.D_E_L_E_T_ <> '*' AND "
	cQry += "G1_COD = '" + cProduto + "' "
	cQry += "AND G1_FILIAL = '" + xFilial("SG1") + "' "
	cQry += "AND G1_COMP = B1_COD "
	cQry += "AND B1_TIPO = 'MP' "
	cQry += "AND G1_FILIAL = B1_FILIAL "
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	                                                    
	
	TCQUERY cQry NEW ALIAS "QRY"	
	
	DbSelectArea("QRY")
	DbGotop()		
	
	While !EOF()
		conout(QRY->G1_COMP +' - '+str(QRY->G1_QUANT,5,2)+' - '+cOP)
		GeraSD3( QRY->G1_COMP, QRY->G1_QUANT, QRY->B1_CUSTD, cOP, nQtdProd)		
		DbSelectArea("QRY")
		DbSkip()
	End
	
Return


Static Function GeraSD3(COMP,QUANTCOMP,CUSTDCOMP,OP,nQtdProd)
    
	Local _nOpc	:= 3 // inclusao
	Local lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
	Local lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros
	
	cOpSD3			:= space(11)
	nCusto1		:= CUSTDCOMP * QUANTCOMP * nQtdProd  //OBTEM-SE O CUSTO STANDARD PARA A MP EM QUESTรO
	cLocPadAPR		:= ""
	cGrupoAPR		:= ""
	cUMAPR			:= ""
	
	SB1->(DbSetOrder(1))
	if SB1->(DbSeek(xFilial("SB1")+'APR-GERAL'))
		nCusAPR 		:= SB1->B1_CUSTD	
		cLocPadAPR		:= SB1->B1_LOCPAD
		cGrupoAPR		:= SB1->B1_GRUPO
		cUMAPR			:= SB1->B1_UM
	else
		nCusAPR := 0			
	endif 
	
	if nCusAPR > 0
		nQuantAPR	:= nCusto1 /  nCusAPR
	else
		nQuantAPR   := 1	
	endif                  
		

	//******************** E N T R A D A  ****************************
	//BUSCA O ULTIMO DOC  PARA INCREMENTAR 1	
	cQry   := ""
	cQry += "SELECT MAX(D3_DOC) AS DOC FROM SD3010 WHERE D_E_L_E_T_ <> '*' AND D3_DOC >= 'N' "
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	TCQUERY cQry NEW ALIAS "QRY"
	cDoc 			:= SUBSTR(QRY->DOC,1,1) + STRZERO(VAL(SUBSTR(QRY->DOC,2,5))+1,5)		

	cCC				:= '2901      '//'1         '
	cEmissao		:= dDatabase 
 
	//INCLUINDO EM SD3 ******* ENTRADA
	lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
	lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros
	
	aInt		:= {} 
	aInternos	:= {} 
	aCabec		:= {}	
	aHeader	:= {}
	
	//inicia a transacao da rotina automatica	
	Begin Transaction                                

	aCabec := {{"D3_FILIAL" ,xFilial("SD3"),Nil},;  
					{"D3_DOC" ,cDoc,Nil},;
					{"D3_TM" ,'009',Nil},; //** AQUI
					{"D3_CC" ,cCC ,Nil},; 
					{"D3_EMISSAO" ,cEmissao,Nil}}

	aInt := {	{"D3_COD" ,'APR-GERAL',Nil},; 
			{"D3_QUANT" ,nQuantAPR,Nil},; //{"D3_QUANT2" ,nQuantAPR,Nil},; //Adicionado por Fabricio E. Reche
			{"D3_CUSTO1" ,nCusto1,Nil},;
			{"D3_OP" ,cOpSD3,Nil},;		
			{"D3_LOCAL" ,cLocPadAPR,Nil},;		
			{"D3_UM" ,cUMAPR,Nil},;				
			{"D3_GRUPO" ,cGrupoAPR,Nil}}
	
	aadd(aInternos,aInt)

	MSExecAuto({|x,y,z| mata241(x,y,z)},aCabec,aInternos,_nOpc) 	
    
	If lMsErroAuto
		DisarmTransaction()
		break
	EndIf

	End Transaction 

	If lMsErroAuto
		Mostraerro() 
		Return .f.
	EndIf 	
	//FIM INCLUSAO SD3
	//***************************** FIM ENTRADA ***************************


	//***       S A อ D A   *************************************
	//BUSCA O ULTIMO DOC  PARA INCREMENTAR 1	
	cQry   := ""
	cQry += "SELECT MAX(D3_DOC) AS DOC FROM SD3010 WHERE D_E_L_E_T_ <> '*' AND D3_DOC >= 'N' "
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	TCQUERY cQry NEW ALIAS "QRY"
	cDoc 			:= SUBSTR(QRY->DOC,1,1) + STRZERO(VAL(SUBSTR(QRY->DOC,2,5))+1,5)		
	

	cCC			:= '2901      '//'1         '
	cEmissao	:= dDatabase 
    cOpSD3		:= OP
	
	//INCLUINDO EM SD3 ******* SAIDA
	lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
	lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros
	
	
	aInt		:= {} 
	aInternos	:= {} 
	aCabec		:= {}	
	aHeader	:= {}
	
	//inicia a transacao da rotina automatica	
	Begin Transaction                                

	aCabec := {{"D3_FILIAL" ,xFilial("SD3"),Nil},;  
					{"D3_DOC" ,cDoc,Nil},;
					{"D3_TM" ,'998',Nil},;  //** AQUI
					{"D3_CC" ,cCC ,Nil},; 
					{"D3_EMISSAO" ,cEmissao,Nil}}

	aInt := {	{"D3_COD" ,'APR-GERAL',Nil},; 
				{"D3_QUANT" ,nQuantAPR,Nil},; //{"D3_QUANT2" ,nQuantAPR,Nil},; //Adicionado por Fabricio E. Reche
				{"D3_CUSTO1" ,nCusto1,Nil},;
				{"D3_OP" ,cOpSD3,Nil},;		
				{"D3_LOCAL" ,cLocPadAPR,Nil},;		
				{"D3_UM" ,cUMAPR,Nil},;		 
				{"D3_GRUPO" ,cGrupoAPR,Nil}}
   
   aadd(aInternos,aInt)

	MSExecAuto({|x,y,z| mata241(x,y,z)},aCabec,aInternos,_nOpc) 	
    
	If lMsErroAuto
		DisarmTransaction()
		break
	EndIf

	End Transaction 

	If lMsErroAuto
		Mostraerro() 
		Return .f.
	EndIf 	
	
	cDocSD3 := cDoc
	
	//FIM INCLUSAO SD3
	//***************************** FIM S A อ D A ***************************
			
Return 
*/