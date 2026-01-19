#include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³PE_Mt100LOk ºAutor ³Microsiga           º Data ³  05/11/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para validação do Documento de Entrada                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT100LOK()

Local cTesRet := GETMV("LF_TESRET")
Local lRet := .T.//ParamIxb[1]
Local nLocal:= AScan(aHeader, { |x| Alltrim(x[2]) == 'D1_LOCAL'})
Local nTes:= AScan(aHeader, { |x| Alltrim(x[2]) == 'D1_TES'})
//Local nForn:= AScan(aHeader, { |x| Alltrim(x[2]) == 'D1_FORNECE'})
//Local nTipo:= AScan(aHeader, { |x| Alltrim(x[2]) == 'D1_TIPO'})
//MemoWrite("C:\temp\aCols.TxT", VarInfo("Acols_PE_ISAURA", aCols, , .F.))
for nx:=1 to len (aCols)
	if aCols[nx][nTes] $ cTesRet 
       //alert(ValType(aCols[nx][nLocal]))
	   aCols[nx][nLocal]:='98'   
	  //else
	 // else if
			//aCols[nx][nForn] = '91495226' and aCols[nx][nTipo] = 'N'
			//aCols[nx][nLocal]:='J1'
       //ConOut("aCols ["+str(nx,2)+"]["+str(nlocal,3)+"] = "+aCols[nx][nLocal]+" Vindo da Função !!!" +funname()) 
	   //aCols[nx][nLocal] := M->D1_LOCAL
	   //posicione('SD2',3,XFILIAL('SD2')+aCols[nx][nFOrigem]+,"D2_LOCAL")
	   lRet := .T.		
	endif
next nx	
//
//MemoWrite("C:\temp\aCols_POS_PE_ISAURA.TxT", VarInfo("Acols_PE_ISAURA", aCols, , .F.))
Return( lRet )


