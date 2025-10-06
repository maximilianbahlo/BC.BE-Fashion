namespace BEFashion.app.source.BEFashion.app.source;
using Microsoft.Foundation.NoSeries;
using BeTerna.PDM.ProcessChain.Setup;

pageextension 5079291 "BET FN Proc Chain PDM Setup Ex" extends "BET FN PDM Setup"
{
    layout
    {
        addafter(Calculations)
        {
            field("BET FN Process Chain Document Nos"; ProcessChainSetup."Process Chain Document Nos")
            {
                ApplicationArea = All;
                Caption = 'Process Chain Document Nos';
                TableRelation = "No. Series";
                trigger OnValidate()
                begin
                    SetDocumentNosForProcessChainSetup(ProcessChainSetup."Process Chain Document Nos");
                end;
            }
        }

    }
    trigger OnOpenPage()
    begin
        ProcessChainSetup."Process Chain Document Nos" := GetDocumentNosForProcessChainSetup()
    end;

    var
        ProcessChainSetup: Record "Process Chain Setup";

}
