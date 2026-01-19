#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍLÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para importação de pedidos de venda.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAutor     ³ 					                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
              


/*

=====================================================
Documentação:
Data inicial: 12/03/2012
Desenvolvedor: Raimundo Feitosa
Historico:

          
Cuidados:

Essa rotina importa pedidos a partir de uma seleção pelo usuario. Deve-se
observar os campos que por ventura sejam de preenchimento obrigatório na estrutura
do cliente, caso tenha campos com essa situação os mesmos devem ser preenchidos 
com conteudos a partir da tarefa de "inicializador padrão" do sistema ou devem ser
incluidos no Array de montagem dos campos.

A partir da confirmação da seleção pelo usuario o sistem fará a gravação dos campos
recebidos atraves da rotina padrão MATA410.

Caso algum campo do sistema esteja com preenchimento indevido e/ou faltante sera
exibido a tela padrão apontando o campo.

A determinação da tabela de pedidos do portal do representante esta definido nessa
rotina como SZW, porém deve-se verificar a disponibilidade na base do cliente e
alterar se for necessario.

Importante: para cada cliente deve-se observar qual o criterio de numeração dos pedidos
a rotina esta estruturada de forma a pegar o formato padrão do sistema gerando sempre
o proximo pedido a partir do ultimo constante nas tabelas SC5/SC6, usando os controladores
SXE/SXF/SX8.

====================================================================================

*/

