#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99

User Function RAIPI()        // incluido pelo assistente de conversao do AP5 IDE em 19/11/99

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CSVALIAS,WNREL,TAMANHO,TITULO,CDESC1,CDESC2")
SetPrvt("CDESC3,ARETURN,NOMEPROG,CPERG,CSTRING,AREGISTROS")
SetPrvt("I,J,NLASTKEY,NMES,NANO,NAPURACAO")
SetPrvt("NPERAPURADO,CNRLIVRO,NPAGINI,NQTFEIXE,NIMPRIME,CPICTVAL")
SetPrvt("NPERIODO,DDTINI,DDTFIM,NDIAINI,NDIAFIM,CIMPRIMINDO")
SetPrvt("LEND,ADADOSAPUR,AENTRADAS,ASAIDAS,CCFO,NVALIPI")
SetPrvt("NVALBASE,NVALCONT,NVALISEN,NVALOUTR,CVALIPI,CVALBASE")
SetPrvt("CVALCONT,CVALISEN,CVALOUTR,CALIQ,UVALCONT,UVALBASE")
SetPrvt("UVALICMS,CLINHA,CCONTEUDO,CARQAPUR,ACAMPOS,NARQINI")
SetPrvt("NARQFIM,CVALOR,NVALOR,CTEXTO,ADRIVER,NLIN")
SetPrvt("NPAGINA,CIMP,AL,CCHRIMP,N001,N002")
SetPrvt("N003,A004,A005,N006,N007,N008")
SetPrvt("N009,A010,N011,A012,N013,N014")
SetPrvt("N015,N016,N017,ATIT,AOBS,NTOT")
SetPrvt("NPOS,CDESCR,CCAMPO,AIMP,CNOME,CINSCR")
SetPrvt("CCGC,CPERIODO,CPAGINA,")

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MODP8    ¦ Autor ¦ Juan Jose Pereira     ¦ Data ¦ 12/12/96 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Registro de Apuracao de IPI - Modelo P8 (RdMake)           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Sintaxe   ¦ #MODP8                                                     ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦                                                            ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Generico                                                   ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
//+--------------------------------------------------------------+
//¦ Define Variaveis                                             ¦
//+--------------------------------------------------------------+
cSvAlias:=Alias()
wnrel:="RAIPI"
tamanho:="M"
titulo:="Registro de Apuraçäo de IPI"
cDesc1:="Este programa irá imprimir o Livro de Registro de Apuraçäo de IPI (modelo P8)"
cDesc2:="conforme parâmetros e período informados."
cDesc3:=""
aReturn := { "Zebrado", 1,"Administraçäo", 2, 2, 1, "",1 }
nomeprog:="RAIPI"
cPerg   :="MTR944"
cString	:="SF3"
//+--------------------------------------------------------------+
//¦ Verifica as perguntas selecionadas                           ¦
//+--------------------------------------------------------------+
//+--------------------------------------------------------------+
//¦ Ajusta SX1                                                   ¦
//+--------------------------------------------------------------+
//dbSelectArea("SX1")
//If !dbSeek("MTR94409")

	//dbSeek("MTR944")
	/*While SX1->X1_GRUPO=="MTR944".and.!Eof()
		Reclock("SX1",.F.,.F.)
		dbDelete()
		MsUnlock()
		dbSkip()
	End*/

	aRegistros:={}
        AADD(aRegistros,{"MTR944","01","Mês                ?","mv_ch1","N",2,0,0,"G","","mv_par01",""," 7","","","","","","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","02","Ano                ?","mv_ch2","N",2,0,0,"G","","mv_par02","","96","","","","","","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","03","Tipo de Apuraçäo   ?","mv_ch3","N",1,0,1,"C","","mv_par03","Decendial","3","","Quinzenal","","","Mensal","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","04","Período de Apuraçäo?","mv_ch4","N",1,0,1,"C","","mv_par04","1o.Período","","","2o.Período","","","3o.Período","","","Todos","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","05","Livro Selecionado  ?","mv_ch5","C",1,0,0,"G","","mv_par05","","*","","","","","","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","06","Página Inicial     ?","mv_ch6","N",4,0,0,"G","","mv_par06","","   2","","","","","","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","07","Qtd. Páginas/Feixe ?","mv_ch7","N",3,0,0,"G","","mv_par07","","500","","","","","","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","08","Imprime            ?","mv_ch8","N",1,0,1,"C","","mv_par08","Livro","","","Termos","","","","","","","","","","","","","","","","","","","","","","","",""})
        AADD(aRegistros,{"MTR944","09","Número do Livro    ?","mv_ch9","C",2,0,0,"G","","mv_par09","","01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//Cria as perguntas para a versao 5.08
TBVSX108("MTR944",aRegistros)

	//For i:=1 to Len(aRegistros)
	  //	RecLock("SX1",.T.)
		//For j:=1 to FCount()
		  //	FieldPut(j,aRegistros[i,j])	
		//Next
		//MsUnlock()
//	Next	
//Endif

pergunte(cPerg,.F.)
//+--------------------------------------------------------------+
//¦ Envia controle para a funcao SETPRINT                        ¦
//+--------------------------------------------------------------+
nLastKey:=0
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,,,.F.)
If nLastKey == 27
   	dbClearFilter()
   	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
   	dbClearFilter()
   	Return
Endif
//+--------------------------------------------------------------+
//¦ Parametros utilizados:                                       ¦
//+--------------------------------------------------------------¦
//¦ mv_par01 = Mes                                               ¦
//¦ mv_par02 = Ano                                               ¦
//¦ mv_par03 = Tipo de Apuracao ? Decendial / Quinzenal / Mensal ¦
//¦ mv_par04 = Periodo de Apuracao ? 1o.P/2o.P/3o.P/Todos        ¦
//¦ mv_par05 = Livro Selecionado                                 ¦
//¦ mv_par06 = numero de paginas                                 ¦
//¦ mv_par07 = paginas por feixe                                 ¦
//¦ mv_par08 = Imprime ? Livro / Termos                          ¦
//¦ mv_par09 = Numero do Livro ?                                 ¦
//+--------------------------------------------------------------+
nMes		:=mv_par01
nAno		:=mv_par02
nApuracao	:=mv_par03
nPerApurado :=mv_par04
cNrLivro	:=mv_par05
nPagIni		:=IIf(mv_par06<=2,2,mv_par06)
nQtFeixe	:=mv_par07
nImprime	:=mv_par08
//+--------------------------------------------------------------+
//¦ Define picture padrao dos valores                            ¦
//+--------------------------------------------------------------+
cPictVal:="@E) 999,999,999,999.99"
//+--------------------------------------------------------------+
//¦ Define dias de inicio e fim da apuracao                      ¦
//+--------------------------------------------------------------+
nPeriodo:=0
If nApuracao==3.or.nPerApurado==4
        dDtIni:=CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	dDtFim:=UltimoDia(dDtIni)
Else
	If nApuracao==1
		nPeriodo:=10
	ElseIf nApuracao==2
	   	nPeriodo:=15
	Endif
	nDiaIni:=(nPeriodo*(nPerApurado-1)+1)
	nDiaFim:=(nDiaIni+nPeriodo-1)
        dDtIni:=CTOD(StrZero(nDiaIni,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	If nDiaFim==30
		dDtFim:=UltimoDia(dDtIni)
	Else
                dDtFim:=CTOD(StrZero(nDiaFim,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	Endif
Endif
//+--------------------------------------------------------------+
//¦ Define qual parte da apuracao esta imprimindo                ¦
//+--------------------------------------------------------------+
cImprimindo:="AP_ENT"
//+--------------------------------------------------------------+
//¦ Executa relatorio                                            ¦
//+--------------------------------------------------------------+
#IFDEF WINDOWS
RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 19/11/99 ==> RptStatus({|| Execute(RptDetail)})

Return

// Substituido pelo assistente de conversao do AP5 IDE em 19/11/99 ==> FUNCTION RptDetail
Static FUNCTION RptDetail()
#ENDIF
Local i,j
lEnd:=.F.
aDadosApur:=ResumeF3("IP",dDtIni,dDtFim,cNrLivro,.F.,.T.,2,@lEnd)
aEntradas:={}
aSaidas:={}
cCFO:=""
nValIPI:=0
nValBase:=0
nValCont:=0
nValIsen:=0
nValOutr:=0
cValIPI:=""
cValBase:=""
cValCont:=""
cValIsen:=""
cValOutr:=""
i:=0
j:=0
cAliq:=""
uValCont:=NIL
uValBase:=NIL
uValICMS:=NIL
cLinha:=""
cConteudo:=""
cArqApur:=""
aCampos:=NIL
nArqIni:=0
nArqFim:=0
cValor:=""
nValor:=0
cTexto:=""
aDriver:=NIL
nLin:=80
nPagina:=nPagIni
cImp:="IP"
nPeriodo:=0
aL:=NIL
cChrImp:=AvalImp(132)
//+--------------------------------------------------------------+
//¦ Variaveis que armazenam os campos do resumo da apuracao      ¦
//+--------------------------------------------------------------+
n001:=0
n002:=0
n003:=0
a004:={}
a005:={}
n006:=0
n007:=0
n008:=0
n009:=0
a010:={}
n011:=0
a012:={}
n013:=0
n014:=0
n015:=0
n016:=0
n017:=0
aTit:={}
aObs:={}
//+--------------------------------------------------------------+
//¦         Imprime Termos de Abertura e Encerramento            ¦
//+--------------------------------------------------------------+
If nImprime==2
    aDriver:=ReadDriver()
    XFIS_IMPTERM(GetMv("MV_LMOD8AB"),GetMv("MV_LMOD8EN"),cPerg,aDriver[4])
	//+--------------------------------------------------------------+
	//¦ Spool de Impressao                                           ¦
	//+--------------------------------------------------------------+
	#IFNDEF WINDOWS
		Set Device to Screen
	#ENDIF
	If aReturn[5]==1
	   	Set Printer To 	
    	ourspool(wnrel)
	Endif
	MS_FLUSH()
	Return
Endif    
//+--------------------------------------------------------------+
//¦                 Resumo por CFO                               ¦
//+--------------------------------------------------------------+
//+--------------------------------------------------------------+
//¦ Separa entradas e saidas                                     ¦
//+--------------------------------------------------------------+
SetRegua(Len(aDadosApur))
For i:=1 to Len(aDadosApur)
	IncRegua()
   	cCfo:=Substr(aDadosApur[i,1],1,1)
	If Val(cCfo)<5
   	AADD(aEntradas,aDadosApur[i])
	Else
		AADD(aSaidas,aDadosApur[i])            
	Endif                    
Next    
//+-----------------------------------------------------------------+
//¦ Coloca entradas e saidas em ordem crescente de CFO              ¦
//+-----------------------------------------------------------------+
aEntradas	:=Asort(aEntradas	,,,{|x,y|x[1]<y[1]})
aSaidas		:=Asort(aSaidas		,,,{|x,y|x[1]<y[1]})
//+-----------------------------------------------------------------+
//¦ Acrescenta linha para totalizacao                               ¦
//+-----------------------------------------------------------------+
If !Empty(aEntradas)
	AADD(aEntradas,Aclone(aEntradas[1]))
    Afill(aEntradas[Len(aEntradas)],0,2)
    aEntradas[Len(aEntradas),1]:="100"
	AADD(aEntradas,Aclone(aEntradas[1]))
    Afill(aEntradas[Len(aEntradas)],0,2)
    aEntradas[Len(aEntradas),1]:="200"
	AADD(aEntradas,Aclone(aEntradas[1]))
    Afill(aEntradas[Len(aEntradas)],0,2)
    aEntradas[Len(aEntradas),1]:="300"
	AADD(aEntradas,Aclone(aEntradas[1]))
    Afill(aEntradas[Len(aEntradas)],0,2)
    aEntradas[Len(aEntradas),1]:="T00"
Endif
If !Empty(aSaidas)
	AADD(aSaidas,Aclone(aSaidas[1]))
    Afill(aSaidas[Len(aSaidas)],0,2)
    aSaidas[Len(aSaidas),1]:="500"
	AADD(aSaidas,Aclone(aSaidas[1]))
    Afill(aSaidas[Len(aSaidas)],0,2)
    aSaidas[Len(aSaidas),1]:="600"
	AADD(aSaidas,Aclone(aSaidas[1]))
    Afill(aSaidas[Len(aSaidas)],0,2)
    aSaidas[Len(aSaidas),1]:="700"
	AADD(aSaidas,Aclone(aSaidas[1]))
    Afill(aSaidas[Len(aSaidas)],0,2)
    aSaidas[Len(aSaidas),1]:="T00"
Endif
//+-----------------------------------------------------------------+
//¦ Totaliza entradas                                               ¦
//+-----------------------------------------------------------------+
If Len(aEntradas)>0
	nTot:=Len(aEntradas)
	For i:=1 to Len(aEntradas)
		cCFO:=aEntradas[i,1]
		If !(Substr(cCFO,2,2)=="00")
			nPos:=Ascan(aEntradas,{|x|x[1]==Substr(cCfo,1,1)+"00"})
			If nPos>0
				For j:=3 to Len(aEntradas[i])
					aEntradas[nPos,j]:=aEntradas[nPos,j]+aEntradas[i,j]
					aEntradas[nTot,j]:=aEntradas[nTot,j]+aEntradas[i,j]
				Next j
			EndIf
		Endif
	Next i
Endif
//+-----------------------------------------------------------------+
//¦ Totaliza Saidas                                                 ¦
//+-----------------------------------------------------------------+
If Len(aSaidas)>0
	nTot:=Len(aSaidas)
	For i:=1 to Len(aSaidas)
		cCFO:=aSaidas[i,1]
		If !(Substr(cCFO,2,2)=="00")
			nPos:=Ascan(aSaidas,{|x|x[1]==Substr(cCfo,1,1)+"00"})
			If nPos>0
				For j:=3 to Len(aSaidas[i])
					aSaidas[nPos,j]:=aSaidas[nPos,j]+aSaidas[i,j]
					aSaidas[nTot,j]:=aSaidas[nTot,j]+aSaidas[i,j]
				Next j
			EndIf
		Endif
	Next i
Endif
//+-----------------------------------------------------------------+
//¦ Imprime Apuracao                                                ¦
//+-----------------------------------------------------------------+
P8LayOut()
//+-----------------------------------------------------------------+
//¦ Entradas                                                        ¦
//+-----------------------------------------------------------------+
SetRegua(Len(aEntradas))
For i:=1 to Len(aEntradas)
	IncRegua()
    If Interrupcao(@lEnd)
        Exit
	Endif        
	If nLin>60
		P8Cabec()
	Endif
    cCfo:=Substr(aEntradas[i,1],1,1)+"."+Substr(aEntradas[i,1],2)
    cValCont:=Transform(aEntradas[i,11],cPictVal)            			        	
    cValBase:=Transform(aEntradas[i,3],cPictVal)            			        	
    cValIPI:=Transform(aEntradas[i,4],cPictVal)
    cValIsen:=Transform(aEntradas[i,5],cPictVal)
    cValOutr:=Transform(aEntradas[i,6],cPictVal)            			        	
    If !(Substr(aEntradas[i,1],2,2)=="00")
        FmtLin({cCFO,cValCont,cValBase,cValIpi,cValIsen,cValOutr},aL[19],,,@nLin)	    
	Else
		If Substr(aEntradas[i,1],1,1)=="1"
			cDescr:="1.00 DO ESTADO"
		ElseIf Substr(aEntradas[i,1],1,1)=="2"
			cDescr:="2.00 DE OUTROS ESTADOS"
		ElseIf Substr(aEntradas[i,1],1,1)=="3"
			cDescr:="3.00 DO EXTERIOR"
		ElseIf Substr(aEntradas[i,1],1,1)=="T"
			cDescr:="TOTAIS"
		Endif
        FmtLin(Array(6),aL[19],,,@nLin)
		FmtLin({cDescr},aL[20],,,@nLin)
		FmtLin({,cValCont,cValBase,cValIpi,cValIsen,cValOutr},aL[19],,,@nLin)	            
	Endif                
Next i
If Len(aEntradas)==0
	P8Cabec()
    FmtLin({"    ","SEM MOVIMENTO",,},aL[19],,,@nLin)	    
Endif
If lEnd
    RETURN
Endif    
//+-----------------------------------------------------------------+
//¦ Saidas                                                          ¦
//+-----------------------------------------------------------------+
cImprimindo:="AP_SAI"
SetRegua(Len(aSaidas))
For i:=1 to Len(aSaidas)
	IncRegua()
    If Interrupcao(@lEnd)
        Exit
	Endif        
	If nLin>60
		P8Cabec()
	Else
        If i==1
	        FmtLin(,{aL[11],aL[13],aL[14],aL[15],aL[16]},,,@nLin)	                
	        FmtLin({"DEBITADO"},aL[17],,,@nLin)	                
	        FmtLin(,aL[18],,,@nLin)	                
		EndIf            
	Endif        
    cCfo:=Substr(aSaidas[i,1],1,1)+"."+Substr(aSaidas[i,1],2)
    cValCont:=Transform(aSaidas[i,11],cPictVal)            			        	
    cValBase:=Transform(aSaidas[i,3],cPictVal)            			        	
    cValIPI:=Transform(aSaidas[i,4],cPictVal)
    cValIsen:=Transform(aSaidas[i,5],cPictVal)
    cValOutr:=Transform(aSaidas[i,6],cPictVal)            			        	
    If !(Substr(aSaidas[i,1],2,2)=="00")
        FmtLin({cCFO,cValCont,cValBase,cValIpi,cValIsen,cValOutr},aL[19],,,@nLin)	    
	Else
		If Substr(aSaidas[i,1],1,1)=="5"
			cDescr:="5.00 PARA O ESTADO"
		ElseIf Substr(aSaidas[i,1],1,1)=="6"
			cDescr:="6.00 PARA OUTROS ESTADOS"
		ElseIf Substr(aSaidas[i,1],1,1)=="7"
			cDescr:="7.00 PARA O EXTERIOR"
		ElseIf Substr(aSaidas[i,1],1,1)=="T"
			cDescr:="TOTAIS"
		Endif
		FmtLin(Array(6),aL[19],,,@nLin)	            
		FmtLin({cDescr},aL[20],,,@nLin)
		FmtLin({,cValCont,cValBase,cValIpi,cValIsen,cValOutr},aL[19],,,@nLin)
	Endif                
	If i==Len(aSaidas)
		While nLin<60
			FmtLin(Array(6),aL[19],,,@nLin)	            
		End		
        FmtLin(,aL[01],,,@nLin)
	EndIf
Next i
If Len(aSaidas)==0
    FmtLin(,{aL[11],aL[13],aL[14],aL[15],aL[16]},,,@nLin)	                
    FmtLin({"DEBITADO"},aL[17],,,@nLin)	                
    FmtLin(,aL[18],,,@nLin)	                
    FmtLin({"     ","SEM MOVIMENTO",,},aL[19],,,@nLin)	    
	While nLin<60
		FmtLin(Array(5),aL[20],,,@nLin)	            
	End		
	FmtLin(,aL[01],,,@nLin)	                    
    nLin:=80
Endif
If lEnd
    RETURN
Endif    
//+--------------------------------------------------------------+
//¦                RESUMO DA APURACAO DO IMPOSTO                 ¦
//+--------------------------------------------------------------+
//+--------------------------------------------------------------+
//¦ Carrega informacoes dos arquivos .IP?                        ¦
//+--------------------------------------------------------------+
Do Case
	Case nPerApurado==1
		nArqIni:=nArqFim:=1
	Case nPerApurado==2
		nArqIni:=nArqFim:=2
	Case nPerApurado==3
		nArqIni:=nArqFim:=If(nApuracao==3,2,nPerApurado)
	Case nPerApurado==4 
		nArqIni:=1
		nArqFim:=3
EndCase

SetRegua(nArqFim-nArqIni)
For i:=nArqIni to nArqFim
	IncRegua()
    nPeriodo:=i
    cArqApur:=NmArqApur(cImp,nAno,nMes,nApuracao,nPeriodo,cNrLivro)
    If !File(cArqApur)
        Loop
	Endif
    cConteudo:=MemoRead(cArqApur)
    aCampos:={.f.,.f.,.f.,.f.}
    For j:=2 to MlCount(cConteudo,85)
        cLinha:=MemoLine(cConteudo,85,j)
		cCampo:=Substr(cLinha,1,3)
        //+--------------------------------------------------------------+
		//¦ Carrega valor numerico e descricao                           ¦
		//+--------------------------------------------------------------+
        If IsDigit(Substr(cCampo,1,1)).and.IsDigit(Substr(cCampo,3,1))
            cValor:=Substr(cLinha,52,18)
            cValor:=StrTran(cValor,'.')
            cValor:=StrTran(cValor,',','.')
            nValor:=Val(cValor)
            cTexto:=Substr(cLinha,5,50)
		Else
            nValor:=0
            cTexto:=Substr(cLinha,5)
        Endif
        Do Case 
            Case cCampo=='001'
                n001:=n001+nValor
			Case cCampo=='002'
                n002:=n002+nValor
			Case cCampo=='003'
                n003:=n003+nValor
			Case cCampo=='004'                
                If aCampos[1]
		        	AADD(a004,{cTexto,nValor,0})
				Else
                    aCampos[1]:=.t.
				Endif                                        
			Case cCampo=='005'
                If aCampos[2]
					AADD(a005,{cTexto,nValor,0})                                
				Else
                    aCampos[2]:=.t.
				Endif                                        
			Case cCampo=='007' .and. (nPerApurado!=4.or.(nPerApurado==4.and.i==1))
                n007:=n007+nValor
			Case cCampo=='009'
                n009:=n009+nValor
			Case cCampo=='010'
                If aCampos[3]
					AADD(a010,{cTexto,nValor,0})                                                
				Else
                    aCampos[3]:=.t.
				Endif                                        
			Case cCampo=='011'
                n011:=n011+nValor
			Case cCampo=='012'
                If aCampos[4]
					AADD(a012,{cTexto,nValor,0})                                                
				Else
                    aCampos[4]:=.t.
				Endif                                                        
			Case cCampo=='TIT'
                AADD(aTit,cTexto)
			Case cCampo=='OBS'
                AADD(aObs,cTexto)                                                
		EndCase			                
	Next j                
Next i   
//+--------------------------------------------------------------+
//¦ Faz nova totalizacao dos arquivos de apuracao                ¦
//+--------------------------------------------------------------+
//+--------------------------------------------------------------+
//¦ totaliza creditos                                            ¦
//+--------------------------------------------------------------+
n006:=n006+n001+n002+n003
For i:=1 to Len(a004)
    a004[Len(a004),3]:=a004[Len(a004),3]+a004[i,2]
    n006:=n006+a004[i,2]
Next
For i:=1 to Len(a005)
    a005[Len(a005),3]:=a005[Len(a005),3]+a005[i,2]
    n006:=n006+a005[i,2]
Next
n008:=n008+n006+n007
//+--------------------------------------------------------------+
//¦ totaliza debitos                                             ¦
//+--------------------------------------------------------------+
n013:=n013+n009+n011
For i:=1 to Len(a010)
    a010[Len(a010),3]:=a010[Len(a010),3]+a010[i,2]
    n013:=n013+a010[i,2]
Next
For i:=1 to Len(a012)
    a012[Len(a012),3]:=a012[Len(a012),3]+a012[i,2]
    n013:=n013+a012[i,2]    
Next
//+--------------------------------------------------------------+
//¦ totaliza apuracao                                            ¦
//+--------------------------------------------------------------+
n014:=n013  // Debito
n015:=n008  // Credito
If n014-n015>0
    n016:=n014-n015 // Saldo Devedor
Else
    n017:=n015-n014 // Saldo Credor
Endif
//+--------------------------------------------------------------+
//¦ Imprime valores                                              ¦
//+--------------------------------------------------------------+
nLin:=80
cImprimindo:="DEMO_CRED"
P8Cabec()
SetRegua(15)
While !lEnd
	IncRegua()
    If Interrupcao(@lEnd)
        Loop
	EndIf
	//+--------------------------------------------------------------+
	//¦ Demonstrativo de creditos                                    ¦
	//+--------------------------------------------------------------+            
	cImprimindo:="DEMO_CRED"
    FmtLin({n001},aL[26],cPictVal,,@nLin)
	P8Cab2()
    FmtLin({n002},aL[27],cPictVal,,@nLin)
	P8Cab2()
    FmtLin({n003},aL[28],cPictVal,,@nLin)
	P8Cab2()
    FmtLin(,aL[29],,,@nLin)
	P8Cab2()
    For i:=1 to Len(a004)
		FmtLin({a004[i,1],a004[i,2],a004[i,3]},aL[30],cPictVal,,@nLin)
		P8Cab2()
	Next i		        
    FmtLin(,aL[31],,,@nLin)
	P8Cab2()
    For i:=1 to Len(a005)
		FmtLin({a005[i,1],a005[i,2],a005[i,3]},aL[32],cPictVal,,@nLin)
		P8Cab2()
	Next i		            
	FmtLin({n006},aL[33],cPictVal,,@nLin)
	P8Cab2()
	FmtLin({n007},aL[34],cPictVal,,@nLin)
	P8Cab2()
	FmtLin({n008},aL[35],cPictVal,,@nLin)
	P8Cab2()
    //+--------------------------------------------------------------+
	//¦ Demonstrativo de Debitos                                     ¦
	//+--------------------------------------------------------------+            
	If Interrupcao(@lEnd)
        Loop
	EndIf
    cImprimindo:="DEMO_DEBI"
    FmtLin(,{aL[36],aL[37],aL[38]},,,@nLin)
	P8Cab2()
	FmtLin({n009},aL[39],cPictVal,,@nLin)
	P8Cab2()
	FmtLin(,aL[40],,,@nLin)
	P8Cab2()
    For i:=1 to Len(a010)
		FmtLin({a010[i,1],a010[i,2],a010[i,3]},aL[41],cPictVal,,@nLin)
		P8Cab2()
	Next i		        
	FmtLin({n011},aL[42],cPictVal,,@nLin)
	P8Cab2()
	FmtLin(,aL[43],,,@nLin)
	P8Cab2()
    For i:=1 to Len(a012)
		FmtLin({a012[i,1],a012[i,2],a012[i,3]},aL[44],cPictVal,,@nLin)
		P8Cab2()
	Next i		            
   	FmtLin({n013},aL[45],cPictval,,@nLin)
	P8Cab2()
    //+--------------------------------------------------------------+
	//¦ Apuracao do Saldo                                            ¦
	//+--------------------------------------------------------------+            
	If Interrupcao(@lEnd)
        Loop
	EndIf
    cImprimindo:="APUR_SALDO"
	FmtLin(,{aL[46],aL[47],aL[48]},,,@nLin)
	P8Cab2()
	FmtLin({n014},aL[49],cPictVal,,@nLin)
	P8Cab2()
	FmtLin({n015},aL[50],cPictVal,,@nLin)
	P8Cab2()
	FmtLin({n016},aL[51],cPictVal,,@nLin)
	P8Cab2()
	FmtLin({n017},aL[52],cPictVal,,@nLin)
	P8Cab2()
    //+--------------------------------------------------------------+
	//¦ Informacoes complementares                                   ¦
	//+--------------------------------------------------------------+            
	If Interrupcao(@lEnd)
        Loop
	EndIf
    j:=0
    cImprimindo:="INF_COMPL"
	FmtLin(,{aL[53],aL[54],aL[55],aL[56],aL[57],aL[58]},,,@nLin)
	P8Cab2()
    For i:=1 to Len(aTit)
		FmtLin({aTit[i]},aL[59],,,@nLin)
		P8Cab2()
	Next        
   	FmtLin(,aL[60],,,@nLin)
	P8Cab2()
    For i:=1 to Len(aObs)
		FmtLin({aObs[i]},aL[IIf(i==1,61,62)],,,@nLin)
		P8Cab2()
	Next	    
	While nLin<60
	   	FmtLin(,aL[63],,,@nLin)
	End
	FmtLin(,aL[01],,,@nLin)
    Exit
End    
//+--------------------------------------------------------------+
//¦ Restaura Ambiente                                            ¦
//+--------------------------------------------------------------+
dbSelectArea(cSvAlias)
dbClearFilter()
//+--------------------------------------------------------------+
//¦ Spool de Impressao                                           ¦
//+--------------------------------------------------------------+
#IFNDEF WINDOWS
	Set Device to Screen
#ENDIF
If aReturn[5]==1
   	Set Printer To 	
    ourspool(wnrel)
Endif

MS_FLUSH()

Return
/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ P8LayOut()   ¦Autor ¦ Juan Jose Pereira    ¦Data¦ 12/12/96 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Armazena lay-out para o modelo P8                          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ MATP8                                                      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 19/11/99 ==> FUNCTION P8LayOut
Static FUNCTION P8LayOut()

aL:={}
Aadd(aL,"+----------------------------------------------------------------------------------------------------------------------------------+") // [01]
Aadd(aL,"|                                                    REGISTRO DE APURACAO DO IPI                                                   |") // [02]
Aadd(aL,"|                                                DEMONSTRATIVO DE APURACAO DO IMPOSTO                                              |") // [03]
Aadd(aL,"|                                                                                                                                  |") // [04]
Aadd(aL,"| FIRMA: #########################################################                                                                 |") // [05]
Aadd(aL,"|                                                                                                                                  |") // [06]
Aadd(aL,"| INSC.EST.: ######################## CGC(MF): #################                                                                   |") // [07]
Aadd(aL,"|                                                                                                                                  |") // [08]
Aadd(aL,"| FOLHA: ####     MES OU PERIODO/ANO: #######                                                                                      |") // [09]
Aadd(aL,"|                                                                                                                                  |") // [10]
Aadd(aL,"|==================================================================================================================================|") // [11]
Aadd(aL,"|                                                         E N T R A D A S                                                          |") // [12]
Aadd(aL,"|                                                           S A I D A S                                                            |") // [13]
Aadd(aL,"|==================================================================================================================================|") // [14]
Aadd(aL,"| CODIFICACAO  |                    |                                 IPI - VALORES FISCAIS                                        |") // [15]
Aadd(aL,"|--------------|                    |----------------------------------------------------------------------------------------------|") // [16]
Aadd(aL,"|    FISCAL    |  VALORES CONTABEIS |    BASE DE CALCULO   |  IMPOSTO #########   | ISENTAS OU NAO TRIBUTADAS |      OUTRAS        |") // [17]
Aadd(aL,"|==============|====================|======================+======================+===========================+====================|") // [18]
Aadd(aL,"|     ####     | ################## |  ##################  |  ##################  |    ##################     | ################## |") // [19]
Aadd(aL,"|###################################|                      |                      |                           |                    |") // [20]
Aadd(aL,"|==================================================================================================================================|") // [21]
Aadd(aL,"| DEMONSTRATIVO DE CREDITOS                                                              |                 VALORES                 |") // [22]
Aadd(aL,"|----------------------------------------------------------------------------------------|-----------------------------------------|") // [23]
Aadd(aL,"|                                                                                        |   COLUNA AUXILIAR  |        SOMA        |") // [24]
Aadd(aL,"|                                                                                        |--------------------+--------------------|") // [25]
Aadd(aL,"| 001 - POR ENTRADAS DO MERCADO NACIONAL                                                 |                    | ################## |") // [26]
Aadd(aL,"| 002 - POR ENTRADAS DO MERCADO EXTERNO                                                  |                    | ################## |") // [27]
Aadd(aL,"| 003 - POR SAIDAS PARA O MERCADO EXTERNO                                                |                    | ################## |") // [28]
Aadd(aL,"| 004 - ESTORNO DE DEBITOS (DISCRIMINAR ABAIX0)                                          |                    |                    |") // [29]
Aadd(aL,"|       ################################################################################ | ################## | ################## |") // [30]
Aadd(aL,"| 005 - OUTROS CREDITOS (DISCRIMINAR ABAIXO)                                             |                    |                    |") // [31]
Aadd(aL,"|       ################################################################################ | ################## | ################## |") // [32]
Aadd(aL,"| 006 - SUBTOTAL                                                                         |                    | ################## |") // [33]
Aadd(aL,"| 007 - SALDO CREDOR DO PERIODO ANTERIOR                                                 |                    | ################## |") // [34]
Aadd(aL,"| 008 - TOTAL                                                                            |                    | ################## |") // [35]
Aadd(aL,"|==================================================================================================================================|") // [36]
Aadd(aL,"| DEMONSTRATIVO DE DEBITOS                                                               |                    |                    |") // [37]
Aadd(aL,"|----------------------------------------------------------------------------------------|--------------------+--------------------|") // [38]
Aadd(aL,"| 009 - POR SAIDAS PARA O MERCADO NACIONAL                                               |                    | ################## |") // [39]
Aadd(aL,"| 010 - ESTORNO DE CREDITOS (DISCRIMINAR ABAIXO)                                         |                    |                    |") // [40]
Aadd(aL,"|       ################################################################################ | ################## | ################## |") // [41]
Aadd(aL,"| 011 - RESSARCIMENTO DE CREDITOS                                                        |                    | ################## |") // [42]
Aadd(aL,"| 012 - OUTROS DEBITOS (DISCRIMINAR ABAIXO)                                              |                    |                    |") // [43]
Aadd(aL,"|       ################################################################################ | ################## | ################## |") // [44]
Aadd(aL,"| 013 - TOTAL                                                                            |                    | ################## |") // [45]
Aadd(aL,"|==================================================================================================================================|") // [46]
Aadd(aL,"| APURACAO DO SALDO                                                                      |                    |                    |") // [47]
Aadd(aL,"|----------------------------------------------------------------------------------------|--------------------+--------------------|") // [48]
Aadd(aL,"| 014 - DEBITO TOTAL (ITEM 013)                                                          |                    | ################## |") // [49]
Aadd(aL,"| 015 - CREDITO TOTAL (ITEM 008)                                                         |                    | ################## |") // [50]
Aadd(aL,"| 016 - SALDO DEVEDOR (ITEM 014-ITEM 015)                                                |                    | ################## |") // [51] 
Aadd(aL,"| 017 - CREDITO TOTAL (ITEM 015-ITEM 014)                                                |                    | ################## |") // [52]
Aadd(aL,"|==================================================================================================================================|") // [53]
Aadd(aL,"| INFORMACOES COMPLEMENTARES                                                                                                       |") // [54]
Aadd(aL,"|----------------------------------------------------------------------------------------------------------------------------------|") // [55]
Aadd(aL,"|                         GUIAS DE RECOLHIMENTO                                                                                    |") // [56]
Aadd(aL,"|                                                                                                                                  |") // [57]
Aadd(aL,"| NUMERO   DATA         VALOR               ORGAO ARRECADADOR                                                                      |") // [58]
Aadd(aL,"| ####################################################################                                                             |") // [59]
Aadd(aL,"|                                                                                                                                  |") // [60]
Aadd(aL,"| OBSERVACOES: ##################################################################################                                  |") // [61]
Aadd(aL,"|              ##################################################################################                                  |") // [62]
Aadd(aL,"|                                                                                                                                  |") // [63]
//       123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x
//                10        20        30        40        50        60        70        80        90        100       110       120       30
Return
/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ P8Cabec()    ¦Autor ¦ Juan Jose Pereira    ¦Data¦ 12/12/96 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Imprime cabecalho do relatorio                             ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 19/11/99 ==> FUNCTION P8Cabec
Static FUNCTION P8Cabec()

//+--------------------------------------------------------------+
//¦ Define variaveis                                             ¦
//+--------------------------------------------------------------+
P8LayOut()
//aImp:=NIL
cNome	:=SM0->M0_NOMECOM
cInscr	:=IIf("."$SM0->M0_INSC,SM0->M0_INSC,TRANSFORM(SM0->M0_INSC,"@R 999.999.999.999") )
cCGC	:=TRANSFORM(SM0->M0_CGC,"@R 99.999.999/9999-99")
cPeriodo:=Dtoc(dDtIni)+" A "+Dtoc(dDtFim)
cPagina :=StrZero(nPagina,4)
//+--------------------------------------------------------------+
//¦ Imprime caracter de controle de largura de impressao         ¦
//+--------------------------------------------------------------+
If nLin<80
	FMTLIN(,aL[1],,,@nLin)    
Endif    
nLin:=1
#IFDEF WINDOWS
	@ nLin,0 PSAY cChrImp
#ELSE
	@ nLin,0 SAY cChrImp
#ENDIF
nLin:=2
//+--------------------------------------------------------------+
//¦ Imprime cabecalho                                            ¦
//+--------------------------------------------------------------+
If cImprimindo$'AP_ENT,AP_SAI'
	FMTLIN(,{aL[1],aL[2],aL[4]},,,@nLin)
Else
	FMTLIN(,{aL[1],aL[3],aL[4]},,,@nLin)        
EndIf    
FMTLIN({cNome},aL[5],,,@nLin)
FMTLIN(,aL[6],,,@nLin)
FMTLIN({cInscr,cCGC},aL[7],,,@nLin)
FMTLIN(,aL[8],,,@nLin)
FMTLIN({cPagina,cPeriodo},aL[9],,,@nLin)
FMTLIN(,aL[10],,,@nLin)
//+--------------------------------------------------------------+
//¦ Imprime sub-cabecalho                                        ¦
//+--------------------------------------------------------------+
Do Case
    Case cImprimindo=="AP_ENT" 		// Apuracao (Entradas)
		FMTLIN(,{aL[11],aL[12],aL[14],aL[15],aL[16]},,,@nLin)        
		FMTLIN({"CREDITADO"},aL[17],,,@nLin)        
		FMTLIN(,aL[18],,,@nLin)        
	Case cImprimindo=="AP_SAI" 		// Apuracao (Saidas)
		FMTLIN(,{aL[11],aL[12],aL[14],aL[15],aL[16]},,,@nLin)        
		FMTLIN({"DEBITADO"},aL[17],,,@nLin)        
		FMTLIN(,aL[18],,,@nLin)        
	Case cImprimindo=="DEMO_CRED" 	// Demonstrativo de Creditos
        FMTLIN(,{aL[21],aL[22],aL[23],aL[24],aL[25]},,,@nLin)
	Case cImprimindo=="DEMO_DEBI" 	// Demonstrativo de Debitos
        FMTLIN(,{aL[36],aL[37],aL[38]},,,@nLin)
	Case cImprimindo=="APUR_SALDO"	// Apuracao do saldo
		FMTLIN(,{aL[46],aL[47],aL[48]},,,@nLin)  
	Case cImprimindo=="INF_COMPL"	// Informacoes complementares
	    FMTLIN(,{aL[53],aL[54],aL[55]},,,@nLin)
EndCase    	

NovaPg(@nPagina,nQtFeixe)

Return
/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ P8Cab2       ¦Autor ¦ Juan Jose Pereira    ¦Data¦ 12/12/96 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Preenche ultima linha da folha e chama o cabecalho         ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 19/11/99 ==> FUNCTION P8Cab2
Static FUNCTION P8Cab2()

IncRegua()
If nLin>55	
	FmtLin(,aL[1],,,@nLin)
	P8Cabec()
Endif

Return

Static Function TBVSX108(cGrupo,aPer)
*************************************
LOCAL lRetu := .T.
LOCAL aReg  := {}
Local _l,_m,_k
dbSelectArea("SX1")
If (FCount() == 39)
	For _l := 1 to Len(aPer)                                   
		Aadd(aReg,{cGrupo,aPer[_l,2],aPer[_l,3],"","",aPer[_l,4],aPer[_l,5],;
		                  aPer[_l,6],aPer[_l,7],aPer[_l,8],aPer[_l,9],aPer[_l,10],;
		                  aPer[_l,11],aPer[_l,12],"","",aPer[_l,13],aPer[_l,14],;
		                  aPer[_l,15],"","",aPer[_l,16],aPer[_l,17],aPer[_l,18],"","",;
		                  aPer[_l,19],aPer[_l,20],aPer[_l,21],"","",aPer[_l,22],;
		                  aPer[_l,23],aPer[_l,24],"","",aPer[_l,25],aPer[_l,26],""})
	Next _l
Elseif (FCount() == 26)
	aReg := aPer
Endif

dbSelectArea("SX1")
For _l := 1 to Len(aReg)
	If !dbSeek(cGrupo+StrZero(_l,02,00))
		RecLock("SX1",.T.)
		For _m := 1 to FCount()
			FieldPut(_m,aReg[_l,_m])
		Next _m
		MsUnlock("SX1")
	Elseif Alltrim(aReg[_l,3]) <> Alltrim(SX1->X1_PERGUNT)
		RecLock("SX1",.F.)
		For _k := 1 to FCount()
			FieldPut(_k,aReg[_l,_k])
		Next _k
		MsUnlock("SX1")
	Endif
Next _l

Return lRetu

