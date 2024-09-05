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

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ToolTip = 'Specifies the Shipping Agent Name.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies the Total Quantity.';
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ToolTip = 'Specifies the Total Weight.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the Customer No.';
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ToolTip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ToolTip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ToolTip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ToolTip = 'Specifies the Ship-to Contact.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ToolTip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ToolTip = 'Specifies the Ship-to County.';
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    Visible = false;
                    ToolTip = 'Specifies the creation date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#33507 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '24.4';
                }
                field("Printed Date"; Rec."Printed Date")
                {
                    ToolTip = 'Specifies the printing date.';
                }
                field("Sender Name"; Rec."Sender Name")
                {
                    ToolTip = 'Specifies the Sender Name.';
                }
                field("Sender Address"; Rec."Sender Address")
                {
                    ToolTip = 'Specifies the Sender Address.';
                }
                field("Sender City"; Rec."Sender City")
                {
                    ToolTip = 'Specifies the Sender City.';
                }
                field("Sender County"; Rec."Sender County")
                {
                    ToolTip = 'Specifies the Sender County.';
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
                    ToolTip = 'Specifies the Sender Country/Region Code.';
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

