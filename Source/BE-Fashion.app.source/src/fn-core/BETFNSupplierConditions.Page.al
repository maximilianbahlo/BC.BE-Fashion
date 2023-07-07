/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079255 "BET FN Supplier Conditions"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Supplier Conditions';
    CardPageID = "BET FN Supplier Condition";
    DataCaptionFields = "Source No.", "Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Supplier Condition";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;

                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Reducing Type"; Rec."Reducing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reducing Type.';
                }
                field("1. Reduce %"; Rec."1. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1st percentage reduction.';
                }
                field("2. Reduce %"; Rec."2. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2nd percentage reduction.';
                }
                field("3. Reduce %"; Rec."3. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3rd percentage reduction.';
                }
                field("4. Reduce %"; Rec."4. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4th percentage reduction.';
                }
                field("5. Reduce %"; Rec."5. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5th percentage reduction.';
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Fixed Due Date"; Rec."Fixed Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fixed Due Date.';
                }
                field("Whole Reduce %"; Rec."Whole Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total percentage reduction.';
                }
                field("Vendor Labelling"; Rec."Vendor Labelling")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Labelling.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

