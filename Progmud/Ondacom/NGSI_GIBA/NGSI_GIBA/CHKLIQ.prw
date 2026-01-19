#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  �  CHKLIQ  �Autor  �GILBERTO           � Data �  15/05/20   ���
�������������������������������������������������������������������������͹��
���Desc.     � Relacao de Diferencas de Liquidos                          ���
�������������������������������������������������������������������������͹��
���Uso       � RELACON                                                    ���
�������������������������������������������������������������������������ͼ��
��� DATA     �PROGRAMADOR�   ALTERACAO                                    ���
�������������������������������������������������������������������������ͼ��
���          �           �                                                ���
���          �           �                                                ���
���          �           �                                                ���
��������������������������������������������������������������������������ٱ�
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
*/
User Function ChkLiq() // U_chkliq()

// Declara Variaveis
Local   cDesc1   	:= "DIFERENCA DE LIQUIDOS "
Local   cDesc2   	:= "Sera impresso de acordo com os parametros solicitados pelo"
Local   cDesc3   	:= "usuario."
Local   cString  	:= "SRC"
Private nLastKey 	:= 0
Private NomeProg 	:= "CHKLIQ"
Private Tamanho  	:= "P"
Private Titulo   	:= "Diferenca de Liquidos " + MesExtenso(dDataBase) + "/"+Strzero(year(dDataBase),4)
Private wCabec1  	:= "Fl Matric  Nome                         Valor Somado   Valor Calculado Diferenca"
Private wCabec2  	:= ""
Private cDet	 	:= ""
Private WnRel    	:= "CHKLIQ"
Private nOrdem   	:= 1
Private Li       	:= 0
Private m_pag    	:= 1
Private ContFl   	:= 1 
Private aReturn  	:= {"Zebrado",1,"Administracao",1,2,1,"",1}
Private cPerg    	:= "CHKLIQ"
Private cCancel		:= "Cancelado Pelo Operador"
Private lAbortPrint	:= .F.

//Verifica Perguntas
fChkPerg()
Pergunte(cPerg,.T.)

