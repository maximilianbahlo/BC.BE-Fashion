/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407671 "BET FN Sanction Template List"
{
    ApplicationArea = All;
    Caption = 'Sanct. Templates';
    CardPageID = "BET FN Sanction Template Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Sanction Template Hdr";
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - page will be replaced by new table BET FN Deficiency Tmplt List';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Default Template"; Rec."Default Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Template.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

