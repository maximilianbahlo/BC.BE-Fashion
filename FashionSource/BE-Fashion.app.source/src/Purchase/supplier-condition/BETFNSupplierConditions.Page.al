/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079255 "BET FN Supplier Conditions"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Supplier Conditions';
    CardPageId = "BET FN Supplier Condition";
    DataCaptionFields = "Source No.", "Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Supplier Condition";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;

                field("Source No."; Rec."Source No.")
                {
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                }
                field(Season; Rec.Season)
                {
                }
                field("Reducing Type"; Rec."Reducing Type")
                {
                }
                field("1. Reduce %"; Rec."1. Reduce %")
                {
                }
                field("2. Reduce %"; Rec."2. Reduce %")
                {
                }
                field("3. Reduce %"; Rec."3. Reduce %")
                {
                }
                field("4. Reduce %"; Rec."4. Reduce %")
                {
                }
                field("5. Reduce %"; Rec."5. Reduce %")
                {
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                    ObsoleteTag = '28.4';
                }
                field("Fixed Due Date"; Rec."Fixed Due Date")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                    ObsoleteTag = '28.4';
                }
                field("Whole Reduce %"; Rec."Whole Reduce %")
                {
                }
                field("Vendor Labelling"; Rec."Vendor Labelling")
                {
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

