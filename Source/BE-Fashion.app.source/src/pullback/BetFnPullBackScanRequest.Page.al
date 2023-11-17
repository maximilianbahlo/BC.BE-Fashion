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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From Location Name.';
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To Location Name.';
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ToolTip = 'Specifies the Requestlist Printed.';
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Request Created User.';
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Request Created Date.';
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Request Created Time.';
                }
                field(ScanStarted; Rec."Scan Started")
                {
                    ToolTip = 'Specifies the Scan Started.';
                }
                field(ScanStartedFromUser; Rec."Scan Started from User")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Started from User.';
                }
                field(ScanStartedDate; Rec."Scan Started Date")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Started Date.';
                }
                field(ScanStartedTime; Rec."Scan Started Time")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Started Time.';
                }
                field(ScanFinished; Rec."Scan Finished")
                {
                    ToolTip = 'Specifies the Scan Finished.';
                }
                field(ScanFinishedFromUser; Rec."Scan Finished from User")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Finished from User.';
                }
                field(ScanFinishedDate; Rec."Scan Finished Date")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Finished Date.';
                }
                field(ScanFinishedTime; Rec."Scan Finished Time")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Finished Time.';
                }
                field(DocumentFinished; Rec."Document Finished")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Document Finished.';
                }
                field(QuantityCalculated; Rec."Quantity Calculated")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Quantity Calculated.';
                }
                field(QuantityPicked; Rec."Quantity Picked")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Quantity Picked.';
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Inventory Quantity.';
                }
            }
        }
    }
}

