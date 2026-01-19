#include "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³URAIMP01  ºAutor  ³                    º Data ³  99/99/99   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc. :   |Importacao de Arquivo CSV                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function URAIMP01()

Local cArquivo
Local nOpca := 0
Local aRegs	:={}

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.
cCadastro := OemToAnsi("Importacao dos Dados (Certificado Saude/Odonto)") 
cPerg     := Substr("URAIMP01x"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Arquivo       ?","","","mv_chi","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Situacoes     ?","","","mv_chg","C",005,0,0,"G","fSituacao","mv_par02","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03","Categorias    ?","","","mv_chh","C",012,0,0,"G","fcategoria","mv_par03","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Tipo          ?","","","mv_chj","N",001,0,0,"C","","mv_par04","1-Saude","","","","","2-Odonto","","","","","","","","",""})

ValidPerg(aRegs,cPerg) 
Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV "))  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
		Processa({|lEnd| GPA210Processa(),"Importando..."})
Endif

Return( Nil )

Static Function GPA210Processa()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua Processamento	                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cMat_
Local cArqAtu := alltrim(mv_par01) 
Local nLi__ := 0      
Local lFaz1__ := .F.
Private cSitFol := mv_par02
Private cCategoria := mv_par03
Private lTp__ := mv_par04
Private nOrd__ := 2 //Filial + Matricula    
Private cFil__ := ""
Private cMat__ := ""
Private cCert__ := ""
Private nVal__ := 0   
Private cCC__  := ""
PRIVATE aFuncD_ := {}    
Private aVlrs_ := {}  
Private aNVlrs_ := {}

cCat := "("
For nx := 1 to Len(cCategoria)
   If Substr(cCategoria,nx,1) != "*"
	   If cCat == "("
    	  cCat += "'"
	   Else
    	  cCat += "','"
	   EndIF
	   cCat += Substr(cCategoria,nx,1)
	EndIF   
Next
cCat += "')"     

cSit := "("
For nx := 1 to Len(cSitFol)
   If Substr(cSitFol,nx,1) != "*"
	   If cSit == "("
    	  cSit += "'"
	   Else
    	  cSit += "','"
	   EndIF
	   cSit += Substr(cSitFol,nx,1)
	EndIF   
Next
cSit += "')"


If ! File(cArqAtu)
    Help(" ",1,"A210NOPEN")
	 Return
Endif

FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() // Posiciona no inicio do arquivo texto
Private aFunc := {}

While !FT_FEOF()
	
			IncProc()

			//-- Verifica se a linha atual esta vazia
			If Empty(AllTrim(FT_FREADLN())) .Or. Substr(upper(FT_FREADLN()),1,6) == 'FILIAL'
				FT_FSKIP()//Caso a linha esteja vazia - pula para a proxima
				Loop
			EndIf

			c_ := ""  
			aArqTxt := {}
			lFaz1__ := .F. 
			
			__cEDILinTxt := FT_FREADLN()				
			__cEDILinTxt := AllTrim(StrTran(__cEDILinTxt,";;",";"))
			aArqTxt	:= Separa(__cEDILinTxt , ';' )
			nLi__++						      	        
	        
			If Len(aArqTxt) > 0 

				If Empty(aArqTxt[1]) .Or. Empty(aArqTxt[2]) .Or. Empty(aArqTxt[4])
					AAdd(aNVlrs_,{aArqTxt[1],aArqTxt[2],AllTrim(Str(nLi__,0))})
					aArqTxt := {}  
				Else
					AAdd(aVlrs_,{aArqTxt[1],aArqTxt[2],aArqTxt[4],"","N"})
				EndIf							

			EndIf
			
							
		FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

If Len(aVlrs_) > 0  

	dbSeLectArea("SRA")
	dbSetOrder(1)
	dbGoTop()

	For y := 1 To Len(aVlrs_)

		If SRA->(dbSeek(StrZero(Val(aVlrs_[y,1]),2) + StrZero(Val(aVlrs_[y,2]),6) ))

			While SRA->(!EOF()) .And. StrZero(Val(aVlrs_[y,1]),2) + StrZero(Val(aVlrs_[y,2]),6) == SRA->RA_FILIAL + SRA->RA_MAT	         

				If (SRA->RA_SITFOLH $ cSit) .And. (SRA->RA_CATFUNC $ cCAT)											
					aVlrs_[y,5] := "S"
					aVlrs_[y,4] := SRA->RA_NOME 
										
					cFil__ := StrZero(Val(aVlrs_[y,1]),2)
					cMat__ := StrZero(Val(aVlrs_[y,2]),6)
					cCert__ := StrZero(Val(AllTrim(aVlrs_[y,3])),7)
														
					fGrvX_()						
					 
				Else
					AAdd(aFuncD_,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME}) 	                    
		     	EndIf 
		          	
	         SRA->(DbSkip())
		     EndDo   
		 EndIf			

	Next

