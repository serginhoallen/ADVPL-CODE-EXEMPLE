#Include 'PROTHEUS.CH'
#Include 'PARMTYPE.CH'


User Function F80GRVFK()

	Local aArea	    := GetArea()
	Local cCgcEmp   := SM0->M0_CGC
	Local cCgcFor   := Posicione("SA2",1,xFilial("SA2")+SE2->(E2_FORNECE+E2_LOJA),"A2_CGC")

	//sugestão parâmetro
	//If cCgcEmp == cCgcFor .And. (SE2->E2_NATUREZ$'3030020031;3030020032;3030020029')

		DoFina100()

	//Endif


	RestArea(aArea)

Return .T.

Static Function DoFina100()

	Local aFINA100          := {}
	Local nErro             := 0
	Local cStrErro          := ''
	Local aErros            := {}

	Private lMsHelpAuto		:= .F.
	Private lMsErroAuto 	:= .F.
	Private lAutoErrNoFile 	:= .T.

	aFINA100 := { {"E5_DATA" ,SE2->E2_EMISSAO    	    ,Nil},;
		{"E5_MOEDA"          ,cvaltoChar(SE2->E2_MOEDA) ,Nil},;
		{"E5_TIPO"   		 ,SE2->E2_TIPO   			,Nil},;
		{"E5_BENEF"   		 ,SE2->E2_NOMFOR   			,Nil},;		
		{"E5_DOCUMEN"   	 ,SE2->E2_NUM   			,Nil},;
		{"E5_NUMERO"   	     ,SE2->E2_NUM   			,Nil},;
		{"E5_PARCELA"   	 ,SE2->E2_PARCELA   		,Nil},;
		{"E5_VALOR"   		 ,nValPadrao   				,Nil},;
		{"E5_NATUREZ" 		 ,SE2->E2_NATUREZ 			,Nil},;
		{"E5_BANCO" 		 ,Alltrim(cBanco)   		,Nil},;
		{"E5_AGENCIA" 		 ,Alltrim(cAgencia) 		,Nil},;
		{"E5_CONTA" 		 ,Alltrim(cConta)   		,Nil},;
		{"E5_VENCTO" 		 ,SE2->E2_VENCREA  			,Nil},;
		{"E5_CCUSTO" 		 ,SE2->E2_CCUSTO  			,Nil},;
		{"E5_HISTOR" 		 ,'teste'/*Alltrim(SE2->E2_HIST)*/     ,Nil}}


	lMsErroAuto := .F.
	MSExecAuto({|x,y,z| FinA100(x,y,z)},0,aFINA100,4)

	If lMsErroAuto

		cStrErro := ""
		aErros 	:= GetAutoGRLog() // retorna o erro encontrado no execauto.
		nErro   := Ascan(aErros, {|x| "INVALIDO" $ alltrim(Upper(x))  } )

		If nErro > 0
			cStrErro += aErros[ nErro ]
		Else
			For nErro := 1 To Len( aErros )

				cStrErro += ( aErros[ nErro ]  )
				fWrite(nHandle,  cStrErro + Chr(13) + Chr(10))
			Next nErro

		EndIf

		cStrErro := Alltrim(cStrErro)

		MsgAlert("Falha na geração do MOVIMENTO DE ENTRADA" + cStrErro)

	Else

		MsgAlert("Movto. Bancario Receber incluido com sucesso !!!")

	EndIf

Return
