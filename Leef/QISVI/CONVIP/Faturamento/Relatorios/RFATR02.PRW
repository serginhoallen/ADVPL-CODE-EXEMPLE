#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RFATR02     º Autor ³ Roberto Batista  º Data ³  31/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio analitico de clientes inativos                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ exclusio CORDEL                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function RFATR02()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Relação de Clientes que não comprar a mais de "
Local cPict         := ""
Local titulo        := "Relação de Clientes Inativos "
Local nLin          := 80
Local Cabec1        := " NOME FANTASIA                                                DDD   TELEFONE                         CONTATO             Con.Pgto.Ult.NF                            DT.ULT.COMPRA"
Local Cabec2        := ""
Local imprime       := .T.
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "FATR02"
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := "FATR02"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "RFATR02"
Private cString     := "TRB"
SetPrvt("aOrd")
// Alterado em 13/10/2005 -  Conforme solicitacao Sr.Max
//aOrd := {"Cliente","Vendedor"}
aOrd := {"Vendedor"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//VALIDPERG(.T.)             
Pergunte(cPerg, .T.)

wnrel := SetPrint("SA1",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)
//wnrel  :=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.)

nOrdem := aReturn[8]

// Alterado em 13/10/2005 -  Conforme solicitacao Sr.Max
/*
IF nOrdem == 1
	Cabec1 := " NOME FANTASIA                                                VENDEDOR                       DDD   TELEFONE                         CONTATO             Con.Pgto.Ult.NF                            DT.ULT.COMPRA"
Else
	Cabec1 := " VENDEDOR                       NOME FANTASIA                                                DDD   TELEFONE                         CONTATO             Con.Pgto.Ult.NF                            DT.ULT.COMPRA"
Endif                          
*/
Cabec1 := " VENDEDOR                       NOME FANTASIA                                                DDD   TELEFONE                         CONTATO             Con.Pgto.Ult.NF                            DT.ULT.COMPRA"

SelClien()

If nLastKey == 27
   DBCloseArea(cString)
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   DBCloseArea(cString)
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)
titulo := Alltrim(titulo)+" que não compram deste "+DTOC(MV_PAR07)
//titulo := Alltrim(titulo)+". ( Do Vendedor : "+MV_PAR03+" ate Vendedor : "+MV_PAR04+" )"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  24/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

If MV_PAR08=1        
   cIndex := CriaTrab("",.F.)
   cKey := "C5_CLIENTE+C5_LOJACLI+DTOS(C5_EMISSAO)" 
   IndRegua("SC5",cIndex,cKey,,,"Selecionando Registros...")		
EndIf

DBSelectArea(cString)
DBGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

Do While !EOF()

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif                              
  
   If Mv_par08=1
      _lAchou:=.f.
      Processa({||AvalSC5()},"Avaliando Cliente "+A1_NREDUZ)
      If _lAchou
         dbSkip()
         Loop
      EndIf   
   EndIf                            


   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
//                                                                                                    1                                                                                                   2
//0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
// NOME FANTASIA                                                VENDEDOR                       DDD   TELEFONE                         CONTATO             Con.Pgto.Ult.NF                            DT.ULT.COMPRA
// XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0 XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0 999 - 9999-9999
// VENDEDOR                       NOME FANTASIA                                                DDD   TELEFONE                         CONTATO             Con.Pgto.Ult.NF                            DT.ULT.COMPRA
// XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0 XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0XXXXXXXXX0 999 - 9999-9999

// Alterado em 13/10/2005 -  Conforme solicitacao Sr.Max
/*
	IF nOrdem == 1
   	@ nLin,001 PSAY Substr(TRB->A1_NREDUZ,1,57)
	   @ nLin,062 PSAY Substr(TRB->A3_NOME  ,1,27)
   Else
	   @ nLin,001 PSAY Substr(TRB->A3_NOME  ,1,27)
   	@ nLin,032 PSAY Substr(TRB->A1_NREDUZ,1,57)
   EndIF
*/
   @ nLin,001 PSAY Substr(TRB->A3_NOME  ,1,27)
 	@ nLin,032 PSAY Substr(TRB->A1_NREDUZ,1,57)
   @ nLin,093 PSAY TRB->A1_DDD+" - "+TRB->A1_TEL
   @ nLin,132 PSAY TRB->A1_CONTATO
   @ nLin,152 PSAY TRB->A1_CONDPAG
   @ nLin,195 PSAY Right(TRB->A1_ULTCOM,2)+"/"+Substr(TRB->A1_ULTCOM,5,2)+"/"+left(TRB->A1_ULTCOM,4)
   
   nLin := nLin + 1 // Avanca a linha de impressao

   TRB->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

DBCloseArea(cString)

Return          

// Funcao AvalSC5 - Criado em 05/05/2005 - Murilo Patriota
// Avaliacao de ultima compra baseado em pedidos em aberto.

Static Function AvalSC5
           
SC5->(dbSeek(TRB->A1_COD+TRB->A1_LOJA+TRB->A1_ULTCOM,.T.))      

_dUltcom:=CTOD(SUBSTRING(TRB->A1_ULTCOM,7,2)+"/"+SUBSTRING(TRB->A1_ULTCOM,5,2)+"/"+SUBSTRING(TRB->A1_ULTCOM,1,4)) 

While SC5->C5_CLIENTE+SC5->C5_LOJACLI==TRB->A1_COD+TRB->A1_LOJA .AND. !SC5->(EOF())
      If SC5->C5_EMISSAO>_dUltCom .AND. SC5->C5_EMISSAO>=MV_PAR05 .and. SC5->C5_EMISSAO<=MV_PAR06
         _lAchou:=.t.
      EndIf
      SC5->(dbSkip())      
