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
                    ToolTip = 'Specifies the Length (inside) cm.';
                }
                field("Width (inside) cm"; Rec."Width (inside) cm")
                {
                    ToolTip = 'Specifies the Width (inside) cm.';
                }
                field("Height (inside) cm"; Rec."Height (inside) cm")
                {
                    ToolTip = 'Specifies the Height (inside) cm.';
                }
                field("Weight kg"; Rec."Weight kg")
                {
                    ToolTip = 'Specifies the Weight kg.';
                }
                field(Volume; Rec.Volume)
                {
                    ToolTip = 'Specifies the Volume.';
                }
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                    ToolTip = 'Specifies the Type of Calculation.';
                }
                field("Basis of Calculation"; Rec."Basis of Calculation")
                {
                    ToolTip = 'Specifies the Basis of Calculation.';
                }
            }
        }
    }

    actions
    {
    }
}

