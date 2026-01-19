#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} _exp_Tic
Este programa ira gerar arquivo texto contendo informacoes
referentes aos valores do Ticket RefeiSul 
@author Satdtbus
@since 08/10/2001
@version 1.0
/*/User Function _exp_Tic()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

cPerg:=Padr("EXPTIC",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

@ 0,0 TO 135,360 DIALOG oDlg TITLE " Atencao! " // Define janela
@ 01,02 TO 45,178 // Define box
// Exibe msg na janela
@ 10,10 Say " Este programa ira gerar arquivo texto contendo informacoes "
@ 20,10 Say " referentes aos valores do Ticket RefeiSul"
@ 30,10 Say "                            "

// Define botoes...
@ 50,090 BMPBUTTON TYPE 5 ACTION Pergunte("EXPTIC") // Este botao executa as perguntas
@ 50,120 BMPBUTTON TYPE 1 ACTION Continua() // Este botao executa a funcao Continua()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     @ 50,120 BMPBUTTON TYPE 1 ACTION Execute(Continua) // Este botao executa a funcao Continua()
@ 50,150 BMPBUTTON TYPE 2 ACTION Close(oDlg)       // Este botao fecha a janela e termina

ACTIVATE DIALOG oDlg CENTERED // Ativa a janela

Return

Static Function Continua()

Close(oDlg)
Processa( {|| _Geraadm() } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     Processa( {|| Execute(RunProc) } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()

_Geraadm()

_GerNovos()

Close(oDlg)

Return

Static Function _Geraadm()

cArq:=alltrim(MV_PAR01)+"_Antig"

_nHdl = fcreate(cArq,0)
_xInicio:=""
_xFIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
_cLIN:=""
_xDelim:=";"
//------------------------------------------------------------ HEADER


_cQuery := "SELECT * FROM SRC010 SRC, SRA010 SRA"  //somente a conesul possui
_cQuery += " WHERE SRC.D_E_L_E_T_ <> '*'"
_cQuery += " AND SRA.D_E_L_E_T_ <> '*'"
_cQuery += " AND RC_FILIAL = RA_FILIAL"
_cQuery += " AND RA_FILIAL BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR03+"'
_cQuery += " AND RA_MAT BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"' 
_cQuery += " AND RA_CC BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' 
_cQuery += " AND RC_MAT = RA_MAT"
_cQuery += " AND RC_PD = '424'" 
_cQuery += " AND RA_ADMISSA < '"+DTOS(MV_PAR08)+"' 
_cQuery += " ORDER BY RA_FILIAL,RA_CC,RA_NOME"


tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

nProds  := RecCount()
ProcRegua(nProds)

Do While !Eof()

		incproc("Gerando informacoes Ticket para "+_trb->ra_nome)
			
			_cLin := _trb->ra_nome + ';'
			_cLin +=  ';'	      
			_cLin +=  ';'
			_cLin +=  ';'
			_cLin += _trb->ra_cic + ';'
	        _cLin +=  ';'
            _cLin += alltrim(str(POSICIONE("SZV",5,xFilial("SZV")+_trb->ra_mat+mv_par09,"ZV_VALOR")))
			_cLIN +=_xFim
			
			If fWrite(_nHdl,_cLin,Len(_cLin)) != Len(_cLin)
				If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
					X:=X
				Endif
			Endif
			
	DbSelectArea("_TRB")
	DBSkip()
EndDo

_TRB->(DBCLOSEAREA())


fClose(_nHdl)

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Cria Perguntas no SX1                                        �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05

AADD(aRegs,{cPerg,"01","Arq. a Exportar    ?","","","mv_ch1" ,"C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","DIR",""})
AADD(aRegs,{cPerg,"02","Filial De          ?","","","mv_ch2" ,"C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"03","Filial Ate         ?","","","mv_ch3" ,"C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"04","C de Custo De      ?","","","mv_ch4" ,"C",09,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs,{cPerg,"05","C de Custo Ate     ?","","","mv_ch5" ,"C",09,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs,{cPerg,"06","Matricula De       ?","","","mv_ch6" ,"C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"07","Matricula Ate      ?","","","mv_ch7" ,"C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"08","Admissao a Partir  ?","","","mv_ch8" ,"D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Mes/Ano Ref        ?","","","mv_ch9" ,"C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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


Static Function _GerNovos()

cArq:=alltrim(MV_PAR01)+"_novos"

_nHdl = fcreate(cArq,0)
_xInicio:=""
_xFIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
_cLIN:=""
_xDelim:=";"
//------------------------------------------------------------ HEADER


_cQuery := "SELECT * FROM SRC010 SRC, SRA010 SRA"  //somente a conesul possui
_cQuery += " WHERE SRC.D_E_L_E_T_ <> '*'"
_cQuery += " AND SRA.D_E_L_E_T_ <> '*'"
_cQuery += " AND RC_FILIAL = RA_FILIAL"
_cQuery += " AND RA_FILIAL BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR03+"'
_cQuery += " AND RA_MAT BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"' 
_cQuery += " AND RA_CC BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' 
_cQuery += " AND RC_MAT = RA_MAT"
_cQuery += " AND RC_PD = '424'" 
_cQuery += " AND RA_ADMISSA >= '"+DTOS(MV_PAR08)+"' 
_cQuery += " ORDER BY RA_FILIAL,RA_CC,RA_NOME"


tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

nProds  := RecCount()
ProcRegua(nProds)

Do While !Eof()
	
		incproc("Gerando informacoes Ticket para "+_trb->ra_nome)
			
			_cLin := _trb->ra_nome + ';'
			_cLin += _trb->ra_apelido + ';'	//
			_cLin += _trb->ra_mat + ';'
			_cLin += _trb->ra_cc + ';'
			_cLin += _trb->ra_cic + ';'
	        _cLin += IIF(!EMPTY(_TRB->RA_NASC),dtoc(stod(_TRB->RA_NASC)),'') + ';'
//            _cLin += strzero((_trb->rc_valor),13,2)
            _cLin += alltrim(str(POSICIONE("SZV",5,xFilial("SZV")+_trb->ra_mat+mv_par09,"ZV_VALOR")))
			_cLIN +=_xFim
			
			If fWrite(_nHdl,_cLin,Len(_cLin)) != Len(_cLin)
				If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
					X:=X
				Endif
			Endif
			
	DbSelectArea("_TRB")
	DBSkip()
EndDo

_TRB->(DBCLOSEAREA())

fClose(_nHdl)

Return

