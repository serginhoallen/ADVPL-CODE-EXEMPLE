/*
Funcao      : GrvTrans
Objetivos   : Realiza o ExecAuto da rotina de transf de materiais
Autor       : Kanaãm L. R. Rodrigues 
Data/Hora   : 13/08/2012
*/
*------------------------*
Static Function GrvTrans()
*------------------------*
Local   aAuto       := {}
Local   i           := 0
Private lMsErroAuto := .F.

aAdd(aAuto,{cDocumento,dA261Data})

For i:=1 To Len(aCols2)
   aAdd(aAuto, {aCols2[i][01],;  //Prod Origem
                aCols2[i][02],;  //Descrição
                aCols2[i][03],;  //Unid Medida
                aCols2[i][04],;  //Armazem origem
                aCols2[i][07],;  //End. Origem
                aCols2[i][08],;  //Prod Dest.
                aCols2[i][09],;  //Descrição
                aCols2[i][10],;  //Unid Medida
                aCols2[i][05],;  //Armazém destino
                aCols2[i][11],;  //End. Dest.
                aCols2[i][12],;  //Num. Serie
                aCols2[i][13],;  //Lote
                aCols2[i][14],;  //Sub-Lote
                aCols2[i][15],;  //Validade
                aCols2[i][16],;  //Potencia
                aCols2[i][06],;  //Quantidade
                aCols2[i][17],;  //Qtde 2ª UM
                aCols2[i][18],;  //Estornado
                aCols2[i][19],;  //Seq.
                aCols2[i][20],;  //Lote Dest.
                aCols2[i][21],;  //Valid Dest.
                aCols2[i][22]})  //Item Grade
Next i

MSExecAuto({|x,y| mata261(x,y)},aAuto,3)//inclusão
If lMsErroAuto
   ConOut("Erro na inclusao!")			
   MostraErro()
EndIf
//
Return !lMsErroAuto