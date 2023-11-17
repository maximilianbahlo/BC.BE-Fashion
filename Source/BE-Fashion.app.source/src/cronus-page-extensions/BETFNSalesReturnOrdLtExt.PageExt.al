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
                ToolTip = 'Specifies if the prices include VAT.';
            }
            field("BET FN Order Quantity"; Rec."BET FN Order Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Quantity.';
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Outstanding Order Quantity.';
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Code.';
            }
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }

            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '23.0';
            }
        }

        addlast("&Return Order")
        {
            action(BETFNExtDocsNew)
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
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
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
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
        ExtDocsNewVisible_G: Boolean;
        ExtDocsVisible_G: Boolean;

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