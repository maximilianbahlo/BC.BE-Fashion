/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407717 "BET FN MDE Warehouse Receipts"
{
    // Fashion
    // 
    // BEDAV FD 15.03.16 Avisinformationen, Destination No.

    ApplicationArea = Warehouse;
    Caption = 'MDE Warehouse Receipts';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Warehouse Receipt Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Destination Type"; Rec."BET FN Destination Type")
                {
                    Tooltip = 'Specifies the value of the Destination Type field.';
                    ApplicationArea = All;
                }
                field("Destination No."; Rec."BET FN Destination No")
                {
                    Tooltip = 'Specifies the value of the Destination No. field.';
                    ApplicationArea = All;
                }
                field("Destination Name"; Rec."BET FN Destination Name")
                {
                    Tooltip = 'Specifies the value of the Destination Name field.';
                    ApplicationArea = All;
                }
                field("Total Quantity"; Rec."BET FN Total Quantity")
                {
                    Tooltip = 'Specifies the value of the Total Quantity field.';
                    ApplicationArea = All;
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Receipt")
            {
                Caption = '&Receipt';
                Image = Receipt;
                action("Co&mments")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Warehouse Comment Sheet";
                    RunPageLink = "Table Name" = CONST("Whse. Receipt"),
                                  Type = CONST(" "),
                                  "No." = FIELD("No.");
                    ToolTip = 'View or add comments for the record.';
                }
                action("Posted &Whse. Receipts")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Posted &Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    RunPageLink = "Whse. Receipt No." = FIELD("No.");
                    RunPageView = SORTING("Whse. Receipt No.");
                    ToolTip = 'View the quantity that has been posted as received.';
                }
            }
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(Card)
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Card';
                    Image = EditLines;
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'View or change detailed information about the record on the document or journal line.';

                    trigger OnAction()
                    begin
                        Page.Run(Page::"Warehouse Receipt", Rec);
                    end;
                }
            }
        }
    }

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(Rec.FindFirstAllowedRec(Which));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(Rec.FindNextAllowedRec(Steps));
    end;

    trigger OnOpenPage()
    begin
        Rec.ErrorIfUserIsNotWhseEmployee();
    end;
}

