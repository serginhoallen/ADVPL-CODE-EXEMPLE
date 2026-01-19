#include "Protheus.ch" 
#include "RwMake.ch"

/*ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPrograma  ³ ARGM010 ºAtualizado ³Fernando MazzaroloºData ³ 04/09/12     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß±±
±±ºDesc.     ³ Funcoes de copia dos componentes                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ - ARGOS 												      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±*/
User Function ARGM010()


//Cadastro de Clientes
DbSelectArea("SBU")
DbSetOrder(1)

aPerg := {}
cPerg := "ARGM010"

//..  Grupo    Ordem    Perguntas            Variavel  Tipo Tam Dec  Variavel  GSC   F3      Def01    Def02  Def03 Def04  Def05
aAdd( aPerg , { "01", "Familia Orig...?" , "mv_ch1", "C", 26 , 0 ,"MV_PAR01","G" ,"SBP", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "02", "Familia Dest...?" , "mv_ch2", "C", 26 , 0 ,"MV_PAR02","G" ,"SBP", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "03", "Conjunto Espec.?" , "mv_ch3", "C", 24 , 0 ,"MV_PAR03","G" , "  ", "       ","     ","   ","   ","    "} )

DbSelectArea("SX1")
DbSetOrder(1)

//Compatibilidade de versoes: 7, 8.11 e 10
cPerg := Pad(cPerg,Len(SX1->X1_GRUPO))

For NN := 1 To Len( aPerg )
	IF !DbSeek(cPerg + aPerg[nn,01] )
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
				X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
				X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
				X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
				X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
				X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
				X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
				X1_Def05   With aPerg[nn,14]
		MsUnLock()
	EndIF
Next

IF !Pergunte(cPerg,.T.)
	Return

Else
	       
	If Mv_par01 <> Mv_PAr02		
	
		Processa( {|| fCont() },"Copiando os componentes..." )
    
    Else
    	Alert( 'Parametros invalidos(iguais), verifique!')     
    EndIf
    
EndIf

Return() 


Static Function fCont()
              
nCont := 0 
nCop  := 0
cQuery := " SELECT * "
cQuery += " FROM "  + RetSqlName("SBU")               	
cQuery += " WHERE BU_FILIAL    =   '"     + xFilial('SBU') + "' AND "
cQuery += "       BU_BASE      =   '"     + Mv_Par01       + "' AND "  
If !Empty(Mv_Par03)
	cQuery += "       BU_IDC2      LIKE  '%"     + Alltrim(Mv_Par03)  + "%' AND "  
EndIf	
cQuery += "	      D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TEMP",.T.,.T.)
DbGoTop()
While !Eof()
                        
	                   
	nCop += 1
	
	RecLock("SBU",.t.)
	SBU->BU_Filial := xFilial("SBU")
	SBU->BU_BASE   := Mv_Par02 	
	SBU->BU_IDC1   := TEMP->BU_IDC1
	SBU->BU_IDC2   := TEMP->BU_IDC2
	SBU->BU_COMP   := TEMP->BU_COMP
	SBU->BU_QUANT  := TEMP->BU_QUANT
	SBU->BU_INI    := STOD(TEMP->BU_INI)
	SBU->BU_FIM    := STOD(TEMP->BU_FIM)
    MsUnLock()        
            
	DbSelectArea("TEMP")
	DbSkip()
EndDo
TEMP->( DbCloseArea() )
    
If nCop > 0
	Alert( 'Copiado com sucesso: ' + cvaltochar( ncop) + ' regitros!')
EndIF

Return()

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/
