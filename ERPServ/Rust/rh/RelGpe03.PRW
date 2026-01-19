#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"


User Function RelGpe03()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg := NIL
LOCAL cString	:= "SRA"
PRIVATE titulo 	:= ""
PRIVATE nLastKey:= 0
//PRIVATE cPerg	:= "FATR05"
PRIVATE cPerg	:= "RELGPE"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0
AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "Acordo Prorrogação de Horas"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
Private _aEmp   := {}

DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,13 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Times New Roman" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Times New Roman" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Courier New" BOLD

oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",12,10,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",12,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)

/*
aAdd(_aEmp, SM0->M0_NOMECOM)//Nome da Empresa
aAdd(_aEmp, SM0->M0_ENDCOB)//Rua
aAdd(_aEmp, AllTrim(SM0->M0_BAIRCOB))//Bairro
aAdd(_aEmp, AllTrim(SM0->M0_CIDCOB))//Cidade
aAdd(_aEmp, SM0->M0_ESTCOB)//Estado
aAdd(_aEmp, Transform(SM0->M0_CEPCOB, "@R 99999-999")) //CEP
aAdd(_aEmp, Transform(SM0->M0_CGC, "@R 99.999.999/9999-99")) //CGC
aAdd(_aEmp,AllTrim(SRA->RA_NOME),oFont14N)//Nome Negrito
*/
nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

oPrn := TMSPrinter():New(cTitulo)
oPrn:Setup()
oPrn:SetPortrait()//SetPortrait = Retrato //SetLansCape = Paisagem
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "o relatório customizado de Prorrogação"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "de Horas, com base no Cad Sindicatos"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION oPrn:Print()	OF oDlg PIXEL
@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION oPrn:Preview() 	OF oDlg PIXEL
@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

oPrn:End()

Return

STATIC FUNCTION Print01()

cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno

If ! SRA->(dbSeek(xFilial("SRA")))
	Alert("Não achei o registro")
Endif

dbSelectArea("SRA")
dbSetOrder(01)
dbSeek(xFilial("SRA")+mv_par01)

//1 Box
oPrn:Box(0030,0030,0120,2380)
oPrn:Say(0045,0850,"Acordo de Prorrogação de Horas",oFont16N)
//2 Box
oPrn:Box(0130,0030,2200,2380)
oPrn:Say(0150,0050,"Entre a empresa, "+ AllTrim(SM0->M0_NOMECOM) +", com estabelecimento à "+ AllTrim(SM0->M0_ENDCOB),oFont1)
oPrn:Say(0210,0050,"Cidade:  "+ AllTrim(SM0->M0_CIDCOB) +"    UF: "+ AllTrim(SM0->M0_ESTCOB)+"   com o ramo de:   Prestação de Serviços no Campo da Construção Civil, neste ato  ",oFont1)
oPrn:Say(0280,0050,"representada pelo Sr. Flávio Gomes Corrêa RG: 50239831 e seu empregado, " + AllTrim(SRA->RA_NOME)+ ",",oFont1)
oPrn:Say(0350,0050,"abaixo assinado, portador da Carteira de Trabalho e Previdência Social nº " + AllTrim(SRA->RA_NUMCP)+ " Série: " + AllTrim(SRA->RA_SERCP) + " UF/ " + AllTrim(SRA->RA_UFCP) + ", fica acertado",oFont1)
oPrn:Say(0420,0050,"este acordo para Prorrogação da Jornada de Trabalho, que se regerá pelas cláusulas abaixo:",oFont1)
oPrn:Say(0560,0050,"1º)  A duração do Trabalho diário poderá ser prorrogado por 2 (Duas) horas, sendo considerada(s) extra-ordinária(s)",oFont1)
oPrn:Say(0630,0050,"e pagas com acréscimo abaixo as horas que ultrapassarem o horário normal de trabalho.",oFont1)
oPrn:Say(0770,0050,"2º) A remuneração de trabalho será a seguinte:",oFont1)
If SRA->RA_CATFUNC == "M"
	vHoras:=SRA->RA_SALARIO / RA_HRSMES
	oPrn:Say(0840,0150,"Hora Normal: " + Transform(vHoras,"@E 999,999.99 ") + "   (" + Extenso(vHoras) + ")",oFont1)
	dbSelectArea("RCE")
	dbSetOrder(01)
	dbSeek(xFilial("RCE")+ SRA->RA_SINDICA)
	_ValExtra1:= (((vHoras * RCE->RCE_XHE1)/100)+ vHoras)
	oPrn:Say(1050,0150,"Hora Extra:        " + cValToChar(RCE->RCE_XHE1)+" %" + "   (" + Extenso(RCE->RCE_XHE1,.T.) + " POR CENTO" + ")",oFont1)
	oPrn:Say(1260,0150,"No Valor de: " + Transform(_ValExtra1,"@E 999,999.99") + "   (" + Extenso(_ValExtra1) + ")",oFont1)
