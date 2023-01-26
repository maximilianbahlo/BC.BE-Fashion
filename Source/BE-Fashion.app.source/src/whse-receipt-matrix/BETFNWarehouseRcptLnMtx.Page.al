/// <summary>
/// [whse-receipt-matrix]
/// Modules: 
/// </summary>
page 5079280 "BET FN Warehouse Rcpt Ln Mtx"
{

    Caption = 'Warehouse Receipt Line Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Warehouse Receipt Line";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300027)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Editable = false;
                    }
                    field("Vendor No."; Rec."BET FN Vendor No")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No.';
                        Editable = false;
                    }
                    field("Vendor Shipment No."; WRH_R_G."Vendor Shipment No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Shipment No.';
                        Editable = false;
                    }
                    field("Vendor Item No."; Rec."BET FN Vendor Item No")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item No.';
                        Editable = false;
                    }
                }
                group(Control1117300028)
                {
                    ShowCaption = false;
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Size Run"; Rec."BET FN Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Colour; Rec."BET FN Colour")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Colour Description"; Rec."BET FN Colour Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Description.';
                        Editable = false;
                        Importance = Promoted;
                    }
                }
            }
            part(SubForm; "BET FN Warehouse Rcpt Mtx Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Warehouse Receipt No." = FIELD("No."),
                              "Item No." = FIELD("Item No."),
                              "Size Run" = FIELD("BET FN Size Run");
                SubPageView = SORTING("Warehouse Receipt No.", "Line No.")
                              WHERE("Line Type" = FILTER(<> Size));
            }
            group("Filter")
            {
                Caption = 'Filter';
                group(Control1117300026)
                {
                    ShowCaption = false;
                    field("Document No. Filter"; DocumentNoFilter_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No. Filter.';
                        Caption = 'Document No. Filter';
                        Importance = Promoted;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PurchHeader_LT: Record "Purchase Header";
                        begin
                            PurchHeader_LT.Reset();
                            PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Order);
                            if Page.RunModal(0, PurchHeader_LT) = Action::LookupOK then begin
                                DocumentNoFilter_G := PurchHeader_LT."No.";
                                Rec.SetFilter("BET FN Document No Filter", DocumentNoFilter_G);
                                UpdateFilters();
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            DocumentNoFilterGOnAfterValida();
                        end;
                    }
                    field("Location Filter"; LocationFilter_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Location Filter';
                        Tooltip = 'Specifies the Location Filter.';
                        Importance = Promoted;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList_LP: Page "Location List";
                        begin
                            LocationList_LP.LookupMode(true);
                            if not (LocationList_LP.RunModal() = Action::LookupOK) then
                                exit(false)
                            else
                                Text := LocationList_LP.GetSelectionFilter();
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            LocationFilterGOnAfterValidate();
                        end;
                    }
                    field("Date Filter"; DateFilter_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Date Filter';
                        Tooltip = 'Specifies the Date Filter.';
                        Importance = Promoted;

                        trigger OnValidate()
                        begin
                            DateFilterGOnAfterValidate();
                        end;
                    }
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Transfer Order Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order Quantity';
                    Tooltip = 'Transfer Order Quantity';
                    Image = Approve;
                    ShortCutKey = 'Ctrl+B';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetOrderQuantities();
                    end;
                }
                action("Set Shipping Qty. to &Zero")
                {
                    ApplicationArea = All;
                    Caption = 'Set Shipping Qty. to &Zero';
                    Tooltip = 'Set Shipping Qty. to &Zero';
                    Image = ReturnReceipt;
                    ShortCutKey = 'Ctrl+N';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetShipZero();
                    end;
                }
                action("Ship First Date &Complete")
                {
                    ApplicationArea = All;
                    Caption = 'Ship First Date &Complete';
                    Tooltip = 'Ship First Date &Complete';
                    Image = ReleaseShipment;
                    ShortCutKey = 'Ctrl+E';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetFirstComplete();
                    end;
                }
                action("Distribute all")
                {
                    ApplicationArea = All;
                    Caption = 'Distribute all';
                    Tooltip = 'Distribute all';
                    Image = Track;

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetAllQuantities();
                    end;
                }
                action("&Transfer Lines")
                {
                    ApplicationArea = All;
                    Caption = '&Transfer Lines';
                    Tooltip = '&Transfer Lines';
                    Image = CalculateLines;
                    ShortCutKey = 'Alt+M';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.LineDisband(Rec);
                        CurrPage.Close();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Transfer Lines_Promoted"; "&Transfer Lines")
                {
                }
                actionref("Transfer Order Quantity_Promoted"; "Transfer Order Quantity")
                {
                }
                actionref("Set Shipping Qty. to &Zero_Promoted"; "Set Shipping Qty. to &Zero")
                {
                }
                actionref("Ship First Date &Complete_Promoted"; "Ship First Date &Complete")
                {
                }
                actionref("Distribute all_Promoted"; "Distribute all")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Clear(Rec."BET FN Location Filter");
        Clear(Rec."BET FN Date Filter");
        Clear(Rec."BET FN Document No Filter");
    end;

    trigger OnOpenPage()
    begin
        WhseReceiptLineMatrixMgmt_GC.GetSizesAndOrders(Rec);
    end;

    var
        WRH_R_G: Record "Warehouse Receipt Header";
        WhseReceiptLineMatrixMgmt_GC: Codeunit "BET FN Whse Rcpt Ln Mtx Mgt";
        DocumentNoFilter_G: Code[20];
        LocationFilter_G: Code[10];
        DateFilter_G: Text[30];

    procedure SetRecord(DocNo_L: Code[20]; LineNo_L: Integer)
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("No.", DocNo_L);
        Rec.SetRange("Line No.", LineNo_L);
        Rec.FilterGroup(0);
        Rec.Find('-');
        WRH_R_G.Get(DocNo_L);
    end;

    procedure UpdateFilters()
    begin
        CurrPage.SubForm.Page.SetFilters(Rec,
                                         Rec.GetFilter("BET FN Location Filter"),
                                         Rec.GetFilter("BET FN Document No Filter"),
                                         Rec.GetFilter("BET FN Date Filter"));
        CurrPage.Update();
    end;

    local procedure DateFilterGOnAfterValidate()
    begin
        Rec.SetFilter("BET FN Date Filter", DateFilter_G);
        UpdateFilters();
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        Rec.SetFilter("BET FN Location Filter", LocationFilter_G);
        UpdateFilters();
    end;

    local procedure DocumentNoFilterGOnAfterValida()
    begin
        Rec.SetFilter("BET FN Document No Filter", DocumentNoFilter_G);
        UpdateFilters();
    end;
}

