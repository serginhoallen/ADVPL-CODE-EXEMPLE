#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_CLARO ³ Autor ³ Eleandro Casagrande   ³ Data ³ Fev/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importacao de arquivo TXT da Claro Digital                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function DV_CLARO()

@ 100,000 TO 320,540 DIALOG oDlg TITLE "Importacao Arquivo TXT da Claro"
@ 010,005 TO 060,265
@ 025,035 SAY "Esta Rotina permite a importar arquivo TXT da claro digital"
@ 035,035 SAY "com objetivo de imprimir relacao das ligacoes para analise"
@ 070,020 BUTTON "_Importar TXT Claro"        SIZE 80,20 ACTION U_DV_IMCLA()
@ 070,170 BUTTON "_Abandonar"                 SIZE 70,20 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg Centered

Return                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_IMCLA ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importacao de arquivo TXT da Claro Digital                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DV_IMCLA()

cPerg := Padr("IMPCLA",Len(SX1->X1_GRUPO))
_xFIM := chr(13)+chr(10)
cLin  := ""

Private _aArqTrb := {}

// Para garantir que nao ficou nenhum aberto na execucao anterior.
u_ArqTrb ("FechaTodos",,,,_aArqTrb)

_ValidPerg()

If Pergunte(cPerg,.T.)
   _cDiret   := "\claro_digital\"

   _cArquivo := _cDiret + alltrim(mv_par01)

   if !file(_cArquivo)
      msginfo("Arquivo nao encontrado no diretorio estabelecido !!!", "Aviso")
      return
   endif   

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Cria Arquivo Trabalho                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   /*
   u_ArqTrb ("Cria", "ARQ", {{"CAMPO01", "C", 029, 0}, ; // Campo  1 - Nao Usado
                             {"CAMPO02", "C", 025, 0}, ; // Campo  2 - Nao Usado
                             {"CAMPO03", "C", 034, 0}, ; // Campo  3 - Telefone origem
                             {"CAMPO04", "C", 008, 0}, ; // Campo  4 - Data
                             {"CAMPO05", "C", 005, 0}, ; // Campo  5 - Nao Usado
                             {"CAMPO06", "C", 054, 0}, ; // Campo  6 - Local Destino
                             {"CAMPO07", "C", 016, 0}, ; // Campo  7 - Telefone Destino
                             {"CAMPO08", "C", 006, 0}, ; // Campo  8 - Tempo de Duracao
                             {"CAMPO09", "C", 053, 0}, ; // Campo  9 - Nao Usado
                             {"CAMPO10", "C", 036, 0}, ; // Campo 10 - Nao Usado
                             {"CAMPO11", "C", 011, 0}, ; // Campo 11 - Valor da Ligacao
                             {"CAMPO12", "C", 020, 0}}, ; // Campo 12 - Nao Usado
                             {"CAMPO03+CAMPO04"}, ; 
                             _aArqTrb)
                             
   If File( alltrim(_cArquivo) )
      DbSelectArea("ARQ")
      Append From &_cArquivo SDF
   EndIf
	*/
	
	u_ArqTrb ("Cria", "ARQ", {{"CAMPO01", "C", 001, 0}, ; //
                             {"CAMPO02", "C", 012, 0}, ; //
                             {"CAMPO03", "C", 008, 0}, ; //
                             {"CAMPO04", "C", 008, 0}, ; //
                             {"CAMPO05", "C", 025, 0}, ; //
                             {"CAMPO06", "C", 005, 0}, ; //
                             {"CAMPO07", "C", 002, 0}, ; //
                             {"CAMPO08", "C", 010, 0}, ; //
                             {"CAMPO09", "C", 015, 0}, ; //
                             {"CAMPO10", "C", 002, 0}, ; //
                             {"CAMPO11", "C", 008, 0}, ; //
                             {"CAMPO12", "C", 005, 0}, ; //
                             {"CAMPO13", "C", 025, 0}, ; //
                             {"CAMPO14", "C", 002, 0}, ; //
                             {"CAMPO15", "C", 002, 0}, ; //
                             {"CAMPO16", "C", 002, 0}, ; //
                             {"CAMPO17", "C", 020, 0}, ; //
                             {"CAMPO18", "C", 003, 0}, ; //
                             {"CAMPO19", "C", 004, 0}, ; //
                             {"CAMPO20", "C", 010, 0}, ; //
                             {"CAMPO21", "C", 002, 0}, ; //
                             {"CAMPO22", "C", 006, 0}, ; //
                             {"CAMPO23", "C", 003, 0}, ; //
                             {"CAMPO24", "C", 050, 0}, ; //
                             {"CAMPO25", "C", 006, 0}, ; //
                             {"CAMPO26", "C", 001, 0}, ; //
                             {"CAMPO27", "C", 001, 0}, ; //
                             {"CAMPO28", "C", 025, 0}, ; //
                             {"CAMPO29", "C", 002, 0}, ; //
                             {"CAMPO30", "C", 001, 0}, ; //
                             {"CAMPO31", "C", 005, 0}, ; //
                             {"CAMPO32", "C", 013, 0}, ; //
                             {"CAMPO33", "C", 005, 0}, ; //
                             {"CAMPO34", "C", 061, 0}}, ; //
                             {"CAMPO03+CAMPO04"}, ; 
                             _aArqTrb)
	
   If File( alltrim(_cArquivo) )
      DbSelectArea("ARQ")
      Append From &_cArquivo SDF
   EndIf

