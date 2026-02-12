namespace BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5232610 "Proc Chain Target Document Mgt"
{
    Access = Public;

    /// <summary>
    /// [ProcessChain] Process Chain Handle to create and or show Target Document
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="CreateTrgDoc"></param>
    /// <param name="OpenTrgDoc"></param>
    procedure HandleTargetDocumentForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean)
    var
        PCHandleTrgDoc: Interface "IProc Chain Handle Trg Doc";
    begin
        PCHandleTrgDoc := HandleTargetDocumentForProcessChainFacotry(ProcessChainLn);
        PCHandleTrgDoc.HandleTargetDocument(ProcessChainLn, CreateTrgDoc, OpenTrgDoc);
    end;

    local procedure HandleTargetDocumentForProcessChainFacotry(ProcessChainLn: Record "Process Chain Ln"): Interface "IProc Chain Handle Trg Doc"
    var
    begin
        exit(ProcessChainLn."Receiver Type");
    end;

    procedure OpenDialog(Count_P: Integer; Text_P: Text[100])
    begin
        Counter := Count_P;
        if not GuiAllowed() or (Counter = 0) then
            exit;

        PeriodCounter := Counter div 100;
        if PeriodCounter = 0 then
            PeriodCounter := 1;

        Dialog.Open(Text_P + ' ' + '@1@@@@@@@@@@@@@@@@@@@@');
    end;

    procedure UpdateDialog(Period_P: Integer)
    begin
        if not GuiAllowed() or (Counter = 0) then
            exit;

        Index := Index + 1;

        if Period_P <> 0 then begin
            if Index mod Period_P = 0 then
                Dialog.Update(1, Round(Index / Counter * 10000, 1));
        end else
            if Index mod PeriodCounter = 0 then
                Dialog.Update(1, Round(Index / Counter * 10000, 1));
    end;

    procedure CloseDialog()
    begin
        if not GuiAllowed() or (Counter = 0) then
            exit;

        Dialog.Close();
    end;

    var
        Dialog: Dialog;
        Counter: Integer;
        Index: Integer;
        PeriodCounter: Integer;


}