User Function IMPPED

	Private aRet       := {}
	Private cMarca     := GetMark()
	Private aCampos    := {}
	Private aStru      := {}
	Private lEnd       := .F.
	Private nOpcA      := 0
	Private oDlg, oMark

	aAdd( aStru, { 'ZW_OK'		, 'C', 002, 0 } )   
	aAdd( aStru, { 'ZW_IDPED'	, 'C', 25, 0 } )	
	aAdd( aStru, { 'ZW_CLIENTE'	, 'C', 006, 0 } )	
	aAdd( aStru, { 'ZW_VEND1'	, 'C', 006, 0 } )	
	aAdd( aStru, { 'ZW_EMISSAO'	, 'D', 10, 0 } )
	aAdd( aStru, { 'ZW_PRCVEN'	, 'N', 25, 0 } )		
	
	aAdd( aCampos, { 'ZW_OK'	  ,, 	' '          , '' } )
	aAdd( aCampos, { 'ZW_IDPED'   ,, 	'Pedido'     , '@S14' } )	
	aAdd( aCampos, { 'ZW_CLIENTE' ,, 	'Cliente'    , '@S6' } )	
	aAdd( aCampos, { 'ZW_VEND1'   ,, 	'Vendedor'   , '@S6' } )					
	aAdd( aCampos, { 'ZW_EMISSAO' ,, 	'Emissao'    , '@D' } )
	aAdd( aCampos, { 'ZW_PRCVEN'  ,, 	'Valor Total (R$)'      , '@E 99,999,999.99' } )			
	
	
	cFiles     := CriaTrab( aStru, .T. )
	dbUseArea( .T.,, cFiles, 'T_Files', .T. )

	Private _cQuery := "SELECT ZW_IDPED, ZW_CLIENTE, ZW_VEND1, ZW_EMISSAO, SUM(ZW_PRCVEN*ZW_QTDVEN) AS ZW_PRCVEN "
	_cQuery += "FROM "+RetSqlName('SZW')+" "
	_cQuery += "WHERE ZW_STATUS = 'L' AND D_E_L_E_T_ <> '*' AND ZW_TIPO <> '*' "
	_cQuery += "GROUP BY ZW_IDPED, ZW_CLIENTE, ZW_VEND1, ZW_EMISSAO ORDER BY ZW_IDPED "

	cArqTempZW:= "SZW_"+DTOS(DATE())+Substr(TIME(),1,2)+Substr(TIME(),4,2)+Substr(TIME(),7,2)
	TCQUERY _cQuery ALIAS &cArqTempZW NEW
	dbSelectArea(cArqTempZW) 
	dbgotop() 
	
	While !EOF()
		_ZW_IDPED	:= ZW_IDPED
	    _ZW_CLIENTE	:= ZW_CLIENTE
	    _ZW_VEND1	:= ZW_VEND1	    
	    _ZW_EMISSAO	:= STOD(ZW_EMISSAO)
	    _ZW_PRCVEN	:= ZW_PRCVEN
   	  
	    
	    RecLock( "T_Files", .T. )
	    T_Files->ZW_OK		:= ''
	    T_FILES->ZW_IDPED	:= _ZW_IDPED
	    T_FILES->ZW_CLIENTE	:= _ZW_CLIENTE
	    T_FILES->ZW_VEND1	:= _ZW_VEND1	    
	    T_FILES->ZW_EMISSAO	:= _ZW_EMISSAO
	    T_FILES->ZW_PRCVEN	:= _ZW_PRCVEN
	    T_Files->( msUnlock() ) 
        
		dbSelectArea(cArqTempZW)
	    DbSkip()
	END
	
	T_Files->( dbGoTop() )
						
	/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±± Declaração de Variaveis Private dos Objetos                             ±±
	Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
	SetPrvt("oDlg","oSay1","oSay2","oBrw1","oBtnMarca","oBtnDesmarca")
	
	/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±± Definicao do Dialog e todos os seus componentes.                        ±±
	Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
	oDlg       := MSDialog():New( 091,232,492,796,"DW Portal do Representante - Importação de Pedidos",,,.F.,,,,,,.T.,,,.T. )
	oDlg:bInit := {||EnchoiceBar(oDlg,{|| Confirma()},{|| Close(oDlg)},.F.,{})}
	oSay1      := TSay():New( 016,004,{||"Este programa ira importar os pedidos do DW Portal do Representante"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,268,008)
	oSay2      := TSay():New( 026,004,{||"Selecione os pedidos desejados e clique no botão Confirmar"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,268,008)
	oMark := MsSelect():New( "T_Files", "ZW_OK",, aCampos,, cMarca, { 040,004,172,272 } ,,, )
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
	Local lImport     := T_Files->ZW_OK <> cMarca
	
	RecLock( "T_Files", .F. )
	T_Files->ZW_OK     := if( lImport, cMarca, '' )
	T_Files->( msUnlock() )
  
Return

Static Function Marca( nTipo )
	Local nRecno 
	DbSelectArea("T_Files")
	nRecno := Recno()
	DbGoTop()
	While !Eof()
		RecLock( "T_Files", .F. )
		T_Files->ZW_OK     := if( nTipo==1, cMarca, '' )
		T_Files->( msUnlock() )
		DbSkip()
	End
	DbGoTo(nRecno)  
Return

Static Function Confirma()
	Private 	cPedidos	:= ""
	
	DbSelectArea("T_Files")
	nRecno := Recno()
	DbGoTop()
	While !Eof()
		If T_Files->ZW_OK == cMarca
			If !Empty(cPedidos)
				cPedidos += ","
			EndIf
			cPedidos += "'" + T_Files->ZW_IDPED + "'"
		EndIf
		DbSkip()
	End
	dbGoTo(nRecno)
	
	If Empty(cPedidos)
		MsgAlert("Selecione pelo menos um pedido")
		Return
	EndIf
	
	
	Processa({|| GeraPedidos() },"Gerando os Pedidos...")
	
	Close(oDlg)
Return

Static Function GeraPedidos()

	Local   aCab   := {}
	Local   aItens := {}
	Local 	cPedido
	Local _x
	Private lMsHelpAuto := .t.  
	Private lMsErroAuto := .f.	
	
	
	
	cQry := ""
	cQry += "SELECT ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), ZW_INFAPR)),'') AS ZW_INFAPR_CONVERTIDO, *  "
	cQry += "FROM "+RetSqlName('SZW')+" "
	cQry += "WHERE ZW_STATUS = 'L' AND D_E_L_E_T_ <> '*' AND ZW_TIPO <> '*' " 
	cQry += "AND ZW_IDPED IN (" + cPedidos + ") "
	cQry += "ORDER BY ZW_IDPED,ZW_ITEM "
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif
		
	TCQUERY cQry NEW ALIAS "QRY" 
	
	dbSelectArea("QRY")
	dbGoTop()
	
	ProcRegua(RecCount("QRY"))
	
    cTexto := ''
    aBlqs  := {}
	While !EOF() .And. !Empty(QRY->ZW_IDPED)
			
	    aItens  := {}
		cPedido := QRY->ZW_IDPED
		
		IncProc()
		
		//cNum := GetSxeNum("SC5","C5_NUM")	//aqui ajustar caso o processo de numeracao do cliente seja diferente
		//ConfirmSx8("SC5")					//aqui ajustar caso o processo de numeracao do cliente seja diferente
		
		Begin Transaction
		
		aCab := {; //{"C5_NUM"     ,cNum   		,Nil},; //aqui ajustar caso o processo de numeracao do cliente seja diferente
		{"C5_TIPO"    ,"N"             			,Nil},;
		{"C5_FILIAL"  ,QRY->ZW_FILIAL  			,Nil},;
		{"C5_CLIENTE" ,QRY->ZW_CLIENTE 			,Nil},;
		{"C5_LOJACLI" ,QRY->ZW_LOJACLI 			,Nil},;
		{"C5_TIPOCLI" ,QRY->ZW_TIPOCLI 			,Nil},;
		{"C5_CLIENT" ,QRY->ZW_CLIENT			,Nil},;		
		{"C5_FECENT" ,stod(QRY->ZW_FECENT)		,Nil},;
		{"C5_LOJAENT" ,QRY->ZW_LOJACLI 			,Nil},;
		{"C5_CONDPAG" ,QRY->ZW_CONDPAG 			,Nil},;
		{"C5_TABELA"  ,QRY->ZW_TABELA  			,Nil},;
		{"C5_VEND1"   ,QRY->ZW_VEND1   			,Nil},;
		{"C5_VEND2"   ,QRY->ZW_VEND2   			,Nil},;
		{"C5_VEND3"   ,QRY->ZW_VEND3   			,Nil},;
		{"C5_VEND4"   ,QRY->ZW_VEND5   			,Nil},;
		{"C5_VEND5"   ,QRY->ZW_VEND5   			,Nil},;		
		{"C5_COMIS1"  ,QRY->ZW_COMIS1  			,Nil},;
		{"C5_COMIS2"  ,QRY->ZW_COMIS2  			,Nil},; 
		{"C5_COMIS3"  ,QRY->ZW_COMIS3  			,Nil},;
		{"C5_COMIS4"  ,QRY->ZW_COMIS4  			,Nil},;				
		{"C5_COMIS5"  ,QRY->ZW_COMIS5  			,Nil},;
		{"C5_DESC1"  ,QRY->ZW_DESC1  			,Nil},;		
		{"C5_DESC2"  ,QRY->ZW_DESC2  			,Nil},;		
		{"C5_DESC3"  ,QRY->ZW_DESC3  			,Nil},;		
		{"C5_DESC4"  ,QRY->ZW_DESC4  			,Nil},;	
		{"C5_DESCAV"  ,QRY->ZW_DESCONT 			,Nil},;			
		{"C5_EMISSAO" ,stod(QRY->ZW_EMISSAO) 	,Nil},;         
		{"C5_TPFRETE" ,QRY->ZW_TPFRETE   		,Nil},;
		{"C5_DESPESA" ,QRY->ZW_DESPESA  		,Nil},;	     
		{"C5_TRANSP"  ,QRY->ZW_TRANSP			,Nil},; 
		{"C5_DESPESA"  ,QRY->ZW_DESPESA			,Nil},; 
		{"C5_PEDCLI"  ,QRY->ZW_PEDCLI			,Nil},; 	  		
		{"C5_INFAPR"  ,QRY->ZW_INFAPR_CONVERTIDO,Nil},; 
		{"C5_ORIGEM"  ,"PTN"					,Nil},;
		{"C5_DWIDPED"  ,cPedido					,Nil}}   //,;
		//{"C5_MENPED"  ,QRY->ZW_MENNOTA			,Nil}}
		

			_msg := QRY->ZW_MENNOTA
			
			While cPedido == QRY->ZW_IDPED .and. !EOF()
			
				cItem   := QRY->ZW_ITEM
				
				/* Verificacao se produto esta bloqueado ou nao */
				cBlq := Posicione('SB1',1,xFilial('SB1')+QRY->ZW_PRODUTO,'B1_MSBLQL')
				if cBlq == '1'
					cTexto += '==> Pedido: '+ QRY->ZW_IDPED +'  -  Produto Bloqueado: '+QRY->ZW_PRODUTO+CHR(13)+CHR(10)
					aadd(aBlqs, {QRY->ZW_IDPED, QRY->ZW_FILIAL, QRY->ZW_PRODUTO})
					dbSelectArea("QRY")
					dbSkip()
					loop
				endif
				/* Fim */
				
			    
				cEstLoc := GetMV("MV_ESTADO")
				cEst	:= Posicione("SA1",1,xFilial("SA1")+QRY->ZW_CLIENTE+QRY->ZW_LOJACLI,"A1_EST")
				
				cTes	:= MaTesInt(2,"01",QRY->ZW_CLIENTE,QRY->ZW_LOJACLI,"C",QRY->ZW_PRODUTO,)     
				
				if empty(cTes)
					cTes	:= Posicione("SB1",1,xFilial("SB1")+QRY->ZW_PRODUTO,"B1_TS")
				endif	
				
				cCf		:= Posicione("SF4",1,xFilial("SF4")+cTes,"F4_CF")
				cCfop	:= IIF(cEstLoc <> cEst,IIF(cEst=='EX','7'+SubStr(cCf,2,3),'6'+SubStr(cCf,2,3)),'5'+SubStr(cCf,2,3))
				
			   	aItem := {{"C6_ITEM",	QRY->ZW_ITEM   			,Nil},;
				{"C6_PEDCLI",			QRY->ZW_PEDCLI			,Nil},;
				{"C6_PRODUTO",			QRY->ZW_PRODUTO 		,Nil},; 
				{"C6_QTDVEN",			QRY->ZW_QTDVEN  		,Nil},;	
				{"C6_PRCVEN",			QRY->ZW_PRCVEN 			,Nil},; 
				{"C6_UM",				QRY->ZW_UM      		,Nil},; 
				{"C6_TES",				cTes 					,Nil},;	
				{"C6_PRUNIT",			QRY->ZW_PRUNIT  		,Nil},; 	
				{"C6_CF",				cCfop 				    ,Nil}}
//				{"C6_LOCAL",			QRY->ZW_LOCAL		    ,Nil},;	 
				
				IF !EMPTY(QRY->ZW_DESC5)
					aadd(aItem, {"C6_DESCONT",			QRY->ZW_DESC5			,Nil})
					aadd(aItem, {"C6_VDDESGR",			QRY->ZW_DESC5			,Nil})
				ENDIF
				//{"C6_DESCONT",			QRY->ZW_DESC5			,Nil}}

				//{"C6_PRCVEN",			QRY->ZW_PRUNIT 			,Nil},; 
				//{"C6_DESCONT",			QRY->ZW_DESCONT			,Nil},;  	  
				//{"C6_VALDESC",			QRY->ZW_VALDESC			,Nil},;  				
					
				aadd(aItens,aItem)
						
		   		//Marcar Status do Pedido

			dbSelectArea("QRY")
			dbSkip()
					
		Enddo
		
		MSExecAuto({|x,y,z| MATA410(x,y,z)},aCab,aItens,3)//chamada interna para gravação dos pedidos 

		
		If lMsErroAuto
			DisarmTransaction()
		Else

	   		MarcaPedido(cPedido)
			
			//Observacao
			RecLock("SC5",.F.)
    		MSMM(SC5->C5_CODOBS,80,,AllTrim(_msg),1,4,.t.,"SC5","C5_CODOBS")
    		MsUnlock()        
			
		EndIf
		
		End Transaction
		
		If lMsErroAuto
			Mostraerro()
			Return
		EndIf
		
	Enddo

	/* Trata os produtos bloqueados, excluindo da tabela */
	if !empty(len(aBlqs))
	
		cTexto := "Foram encontrados alguns produtos bloqueados que nao foram importados: "+CHR(13)+CHR(10)+cTexto
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		DEFINE MSDIALOG oDlgf TITLE "Importacao de Pedidos - Inconsistencia" From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlgf PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlgf:End() ENABLE OF oDlgf PIXEL
		ACTIVATE MSDIALOG oDlgf CENTER
	
		for _x:=1 to len(aBlqs)
			dbSelectArea('SZW');dbSetorder(1)
			dbSeek(aBlqs[_x][1]+aBlqs[_x][2])
			while !eof() .and. SZW->ZW_FILIAL == aBlqs[_x][2] .and. SZW->ZW_IDPED == aBlqs[_x][1]
				if SZW->ZW_PRODUTO == aBlqs[_x][3]
					reclock('SZW',.F.)
					dbDelete()
					msUnlock('SZW')
				endif
				dbSelectArea('SZW')
				dbskip()
			end
		next
	endif
	/* Fim */

Return  

Static Function MarcaPedido(cPedido,cItem)
	cQry := ""
	cQry += "UPDATE "+RetSqlName('SZW')+" "
	cQry += "SET ZW_STATUS = 'I' "
///	cQry += "WHERE ZW_IDPED IN (" + cPedidos + ") "
	cQry += "WHERE ZW_IDPED IN ('" + cPedido + "') "
   	TCSQLEXEC(cQry)
Return                      


