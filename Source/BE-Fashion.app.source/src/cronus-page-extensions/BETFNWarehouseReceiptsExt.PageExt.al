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
                Tooltip = 'Specifies the Destination Type.';
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("BET FN Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Shipment No.';
            }
            field("BET FN Vendor Invoice No"; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice No.';
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("BET FN Total Amount LCY"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("BET FN Total Quantity To Rc"; Rec."BET FN Total Quantity To Rc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity To Receive.';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Total Amount To Receive"; Rec."BET FN Total Amount To Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount  To Receive.';
                BlankZero = true;
            }
            field("BET FN Total Amount LCY To Rc"; Rec."BET FN Total Amount LCY To Rc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY)  To Receive.';
                BlankZero = true;
            }
            field("BET FN Transport Method"; Rec."BET FN Transport Method")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Method.';
            }
            field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Reference.';
            }
            field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Est. Time of Departure ETD".';
            }
            field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Departure.';
            }
            field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Arrival.';
            }
            field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
            }
            field("BET FN Bill Of Freight No"; Rec."BET FN Bill Of Freight No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill of Lading No.';
            }
            field("BET FN Container Type"; Rec."BET FN Container Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container Type.';
            }
            field("BET FN Container No"; Rec."BET FN Container No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container No.';
            }
            field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customs Registration No.';
            }
            field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Boxes.';
            }
            field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Type of shipment.';
            }
            field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Volume.';
            }
            field("BET FN Weight"; Rec."BET FN Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Weight.';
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
                Tooltip = 'Open the list of attached external documents.';
                Image = NewSparkle;
                Visible = ExtDocsNewVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action(BETFNExtDocs)
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = Approve;
                Visible = ExtDocsVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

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
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}
