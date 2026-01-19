#include "rwmake.ch"

User Function IPS003()
/*
SetPrvt("CPERG,_CPORTA,CCODP,PRODUTO,NOTA,_SALIAS")
SetPrvt("AREGS,I,J,")

/*
 IPS003   : Autor   : Paola       Data  22.05.07 
 Descrição : Rotina de impressao de etiquetas codigo de Barras          
           : do cadastro de produtos                                  
*/
cPerg      := "IPS003"  // Nome da Pergunte

/*
 Verifica as perguntas selecionadas
 mv_par01 == Codigo do Produto
 mv_par02 == Quantidade de etiquetas
 mv_par03 == Porta de saida COM1 / COM2 / LPT1 / LPT2
*/
ValidPerg()

IF ! Pergunte(cPerg,.T.)               // Pergunta no SX1
 Return
Endif
Processa({|| _Eti() })
Return

Static Function _Eti()
If     mv_par03 == 1
 _cPorta   := "COM1:9600,e,7,2"  // Default
ElseIf mv_par03 == 2
 _cPorta    := "COM2:9600,e,7,2"
ElseIf mv_par03 == 3
 _cPorta    := "LPT1"
ElseIf mv_par03 == 4
 _cPorta    := "LPT2"
EndIf
// BUSCA CODIGO DE BARRAS DO PRODUTO NO SB1
cCodP := mv_par01 + space(4)
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cCodP)
PRODUTO:=LEFT(SB1->B1_CODBAR,12)
MSCBPRINTER("S500-8",_cPorta,,42) //Seta tipo de impressora no padrao ZPL
MSCBBEGIN(val(mv_par02),4) //Inicio da Imagem da Etiqueta
//if !empty(nota)
// MSCBSAYBAR(5,4,NOTA,"N","C",4,.f.,.t.,.f.,,2,1,.f.,.f.,"1",.t.)
//else
 MSCBSAYBAR(6,4,PRODUTO,"N","E",4,.f.,.t.,.f.,,2,1,.f.,.f.,"1",.t.)
// MSCBSAYBAR(4,4,NOTA,"N","C",4,.T.,.T.,.F.,,,,,.F.)
//else
// MSCBSAYBAR(7,4,PRODUTO,"N","E",4,.T.,.T.,.F.,,,,,.F.)
 MSCBSAY(34,5,"Referencia","N","B","11,7")
 MSCBSAY(34,9,ALLTRIM(MV_PAR01),"N","B","10,7")
//ENDIF
MSCBSAYBAR(56,4,PRODUTO,"N","E",4,.f.,.t.,.f.,,2,1,.f.,.f.,"1",.t.)
MSCBSAY(84,5,"Referencia","N","B","10,7")
MSCBSAY(84,9,ALLTRIM(MV_PAR01),"N","B","10,7")
MSCBLineV(01,10,80,3,"B")
MSCBEND() //Fim da Imagem da Etiquet
MSCBCLOSEPRINTER()
Return

/*
 Funcao      : VALIDPERG    Autor : Fernando Alves         Data : 05/04/99 
 Descrição   : Verifica as perguntas incluindo-as caso não existam        
 Modificacoes: Julio Jacovenko, 10/12/99
 Motivo      : Para que a funcao fique generica
*/
Static Function ValidPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg :="IPS003"
aRegs :={}
aAdd(aRegs,{cPerg,"01","Produto                 ?","mv_cha","C",11,0,0,"G","","mv_par01","","ZZZZZZZZZZZzzzz","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Quantidade de etiquetas ?","mv_chb","C",3,0,0,"G","","mv_par02","","001","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Qual a Porta            ?","mv_chc","N",1,0,0,"C","","mv_par03","COM1","" ,"","COM2","","","LPT1","","","LPT2","","","",""})
For i:=1 to Len(aRegs)
 If !dbSeek(cPerg+aRegs[i,2])
  RecLock("SX1",.T.)
  For j:=1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
  MsUnlock()
 Endif
Next
dbSelectArea(_sAlias)
Return

*/