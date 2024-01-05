/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407657 "BET FN Logistic Corrections"
{
    ApplicationArea = All;
    Caption = 'Logistic Corrections';
    CardPageId = "BET FN Logistic Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Logistic Correction Hdr";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the Entry Type.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code.';
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the General Business Posting Group.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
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
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the Creating User.';
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Qty. Positive Adjustment"; Rec."Qty. Positive Adjustment")
                {
                    ToolTip = 'Specifies the positive adjustment quantity.';
                }
                field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                {
                    ToolTip = 'Specifies the negative adjustment quantity .';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control63012; Links)
            {
                Visible = false;
            }
            systempart(Control63013; Notes)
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
                    Rec.ShowDocDim();
                    CurrPage.SaveRecord();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

