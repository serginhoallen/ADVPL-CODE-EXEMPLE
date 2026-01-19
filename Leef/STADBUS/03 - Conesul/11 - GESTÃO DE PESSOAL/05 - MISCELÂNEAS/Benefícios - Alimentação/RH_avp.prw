#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF


/*/{Protheus.doc} _avisoind
Este programa tem como objetivo, Imprimir o Formulario de Aviso Previo Indenizado
@author Stadtbus
@since 23/08/2000
@version 1.0
/*/User Function _avisoind()        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00


SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NLIN,NTAMNF,LI,M_PAG,_ZMAT,_XMAT")
SetPrvt("CALIAS,AREGS,I,J,")

cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir o Formulario "
cDesc2  :="de Aviso Previo Indenizado"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RH_AVP",Len(SX1->X1_GRUPO))
titulo  :="Aviso Previo Trabalhado"
wnrel   :="RH_AVP"
nTipo   :=0
nLin    :=0
nTamNf  :=32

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
	RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==>    RptStatus({|| Execute(RptDetail)})
	Return
	// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==>    Function RptDetail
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
li    := 0
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o Arquivo na ordem correta.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_zMAT:="######"
DbSelectArea("SRA")                // * Cadastro de Funcionarios
DbSetOrder(1)
DbSeek(xFilial()+mv_par01,.T.)
Do While !Eof() .and. xFilial() == SRA->RA_FILIAL .And. SRA->RA_MAT <= mv_par02
	_xMat:=SRA->RA_MAT
	If _zMAT <> _xMAT
		If _zMAT <> "######"
			li := 0
		Endif
		_zMAT:=_xMAT
	Endif
	
	_dAdmissa:= SRA->RA_ADMISSA
	
	U__CalcAviso(_xMat,_dAdmissa,mv_par03)
	
	li := li + 2
	@ li, 025 PSAY "AVISO  PREVIO  DO  EMPREGADOR"
	li := li + 2
	@ li, 025 PSAY "         (INDENIZADO)"
	li := li + 4
	@ li, 000 PSAY "De....:"+Left(SM0->M0_NOMECOM,30) +Space(10)+"     CGC...:"
	@ li, 061 PSAY SM0->M0_CGC Picture"@R 99.999.999/9999-99"   
	li := li + 2
	@ li, 000 PSAY "Para..:"+SRA->RA_MAT+"-"+Left(SRA->RA_NOME,30) + Space(10) + "     CTPS..:  "+SRA->RA_NUMCP+"/"+SRA->RA_SERCP
	li := li + 3
	@ li, 000 PSAY replicate("-",80)
	li := li + 2
	@ li, 004 PSAY "Pela presente, levamos ao conhecimento de V.Sa. que nao mais convindo a esta"
	li := li + 1
	@ li, 000 PSAY "empresa manter seu Contrato de  Trabalho, vimos por  meio deste, rescindi-lo, na"
	li := li + 1
	@ li, 000 PSAY "forma da legislacao  pertinente,  devendo  V.Sa. cessar  suas atividades em "
	li := li + 1
   	@ li, 000 PSAY "___/____/____"
	li := li + 2
	@ li, 004 PSAY "Esclarecemos que o presente nao implica em prejuizo no pagamento de todos os"
	li := li + 1
	@ li, 000 PSAY "seus  direitos legais."
	li := li + 2
	@ li, 004 PSAY "Agradecemos a cooperacao prestada por V.Sa. ate a presente data, e solicita-"
	li := li + 1
	@ li, 000 PSAY "mos a devolucao deste aviso com o seu CIENTE."
	li := li + 4
	@ li, 004 PSAY +LEFT(SM0->M0_CIDCOB,30)+", ____/____/_____. "
	li := li + 4
	@ li, 000 PSAY replicate("_",30)+space(10)+replicate("_",30)
	li := li + 1
	@ li, 000 PSAY LEFT(SM0->M0_NOMECOM,30)+space(10)+Left(SRA->RA_NOME,30)
	li := li + 2
	@li,0     PSAY replicate("-",80)
	li := li + 2
	@ li, 000 PSAY "IMPORTANTE:"
	li := li + 2
	@ li, 000 PSAY "Solicitamos  seu comparecimento no local abaixo indicado no dia ____/____/____ as "
	li := li + 1
	@ li, 000 PSAY "___:___ horas, de posse da  C.T.P.S. Sendo Menor de idade devera fazer-se  acompa-"
	li := li + 1
	@ li, 000 PSAY "nhar de um representante legal."
	li := li + 2
	@ li, 000 PSAY "Local do acerto: "
	li := li + 2
	@ li, 000 PSAY "Endereco: "   
	li := li + 1
	@li,0     PSAY replicate("-",80)
	li := li + 1
	DbSkip()
Enddo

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
// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/        Ordem/Pergunta/       Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Matricula Inicial  ","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"02","Matricula Final    ","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"03","Data Demissao      ","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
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


User Function _CalcAviso(_cMat,_dAdmissa,mv_par03)

	_NQTEDIAS:=0
	_DIASAV:= DateDiffYear( mv_par03 , _dAdmissa) //Apura Diferenca em Anos entre duas Datas
	
	If _DIASAV < 1
		_NQTEDIAS:=30
	ELSEIF _DIASAV == 1
		_NQTEDIAS:=33
	ELSEIF _DIASAV == 2
		_NQTEDIAS:=36
	ELSEIF _DIASAV == 3
		_NQTEDIAS:=39
	ELSEIF _DIASAV == 4
		_NQTEDIAS:=42
	ELSEIF _DIASAV == 5
		_NQTEDIAS:=45
	ELSEIF _DIASAV == 6
		_NQTEDIAS:=48
	ELSEIF _DIASAV == 7
		_NQTEDIAS:=51
	ELSEIF _DIASAV == 8
		_NQTEDIAS:=54
	ELSEIF _DIASAV == 9
		_NQTEDIAS:=57
	ELSEIF _DIASAV == 10
		_NQTEDIAS:=60
	ELSEIF _DIASAV == 11
		_NQTEDIAS:=63
	ELSEIF _DIASAV == 12
		_NQTEDIAS:=66
	ELSEIF _DIASAV == 13
		_NQTEDIAS:=69
	ELSEIF _DIASAV == 14
		_NQTEDIAS:=72
	ELSEIF _DIASAV == 15
		_NQTEDIAS:=75
	ELSEIF _DIASAV == 16
		_NQTEDIAS:=78
	ELSEIF _DIASAV == 17
		_NQTEDIAS:=81
	ELSEIF _DIASAV == 18
		_NQTEDIAS:=84
	ELSEIF _DIASAV == 19
		_NQTEDIAS:=87
	ELSEIF _DIASAV >= 20
		_NQTEDIAS:=90
	ENDIF

    _cSind   := POSICIONE("SRA",1,xFilial("SRA")+_cMat,"RA_SINDICA")
	_cMesDis := POSICIONE("RCE",1,xFilial("RCE")+_cSind,"RCE_MESDIS") 
     

	If strzero(MONTH(MV_PAR03 + _NQTEDIAS),2,0) == strzero((Val(_cMesDis) - 1),2,0)
   		MSGALERT("Atencao !!!! Funcionário esta em periodo de Conveção Coletiva")
   		Return()
	Endif      

Return .T.	