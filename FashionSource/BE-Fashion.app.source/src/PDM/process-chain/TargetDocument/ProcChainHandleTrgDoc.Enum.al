namespace BeTerna.PDM.ProcessChain.TargetDocument;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
enum 5079352 "Proc Chain Handle Trg Doc" implements "IProc Chain Handle Trg Doc"
{
    Access = Public;
    Extensible = true;
    DefaultImplementation = "IProc Chain Handle Trg Doc" = "Proc Chain Handle Default Trgt";
    UnknownValueImplementation = "IProc Chain Handle Trg Doc" = "Proc Chain Handle Default Trgt";
    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Vendor Purchase Order")
    {
        Caption = 'Vendor Purchase Order';
        Implementation = "IProc Chain Handle Trg Doc" = "Proc Chain Handle Purchase Ord";
    }
    value(2; "Customer Sales Order")
    {
        Caption = 'Customer Sales Order';
        Implementation = "IProc Chain Handle Trg Doc" = "Proc Chain Handle Sales Order";
    }
}
