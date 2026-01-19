	User Function ECOM101(cEmpre,cConta,dDataF,cMoeda,cCC,cClasse,cItem,cEC05,cEC06,cEC07,cEC08,cEC09,cEC10)
Local nVal    := 0
Local cQuery  := ''

If 	Empty(cEmpre).or.;
	Empty(dDataF).or.;
	Empty(cMoeda)
	Return 'param invalidos'
End                      

cConta:=Alltrim(cConta)
nTamConta:=Len(cConta)

If cCC==NIL
	cCC:="  "
End
If cClasse==NIL
	cClasse:="  "
End
If cItem==NIL
	cItem:="  "
End 
If cEC05==NIL
	cEC05:="  "
End
If cEC06==NIL
	cEC06:="  "
End      
If cEC07==NIL
	cEC07:="  "
End     
If cEC08==NIL
	cEC08:="  "
End     
If cEC09==NIL
	cEC09:="  "
End     
If cEC10==NIL
	cEC10:="  "
End

cQuery :=" SELECT "
cQuery +=" ( (SELECT ISNULL(SUM(CT2_VALOR),0) "
cQuery +=" FROM CT2"+cEmpre+"0 CT2"
cQuery +=" WHERE "
IF !emPTY(cCoNTA)
	If nTamConta>=20
		cQuery +=" CT2_DEBITO='"+cConta+"' AND "
	else
		cQuery +=" SUBSTRING(CT2_DEBITO,1,"+STR(nTamConta,3)+")='"+cConta+"' AND "
	end
END
cQuery +=" D_E_L_E_T_=''"        
If !Empty(cCC)
	cQuery +=" AND CT2_CCD='"+cCC+"'"
End
If !Empty(cItem)
	cQuery +=" AND CT2_ITEMD='"+citem+"'"
End
If !Empty(cClasse)
	cQuery +=" AND CT2_CLVLDB='"+cClasse+"'"
End
If !Empty(cEC05)
	cQuery +=" AND CT2_EC05DB='"+cEC05+"'"
End
If !Empty(cEC06)
	cQuery +=" AND CT2_EC06DB='"+cEC06+"'"
End
If !Empty(cEC07)
	cQuery +=" AND CT2_EC07DB='"+cEC07+"'"
End                                   
If !Empty(cEC08)
	cQuery +=" AND CT2_EC08DB='"+cEC08+"'"
End
If !Empty(cEC09)
	cQuery +=" AND CT2_EC09DB='"+cEC09+"'"
End        
If !Empty(cEC10)
	cQuery +=" AND CT2_EC10D='"+cEC10+"'"
End

cQuery +=" AND CT2_MOEDLC='"+cMoeda+"'"
cQuery +=" AND CT2_DATA<='"+Dtos(dDataF)+"') - "

cQuery +=" (SELECT ISNULL(SUM(CT2_VALOR),0)
cQuery +=" FROM CT2"+cEmpre+"0 CT2 "
cQuery +=" WHERE "

IF !emPTY(cCoNTA)
	If nTamConta>=20
		cQuery +="  CT2_CREDIT='"+cConta+"' AND "
	else
		cQuery +="  SUBSTRING(CT2_CREDIT,1,"+STR(nTamConta,3)+")='"+cConta+"' AND "
	end
END
cQuery +=" D_E_L_E_T_=''"
cQuery +=" AND CT2_MOEDLC='"+cMoeda+"'"
If !Empty(cCC)
	cQuery +=" AND CT2_CCC='"+cCC+"'"
End
If !Empty(cItem)
	cQuery +=" AND CT2_ITEMC='"+citem+"'"
End
If !Empty(cClasse)
	cQuery +=" AND CT2_CLVLCR='"+cClasse+"'"
End
If !Empty(cEC05)
	cQuery +=" AND CT2_EC05CR='"+cEC05+"'"
End
If !Empty(cEC06)
	cQuery +=" AND CT2_EC06CR='"+cEC06+"'"
End
If !Empty(cEC07)
	cQuery +=" AND CT2_EC07CR='"+cEC07+"'"
End                                   
If !Empty(cEC08)
	cQuery +=" AND CT2_EC08CR='"+cEC08+"'"
End
If !Empty(cEC09)
	cQuery +=" AND CT2_EC09CR='"+cEC09+"'"
End        
If !Empty(cEC10)
	cQuery +=" AND CT2_EC10C='"+cEC10+"'"
End
cQuery +=" AND CT2_DATA<='"+Dtos(dDataF)+"') ) SALDO"

MemoWrite("\ECOM101.sql",cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMP", .F., .T.)

nVal := TMP->(SALDO)

DbSelectArea('TMP')

DbCloseArea()

Return(nVal)