ElseIf SRA->RA_CATFUNC == "H"
	oPrn:Say(0840,0150,"Hora Normal: " + Transform(SRA->RA_SALARIO,"@E 999,999.99") + "   (" + Extenso(SRA->RA_SALARIO) + ")",oFont1)
	dbSelectArea("RCE")
	dbSetOrder(01)
	dbSeek(xFilial("RCE")+ SRA->RA_SINDICA)
	_ValExtra1:= ((SRA->RA_SALARIO * RCE->RCE_XHE1)/100)+SRA->RA_SALARIO
	oPrn:Say(1050,0150,"Hora Extra:        " + cValToChar(RCE->RCE_XHE1) + "%" + "   (" + Extenso(RCE->RCE_XHE1,.T.)+ "Por Cento" + ")",oFont1)
	oPrn:Say(1260,0150,"No Valor de: " + Transform(_ValExtra1,"@E 999,999.99") + "   (" + Extenso(_ValExtra1) + ")" ,oFont1)
EndIf



oPrn:Say(1470,0050,"3º) O horário de trabalho durante a vigência deste contrato será acrescido com:",oFont1)
oPrn:Say(1610,0150,"2(Duas) horas no final do expediente.",oFont1)
oPrn:Say(1750,0050,"4º) As horas extras serão feitas de acordo com a necessidades da empresa, conferindo assim com o cartão de ponto,",oFont1)
oPrn:Say(1820,0050,"ponto eletrônico ou livro de ponto, conforme Artigo 59 da CLT.",oFont1)
oPrn:Say(1960,0050,"5º) Comprovada a conveniência para isso, fica facultado a qualquer das partes rescindir unilateralmente este acordo,",oFont1)
oPrn:Say(2030,0050,"mediante aviso escrito, a partir do qual ficará cancelada a prorrogação de horário.",oFont1)
//3 Box
oPrn:Box(2200,0030,3100,2380)
oPrn:Say(2270,0050,"E, por estarem de pleno acordo, as partes contratantes assinam o presente em 2(Duas) vias, o qual vigorará por",oFont1)
oPrn:Say(2340,0050,"prazo indeterminado.",oFont1)
oPrn:Say(2480,0050,AllTrim(SM0->M0_CIDCOB) + " " + cDataImpressao, oFont1)
oPrn:Say(2690,0100, "________________________________________",oFont1)
oPrn:Say(2690,1400, "________________________________________",oFont1)
oPrn:Say(2750,0130, SRA->RA_NOME ,oFont1)
oPrn:Say(2750,1450, AllTrim(AllTrim(SM0->M0_NOMECOM)),oFont1)
oPrn:Say(2930,0100, "________________________________________",oFont1)
oPrn:Say(2930,1400, "________________________________________",oFont1)
oPrn:Say(3000,0300, "Testemunha",oFont1)
oPrn:Say(3000,1700, "Testemunha",oFont1)

oPrn:StartPage()

oPrn:EndPage()



Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  J.Marcelino Correa  ³    03.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Funcionario de:"," "," ","mv_ch1","C",6,0,0,	"G","","   ","","","mv_par01"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{"Funcionario"},{"Funcionario"},{"Funcionario"})
//PutSx1(cPerg,"02","Funcionario até:"," "," ","mv_ch2","C",6,0,0,	"G","","   ","","","mv_par02"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{"Funcionario"},{"Funcionario"},{"Funcionario"})
//PutSx1(cPerg,"02","Pedido Vendas Ate             ?"," "," ","mv_ch2","C",6,0,0,	"G","","   ","","","mv_par02"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{"Informe o numero do Orcamento"},{"Informe o numero do Pedido de Vendas ate"},{"Informe o Numero do Pedido de Compras ate"})

RestArea(aArea)

Return

//Processo para salvar relatório como imagem

aCaminho           := {"\\192.168.1.8\teste.jpg"}
filepath          := "\192.168.1.8"
nwidthpage      := 630
nheightpage     := 870

aFiles := Directory(aCaminho[1])
For i:=1 to Len(aFiles)
	fErase("\\192.168.1.8\"+aFiles[1])
Next i

oPrint:SaveAllAsJpeg(filepath,nwidthpage,nheightpage,100)   //Gera arquivos JPEG na Pasta \Protheus_data\Images\

aFiles := {}
aFiles := Directory(aCaminho[1])

//Visualizacao e finalizacao do relatorio

oPrint:Setup()
oPrint:Preview()
oPrint:EndPage()
MS_FLUSH()

If MV_PAR03 = 1               //Envia E-mail
	EMAIL()
EndIF

Return


