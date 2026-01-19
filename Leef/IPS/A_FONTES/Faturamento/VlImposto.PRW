#INCLUDE "RWMAKE.CH"
#Include "TBICONN.CH"
#Include "TopConn.CH"
#include "Colors.ch"
#INCLUDE "ap5mail.ch"

//Calcula o valor do produto no pedido de venda baseado na tabela base 
User Function VlImposto() 
 
Local ValCalc    := 0
Local Aliquota   := GETMV('MV_ICMPAD')/100   //correto
Local Norte      := GETMV('MV_NORTE')
Local Condicao   := M->C5_CONDPAG
Local Produto    := M->C6_PRODUTO
Local Cliente    := M->C5_CLIENTE
Local Loja       := M->C5_LOJACLI
Local Emissao    := M->C5_EMISSAO 
Local TBbase     := ""
Local _Aux       := 0
Local _aAnt      := getarea()  
Local _DE  := DTOS(Emissao)
Local _ATE := DTOS(Emissao) 
Local _VarFora := 0
Private Desconto2 := 0   
Private Estado := ""

 cIndexName := CriaTrab(NIL,.F.)
 cIndexKey  := "DA0_FILIAL+DA0_DATATE"
 cFilter    := "DA0_FILIAL == '"+xFilial("DA0")+"' "
 cFilter    += ".And. DTOS(DA0_DATDE) <='" + _DE  +"'.AND. DTOS(DA0_DATATE) >= '" + _ATE +"' "
 cFilter    += ".And. DA0_TBBASE == '1' .And. DA0_ATIVO == '1' "

 IndRegua("DA0", cIndexName,cIndexKey,, cFilter, "Aguarde selecionando registros....")
 DbSelectArea("DA0")
 #IFNDEF TOP
 DbSetIndex(cIndexName + OrdBagExt())
 #ENDIF
 dbGoTop()

 TBbase := alltrim(DA0->DA0_CODTAB)
 
 cIndexName := CriaTrab(NIL,.F.)
 cIndexKey  := "DA0_FILIAL+DA0_DATATE"
 cFilter    := "DA0_FILIAL == '"+xFilial("DA0")+"' "
 cFilter    += ".And. DA0_ATIVO == '1' "
 
 IndRegua("DA0", cIndexName,cIndexKey,, cFilter, "Aguarde selecionando registros....")
 DbSelectArea("DA0")
 #IFNDEF TOP
 DbSetIndex(cIndexName + OrdBagExt())
 #ENDIF
 dbGoTop()
 
 RetIndex("DAO")

 Dbselectarea('SB1')
 Dbsetorder(1)
 Dbseek(xFilial('SB1')+ Produto)


 if SB1->B1_PICMRET  <= 0
 Private Elegivel  := .F.
 else
 Private Elegivel  := .T.
 Private LucroArb  := SB1->B1_PICMRET/100  //correto
 endif


 Dbselectarea('SA1')
 Dbsetorder(1)
 Dbseek(xFilial('SA1')+ Cliente + Loja)

 Private Estado  := SA1->A1_EST


 Dbselectarea('SE4')
 Dbsetorder(1)
 Dbseek(xFilial('SE4')+ Condicao)
 Private Desconto  := M->C5_DESC1/100 //SE4->E4_DESPER/100 
 IF M->C5_DESC2 > 0
 Desconto2 := M->C5_DESC2/100 //SE4->E4_DESPER/100 
 ENDIF
 
 Private Acrescimo := SE4->E4_ACPER/100


 Dbselectarea('DA1')
 Dbsetorder(1)
if  !Empty(TBbase)
 if Dbseek(xFilial('DA1') + alltrim(TBbase) + alltrim(Produto))
 Private PrecoBase := DA1->DA1_PRCVEN
 else
 Private PrecoBase := 0
 //Return(Precobase)
 endif
else
Private PrecoBase := 0
endif

 ValCalc:=PrecoBase
 
 if Desconto > 0
 ValCalc:= (ValCalc * Desconto)
 endif
 
 if Acrescimo > 0
 ValCalc:=ValCalc  + (ValCalc * Acrescimo)
 endif
 
 if Desconto2 > 0
 ValCalc:=ValCalc  - (ValCalc * Desconto2)
 endif  
 
 _VarFora := ValCalc
 //Calculo das aliquotas
 //ValCalc := ValCalc / ( 1 - Aliquota) era aqui 30/10/07
 //fim calculo das aliquotas

IF Estado = 'RS' 

 ValCalc := ValCalc / ( 1 - Aliquota)
 
 if M->C5_TIPOCLI = 'L'
  
 if Elegivel
 _Aux := ValCalc * LucroArb * Aliquota
 ValCalc := ValCalc + _Aux
 endif
 
 ENDIF

elseif Estado $ Norte

 if Elegivel
 
 
 DBselectarea('SF7')
// Dbsetorder(2)
 DbOrderNickName("ESTADO") 
 Dbseek(XFilial('SF7')+Estado)
 LucroArb := SF7->F7_MARGEM/100
 Aliquota := SF7->F7_ALIQINT/100
// ValCalc := ValCalc / ( 1 - Aliquota) //30/10/07

 else
 
 Aliquota := 7/100
// ValCalc := ValCalc * ( 1 - Aliquota)
 ValCalc := ValCalc * Aliquota
 //ValCalc := PrecoBase + ValCalc
 ValCalc := _VarFora + ValCalc
 endif


 else

 if Elegivel
 
 
 DBselectarea('SF7')
// Dbsetorder(2)
 DbOrderNickName("ESTADO") 
 Dbseek(XFilial('SF7')+Estado)
 LucroArb := SF7->F7_MARGEM/100
 Aliquota := SF7->F7_ALIQINT/100
 //ValCalc := ValCalc / ( 1 - Aliquota) //30/10/07
 
 else
 
 Aliquota := 12/100
 //ValCalc := ValCalc * Aliquota
 //ValCalc := PrecoBase + ValCalc
 ValCalc := _VarFora + ValCalc
 endif

endif

Restarea(_aAnt)

Return (ValCalc)


