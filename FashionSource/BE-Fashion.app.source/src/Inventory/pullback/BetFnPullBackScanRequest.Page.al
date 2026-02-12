/// <summary>
/// [pullback]
/// </summary>
page 5594105 "BET FN Pull Back Scan Request"
{
    Caption = 'Pull Back Scan Request';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Pull Back Scan Request";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                    Editable = false;
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    Editable = false;
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    Editable = false;
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    Editable = false;
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    Editable = false;
                    Visible = false;
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanStarted; Rec."Scan Started")
                {
                }
                field(ScanStartedFromUser; Rec."Scan Started from User")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanStartedDate; Rec."Scan Started Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanStartedTime; Rec."Scan Started Time")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanFinished; Rec."Scan Finished")
                {
                }
                field(ScanFinishedFromUser; Rec."Scan Finished from User")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanFinishedDate; Rec."Scan Finished Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanFinishedTime; Rec."Scan Finished Time")
                {
                    Editable = false;
                    Visible = false;
                }
                field(DocumentFinished; Rec."Document Finished")
                {
                    Editable = false;
                    Visible = false;
                }
                field(QuantityCalculated; Rec."Quantity Calculated")
                {
                    Editable = false;
                    Visible = false;
                }
                field(QuantityPicked; Rec."Quantity Picked")
                {
                    Editable = false;
                    Visible = false;
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }
}

