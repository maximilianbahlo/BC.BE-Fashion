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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From Location Name.';
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Location Name.';
                }
                field(SubDocumentNo; Rec."Sub Document No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sub Document No..';
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Requestlist Printed.';
                }
                field(ScanStarted; Rec."Scan started")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan started.';
                }
                field(ScanStartedFromUser; Rec."Scan started from User")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan started from User.';
                }
                field(ScanStartedDate; Rec."Scan started Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan started Date.';
                }
                field(ScanStartedTime; Rec."Scan started Time")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan started Time.';
                }
                field(ScanFinished; Rec."Scan finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan finished.';
                }
                field(ScanFinishedFromUser; Rec."Scan finished from User")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan finished from User.';
                }
                field(ScanFinishedDate; Rec."Scan finished Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan finished Date.';
                }
                field(ScanFinishedTime; Rec."Scan finished Time")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan finished Time.';
                }
            }
        }
    }
}

