#INCLUDE "PROTHEUS.CH"
#ifdef SPANISH
		#define LEEF001 "Informacion Adicional"
#else
	#ifdef ENGLISH
		#define LEEF001 "Additional Information"
    #else
		#define LEEF001 "Informação Adicional"
   #endif
#endif

User Function CTA100MNU()

	AADD(aRotina, {LEEF001, 'U_AltDataE()', 0, 0, 0, .F.} )

Return
