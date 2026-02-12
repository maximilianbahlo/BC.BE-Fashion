/// <summary>
/// [cronus-page-extensions]
/// Modules:
/// </summary>
pageextension 5079220 "BET FN Transfer Order Subp Ext" extends "Transfer Order Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter(Description)
        {
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum field to support extensibility';
                ObsoleteTag = '27.0';
            }
            field("BET FN Ident Nos Type Enum"; Rec."BET FN Ident Nos Type Enum")
            {
                ApplicationArea = All;
                Caption = 'Identification Nos Type';
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        modify("Reserved Quantity Inbnd.")
        {
            Visible = false;
        }

        modify("Reserved Quantity Shipped")
        {
            Visible = false;
        }

        modify("Reserved Quantity Outbnd.")
        {
            Visible = false;
        }

        modify("Unit of Measure Code")
        {
            Visible = false;
        }

        addafter("Receipt Date")
        {
            field("BET FN New Gross Sales Pr LCY"; Rec."BET FN New Gross Sales Pr LCY")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Transit Gs Sales Pr LCY"; Rec."BET FN Transit Gs Sales Pr LCY")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("BET FN Is Innercompany Posting"; Rec."BET FN Is Innercompany Posting")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
                Caption = 'Is Innercompany Posting';
            }
        }
    }

    actions
    {
        addafter(Reserve)
        {
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Matrix Input';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    TransferLineMatrix_LP: Page "BET FN Transfer Line Matrix";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    TransferLineMatrix_LP.SetTransferLine(Rec);
                    TransferLineMatrix_LP.RunModal();
                end;
            }
        }

        addafter(Dimensions)
        {
            action("BET FN Dimensions_FN")
            {
                AccessByPermission = tabledata Dimension = R;
                ApplicationArea = Dimensions;
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortcutKey = 'Alt+D';
                ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';

                trigger OnAction()
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    //ShowReclasDimensions_FN;
                    Rec.ShowDimensions();
                end;
            }
        }

        addafter("Item &Tracking Lines")
        {
            action("BET FN Identification &Reservation Entries")
            {
                ApplicationArea = All;
                Caption = 'Ident Reservation Entries';
                ToolTip = 'Ident Reservation Entries';
                Image = ItemReservation;

                trigger OnAction()
                var
                    ReservationEntry_LT: Record "Reservation Entry";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    ReservationEntry_LT.SetFilter("Source Type", '= %1', Database::"Transfer Line");
                    ReservationEntry_LT.SetFilter("Source ID", Rec."Document No.");
                    ReservationEntry_LT.SetRange("Source Ref. No.", Rec."Line No.");
                    ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Surplus);
                    Page.RunModal(Page::"BET FN ID No Reserv Entrs", ReservationEntry_LT);
                end;
            }
        }
    }
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    /// <summary>
    /// BETFNFindLastRecord.
    /// </summary>
    procedure BETFNFindLastRecord()
    begin
        CurrPage.SaveRecord();
        if Rec.FindLast() then;
        CurrPage.Update(false);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;
}
