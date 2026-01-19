#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIMPCLI
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para importa็ใo dos clientes/prospects              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAutor     ณ 						                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

//Notas:

//Verificar corretamente o nome da tabela do cliente.
//Verificar qual ้ o crit้rio de numera'cao do cliente e ajustar no fonte
//Adicionar os campos desejados  na montagem do array


User Function IMPCLI
//Revisใo 22.07.12

	Private aRet       := {}
	Private cMarca     := GetMark()
	Private aCampos    := {}
	Private aStru      := {}
	Private lEnd       := .F.
	Private nOpcA      := 0
	Private oDlg, oMark

	aAdd( aStru, { 'ZX_OK'		, 'C', 002, 0 } )   
	aAdd( aStru, { 'ZX_CGC'		, 'C', 14, 0 } )	
	aAdd( aStru, { 'ZX_NOME'	, 'C', 40, 0 } )	
	aAdd( aStru, { 'ZX_VEND'	, 'C', 006, 0 } )	
	aAdd( aStru, { 'ZX_EMISSAO'	, 'D', 10, 0 } )		
	
	aAdd( aCampos, { 'ZX_OK'	  	,, ' '          , '' } )
	aAdd( aCampos, { 'ZX_CGC'  		,, 'CGC'   		, '@S14' } )	
	aAdd( aCampos, { 'ZX_NOME' 		,, 'Nome'   	, '@S40' } )	
	aAdd( aCampos, { 'ZX_VEND'   	,, 'Vendedor'   , '@S6' } )		
	aAdd( aCampos, { 'ZX_EMISSAO' 	,, 'Emissao'    , '@D' } )			
	
	
	cFiles     := CriaTrab( aStru, .T. )
	dbUseArea( .T.,, cFiles, 'T_Files', .T. )

	Private _cQuery := "SELECT DISTINCT ZX_CGC, ZX_NOME, ZX_VEND, ZX_EMISSAO "
	_cQuery += "FROM SZX990 "
	_cQuery += "WHERE ZX_STATUS = 'L' AND D_E_L_E_T_ <> '*' "
	_cQuery += "ORDER BY ZX_NOME "

	cArqTempZX:= "SZX_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
	TCQUERY _cQuery ALIAS &cArqTempZX NEW
	dbSelectArea(cArqTempZX) 
	dbgotop() 
	
	While !EOF()
		_ZX_CGC		:= ZX_CGC
	    _ZX_NOME	:= ZX_NOME
	    _ZX_VEND	:= ZX_VEND	    
	    _ZX_EMISSAO	:= STOD(ZX_EMISSAO)
   	  
	    
	    RecLock( "T_Files", .T. )
	    T_Files->ZX_OK		:= ''
	    T_FILES->ZX_CGC		:= _ZX_CGC
	    T_FILES->ZX_NOME	:= _ZX_NOME
	    T_FILES->ZX_VEND	:= _ZX_VEND	    
	    T_FILES->ZX_EMISSAO	:= _ZX_EMISSAO
	    T_Files->( msUnlock() ) 
        
		dbSelectArea(cArqTempZX)
	    DbSkip()
	END
	
	T_Files->( dbGoTop() )
						
	/*ฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
	ฑฑ Declara็ใo de Variaveis Private dos Objetos                             ฑฑ
	ูฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ*/
	SetPrvt("oDlg","oSay1","oSay2","oBrw1","oBtnMarca","oBtnDesmarca")
	
	/*ฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
	ฑฑ Definicao do Dialog e todos os seus componentes.                        ฑฑ
	ูฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ*/
	oDlg       := MSDialog():New( 091,232,492,796,"DW Portal do Representante - Importa็ใo de Prospects",,,.F.,,,,,,.T.,,,.T. )
	oDlg:bInit := {||EnchoiceBar(oDlg,{|| Confirma()},{|| Close(oDlg)},.F.,{})}
	oSay1      := TSay():New( 016,004,{||"Este programa ira importar os prospect do DW Portal do Representante"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,268,008)
	oSay2      := TSay():New( 026,004,{||"Selecione os pedidos desejados e clique no botใo Confirmar"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,268,008)
	oMark := MsSelect():New( "T_Files", "ZX_OK",, aCampos,, cMarca, { 040,004,172,272 } ,,, )
	oMark:oBrowse:Refresh()
	oMark:bAval               := { || ( AferMarca( cMarca ), oMark:oBrowse:Refresh() ) } //manipula o evento de check
	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllMark := .F.
	oBtnMarca  := TButton():New( 176,004,"Selecionar Todos",oDlg,{|| Marca(1)},045,012,,,,.T.,,"",,,,.F. )
	oBtnDesmar := TButton():New( 176,058,"Desmarcar Todos",oDlg,{|| Marca(2)},045,012,,,,.T.,,"",,,,.F. )
	
	oDlg:Activate(,,,.T.)

	dbSelectArea("T_Files")
	dbCloseArea()

Return

Static Function AferMarca( cMarca )
	Local lImport     := T_Files->ZX_OK <> cMarca
	
	RecLock( "T_Files", .F. )
	T_Files->ZX_OK     := if( lImport, cMarca, '' )
	T_Files->( msUnlock() )
  
Return

Static Function Marca( nTipo )
	Local nRecno 
	DbSelectArea("T_Files")
	nRecno := Recno()
	DbGoTop()
	While !Eof()
		RecLock( "T_Files", .F. )
		T_Files->ZX_OK     := if( nTipo==1, cMarca, '' )
		T_Files->( msUnlock() )
		DbSkip()
	End
	DbGoTo(nRecno)  
Return    

Static Function ProxCod()             
	//cQuery := "SELECT TO_CHAR(MAX(A1_COD)+1) AS CODIGO" //ORACLE                       

	cQuery := "SELECT MAX(A1_COD) AS CODIGO"   //MSSQL                       
	cQuery += "FROM "+RetSqlTab("SA1")+" "
	cQuery += "WHERE isnumeric(A1_COD) = 1 AND "+RetSqlCond("SA1")

	cQuery := ChangeQuery(cQuery)
	
	If (Select("TRB") <> 0)
		dbSelectArea("TRB")
	dbCloseArea()
	Endif
	TCQuery cQuery NEW ALIAS "TRB"
    cCod:= Soma1(TRB->CODIGO)
Return(cCod)

Static Function Confirma()
	Private 	cProspects	:= ""
	
	DbSelectArea("T_Files")
	nRecno := Recno()
	DbGoTop()
	While !Eof()
		If T_Files->ZX_OK == cMarca
			If !Empty(cProspects)
				cProspects += ","
			EndIf
			cProspects += "'" + T_Files->ZX_CGC + "'"
		EndIf
		DbSkip()
	End
	dbGoTo(nRecno)
	
	If Empty(cProspects)
		MsgAlert("Selecione pelo menos um prospect")
		Return
	EndIf
	
	
	Processa({|| GeraClientes() },"Gerando os clientes...")
	
	Close(oDlg)
Return

Static Function GeraClientes()

Local   aCab   := {}

Private lMsHelpAuto := .t.  //se .t. direciona as mensagens de help
Private lMsErroAuto := .f.	//atualizado quando houver alguma incosistencia nos parametros

dbSelectArea("SA1")
dbGoTop()

cQry := ""
cQry += "SELECT * "
cQry += "FROM SZX990 " //colocar aqui a tabela conforme a tabela do cliente
cQry += "WHERE ZX_STATUS = 'L' AND D_E_L_E_T_ <> '*' " 
cQry += "AND ZX_CGC IN (" + cProspects + ") "
cQry += "ORDER BY ZX_COD,ZX_LOJA "

If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQry NEW ALIAS "QRY" //executa a consulta e armazena no alias QRY

dbSelectArea("QRY")
dbGoTop()

ProcRegua(RecCount("QRY"))

While QRY->(!EOF())
	
	IncProc()
	

	//cNum := GetSXENum("SA1","A1_COD+A1_LOJA") 	
	//ConfirmSx8("SA1")

	cNum := ProxCod()

	Begin Transaction
	
	aCab := {{"A1_FILIAL",XFILIAL("SA1")	,Nil},;
	{"A1_COD"   	,cNum   		,Nil},;
	{"A1_LOJA"  	,QRY->ZX_LOJA   ,Nil},;
	{"A1_NOME" 		,QRY->ZX_NOME	,Nil},;
	{"A1_NREDUZ"	,QRY->ZX_NREDUZ ,Nil},;
	{"A1_END" 		,QRY->ZX_END	,Nil},;	
	{"A1_TIPO" 		,QRY->ZX_TIPO	,Nil},;	   
	{"A1_CODPAIS" 	,"01058"   		,Nil},;  
	{"A1_IDIOMA" 	,"1"   			,Nil},;
	{"A1_EST" 		,QRY->ZX_EST	,Nil},;	
	{"A1_BAIRRO" 	,QRY->ZX_BAIRRO	,Nil},;	
	{"A1_PAIS" 		,"105"			,Nil},;	
	{"A1_TEL" 		,QRY->ZX_TEL	,Nil},;	
	{"A1_FAX" 		,QRY->ZX_FAX	,Nil},;
	{"A1_CGC" 		,QRY->ZX_CGC	,Nil},;
	{"A1_INSCR" 	,QRY->ZX_INSCR	,Nil},;		
	{"A1_INSCRM" 	,QRY->ZX_INSCRM	,Nil},;
	{"A1_INSCRUR" 	,QRY->ZX_INSCRUR,Nil},;
	{"A1_VEND" 		,QRY->ZX_VEND	,Nil},;		
	{"A1_CEP" 		,QRY->ZX_CEP	,Nil},; 
	{"A1_PESSOA" 	,ALLTRIM(QRY->ZX_PESSOA)	,Nil},;
	{"A1_PFISICA" 	,QRY->ZX_PFISICA,Nil},;
	{"A1_DDD" 		,QRY->ZX_DDD	,Nil},;
	{"A1_DTNASC" 	,stod(QRY->ZX_DTNASC) ,Nil},; 
	{"A1_CONTATO" 	,QRY->ZX_CONTATO,Nil},; 
	{"A1_CARGO1" 	,QRY->ZX_CONCAR,Nil},;
	{"A1_EMAIL" 	,QRY->ZX_EMAIL 	,Nil},; 
	{"A1_HPAGE" 	,QRY->ZX_HPAGE  ,Nil},;
	{"A1_COMPLEM" 	,QRY->ZX_COMPLEM,Nil},;
	{"A1_ENDCOB" 	,QRY->ZX_END	,Nil},; 
	{"A1_CEPC" 		,QRY->ZX_CEP	,Nil},; 
	{"A1_MUNC" 		,QRY->ZX_CODMUN	,Nil},;
	{"A1_ESTC" 		,QRY->ZX_EST	,Nil},;	 
	{"A1_CONTA" 	,"1110010001"	,Nil},;
	{"A1_CTAREC" 	,"1"   			,Nil},;
	{"A1_MSBLQL" 	,QRY->ZX_MSBLQL	,Nil},;
	{"A1_COD_MUN" 	,QRY->ZX_CODMUN	,Nil}}
	
	//INSERIR AQUI OS CAMPOS QUE DESEJA IMPORTAR
	lMsErroAuto := .F.
	
	MSExecAuto({|x,y| MATA030(x,y)},aCab,3)
	
	If lMsErroAuto
		DisarmTransaction()
		Mostraerro()
		Return		
	ELSE
		cQry := ""
		cQry += "UPDATE SZX990 "
		cQry += "SET ZX_STATUS = 'I' "
		cQry += "WHERE ZX_CGC = '" + QRY->ZX_CGC + "'"
		TCSQLEXEC(cQry)	
	EndIf
	
	End Transaction
	
	dbSelectArea("QRY")
	QRY->(dbSkip())
	
Enddo

Return