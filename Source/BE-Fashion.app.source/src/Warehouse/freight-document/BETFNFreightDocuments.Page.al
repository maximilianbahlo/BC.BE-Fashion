/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5079334 "BET FN Freight Documents"
{
    ApplicationArea = All;
    Caption = 'Freight Documents';
    CardPageId = "BET FN Freight Document";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Freight Document Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Rec.Status)
                {
                }
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                }
                field("Total Weight"; Rec."Total Weight")
                {
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                }
                field("Created Date"; Rec."Created Date")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#33507 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '24.4';
                }
                field("Printed Date"; Rec."Printed Date")
                {
                }
                field("Sender Name"; Rec."Sender Name")
                {
                }
                field("Sender Address"; Rec."Sender Address")
                {
                }
                field("Sender City"; Rec."Sender City")
                {
                }
                field("Sender County"; Rec."Sender County")
                {
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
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

