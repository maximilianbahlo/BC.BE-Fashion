/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079234 "BET FN Warehouse Receipts Ext" extends "Warehouse Receipts"
{
    layout
    {
        addafter("Assignment Date")
        {
            field("BET FN Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Shipment No.';
                Visible = false;
            }
            field("BET FN Vendor Invoice No"; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Invoice No.';
                Visible = false;
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                BlankZero = true;
                DecimalPlaces = 0 : 2;
                Visible = false;
            }
            field("BET FN Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Total Amount LCY"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Total Quantity To Rc"; Rec."BET FN Total Quantity To Rc")
            {
                ApplicationArea = All;
                DecimalPlaces = 0 : 2;
                Visible = false;
            }
            field("BET FN Total Amount To Receive"; Rec."BET FN Total Amount To Receive")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Total Amount LCY To Rc"; Rec."BET FN Total Amount LCY To Rc")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Transport Method"; Rec."BET FN Transport Method")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bill Of Freight No"; Rec."BET FN Bill of Lading No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Container Type"; Rec."BET FN Container Type")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                ObsoleteTag = '27.4';
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                Editable = false;
            }
            field("BET FN Container Type 2"; Rec."BET FN Container Type 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Container No"; Rec."BET FN Container No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Weight"; Rec."BET FN Weight")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addlast(navigation)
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

                    BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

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

                    BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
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

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}
