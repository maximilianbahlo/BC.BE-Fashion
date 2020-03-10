page 5079321 Printjob
{
    // beterna USC 30.06.2017 Aktualisierung Controlladdin FocusHandler (#950)
    // beterna USC 03.07.2017 Aktionen (Funktionen) in den Action-Bereich verschoben und Images hinterlegt (#948)
    // beterna KWE 26.04.19 - Code-Isolierung: FocusHandler + PingPong entfernt
    // beterna KWE 05.06.19 - Code-Isolierung: QuickEntry auf FALSE gesetzt (außer Scanfield)

    Caption = 'Printjob';
    DataCaptionFields = "No.";
    PageType = Document;
    SourceTable = Printjob;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300001)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        QuickEntry = false;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Status; Status)
                    {
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("No. of Labels"; "No. of Labels")
                    {
                        QuickEntry = false;
                    }
                    field("Yet To Print"; "Yet To Print")
                    {
                        QuickEntry = false;
                    }
                    field("Fashion Date"; "Fashion Date")
                    {
                        Caption = 'Date';
                        QuickEntry = false;
                    }
                }
                group(Control1117300000)
                {
                    ShowCaption = false;
                    field("Document Type"; "Document Type")
                    {
                        Editable = "Document TypeEditable";
                        QuickEntry = false;
                    }
                    field("Source Document No."; "Source Document No.")
                    {
                        Editable = "Source Document No.Editable";
                        QuickEntry = false;
                    }
                    field("Location Code"; "Location Code")
                    {
                        QuickEntry = false;
                    }
                    field("Sales Code"; "Sales Code")
                    {
                        Editable = "Sales CodeEditable";
                        QuickEntry = false;
                    }
                    field("Sales Type"; "Sales Type")
                    {
                        Editable = "Sales TypeEditable";
                        QuickEntry = false;
                    }
                    field("Currency Code"; "Currency Code")
                    {
                        Editable = "Currency CodeEditable";
                        QuickEntry = false;
                    }
                    field("Price Startdate"; "Price Startdate")
                    {
                        Editable = "Price StartdateEditable";
                        QuickEntry = false;
                    }
                    field("Label Type"; "Label Type")
                    {
                        QuickEntry = false;
                    }
                    field(Printers; Printers)
                    {
                        QuickEntry = false;
                    }
                }
            }
            part(DrJobSubForm; "Printjob Item")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Item No.");
            }
            group(Item)
            {
                Caption = 'Item';
                field(Barcode; Barcode_G)
                {
                    Caption = 'Barcode';
                    Style = Strong;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    var
                        CreatePrintJob_LC: Codeunit "Create Printjob";
                    begin
                        if Barcode_G = '' then
                            exit;

                        if Barcode_G <> '' then begin
                            Clear(CreatePrintJob_LC);
                            Modify(true);
                            CreatePrintJob_LC.PrintjobFromBarcode(Rec, Barcode_G, 1);
                            Clear(Barcode_G);
                        end;

                        BarcodeGOnAfterValidate();
                    end;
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Printjob")
            {
                Caption = '&Printjob';
                action(Entries)
                {
                    Caption = 'Entries';
                    Image = PostPrint;
                    RunObject = Page "Printjob Entries";
                    RunPageLink = "Document No." = FIELD("No.");
                    RunPageView = SORTING("Document No.", "Entry No.");
                }
            }
        }
        area(processing)
        {
            group("F&unction")
            {
                Caption = 'F&unction';
                action("Prepare Printjob")
                {
                    Caption = 'Prepare Printjob';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PurchHeader_LT: Record "Purchase Header";
                        WhsRecHeader_LT: Record "Warehouse Receipt Header";
                        WhsShipHeader_LT: Record "Warehouse Shipment Header";
                        CreatePrintjob_LC: Codeunit "Create Printjob";
                    begin
                        case "Document Type" of
                            "Document Type"::"Purchase Order":
                                begin
                                    TestField("Source Document No.");
                                    PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, "Source Document No.");
                                    CreatePrintjob_LC.PrintjobFromPurchOrder(Rec, PurchHeader_LT);
                                end;
                            "Document Type"::"Whs. Receipt":
                                begin
                                    TestField("Source Document No.");
                                    WhsRecHeader_LT.Get("Source Document No.");
                                    CreatePrintjob_LC.PrintjobFromWhsReceipt(Rec, WhsRecHeader_LT);
                                end;
                            "Document Type"::"Whs. Shipment":
                                begin
                                    TestField("Source Document No.");
                                    WhsShipHeader_LT.Get("Source Document No.");
                                    CreatePrintjob_LC.PrintjobFromWhsShipment(Rec, WhsShipHeader_LT);
                                end;
                        end;
                    end;
                }
                action("Insert item")
                {
                    Caption = 'Insert item';
                    Image = NewItem;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        SelectItemPrintjob_LR: Report "Select Item Printjob";
                    begin
                        Clear(SelectItemPrintjob_LR);
                        SelectItemPrintjob_LR.SetPrintjob(Rec);
                        SelectItemPrintjob_LR.RunModal();
                    end;
                }
                action("Reset Status")
                {
                    Caption = 'Reset Status';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ResetStatus(Rec);
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
                action("Print &Excample")
                {
                    Caption = 'Print &Excample';
                    Ellipsis = true;
                    Image = List;
                    Visible = false;

                    trigger OnAction()
                    var
                        PrintjobEntries_LT: Record "Printjob Entry";
                    begin
                        PrintjobEntries_LT.Reset();
                        PrintjobEntries_LT.SetRange("Document No.", "No.");
                        Report.RunModal(Report::"Print Labels", true, false, PrintjobEntries_LT);
                    end;
                }
                action("Print &Costs")
                {
                    Caption = 'Print &Costs';
                    Ellipsis = true;
                    Image = Document;
                    Visible = false;

                    trigger OnAction()
                    var
                        PrintjobItems_LT: Record "Printjob Item";
                    begin
                        PrintjobItems_LT.SetRange("Document No.", "No.");
                        Report.RunModal(Report::"Employee Weighting Labels", true, false, PrintjobItems_LT);
                    end;
                }
                action("P&rint")
                {
                    Caption = 'P&rint';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PrintjobEntry_LT: Record "Printjob Entry";
                    begin
                        PrintjobEntry_LT.SetRange("Document No.", "No.");
                        Report.RunModal(Report::"Print Labels", true, false, PrintjobEntry_LT);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if "No." <> xRec."No." then;

        if Status = Status::Open then begin
            "Document TypeEditable" := true;
            "Source Document No.Editable" := true;
        end else begin
            "Document TypeEditable" := false;
            "Source Document No.Editable" := false;
        end;

        if "Document Type" <> "Document Type"::" " then begin
            "Sales CodeEditable" := false;
            "Sales TypeEditable" := false;
            "Currency CodeEditable" := false;
            "Price StartdateEditable" := false;
        end else begin
            "Sales CodeEditable" := true;
            "Sales TypeEditable" := true;
            "Currency CodeEditable" := true;
            "Price StartdateEditable" := true;
        end;
        SetRange("No.");
    end;

    trigger OnInit()
    begin
        "Price StartdateEditable" := true;
        "Currency CodeEditable" := true;
        "Sales TypeEditable" := true;
        "Sales CodeEditable" := true;
        "Source Document No.Editable" := true;
        "Document TypeEditable" := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Sales Type" := "Sales Type"::"All Customers";
    end;

    trigger OnOpenPage()
    begin
        SetRange("Ident Numbers Filter");
    end;

    var
        Barcode_G: Code[20];
        [InDataSet]
        "Document TypeEditable": Boolean;
        [InDataSet]
        "Source Document No.Editable": Boolean;
        [InDataSet]
        "Sales CodeEditable": Boolean;
        [InDataSet]
        "Sales TypeEditable": Boolean;
        [InDataSet]
        "Currency CodeEditable": Boolean;
        [InDataSet]
        "Price StartdateEditable": Boolean;

    local procedure BarcodeGOnAfterValidate()
    begin
        CurrPage.SaveRecord();
        CurrPage.Update(false);
    end;
}

