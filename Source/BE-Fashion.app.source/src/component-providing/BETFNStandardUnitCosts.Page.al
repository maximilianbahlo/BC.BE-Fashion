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

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the value of the Typ field.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ToolTip = 'Specifies the value of the Typ field.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the value of the Typ field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the value of the Colour field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                }
                field(Size; Rec."Size Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the value of the Size Code field.';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the value of the Unit Cost (LCY) field.';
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
