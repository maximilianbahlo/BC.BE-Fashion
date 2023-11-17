/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079261 "BET FN Order Correction"
{
    // USC 20.05.2014 - Modul aus Projekt-DB Eisbaer übernommen.
    // CLI 08.11.2018 - #1234 dynamisches Ein-/ausblenden von Feldern: "Cancel Reason Code", "Cancel Reason Description", "New Shipment Date", Fkt. InitRecord.
    // SKe 27.08.2021 - FN Ticket 1578 #15276 InitRecord() entfernt.

    Caption = 'Correction Document';
    PageType = Document;
    SourceTable = "BET FN Order Correction Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079225)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ToolTip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Type; Rec.Type)
                    {
                        ToolTip = 'Specifies the Type.';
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
                        ToolTip = 'Specifies the Description.';
                        Importance = Promoted;
                    }
                    group(Control5079236)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = CancelReasonCodeVISIBLE_G;
                        field("Cancel Reason Code"; Rec."Cancel Reason Code")
                        {
                            ToolTip = 'Specifies the Cancel Reason Code.';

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
                            ToolTip = 'Specifies the Cancel Reason Description.';
                        }
                    }
                    group(Control5079239)
                    {
                        Description = 'beterna CLI 08.11.2018';
                        ShowCaption = false;
                        Visible = NewShipmentDateVISIBLE_G;
                        field("New Shipment Date"; Rec."New Shipment Date")
                        {
                            ToolTip = 'Specifies the New Shipment Date.';
                        }
                    }
                }
                group(Control5079237)
                {
                    ShowCaption = false;
                    field("Processing Date"; Rec."Processing Date")
                    {
                        ToolTip = 'Specifies the Processing Date.';
                        Editable = false;
                    }
                    field("Shipment Date Filter"; Rec."Shipment Date Filter")
                    {
                        ToolTip = 'Specifies the Shipment Date Filter.';
                        Caption = 'Shipment Date Filter';
                    }
                    field("Order Type (variable)"; Rec."Order Type (variable)")
                    {
                        ToolTip = 'Specifies the Order Type (variable).';
                    }
                    field("By Substitute Save Price/Disc"; Rec."By Substitute Save Price/Disc")
                    {
                        ToolTip = 'Specifies the By Substitute Save Price/Disc.';
                    }
                }
                group(Control5079215)
                {
                    ShowCaption = false;
                    field("Process Sales Orders"; Rec."Process Sales Orders")
                    {
                        ToolTip = 'Specifies the Process Sales Orders.';
                    }
                    field("From Order No."; Rec."From Order No.")
                    {
                        ToolTip = 'Specifies the From Order No.';
                    }
                    field("To Order No."; Rec."To Order No.")
                    {
                        ToolTip = 'Specifies the To Order No.';
                    }
                    field("Customer Filter"; Rec."Customer Filter")
                    {
                        ToolTip = 'Specifies the Customer Filter.';
                    }
                    field("Location Filter"; Rec."Location Filter")
                    {
                        ToolTip = 'Specifies the Location Filter.';
                    }
                    field("Agent Filter"; Rec."Agent Filter")
                    {
                        ToolTip = 'Specifies the Agent Filter.';
                    }
                    field("Order Season"; Rec."Order Season")
                    {
                        ToolTip = 'Specifies the Order Season.';
                    }
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the Status.';
                    }
                }
            }
            part(DocLines; "BET FN Order Correction Subp")
            {
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }
        }
        area(FactBoxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                Provider = DocLines;
                SubPageLink = "No." = field("Item No.");
                Visible = false;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = DocLines;
                Visible = not UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079203; "BET FN Model Assgd Colrs FactB")
            {
                Provider = DocLines;
                SubPageLink = "Item No." = field("Item No.");
                Visible = UseAssignedColours;
            }
            part(Control5079202; "BET FN Model Variants FactB")
            {
                Provider = DocLines;
                SubPageLink = "No." = field("Item No.");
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
        area(Navigation)
        {
            action("Affected Customers")
            {
                Caption = 'Affected Customers';
                ToolTip = 'Affected Customers';
                Image = CustomerList;

                trigger OnAction()
                var
                    TempCorrectionDocInfoBuffer_LTT: Record "BET FN Order Correction Buffer" temporary;
                    OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.CreateStatisticBuffer(Rec, OrderCorrectionLine_LT, TempCorrectionDocInfoBuffer_LTT, 0, true);
                end;
            }
            action("Affected Customers / Items")
            {
                Caption = 'Affected Customers / Items';
                ToolTip = 'Affected Customers / Items';
                Image = ItemLines;

                trigger OnAction()
                var
                    TempCorrectionDocInfoBuffer_LTT: Record "BET FN Order Correction Buffer" temporary;
                    OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.CreateStatisticBuffer(Rec, OrderCorrectionLine_LT, TempCorrectionDocInfoBuffer_LTT, 1, true);
                end;
            }
        }
        area(Processing)
        {
            action(Release)
            {
                Caption = 'Release';
                ToolTip = 'Release';
                Image = ReleaseDoc;
                ShortcutKey = 'Ctrl+F9';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.ReleaseDocument(Rec);
                end;
            }
            action("Re&open")
            {
                Caption = 'Reopen';
                ToolTip = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.ReopenDocument(Rec)
                end;
            }
            action(Post)
            {
                Caption = 'Post';
                ToolTip = 'Post';
                Image = Post;
                ShortcutKey = 'F9';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.PostDocument(Rec, true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Post_Promoted; Post)
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref("Re&open_Promoted"; "Re&open")
                {
                }
                actionref("Affected Customers_Promoted"; "Affected Customers")
                {
                }
                actionref("Affected Customers / Items_Promoted"; "Affected Customers / Items")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Cancel Reason Description");
        EnableFields();
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        EnableFields();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        CancelReasonCodeVISIBLE_G: Boolean;
        CancelReasonDescVISIBLE_G: Boolean;
        NewShipmentDateVISIBLE_G: Boolean;
        CustomerFilter_G: Code[20];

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

        CurrPage.DocLines.Page.EnableFields(Rec);
    end;

    local procedure CustomerFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Customer Filter", CustomerFilter_G);
        CurrPage.Update();
    end;

    var
        UseAssignedColours: Boolean;

}