EndIf

fImprime()
Return      

Static Function fGrvX_()

Local aArea := GetArea()
Local cUpd_ := ""

cUpd_ := "UPDATE " + RETSQLNAME("SRA")

If lTp__ = 1
	cUpd_ += " SET RA_XCERSAU = '" + cCert__ + "' "   
Else
	cUpd_ += " SET RA_XCERODO = '" + cCert__ + "' "   
EndIf

cUpd_ += " WHERE RA_FILIAL = '" +  cFil__+ "' AND RA_MAT = '" + cMat__ +"' "
cUpd_ += " AND D_E_L_E_T_ <> '*'"	
TcSqlExec(cUpd_)

RestArea(aArea)
Return  

Static function fImprime()

Local cDesc1  := "Log de Valores Importados "
Local cDesc2  := "Sera impresso de acordo com os parametros solicitados pelo"
Local cDesc3  := "usuario."
Local cString := "SX1"                 // alias do arquivo principal (Base)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn := {"Zebrado", 1,"Administra‡„o", 2, 2, 1, "",1 }	//"Zebrado"###"Administra‡„o"
Private NomeProg:= "GPEIMP    "
Private aLinha  := { },nLastKey := 0
Private Titulo
Private AT_PRG   :="GPEIMP    "
Private wCabec0  := 1
Private wCabec1  := "Filial  Matricula       Nome                            Certificado                  Status"
Private Contfl   := 1
Private Li       := 0
Private nTamanho := "M"


cTit   := " Log de Valores Importados "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

RptStatus({|lEnd| GR210Imp(@lEnd,wnRel,cString)},titulo)

Return    

Static Function GR210Imp(lEnd,WnRel,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Programa)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nLInLog
Local cStatus 
Local cDet 
Local nTot, nTot1, nTot2 
Local nValorT:= nVal:= nVal1 := nVal2 := 0
Local n      
Local cCabec_3 := ""
Local cCabec_2 := ""
Local nTot := 0 

For nLinLog := 1 to len(aVlrs_)
		
		If aVlrs_[nLinLog,5] == "S"
      		cStatus := "Funcionario Ok " 
      		nTot++     	  
	  
	      cDet:= aVlrs_[nLinLog,1]+ "       " + aVlrs_[nLinLog,2]+"                 "+aVlrs_[nLinLog,4]+"         " 
    	  cDet+= aVlrs_[nLinLog,3]+ "        " + cStatus
	      ImpR(cDet)

		EndIf
    	  
Next    

Impr("")
Impr("Quantidade de Funcionarios Importados.: " + Transform(nTot, "9999")) 
Impr("","P")

cCabec_2 := "                                                   LINHAS NAO IMPORTADAS  "
ImpR(cCabec_2)
Impr("")

For nLinLog := 1 to len(aNVlrs_)		    	    	        
      
      cDet:= StrZero(Val(aNVlrs_[nLinLog,1]),2)+ "       " + StrZero(Val(aNVlrs_[nLinLog,2]),6)+"   "+aNVlrs_[nLinLog,3]
      ImpR(cDet)
    	  
Next    

Impr("")
Impr("Quantidade de Linhas NAO Importados.: " + Transform(len(aNVlrs_), "9999"))
Impr("","P")

cCabec_3 := "                            FUNCIONARIOS NAO IMPORTADOS DEVIDO A SITUACAO E/OU CATEGORIA  "
ImpR(cCabec_3)
Impr("")

For nLinLog := 1 to len(aFuncD_)		    	    	        
      
      cDet:= StrZero(Val(aFuncD_[nLinLog,1]),2)+ "       " + StrZero(Val(aFuncD_[nLinLog,2]),6)+"   "+aFuncD_[nLinLog,3]
      ImpR(cDet)
    	  
Next   

Impr("")
Impr("Quantidade de Funcionarios NAO Importados.: " + Transform(len(aFuncD_), "9999"))
Impr("","P")

Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()
    
Return

