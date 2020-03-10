page 5079280 "Warehouse Receipt Line Matrix"
{
    Caption = 'Warehouse Receipt Line Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Warehouse Receipt Line";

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
                    field("No."; "No.")
                    {
                        Editable = false;
                    }
                    field("Vendor No."; "Vendor No.")
                    {
                        Editable = false;
                    }
                    field("Vendor Shipment No."; WRH_R_G."Vendor Shipment No.")
                    {
                        Caption = 'Vendor Shipment No.';
                        Editable = false;
                    }
                    field("Vendor Item No."; "Vendor Item No.")
                    {
                        Editable = false;
                    }
                }
                group(Control1117300028)
                {
                    ShowCaption = false;
                    field("Item No."; "Item No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Description; Description)
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Size Run"; "Size Run")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Colour; Colour)
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Colour Description"; "Colour Description")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                }
            }
            part(SubForm; "Warehouse Receipt Matrix Subf.")
            {
                SubPageLink = "Warehouse Receipt No." = FIELD("No."),
                              "Item No." = FIELD("Item No."),
                              "Size Run" = FIELD("Size Run");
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
                                SetFilter("Document No. Filter", DocumentNoFilter_G);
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
                        Caption = 'Location Filter';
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
                        Caption = 'Date Filter';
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Transfer Order Quantity")
                {
                    Caption = 'Transfer Order Quantity';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+B';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetOrderQuantities();
                    end;
                }
                action("Set Shipping Qty. to &Zero")
                {
                    Caption = 'Set Shipping Qty. to &Zero';
                    Image = ReturnReceipt;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+N';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetShipZero();
                    end;
                }
                action("Ship First Date &Complete")
                {
                    Caption = 'Ship First Date &Complete';
                    Image = ReleaseShipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+E';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetFirstComplete();
                    end;
                }
                action("Distribute all")
                {
                    Caption = 'Distribute all';
                    Image = Track;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.SetAllQuantities();
                    end;
                }
                action("&Transfer Lines")
                {
                    Caption = '&Transfer Lines';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Alt+F7';

                    trigger OnAction()
                    begin
                        CurrPage.SubForm.Page.LineDisband(Rec);
                        CurrPage.Close();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Clear("Location Filter");
        Clear("Date Filter");
        Clear("Document No. Filter");
    end;

    trigger OnOpenPage()
    begin
        WhseReceiptLineMatrixMgmt_GC.GetSizesAndOrders(Rec);
    end;

    var
        WRH_R_G: Record "Warehouse Receipt Header";
        WhseReceiptLineMatrixMgmt_GC: Codeunit "Whse Receipt Line Matrix Mgmt.";
        DocumentNoFilter_G: Code[20];
        LocationFilter_G: Code[10];
        DateFilter_G: Text[30];

    [Scope('OnPrem')]
    procedure SetRecord(DocNo_L: Code[20]; LineNo_L: Integer)
    begin
        FilterGroup := 2;
        SetRange("No.", DocNo_L);
        SetRange("Line No.", LineNo_L);
        FilterGroup := 0;
        Find('-');
        WRH_R_G.Get(DocNo_L);
    end;

    [Scope('OnPrem')]
    procedure UpdateFilters()
    begin
        CurrPage.SubForm.Page.SetFilters(Rec,
                                         GetFilter("Location Filter"),
                                         GetFilter("Document No. Filter"),
                                         GetFilter("Date Filter"));
        CurrPage.Update();
    end;

    local procedure DateFilterGOnAfterValidate()
    begin
        SetFilter("Date Filter", DateFilter_G);
        UpdateFilters();
    end;

    local procedure LocationFilterGOnAfterValidate()
    begin
        SetFilter("Location Filter", LocationFilter_G);
        UpdateFilters();
    end;

    local procedure DocumentNoFilterGOnAfterValida()
    begin
        SetFilter("Document No. Filter", DocumentNoFilter_G);
        UpdateFilters();
    end;
}

