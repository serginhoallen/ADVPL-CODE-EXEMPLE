#include "rwmake.ch" 
#include "topconn.ch"

User Function VED118A()
                                                    
/**********************************************************************************************************************************************************
Data...........: 24.02.2006
Descricao…: PROGRAMA PARA MOVIMENTO INTERNOS MODELO 2 - MODULO DE INCLUSAO
***********************************************************************************************************************************************************/
	
	cQry   := ""
	cQry += "SELECT MAX(D3_DOC) AS DOC FROM SD3010 WHERE D_E_L_E_T_ <> '*' AND D3_DOC >= 'N' "
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	
	TCQUERY cQry NEW ALIAS "QRY"
	
	cDoc 			:= SUBSTR(QRY->DOC,1,1) + STRZERO(VAL(SUBSTR(QRY->DOC,2,5))+1,5)
	cTM				:= space(03)
	cCC				:= '1         '
	cEmissao		:= dDatabase 
	nQuant			:= 0.00

	aInt			:= {} 
	aInternos	:= {} 
	aCabec		:= {}	
	aHeader	:= {}

	AADD(aHeader,{ "Produto" , "D3_COD", "@!"        ,  15, 0, 'EXECBLOCK("VED118P",.F.,.F.)' , "û", "C", "" } )
	AADD(aHeader,{ "Qtde" , "nQuant"   , "@E 999999.99",10,2,'',"û","N","" } )  
	AADD(aHeader,{ "Ordem Produção" , "D3_OP", "@!"        ,  11, 0, 'EXECBLOCK("VED118O",.F.,.F.)' , "û", "C", "" } )
	AADD(aHeader,{ "Local" , "D3_LOCAL", "@!"        ,  02, 0, '' , "û", "C", "" } )	
	
	aCols := {}

	aAdd(aCols,{Space(15),0.00,space(11),space(02),.F.})

	@ 000,000 TO 250,320 DIALOG oDialogo TITLE "Internos 2(Inclusão)"

	@ 005,001 SAY "Docum."
	@ 005,025 GET cDoc Picture "@!" Size 55,10 
	@ 005,082 SAY "TM"
	@ 005,105 GET cTM Picture "@!" Size 55,10 F3 "SF5" valid VED118TM()
	
	@ 017,001 SAY "CC"
	@ 017,025 GET cCC Picture "@!" Size 55,10 F3 "CTT" valid VED118CC()
	@ 017,082 SAY "Dt Mov."
	@ 017,105 GET cEmissao Size 55,10 

	@ 031,001 TO 104,160 MULTILINE MODIFY DELETE
	@ 110,090 BMPBUTTON TYPE 1 ACTION Grava_Mata381()
	@ 110,130 BMPBUTTON TYPE 2 ACTION Close(oDialogo)
	
	ACTIVATE DIALOG oDialogo

Return

Static Function Grava_Mata381()

	Local x
	Local nOpc := 3 // inclusao 
	Private lMsHelpAuto := .t. // se .t. direciona as mensagens de help para o arq. de log
	Private lMsErroAuto := .f. //necessario a criacao, pois sera //atualizado quando houver alguma incosistencia nos parametros
    
	//Buscando o VAL DE SF5
	DbSelectArea("SF5")
	DbSetOrder(1)
	DbSeek(xFilial("SF5")+cTM)
	cVal := SF5->F5_VAL

	//inicia a transacao da rotina automatica	
	Begin Transaction                                

	aCabec := {{"D3_DOC" ,cDoc,Nil},;
					{"D3_TM" ,cTM,Nil},;
					{"D3_CC" ,cCC ,Nil},; 
					{"D3_EMISSAO" ,cEmissao ,Nil}}

	contitens := 0					
	For x := 1 To Len(aCols)
		//BUSCANDO DADOS DO PRODUTO
		if !(aCols[x,5])
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+aCols[x,1])
			cUM 		 := SB1->B1_UM
			cGrupo	 := SB1->B1_GRUPO
			DbSelectArea("SB2")
			DbSetOrder(1)
			DbSeek(xFilial("SB2")+aCols[x,1])		

			aInt := {	{"D3_COD" ,aCols[x,1],Nil},; 
			{"D3_QUANT" ,aCols[x,2],Nil},;
			{"D3_OP" ,aCols[x,3],Nil},;		
			{"D3_LOCAL" ,aCols[x,4],Nil},;		
			{"D3_UM" ,cUM,Nil},;				
			{"D3_GRUPO" ,cGrupo,Nil}}
			//{"D3_CUSTO1" ,nCusto,Nil}}
			aadd(aInternos,aInt)
			contitens++
	    endif
	Next 
	
	if contitens > 0    	
		MSExecAuto({|x,y,z| mata241(x,y,z)},aCabec,aInternos,nOpc) 	
    endif
    
	If lMsErroAuto
		DisarmTransaction()
		break
	EndIf

	End Transaction 

	If lMsErroAuto
		Mostraerro() 
		Return .f.
	EndIf  
	
	Inicializa()

Return .t.             

Static Function Inicializa()

	cQry   := ""
	cQry += "SELECT MAX(D3_DOC) AS DOC FROM SD3010 WHERE D_E_L_E_T_ <> '*' AND D3_DOC >= 'N' "
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	
	TCQUERY cQry NEW ALIAS "QRY"
	
	cDoc 			:= SUBSTR(QRY->DOC,1,1) + STRZERO(VAL(SUBSTR(QRY->DOC,2,5))+1,5)
	cTM				:= space(03)
	cCC				:= space(09)
	cEmissao		:= dDatabase 
	nQuant			:= 0.00 
	aInt				:= {} 
	aInternos		:= {} 
	aCabec			:= {}	
	aCols 			:= {}
	aAdd(aCols,{Space(15),0.00,space(13),space(02),.F.})		
Return

User Function VED118O()
	lRet := .t.
	DbSelectArea("SC2")
	DbSetOrder(1)
	if DbSeek(xFilial("SC2")+D3_OP)
		if !Empty(SC2->C2_DATRF)
			MsgBox("OP já esta encerrada","Veda","INFO")
			lRet := .f.
		endif
	  else
			MsgBox("Não existe OP com este numero","Veda","INFO")
			lRet := .f.  	
	endif
Return(lRet)

//***** VALIDCAO DE PRODUTOS NA GRID PARA VERIFICAR SE EXISTE.
User Function VED118P()

	Local lRet := .T.
    DbSelectArea("SB1")
    DbSetOrder(1)
    if DbSeek(xFilial("SB1")+D3_COD)
		aCols[n,4] := SB1->B1_LOCPAD
	  else        
	  	lRet := .F.
	  	MsgBox("Produto não existe no Cadastro(SB1)","Mov.Internos","INFO")
    endif
	

Return(lRet)

Static Function VED118TM()

	Local lRet := .T.
	DbSelectArea("SF5")
	DbSetOrder(1)
	if !DbSeek(xFilial("SF5")+cTM)
	  	lRet := .F.
	  	MsgBox("Tipo de Movimentação não existe no Cadastro(SF5)","Mov.Internos","INFO")
    endif

Return(lRet)

Static Function VED118CC()

	Local lRet := .T.
	DbSelectArea("CTT")
	DbSetOrder(1)
	if !DbSeek(xFilial("CTT")+cCC)
	  	lRet := .F.
	  	MsgBox("CC não existe no Cadastro(CTT)","Mov.Internos","INFO")
    endif

Return(lRet)