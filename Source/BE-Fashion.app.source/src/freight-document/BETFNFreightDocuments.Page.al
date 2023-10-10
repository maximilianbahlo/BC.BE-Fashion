/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5079334 "BET FN Freight Documents"
{
    ApplicationArea = All;
    Caption = 'Freight Documents';
    CardPageID = "BET FN Freight Document";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Freight Document Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Weight.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Printed Date"; Rec."Printed Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing date.';
                }
                field("Sender Name"; Rec."Sender Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name.';
                }
                field("Sender Address"; Rec."Sender Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address.';
                }
                field("Sender City"; Rec."Sender City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender City.';
                }
                field("Sender County"; Rec."Sender County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender County.';
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Country/Region Code.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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

