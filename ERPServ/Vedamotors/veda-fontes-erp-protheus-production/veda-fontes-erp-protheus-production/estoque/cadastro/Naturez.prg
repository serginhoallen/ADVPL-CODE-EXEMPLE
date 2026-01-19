#include "rwmake.ch"

User Function Naturez()

DBSELECTAREA("SA2")
RecLock("SA2",.F.)
SA2->A2_NATUREZ := M->D1_NATUREZ
msUnLock("SA2")

Return(M->D1_NATUREZ)