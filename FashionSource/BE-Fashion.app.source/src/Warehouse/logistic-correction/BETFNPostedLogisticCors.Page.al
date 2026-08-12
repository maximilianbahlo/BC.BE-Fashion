/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407660 "BET FN Posted Logistic Cors"
{
    AccessByPermission = tabledata "BET FN Logistic Correction Hdr" = R;
    ApplicationArea = All;
    Caption = 'Posted Logistic Corrections';
    CardPageId = "BET FN Posted Logistic Cor";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Logistic Cor Hdr";
    UsageCategory = History;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Entry Type"; Rec."Entry Type")
                {
                }
                field("Created at"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the Creation Date and Time.';
                }
                field("Created by"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the creating user.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Source No. Series"; Rec."Source No. Series")
                {
                }
                field("Posted Date"; Rec."SystemCreatedAt")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Posted Time"; Rec."Posted Time")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
                    ObsoleteTag = '27.4';
                }
                field("Posted by User"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                {
                    Caption = 'Posted by User';
                    ToolTip = 'Specifies the user who created the record.';
                }
                field("Qty. Positive Adjustment"; Rec."Qty. Positive Adjustment")
                {
                }
                field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control63019; Links)
            {
                Visible = false;
            }
            systempart(Control63003; Notes)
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

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}