//Abre tela de Impressao
WnRel:=SetPrint(cString,WnRel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
EndIf

//Executa o relatorio
RptStatus({|lEnd| ImpRel(@lEnd,WnRel,cString)},titulo)

Return

//Fim da Rotina

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  � IMPREL   � Autor �GILBERTO           � Data �  15/05/20   ���
�������������������������������������������������������������������������͹��
���Uso       � Relacon                                                    ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������*/
Static Function IMPREL(lEnd,WnRel,cString)

Local cQuery  	:= ""
Local cFilDe	:= ""
Local cFilAte	:= ""
Local cCodLiq	:= ""
Local nPos		:= 0
Local nX		:= 0
Local nDif		:= 0
Local nTotDif	:= 0
Local aFunc 	:= {}

//Variaveis das Perguntas
cFilDe	:= mv_par01
cFilAte	:= mv_par02
cxRot	:= mv_par03

//Monta query de Pesquisa no SRC    
cQuery := "SELECT RC_FILIAL, RC_MAT,'1' AS TIPO ,SUM(RC_VALOR) AS TOTFUN "

cQuery += "FROM " + RetSqlName("SRC") + ","  + RetSqlName("SRV") + " "

cQuery += "WHERE RC_FILIAL >= '" + cFilDe + "' AND RC_FILIAL <= '" + cFilAte + "' "
cQuery += "AND RC_PD = RV_COD "
cQuery += "AND RV_TIPOCOD = '1' "
cQuery += "AND " + RetSqlName("SRC") + ".D_E_L_E_T_ = ' ' "
cQuery += "AND " + RetSqlName("SRV") + ".D_E_L_E_T_ = ' ' "
cQuery += "AND RC_ROTEIR = '" + cxRot + "' "

cQuery += "GROUP BY RC_FILIAL,RC_MAT "

cQuery += "UNION "

cQuery += "SELECT RC_FILIAL, RC_MAT,'2' AS TIPO ,SUM(RC_VALOR) AS TOTFUN "

cQuery += "FROM " + RetSqlName("SRC") + " , "  + RetSqlName("SRV") + " "

cQuery += "WHERE RC_FILIAL >= '"+ cFilDe + "' AND RC_FILIAL <= '" + cFilAte + "' "
cQuery += "AND RC_PD = RV_COD "
cQuery += "AND RV_TIPOCOD = '2' "
cQuery += "AND " + RetSqlName("SRC") + ".D_E_L_E_T_ = ' ' "
cQuery += "AND " + RetSqlName("SRV") + ".D_E_L_E_T_ = ' ' "
cQuery += "AND RC_ROTEIR = '" + cxRot + "' "

cQuery += "GROUP BY RC_FILIAL,RC_MAT "

cQuery += "ORDER BY RC_FILIAL,RC_MAT,TIPO "   

cQuery := ChangeQuery(cQuery)

//Abrir Tabela
dbUseArea(.T.,"TopConn",TcGenQry(,,cQuery),"TRB",.T.,.T.)

TRB->(dbGoTop())

ProcRegua(TRB->(RecCount()))

While TRB->(!Eof())

    IF !TRB->RC_FILIAL $ fValidFil()
       TRB->(DbSkip())
       Loop
    EndIF   

    If ( nPos := Ascan(aFunc,{ |X| x[1] = TRB->RC_FILIAL .and. x[2] = TRB->RC_MAT } )) > 0

       If TRB->TIPO = "1"
          aFunc[nPos,4] += TRB->TOTFUN
       Else   
          aFunc[nPos,4] -= TRB->TOTFUN 
       EndIF

    Else
       aAdd(aFunc,{TRB->RC_FILIAL,TRB->RC_MAT,TRB->TIPO,TRB->TOTFUN})
    EndIF
    
    TRB->(DbSkip())
    
	IncProc("Selecionando Registros.....")    

EndDO             

TRB->(dbCloseArea())

SetRegua(Len(aFunc))

//Pesquisa Codigo Verba Liquido
SRV->(dbSetOrder(2)) //Identificador de Calculo

If mv_par03	== "FOL" 
	SRV->(dbSeek(xFilial("SRV") + "0047"))
	cCodLiq := SRV->RV_COD                 
Elseif mv_par03	== "ADI"
	SRV->(dbSeek(xFilial("SRV") + "0546"))
	cCodLiq := SRV->RV_COD  
Elseif mv_par03	== "PLR"
	SRV->(dbSeek(xFilial("SRV") + "0836"))
	cCodLiq := SRV->RV_COD  
Elseif mv_par03	== "132"
	SRV->(dbSeek(xFilial("SRV") + "0021"))
	cCodLiq := SRV->RV_COD  
Elseif mv_par03	== "131" 	// 28/11/2018
	SRV->(dbSeek(xFilial("SRV") + "0678"))
	cCodLiq := SRV->RV_COD  			
Endif	

For nX := 1 to Len(aFunc)

	IncRegua("Imprimindo........")
	
	//Abortado Pelo Operador
	If lAbortPrint
		cDet := cCancel
		Impr(cDet,'C')
		Exit
	EndIF			
     	
	nLiq := 0
	DbSelectArea("SRC")
	DbSeToRDER(8)	
	
	If SRC->(DbSeek(aFunc[nX,1] + aFunc[nX,2] + cCodLiq + cxRot ))
	
	   While aFunc[nX,1] + aFunc[nX,2] + cCodLiq + cxRot == SRC->RC_FILIAL + SRC->RC_MAT + SRC->RC_PD + cxRot

	      nLiq += SRC->RC_VALOR
	      SRC->(DbSkip())
	      
	   EndDo 
	     
	EndIf
	
	If aFunc[nX,4] != nLiq
		
		nDif := aFunc[nX,4] - nLiq
		
 		cDet := aFunc[nX,1] + "-" + aFunc[nX,2] + "-" + Posicione("SRA",1,aFunc[nX,1] + aFunc[nX,2],"RA_NOME") 
 		cDet += Transform(aFunc[nX,4], '@E 9,999,999.99') + Transform(nLiq, '@E 9,999,999.99') 
 		cDet += Space(2) + Transform(nDif, '@E 9,999,999.99') 
        
 		Impr(cDet,"C")
 		
 		//Totaliza Diferenca
 		nTotDif += nDif
 		
	EndIF
	      
Next 

cDet := Replicate("-",80)
Impr(cDet,"C")

//Imprime Total
cDet := Space(45) + "Total da Diferenca   " + Transform(nTotDif, '@E 9,999,999.99') 
Impr(cDet,"C")

cDet := ''
Impr(cDet,'F')

If aReturn[5] == 1
	Set Printer To
	Commit
	OurSpool(WnRel)
EndIf

Ms_Flush()

SRV->(dbSetOrder(1)) //Volta ao indice padrao

Return

//Fim da Rotina

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  �fChkPerg  �Autor  �Jose Carlos Gouveia � Data �  10/11/14   ���
�������������������������������������������������������������������������͹��
���Desc.     � Perguntas do Sistema.                                      ���
���          �                                                            ���
�������������������������������������������������������������������������͹��
���Uso       � AP7                                                        ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
����������������������������������������������������������������������������� */
Static Function fChkPerg()

Local aRegs  := {}
Local nTamGrp:= Len(SX1->X1_GRUPO)
//Local i:= j := 0
Local i
Local j

cPerg := Left(cPerg,nTamGrp)
sAlias := Alias()
dBSelectArea("SX1")
dBSetOrder(1)
If !SX1->(dBSeeK(cPerg))
	aAdd(aRegs,{cPerg,"01","Filial de      ","Filial de       " ,"Filial de       ","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	aAdd(aRegs,{cPerg,"02","Filial ate     ","Filial ate      " ,"Filial ate      ","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	aAdd(aRegs,{cPerg,"03","Roteiro        ","Roteiro        "  ,"Roteiro         ","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRY",""})	

	For i:= 1 To Len(aRegs)
		If !SX1->(dBSeeK(cPerg+aRegs[i][2]))		
			RecLock("SX1",.T.)
			For j:= 1 To FCount()
				If j <= Len(aRegs[i])
					FieldPut(j,aRegs[i][j])
				EndIf
			Next j
			MsUnlock()
			dBCommit()
		EndIf
    Next i
	dBSelectArea(sAlias)

EndIf

Return
