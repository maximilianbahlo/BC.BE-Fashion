page 5079261 "Order Correction"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen
    // beterna CLI 08.11.2018 #1234 dynamisches Ein-/ausblenden von Feldern: "Cancel Reason Code", "Cancel Reason Description", "New Shipment Date", Fkt. InitRecord

    Caption = 'Correction Document';
    PageType = Document;
    SourceTable = "Order Correction Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079225)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Type; Type)
                    {
                        Importance = Promoted;

                        trigger OnValidate()
                        begin
                            if Type = Type::"New Shipment Date" then
                                "Cancel Reason Code" := ''
                            else
                                "New Shipment Date" := 0D;
                            EnableFields();
                            CurrPage.Update();
                        end;
                    }
                    field(Description; Description)
                    {
                        Importance = Promoted;
                    }
                    group(Control5079236)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = CancelReasonCodeVISIBLE_G;
                        field("Cancel Reason Code"; "Cancel Reason Code")
                        {

                            trigger OnValidate()
                            begin
                                CalcFields("Cancel Reason Description");
                            end;
                        }
                    }
                    group(Control5079238)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = CancelReasonDescVISIBLE_G;
                        field("Cancel Reason Description"; "Cancel Reason Description")
                        {
                        }
                    }
                    group(Control5079239)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = NewShipmentDateVISIBLE_G;
                        field("New Shipment Date"; "New Shipment Date")
                        {
                        }
                    }
                }
                group(Control5079237)
                {
                    ShowCaption = false;
                    field("Processing Date"; "Processing Date")
                    {
                        Editable = false;
                    }
                    field("Shipment Date Filter"; "Shipment Date Filter")
                    {
                        Caption = 'Shipment Date Filter';
                    }
                    field("Order Type (variable)"; "Order Type (variable)")
                    {
                    }
                    field("By Substitute Save Price/Disc"; "By Substitute Save Price/Disc")
                    {
                    }
                }
                group(Control5079215)
                {
                    ShowCaption = false;
                    field("Process Sales Orders"; "Process Sales Orders")
                    {
                    }
                    field("From Order No."; "From Order No.")
                    {
                    }
                    field("To Order No."; "To Order No.")
                    {
                    }
                    field("Customer Filter"; "Customer Filter")
                    {
                    }
                    field("Location Filter"; "Location Filter")
                    {
                    }
                    field("Agent Filter"; "Agent Filter")
                    {
                    }
                    field("Order Season"; "Order Season")
                    {
                    }
                    field(Status; Status)
                    {
                    }
                }
            }
            part(DocLines; "Order Correction Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                UpdatePropagation = Both;
            }
        }
        area(factboxes)
        {
            part(Control5079204; "Item Picture Part")
            {
                Provider = DocLines;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079203; "Model Assigned Colours FactBox")
            {
                Provider = DocLines;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079202; "Model Variants FactBox")
            {
                Provider = DocLines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Notes)
            {
                Visible = true;
            }
            systempart(Control5079200; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Affected Customers")
            {
                Caption = 'Affected Customers';
                Image = CustomerList;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderCorrectionLine_LT: Record "Order Correction Line";
                    CorrectionDocInfoBuffer_LTT: Record "Order Correction Buffer" temporary;
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    CorrectionDocInfoBuffer_LTT.DeleteAll();
                    OrderCorrectionMgt_LC.CreateStatisticBuffer(Rec, OrderCorrectionLine_LT, CorrectionDocInfoBuffer_LTT, 0, true);
                end;
            }
            action("Affected Customers / Items")
            {
                Caption = 'Affected Customers / Items';
                Image = ItemLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderCorrectionLine_LT: Record "Order Correction Line";
                    CorrectionDocInfoBuffer_LTT: Record "Order Correction Buffer" temporary;
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    CorrectionDocInfoBuffer_LTT.DeleteAll();
                    OrderCorrectionMgt_LC.CreateStatisticBuffer(Rec, OrderCorrectionLine_LT, CorrectionDocInfoBuffer_LTT, 1, true);
                end;
            }
        }
        area(processing)
        {
            action(Release)
            {
                Caption = 'Re&lease';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    OrderCorrectionMgt_LC.ReleaseDocument(Rec);
                end;
            }
            action("Re&open")
            {
                Caption = 'Re&open';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    OrderCorrectionMgt_LC.ReopenDocument(Rec)
                end;
            }
            action(Post)
            {
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F9';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    OrderCorrectionMgt_LC.PostDocument(Rec, true);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcFields("Cancel Reason Description");
        EnableFields();
    end;

    trigger OnOpenPage()
    begin
        EnableFields();
    end;

    var
        CustomerFilter_G: Code[20];
        [InDataSet]
        NewShipmentDateVISIBLE_G: Boolean;
        [InDataSet]
        CancelReasonCodeVISIBLE_G: Boolean;
        [InDataSet]
        CancelReasonDescVISIBLE_G: Boolean;

    [Scope('OnPrem')]
    procedure EnableFields()
    begin
        case Type of
            Type::"New Shipment Date":
                begin
                    NewShipmentDateVISIBLE_G := true;
                    CancelReasonCodeVISIBLE_G := false;
                    CancelReasonDescVISIBLE_G := false;
                end;
            Type::Cancel:
                begin
                    NewShipmentDateVISIBLE_G := false;
                    CancelReasonCodeVISIBLE_G := true;
                    CancelReasonDescVISIBLE_G := true;
                end;
            Type::Substitute:
                begin
                    NewShipmentDateVISIBLE_G := false;
                    CancelReasonCodeVISIBLE_G := true;
                    CancelReasonDescVISIBLE_G := true;
                end;
        end;

        InitLine(Rec);  // beterna CLI 08.11.2018 #1234
        CurrPage.DocLines.Page.EnableFields(Rec);
    end;

    local procedure CustomerFilterGOnAfterValidate()
    begin
        SetFilter("Customer Filter", CustomerFilter_G);
        CurrPage.Update();
    end;

    local procedure InitLine(OrderCorrectionHeader_PT: Record "Order Correction Header")
    var
        OrderCorrectionLine_LT: Record "Order Correction Line";
    begin
        // beterna CLI 08.11.2018 #1234
        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        if OrderCorrectionLine_LT.IsEmpty() then begin
            OrderCorrectionLine_LT.Init();
            OrderCorrectionLine_LT."Document No." := OrderCorrectionHeader_PT."No.";
            OrderCorrectionLine_LT."Line No." := 10000;
            OrderCorrectionLine_LT.Type := OrderCorrectionHeader_PT.Type;
            OrderCorrectionLine_LT.Insert();
        end;
    end;
}

