/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407657 "BET FN Logistic Corrections"
{
    ApplicationArea = All;
    Caption = 'Logistic Corrections';
    CardPageID = "BET FN Logistic Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Logistic Correction Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Entry Type"; "Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creating User.';
                }
                field("Qty. Positive Adjustment"; "Qty. Positive Adjustment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the positive adjustment quantity.';
                }
                field("Qty. Negative Adjustment"; "Qty. Negative Adjustment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the negative adjustment quantity .';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control63012; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control63013; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Dimensions)
            {
                ApplicationArea = All;
                AccessByPermission = TableData Dimension = R;
                Caption = 'Dimensions';
                Tooltip = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    ShowDocDim();
                    CurrPage.SaveRecord();
                end;
            }
        }
    }
}

