/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407698 "BET FN Shipping Units"
{
    ApplicationArea = All;
    Caption = 'Shipping Units';
    PageType = List;
    SourceTable = "BET FN Shipping Unit";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Length (inside) cm"; Rec."Length (inside) cm")
                {
                }
                field("Width (inside) cm"; Rec."Width (inside) cm")
                {
                }
                field("Height (inside) cm"; Rec."Height (inside) cm")
                {
                }
                field("Weight kg"; Rec."Weight kg")
                {
                }
                field(Volume; Rec.Volume)
                {
                }
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                }
                field("Basis of Calculation"; Rec."Basis of Calculation")
                {
                }
            }
        }
    }

    actions
    {
    }
}

