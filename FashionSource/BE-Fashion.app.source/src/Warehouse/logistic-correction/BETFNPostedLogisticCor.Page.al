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
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Importance = Promoted;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                    Importance = Additional;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Importance = Promoted;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Importance = Additional;
                }
            }
            part(Zeilen; "BET FN Posted Logc Cor Subp")
            {
                Caption = 'Zeilen';
                SubPageLink = "Document No." = field("No.");
            }
            group(Informationen)
            {
                Editable = false;
                group(Values)
                {
                    Caption = 'Values';
                    field("Qty. Positive Adjustment"; Rec."Qty. Positive Adjustment")
                    {
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                    {
                        Importance = Promoted;
                    }
                }
                group(Posted)
                {
                    Caption = 'Posted';
                    field("Posted by User"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                    {
                        Caption = 'Posted by User';
                        ToolTip = 'Specifies the user who created the record.';
                    }
                    field("Posted Date"; Rec."SystemCreatedAt")
                    {
                        ToolTip = 'Specifies the Creation Date and Time.';
                    }
                    field("Posted Time"; Rec."Posted Time")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
                        ObsoleteTag = '27.4';
                        Visible = false;
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(Control63004; "BET FN Item Picture Part")
            {
                Provider = Zeilen;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = Zeilen;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            systempart(Control63003; Links)
            {
                Visible = false;
            }
            systempart(Control63002; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Dimensions)
            {
                AccessByPermission = tabledata Dimension = R;
                Caption = 'Dimensions';
                ToolTip = 'Dimensions';
                Image = Dimensions;
                ShortcutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    Rec.ShowDimensions();
                end;
            }
        }
        area(Processing)
        {
            action("&Navigate")
            {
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
        FNHelperFuncs: Codeunit "BET FN Helpers General";
        UseAssignedColours: Boolean;
}

