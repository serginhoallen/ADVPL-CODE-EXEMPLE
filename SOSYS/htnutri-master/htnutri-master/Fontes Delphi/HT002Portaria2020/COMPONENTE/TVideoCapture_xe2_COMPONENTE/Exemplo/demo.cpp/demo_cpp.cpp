//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop
USERES("demo_cpp.res");
USEFORM("MainForm.cpp", FMain);
USEFORM("GraphConfig.cpp", FGraphConfig);
//---------------------------------------------------------------------------
WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR, int)
{
        try
        {
                 Application->Initialize();
                 Application->CreateForm(__classid(TFMain), &FMain);
                 Application->Run();
        }
        catch (Exception &exception)
        {
                 Application->ShowException(&exception);
        }
        return 0;
}
//---------------------------------------------------------------------------
