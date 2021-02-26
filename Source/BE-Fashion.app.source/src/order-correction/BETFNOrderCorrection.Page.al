/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079261 "BET FN Order Correction"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen
    // beterna CLI 08.11.2018 #1234 dynamisches Ein-/ausblenden von Feldern: "Cancel Reason Code", "Cancel Reason Description", "New Shipment Date", Fkt. InitRecord

    Caption = 'Correction Document';
    PageType = Document;
    SourceTable = "BET FN Order Correction Header";
    UsageCategory = None;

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
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Type; Rec.Type)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Type.';
                        Importance = Promoted;

                        trigger OnValidate()
                        begin
                            if Rec.Type = Rec.Type::"New Shipment Date" then
                                Rec."Cancel Reason Code" := ''
                            else
                                Rec."New Shipment Date" := 0D;
                            EnableFields();
                            CurrPage.Update();
                        end;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Importance = Promoted;
                    }
                    group(Control5079236)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = CancelReasonCodeVISIBLE_G;
                        field("Cancel Reason Code"; Rec."Cancel Reason Code")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Cancel Reason Code.';

                            trigger OnValidate()
                            begin
                                Rec.CalcFields("Cancel Reason Description");
                            end;
                        }
                    }
                    group(Control5079238)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = CancelReasonDescVISIBLE_G;
                        field("Cancel Reason Description"; Rec."Cancel Reason Description")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Cancel Reason Description.';
                        }
                    }
                    group(Control5079239)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = NewShipmentDateVISIBLE_G;
                        field("New Shipment Date"; Rec."New Shipment Date")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the New Shipment Date.';
                        }
                    }
                }
                group(Control5079237)
                {
                    ShowCaption = false;
                    field("Processing Date"; Rec."Processing Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Processing Date.';
                        Editable = false;
                    }
                    field("Shipment Date Filter"; Rec."Shipment Date Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment Date Filter.';
                        Caption = 'Shipment Date Filter';
                    }
                    field("Order Type (variable)"; Rec."Order Type (variable)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Type (variable).';
                    }
                    field("By Substitute Save Price/Disc"; Rec."By Substitute Save Price/Disc")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the By Substitute Save Price/Disc.';
                    }
                }
                group(Control5079215)
                {
                    ShowCaption = false;
                    field("Process Sales Orders"; Rec."Process Sales Orders")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Sales Orders.';
                    }
                    field("From Order No."; Rec."From Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the From Order No.';
                    }
                    field("To Order No."; Rec."To Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the To Order No.';
                    }
                    field("Customer Filter"; Rec."Customer Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer Filter.';
                    }
                    field("Location Filter"; Rec."Location Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Filter.';
                    }
                    field("Agent Filter"; Rec."Agent Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agent Filter.';
                    }
                    field("Order Season"; Rec."Order Season")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Season.';
                    }
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                    }
                }
            }
            part(DocLines; "BET FN Order Correction Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                UpdatePropagation = Both;
            }
        }
        area(factboxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = DocLines;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079203; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                Provider = DocLines;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079202; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                Provider = DocLines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Affected Customers';
                Tooltip = 'Affected Customers';
                Image = CustomerList;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
                    TempCorrectionDocInfoBuffer_LTT: Record "BET FN Order Correction Buffer" temporary;
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.CreateStatisticBuffer(Rec, OrderCorrectionLine_LT, TempCorrectionDocInfoBuffer_LTT, 0, true);
                end;
            }
            action("Affected Customers / Items")
            {
                ApplicationArea = All;
                Caption = 'Affected Customers / Items';
                Tooltip = 'Affected Customers / Items';
                Image = ItemLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
                    TempCorrectionDocInfoBuffer_LTT: Record "BET FN Order Correction Buffer" temporary;
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.CreateStatisticBuffer(Rec, OrderCorrectionLine_LT, TempCorrectionDocInfoBuffer_LTT, 1, true);
                end;
            }
        }
        area(processing)
        {
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Re&lease';
                Tooltip = 'Re&lease';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.ReleaseDocument(Rec);
                end;
            }
            action("Re&open")
            {
                ApplicationArea = All;
                Caption = 'Re&open';
                Tooltip = 'Re&open';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.ReopenDocument(Rec)
                end;
            }
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Tooltip = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F9';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.PostDocument(Rec, true);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Cancel Reason Description");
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
        case Rec.Type of
            Rec.Type::"New Shipment Date":
                begin
                    NewShipmentDateVISIBLE_G := true;
                    CancelReasonCodeVISIBLE_G := false;
                    CancelReasonDescVISIBLE_G := false;
                end;
            Rec.Type::Cancel:
                begin
                    NewShipmentDateVISIBLE_G := false;
                    CancelReasonCodeVISIBLE_G := true;
                    CancelReasonDescVISIBLE_G := true;
                end;
            Rec.Type::Substitute:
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
        Rec.SetFilter("Customer Filter", CustomerFilter_G);
        CurrPage.Update();
    end;

    local procedure InitLine(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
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

