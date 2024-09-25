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
                ToolTip = 'Specifies the Item No. 2.';
                Visible = false;
            }
        }

        addafter(Description)
        {
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ident Numbers Type.';
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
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
                ToolTip = 'Specifies the New Gross Sales Price (LCY).';
                Editable = false;
            }
            field("BET FN Transit Gs Sales Pr LCY"; Rec."BET FN Transit Gs Sales Pr LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transfer Gross Sales Price (LCY).';
                Editable = false;
            }
            field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Cancel Reason Code field.';
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("BET FN Is Innercompany Posting"; Rec."BET FN Is Innercompany Posting")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the transfer order will be posted using the "innercompany"-process.';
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
                    CheckLicence();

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
                    CheckLicence();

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
                    CheckLicence();

                    ReservationEntry_LT.SetFilter("Source Type", '= %1', Database::"Transfer Line");
                    ReservationEntry_LT.SetFilter("Source ID", Rec."Document No.");
                    ReservationEntry_LT.SetRange("Source Ref. No.", Rec."Line No.");
                    ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Surplus);
                    Page.RunModal(Page::"BET FN ID No Reserv Entrs", ReservationEntry_LT);
                end;
            }
        }
    }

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
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}
