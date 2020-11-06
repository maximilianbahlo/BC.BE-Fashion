/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079220 "Transfer Order Subform Ext" extends "Transfer Order Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
                Visible = false;
            }
        }

        addafter(Description)
        {
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
                Visible = false;
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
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
            field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                Editable = false;
            }
            field("Tran. Gross Sales Price (LCY)"; "Tran. Gross Sales Price (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transfer Gross Sales Price (LCY).';
                Editable = false;
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("Is Innercompany Posting"; "Is Innercompany Posting")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the transfer order will be posted using the "innercompany"-process.';
                Editable = false;
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(Reserve)
        {
            action("Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                Tooltip = 'Matrix Input';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    TransferLineMatrix_LP: Page "Transfer Line Matrix";
                begin
                    TransferLineMatrix_LP.SetTransferLine(Rec);
                    TransferLineMatrix_LP.RunModal();
                end;
            }
        }

        addafter(Dimensions)
        {
            action(Dimensions_FN)
            {
                AccessByPermission = TableData Dimension = R;
                ApplicationArea = Dimensions;
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Alt+D';
                ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';

                trigger OnAction()
                begin
                    //ShowReclasDimensions_FN;
                    ShowDimensions();
                end;
            }
        }

        addafter("Item &Tracking Lines")
        {
            action("Ident &Reservation Entries")
            {
                ApplicationArea = All;
                Caption = 'Ident &Reservation Entries';
                Tooltip = 'Ident &Reservation Entries';
                Image = ItemReservation;

                trigger OnAction()
                var
                    ReservationEntry_LT: Record "Reservation Entry";
                begin
                    ReservationEntry_LT.SetFilter("Source Type", '= %1', Database::"Transfer Line");
                    ReservationEntry_LT.SetFilter("Source ID", "Document No.");
                    ReservationEntry_LT.SetRange("Source Ref. No.", "Line No.");
                    ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Surplus);
                    Page.RunModal(Page::"Ident No. Reservation Entries", ReservationEntry_LT);
                end;
            }
        }
    }

    [Scope('OnPrem')]
    procedure FindLastRecord_FN()
    begin
        CurrPage.SaveRecord();
        if FindLast() then;
        CurrPage.Update(false);
    end;
}
