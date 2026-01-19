
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ASSODO   ³ Autor ³ Ivan Rocha            ³ Data ³ 21.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calculo especifico de Desc Assistencia Odontologica -URANET³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padrao para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		        ³      ³                                              ³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function ASSODO()

//Inicia Variaveis
 
LOCAL nPos
LOCAL nValDep	:= 0 
LOCAL nValTit	:= 0
LOCAL nTotal 	:= 0
LOCAL nQtd	 	:= 0 

Local aArea := GetArea()   

If SRA->RA_VCTEXP2  <= dDataBase //Incluido para não trazer os que ainda não tem o vencimento de 2° exp.                                                                                                                                                                                                                            
 	If Len(M_FAIXAODO) == 0

   		dbSelectArea("RCC")	 // Verifica na tabela 'RCC' qual o valor da Vida a ser descontada                                             
		If	dbSeek(xFilial("RCC") + "U001") // Posiciono na tabela U001
			While !EOF() .And. RCC->RCC_CODIGO == 'U001'
				aAdd(M_FAIXAODO,{Substr(RCC_CONTEU,1,2),Val(Substr(RCC_CONTEU,23,12)),Val(Substr(RCC_CONTEU,35,12))}) // Acrescento as faixas no Array
			    dbskip()
			EndDo                                                                                                                                  
						
		EndIf        
	Endif 
	  
nQtd := VAL(SRA->RA_DEPASSO)  // Soma dos dependentes para desconto

If ( nPos := Ascan(M_FAIXAODO, { |x| SRA->RA_CODASSO = X[1]})) > 0 // Verificando o Plano no Cadastro de Funcionario
	nValTit := M_FAIXAODO[nPos,2]		
	nValDep := M_FAIXAODO[nPos,3]		
EndIf
   
nValDep	:= (nValDep * nQtd)

nTotal := (nValTit + nValDep)    //Compondo o valor do Desconto  (Titular + Dependente)

/*If DiasTrab < 30 // Calculando o Desconto Proporcional
	nTotal := (nTotal/nUlt_Dia)*DiasTrab
Endif*/ //Não é necessario o Desconto Proporcional será cobrado 100%	
     
FGeraVerba("480",nTotal,VAL((SRA->RA_DEPASSO))+1,,,,,,,,.T.)    // Gerando a Verba de Desconto

RestArea(aArea)
Endif
RETURN("")                      