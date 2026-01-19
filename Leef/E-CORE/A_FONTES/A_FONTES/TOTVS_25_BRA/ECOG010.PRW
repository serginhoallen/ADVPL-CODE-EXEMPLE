#Include 'Totvs.ch'
User Function ECOG010()     
Local 		dData:= ctod('  /  /  ')       

                   
if Posicione("CN1",1,xFilial("CN1")+M->CN9_TPCTO,"CN1_MEDTP")=="1"
		nDias    :=(M->CN9_DTFIM - M->CN9_DTINIT)+1   
		nParcelas:=ROUND(nDias / MV_PAR02,0)  
		If (nParcelas * MV_PAR02) < (nDias)
			nParcelas++
		End             
		MV_PAR06:=nParcelas
		mv_ch6  :=nParcelas
END                           

if Posicione("CN1",1,xFilial("CN1")+M->CN9_TPCTO,"CN1_MEDTP")=="A"
		nParcelas:=0
		For dData:=MV_PAR05 to  M->CN9_DTFIM
			If Day(dData) = 1 .or. Day(dData) = 16
				nParcelas++   
			end
		Next
		nParcelas++
		MV_PAR06:=nParcelas
		mv_ch6  :=nParcelas
END                           

Return .t.
	

