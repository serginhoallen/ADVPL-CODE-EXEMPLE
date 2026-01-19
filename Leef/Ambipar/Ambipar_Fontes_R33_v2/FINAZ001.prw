#include 'protheus.ch'
#include 'parmtype.ch'

user function FINAZ001()
	Processa( { || fTextProc( ) } )
RETURN()

STATIC FUNCTION fTextProc()
	LOCAL 	aArray 		:= 	{}
	Local	cArquivo	:=	""
	Local 	nNumLinhas		:= 	0
	Local	cTexLine		:=	""
	Local	aInfos			:=	{}
	Local	nLin			:=	-1 // para usar como item
	Local	nI				:=	0
		
	PRIVATE lMsErroAuto := 	.F.

	cArquivo 	:=	cGetFile("Todos (*.csv)|*.csv|","Pesquisa arquivos",0,,.T., GETF_LOCALHARD + GETF_NETWORKDRIVE)
	
	FT_FUSE(cArquivo)                
	FT_FGOTOP() 
	
	nNumLinhas	:= FT_FLastRec() 	
	ProcRegua( nNumLinhas )
	
	FT_FGOTOP() 
	
	While !FT_FEOF()	
		nLin ++
		IncProc()		
		If nLin > 0
			cTexLine := FT_FREADLN()
			//Realiza o tratamento no texto para que a cada existencia de ",", vire uma posicao de array
			cTexLine := StrTran( cTexLine , "." , "" )
			cTexLine := StrTran( cTexLine , "," , "." )
			cTexLine := StrTran( cTexLine , ";" , " ; " )
		
			If Empty(AllTrim(cTexLine))
				FT_FSKIP()
				Loop
			EndIf
		
			//Retirar espaços em brancos antes e depois dos valores
			aInfos := StrTokArr( cTexLine , ";" )
			For nI := 1 to Len(aInfos)
				aInfos[nI] := Alltrim(aInfos[nI])			
			Next nI
			
			aArray := { { "E2_FILIAL"  	, aInfos[1]         , NIL },;
						{ "E2_ORIGEM"   , "FINA050"          , NIL },;
						{ "E2_PREFIXO"  , aInfos[2]            , NIL },;
						{ "E2_NUM"      , aInfos[3]            , NIL },;
						{ "E2_PARCELA"  , aInfos[4]           , NIL },;
						{ "E2_TIPO"     , aInfos[5]              , NIL },;
						{ "E2_NATUREZ"  , aInfos[6]             , NIL },;
						{ "E2_FORNECE"  , aInfos[7]            , NIL },;
						{ "E2_LOJA"  	, aInfos[8]            , NIL },;
						{ "E2_EMISSAO"  , Date()	, NIL },;
						{ "E2_VENCTO"   , CtoD(aInfos[9])		, NIL },;
						{ "E2_VENCREA"	, DataValida(CtoD(aInfos[9]))	,Nil},;						
						{ "E2_VALOR"    , val(aInfos[10])              , NIL },;
						{ "E2_ACRESC"   , val(aInfos[11])              , NIL },; 
						{ "E2_CCD"    	, aInfos[12]              , NIL },;
						{ "E2_ITEMD"   	, aInfos[13]              , NIL },;
						{ "E2_CLVLDB"   , aInfos[14]          , NIL },;
						{ "E2_ZZCHAMA"  , "0000"              , NIL },;
						{ "E2_MOEDA"   	, 1							, Nil	}}
						
						
     		MSExecAuto( { |x,y| Fina050(x,,y) } , aArray , 03 ) 
			//MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			//Fina050(aArray,,03)
		
			If lMsErroAuto
				Alert("Erro na linha:" + Str(nLin))
				MostraErro() 				
			Endif
		EndIf
		FT_FSKIP()	
	endDo 
	FT_FUSE()  
	Alert("fim")
Return

