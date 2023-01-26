/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079208 "BET FN Sales Return Ord Lt Ext" extends "Sales Return Order List"
{
    layout
    {
        addafter("Job Queue Status")
        {
            field("BET FN Return Type"; Rec."BET FN Return Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the type of the return order.';
            }
            field("BET FN Return Registered"; Rec."BET FN Return Registered")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the return order was registered.';
            }
            field("BET FN Return Refused"; Rec."BET FN Return Refused")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the return was refused.';
                Visible = false;
            }
            field("BET FN Retrieval Arranged"; Rec."BET FN Retrieval Arranged")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if a retrieval of the return was arranged.';
                Visible = false;
            }
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the prices include VAT.';
            }
            field("BET FN Order Quantity"; Rec."BET FN Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Quantity.';
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
            }
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }

            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("BET FN Last Tracking ID"; Rec."BET FN Last Tracking ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Tracking ID.';
                Editable = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending Removal';
                ObsoleteTag = '20.2';
            }
        }

        modify(Amount)
        {
            Visible = false;
        }

        modify("Amount Including VAT")
        {
            Visible = false;
        }
    }

    actions
    {
        addafter("F&unctions")
        {
            group("BET FN Print")
            {
                Caption = 'Print';
                action("BET FN Create Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        SalMgt_LC.CreateShipment_SalesHeader(Rec, true);
                    end;
                }
            }
        }

        moveafter("BET FN Create Shipping Label"; "Delete Invoiced Orders")

        addlast("&Return Order")
        {
            action(BETFNExtDocsNew)
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = NewSparkle;
                Visible = ExtDocsNewVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action(BETFNExtDocs)
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = Approve;
                Visible = ExtDocsVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Create Shipping Label_Promoted"; "BET FN Create Shipping Label")
            {
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
        }
        addlast(Category_Category8)
        {
            actionref(BETFNExtDocsNew_Promoted; BETFNExtDocsNew)
            {
            }
            actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetActionsVisible();
    end;

    var
        ExtDocsVisible_G: Boolean;
        ExtDocsNewVisible_G: Boolean;

    local procedure SetActionsVisible()
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.HasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
    end;
}