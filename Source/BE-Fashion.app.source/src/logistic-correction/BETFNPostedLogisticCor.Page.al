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

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the Entry Type.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                    Importance = Additional;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                    Importance = Promoted;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the General Business Posting Group.';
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
                        ToolTip = 'Specifies the positive adjustment quantity.';
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                    {
                        ToolTip = 'Specifies the negative adjustment quantity .';
                        Importance = Promoted;
                    }
                }
                group(Created)
                {
                    Caption = 'Created';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - group will be removed in the future';
                    ObsoleteTag = '23.1';
                    field("Created by User"; Rec."Created by User")
                    {
                        ToolTip = 'Specifies the creating User.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ToolTip = 'Specifies the Creation Date.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Creation Time"; Rec."Creation Time")
                    {
                        ToolTip = 'Specifies the Creation Time.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                }
                group(Posted)
                {
                    Caption = 'Posted';
                    field("Posted by User"; Rec."Posted by User")
                    {
                        ToolTip = 'Specifies the posting user.';
                    }
                    field("Posted Date"; Rec."Posted Date")
                    {
                        ToolTip = 'Specifies the Posting Date.';
                    }
                    field("Posted Time"; Rec."Posted Time")
                    {
                        ToolTip = 'Specifies the Posting Time.';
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
        UseAssignedColours: Boolean;
}

