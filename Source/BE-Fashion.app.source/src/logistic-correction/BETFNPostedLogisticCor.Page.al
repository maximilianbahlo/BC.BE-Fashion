/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407661 "BET FN Posted Logistic Cor"
{

    Caption = 'Posted Logistic Correction';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Posted Logistic Cor Hdr";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Importance = Additional;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Importance = Promoted;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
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
                    field("Qty. Positive Adjustment"; Rec."Qty. Positive Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the positive adjustment quantity.';
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the negative adjustment quantity .';
                        Importance = Promoted;
                    }
                }
                group(Created)
                {
                    Caption = 'Created';
                    field("Created by User"; Rec."Created by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating User.';
                        Editable = false;
                    }
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                        Editable = false;
                    }
                    field("Creation Time"; Rec."Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                        Editable = false;
                    }
                }
                group(Posted)
                {
                    Caption = 'Posted';
                    field("Posted by User"; Rec."Posted by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the posting user.';
                    }
                    field("Posted Date"; Rec."Posted Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Posting Date.';
                    }
                    field("Posted Time"; Rec."Posted Time")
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
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = Zeilen;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field(Colour);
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
                    Rec.ShowDimensions();
                end;
            }
        }
        area(processing)
        {
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;

                trigger OnAction()
                begin
                    Rec.Navigate();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
}

