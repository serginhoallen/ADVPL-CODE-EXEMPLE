#include "rwmake.ch"      

User Function NOSSONUM()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CNUMERO,NSOMA,CDC,NDC,NRESULT,NINT")
SetPrvt("NREST,CDIG,NOSSONUM,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Nossonum ³ Autor ³ Roberto Mazzarolo     ³ Data ³ 26/04/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera a fun‡Æo NossoNum() + o digito de controle. Este c¢di-³±±
±±³          ³ go gerado, ser  gravado no E1_NUMBCO e no arquivo TXT.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Somente quando o cliente emite o bloqueto e envia tit.p/bco³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fun‡Æo para gerar NossoNum()                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


cNumero := See->Ee_FAXATU

If Empty(SE1->E1_NUMBCO)
	RecLock("SE1",.f.)
        SE1->E1_NUMBCO := cNumero
        MsUnlock() 
	dbSelectArea("SEE")
	RecLock("SEE",.f.)
        See->Ee_FAXATU := Str( Val(cNumero) + 1 , 12,0 )
        MsUnlock()
	dbSelectArea("SE1")

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Fun‡Æo para gerar Digito de Controle                         ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

        nSoma  := 0
        cDc    := ""
        nDc    := 0

        nSoma := Val(substr(SE1->E1_NUMBCO,12,1)) * 2 + ;
                 Val(substr(SE1->E1_NUMBCO,11,1)) * 3 + ;
                 Val(substr(SE1->E1_NUMBCO,10,1)) * 4 + ;
                 Val(substr(SE1->E1_NUMBCO,09,1)) * 5 + ;
                 Val(substr(SE1->E1_NUMBCO,08,1)) * 6 + ;
                 Val(substr(SE1->E1_NUMBCO,07,1)) * 7 + ;
                 Val(substr(SE1->E1_NUMBCO,06,1)) * 2 + ;
                 Val(substr(SE1->E1_NUMBCO,05,1)) * 3 + ;
                 Val(substr(SE1->E1_NUMBCO,04,1)) * 4 + ;
                 Val(substr(SE1->E1_NUMBCO,03,1)) * 5 + ;
                 Val(substr(SE1->E1_NUMBCO,02,1)) * 6 + ;
                 Val(substr(SE1->E1_NUMBCO,01,1)) * 7

        nResult := nSoma

        nInt   := Int( nSoma /11 )
        nRest  := nSoma - ( nInt * 11 )
        nDc    := 11 - nRest

        If nDc < 10
           cDig := STR(nDc,1)
        ElseIf nDC == 10
           cDig := "P"
        Else
           cDig := "0"
        EndIF
        Nossonum := SubStr(SE1->E1_NUMBCO,2,11) + cDig

        DbSelectArea("SE1")
        RecLock("SE1",.F.)
        SE1->E1_NUMBCO := Nossonum
        MsUnlock()
End


Return(SE1->E1_NUMBCO)  

