#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"

User Function KCOPART()

Local cArquivo
Local nOpca := 0
Local aRegs	:={}

Local aSays:={ }, aButtons:= { } 
Private lAbortPrint := .F.
cCadastro := OemToAnsi("Importacao de Co Participacao") 
cPerg     := Substr("XIMPCOPART"+Space(10),1,10)       

Aadd(aRegs,{cPerg,"01","Caminho Arquivo:  ","","","mv_cha","C",030,0,0,"G","NAOVAZIO","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})   
Aadd(aRegs,{cPerg,"02","Competencia (MM/AAAA):  ","","","mv_chb","C",006,0,0,"G","NAOVAZIO","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})   
Aadd(aRegs,{cPerg,"03","Fornecedor       ?","","","mv_chc","N",001,0,0,"C","","mv_par03","1 - Bradesco","","","","","2 - GNDI","","","","","","","","",""})

//ValidPerg(aRegs,cPerg) 
Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Importacao de Co Participacao") )  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
		Processa({|lEnd| Go_Proc__k(),"Importando ..."})
Endif

Return( Nil )

////////////////////////////////////////////////////////////////
// REGRA DA ROTINA DE IMPORTACAO //
////////////////////////////////////////////////////////////////

Static Function Go_Proc__k()

Local cMat_        
Local _newArea		:= GetArea()
Local cArqAtu   	:= alltrim(mv_par01)
Local aFunc     	:= {}      
Local cChvNew 		:= ""     
Local xn			:= 0 
Private aFuncErro 	:= {}        
Private aNewFunc 	:= {}       
Private aFuncErroX 	:= {}
Private cComp__ 	:= Substr(MV_PAR02,3,4) + Substr(MV_PAR02,1,2)
Private cGrv__ 		:= ""
Private nTot__ 		:= 0
Private nTot__x		:= 0     
Private nFornec__	:= MV_PAR03

If ! File(cArqAtu)
    Help(" ",1,"A210NOPEN")
	 Return
Endif

FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() // Posiciona no inicio do arquivo textoadmin	
Private aFunc := {}

While !FT_FEOF()

			IncProc()
			xn++
			//-- Verifica se a linha atual esta vazia
			If Empty(AllTrim(FT_FREADLN()))
				FT_FSKIP()//Caso a linha esteja vazia - pula para a proxima
				Loop
			EndIf
			
			__cEDILinTxt := FT_FREADLN()   
			
			If nFornec__ == 1     
				If Substr(__cEDILinTxt,1,1) == "2" 
					aAdD(aFunc,{Separa(__cEDILinTxt,";")	})
				EndIf        
			ElseIf  nFornec__ == 2 .And. xn > 1                
				aAdD(aFunc,{Separa(__cEDILinTxt,";")	})
			EndIf
			          
			
			FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto   

*-------------------------------------------------*
//REALIZANDO TRATAMENTO PARA ARQUIVO DO BRADESCO// 
*-------------------------------------------------*
If nFornec__ == 1
                                                  
	dbSelectArea("SRA")
	dbOrderNickName("SRACERT")  // RA_NUMERODOCERTIFICADO  
	
	For n := 1 to Len(aFunc) 

		cChvNew := aFunc[N,1,4] // Pesquisa na tabela SRA se existe o Certificado 
	    lGRava 	:= .F.
	    nPos 	:= 0
	    _nVal 	:= 0
	    cGrv__ 	:= "N"
	
	    If SRA->(DbSeek(cChvNew) )     // Pesquisa na tabela SRA se existe o Certificado 		 
	                     
	       While SRA->(!EOF()) .And. (cChvNew  == SRA->RA_CIC)   
	       
	             If SRA->RA_SITFOLH <> "D"      
	             	                                                                                                                                                                                                    
	             	If ( nPos := Ascan(aNewFunc, { |x| SRA->RA_FILIAL+SRA->RA_MAT == X[1] })) > 0 
	             		_nVal := Val(StrTran(aFunc [Npos,1,8],",","."))
						aNewFunc[nPos,4] += _nVal
						nTot__ += _nVal
					Else		
						_nVal := Val(StrTran(aFunc [N,1,8],",","."))
						aAdD(aNewFunc,{SRA->RA_FILIAL+SRA->RA_MAT,SRA->RA_FILIAL,SRA->RA_MAT,_nVal,SRA->RA_NOME})
						cGrv__ := "S"
						nTot__ += _nVal
					EndIf
					
			     EndIf      	
		   
		         SRA->(DbSkip())
	       EndDo
	       
	       If cGrv__ = "N"
	       		aAdD(aFuncErroX,{  "1", cChvNew, Val(StrTran(aFunc [N,1,8],",",".")), "Funcionario demitido" })
	       		nTot__x += Val(StrTran(aFunc [N,1,8],",","."))
	       EndIf
	       
	    Else
	     	
			aAdD(aFuncErroX,{ "2", cChvNew, Val(StrTran(aFunc [N,1,8],",",".")), "Certificado nao localizado" })
	     	nTot__x += Val(StrTran(aFunc [N,1,8],",","."))
	    EndIF

	Next n 

*---------------------------------------------*
//REALIZANDO TRATAMENTO PARA ARQUIVO DO GNDI// 
*---------------------------------------------*
ElseIf nFornec__ == 2
                                                         
	dbSelectArea("SRA")
	dbSetOrder(20)  // RA_CIC+RA_FILIAL+RA_MAT  
	
	For n := 1 to Len(aFunc) 

		cChvNew := StrZero(Val(aFunc[N,1,3]),11) // Pesquisa na tabela SRA se existe o CPF 
	    lGRava 	:= .F.
	    nPos 	:= 0
	    _nVal 	:= 0
	    cGrv__ 	:= "N" 
	    
	    If SRA->(DbSeek(cChvNew) )     // Pesquisa na tabela SRA se existe o CPF 		 
	                     
	       While SRA->(!EOF()) .And. (cChvNew  == SRA->RA_CIC)   
	       
	             If SRA->RA_SITFOLH <> "D"      
	             	                                                                                                                                                                                                    
	             	If ( nPos := Ascan(aNewFunc, { |x| SRA->RA_FILIAL+SRA->RA_MAT == X[1] })) > 0 
	             		_nVal := Val(StrTran(aFunc [Npos,1,5],",","."))
						aNewFunc[nPos,4] += _nVal
						nTot__ += _nVal
					Else		
						_nVal := Val(StrTran(aFunc [N,1,5],",","."))
						aAdD(aNewFunc,{SRA->RA_FILIAL+SRA->RA_MAT,SRA->RA_FILIAL,SRA->RA_MAT,_nVal,SRA->RA_NOME})
						cGrv__ := "S"
						nTot__ += _nVal
					EndIf
					
			     EndIf      	
		   
		         SRA->(DbSkip())
	       EndDo   
	       
	       If cGrv__ = "N"
	       		aAdD(aFuncErroX,{  "1", cChvNew, Val(StrTran(aFunc [N,1,5],",",".")), "Funcionario demitido" })
	       		nTot__x += Val(StrTran(aFunc [N,1,5],",","."))
	       EndIf
	       
	    Else
	     	
			aAdD(aFuncErroX,{ "2", cChvNew, Val(StrTran(aFunc [N,1,5],",",".")), "Cpf nao localizado" })
	     	nTot__x += Val(StrTran(aFunc [N,1,5],",","."))
	    EndIF
	    
    Next                                                                                                                                       

EndIf      

fCmplErro_k() // Funcao utilizada para completar os dados dos funcionarios rejeitados   
	
If  Len(aNewFunc) > 0 
	fGrvRHO__k()
	MsgAlert("Rotina concluida com sucesso !")
	fImprimek()
EndIf
                
RestArea(_newArea)
Return

*------------------------------------*
//  GRAVANDO DADOS NA TABELA - RHO  //
*------------------------------------*

Static Function fGrvRHO__k()

Local xn 		:= 0 
Local cChvRHO_ 	:= ""    

dbSelectArea("RHO")
dbSetOrder(2)
dbGoTop()

For xn := 1 To Len(aNewFunc)

	cChvRHO_ := aNewFunc[xn,1]+cComp__

	If RHO->(DbSeek(cChvRHO_) )  
		RecLock("RHO",.F.)   
		
		RHO->RHO_VLRFUN += aNewFunc[xn,4]
	Else
       	RecLock("RHO",.T.)    
       	
		RHO->RHO_FILIAL     := aNewFunc[xn,2]
		RHO->RHO_MAT		:= aNewFunc[xn,3]
		RHO->RHO_DTOCOR   	:= DATE()
		RHO->RHO_ORIGEM		:= "1"
		RHO->RHO_TPFORN     := "1"                           
		If nFornec__ == 1
			RHO->RHO_CODFOR     := "001"
		ElseIf nFornec__ == 2
			RHO->RHO_CODFOR     := "001"
		EndIf
//		RHO->RHO_TPLAN      := iF(aNewFunc[xn,2]=="04","3","1" )
		RHO->RHO_TPLAN      := "1"
		RHO->RHO_PD         := "532"
		RHO->RHO_VLRFUN     := aNewFunc[xn,4]
		RHO->RHO_COMPPG     := cComp__         
	             
	EndIf    
	
	RHO->(MsUnLock())

Next

Return

*------------------------------------------*
//  COMPLEMENTANDO DADOS DOS REJEITADOS  //
*------------------------------------------*

Static Function fCmplErro_k()

Local aArea := GetArea()
Local cQry_ := ""
Local xn 	:= 0 
Local xPos  := 0 
Local dDt_X := CTOD("//")  
Local cPesq__ := ""

/*
-- aFuncErroX --
[1] - TIPO (1-DEMITIDO / 2-NAO LOCALIZADO)
[2] - CERTIFICADO
[3] - VALOR
[4] - STATUS
*/

/*
-- aFuncErro --
[1] - CERTIFICADO ou CPF
[2] - VALOR
[3] - STATUS
[4] - FILIAL
[5] - MATRICULA
[6] - NOME
[7] - TIPO (1-DEMITIDO / 2-NAO LOCALIZADO)
[8] - DATA DE DEMISSAO
*/

For xn := 1 To Len(aFuncErroX)

	If aFuncErroX[xn,1] == "2"
	
		aAdD(aFuncErro,{aFuncErroX[xn,2],aFuncErroX[xn,3],aFuncErroX[xn,4],"","","","2",CTOD("//")})
	
	ElseIf aFuncErroX[xn,1] == "1"
	
		cQry_ := "SELECT RA_FILIAL, RA_MAT, RA_NOME,RA_DEMISSA,RA_CIC, RA_CIC FROM " + RETSQLNAME("SRA")
		cQry_ += " WHERE D_E_L_E_T_ <> '*' AND RA_SITFOLH = 'D' "
		If nFornec__ == 1
			cQry_ += " AND RA_CIC = '" + aFuncErroX[xn,2] + "' "
		ElseIf nFornec__ == 2
			cQry_ += " AND RA_CIC = '" + aFuncErroX[xn,2] + "' "
		EndIf
		cQry_ += " ORDER BY RA_FILIAL, RA_MAT "
		cQry_ := ChangeQuery(cQry_)			
					
		If Select("ARQTMP") > 0
			dbSelectArea("ARQTMP")
			dbCloseArea("ARQTMP")
		EndIf
			
		TcQuery cQry_ new Alias "ARQTMP"
		
		DbSelectArea("ARQTMP")
		DbGotop()	
		While ARQTMP->(!eof())
		
			dDt_X 	:= CTOD("//")
			dDt_X 	:= StoD(ARQTMP->RA_DEMISSA)  
			cPesq__	:= ""
			
			If nFornec__ == 1
				cPesq__ :=  "RA_CIC"
			Else
				cPesq__ :=  "RA_CIC"
			EndIf
			
			If (xPos := Ascan(aFuncErro, { |x| ARQTMP->&cPesq__ == X[1] })) > 0
//			If (xPos := Ascan(aFuncErro, { |x| ARQTMP->RA_CIC == X[1] })) > 0
				
				//NESTE MOMENTO COMPARA O CONTEUDO DO ARRAY PARA GRAVAR O ULTIMO REGISTRO DEMITIDO
				If dDt_X > aFuncErro[xPos,8]
				
					aFuncErro[xPos,4] := ARQTMP->RA_FILIAL
					aFuncErro[xPos,5] := ARQTMP->RA_MAT
					aFuncErro[xPos,6] := ARQTMP->RA_NOME
				    aFuncErro[xPos,8] := STOD(ARQTMP->RA_DEMISSA)
				    
				EndIf 
			 
			Else		
				aAdD(aFuncErro,{aFuncErroX[xn,2],aFuncErroX[xn,3],aFuncErroX[xn,4],ARQTMP->RA_FILIAL,ARQTMP->RA_MAT,;
					ARQTMP->RA_NOME,"1",STOD(ARQTMP->RA_DEMISSA)})
			EndIf
		
		    ARQTMP->(dbSkip()) 
		EndDo      
				    
		If Select("ARQTMP") >0 
			dbSelectArea("ARQTMP")
		    dbCloseArea("ARQTMP")
		EndIf
	
	EndIf
Next

RestArea(aArea)
Return

*------------------------------------*
//  IMPRIMINDO LOG DE IMPORTACAO    //
*------------------------------------*

Static function fImprimek()

Local cDesc1  := "Log de Valores Importados "
Local cDesc2  := "Sera impresso de acordo com os parametros solicitados pelo"
Local cDesc3  := "usuario."
Local cString := "SX1"                 // alias do arquivo principal (Base)
Private aReturn := {"Zebrado", 1,"Administra‡„o", 2, 2, 1, "",1 }	//"Zebrado"###"Administra‡„o"
Private NomeProg:= "GPEIMP    "
Private aLinha  := { },nLastKey := 0
Private Titulo
Private AT_PRG   :="GPEIMP    "
Private wCabec0  := 1
Private wCabec1  := ""
Private Contfl   := 1
Private Li       := 0
Private nTamanho := "M"

cTit   := " Log de Valores Importados "
wnrel:="GPEIMP  "            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,,cTit,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho)
Titulo := " Log de Valores Importados "

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| GR210Impk(@lEnd,wnRel,cString)},titulo)

Return    

Static Function GR210Impk(lEnd,WnRel,cString)

Local nLInLog
Local cStatus 
Local cDet 
Local nTot, nTot1, nTot2 
Local nValorT:= nVal:= nVal1 := nVal2 := 0
Local n

/*
-- aFuncErro --
[1] - CERTIFICADO
[2] - VALOR
[3] - STATUS
[4] - FILIAL
[5] - MATRICULA
[6] - NOME
[7] - TIPO (1-DEMITIDO / 2-NAO LOCALIZADO)
[8] - DATA DE DEMISSAO
*/

aSort(aFuncErro,,,{ |x,y| x[7]+X[4]+X[5] < y[7]+Y[4]+Y[5] })

//aSort(aFuncErro,,,{ |x,y| x[7] < y[7] })

If Len(aFuncErro) > 0

	cDet := "                                         R E G I S T R O S     N A O     I M P O R T A D O S " 
	ImpR(cDet)
	Impr("")
	cDet := "Filial  Matricula                 Nome                                   Valor      Status   "
	ImpR(cDet)
	Impr("")
	
	For xx := 1 To Len(aFuncErro)
		
		If aFuncErro[xx,7] == "1" 
		
			cDet:= aFuncErro[XX,4]+ "       " + aFuncErro[XX,5]+"                  "+aFuncErro[XX,6]+"    " 
	    	cDet+= Transform(aFuncErro[XX,2],'@R 9,999,999.99')+ "      " + aFuncErro[XX,3]
	    	ImpR(cDet)
	    	
	    ElseIf aFuncErro[xx,7] == "2" 
	    
	    	cDet:= aFuncErro[XX,1]+ "       " + Transform(aFuncErro[XX,2],'@R 9,999,999.99') + "      " + aFuncErro[XX,3]
	    	ImpR(cDet)
	    	
	    EndIf
	Next
	
	Impr("")
	Impr("Quantidade de registro NAO Importados.: " + Transform(len(aFuncErro), "9999"))
	Impr("")
	Impr("Valor Total Importado.: " + Transform(nTot__x,'@R 9,999,999.99'))
	Impr("","P")
EndIf  

/*
--aNewFunc--
[1] RA_FILIAL + RA_MAT
[2] RA_FILIAL
[3] RA_MAT
[4] VALOR
*/

If Len(aNewFunc) > 0 
	
	cDet := "                                         R E G I S T R O S      I M P O R T A D O S " 
	ImpR(cDet)
	Impr("")
	cDet := "Filial  Matricula            Nome                                        Valor              "
	ImpR(cDet)
	Impr("")
	
	For nLinLog := 1 to len(aNewFunc)
		  
	      cDet:= aNewFunc[nLinLog,2]+ "       " + aNewFunc[nLinLog,3]+"                  "+aNewFunc[nLinLog,5]+"    " 
	      cDet+= Transform(aNewFunc[nLinLog,4],'@R 9,999,999.99')+ "           "
	      ImpR(cDet)
	    	  
	Next   
	
	Impr("")
	Impr("Quantidade de Registros Importados.: " + Transform(len(aNewFunc), "9999"))
	Impr("")
	Impr("Valor Total Importado.: " + Transform(nTot__,'@R 9,999,999.99'))

EndIf 

 

Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()
    
Return