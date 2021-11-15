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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From Location Code.';
                    ApplicationArea = All;
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From Location Name.';
                    ApplicationArea = All;
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To Location Code.';
                    ApplicationArea = All;
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To Location Name.';
                    ApplicationArea = All;
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ToolTip = 'Specifies the Requestlist Printed.';
                    ApplicationArea = All;
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Request Created User.';
                    ApplicationArea = All;
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Request Created Date.';
                    ApplicationArea = All;
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Request Created Time.';
                    ApplicationArea = All;
                }
                field(ScanStarted; Rec."Scan Started")
                {
                    ToolTip = 'Specifies the Scan Started.';
                    ApplicationArea = All;
                }
                field(ScanStartedFromUser; Rec."Scan Started from User")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Started from User.';
                    ApplicationArea = All;
                }
                field(ScanStartedDate; Rec."Scan Started Date")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Started Date.';
                    ApplicationArea = All;
                }
                field(ScanStartedTime; Rec."Scan Started Time")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Started Time.';
                    ApplicationArea = All;
                }
                field(ScanFinished; Rec."Scan Finished")
                {
                    ToolTip = 'Specifies the Scan Finished.';
                    ApplicationArea = All;
                }
                field(ScanFinishedFromUser; Rec."Scan Finished from User")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Finished from User.';
                    ApplicationArea = All;
                }
                field(ScanFinishedDate; Rec."Scan Finished Date")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Finished Date.';
                    ApplicationArea = All;
                }
                field(ScanFinishedTime; Rec."Scan Finished Time")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Scan Finished Time.';
                    ApplicationArea = All;
                }
                field(DocumentFinished; Rec."Document Finished")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Document Finished.';
                    ApplicationArea = All;
                }
                field(QuantityCalculated; Rec."Quantity Calculated")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Quantity Calculated.';
                    ApplicationArea = All;
                }
                field(QuantityPicked; Rec."Quantity Picked")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Quantity Picked.';
                    ApplicationArea = All;
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the Inventory Quantity.';
                    ApplicationArea = All;
                }
            }
        }
    }
}

