/// <summary>
/// Original Page BET FN Standard Unit Costs (ID 5407611).
/// Page BET FN Std Unit Costs (ID)
/// </summary>
page 5407644 "BET FN Std Unit Costs"
{
    AccessByPermission = tabledata "BET FN Component Providing Hdr" = R;
    ApplicationArea = All;
    Caption = 'Standard Unit Costs';
    PageType = List;
    SourceTable = "BET FN Std Unit Cost";
    UsageCategory = Documents;
    DelayedInsert = true;
    Extensible = true;
    Permissions = tabledata "BET FN Providing Setup" = r;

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
