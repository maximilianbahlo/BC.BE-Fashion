/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079255 "BET FN Supplier Conditions"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Supplier Conditions';
    CardPageId = "BET FN Supplier Condition";
    DataCaptionFields = "Source No.", "Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Supplier Condition";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;

                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ToolTip = 'Specifies the Payment Terms Code.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Reducing Type"; Rec."Reducing Type")
                {
                    ToolTip = 'Specifies the Reducing Type.';
                }
                field("1. Reduce %"; Rec."1. Reduce %")
                {
                    ToolTip = 'Specifies the 1st percentage reduction.';
                }
                field("2. Reduce %"; Rec."2. Reduce %")
                {
                    ToolTip = 'Specifies the 2nd percentage reduction.';
                }
                field("3. Reduce %"; Rec."3. Reduce %")
                {
                    ToolTip = 'Specifies the 3rd percentage reduction.';
                }
                field("4. Reduce %"; Rec."4. Reduce %")
                {
                    ToolTip = 'Specifies the 4th percentage reduction.';
                }
                field("5. Reduce %"; Rec."5. Reduce %")
                {
                    ToolTip = 'Specifies the 5th percentage reduction.';
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    ToolTip = 'Specifies the Valuta Days.';
                }
                field("Fixed Due Date"; Rec."Fixed Due Date")
                {
                    ToolTip = 'Specifies the Fixed Due Date.';
                }
                field("Whole Reduce %"; Rec."Whole Reduce %")
                {
                    ToolTip = 'Specifies the total percentage reduction.';
                }
                field("Vendor Labelling"; Rec."Vendor Labelling")
                {
                    ToolTip = 'Specifies the Vendor Labelling.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

