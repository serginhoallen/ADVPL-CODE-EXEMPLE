#Include 'Protheus.ch'
#include 'topconn.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMI70ROT  บAutor  ณ Experfite          บ Data ณ  14/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ p.e. para incluir rotina de numeracao de documentos        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TMI70ROT()

aRotina	:= {{ "Pesquisar"  , "AxPesqui"   , 0, 1  },;  
				 { "Visualizar" , "TMAI70Mnt"  , 0, 2  },;  
				 { "Incluir"    , "TMAI70Mnt"  , 0, 3  },;    
				 { "Alterar"    , "TMAI70Mnt"  , 0, 4  },;    
				 { "Excluir"    , "TMAI70Mnt"  , 0, 5  },;                                                 
				 { "Cancelar"   , "TMAI70Mnt"  , 0, 6  },;  
				 { "Regerar"    , "TMAI70Mnt"  , 0, 4  },;  
				 { "Copiar"  	 , "TMAI70Mnt"  , 0, 4  },; 
				 { "Imprimir"   , aImpRotina   , 0, 8  },;  
				 { "No.Doctos"  , "U_TMI70Sx5" , 0, 9  },;
				 { "Vinc. Sol. CRT"  , "U_VINCSOLC" , 0, 9  },;  
				 { "Legenda"    , "TMAI70Leg"  , 0 ,10 } }  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TMI70Sx5 บAutor  ณ Experfite          บ Data ณ  14/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa rotina que permite trocar a numeracao dos doctos   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TMI70Sx5()

Sx5NumNota(,SuperGetMV("MV_TPNRNFS"))

Return                      
                    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVINCSOLC  บAutor  ณDaniel Tornisielo   บ Data ณ  25/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVincula o N๚mero do CRT na Solicita็ใo de Coleta 	        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
//Foi feito porque o pessoal que lan็a nใo prestava aten็ใo no Agendamento, e ao corrigir o agendamento, bagun็ava-se todo o CRT

User Function VINCSOLC()
	Local oSay1     	:= NIL
	Local oTGet1   	:= NIL
	Local oDlgVin  	:= NIL
	Local oTButton1	:= NIL
	Local oFont			:= NIL
	Local cFilSol		:= Space(5)
	Local cSol 			:= Space(9)
	Local nOp			:= 0
	Local cAliasDIK 	:= GetNextAlias()  
   Local cDIKDOC		:= ""
   Local lContinua	:= .T.
   
   If !Empty(DIK->DIK_NUMSOL)                   
   	Alert("Solicita็ใo de Coleta jแ vinculado com o CRT!")
   	Return()
   EndIf	    
    
	Define Dialog oDlgVin Title "Vincular Solicita็ใo de Coleta ao CRT" From 000,000 To 120,360 Pixel
		oSay1			:= 	TSay():Create(oDlgVin,{ || "Filial :" },08,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(05,60,bSetGet(cFilSol),oDlgVin,050,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oSay2			:= 	TSay():Create(oDlgVin,{ || "N๚mero Solicita็ใo :" },28,05,,oFont,,,,.t.,Nil,)
		oTGet2 		:= 	TGet():New(25,60,bSetGet(cSol),oDlgVin,115,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(45,135,"Ok",oDlgVin,{ || nOp := 1 , iif(ValidVin(cFilSol,cSol),oDlgVin:End(),nOp := 0) },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgVin Centered
	
	If nOp == 1
		BeginSQL Alias cAliasDIK
			SELECT 
				DIK_DOC 	 	
			FROM 
				%TABLE:DIK% DIK
			WHERE
	  			DIK.%NOTDEL% AND 
	  			DIK_NUMSOL = %Exp:cSol%
		EndSQL
	
		(cAliasDIK)->(DbGoTop())
		While (cAliasDIK)->(!Eof())
			cDIKDOC := (cAliasDIK)->DIK_DOC
			(cAliasDIK)->(dbSkip())
		EndDo
		(cAliasDIK)->(dbCloseArea())
	 
		If !empty(cDIKDOC) .And. !MsgYesNo("Solicita็ใo jแ vinculada ao documento " + AllTrim(cDIKDOC) + ". Deseja continuar?")
			lContinua := .F.
		EndIf
		
		If lContinua
			Reclock("DIK",.F.)		
				DIK->DIK_FILCFS := cFilSol
				DIK->DIK_NUMSOL := cSol
				DIK->DIK_DATCOL := date()
				DIK->DIK_HORCOL := StrTran(time(), ":", "" )
			MsUnLock("DIK") 
			
			//DIK->DIK_LOTNFC 
			
			DTC->(dbSetOrder(1))
			If DTC->(dbSeek(DIK->DIK_FILIAL+DIK->DIK_FILORI+DIK->DIK_LOTNFC)) 
				Reclock("DTC",.F.)
					DTC->DTC_FILCFS 	:= cFilSol
					DTC->DTC_NUMSOL	:= cSol
				MsUnLock("DTC")
			EndIf
		EndIf
	EndIf         
Return() 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidVin  บAutor  ณDaniel Tornisielo   บ Data ณ  25/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ																	 	        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Static Function ValidVin(cFilSol,cSol)
	Local lRet := .F.
	
	lRet := !Empty(Posicione('DT5',1,cFilSol+cFilSol+cSol,'DT5_NUMSOL'))
	
	If !lRet 
		Alert("Solicita็ใo de Coleta nใo encontrada!")
	EndIf

Return(lRet)   