//   u_showtrb("ARQ")
   
   /*
   u_ArqTrb ("Cria", "ARQ1", {{"CAMPO01", "C", 001, 0}, ; //
                              {"CAMPO02", "C", 012, 0}, ; //
                              {"CAMPO03", "C", 008, 0}, ; //
                              {"CAMPO04", "C", 008, 0}, ; //
                              {"CAMPO05", "C", 025, 0}, ; //
                              {"CAMPO06", "C", 005, 0}, ; //
                              {"CAMPO07", "C", 002, 0}, ; //
                              {"CAMPO08", "C", 010, 0}, ; //
                              {"CAMPO09", "C", 015, 0}, ; //
                              {"CAMPO10", "C", 008, 0}, ; //
                              {"CAMPO11", "C", 005, 0}, ; //
                              {"CAMPO12", "C", 025, 0}, ; //
                              {"CAMPO13", "C", 002, 0}, ; //
                              {"CAMPO14", "C", 002, 0}, ; //
                              {"CAMPO15", "C", 002, 0}, ; //
                              {"CAMPO16", "C", 020, 0}, ; //
                              {"CAMPO17", "C", 003, 0}, ; //
                              {"CAMPO18", "C", 004, 0}, ; //
                              {"CAMPO19", "C", 010, 0}, ; //
                              {"CAMPO20", "C", 002, 0}, ; //
                              {"CAMPO21", "C", 006, 0}, ; //
                              {"CAMPO22", "C", 006, 0}, ; //
                              {"CAMPO23", "C", 003, 0}, ; //
                              {"CAMPO24", "C", 030, 0}, ; //
                              {"CAMPO25", "C", 003, 0}, ; //
                              {"CAMPO26", "C", 040, 0}, ; //
                              {"CAMPO27", "C", 001, 0}, ; //
                              {"CAMPO28", "C", 013, 0}, ; //
                              {"CAMPO29", "C", 005, 0}, ; //
                              {"CAMPO30", "C", 074, 0}}, ; //
                              {"CAMPO03+CAMPO04"}, ; 
                              _aArqTrb)
	
   If File( alltrim(_cArquivo) )
      DbSelectArea("ARQ1")
      Append From &_cArquivo SDF
   EndIf
   
   u_showtrb("ARQ1")
   */

   //return

   //arquivo secundario pra trabalho
   u_ArqTrb ("Cria", "LIG", {{"LIG01", "C", 034, 0}, ; // Campo  3 - Telefone origem
                             {"LIG02", "D", 008, 0}, ; // Campo  4 - data
                             {"LIG03", "C", 054, 0}, ; // Campo  6 - local destino
                             {"LIG04", "C", 016, 0}, ; // Campo  7 - telefone destino
                             {"LIG05", "C", 006, 0}, ; // Campo  8 - tempo de duracao
                             {"LIG06", "N", 018, 2}}, ; // Campo 12 - valor da ligacao
                             {"LIG01+DTOS(LIG02)"}, ; 
                             _aArqTrb)
   
   DbSelectArea("ARQ")
   DbGoTop()
   
   //DbSelectArea("ARQ1")
   //DbGoTop()
   
   DbSelectArea("LIG")
   DbGoTop()
  
   //Processa a importacao
   Processa( {||Imp_Claro()} , "Processando importacao das ligacoes..." )

Endif


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ IMP_CLARO³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Importacao de arquivo TXT da Claro Digital                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imp_Claro() 

