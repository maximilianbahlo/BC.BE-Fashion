/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407657 "BET FN Logistic Corrections"
{
    AccessByPermission = tabledata "BET FN Logistic Correction Hdr" = r;
    ApplicationArea = All;
    Caption = 'Logistic Corrections';
    CardPageId = "BET FN Logistic Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Logistic Correction Hdr";
    UsageCategory = Lists;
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
                field("Entry Type"; Rec."Entry Type")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                }
                field("Reason Code"; Rec."Reason Code")
                {
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                    Visible = false;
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
                AccessByPermission = tabledata Dimension = r;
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

