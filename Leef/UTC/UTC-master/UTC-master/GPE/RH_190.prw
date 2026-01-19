#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/07/00
#INCLUDE "GPER190.CH"
#include "topconn.ch"

User Function RH_190()

local _aAmbAnt := U_SalvaAmb ()
local _aAreaAnt := U_ML_SRArea ()
LOCAL cDesc1  := STR0001		//"Relatorio Exame Medico / Contrato Experiência"
LOCAL cDesc2  := STR0002		//"Será impresso de acordo com os parametros solicitados pelo"
LOCAL cDesc3  := STR0003		//"usuário."
LOCAL cString := "SRA"  					// Alias do arquivo principal (Base)
LOCAL aOrd    := {STR0004,STR0005,STR0006}	//"Matrícula"###"Centro de Custo"###"Nome"

//---------------------------------------------------------------|
//- Define Variaveis Private(Basicas)                            |
//---------------------------------------------------------------|
Private aReturn  := {STR0007,1,STR0008,2,2,1,"",1 }	// "Zebrado"###"Administração"
Private NomeProg := "GPER190"
Private aLinha   := {}
Private nLastKey := 0
Private cPerg    := "GPR190"
private _sArqLog := "\system\prog_exp.log"
fErase(_sArqLog)
_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha

//---------------------------------------------------------------|
//- Define Variaveis Private(Programa)                           |
//---------------------------------------------------------------|
Private aPosicao1 := {} // Array das posicoes
Private aTotCc1   := {}
Private aTotFil1  := {}
Private aTotEmp1  := {}
Private aInfo     := {}

//---------------------------------------------------------------|
//- Variaveis Utilizadas na funcao IMPR                          |
//---------------------------------------------------------------|
Private Titulo
Private AT_PRG   := "GPER190"
Private wCabec0  := 2
Private wCabec1  := ""
Private wCabec2  := ""
Private Contfl   := 1
Private Li       := 0
Private nTamanho := "M"

//---------------------------------------------------------------|
//- Verifica as perguntas selecionadas                           |
//---------------------------------------------------------------|
pergunte("GPR190",.F.)

//---------------------------------------------------------------|
//- Variaveis utilizadas para parametros                         |
//- mv_par01        //  Filial De                                |
//- mv_par02        //  Filial Ate                               |
//- mv_par03        //  Centro de Custo De                       |
//- mv_par04        //  Centro de Custo Ate                      |
//- mv_par05        //  Matricula De                             |
//- mv_par06        //  Matricula Ate                            |
//- mv_par07        //  Nome De                                  |
//- mv_par08        //  Nome Ate                                 |
//- mv_par09        //  Data De                                  |
//- mv_par10        //  Data Ate                                 |
//- mv_par11        //  Relação 1-Exame Medico 2-Contr. Exper.   |
//- mv_par12        //  Situacoes                                |
//- mv_par13        //  Categorias                               |
//- mv_par14        //  Imprime C.C em Outra Pagina              |
//---------------------------------------------------------------|
//cTit := STR0009		//" RELAÇÃO DE EXAME MEDICO / CONTRATO DE EXPERIENCIA "
cTit:=" "
//---------------------------------------------------------------|
//- Envia controle para a funcao SETPRINT                        |
//---------------------------------------------------------------|
wnrel:="GPER190"            //Nome Default do relatorio em Disco
//wnrel:=SetPrint(cString,wnrel,cPerg,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)


//---------------------------------------------------------------|
//- Carregando variaveis mv_par?? para Variaveis do Sistema.     |
//---------------------------------------------------------------|
nOrdem     := aReturn[8]
cFilDe     := "0000"
cFilAte    := "9999"
cCcDe      := "0000000"
cCcAte     := "9999999"
cMatDe     := "000000"
cMatAte    := "999999"
cNomeDe    := "AAAAAAAAA"
cNomeAte   := "ZZZZZZZZZ"
//dDataDe    := mv_par09
//dDataAte   := mv_par10
nTipRel    := mv_par11
cSituacao  := " A*FT"
cCategoria := mv_par13
lSalta     := If( mv_par14 == 1 , .T. , .F. )

ndia := Str(DOW(DATE()))

