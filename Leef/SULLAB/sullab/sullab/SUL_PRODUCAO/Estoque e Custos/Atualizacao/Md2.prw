#include "protheus.ch"
User Function Md2()
nOpcx:=3
//+-----------------------------------------------+
//¦ Montando aHeader para a Getdados              ¦
//+-----------------------------------------------+
dbSelectArea("Sx3")
dbSetOrder(1)
dbSeek("SX5")
nUsado:=0
aHeader:={}
While !Eof() .And. (x3_arquivo == "SX5")    
	IF X3USO(x3_usado) .AND. cNivel >= x3_nivel        
		nUsado:=nUsado+1        
		AADD(aHeader,{ TRIM(x3_titulo),x3_campo,;           
		x3_picture,x3_tamanho,x3_decimal,;           
		"ExecBlock('Md2valid',.f.,.f.)",x3_usado,;           
		x3_tipo, x3_arquivo, x3_context } )    
	Endif    
	dbSkip()
End
//+-----------------------------------------------+
//¦ Montando aCols para a GetDados                ¦
//+-----------------------------------------------+
aCols:=Array(1,nUsado+1)
dbSelectArea("Sx3")
dbSeek("SX5")
nUsado:=0
While !Eof() .And. (x3_arquivo == "SX5")    
	IF X3USO(x3_usado) .AND. cNivel >= x3_nivel        
		nUsado:=nUsado+1        
		IF nOpcx == 3           
			IF x3_tipo == "C"             
				aCOLS[1][nUsado] := SPACE(x3_tamanho)                
			Elseif x3_tipo == "N"                    
				aCOLS[1][nUsado] := 0                
			Elseif x3_tipo == "D"                    
				aCOLS[1][nUsado] := dDataBase                
			Elseif x3_tipo == "M"                    
				aCOLS[1][nUsado] := ""                
			Else                    
				aCOLS[1][nUsado] := .F.                
			Endif            
		Endif        
	Endif   
	dbSkip()
End
aCOLS[1][nUsado+1] := .F.
//+----------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2           ¦
//+----------------------------------------------+
cCODCON:=Space(15)
cCONDES:=Space(40)
//+----------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2
//+----------------------------------------------+
nLinGetD:=0
//+----------------------------------------------+
//¦ Titulo da Janela                             ¦
//+----------------------------------------------+
cTitulo:="TESTE DE MODELO2"
//+----------------------------------------------+
//¦ Array com descricao dos campos do Cabecalho  ¦
//+----------------------------------------------+
aC:={}
AADD(aC,{"cCODCON" ,{15,10} ,"Cd.Consumo","@!",'ExecBlock("MD2VLCLI",.F.,.F.)',"SB1",}) 
AADD(aC,{"cCONDES" ,{15,200},"Consumivel","@!",,,}) 
//+-------------------------------------------------+
//¦ Array com descricao dos campos do Rodape        ¦
//+-------------------------------------------------+
aR:={}
AADD(aR,{"nLinGetD" ,{120,10},"Linha na GetDados", "@E 999",,,.F.})
//+------------------------------------------------+
//¦ Array com coordenadas da GetDados no modelo2   ¦
//+------------------------------------------------+
aCGD:={44}
//+----------------------------------------------+
//¦ Validacoes na GetDados da Modelo 2           ¦
//+----------------------------------------------+
cLinhaOk := "ExecBlock('Md2LinOk',.f.,.f.)"
cTudoOk  := "ExecBlock('Md2TudOk',.f.,.f.)"
//+----------------------------------------------+
//¦ Chamada da Modelo2                           ¦
//+----------------------------------------------+
// lRet = .t. se confirmou
// lRet = .f. se canceloul
Ret:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)
Return
