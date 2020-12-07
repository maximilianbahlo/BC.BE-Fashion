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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Length (inside) cm"; "Length (inside) cm")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Length (inside) cm.';
                }
                field("Width (inside) cm"; "Width (inside) cm")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width (inside) cm.';
                }
                field("Height (inside) cm"; "Height (inside) cm")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height (inside) cm.';
                }
                field("Weight kg"; "Weight kg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight kg.';
                }
                field(Volume; Volume)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Volume.';
                }
                field("Type of Calculation"; "Type of Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Calculation.';
                }
                field("Basis of Calculation"; "Basis of Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Basis of Calculation.';
                }
            }
        }
    }

    actions
    {
    }
}