dbselectarea("ARQ")
procregua(LastRec())
dbgotop()
do while !eof()
                             
   incproc("Processando registros...") 
   
   If ALLTRIM(arq->campo01) == "3"
  
	   _cFOrig  := ALLTRIM(cValToChar(arq->campo07))+ALLTRIM(arq->campo08)
	   //_dData   := Ctod(Right(arq -> campo04, 02)+"/"+Subst(arq -> campo04 ,05,02)+"/"+Left(arq -> campo04 ,04)) 
	   _dData   := STOD(arq->campo11)
	   _cDesti  := arq->campo13
	   _cFDest  := ALLTRIM(cValToChar(arq->campo19))+ALLTRIM(arq->campo20)
	   _cTempo  := arq->campo22
	   _nValor  := val(arq->campo32)/100000000000
	
	   dbselectarea("LIG")
	   reclock("LIG", .t. )
	   lig -> lig01 := _cFOrig
	   lig -> lig02 := _dData
	   lig -> lig03 := _cDesti
	   lig -> lig04 := _cFDest
	   lig -> lig05 := _cTempo
	   lig -> lig06 := _nValor          
	   msunlock("LIG")
	   
	EndIf
   
   dbselectarea("ARQ")
   dbskip()   

enddo
/*
dbselectarea("ARQ1")
procregua(LastRec())
dbgotop()
do while !eof()
                             
   incproc("Processando registros...") 
   
   If ALLTRIM(arq1->campo01) == "4"
  
	   _cFOrig  := ALLTRIM(cValToChar(arq1->campo07))+ALLTRIM(arq1->campo08)
	   //_dData   := Ctod(Right(arq1->campo04, 02)+"/"+Subst(arq -> campo04 ,05,02)+"/"+Left(arq -> campo04 ,04)) 
	   _dData   := STOD(arq1->campo10)
	   _cDesti  := arq1->campo12
	   _cFDest  := ALLTRIM(cValToChar(arq1->campo18))+ALLTRIM(STRTRAN(arq1->campo19,"-",""))
	   _cTempo  := arq1->campo21
	   _nValor  := val(arq1->campo28)/100000000000
	
	   dbselectarea("LIG")
	   reclock("LIG", .t. )
	   lig->lig01 := _cFOrig
	   lig->lig02 := _dData
	   lig->lig03 := _cDesti
	   lig->lig04 := _cFDest
	   lig->lig05 := _cTempo
	   lig->lig06 := _nValor          
	   msunlock("LIG")
   
   EndIf
      
   dbselectarea("ARQ1")
   dbskip()

enddo
*/

//u_showTrb("LIG")

msginfo("I m p o r t a ç ã o    C o n c l u í d a!","Aviso")
     
if msgbox("Confirma impressao relatorio ?","Aviso","YESNO")
   Rel_claro()
endif

// Para garantir que nao ficou nenhum aberto na execucao anterior.
u_ArqTrb ("FechaTodos",,,,_aArqTrb)

return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relatorio                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rel_Claro()

cString :="LIG"
cDesc1  :="Este programa tem como objetivo, imprimir o relatorio das "
cDesc2  :="ligacoes dos vendedores"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aLinha  :={}
nLastKey:=0
cPerg   :=""
titulo  :="Ligacoes do mes"
wnrel   :="DV_CLARO"
nomeprog:="DV_CLARO"
nTipo   :=0
nLin    :=0
cbcont  :=0
cbtext  := space(10)
_ret    := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})

Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relatorio                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()

nTipo       := IIF(aReturn[4]==1,15,18)
li          := 80
m_pag       := 1
cCancel     := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.

cabec1      := "TEL. ORIGEM    DATA      LOCAL DESTINO         TEL. DESTINO    TEMPO    VALOR LIGACAO     ST"
cabec2      := ""

SetRegua(LastRec())

nTipo   := IIF(aReturn[4]==1,15,18)
li      := 0
m_pag   := 1
li      := 80

dbselectarea("LIG")
DbSetOrder(1) //index on LIG01 + DTOS(LIG02) TO &cArq1
dbgotop()

