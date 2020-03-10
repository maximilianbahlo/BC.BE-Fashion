page 5079283 "Ident No. Reservation Entries"
{
    // BEDAV USC 12.04.12 BOM Journal Line entfernt

    Caption = 'Reservation Entries';
    DataCaptionExpression = TextCaption();
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Reservation Entry";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Reservation Status"; "Reservation Status")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Serial No."; "Serial No.")
                {
                    Editable = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        ReservEngineMgt_GC.ModifyReservEntry(xRec, "Quantity (Base)", Description, false);
                        QuantityBaseOnAfterValidate();
                    end;
                }
                field(Printed; Printed)
                {
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field("Source Type"; "Source Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source ID"; "Source ID")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Batch Name"; "Source Batch Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Ref. No."; "Source Ref. No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Entry No."; "Entry No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Creation Date"; "Creation Date")
                {
                    Editable = false;
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    var
        SalesLine_GT: Record "Sales Line";
        ReqLine_GT: Record "Requisition Line";
        PurchLine_GT: Record "Purchase Line";
        ItemJnlLine_GT: Record "Item Journal Line";
        ItemLedgEntry_GT: Record "Item Ledger Entry";
        ProdOrderLine_GT: Record "Prod. Order Line";
        ProdOrderComp_GT: Record "Prod. Order Component";
        PlanningComponent_GT: Record "Planning Component";
        ServiceInvLine_GT: Record "Service Line";
        TransLine_GT: Record "Transfer Line";
        ReservEngineMgt_GC: Codeunit "Reservation Engine Mgt.";

    [Scope('OnPrem')]
    procedure LookupReservedFor()
    var
        ReservEntry_LT: Record "Reservation Entry";
    begin
        ReservEntry_LT.Get("Entry No.", false);
        LookupReserved(ReservEntry_LT);
    end;

    [Scope('OnPrem')]
    procedure LookupReservedFrom()
    var
        ReservEntry_LT: Record "Reservation Entry";
    begin
        ReservEntry_LT.Get("Entry No.", true);
        LookupReserved(ReservEntry_LT);
    end;

    [Scope('OnPrem')]
    procedure LookupReserved(ReservEntry_PT: Record "Reservation Entry")
    begin
        with ReservEntry_PT do
            case "Source Type" of
                Database::"Sales Line":
                    begin
                        SalesLine_GT.Reset();
                        SalesLine_GT.SetRange("Document Type", "Source Subtype");
                        SalesLine_GT.SetRange("Document No.", "Source ID");
                        SalesLine_GT.SetRange("Line No.", "Source Ref. No.");
                        Page.RunModal(Page::"Sales Lines", SalesLine_GT);
                    end;
                Database::"Requisition Line":
                    begin
                        ReqLine_GT.Reset();
                        ReqLine_GT.SetRange("Worksheet Template Name", "Source ID");
                        ReqLine_GT.SetRange("Journal Batch Name", "Source Batch Name");
                        ReqLine_GT.SetRange("Line No.", "Source Ref. No.");
                        Page.RunModal(Page::"Requisition Lines", ReqLine_GT);
                    end;
                Database::"Purchase Line":
                    begin
                        PurchLine_GT.Reset();
                        PurchLine_GT.SetRange("Document Type", "Source Subtype");
                        PurchLine_GT.SetRange("Document No.", "Source ID");
                        PurchLine_GT.SetRange("Line No.", "Source Ref. No.");
                        Page.RunModal(Page::"Purchase Lines", PurchLine_GT);
                    end;
                Database::"Item Journal Line":
                    begin
                        ItemJnlLine_GT.Reset();
                        ItemJnlLine_GT.SetRange("Journal Template Name", "Source ID");
                        ItemJnlLine_GT.SetRange("Journal Batch Name", "Source Batch Name");
                        ItemJnlLine_GT.SetRange("Line No.", "Source Ref. No.");
                        ItemJnlLine_GT.SetRange("Entry Type", "Source Subtype");
                        Page.RunModal(Page::"Item Journal Lines", ItemJnlLine_GT);
                    end;
                Database::"Item Ledger Entry":
                    begin
                        ItemLedgEntry_GT.Reset();
                        ItemLedgEntry_GT.SetRange("Entry No.", "Source Ref. No.");
                        Page.RunModal(0, ItemLedgEntry_GT);
                    end;
                Database::"Prod. Order Line":
                    begin
                        ProdOrderLine_GT.Reset();
                        ProdOrderLine_GT.SetRange(Status, "Source Subtype");
                        ProdOrderLine_GT.SetRange("Prod. Order No.", "Source ID");
                        ProdOrderLine_GT.SetRange("Line No.", "Source Prod. Order Line");
                        Page.RunModal(0, ProdOrderLine_GT);
                    end;
                Database::"Prod. Order Component":
                    begin
                        ProdOrderComp_GT.Reset();
                        ProdOrderComp_GT.SetRange(Status, "Source Subtype");
                        ProdOrderComp_GT.SetRange("Prod. Order No.", "Source ID");
                        ProdOrderComp_GT.SetRange("Prod. Order Line No.", "Source Prod. Order Line");
                        ProdOrderComp_GT.SetRange("Line No.", "Source Ref. No.");
                        Page.RunModal(0, ProdOrderComp_GT);
                    end;
                Database::"Planning Component":
                    begin
                        PlanningComponent_GT.Reset();
                        PlanningComponent_GT.SetRange("Worksheet Template Name", "Source ID");
                        PlanningComponent_GT.SetRange("Worksheet Batch Name", "Source Batch Name");
                        PlanningComponent_GT.SetRange("Worksheet Line No.", "Source Prod. Order Line");
                        PlanningComponent_GT.SetRange("Line No.", "Source Ref. No.");
                        Page.RunModal(0, PlanningComponent_GT);
                    end;
                Database::"Transfer Line":
                    begin
                        TransLine_GT.Reset();
                        TransLine_GT.SetRange("Document No.", "Source ID");
                        TransLine_GT.SetRange("Line No.", "Source Ref. No.");
                        TransLine_GT.SetRange("Derived From Line No.", "Source Prod. Order Line");
                        Page.RunModal(0, TransLine_GT);
                    end;
                Database::"Service Line":
                    begin
                        ServiceInvLine_GT.SetRange("Document Type", "Source Subtype");
                        ServiceInvLine_GT.SetRange("Document No.", "Source ID");
                        ServiceInvLine_GT.SetRange("Line No.", "Source Ref. No.");
                        Page.RunModal(0, ServiceInvLine_GT);
                    end;
            end;
    end;

    local procedure QuantityBaseOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