End                              
      
Return


Static Function SelClien()

Local _cQuery :=''

_cQuery += " SELECT A1_COD, A1_LOJA, A1_NREDUZ, A3_NOME, A1_DDD, A1_TEL, A1_CONTATO, A1_ULTCOM, "
_cQuery += " (SELECT TOP 1 F2_COND+' - '+E4_DESCRI "
_cQuery += " FROM "
_cQuery += RETSQLNAME("SF2")+" as SF2C, "
_cQuery += RETSQLNAME("SE4")+" as SE4 "
_cQuery += "   WHERE SF2C.D_E_L_E_T_<>'*' AND SE4.D_E_L_E_T_<>'*' "
_cQuery += "     AND F2_CLIENTE=A1_COD AND F2_LOJA=A1_LOJA "
_cQuery += "     AND E4_CODIGO=F2_COND "
_cQuery += "   ORDER BY F2_EMISSAO DESC) as A1_CONDPAG "
_cQuery += " FROM "
_cQuery += RETSQLNAME("SA3")+" as  SA3, "
_cQuery += RETSQLNAME("SA1")+" as  SA1 "
_cQuery += " WHERE "
_cQuery += "   SA3.D_E_L_E_T_<>'*' " 
_cQuery += "   AND SA3.A3_COD = SA1.A1_VEND " 
_cQuery += "   AND SA1.D_E_L_E_T_<>'*' "
_cQuery += "   AND A1_COD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
_cQuery += "   AND A1_VEND BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
//_cQuery += "   AND A1_ULTCOM BETWEEN '"+DTOS(MV_PAR07)+"' AND '"+DTOS(MV_PAR05-1)+"' "
_cQuery += "   AND A1_ULTCOM BETWEEN '"+DTOS(MV_PAR07)+"' AND '"+DTOS(MV_PAR06)+"' "
_cQuery += "   AND A1_COD+A1_LOJA NOT IN"
_cQuery += "(SELECT F2_CLIENTE+F2_LOJA FROM "
_cQuery += RETSQLNAME("SF2")+" as  SF2 "
_cQuery += " WHERE SF2.D_E_L_E_T_<>'*' and F2_DUPL <> '' and "
_cQuery += " F2_EMISSAO BETWEEN '"+DTOS(MV_PAR05)+"' and '"+DTOS(MV_PAR06)+"' "
_cQuery += " GROUP BY F2_CLIENTE+F2_LOJA)"

/*
If MV_PAR08=1                       
	_cQuery += " AND (SELECT C5_CLIENTE+C5_LOJACLI FROM "
	_cQuery += RETSQLNAME("SC5")+" as  SC5 "
	_cQuery += " WHERE SC5.D_E_L_E_T_<>'*' and "
	_cQuery += " C5_EMISSAO BETWEEN '"+DTOS(MV_PAR05)+"' and '"+DTOS(MV_PAR06)+"')"
EndIf	                                               
*/
// Alterado em 13/10/2005 -  Conforme solicitacao Sr.Max
/*
IF nOrdem == 1
	_cQuery += " ORDER BY A1_NREDUZ" //, A1_ULTCOM " //Alterado em 05/09/2005, solicitação Sr.Max
Else	
	_cQuery += " ORDER BY A3_NOME+A1_NREDUZ" 
EndIF
*/

_cQuery += " ORDER BY A3_NOME+A1_NREDUZ" 
_cQuery := CHANGEQUERY(_cQuery)     

DBUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), cString, .F., .T.)

Return


STATIC FUNCTION VALIDPERG(_lFlag)

Local _aPerguntas :={}
Local cPerg := "FATR02"
AADD(_aPerguntas,{cPerg,"01","Cliente de   ","Clinte de    ","Clinte de    ","mv_ch01","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","","","",""})
AADD(_aPerguntas,{cPerg,"02","Cliente ate  ","Clinte ate   ","Clinte ate   ","mv_ch02","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","","","",""})
AADD(_aPerguntas,{cPerg,"03","Vendedor de  ","Vendedor de  ","Vendedor de  ","mv_ch03","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3","","","","",""})
AADD(_aPerguntas,{cPerg,"04","Vendedor ate ","Vendedor ate ","Vendedor ate ","mv_ch04","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3","","","","",""})
AADD(_aPerguntas,{cPerg,"05","Faturam. de  ","Faturam. de  ","Faturam. de  ","mv_ch05","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aPerguntas,{cPerg,"06","Faturam. ate ","Faturam. ate ","Faturam. ate ","mv_ch06","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aPerguntas,{cPerg,"07","Dt.Ult.Compra","Dt.Ult.Compra","Dt.Ult.Compra","mv_ch07","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aPerguntas,{cPerg,"08","Avalia Pedidos em Aberto ?","Cons.","Cons.","mv_ch08","N",01,0,0,"C","","mv_par08","Sim","Si","yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","","","",""})
DBSelectArea("SX1")
For _nI := 1 to Len(_aPerguntas)
	IF !DBSeek(cPerg+StrZero(_nI,2))
		Reclock("SX1", .T.)
		For _nJ := 1 to FCount()
			FieldPut(_nJ,_aPerguntas[_nI,_nJ])
		Next _nJ
		MsUnlock()
	EndIF
Next _nI                     
IF _lFlag
	Pergunte(cPerg, .T.)
Else
	Pergunte(cPerg, .F.)
EndIF                

Return(NIL)