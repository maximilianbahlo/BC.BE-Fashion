/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407660 "BET FN Posted Logistic Cors"
{
    ApplicationArea = All;
    Caption = 'Posted Logistic Corrections';
    CardPageID = "BET FN Posted Logistic Cor";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Logistic Cor Hdr";
    UsageCategory = History;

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
                field("Entry Type"; "Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; "Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                    Visible = false;
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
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
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Source No. Series"; "Source No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Series.';
                }
                field("Posted Date"; "Posted Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Posted Time"; "Posted Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Time.';
                    Visible = false;
                }
                field("Posted by User"; "Posted by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the posting user.';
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
            systempart(Control63019; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control63003; Notes)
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
                    ShowDimensions();
                end;
            }
        }
        area(processing)
        {
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = '&Navigate';
                Tooltip = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Navigate();
                end;
            }
        }
    }
}

