#include "rwmake.ch"
#Include "topconn.ch"  
#DEFINE CRLF CHR(13)+CHR(10)

User Function K_IntAdvSus(aParam)

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("IntAdvSus2"+SPACE(10),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia 

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]

EndIf

If !_lJob 

	Private lAbortPrint := .F.
	Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("InterGrall x Protheus") 
	
	Aadd(aRegs,{cPerg,"01","Caminho Arq ?","","","mv_ch1","C",050,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	
	ValidPerg(aRegs,cPerg)    
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("InterGrall x Protheus -->> Advertencia e Suspensao "))  
	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
		
	FormBatch( cCadastro, aSays, aButtons )
		
	If nOpca == 1
		Processa({|lEnd| GeraArq(),"Geracao"})
	Endif
	
Else 

   GeraArq(_lJob, _cEmp, _cFil)

EndIF

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraArq    ³ Autor ³                     ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraArq()

Local cMat_
Local aFunc     	:= {}      
Local cChvNew 		:= ""     
Private aRetArq_ 	:= {}        
Private aNewFunc 	:= {}
Private cArqAtu   	:= ""//alltrim(mv_par01)
Private cName__	 := "konecta_advertencia_env"+dtos(date())+"_001.TxT"      
private nQtd__ := 0

If !_lJob 
	cArqAtu := AllTrim(mv_par01) 
Else                 
	cArqAtu := "\system\integracao\remessa\"+cName__
EndIF

If !_lJob 
	      
	If !File(cArqAtu)
    	Help(" ",1,"A210NOPEN")
	 	Return
	Endif

Else

	If !File(cArqAtu) 
		ConOut("Arquivo "+cArqAtu+" , nao localizado !")
	 	Return       
	Else
		RpcSetEnv(_cEmp, _cFil,, 'GPE' )   
	Endif
	
EndIf       

FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() // Posiciona no inicio do arquivo texto
Private aFunc := {}

While !FT_FEOF()

			IncProc()

			//-- Verifica se a linha atual esta vazia
			If Empty(AllTrim(FT_FREADLN()))
				FT_FSKIP()
				Loop
			EndIf
			
			__cEDILinTxt := FT_FREADLN()   
			     
			aAdD(aFunc,{Separa(__cEDILinTxt,";")	})   
			
			nQtd__++
			
			/*
			  1 - PEDIDO
			  2 - DATA
			  3 - FILIAL
			  4 - MATRICULA
			  5 - NOME
			  6 - CPF	
			  7 - TIPO (2=ADVERTENCIA/3=SUSPENSAO)
			  8 - CODIGO
			  9 - DESCRICAO
			  		
			*/
						
			FT_FSKIP()   
EndDo
FT_FUSE()   

dbSelectArea("SZU")
dbSetOrder(1)  //FILIAL+MATRICULA
dbGoTop()

For n := 1 to Len(aFunc) 

	cChvNew := aFunc[N,1,3]+aFunc[N,1,4]+aFunc[N,1,2]	//FILIAL+MATRICULA+DATA

    If SZU->(DbSeek(cChvNew) ) 
    
    	aaDD(aRetArq_,{aFunc[N,1,1],aFunc[N,1,6],aFunc[N,1,5],"2","Advertencia/Suspensao ja integrada"}) //PEDIDO + CPF + NOME + STATUS (1=SIM/2=NAO) + MOTIVO
    
    Else	
    			 
	   	aaDD(aNewFunc,{aFunc[N,1,3],aFunc[N,1,4],StoD(aFunc[N,1,2]),aFunc[N,1,5],aFunc[N,1,7],aFunc[N,1,8],aFunc[N,1,9],aFunc[N,1,1] })//FILIAL+MATRICULA+DATA(xx/xx/xxxx)+NOME+TIPO+CODIGO+MOTIVO+PEDIDO
	   	aaDD(aRetArq_,{aFunc[N,1,1],aFunc[N,1,6],aFunc[N,1,5],"1","Funcionario processado",aFunc[N,1,3],aFunc[N,1,4]}) //PEDIDO + CPF + NOME + STATUS (1=SIM/2=NAO) + MOTIVO + FILIAL + MATRICULA   	    	
     	
    EndIF

Next n

If Len(aNewFunc) > 0 
	fIntAnot__() 
	MsgAlert("Rotina conluida !")
EndIf   

If Len(aRetArq_) > 0 
	fGerRet__() 
EndIf 

Return

Static Function fIntAnot__()

Local xn := 0 
Local cChvSZU_ := ""    

dbSelectArea("SZU")
dbSetOrder(1)
dbGoTop()

For xn := 1 To Len(aNewFunc)

	cChvSZU_ := aNewFunc[xn,1] + aNewFunc[xn,2] + DtoS(aNewFunc[xn,3])

	If !SZU->(DbSeek(cChvSZU_) )  
		RecLock("SZU",.T.)   
			SZU->ZU_FILIAL	:= aNewFunc[xn,1]
			SZU->ZU_MAT		:= aNewFunc[xn,2]
			SZU->ZU_NOME	:= aNewFunc[xn,4]
			SZU->ZU_DTANOTA := aNewFunc[xn,3]
			SZU->ZU_TPANOTA := aNewFunc[xn,5]
			SZU->ZU_COD		:= aNewFunc[xn,6]
			SZU->ZU_DESANOT := aNewFunc[xn,7]
			SZU->ZU_NRANOTA := "0000000001"
			SZU->ZU_XPED	:= aNewFunc[xn,8]
       	SZU->(MsUnLock())
	EndIf    

Next

Return

Static Function fGerRet__()     

Local nRet := 0 
Private cAqRet__ := "\system\integracao\retorno\tmp_konecta_retorno_advertencia_"+dtos(date())+"_001.txt"    

    
If !_lJob 
	
	If File(cAqRet__)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf 
	
	If nRet = 2
		Return Nil
	EndIF
   
Else
	If File(cAqRet__) 
		ConOut("Arquivo "+cAqRet__+" , ja existente !")
	 	Return  
	EndIf
EndIf
                   
nHandle	:= FCREATE(cAqRet__)

IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	Aviso( "Atencao", cMsg, { "OK" } ) 
    Return
EndIF

aSort(aRetArq_,,,{ |x,y| x[1] < y[1] })  

For x := 1 To Len(aRetArq_)

//	Fwrite(nHandle,aRetArq_[x,6]+";"+aRetArq_[x,7]+";"+aRetArq_[x,1]+";"+aRetArq_[x,2]+";"+aRetArq_[x,3]+";"+aRetArq_[x,4]+";"+aRetArq_[x,5]+CHR(13)+CHR(10))
	Fwrite(nHandle,aRetArq_[x,1]+";"+aRetArq_[x,2]+";"+aRetArq_[x,3]+";"+aRetArq_[x,4]+";"+aRetArq_[x,5]+CHR(13)+CHR(10))
Next

Fclose(nHandle)
fAjusArq_() //Funcao para Ajustar o Arquivo de Retorno
fAjRem_()	//Funcao para Ajustar o Arquivo de Remessa

Return

Static Function fAjusArq_()

Local cPath__ :=  "\system\integracao\retorno\konecta_retorno_advertencia_"+dtos(date())+"_001.txt"      

	fRename(cAqRet__,cPath__)

Return     

Static Function fAjRem_()               

Local cRem_ := "\system\integracao\remessa\processadas\konecta_advertencia_env"+dtos(date())+"_001.TxT"

	//Processo 01 - Arquivo Movido para pasta PROCESSADAS com Sucesso
	fRename(cArqAtu,cRem_)  

	//Processo 02 - Arquivo Excluido da pasta REMESSA com Sucesso   
	fErase(cArqAtu)
	
	fEnvEmail__()

Return         

Static Function fEnvEmail__()

Local aArea__		:= GetArea()      
Private cMailServer	:= GetMv("MV_RELSERV")n
Private cMailConta 	:= GetMv("MV_RELACNT")
Private cMailSenha 	:= GetMv("MV_RELPSW")
Private cDestin_		:= GetMv("MV_XEMAIL")
Private cAssunto		:= "Advertencia - InterGrall x Protheus"
Private cMsg_			:= ""
Private nHora			:= Val(Substr(Time(),1,2))

If nHora >= 6 .And. nHora <= 12
	cMsg_ := "Bom Dia !" + CRLF + CRLF
ElseIf nHora >= 13 .And. nHora <= 18
	cMsg_ := "Boa Tarde !" + CRLF + CRLF
Else
	cMsg_ := "Boa Noite !" + CRLF + CRLF
EndiF                      

cMsg_ += "Arquivo Lido -->> " + cName__ + CRLF
cMsg_ += "Quantidade de Registros Processados -->> " + AllTrim(Str(nQtd__)) + CRLF 
cMsg_ += "Data do Processamento -->> " + DtoC(date()) + CRLF 
cMsg_ += "Hora do Processamento -->> " + Substr(Time(),1,8) + CRLF + CRLF + CRLF 

cMsg_ += "EMAIL ENVIADO AUTOMATICAMENTE PELO SISTEMA PROTHEUS. POR FAVOR, NAO RESPONDER !"
//Funcao responsavel por encaminhar os Emails
GpeMail(cAssunto,cMsg_,cDestin_)

RestArea(aArea__)
Return