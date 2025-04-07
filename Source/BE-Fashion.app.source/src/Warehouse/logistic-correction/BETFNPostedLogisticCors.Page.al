/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407660 "BET FN Posted Logistic Cors"
{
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
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32150 Pending removal - field will be replaced by System field.';
                    ObsoleteTag = '24.2';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32150 Pending removal - field will be replaced by System field.';
                    ObsoleteTag = '24.2';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32150 Pending removal - field will be replaced by System field.';
                    ObsoleteTag = '24.2';
                }
                field("Created at"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the Creation Date and Time.';
                }
                field("Created by"; Rec.SystemCreatedBy)
                {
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
                field("Posted Date"; Rec."Posted Date")
                {
                }
                field("Posted Time"; Rec."Posted Time")
                {
                    Visible = false;
                }
                field("Posted by User"; Rec."Posted by User")
                {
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
}

