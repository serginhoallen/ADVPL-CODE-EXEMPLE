#include "rwmake.ch"

User Function AVISO()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AVISO     º Autor ³ Eduardo Matias     º Data ³ 01/07/08    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Aviso Previo do Empregado                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//Nome da figura a ser usada, devera ficar no diretorio rootpath+startpath (sigaadv)

//Objetos para tamanho e tipo das fontes
//Local oFont1 := TFont():New( "Times New Roman",,14,,.F.,,,,,.F.)
Local oFont5 := TFont():New( "Arial",,12,,.F.,,,,,.F.)  // arial 12 
Local oFont4 := TFont():New( "Arial",,12,,.T.,,,,,.F.)  // arial 12 negrito
Local oFont1 := TFont():New( "Arial",,13,,.F.,,,,,.F.)  // arial 13
Local oFont2 := TFont():New( "Arial",,14,,.T.,,,,,.F.)  // arial 14 negrito
Local oFont3 := TFont():New( "Arial",,16,,.T.,,,,,.F.)  // arial 16 negrito
//Local oPrn := tAvPrinter():New("Microsiga - Teste")
Local oPrn := TMSPrinter():New("Microsiga - Teste")
oPrn:SetUp()   // Abre opcoes para o usuario
oPrn:SetPortrait()        // ou SetLandscape()
//Inicia uma nova página
oPrn:StartPage()          // Inicia uma nova página

//Imprime box
oPrn:Box (30,30,1630,2400)   //Borda Pagina  
oPrn:Box (50,50,150,2380)    //1 Area Aviso Previo
oPrn:Box (200,50,630,2380)   //2 Area Declaracao     
oPrn:Box (650,50,750,2380)   //3 Area Nome do Funcionario       
oPrn:Box (750,50,900,1180)   //4 Area CTPS      
oPrn:Box (752,1180,900,2380) // 5 Area DEpto, Secao      
oPrn:Box (910,50,1600,1180)  //     
oPrn:Box (910,1180,1600,2380)  //     

oPrn:Box (1650,30,3270,2400)   //Borda Pagina 
oPrn:Box (1670,50,1780,2380)
oPrn:Box (1830,50,2250,2380)
oPrn:Box (2280,50,2390,2380)
oPrn:Box (2400,50,2550,1210)      
oPrn:Box (2400,1210,2500,2380)
oPrn:Box (2570,50,3250,1210)
oPrn:Box (2570,1251,3250,2380)
     

oPrn:Say(50,800, "AVISO PRÉVIO DO EMPREGADO",oFont3,130)
oPrn:Say(210,60, "Diadema "+ Dtoc(DDATABASE) ,oFont2,100) 
oPrn:Say(320,60, "Prezado(s) Senhor(es);",oFont1,100)
//				  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345
oPrn:Say(380,60, "Por razões particulares, venho comunicar-lhe(s) que decorridos (30) dias contados a partir de 00/00/0000",oFont1,100)
oPrn:Say(430,60, "deixarei, por minha livre e espontânea vontade, o emprego que ocupo nesta  empresa desde 00/00/0000,",oFont1,100)
oPrn:Say(480,60, "sendo meu último dia de trabalho em 00/00/0000",oFont1,100)
oPrn:Say(530,60, "Favor dar seu ciente na cópia desde.",oFont1,100)
oPrn:Say(670,60, "Nome do Empregado:",oFont4,100)
oPrn:Say(800,60, "CTPS No/Série:",oFont4,100)
oPrn:Say(760,1230, "Depto:",oFont4,100)
oPrn:Say(830,1230, "Seção:",oFont4,100)
oPrn:Say(1000,60, "Atenciosamente,",oFont4,100)
oPrn:Say(1260,60, "  _____________________________________________",oFont4,100)
oPrn:Say(1330,370, "Nome do Empregado",oFont4,100) 
oPrn:Say(1420,60, "  _____________________________________________",oFont4,100)
oPrn:Say(1480,360, "Responsável Legal",oFont4,100)
oPrn:Say(1530,380, "(Quando Menor)",oFont4,100)
oPrn:Say(1000,1240, "Ciente em:  ______/___________/______",oFont4,100) 
oPrn:Say(1420,1250, "_____________________________________________",oFont4,100)
oPrn:Say(1480,1580, "Rust Engenharia",oFont4,100)

oPrn:Say(1700,800, "AVISO PRÉVIO DO EMPREGADO",oFont3,130)
oPrn:Say(1860,60, "Diadema "+" 00/Maio/2008 ",oFont2,100) 
oPrn:Say(1950,60, "Prezado(s) Senhor(es);",oFont1,100)
oPrn:Say(2000,60, "Por razões particulares, venho comunicar-lhe(s) que decorridos (30) dias contados a partir de 00/00/0000",oFont1,100)
oPrn:Say(2050,60, "deixarei, por minha livre e espontânea vontade, o emprego que ocupo nesta  empresa desde 00/00/0000,",oFont1,100)
oPrn:Say(2100,60, "sendo meu último dia de trabalho em 00/00/0000",oFont1,100)
oPrn:Say(2150,60, "Favor dar seu ciente na cópia desde.",oFont1,100)
oPrn:Say(2325,60, "Nome do Empregado:",oFont4,100)
oPrn:Say(2455,60, "CTPS No/Série:",oFont4,100)
oPrn:Say(2470,1260, "Depto:",oFont4,100)
oPrn:Say(2485,1260, "Seção:",oFont4,100)
oPrn:Say(2655,60, "Atenciosamente,",oFont4,100)
oPrn:Say(2915,60, "  ________________________________________________",oFont4,100)
oPrn:Say(2965,370, "Nome do Empregado",oFont4,100) 
oPrn:Say(3055,60, "  ________________________________________________",oFont4,100)
oPrn:Say(3165,360, "Responsável Legal",oFont4,100)
oPrn:Say(3215,380, "(Quando Menor)",oFont4,100)
oPrn:Say(2655,1270, "Ciente em:  ______/___________/______",oFont4,100) 
oPrn:Say(3055,1270, "_______________________________________________",oFont4,100)
oPrn:Say(3215,1600, "Rust Engenharia",oFont4,100)


//Imprime Bitmap
cFigura := "meuarquivo.bmp" // deve estar na pasta SIGAADV ou o caminho deve ser especificado.
oPrn:SayBitmap(250,150,cFigura,200,140)
     
//finaliza a pagina
oPrn:EndPage()

oPrn:Preview()

oPrn:End()

Return 