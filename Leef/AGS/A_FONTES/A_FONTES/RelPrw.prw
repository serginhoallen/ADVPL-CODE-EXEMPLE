// ================================================
// Leef Tecnologia - Paulo Machado - 17/06/18
// Exporta relatório de fontes compilados 
// Para Leef tecnologia
// ================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include "Fileio.ch"
#define F_BLOCK  512
User Function RelPrw
	Private lCBarq     := .T.
	Private lCBdat     := .T.
	Private lCBfun     := .F.
	Private lCBhor     := .F.
	Private lCBlin     := .F.
	SetPrvt("oDlg1","oGrp1","oCBarq","oCBdat","oCBhor","oCBfun","oCBlin","oBtn1","oBtn2","oPanel1")
	oDlg1      := MSDialog():New( 092,232,316,686,"Relatorio de Fontes Compilados",,,.F.,,,,,,.T.,,,.T. )
	oGrp1      := TGroup():New( 024,004,100,076,"Colunas do Relatório",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oCBarq     := TCheckBox():New( 036,016,"Arquivo",{|u| If(PCount()>0,lCBarq:=u,lCBarq)},oGrp1,032,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCBdat     := TCheckBox():New( 048,016,"Data"   ,{|u| If(PCount()>0,lCBdat:=u,lCBdat)},oGrp1,028,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCBhor     := TCheckBox():New( 060,016,"Hora"   ,{|u| If(PCount()>0,lCBhor:=u,lCBhor)},oGrp1,028,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCBfun     := TCheckBox():New( 072,016,"Função" ,{|u| If(PCount()>0,lCBfun:=u,lCBfun)},oGrp1,032,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCBlin     := TCheckBox():New( 084,016,"Linha"  ,{|u| If(PCount()>0,lCBlin:=u,lCBlin)},oGrp1,028,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oBtn1      := TButton():New( 056,096,"Gera" ,oDlg1,{||RelPrw1()}  ,037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 056,160,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
	oPanel1    := TPanel():New( 000,000,"Exporta arquivo com fontes compilados para C:\TEMP\RELPRW.TXT",oDlg1,,.F.,.F.,,,220,020,.T.,.F. )
	oDlg1:Activate(,,,.T.)
Return
static function RELPRW1
   private cBuffer := SPACE(F_BLOCK)
   private nOutfile:= FCREATE("C:\TEMP\PRW.TXT", FC_NORMAL)
   private nBytesR := 0
   private crlf    := chr(13)+chr(10)
   private jafoi   := {}                                                 
   private rwInclui:=.t.
   private aType  // origem da função: FULL, USER, PARTNER, PATCH, TEMPLATE ou NONE
   private aFile  // nome do arquivo onde foi declarada a função
   private aLine  // número da linha no arquivo onde foi declarada a função
   private aDate  // data da última modificação do código fonte compilado
   private aTime  // hora da última modificação do código fonte compilado
   aRet := GetFuncArray('*', aType, aFile, aLine, aDate,aTime)
   alert(str(len(aret))+'  fontes encontrados !')
   for nCount := 1 To Len(aRet)
      if !lCBfun
         // se as funções não estarão incluidas, não há porque repetir o arquivo.
         rwInclui:=(ascan(jafoi,aFile[nCount])==0)
         if rwinclui
            aadd(jafoi,aFile[nCount])
         else
            loop   
         endif  
      endif   
      cBuffer:=padl(nCount,6,"0")
      if lCBarq;cBuffer+=padr(aFile[nCount],30);endif
      if lCBdat;cBuffer+=DtoC(aDate[nCount])   ;endif
      if lCBhor;cBuffer+=aTime[nCount]         ;endif
      if lCBfun;cBuffer+=padr(aRet[nCount],20) ;endif               
      if lCBlin;cBuffer+=aLine[nCount]         ;endif
      cBuffer+=crlf
      nBytesR:=len(cBuffer)
      FWRITE(nOutfile, cBuffer, nBytesR)
   Next  
   FCLOSE(nOutfile)                                
   alert('Arquivo c:\temp\prw.txt gerado!')
RETURN NIL