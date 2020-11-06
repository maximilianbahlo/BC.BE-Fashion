/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
page 5407538 "Purch. Order Split List"
{
    // HB HW 26.06.14 Übernahme aus ML

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Order Split List';
    CardPageID = "Purch. Order Split Card";
    DataCaptionFields = "No.", Description;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Purch. Order Split Header";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                    Editable = false;
                }
                field("Destination Document No."; "Destination Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Document No.';
                    Editable = false;
                }
                field(Finished; Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
            }
        }
    }

    actions
    {
    }
}