//dnum:=retorna_soma((DOW(DATE())))
dnum:=retorna_soma((DOW(DDATABASE)))
//xData1 := Date() + dnum     //proxima segunda - feira
//xData2 := Date() + dnum + 12 // proxima segunda - feira + 6 ( de segunda a domingo) 2 SEMANAS
xData1 := dDatabase + dnum     //proxima segunda - feira
xData2 := dDatabase + dnum + 13 // proxima segunda - feira + 6 ( de segunda a domingo) 2 SEMANAS
dDataDe    := xData1
dDataAte   := xData2
cDet1 := Repl("-",132)
_Log(cDet1)
_Log("Vencimento de Contrato de Experiencia Ref ao Periodo "+dtoc(dDataDe)+" a "+dtoc(dDataAte))
_Log(cDet1)


If	mv_par11 == 1
	//	Titulo  := STR0010		//" RELACAO DE EXAME MEDICO "
	Wcabec1 := STR0011 + SubStr(DtoC(dDataBase),4,2)+"/"+SubStr(DtoC(dDataBase),7,IF(nTData==10,4,2))	//"MES/ANO REFERENCIA: "
	_Log(Wcabec1)
	_Log(_Fim)
Else
	//	Titulo  := STR0012		//" RELACAO DE VENCIMENTOS DE CONTRATO DE EXPERIENCIA "
	Wcabec1 := STR0013 + PADR(DtoC(dDataBase),10)		//"DATA REFERENCIA: "
	_Log(_Fim)
Endif
//Wcabec2 := STR0014+If(mv_par11==1,SPACE(02)+STR0015,STR0016+" "+STR0022) //"FILIAL  C. CUSTO   MATR.   NOME FUNCIONARIO                    DATA ADMISSAO    "###"EXAME MEDICO"###"CONTR.EXPER.PrimeiroPERIOD."###"CONTR.EXPER.SegundoPERIOD."
Wcabec2 := "FILIAL  C. CUSTO   MATR.   NOME FUNCIONARIO               DATA ADMISSAO    C.EXPER 1o.PERIODO    SALARIO C.EXPER 2o.PERIODO    SALARIO   FUNCAO."
_Log(Wcabec2)
_Log(_Fim)

//If nLastKey == 27
//	Return
//Endif

//SetDefault(aReturn,cString)

//If nLastKey == 27
//	Return
//Endif

//RptStatus({|lEnd| GR190Imp(@lEnd,wnRel,cString)},cTit)

GR190Imp(@lEnd,wnRel,cString)

U_ML_SRArea (_aAreaAnt)
U_SalvaAmb (_aAmbAnt)

If dow(date()) == getmv("TN_GERAVEN") .and. getmv("TN_DATAENV") <> DTOS(DATE())
	
	private _aArq := {}
	AADD(_aArq  ,"\system\prog_exp.log")
	pText := "arquivo contendo dados de Vencimento CONTRATO EXPERIENCIA "
	pText += "Ref ao Periodo "+dtoc(DdataDe)+" a "+dtoc(DdataAte)
	pTit  := "Venc Contrato Experiencia Ref ao Periodo "+dtoc(DdataDe)+" a "+dtoc(DdataAte)
	pTo	  := "scheila.ertel@utcleaf.com.br;deidi.boeck@utcleaf.com.br;joice.silva@utcleaf.com.br;eliana.wagner@utcleaf.com.br" 
	_cFrom:= getmv("MV_RELFROM")


    u_dz_enmail(pText,pTit,pTo,,,_aArq,_cFrom)	
	putmv("TN_DATAENV",DTOS(DATE()))

Endif

	U_ML_SRArea (_aAreaAnt)
	U_SalvaAmb (_aAmbAnt)

//Endif

GPEA010()

Return

/*
|---------------------------------------------------------------------------|
|---------------------------------------------------------------------------|
|---------------------------------------------------------------------------|
|  Função      GPER190    Autor   R.H. - Marcos Stiefano  Data   04.01.96   |
|---------------------------------------------------------------------------|
|  Descrição   Relario Contrato Experiencia / Exame Medico                  |
|---------------------------------------------------------------------------|
|  Sintaxe e  GPR190Imp(lEnd,wnRel,cString)                                 |
|---------------------------------------------------------------------------|
|  Parametros  lEnd        - A??o do Codelock                               |
|              wnRel       - Título do relatório                            |
|  Parametros  cString     - Mensagem			                            |
|---------------------------------------------------------------------------|
|  Uso        Generico                                                      |
|---------------------------------------------------------------------------|
|---------------------------------------------------------------------------|
|---------------------------------------------------------------------------|
*/
Static Function GR190Imp(lEnd,WnRel,cString)
//---------------------------------------------------------------|
//- Define Variaveis Locais (Basicas)                            |
//---------------------------------------------------------------|
LOCAL CbTxt //Ambiente
LOCAL CbCont
Local aCodFol := {}
Local nCont   := 0

