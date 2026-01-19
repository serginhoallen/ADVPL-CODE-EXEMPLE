#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 27/10/01
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF

/*/{Protheus.doc} rh_decsin
Este programa tem como objetivo, a EmissÆo da Declaracao Mensal de Servidores em Atividade
@author Stadtbus
@since 27/10/01
@version 1.0
/*/User Function rh_decsin()        // incluido pelo assistente de conversao do AP5 IDE em 27/10/01


SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NTAMNF,CABEC1,CABEC2,LI,M_PAG,CARQNTX")
SetPrvt("CINDCOND,_XFUNCAO,CDELARQ,CALIAS,AREGS,I")
SetPrvt("J,")


#IFNDEF WINDOWS
	// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 27/10/01 ==>    #DEFINE PSAY SAY
#ENDIF

cString :="SRA"
cDesc1  :=" Este programa tem como objetivo, a EmissÆo da Declaracao "
cDesc2  :=" Mensal de Servidores em Atividade                        "
cDesc3  :=" "
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RH_DEC",Len(SX1->X1_GRUPO))
titulo  :="Declaracao Mensal de Servidores em Atividade"
wnrel   :="RH_DEC"
nTipo   :=0
nTamNf  :=32

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := "Declaracao Mensal de Servidores em Atividade"
cabec1 := "Centro de Custo             Nome Funcionario             C.Trabalho        Serie            "
cabec2 := "                                                                                            "
*****      XXXXXXXXXXXXXXXXXXXXXXXXXX--XXXXXXXXXXXXXXXXXXXX-----XX.XX.XXXX------XXXXXXXXXXXXXXXXXXXX
*****                1         2         3         4         5         6         7         8
*****      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678


ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

#IFDEF WINDOWS
	RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 27/10/01 ==>    RptStatus({|| Execute(RptDetail)})
	Return
	// Substituido pelo assistente de conversao do AP5 IDE em 27/10/01 ==>    Function RptDetail
Static Function RptDetail()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1
_xFun:=0
_xFILIAL  :="     "
_xMAT     :=" "
_xNOME    :=" "
_xADMISSA :=" "
_xFUNCAO  :=" "
_xSalario :=0
_xSITFOLH :=" "
_xIDADE   :=0
_xANOS    :=0
_xMESES   :=0
_xSit     :=" "

DbSelectArea("SZX")
DbGoTop()

Do While !Eof()
	
	If SZX->ZX_CC < MV_PAR03 .OR. SZX->ZX_CC > MV_PAR04
		DbSelectArea("SZX")
		DBSkip()
		Loop
	Endif
	
	_numfun:=0
	
	DbSelectArea("SRA")
	DbSetOrder(8)
	DbSeek(xFilial("SRA")+SZX->ZX_CC,.F.)
	
	Do While !eof() .and. SRA->RA_CC == SZX->ZX_CC
		
		_cMat:=SRA->RA_MAT
		
		If SRA->RA_SITFOLH =="D"
			If SRA->RA_DEMISSA < FIRSTDAY(DDATABASE) .OR. SRA->RA_ADMISSA = SRA->RA_DEMISSA
				DbSelectArea("SRA")
				DBSkip()
				Loop
			Endif
		Endif
		
		If SRA->RA_SITFOLH =="A"
			DbSelectArea("SR8")
			DbSetOrder(1)
			DbSeek(xFilial("SR8")+_cMat)
			
			Do while !eof() .and. SR8->R8_MAT == _cMat
				
				_dDtini:=SR8->R8_DATAINI
				_dDtFim:=SR8->R8_DATAFIM
				
				DbSelectArea("SR8")
				DbSkip()
			EndDo
			
			If _dDtini < FIRSTDAY(DDATABASE) .and. _dDtFim < firstday(DDATABASE)
				DbSelectArea("SRA")
				DBSkip()
				Loop
			Endif
			
			If _dDtini < FIRSTDAY(DDATABASE) .and. _dDtfim > lastday(DDATABASE)
				DbSelectArea("SRA")
				DBSkip()
				Loop
			Endif
			
		Endif
		
		If li>55
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		Endif
		
		@li, 00 PSAY SZX->ZX_CC
		@li, 28 PSAY SRA->RA_NOME
		@li, 59 PSAY SRA->RA_NUMCP
		@li, 76 PSAY SRA->RA_SERCP
		_numfun:=_numfun + 1
		
		li:=li + 1
		
		DbSelectArea("SRA")
		DbSkip()
	EndDo
	
	li:=li + 2
	@li, 00 PSAY "Total de Funcionarios..."
	@li, 35 PSAY _numfun Picture "@E 999"
	li:=li + 3
	//-- Divide a Observação em Sub-Arrays com 45 posições
	aObserv := {}
	For nX := 1 to MlCount(AllTrim(SZX->ZX_MENS),45)
		AADD(aObserv, MemoLine(AllTrim(SZX->ZX_MENS),45,nX))
	Next nX
	
	For nx:=1 to len(aObserv)
		@li, 30 PSAY aObserv[nX]
		li:=li + 1
	Next nX
	
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	
	DbSelectArea("SZX")
	DbSkip()
Enddo

SetPrc(0,0)                              // (Zera o Formulario)

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"03","C.Custo De         ?","","","mv_ch3","C",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs,{cPerg,"04","C.Custo Ate        ?","","","mv_ch4","C",8,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})



DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)
Return
