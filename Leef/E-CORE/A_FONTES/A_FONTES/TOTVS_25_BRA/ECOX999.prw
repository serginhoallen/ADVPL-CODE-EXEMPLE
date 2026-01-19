#include "TOTVS.CH" 
#include "rwmake.CH"
#INCLUDE "Protheus.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ KLLR040  ³ Autor ³ Manoel Mariante       ³ Data ³ nov/2015   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ impressao de OP grafico                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ cliente KLL            				                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ecox999()  
local nk            
aCampos:={}              

Aadd(aCampos,{"_EC10D","Accou ID DB","Accou ID DB","Accou ID Debito" ,"Accou ID Debit"})
Aadd(aCampos,{"_EC10C","Accou ID CR","Accou ID CR","Accou ID Credito","Accou ID Credit"})

Aadd(aCampos,{"_EC09DB","Categoria DB","Category DB","Categoria Debito" ,"Category Debit"})
Aadd(aCampos,{"_EC09CR","Categoria CR","Category CR","Categoria Credito","Category Credit"})

Aadd(aCampos,{"_EC08DB","Employee DB","Employee DB","Employee Debito" ,"Employee Debit"})
Aadd(aCampos,{"_EC08CR","Employee CR","Employee CR","Employee Credito","Employee Credit"})

Aadd(aCampos,{"_EC07DB","Role DB","Role DB","Role Debito" ,"Role Debit"})
Aadd(aCampos,{"_EC07CR","Role CR","Role CR","Role Credit" ,"Role Credit"})

Aadd(aCampos,{"_EC06DB","Região DB","Region DB","Região Debito" ,"Region Debit"})
Aadd(aCampos,{"_EC06CR","Região CR","Region CR","Região Credit" ,"Region Credit"})

Aadd(aCampos,{"_EC05DB","Pais DB","Country DB","Pais Debito" ,"Country Debit"})
Aadd(aCampos,{"_EC05CR","Pais CR","Country CR","Pais Credito","Country Credit"})

Aadd(aCampos,{"_OPERD","Operação DB","Operation DB","Operação Debito" ,"Operation Debit"})
Aadd(aCampos,{"_OPERC","Operação CR","Operation CR","Operação Credit" ,"Operation Debit"})

Aadd(aCampos,{"_CLORCD","Class Orc DB","Class Orc DB","Class Orc Debito" ,"Class Orc Debit"})
Aadd(aCampos,{"_CLORCC","Class Orc CR","Class Orc CR","Class Orc Credito" ,"Class Orc Credit"})
NCONT:=0
For nK:=1 to Len(aCampos)

	dbSelectArea("SX2")
	dbSetOrder(1)
	dbGoTop()
	While !SX2->(EOF())
		if SUBSTR(X2_CHAVE,1,1)=='S'
			cCampo:=SUBSTR(X2_CHAVE,2,2)+aCampos[nK,1]
		ELSE
			cCampo:=X2_CHAVE+aCampos[nK,1]
		END
		

		dbSelectArea("SX3")
		dbSetOrder(2)
		IF dbSeek(cCampo,.f.)
			RecLock("SX3",.f.)
			SX3->X3_TITULO:=aCampos[nK,2]
			SX3->X3_TITSPA:=aCampos[nK,2]
			SX3->X3_TITENG:=aCampos[nK,3]
			SX3->X3_DESCRIC:=aCampos[nK,4]
			SX3->X3_DESCSPA:=aCampos[nK,4]
			SX3->X3_DESCENG:=aCampos[nK,5]
			msUnlock() 
			NCONT++
		End
		dbSelectarea("SX2")
		dbskip()
	End
	dbskip()
end

ALERT('FORAM ALTERADOR '+STR(NCONT)+" CAMPOS")
Return 
