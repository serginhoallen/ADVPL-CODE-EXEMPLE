#Include 'Totvs.ch'
User Function ECOG005()
aArea:=GetArea()
cCalend:=M->CN9_CALEND
dInicio:=M->CN9_DTINIT
dFim   :=M->CN9_DTFIM
nHrs   :=0   

IF Posicione("CN1",1,xFilial("CN1")+M->CN9_TPCTO,"CN1_MEDTP")=='1'
 //por horas
	nHrs:=u_DiasUteis(dInicio,dFim,cCalend)*8
	
	ApMsgInfo("It was calculated "+Str(nHrs,4)+" hours of work based on the following parameters:"+Chr(13)+Chr(10)+;
	          "Start Work: "+Dtoc(dInicio)+Chr(13)+Chr(10)+;
	          "Finish work: "+Dtoc(dFim)+Chr(13)+Chr(10)+;
	          "Calendar: "+cCalend )
	          
End
	
RestArea(aArea)

Return nHrs
	

User Function DiasUteis(dDataI,dDataF,cCalend)
Local nDias :=0
Local nK

For nK:=dDataI To dDataF             
	If !Empty(cCalend)
		dbSelectArea("ZZ1")
		dbSetOrder(2)
		IF dbSeek(xFilial("ZZ1")+cCalend+DTOS(nK),.f.)
			loop
		End
	End
	If Dow(nK)==1 .Or. Dow(nK)==7
		loop
	End
	nDias++
Next   

Return nDias