/*
//---------------------------------------------------------------|
//- Variaveis de Acesso do Usuario                               |
//---------------------------------------------------------------|
*/
Local cAcessaSRA	:= &( " { || " + ChkRH( "GPER190" , "SRA" , "2" ) + " } " )

dbSelectArea( "SRA" )
If nOrdem == 1
	dbSetOrder( 1 )
ElseIf nOrdem == 2
	dbSetOrder( 2 )
ElseIf nOrdem == 3
	DbSetOrder(3)
Endif

DbGoTop()

If nOrdem == 1
	dbSeek(cFilDe + cMatDe,.T.)
	cInicio := "SRA->RA_FILIAL + SRA->RA_MAT"
	cFim    := cFilAte + cMatAte
ElseIf nOrdem == 2
	dbSeek(cFilDe + cCcDe + cMatDe,.T.)
	cInicio := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT"
	cFim    := cFilAte + cCcAte + cMatAte
ElseIf nOrdem == 3
	DbSeek(cFilDe + cNomeDe + cMatDe,.T.)
	cInicio := "SRA->RA_FILIAL + SRA->RA_NOME + SRA->RA_MAT"
	cFim    := cFilAte + cNomeAte + cMatAte
Endif

cFilialAnt := "  "
cCcAnt     := Space(9)

dbSelectArea( "SRA" )
//SetRegua(SRA->(RecCount()))