_Number  := "###############"
_nTotcel := 0            
_nTotdiv := 0
_nTotpar := 0
_z       := 1
do while !eof()
   
   incregua()

	if empty(lig->lig02)
	   dbskip()
	   loop
	endif    

	if li > 58
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
	         
   if _Number <> lig->lig01
      li++
      @ li, 001 psay "Numero do celular: " + lig -> lig01 
      li++
      _Number := lig -> lig01
   EndIf

   if mv_par02 == 1
      // analitico    
                     
      _ret := status_lg( "0"+substr(lig->lig04,1,2)+"-"+substr(lig->lig04,3,8), lig->lig01 )
      @ li, 001 psay lig->lig01                            // telefone origem
      @ li, 016 psay lig->lig02                            // data da ligacao 
      @ li, 026 psay left(lig->lig03,20)                   // local de destino
      @ li, 048 psay left(lig->lig04,12)                   // telefone de destino                    
      @ li, 064 psay left(lig->lig05,06)                   // tempo da ligacao em segundos
      @ li, 076 psay lig->lig06  picture "@E 99,999.99"    // valor da ligacao
      @ li, 090 psay _ret        picture "!"
      
      li++
      
      if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	   endif

   else

      _ret := status_lg( "0"+substr(lig->lig04,1,2)+"-"+substr(lig->lig04,5,8) , lig -> lig01 )
      
      if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	   endif
      
   endif   
   
   _ntotcel := _ntotcel + lig -> lig06
   _ntotdiv := _ntotdiv + iif( _ret == "D" , lig -> lig06 , 0 )
   _ntotpar := _ntotpar + iif( _ret == "P" , lig -> lig06 , 0 )
                
	dbselectarea("LIG")
	dbskip()

   if _number <> lig->lig01
      li++
      @ li, 016 psay "Total do celular -->"
      @ li, 076 psay _ntotcel    picture "@E 99,999.99"
      li++                            
   	if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	   endif
      @ li, 016 psay "Total lig divibom ->"
      @ li, 076 psay _ntotdiv    picture "@E 99,999.99"
      li++                            
   	if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	   endif
      @ li, 016 psay "Total lig partic. ->"
      @ li, 076 psay _ntotpar    picture "@E 99,999.99"
      li++                            
   	if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	   endif

      _ntotcel := _ntotdiv := _ntotpar := 0

   endif   
   
enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)




Static function status_lg (_param , _param2)

_Ret := "P"

// verifica ligacoes efetuadas para a divibom
if alltrim(_param) == '054-32183300' .or. ;
   alltrim(_param) == '054-91290010' .or. ;
   alltrim(_param) == '054-91290020' .or. ;
   alltrim(_param) == '054-91290030' 
   return("D")      
endif
   
 
// verifica as ligacoes para fornecedores
_cQuery := "SELECT COUNT(*) TELEFONE "
_cQuery += " FROM " + RetSqlName('SA2')
_cQuery += " WHERE D_E_L_E_T_ = '' "
_cQuery += " AND A2_TEL = '" + _param + "' "
_cQuery := ChangeQuery(_cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'FOR',.f.,.f.)

If telefone > 0
	_Ret := "D"
   dbclosearea()
   return(_Ret)
else
   dbclosearea()
EndIf                     
            


// verifica as ligacoes para prospects
_cQuery := "SELECT COUNT(*) TELEFONE "
_cQuery += " FROM " + RetSqlName('SUS')
_cQuery += " WHERE D_E_L_E_T_ = '' "
_cQuery += " AND US_TEL = '" + _param + "' "
_cQuery += "  OR US_TEL1 = '" + _param + "' "
_cQuery += "  OR US_TEL2 = '" + _param + "' "
_cQuery += "  OR US_CELULAR = '" + _param + "' "
_cQuery := ChangeQuery(_cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'PRO',.f.,.f.)

//MEMOWRIT("C:\SQL2.SQL",_CQUERY)

If telefone > 0
	_Ret := "D"
   dbclosearea()
	return(_Ret)
else
   dbclosearea()	
EndIf                     
            
             
            
// verifica as ligacoes para os clientes da divibom
_cQuery := "SELECT COUNT(*) TELEFONE "
_cQuery += " FROM "+RetSqlName("SA1") + " A1 "
_cQuery += " WHERE A1.D_E_L_E_T_ = '' "
_cQuery += "   AND A1.A1_TEL      = '" + _param + "' "
_cQuery += "    OR A1.A1_TEL1     = '" + _param + "' "
_cQuery += "    OR A1.A1_TEL2     = '" + _param + "' "
_cQuery += "    OR A1.A1_CELULAR  = '" + _param + "' "
_cQuery := ChangeQuery(_cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CLIROT',.f.,.f.)

If telefone > 0
	_Ret := "D"
   dbclosearea()
   return(_ret)
else
   dbclosearea()   
EndIf                     

return(_ret)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Nome do arquivo     ?","","","mv_ch1","C",50,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Selecione           ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
                    
DbSelectArea("SX1")                                             
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
         If j<=Len(aRegs[i])
            FieldPut(j,aRegs[i,j])
         EndIf
      Next
      MsUnlock()
   EndIf
Next
DbSelectArea(cAlias)
Return