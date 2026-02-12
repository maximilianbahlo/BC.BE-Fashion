/// <summary>
/// [restacking]
/// </summary>
page 5594116 "BET FN Restacking Scan Request"
{
    Caption = 'Restacking Scan Request';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Scan Request";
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
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    Editable = false;
                }
                field(ToLocationName; Rec."To Location Name")
                {
                }
                field(SubDocumentNo; Rec."Sub Document No.")
                {
                    Editable = false;
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                }
                field(ScanStarted; Rec."Scan started")
                {
                }
                field(ScanStartedFromUser; Rec."Scan started from User")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanStartedDate; Rec."Scan started Date")
                {
                    Editable = false;
                }
                field(ScanStartedTime; Rec."Scan started Time")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanFinished; Rec."Scan finished")
                {
                }
                field(ScanFinishedFromUser; Rec."Scan finished from User")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ScanFinishedDate; Rec."Scan finished Date")
                {
                    Editable = false;
                }
                field(ScanFinishedTime; Rec."Scan finished Time")
                {
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }
}

