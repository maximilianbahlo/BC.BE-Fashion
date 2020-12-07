/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407661 "BET FN Posted Logistic Cor"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Posted Logistic Correction';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Posted Logistic Cor Hdr";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Entry Type"; "Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Importance = Additional;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Importance = Promoted;
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                    Importance = Additional;
                }
            }
            part(Zeilen; "BET FN Posted Logc Cor Subp")
            {
                ApplicationArea = All;
                Caption = 'Zeilen';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Informationen)
            {
                Editable = false;
                group(Values)
                {
                    Caption = 'Values';
                    field("Qty. Positive Adjustment"; "Qty. Positive Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the positive adjustment quantity.';
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; "Qty. Negative Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the negative adjustment quantity .';
                        Importance = Promoted;
                    }
                }
                group(Created)
                {
                    Caption = 'Created';
                    field("Created by User"; "Created by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating User.';
                        Editable = false;
                    }
                    field("Creation Date"; "Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                        Editable = false;
                    }
                    field("Creation Time"; "Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                        Editable = false;
                    }
                }
                group(Posted)
                {
                    Caption = 'Posted';
                    field("Posted by User"; "Posted by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the posting user.';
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
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control63004; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Zeilen;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control63003; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control63002; Notes)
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

