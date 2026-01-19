#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#INCLUDE "TOPCONN.CH"

User Function rh_expsra()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

cPerg   :=Padr("EXPSRAL",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1


@ 0  ,0   TO    280, 400 DIALOG oDlg1 TITLE "                      ***** GERACAO AQUIVOS *****"
@ 16 ,36  TO    110, 170 TITLE "  Gera Planilha Excel com Informacoes do Cadastro de Funcionarios"
@ 120,50  BMPBUTTON TYPE 1 ACTION Continua()
@ 120,090 BMPBUTTON TYPE 5 ACTION Pergunte("EXPSRAL")
@ 120,130 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE  DIALOG oDlg1 CENTERED

Return


// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function Continua
Static Function Continua()
Close(oDlg1)
Processa( {|| _GTFolha() } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     Processa( {|| Execute(RunProc) } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()
Return

Static Function _GTFolha()

cArq:=alltrim(MV_PAR01)

_nHdl = fcreate(cArq,0)
cArq1   := "C:\TEMP\EXP_FOLHA.CSV"
nHdl   := fCreate(cArq1)

_xInicio:=""
_xFIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
_FIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
_cLIN:=""
_xDelim:=";"


_cLin:="Nome;CPF;NomeDaMae;DataDeNascimento;CEPResidencial;EnderecoResidencial;NumeroResidencial;ComplementoResidencial;BairroResidencial;CidadeResidencial;EstadoResidencial;TelefoneResidencial;CodigoEmpresa;TipoOperacao"+_Fim
//_cLin+=_Fim
fWrite(nHdl,_cLin,Len(_cLin))
_cLin:= " "

_cQuery := "SELECT * FROM " + RETSQLNAME ("SRA") + " SRA"
_cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
_cQuery += " AND RA_FILIAL BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"'"
_cQuery += " ORDER BY RA_NOME

tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

Do While !Eof()
	
//Nome;CPF;NomeDaMae;DataDeNascimento;CEPResidencial;EnderecoResidencial;NumeroResidencial;ComplementoResidencial;BairroResidencial;CidadeResidencial;EstadoResidencial;TelefoneResidencial;CodigoEmpresa;TipoOperacao

	incproc()
	_cLin:=_trb->ra_nome+";"+_trb->ra_cic+";"   ;
	+_trb->ra_mae+";" ;
	+SUBSTR(_trb->ra_dtnasc,7,2)+"/"+SUBSTR(_trb->ra_dtnasc,5,2)+"/"+SUBSTR(_trb->ra_dtnasc,1,4)+";"   ;
	+_trb->ra_cep+";"  ;
	+_trb->ra_logrdsc+";"  ;
	+_trb->ra_numend+";"   ;
	+_trb->ra_complem+";"  ;
	+_trb->ra_bairro+";"   ;
	+_trb->ra_municip+";"  ;
	+_trb->ra_estado+";"   ;
	+_trb->ra_telefon+";"  ;
	+_Fim	

	fWrite(nHdl,_cLin,Len(_cLin))
	_cLin:= " "
	
	
	DbSelectArea("_TRB")
	DBSkip()
EndDo

_TRB->(DBCLOSEAREA())

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Cria Perguntas no SX1                                        �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
Local I
Local J
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05

AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1" ,"C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2" ,"C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})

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
