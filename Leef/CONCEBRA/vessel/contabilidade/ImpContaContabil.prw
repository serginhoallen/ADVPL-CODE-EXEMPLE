#INCLUDE "totvs.ch"
#INCLUDE "topconn.ch"

//Exemplo de rotina automática para inclusão de contas contábeis no ambiente Contabilidade Gerencial (SigaCTB).
/// ROTINA AUTOMATICA - INCLUSAO DE CONTA CONTABIL CTB

User Function ImpContaContabil()

Local cQry	   := '' 

cQry	+= " SELECT LTRIM(RTRIM(CT1_CONTA)) AS CT1_CONTA,  LTRIM(RTRIM(CT1_DESC01)) CT1_DESC01, "
cQry	+= "	 LTRIM(RTRIM(CT1_CLASSE)) AS CT1_CLASSE, LTRIM(RTRIM(CT1_NORMAL)) AS CT1_NORMAL, LTRIM(RTRIM(CT1_CTASUP)) AS CT1_CTASUP "
cQry	+= " FROM CT1VESSEL "
cQry := ChangeQuery(cQry)
if Select("TRB") > 0
	TRB->(DbCloseArea())
endif

TcQuery cQry New Alias "TRB"
dbSelectArea("TRB")
TRB->(dbGoTop())

Processa( {|| ImpCT1() }, "Aguarde...", "Gravando registros...",.F.)

TRB->(DbCloseArea())

Return


Static Function ImpCT1()
Local nX,nY
Local _lOk 	   := .T.
Local aRecSX7  := {}
Local aItens   := {}
Local aCab	   := {}
Private lMsErroAuto := .F.

/* { {'CT1_CONTA' ,"9" ,NIL},;                 
				{'CT1_DESC01' ,'CONTAS DE RESULTADO' ,NIL},;                 
				{'CT1_CLASSE' ,'2' ,NIL},;                 
				{'CT1_NORMAL' , '1' ,NIL} }

aAdd(aItens,{  {'CVD_FILIAL'  	,CVD->(xFilial('CVD'))   , NIL},;               
			   {'CVD_CONTA'  	,PadR('9',Len(CVD->CVD_CONTA))   , NIL},;                
			   {'CVD_ENTREF' 	,'10'   , NIL},;               
			   {'CVD_CTAREF'  	,PadR('1.01.01.01.00', Len(CVD->CVD_CTAREF)) , NIL},;               
			   {'CVD_TPUTIL'  	,'A' , NIL},;               
			   {'CVD_CODPLA'  	,PadR('000001',Len(CVD->CVD_CODPLA)) , NIL},;               
			   {'CVD_CUSTO'  	,PadR('100',Len(CVD->CVD_CUSTO)) , NIL} } )

*/		

While ! TRB->(EOF())   

	aAdd(aCab, { {'CT1_CONTA' ,TRB->CT1_CONTA ,NIL},;                 
				{'CT1_DESC01' ,UPPER(AllTrim(TRB->CT1_DESC01)) ,NIL},;                 
				{'CT1_CLASSE' , iif(empty(TRB->CT1_CLASSE),'1',AllTrim(TRB->CT1_CLASSE))  ,NIL},;                 
				{'CT1_NORMAL' , iif(empty(TRB->CT1_NORMAL),'1',AllTrim(TRB->CT1_NORMAL)) ,NIL},;
				{'CT1_CTASUP' , TRB->CT1_CTASUP,NIL}} )

	TRB->(DbSkip())

End
				
//necessario jogar para variavel de memoria os campos do acols
For nX := 1 TO Len(aItens)	
	For nY := 1 TO Len(aItens[nX])		
		_SetOwnerPrvt( aItens[nX,nY,1], aItens[nX,nY,2] )	
	Next
Next

//necessario retirar os gatilhos da tabela "CVD" para nao influir na inclusao dos itens da grade
dbSelectArea("SX7")
dbSetOrder(1)
dbSeek("CVD_")
While ! Eof() .And. Left(x7_campo,4) == "CVD_"        
	aAdd(aRecSX7, Recno())   //salva os recnos para recuperar depois da msexecauto        
	Reclock("SX7", .F.)    
	dbDelete()    
	MsUnlock()    	
	dbSkip()
EndDo
	
For nI := 1 to Len(aCab)	
	
	MSExecAuto( {|X,Y,Z| CTBA020(X,Y,Z)} ,aCab[nI] , 3, aItens)
	If lMsErroAuto <> Nil 	
		If !lMsErroAuto		
			_lOk := .T.	
		
			conout('Inclusão da conta com sucesso!')	
			If !IsBlind()			
			  //	MsgInfo('Inclusão com sucesso!')		
			EndIf	
		Else		
			_lOk := .F.		
			If !IsBlind()      		
				MostraErro()        	
				MsgAlert('Erro na inclusao da conta!')		
			Endif	
		EndIf
	EndIf//volta os gatilhos para inclusao manual das amarracoes a conta referencial 

Next

dbSelectArea("SX7")
For nX := 1 TO Len(aRecSX7)	
	dbGoto(aRecSX7[nX])    
	Reclock("SX7", .F.)    
	dbRecall()    
	MsUnlock()
Next
	
Return