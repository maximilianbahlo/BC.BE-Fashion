/// <summary>
/// Page BET FN Standard Unit Costs (ID 5407611).
/// </summary>
page 5407611 "BET FN Standard Unit Costs"
{
    ApplicationArea = All;
    Caption = 'Standard Unit Costs';
    PageType = List;
    SourceTable = "BET FN Standard Unit Cost";
    UsageCategory = Documents;
    DelayedInsert = true;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'This page was replaced by page "BET FN Std Unit Costs" (ID 5407644).';
    ObsoleteTag = '25.3';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Type; Rec.Type)
                {
                }
                field("Season Code"; Rec."Season Code")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Editable = false;
                }
                field(Size; Rec."Size Code")
                {
                    Editable = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                }
            }
        }
    }

    trigger OnInit()
    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
    begin
        BETFNProvidingSetup.Get();
        //BETFNProvidingSetup.TestField("Unit Cost Type");
        Rec.Type := BETFNProvidingSetup."Unit Cost Type";
    end;
}