While   !EOF() .And. &cInicio <= cFim
	
	//---------------------------------------------------------------|
	//- Movimenta Regua Processamento                                |
	//---------------------------------------------------------------|
	//    IncRegua()
	
	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
	Endif
	
	If SRA->RA_FILIAL # cFilialAnt
		If !fInfo(@aInfo,SRA->RA_FILIAL)
			Exit
		Endif
		dbSelectArea( "SRA" )
		cFilialAnt := SRA->RA_FILIAL
	Endif
	
	//---------------------------------------------------------------|
	//- Consiste Parametrizacao do Intervalo de Impressao            |
	//---------------------------------------------------------------|
	If (Sra->Ra_Nome < cNomeDe) .Or. (Sra->Ra_Nome > cNomeAte) .Or. ;
		(Sra->Ra_Mat < cMatDe) .Or. (Sra->Ra_Mat > cMatAte) .Or. ;
		(Sra->Ra_CC < cCcDe) .Or. (Sra->Ra_CC > cCCAte)
		fTestaTotal()
		Loop
	EndIf
	
	/*
	//---------------------------------------------------------------|
	//-Consiste Filiais e Acessos                                    |
	//---------------------------------------------------------------|
	*/
	IF !( SRA->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
		fTestaTotal()
		Loop
	EndIF
	
	//---------------------------------------------------------------|
	//- Verifica Data De / Ate da Data Exame - Data Vencimento       |
	//---------------------------------------------------------------|
	If  nTipRel == 1
		If  DtoS(SRA->RA_EXAMEDI) < DtoS(dDataDe) .Or. DtoS(SRA->RA_EXAMEDI) > DtoS(dDataAte)
			fTestaTotal()
			Loop
		Endif
	Elseif nTipRel == 2
		If DtoS(SRA->RA_VCTEXP2) < DtoS(dDataDe).Or. DtoS(SRA->RA_VCTEXP2) > DtoS(dDataAte)
			If  DtoS(SRA->RA_VCTOEXP) < DtoS(dDataDe) .Or. DtoS(SRA->RA_VCTOEXP) > DtoS(dDataAte)
				fTestaTotal()
				Loop
			Endif
		Endif
	Endif
	
	//---------------------------------------------------------------|
	//- Verifica Situacao e Categoria do Funcionario                 |
	//---------------------------------------------------------------|
	If  !( SRA->RA_SITFOLH $ cSituacao ) .OR. !( SRA->RA_CATFUNC $ cCategoria )
		fTestaTotal()
		Loop
	Endif
	
	//---------------------------------------------------------------|
	//- Calcula o Bloco para o Funcionario                           |
	//---------------------------------------------------------------|
	aPosicao1 := { } // Limpa Arrays
	Aadd( aPosicao1 , { 0 } )
	
	//---------------------------------------------------------------|
	//- Atualiza o Bloco para os Totalizadores                       |
	//---------------------------------------------------------------|
	nPos0 := nCont + 1
	Atualiza(@aPosicao1,1,nPos0)
	
	//---------------------------------------------------------------|
	//- Atualizando Totalizadores                                    |
	//---------------------------------------------------------------|
	fAtuCont(@aToTCc1)  // Centro de Custo
	fAtuCont(@aTotFil1) // Filial
	fAtuCont(@aTotEmp1) // Empresa
	
	//---------------------------------------------------------------|
	//- Impressao do Funcionario                                     |
	//---------------------------------------------------------------|
	fImpFun()
	
	fTestaTotal()  // Quebras e Skips
EndDo

//---------------------------------------------------------------|
//- Termino do Relatorio                                         |
//---------------------------------------------------------------|
dbSelectArea( "SRA" )
Set Filter to
dbSetOrder(1)
Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()

*-------------------------------------------*
Static Function Atualiza(aMatriz,nElem,nPos0)
*-------------------------------------------*
aMatriz[nElem,1] := nPos0

Return Nil

*--------------------------*
Static Function fTestaTotal
*--------------------------*
dbSelectArea( "SRA" )
cFilialAnt := SRA->RA_FILIAL              // Iguala Variaveis
cCcAnt     := SRA->RA_CC
dbSkip()

If  Eof() .Or. &cInicio > cFim
	fImpCc()
	fImpFil()
	fImpEmp()
Elseif cFilialAnt # SRA->RA_FILIAL
	fImpCc()
	fImpFil()
Elseif cCcAnt # SRA->RA_CC
	fImpCc()
Endif

Return Nil

*------------------------*
Static Function fImpFun()
*------------------------*

_nValor1:=0
_nValor2:=0

// Vencimento primeiro periodo

_nMes1:=DateDiffDay( SRA->RA_VCTOEXP, dDatabase )
_nMeses:=IIF(_nMes1 > 999,"999",alltrim(str(DateDiffDay( SRA->RA_VCTOEXP, dDatabase ))))
_Funcao:=SRA->RA_CODFUNC
_DescFun:=POSICIONE("SRJ",1,xFilial("SRJ")+_Funcao,"RJ_DESC")
_xFilial:=SRA->RA_FILIAL

/*
_cQuery := "SELECT * FROM " + RETSQLNAME ("ZZ7")
_cQuery += " WHERE D_E_L_E_T_ = ' '"
_cQuery += " AND ZZ7_CARGO = '" + _Funcao + "'"
_cQuery += " AND ZZ7_FILIAL = '" + _xFilial + "'"
_cQuery += " AND " + _nMeses + " BETWEEN ZZ7_MESES AND ZZ7_MESES1"

tcquery _cQuery new alias _trb

_nValor1:= _trb->zz7_valor

_trb -> (dbclosearea ())

//--------------------------------
*/

// Vencimento segundo periodo

_nMes1:=DateDiffDay(SRA->RA_VCTEXP2, SRA->RA_ADMISSA )
_nMeses:=IIF(_nMes1 > 999,"999",alltrim(str(DateDiffDay(SRA->RA_VCTEXP2, SRA->RA_ADMISSA ))))

_nMeses:=(soma1(_nMeses))
_nMeses:=(soma1(_nMeses))
//msgalert(_nMeses)

/*
_cQuery := "SELECT * FROM " + RETSQLNAME ("ZZ7")
_cQuery += " WHERE D_E_L_E_T_ = ' '"
_cQuery += " AND ZZ7_CARGO = '" + _Funcao + "'"
_cQuery += " AND ZZ7_FILIAL = '" + _xFilial + "'"
_cQuery += " AND " + _nMeses + " BETWEEN ZZ7_MESES AND ZZ7_MESES1"

tcquery _cQuery new alias _trb

_nValor2:= _trb->zz7_valor

_trb -> (dbclosearea ())

//--------------------------------
*/

cDet := "  "+SRA->RA_FILIAL+"    "+Subs(SRA->RA_CC+Space(11),1,11)+SRA->RA_MAT+"  "+Left(SRA->RA_NOME,30)
cDet += SPACE(6) + PADR(DtoC(SRA->RA_ADMISSA),10)
//cDet += Iif(nTipRel == 1 , SPACE(6) + PADR(DtoC(SRA->RA_EXAMEDI),10) , SPACE(10) + PADR(DtoC(SRA->RA_VCTOEXP),10)+space(10)+PADR(DtoC(SRA->RA_VCTEXP2),10))
cDet += Iif(nTipRel == 1 , SPACE(6) + PADR(DtoC(SRA->RA_EXAMEDI),10) , SPACE(10) + PADR(DtoC(SRA->RA_VCTOEXP),10)+space(5)+alltrim(str(_nValor1))+space(11)+PADR(DtoC(SRA->RA_VCTEXP2),10))+space(5)+alltrim(str(_nValor2))+SPACE(5)+alltrim(_DescFun)

_Log(cDet)
_log(_Fim)
Impr(cDet,"C")

Return Nil

*-----------------------*
Static Function fImpCc()
*-----------------------*
Local lRetu1 := .T.

If  Len(aTotCc1) == 0 .Or. nOrdem # 2
	Return Nil
Endif

cDet := Repl("-",132)
//_Log(cDet)
Impr(cDet,"C")
cDet := STR0017+ cCcAnt +" - "+DescCc(cCcAnt,cFilialAnt) + Space(11)		//"TOTAL C.CUSTO -> "
//_Log(cDet)
lRetu1 := fImpComp(aTotCc1) // Imprime

aTotCc1 :={}      // Zera

cDet := Repl("-",132)
_Log(cDet)
Impr(cDet,"C")

//---------------------------------------------------------------|
//- Salta de Pagina na Quebra de Centro de Custo (lSalta = .T.)  |
//---------------------------------------------------------------|
If lSalta
	Impr("","P")
Endif

Return Nil

*------------------------*
Static Function fImpFil()
*------------------------*
Local lRetu1 := .T.
Local cDescFil

If  Len(aTotFil1) == 0
	Return Nil
Endif

If  nOrdem # 2
	cDet := Repl("-",132)
	_Log(cDet)
	Impr(cDet,"C")
Endif

cDescFil := aInfo[1]
cDet     := STR0018 + cFilialAnt+" - " + cDescFil + Space(24)	//"TOTAL FILIAL -> "
//_Log(cDet)

lRetu1 := fImpComp(aTotFil1) // Imprime

aTotFil1 :={}      // Zera

cDet := Repl("-",132)
_Log(cDet)
Impr(cDet,"C")

Return Nil

*------------------------*
Static Function fImpEmp()
*------------------------*
Local lRetu1 := .T.

If  Len(aTotEmp1) == 0
	Return Nil
Endif

cDet := STR0019+aInfo[3]+Space(3)	//"TOTAL EMPRESA -> "
//_Log(cDet)

lRetu1 := fImpComp(aTotEmp1) // Imprime

aTotEmp1 :={}      // Zera

cDet := Repl("-",132)
_Log(cDet)
Impr(cDet,"C")

Impr("","F")

Return Nil

*-------------------------------------------------------------*
Static Function fImpComp(aPosicao) // Complemento da Impressao
*-------------------------------------------------------------*
//---------------------------------------------------------------|
//- Resultado de Impressao para testar se tudo nao esta zerado   |
//---------------------------------------------------------------|
Local nResImp := 0

//---------------------------------------------------------------|
//- Auxiar para Tratamento do Bloco de Codigo                    |
//---------------------------------------------------------------|
AeVal(aPosicao,{ |X| nResImp += X[1] })  // Testa se a Soma == 0

//---------------------------------------------------------------|
//- Imprime se Possui Valores                                    |
//---------------------------------------------------------------|
If  nResImp > 0
	cDet += TRANSFORM(aPosicao[1,1],"@E 999,999,999")
	cDet += If( aPosicao[1,1] == 1 ,STR0020,STR0021)	//"  FUNCIONARIO"###"  FUNCIONARIOS"
	_Log(cDet)
	Impr(cDet,"C")
	Return( .T. )
Else
	Return( .F. )
Endif

*---------------------------------------------------------*
Static Function fAtuCont(aArray1)  // Atualiza Acumuladores
*---------------------------------------------------------*
If  Len(aArray1) > 0
	aArray1[1,1] += aPosicao1[1,1]
Else
	aArray1      := Aclone(aPosicao1)
Endif

Return Nil


Static Function _Log(_sTexto)

Local _nHdl    := 0
If file (_sArqLog)
	_nHdl = fOpen(_sArqLog, 1)
Else
	_nHdl = fCreate(_sArqLog, 0)
Endif

fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
fWrite(_nHdl, _sTexto + chr (13) + chr (10))
fClose(_nHdl)

return

/***********************************************
* retora a soma para calculo da proxima segunda
************************************************/
Static function retorna_soma(xn)
local soma_dia
Do Case
	Case xn == 7   //sabado
		soma_dia := 2
	Case xn == 6   //sexta - feira
		soma_dia := 3
	Case xn == 5   //quinta - feira
		soma_dia := 4
	Case xn == 4   //quarta  - feira
		soma_dia := 5
	Case xn == 3   //terca - feira
		soma_dia := 6
	Case xn == 2  // segunda - feira
		soma_dia := 7
	Case xn == 1 // domigo
		soma_dia := 1
EndCase
return(soma_dia)

