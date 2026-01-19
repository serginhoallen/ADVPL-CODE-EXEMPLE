********************************************************************************************
//FUNCAO EXECUTADA NO ROTEIRO DE CALULO PARA GARANTIR QUE AS VERBAS FIQUEM DO TIPO - BASE //
********************************************************************************************
User Function fVrbMd_()

Local aArea := GetArea()    
Local cQry  := ""

cQry := "UPDATE " + RETSQLNAME("SRV") + " SET RV_TIPOCOD = '3', RV_INSS = 'N', RV_IR = 'N' WHERE (RV_COD >= '820' AND RV_COD <= '824') AND D_E_L_E_T_ <> '*' "
TcSqlExec(cQry)                                                                                            

RestArea(aArea)
Return

*****************************************************
// ROTINA ESPECIFICA PARA GERACAO DO ARQUIVO MANAD //
*****************************************************
User Function fVrbMd2_()   


Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Selecionando para geracao do MANAD"
cPerg := SUBSTR("URAXX21"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Comp De:  (MMAAAA) ?","","","mv_cha","C",006,0,0,"G","naovazio","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Comp Ate: (MMAAAA) ?","","","mv_chb","C",006,0,0,"G","naovazio","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Selecionando periodo para geracao do MANAD") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		MsAguarde({|lEnd| AtuVrb___(@lEnd)},"Atualizando...","Preparando ambiente para geracao...",.T.)
Endif

Return( Nil )   

Static Function AtuVrb___(lEnd)

Local aArea  := GetArea()          	
Local cQry   := ""
Local cQry1  := ""   
Local cQry2  := ""   
Local cQryX  := ""
Local cQry1X := ""   
Local cQry2X := ""  
Local cQry3X := ""  
Local cQry4X := ""
Local __cQry := ""
Local cINI__ := Substr(MV_PAR01,3,4) + Substr(MV_PAR01,1,2)
Local cFIM__ := Substr(MV_PAR02,3,4) + Substr(MV_PAR02,1,2)  

*-----------------------------------------------------------------*
//ALTERANDO INCIDENCIA NAS TABELAS SRD/SRV PARA GERACAO DO MANAD//
//					VERBAS DE INSS                              // 
*-----------------------------------------------------------------*

cQry  := "UPDATE " + RETSQLNAME("SRD") + " SET RD_INSS = 'S', RD_IR = 'N' WHERE RD_PD IN ('820','821') "
cQry  += "AND (RD_DATARQ >= '" +cINI__+ "' AND RD_DATARQ <= '" +cFIM__+ "') AND D_E_L_E_T_ <> '*'  " 
TcSqlExec(cQry) 
cQryX  := "UPDATE " + RETSQLNAME("SRV") + " SET RV_TIPOCOD = '1', RV_INSS = 'S', RV_IR = 'N' WHERE RV_COD IN ('820','821') AND D_E_L_E_T_ <> '*' " 
TcSqlExec(cQryX)


*-----------------------------------------------------------------*
//ALTERANDO INCIDENCIA NAS TABELAS SRD/SRV PARA GERACAO DO MANAD//
//					    VERBAS DE IR                            // 
*-----------------------------------------------------------------*
cQry1  := "UPDATE " + RETSQLNAME("SRD") + " SET RD_INSS = 'N', RD_IR = 'S' WHERE RD_PD IN ('822','823','824') "
cQry1  += "AND (RD_DATARQ >= '" + cINI__ + "' AND RD_DATARQ <= '" + cFIM__ + "') AND D_E_L_E_T_ <> '*' "
TcSqlExec(cQry1) 
cQry1X  := "UPDATE " + RETSQLNAME("SRV") + " SET RV_TIPOCOD = '1', RV_INSS = 'N', RV_IR = 'S' WHERE RV_COD IN ('822','823') AND D_E_L_E_T_ <> '*' " 
TcSqlExec(cQry1X)
cQry2X  := "UPDATE " + RETSQLNAME("SRV") + " SET RV_TIPOCOD = '2', RV_INSS = 'N', RV_IR = 'S' WHERE RV_COD IN ('824') AND D_E_L_E_T_ <> '*' " 
TcSqlExec(cQry2X)     

*-----------------------------------------------------------------*
//ALTERANDO INCIDENCIA NAS TABELAS SRD/SRV PARA GERACAO DO MANAD//
//  EXCLUINDO AS VERBAS QUE SAO REFERENTE A IR DE FERIAS        //
*-----------------------------------------------------------------*  

cQry3X  := ""
cQry3X  := "UPDATE " + RETSQLNAME("SRD") + " SET RD_IR = 'N' WHERE RD_PD IN ('180','182','187','712','434') "
cQry3X  += "AND (RD_DATARQ >= '" + cINI__ + "' AND RD_DATARQ <= '" + cFIM__ + "') AND D_E_L_E_T_ <> '*' "
TcSqlExec(cQry3X)   

cQry4X := "UPDATE " + RETSQLNAME("SRV") + " SET RV_IR = 'N' WHERE RV_COD IN ('180','182','187','712','434') AND D_E_L_E_T_ <> '*' "
TcSqlExec(cQry4X)                                                                                             

               
MATA950() //CHAMA FUNCAO PADRAO PARA GERACAO DO MANAD  

*----------------------------------------------------------------------*
//RETORNANDO AS INCIDENCIAS NA FICHA FINANCEIRA E CADASTRO DE VERBAS  //     
*----------------------------------------------------------------------*

MsgAlert("Restaurando incidencias na Ficha Financeira")

cQry  := "UPDATE " + RETSQLNAME("SRD") + " SET RD_INSS = 'N', RD_IR = 'N' WHERE RD_PD >= '820' AND RD_PD <= '824' AND (RD_DATARQ >= '" + cINI__ + "' AND RD_DATARQ <= '" + cFIM__ + "') AND D_E_L_E_T_ <> '*'  " 
TcSqlExec(cQry) 

__cQry := "UPDATE " + RETSQLNAME("SRV") + " SET RV_TIPOCOD = '3', RV_INSS = 'N', RV_IR = 'N' WHERE (RV_COD >= '820' AND RV_COD <= '824') AND D_E_L_E_T_ <> '*' "
TcSqlExec(__cQry)   


cQry3X  := ""
cQry3X  := "UPDATE " + RETSQLNAME("SRD") + " SET RD_IR = 'S' WHERE RD_PD IN ('180','182','187','712','434') "
cQry3X  += "AND (RD_DATARQ >= '" + cINI__ + "' AND RD_DATARQ <= '" + cFIM__ + "') AND D_E_L_E_T_ <> '*' "
TcSqlExec(cQry3X)   

cQry4X := "UPDATE " + RETSQLNAME("SRV") + " SET RV_IR = 'S' WHERE RV_COD IN ('180','182','187','712','434') AND D_E_L_E_T_ <> '*' "
TcSqlExec(cQry4X)                                                                                            


MsgAlert("Processo concluido e arquivo gerado com sucesso !")

RestArea(aArea)
Return