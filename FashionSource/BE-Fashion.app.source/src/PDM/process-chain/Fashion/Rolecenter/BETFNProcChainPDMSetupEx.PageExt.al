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
                    SetValuesFromProcessChainSetup(ProcessChainSetup.FieldNo("Process Chain Document Nos"), ProcessChainSetup."Process Chain Document Nos");
                end;
            }
        }

    }
    trigger OnOpenPage()
    begin
        ProcessChainSetup."Process Chain Document Nos" := GetValuesFromProcessChainSetup(ProcessChainSetup.FieldNo("Process Chain Document Nos"));
    end;

    var
        ProcessChainSetup: Record "Process Chain Setup";

}
