/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079283 "BET FN ID No Reserv Entrs"
{
    // BEDAV USC 12.04.12 BOM Journal Line entfernt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Reservation Entries';
    DataCaptionExpression = Rec.TextCaption();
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
                field("Reservation Status"; Rec."Reservation Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reservation Status.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                    Editable = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot No.';
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Base).';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        ReservEngineMgt_GC.ModifyReservEntry(xRec, Rec."Quantity (Base)", Rec.Description, false);
                        QuantityBaseOnAfterValidate();
                    end;
                }
                field(Printed; Rec."BET FN Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the entry was printed.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Editable = false;
                    Visible = false;
                }
                field("Source ID"; Rec."Source ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source ID.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Batch Name"; Rec."Source Batch Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Batch Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Ref. No."; Rec."Source Ref. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Ref. No.';
                    Editable = false;
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Editable = false;
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                    Visible = false;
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
        ReservEntry_LT.Get(Rec."Entry No.", false);
        LookupReserved(ReservEntry_LT);
    end;

    [Scope('OnPrem')]
    procedure LookupReservedFrom()
    var
        ReservEntry_LT: Record "Reservation Entry";
    begin
        ReservEntry_LT.Get(Rec."Entry No.", true);
        LookupReserved(ReservEntry_LT);
    end;

    [Scope('OnPrem')]
    procedure LookupReserved(ReservEntry_PT: Record "Reservation Entry")
    begin
        case ReservEntry_PT."Source Type" of
            Database::"Sales Line":
                begin
                    SalesLine_GT.Reset();
                    SalesLine_GT.SetRange("Document Type", ReservEntry_PT."Source Subtype");
                    SalesLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    SalesLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(Page::"Sales Lines", SalesLine_GT);
                end;
            Database::"Requisition Line":
                begin
                    ReqLine_GT.Reset();
                    ReqLine_GT.SetRange("Worksheet Template Name", ReservEntry_PT."Source ID");
                    ReqLine_GT.SetRange("Journal Batch Name", ReservEntry_PT."Source Batch Name");
                    ReqLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(Page::"Requisition Lines", ReqLine_GT);
                end;
            Database::"Purchase Line":
                begin
                    PurchLine_GT.Reset();
                    PurchLine_GT.SetRange("Document Type", ReservEntry_PT."Source Subtype");
                    PurchLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    PurchLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(Page::"Purchase Lines", PurchLine_GT);
                end;
            Database::"Item Journal Line":
                begin
                    ItemJnlLine_GT.Reset();
                    ItemJnlLine_GT.SetRange("Journal Template Name", ReservEntry_PT."Source ID");
                    ItemJnlLine_GT.SetRange("Journal Batch Name", ReservEntry_PT."Source Batch Name");
                    ItemJnlLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    ItemJnlLine_GT.SetRange("Entry Type", ReservEntry_PT."Source Subtype");
                    Page.RunModal(Page::"Item Journal Lines", ItemJnlLine_GT);
                end;
            Database::"Item Ledger Entry":
                begin
                    ItemLedgEntry_GT.Reset();
                    ItemLedgEntry_GT.SetRange("Entry No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(0, ItemLedgEntry_GT);
                end;
            Database::"Prod. Order Line":
                begin
                    ProdOrderLine_GT.Reset();
                    ProdOrderLine_GT.SetRange(Status, ReservEntry_PT."Source Subtype");
                    ProdOrderLine_GT.SetRange("Prod. Order No.", ReservEntry_PT."Source ID");
                    ProdOrderLine_GT.SetRange("Line No.", ReservEntry_PT."Source Prod. Order Line");
                    Page.RunModal(0, ProdOrderLine_GT);
                end;
            Database::"Prod. Order Component":
                begin
                    ProdOrderComp_GT.Reset();
                    ProdOrderComp_GT.SetRange(Status, ReservEntry_PT."Source Subtype");
                    ProdOrderComp_GT.SetRange("Prod. Order No.", ReservEntry_PT."Source ID");
                    ProdOrderComp_GT.SetRange("Prod. Order Line No.", ReservEntry_PT."Source Prod. Order Line");
                    ProdOrderComp_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(0, ProdOrderComp_GT);
                end;
            Database::"Planning Component":
                begin
                    PlanningComponent_GT.Reset();
                    PlanningComponent_GT.SetRange("Worksheet Template Name", ReservEntry_PT."Source ID");
                    PlanningComponent_GT.SetRange("Worksheet Batch Name", ReservEntry_PT."Source Batch Name");
                    PlanningComponent_GT.SetRange("Worksheet Line No.", ReservEntry_PT."Source Prod. Order Line");
                    PlanningComponent_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(0, PlanningComponent_GT);
                end;
            Database::"Transfer Line":
                begin
                    TransLine_GT.Reset();
                    TransLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    TransLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    TransLine_GT.SetRange("Derived From Line No.", ReservEntry_PT."Source Prod. Order Line");
                    Page.RunModal(0, TransLine_GT);
                end;
            Database::"Service Line":
                begin
                    ServiceInvLine_GT.SetRange("Document Type", ReservEntry_PT."Source Subtype");
                    ServiceInvLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    ServiceInvLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(0, ServiceInvLine_GT);
                end;
        end;
    end;

    local procedure QuantityBaseOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

